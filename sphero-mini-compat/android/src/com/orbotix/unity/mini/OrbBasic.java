package com.orbotix.unity.mini;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.List;
import java.util.Random;
import java.util.TreeMap;

/**
 * A small orbBasic interpreter.
 *
 * The original Sphero ran orbBasic programs (line-numbered BASIC) inside its
 * firmware. The Mini can't, so the program runs here and every command that
 * touches the ball goes through a TrickHost.
 *
 * Supported: variables a-z (case-insensitive), integer maths (+ - * / %),
 * comparisons (= <> < > <= >=), and/or/not, rnd/abs/sqrt, if/then/else,
 * goto, gosub/return, on ... goto/gosub, for/to/step/next, data/read/rstr,
 * delay, end, print, RGB, LEDC, backLED, goroll, raw, heading, basflg,
 * sleep/tron/troff/reset (ignored), rem, and the system variables listed in
 * readSystem().
 */
final class OrbBasic implements Runnable {

    private static final class Line {
        final int number;
        final List<String> tokens;

        Line(int number, List<String> tokens) {
            this.number = number;
            this.tokens = tokens;
        }
    }

    private static final class BasicError extends RuntimeException {
        BasicError(String msg) {
            super(msg);
        }
    }

    /** Thrown to leave the current line and continue at another. */
    private static final class Jump extends RuntimeException {
        final int index;

        Jump(int index) {
            this.index = index;
        }

        @Override
        public synchronized Throwable fillInStackTrace() {
            return this; // used for control flow: no stack trace needed
        }
    }

    private static final class End extends RuntimeException {
        @Override
        public synchronized Throwable fillInStackTrace() {
            return this;
        }
    }

    private static final class ForLoop {
        final int var;
        final int limit;
        final int step;
        final int bodyIndex; // line index to go back to (the line after "for")

        ForLoop(int var, int limit, int step, int bodyIndex) {
            this.var = var;
            this.limit = limit;
            this.step = step;
            this.bodyIndex = bodyIndex;
        }
    }

    private static final int[][] LEDC_COLOURS = {
            {0, 0, 0}, {255, 0, 0}, {0, 255, 0}, {0, 0, 255},
            {255, 128, 0}, {255, 0, 255}, {255, 255, 255}, {255, 255, 0},
    };

    private final TrickHost host;
    private final String name;
    private final List<Line> lines = new ArrayList<Line>();
    private final TreeMap<Integer, Integer> indexOfLine = new TreeMap<Integer, Integer>();
    private final List<Integer> data = new ArrayList<Integer>();
    private final int[] vars = new int[26];
    private final long[] timers = new long[3];
    private final Deque<Integer> gosubStack = new ArrayDeque<Integer>();
    private final Deque<ForLoop> forStack = new ArrayDeque<ForLoop>();
    private final Random random = new Random();
    private int startLine;
    private int dataPos;
    private int basflg;
    private volatile boolean stopped;
    private Thread thread;

    // Per-statement parse state
    private List<String> tk;
    private int p;
    private int curIndex;

    OrbBasic(String source, int startLine, TrickHost host, String name) {
        this.host = host;
        this.name = name;
        this.startLine = startLine;
        load(source);
    }

    synchronized void start() {
        thread = new Thread(this, "SpheroMini-orbBasic");
        thread.setDaemon(true);
        thread.start();
    }

    void abort() {
        stopped = true;
        Thread t = thread;
        if (t != null) {
            t.interrupt();
        }
    }

    boolean isRunning() {
        Thread t = thread;
        return t != null && t.isAlive() && !stopped;
    }

    // ------------------------------------------------------------------
    // Loading
    // ------------------------------------------------------------------

