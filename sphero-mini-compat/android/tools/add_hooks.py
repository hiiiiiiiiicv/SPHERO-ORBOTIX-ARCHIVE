"""Insert the Sphero Mini hooks into the decoded (apktool) smali.

Usage: python3 add_hooks.py <apktool_out_dir>

Each hook goes right after the method's .prologue line, so it runs first.
Running it twice is safe: methods that already carry a hook are skipped.
"""
import re
import sys

H = "Lcom/orbotix/unity/mini/MiniHooks;"

RETURN_IF_TRUE_VOID = """    invoke-static {{{regs}}}, {h}->{call}
    move-result v0
    if-eqz v0, :mini_hook_continue
    return-void
    :mini_hook_continue
"""

UNITY = "smali/com/orbotix/unity/UnityBridge.smali"
FIRMWARE = "smali/com/orbotix/firmware/unity/FirmwareBridge.smali"

HOOKS = {
    UNITY: {
        "startDiscovery(I)Z":
            f"    invoke-static {{p0, p1}}, {H}->onStartDiscovery(Ljava/lang/Object;I)V\n",
        "stopDiscovery(I)V":
            f"    invoke-static {{p0, p1}}, {H}->onStopDiscovery(Ljava/lang/Object;I)V\n",
        "connectRobot(Ljava/lang/String;)V":
            RETURN_IF_TRUE_VOID.format(regs="p1", h=H, call="onConnectRobot(Ljava/lang/String;)Z"),
        "disconnectRobot(Ljava/lang/String;)V":
            RETURN_IF_TRUE_VOID.format(regs="p1", h=H, call="onDisconnectRobot(Ljava/lang/String;)Z"),
        "sendCommand(Ljava/lang/String;IBB[B)V":
            RETURN_IF_TRUE_VOID.format(regs="p1, p2, p3, p4, p5", h=H,
                                       call="onSendCommand(Ljava/lang/String;IBB[B)Z"),
        "sleep(Ljava/lang/String;B)V":
            RETURN_IF_TRUE_VOID.format(regs="p1, p2", h=H, call="onSleep(Ljava/lang/String;B)Z"),
        "getSerialNumber(Ljava/lang/String;)Ljava/lang/String;":
            f"""    invoke-static {{p1}}, {H}->serialNumberFor(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :mini_hook_continue
    return-object v0
    :mini_hook_continue
""",
    },
    FIRMWARE: {
        "checkForUpdate(Ljava/lang/String;Z)V":
            RETURN_IF_TRUE_VOID.format(regs="p0, p1", h=H,
                                       call="onFirmwareCheckForUpdate(Ljava/lang/Object;Ljava/lang/String;)Z"),
        "flashLatestImage(Ljava/lang/String;Z)V":
            RETURN_IF_TRUE_VOID.format(regs="p1", h=H, call="isMiniFirmwareTarget(Ljava/lang/String;)Z"),
        "setAccessCode(Ljava/lang/String;Ljava/lang/String;)V":
            RETURN_IF_TRUE_VOID.format(regs="p1", h=H, call="isMiniFirmwareTarget(Ljava/lang/String;)Z"),
        "setLocalFirmwareVersioningUsingFilename(Ljava/lang/String;Ljava/lang/String;)V":
            RETURN_IF_TRUE_VOID.format(regs="p1", h=H, call="isMiniFirmwareTarget(Ljava/lang/String;)Z"),
        "getUpdateVersion(Ljava/lang/String;)Ljava/lang/String;":
            f"""    invoke-static {{p1}}, {H}->isMiniFirmwareTarget(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :mini_hook_continue
    const/4 v0, 0x0
    return-object v0
    :mini_hook_continue
""",
    },
}


def patch_file(path, hooks):
    text = open(path, encoding="utf-8").read()
    for sig, code in hooks.items():
        start = text.find(f".method public {sig}\n")
        if start < 0:
            sys.exit(f"method not found: {sig} in {path}")
        end = text.find(".end method", start)
        body = text[start:end]
        if "MiniHooks" in body:
            print(f"  already hooked: {sig}")
            continue
        locals_m = re.search(r"^\s*\.locals (\d+)", body, re.M)
        if not locals_m or int(locals_m.group(1)) < 1:
            sys.exit(f"method needs at least one local register: {sig}")
        pro = body.find("    .prologue\n")
        if pro < 0:
            sys.exit(f"no .prologue in {sig}")
        insert_at = start + pro + len("    .prologue\n")
        text = text[:insert_at] + code + text[insert_at:]
        print(f"  hooked: {sig}")
    open(path, "w", encoding="utf-8").write(text)


def main():
    root = sys.argv[1].rstrip("/")
    for rel, hooks in HOOKS.items():
        print(rel)
        patch_file(f"{root}/{rel}", hooks)


if __name__ == "__main__":
    main()
