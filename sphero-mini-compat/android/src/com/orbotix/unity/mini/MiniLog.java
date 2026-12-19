package com.orbotix.unity.mini;

import android.content.Context;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.widget.Toast;

import java.io.File;
import java.io.FileWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * Logging for testing on the tablet.
 *
 * Everything goes to logcat (tag "SpheroMini") and to a text file:
 *   Android/data/orbotix.sphero/files/sphero-mini-log.txt
 * and, when the app is allowed to write there, a copy in the Downloads
 * folder (newer Android hides Android/data from file managers):
 *   Download/sphero-mini-log.txt
 * Important steps also pop up as a short message on screen.
 */
final class MiniLog {
    static final String TAG = "SpheroMini";
    private static final long MAX_FILE_BYTES = 512 * 1024;

    private static Context context;
    private static File file;
    private static File publicFile;
    private static Toast statusToast;
    private static final SimpleDateFormat TIME = new SimpleDateFormat("HH:mm:ss.SSS", Locale.US);

    private MiniLog() {
    }

    static synchronized void init(Context ctx) {
        if (context != null || ctx == null) {
            return;
        }
        context = ctx.getApplicationContext();
        try {
            File dir = context.getExternalFilesDir(null);
            if (dir == null) {
                dir = context.getFilesDir();
            }
            file = new File(dir, "sphero-mini-log.txt");
            if (file.exists() && file.length() > MAX_FILE_BYTES) {
                File old = new File(dir, "sphero-mini-log-old.txt");
                old.delete();
                file.renameTo(old);
                file = new File(dir, "sphero-mini-log.txt");
            }
        } catch (Throwable t) {
            file = null;
        }
        try {
            File dl = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
            if (dl != null) {
                File f = new File(dl, "sphero-mini-log.txt");
                if (f.exists() && f.length() > MAX_FILE_BYTES) {
                    f.delete();
                }
                FileWriter w = new FileWriter(f, true); // fails if not allowed
                w.close();
                publicFile = f;
            }
        } catch (Throwable t) {
            publicFile = null;
        }
        i("---- app started ---- log copy in Downloads: " + (publicFile != null ? "yes" : "no"));
    }

    static void i(String msg) {
        Log.i(TAG, msg);
        write("I", msg);
    }

    static void w(String msg) {
        Log.w(TAG, msg);
        write("W", msg);
    }

    static void e(String msg, Throwable t) {
        Log.e(TAG, msg, t);
        write("E", t == null ? msg : msg + " :: " + t);
    }

    /** Also shows a short message on screen. */
    static void toast(final String msg) {
        i("[toast] " + msg);
        final Context ctx = context;
        if (ctx == null) {
            return;
        }
        new Handler(Looper.getMainLooper()).post(new Runnable() {
            @Override
            public void run() {
                try {
                    Toast.makeText(ctx, "Sphero Mini: " + msg, Toast.LENGTH_SHORT).show();
                } catch (Throwable ignored) {
                }
            }
        });
    }

    /**
     * Short on-screen status line for testing. Reuses one pop-up so fast
     * updates replace each other instead of queueing up for minutes.
     */
    static void status(final String msg) {
        i("[status] " + msg);
        final Context ctx = context;
        if (ctx == null) {
            return;
        }
        new Handler(Looper.getMainLooper()).post(new Runnable() {
            @Override
            public void run() {
                try {
                    if (statusToast == null) {
                        statusToast = Toast.makeText(ctx, msg, Toast.LENGTH_SHORT);
                    } else {
                        statusToast.setText(msg);
                    }
                    statusToast.show();
                } catch (Throwable ignored) {
                }
            }
        });
    }

    private static synchronized void write(String level, String msg) {
        String line = TIME.format(new Date()) + " " + level + " " + msg + "\n";
        append(file, line);
        append(publicFile, line);
    }

    private static void append(File f, String line) {
        if (f == null) {
            return;
        }
        FileWriter w = null;
        try {
            w = new FileWriter(f, true);
            w.write(line);
        } catch (Throwable ignored) {
        } finally {
            if (w != null) {
                try {
                    w.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    static String hex(byte[] b) {
        if (b == null) {
            return "null";
        }
        StringBuilder sb = new StringBuilder(b.length * 3);
        for (int i = 0; i < b.length; i++) {
            if (i > 0) {
                sb.append(' ');
            }
            sb.append(String.format(Locale.US, "%02x", b[i] & 0xff));
        }
        return sb.toString();
    }
}