    private void load(String source) {
        String[] raw = source.split("\r\n|\r|\n");
        for (String text : raw) {
            String s = text.trim();
            if (s.isEmpty()) {
                continue;
            }
            int i = 0;
            while (i < s.length() && Character.isDigit(s.charAt(i))) {
                i++;
            }
            if (i == 0) {
                MiniLog.w("orbBasic " + name + ": line without a number skipped: " + s);
                continue;
            }
            int number = Integer.parseInt(s.substring(0, i));
            List<String> tokens = tokenize(s.substring(i), number);
            // A later line with the same number replaces the earlier one.
            Integer old = indexOfLine.get(number);
            if (old != null) {
                lines.set(old, new Line(number, tokens));
            } else {
                lines.add(new Line(number, tokens));
                indexOfLine.put(number, lines.size() - 1);
            }
        }
        // Keep lines in number order.
        java.util.Collections.sort(lines, new java.util.Comparator<Line>() {
            @Override
            public int compare(Line a, Line b) {
                return a.number < b.number ? -1 : (a.number == b.number ? 0 : 1);
            }
        });
        indexOfLine.clear();
        for (int i = 0; i < lines.size(); i++) {
            indexOfLine.put(lines.get(i).number, i);
        }
        // Collect data statements in line order.
        for (Line l : lines) {
            if (!l.tokens.isEmpty() && l.tokens.get(0).equals("data")) {
                tk = l.tokens;
                p = 1;
                while (p < tk.size()) {
                    data.add(expr());
                    if (p < tk.size() && tk.get(p).equals(",")) {
                        p++;
                    } else {
                        break;
                    }
                }
            }
        }
    }

    private static List<String> tokenize(String s, int lineNo) {
        List<String> out = new ArrayList<String>();
        int i = 0;
        int n = s.length();
        while (i < n) {
            char c = s.charAt(i);
            if (Character.isWhitespace(c)) {
                i++;
            } else if (Character.isDigit(c)) {
                int j = i;
                while (j < n && Character.isDigit(s.charAt(j))) {
                    j++;
                }
                out.add(s.substring(i, j));
                i = j;
            } else if (Character.isLetter(c)) {
                int j = i;
                while (j < n && Character.isLetterOrDigit(s.charAt(j))) {
                    j++;
                }
                String word = s.substring(i, j).toLowerCase(java.util.Locale.US);
                out.add(word);
                i = j;
                if (word.equals("rem")) {
                    return out; // rest of the line is a comment
                }
            } else if (c == '"') {
                int j = s.indexOf('"', i + 1);
                if (j < 0) {
                    j = n;
                }
                out.add("\"" + s.substring(i + 1, j));
                i = Math.min(n, j + 1);
            } else if (c == '\'') {
                return out; // comment
            } else if ((c == '<' || c == '>') && i + 1 < n && (s.charAt(i + 1) == '=' || (c == '<' && s.charAt(i + 1) == '>'))) {
                out.add(s.substring(i, i + 2));
                i += 2;
            } else if ("+-*/%()=<>,;:".indexOf(c) >= 0) {
                out.add(String.valueOf(c));
                i++;
            } else {
                // Unknown character (e.g. binary data): keep it so the line errors if it is run.
                out.add("?" + c);
                i++;
            }
        }
        return out;
    }

    // ------------------------------------------------------------------
    // Running
    // ------------------------------------------------------------------

    @Override
    public void run() {
        MiniLog.i("orbBasic " + name + " started (" + lines.size() + " lines, from line " + startLine + ")");
        int idx = 0;
        if (startLine > 0) {
            Integer k = indexOfLine.ceilingKey(startLine);
            idx = k == null ? lines.size() : indexOfLine.get(k);
        }
        int linesSinceYield = 0;
        try {
            while (!stopped && idx < lines.size()) {
                Line l = lines.get(idx);
                curIndex = idx;
                try {
                    execLine(l);
                    idx++;
                } catch (Jump j) {
                    idx = j.index;
                }
                // Busy loops (e.g. waiting for a jump) must not hog the tablet or the radio.
                if (++linesSinceYield >= 8) {
                    linesSinceYield = 0;
                    Thread.sleep(1);
                }
            }
            if (!stopped) {
                MiniLog.i("orbBasic " + name + " finished");
            }
        } catch (End e) {
            MiniLog.i("orbBasic " + name + " ended");
        } catch (InterruptedException e) {
            MiniLog.i("orbBasic " + name + " aborted");
        } catch (BasicError e) {
            int lineNo = curIndex < lines.size() ? lines.get(curIndex).number : 0;
            String msg = e.getMessage() + " in line " + lineNo;
            MiniLog.w("orbBasic " + name + ": " + msg);
            host.trickError(msg);
        } catch (RuntimeException e) {
            if (e.getCause() instanceof InterruptedException || stopped) {
                MiniLog.i("orbBasic " + name + " aborted");
            } else {
                MiniLog.e("orbBasic " + name + " crashed", e);
                host.trickError("error");
            }
        }
    }

    private void execLine(Line l) {
        tk = l.tokens;
        p = 0;
        if (tk.isEmpty()) {
            return;
        }
        statement();
        while (p < tk.size() && tk.get(p).equals(":")) {
            p++;
            statement();
        }
        if (p < tk.size() && !tk.get(p).equals("else")) {
            throw new BasicError("syntax error near '" + tk.get(p) + "'");
        }
    }

