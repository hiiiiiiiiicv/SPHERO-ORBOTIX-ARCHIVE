"""Insert the Sphero Mini hooks into a decoded (apktool) app that uses the
OLD Orbotix Android SDK (orbotix.robot.base / orbotix.robot.internal),
such as Exile.

Usage: python3 add_hooks_exile.py <apktool_out_dir>

Hooks:
  RobotProvider.findRobots()        -> MiniSdk.onFindRobots(provider)
  RobotProvider.initiateConnection  -> MiniSdk.onFindRobots(provider) (the "Retry" button)
  DeviceConnection$4.run()          -> MiniSdk.onConnectThread(connection)
  DeviceSession(socket) streams     -> MiniSdk.inputFor / outputFor(socket)
Manifest: adds the location permissions Android needs for a Bluetooth LE scan.

Running it twice is safe: anything already patched is skipped.
"""
import re
import sys

H = "Lcom/orbotix/unity/mini/MiniSdk;"
MARK = "# sphero-mini hook"

PROVIDER = "smali/orbotix/robot/base/RobotProvider.smali"
CONNECT_THREAD = "smali/orbotix/robot/internal/DeviceConnection$4.smali"
SESSION = "smali/orbotix/robot/internal/DeviceConnection$DeviceSession.smali"

HOOKS = {
    PROVIDER: {
        "findRobots()V": f"""    {MARK}
    invoke-static {{p0}}, {H}->onFindRobots(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :mini_hook_continue
    return-void
    :mini_hook_continue
""",
        "initiateConnection(Ljava/lang/String;)Z": f"""    {MARK}
    invoke-static {{p0}}, {H}->onFindRobots(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :mini_hook_continue
    return v0
    :mini_hook_continue
""",
    },
    CONNECT_THREAD: {
        "run()V": f"""    {MARK}
    iget-object v0, p0, Lorbotix/robot/internal/DeviceConnection$4;->this$0:Lorbotix/robot/internal/DeviceConnection;
    invoke-static {{v0}}, {H}->onConnectThread(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :mini_hook_continue
    return-void
    :mini_hook_continue
""",
    },
}

STREAM_SWAPS = [
    ("invoke-virtual {p2}, Landroid/bluetooth/BluetoothSocket;->getInputStream()Ljava/io/InputStream;",
     f"invoke-static {{p2}}, {H}->inputFor(Landroid/bluetooth/BluetoothSocket;)Ljava/io/InputStream;"),
    ("invoke-virtual {p2}, Landroid/bluetooth/BluetoothSocket;->getOutputStream()Ljava/io/OutputStream;",
     f"invoke-static {{p2}}, {H}->outputFor(Landroid/bluetooth/BluetoothSocket;)Ljava/io/OutputStream;"),
]

PERMISSIONS = [
    "android.permission.ACCESS_COARSE_LOCATION",
    "android.permission.ACCESS_FINE_LOCATION",
]


def hook_method(text, signature, code):
    start = text.find(f" {signature}\n")
    if start < 0:
        raise SystemExit(f"method not found: {signature}")
    method_start = text.rfind(".method", 0, start)
    end = text.find(".end method", start)
    body = text[method_start:end]
    if MARK in body:
        print(f"  {signature}: already hooked")
        return text
    m = re.search(r"\.locals (\d+)", body)
    if not m or int(m.group(1)) < 1:
        raise SystemExit(f"{signature}: needs at least one local register")
    p = body.find("    .prologue\n")
    if p < 0:
        raise SystemExit(f"{signature}: no .prologue")
    p += len("    .prologue\n")
    body = body[:p] + code + body[p:]
    print(f"  {signature}: hooked")
    return text[:method_start] + body + text[end:]


def main(root):
    for rel, methods in HOOKS.items():
        path = f"{root}/{rel}"
        text = open(path, encoding="utf-8").read()
        print(rel)
        for sig, code in methods.items():
            text = hook_method(text, sig, code)
        open(path, "w", encoding="utf-8").write(text)

    path = f"{root}/{SESSION}"
    text = open(path, encoding="utf-8").read()
    print(SESSION)
    for old, new in STREAM_SWAPS:
        if new in text:
            print("  stream: already swapped")
            continue
        if text.count(old) != 1:
            raise SystemExit(f"expected exactly one: {old}")
        text = text.replace(old, new)
        print("  stream: swapped")
    open(path, "w", encoding="utf-8").write(text)

    path = f"{root}/AndroidManifest.xml"
    text = open(path, encoding="utf-8").read()
    print("AndroidManifest.xml")
    for perm in PERMISSIONS:
        if f'"{perm}"' in text:
            print(f"  {perm}: present")
            continue
        anchor = '<uses-permission android:name="android.permission.BLUETOOTH_ADMIN"/>'
        if anchor not in text:
            raise SystemExit("manifest: BLUETOOTH_ADMIN permission not found")
        text = text.replace(anchor, f'{anchor}\n    <uses-permission android:name="{perm}"/>')
        print(f"  {perm}: added")
    open(path, "w", encoding="utf-8").write(text)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit(__doc__)
    main(sys.argv[1])