    private void statement() {
        if (p >= tk.size()) {
            return;
        }
        String w = tk.get(p);
        switch (w) {
            case "let":
                p++;
                assignment();
                return;
            case "if":
                p++;
                ifStatement();
                return;
            case "goto":
                p++;
                throw new Jump(lineIndex(expr()));
            case "gosub":
                p++;
                gosub(expr());
                return;
            case "return":
                p++;
                if (gosubStack.isEmpty()) {
                    throw new BasicError("return without gosub");
                }
                throw new Jump(gosubStack.pop());
            case "on":
                p++;
                onStatement();
                return;
            case "for":
                p++;
                forStatement();
                return;
            case "next":
                p++;
                nextStatement();
                return;
            case "end":
            case "stop":
                throw new End();
            case "delay":
                p++;
                sleep(expr());
                return;
            case "rgb": {
                p++;
                int r = expr();
                comma();
                int g = expr();
                comma();
                int b = expr();
                host.trickRgb(clamp(r), clamp(g), clamp(b));
                return;
            }
            case "ledc": {
                p++;
                int c = expr();
                int[] col = c >= 0 && c < LEDC_COLOURS.length ? LEDC_COLOURS[c] : LEDC_COLOURS[0];
                host.trickRgb(col[0], col[1], col[2]);
                return;
            }
            case "backled":
                p++;
                host.trickBackLed(clamp(expr()));
                return;
            case "goroll": {
                p++;
                int h = expr();
                comma();
                int s = expr();
                comma();
                int f = expr();
                // flag 0 = stop
                host.trickRoll(f == 0 ? 0 : clamp(s), ((h % 360) + 360) % 360);
                return;
            }
            case "raw": {
                p++;
                int lm = expr();
                comma();
                int ls = expr();
                comma();
                int rm = expr();
                comma();
                int rs = expr();
                host.trickRaw(lm, clamp(ls), rm, clamp(rs));
                return;
            }
            case "heading":
                p++;
                // Turn to face the heading (keeps the joystick's "forward" unchanged afterwards).
                host.trickRoll(host.commandedSpeed(), ((expr() % 360) + 360) % 360);
                return;
            case "basflg":
                p++;
                basflg = expr();
                return;
            case "print":
                p++;
                printStatement();
                return;
            case "data":
                p = tk.size(); // collected at load time
                return;
            case "read":
                p++;
                readStatement();
                return;
            case "rstr":
                p++;
                dataPos = 0;
                return;
            case "rem":
                p = tk.size();
                return;
            case "sleep":
            case "tron":
            case "troff":
            case "reset":
            case "input":
                MiniLog.w("orbBasic " + name + ": '" + w + "' ignored");
                p = tk.size();
                return;
            default:
                assignment();
        }
    }

    private void assignment() {
        String target = take();
        expect("=");
        int value = expr();
        if (isVar(target)) {
            vars[target.charAt(0) - 'a'] = value;
        } else {
            writeSystem(target, value);
        }
    }

    private void ifStatement() {
        int cond = expr();
        expect("then");
        if (cond != 0) {
            branch();
            // Skip an else branch on the same line.
            p = tk.size();
        } else {
            // Find "else" at this level and run what follows it.
            int depth = 0;
            while (p < tk.size()) {
                String t = tk.get(p);
                if (t.equals("if")) {
                    depth++;
                } else if (t.equals("else")) {
                    if (depth == 0) {
                        p++;
                        branch();
                        p = tk.size();
                        return;
                    }
                    depth--;
                }
                p++;
            }
        }
    }

    /** After then/else: a bare line number means goto. */
    private void branch() {
        if (p < tk.size() && isNumber(tk.get(p))) {
            throw new Jump(lineIndex(Integer.parseInt(tk.get(p))));
        }
        statement();
    }

    private void gosub(int lineNo) {
        if (gosubStack.size() > 64) {
            throw new BasicError("gosub nested too deep");
        }
        int target = lineIndex(lineNo);
        gosubStack.push(curIndex + 1);
        throw new Jump(target);
    }

    private void onStatement() {
        int k = expr();
        String kind = take();
        if (!kind.equals("goto") && !kind.equals("gosub")) {
            throw new BasicError("expected goto or gosub");
        }
        List<Integer> targets = new ArrayList<Integer>();
        targets.add(expr());
        while (p < tk.size() && tk.get(p).equals(",")) {
            p++;
            targets.add(expr());
        }
        if (k < 1 || k > targets.size()) {
            return; // out of range: carry on with the next line
        }
        if (kind.equals("goto")) {
            throw new Jump(lineIndex(targets.get(k - 1)));
        }
        gosub(targets.get(k - 1));
    }

    private void forStatement() {
        String v = take();
        if (!isVar(v)) {
            throw new BasicError("bad for variable");
        }
        expect("=");
        int from = expr();
        expect("to");
        int to = expr();
        int step = 1;
        if (p < tk.size() && tk.get(p).equals("step")) {
            p++;
            step = expr();
        }
        int var = v.charAt(0) - 'a';
        vars[var] = from;
        // Drop any older loop on the same variable (re-entering a loop).
        java.util.Iterator<ForLoop> it = forStack.iterator();
        while (it.hasNext()) {
            if (it.next().var == var) {
                it.remove();
            }
        }
        forStack.push(new ForLoop(var, to, step, curIndex + 1));
    }

    private void nextStatement() {
        int var = -1;
        if (p < tk.size() && isVar(tk.get(p))) {
            var = tk.get(p).charAt(0) - 'a';
            p++;
        }
        while (!forStack.isEmpty() && var >= 0 && forStack.peek().var != var) {
            forStack.pop(); // leaving inner loops
        }
        if (forStack.isEmpty()) {
            throw new BasicError("next without for");
        }
        ForLoop f = forStack.peek();
        vars[f.var] += f.step;
        boolean more = f.step >= 0 ? vars[f.var] <= f.limit : vars[f.var] >= f.limit;
        if (more) {
            throw new Jump(f.bodyIndex);
        }
        forStack.pop();
    }

    private void printStatement() {
        StringBuilder sb = new StringBuilder();
        while (p < tk.size() && !tk.get(p).equals(":") && !tk.get(p).equals("else")) {
            String t = tk.get(p);
            if (t.startsWith("\"")) {
                sb.append(t.substring(1));
                p++;
            } else if (t.equals(",") || t.equals(";")) {
                p++;
            } else {
                sb.append(expr());
            }
        }
        host.trickPrint(sb.toString());
    }

    private void readStatement() {
        do {
            String v = take();
            if (!isVar(v)) {
                throw new BasicError("bad read variable");
            }
            if (dataPos >= data.size()) {
                throw new BasicError("out of data");
            }
            vars[v.charAt(0) - 'a'] = data.get(dataPos++);
        } while (p < tk.size() && tk.get(p).equals(",") && ++p > 0);
    }

    // ------------------------------------------------------------------
    // Expressions
    // ------------------------------------------------------------------

    private int expr() {
        int v = andExpr();
        while (p < tk.size() && tk.get(p).equals("or")) {
            p++;
            int r = andExpr();
            v = (v != 0 || r != 0) ? 1 : 0;
        }
        return v;
    }

    private int andExpr() {
        int v = compare();
        while (p < tk.size() && tk.get(p).equals("and")) {
            p++;
            int r = compare();
            v = (v != 0 && r != 0) ? 1 : 0;
        }
        return v;
    }

    private int compare() {
        int v = additive();
        while (p < tk.size()) {
            String op = tk.get(p);
            int r;
            switch (op) {
                case "=": p++; r = additive(); v = v == r ? 1 : 0; break;
                case "<>": p++; r = additive(); v = v != r ? 1 : 0; break;
                case "<": p++; r = additive(); v = v < r ? 1 : 0; break;
                case ">": p++; r = additive(); v = v > r ? 1 : 0; break;
                case "<=": p++; r = additive(); v = v <= r ? 1 : 0; break;
                case ">=": p++; r = additive(); v = v >= r ? 1 : 0; break;
                default: return v;
            }
        }
        return v;
    }

    private int additive() {
        int v = term();
        while (p < tk.size()) {
            String op = tk.get(p);
            if (op.equals("+")) {
                p++;
                v += term();
            } else if (op.equals("-")) {
                p++;
                v -= term();
            } else {
                return v;
            }
        }
        return v;
    }

    private int term() {
        int v = unary();
        while (p < tk.size()) {
            String op = tk.get(p);
            if (op.equals("*")) {
                p++;
                v *= unary();
            } else if (op.equals("/") || op.equals("%")) {
                p++;
                int r = unary();
                if (r == 0) {
                    throw new BasicError("divide by zero");
                }
                v = op.equals("/") ? v / r : v % r;
            } else {
                return v;
            }
        }
        return v;
    }

    private int unary() {
        if (p >= tk.size()) {
            throw new BasicError("missing value");
        }
        String t = tk.get(p);
        switch (t) {
            case "-":
                p++;
                return -unary();
            case "+":
                p++;
                return unary();
            case "not":
                p++;
                return unary() == 0 ? 1 : 0;
            case "rnd": {
                p++;
                int n = unary();
                return n <= 0 ? 0 : 1 + random.nextInt(n); // 1..n
            }
            case "abs":
                p++;
                return Math.abs(unary());
            case "sqrt": {
                p++;
                int n = unary();
                return n <= 0 ? 0 : (int) Math.sqrt(n);
            }
            default:
                return primary();
        }
    }

    private int primary() {
        String t = take();
        if (t.equals("(")) {
            int v = expr();
            expect(")");
            return v;
        }
        if (isNumber(t)) {
            try {
                return Integer.parseInt(t);
            } catch (NumberFormatException e) {
                throw new BasicError("number too big");
            }
        }
        if (isVar(t)) {
            return vars[t.charAt(0) - 'a'];
        }
        return readSystem(t);
    }

    // ------------------------------------------------------------------
    // System variables
    // ------------------------------------------------------------------

    private int readSystem(String name) {
        switch (name) {
            case "redval": return host.red();
            case "grnval": return host.green();
            case "bluval": return host.blue();
            case "hdgval": return host.commandedHeading();
            case "spdval":
            case "speedval": return host.commandedSpeed();
            case "speed": return host.measuredSpeedCms();
            case "yaw": return host.yawDeg();
            case "pitch": return host.pitchDeg();
            case "roll": return host.rollDeg();
            case "accelx": return host.accelXmG();
            case "accely": return host.accelYmG();
            case "accelz": return host.accelZmG();
            case "accelone": return host.accelOnemG();
            case "xpos": return host.xPosCm();
            case "ypos": return host.yPosCm();
            case "ctrl": return host.stabilized() ? 1 : 0;
            case "timera": return timerLeft(0);
            case "timerb": return timerLeft(1);
            case "timerc": return timerLeft(2);
            case "basflg": return basflg;
            case "vbatt": return 390;  // 3.90 V
            case "sbatt": return 2;    // battery OK
            case "isconn": return 1;
            case "cmdroll": return 0;
            case "gyrox":
            case "gyroy":
            case "gyroz":
            case "dshake": return 0;
            default:
                throw new BasicError("unknown name '" + name + "'");
        }
    }

    private void writeSystem(String name, int value) {
        switch (name) {
            case "ctrl":
                host.trickStabilization(value != 0);
                return;
            case "timera": timers[0] = System.currentTimeMillis() + Math.max(0, value); return;
            case "timerb": timers[1] = System.currentTimeMillis() + Math.max(0, value); return;
            case "timerc": timers[2] = System.currentTimeMillis() + Math.max(0, value); return;
            case "basflg": basflg = value; return;
            default:
                throw new BasicError("can't set '" + name + "'");
        }
    }

    private int timerLeft(int i) {
        long left = timers[i] - System.currentTimeMillis();
        return left > 0 ? (int) left : 0;
    }

    // ------------------------------------------------------------------
    // Helpers
    // ------------------------------------------------------------------

    private void sleep(int ms) {
        if (ms <= 0) {
            return;
        }
        try {
            Thread.sleep(ms);
        } catch (InterruptedException e) {
            stopped = true;
            throw new RuntimeException(e);
        }
    }

    private int lineIndex(int lineNo) {
        Integer i = indexOfLine.get(lineNo);
        if (i == null) {
            throw new BasicError("no line " + lineNo);
        }
        return i;
    }

    private String take() {
        if (p >= tk.size()) {
            throw new BasicError("unexpected end of line");
        }
        return tk.get(p++);
    }

    private void expect(String s) {
        String t = take();
        if (!t.equals(s)) {
            throw new BasicError("expected '" + s + "' but found '" + t + "'");
        }
    }

    private void comma() {
        expect(",");
    }

    private static boolean isVar(String t) {
        return t.length() == 1 && t.charAt(0) >= 'a' && t.charAt(0) <= 'z';
    }

    private static boolean isNumber(String t) {
        return !t.isEmpty() && Character.isDigit(t.charAt(0));
    }

    private static int clamp(int v) {
        return v < 0 ? 0 : (v > 255 ? 255 : v);
    }
}
