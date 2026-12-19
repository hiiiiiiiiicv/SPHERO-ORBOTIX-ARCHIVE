#!/usr/bin/env python3
"""
Makes a Sphero Mini build of the iOS Sphero app (3.5.5).

    python3 -I inject.py <original.ipa> <MiniSupport.dylib> <output.ipa>

1. Adds a load command (LC_LOAD_DYLIB) for
   @executable_path/Frameworks/MiniSupport.dylib to the app binary.
   It goes into the free space after the existing load commands; the code
   itself is not changed.
2. Copies MiniSupport.dylib into Payload/sphero.app/Frameworks/.
3. Info.plist: adds NSBluetoothAlwaysUsageDescription (iOS 13+ closes an
   app that uses Bluetooth without it) and UIFileSharingEnabled +
   LSSupportsOpeningDocumentsInPlace (so sphero-mini-log.txt shows up in
   the Files app under "On My iPhone > Sphero").
4. Writes a new IPA. It is unsigned: sign it with any IPA signing service (or any
   sideloading signer), which signs the dylib too.
"""
import os
import plistlib
import shutil
import struct
import sys
import tempfile
import zipfile

LC_LOAD_DYLIB = 0x0C
MH_MAGIC_64 = 0xFEEDFACF
DYLIB_PATH = b"@executable_path/Frameworks/MiniSupport.dylib"
DYLIB_NAME = "MiniSupport.dylib"


def add_load_dylib(path):
    with open(path, "rb") as f:
        data = bytearray(f.read())
    magic, cputype, _, _, ncmds, sizeofcmds, _, _ = struct.unpack_from("<IiiIIIII", data, 0)
    if magic != MH_MAGIC_64:
        sys.exit("app binary is not a thin 64-bit Mach-O (magic %08x)" % magic)
    hdr = 32
    # walk the load commands: already injected? where does __TEXT's first section start?
    off = hdr
    first_section = None
    for _ in range(ncmds):
        cmd, size = struct.unpack_from("<II", data, off)
        if cmd == LC_LOAD_DYLIB:
            name_off = struct.unpack_from("<I", data, off + 8)[0]
            name = bytes(data[off + name_off: off + size]).split(b"\0")[0]
            if name == DYLIB_PATH:
                print("binary already loads MiniSupport.dylib")
                return False
        if cmd == 0x19:  # LC_SEGMENT_64
            segname = bytes(data[off + 8: off + 24]).split(b"\0")[0]
            nsects = struct.unpack_from("<I", data, off + 64)[0]
            if segname == b"__TEXT":
                for i in range(nsects):
                    s = off + 72 + i * 80
                    sect_off = struct.unpack_from("<I", data, s + 48)[0]
                    if sect_off and (first_section is None or sect_off < first_section):
                        first_section = sect_off
        off += size
    end = hdr + sizeofcmds
    assert off == end, "load commands don't add up"

    name = DYLIB_PATH + b"\0"
    cmdsize = (24 + len(name) + 7) & ~7
    if first_section is None or end + cmdsize > first_section:
        sys.exit("not enough room after the load commands")
    if any(data[end:end + cmdsize]):
        sys.exit("the space after the load commands is not empty")

    # cmd, cmdsize, name offset, timestamp, current version, compatibility version
    cmd = struct.pack("<IIIIII", LC_LOAD_DYLIB, cmdsize, 24, 0, 0x10000, 0x10000)
    cmd += name
    cmd += b"\0" * (cmdsize - len(cmd))
    data[end:end + cmdsize] = cmd
    struct.pack_into("<II", data, 16, ncmds + 1, sizeofcmds + cmdsize)
    with open(path, "wb") as f:
        f.write(data)
    print("added LC_LOAD_DYLIB (%d bytes, %d bytes of room were free)" % (cmdsize, first_section - end))
    return True


def patch_plist(path):
    with open(path, "rb") as f:
        pl = plistlib.load(f)
    fmt = plistlib.FMT_BINARY
    with open(path, "rb") as f:
        if f.read(6) != b"bplist":
            fmt = plistlib.FMT_XML
    msg = "Sphero uses Bluetooth to connect to your robot."
    pl.setdefault("NSBluetoothAlwaysUsageDescription", pl.get("NSBluetoothPeripheralUsageDescription", msg))
    pl.setdefault("NSBluetoothPeripheralUsageDescription", msg)
    pl["UIFileSharingEnabled"] = True
    pl["LSSupportsOpeningDocumentsInPlace"] = True
    with open(path, "wb") as f:
        plistlib.dump(pl, f, fmt=fmt)
    print("Info.plist: Bluetooth permission text + Files app access added")


def main():
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    ipa, dylib, out = sys.argv[1:]
    work = tempfile.mkdtemp(prefix="mini-ipa-")
    try:
        with zipfile.ZipFile(ipa) as z:
            for info in z.infolist():
                name = info.filename
                if name.startswith("/") or ".." in name.split("/"):
                    sys.exit("unsafe path in IPA: " + name)
            z.extractall(work)
        payload = os.path.join(work, "Payload")
        apps = [d for d in os.listdir(payload) if d.endswith(".app")]
        if len(apps) != 1:
            sys.exit("expected one .app in Payload, found %r" % apps)
        app = os.path.join(payload, apps[0])
        with open(os.path.join(app, "Info.plist"), "rb") as f:
            exe = plistlib.load(f)["CFBundleExecutable"]

        add_load_dylib(os.path.join(app, exe))
        os.makedirs(os.path.join(app, "Frameworks"), exist_ok=True)
        shutil.copyfile(dylib, os.path.join(app, "Frameworks", DYLIB_NAME))
        os.chmod(os.path.join(app, "Frameworks", DYLIB_NAME), 0o755)
        patch_plist(os.path.join(app, "Info.plist"))

        if os.path.exists(out):
            os.remove(out)
        with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
            for root, dirs, files in os.walk(work):
                dirs.sort()
                for fn in sorted(files):
                    full = os.path.join(root, fn)
                    rel = os.path.relpath(full, work)
                    info = zipfile.ZipInfo.from_file(full, rel)
                    info.compress_type = zipfile.ZIP_DEFLATED
                    st = os.stat(full)
                    info.external_attr = (st.st_mode & 0xFFFF) << 16
                    with open(full, "rb") as f:
                        z.writestr(info, f.read())
        print("wrote", out)
    finally:
        shutil.rmtree(work, ignore_errors=True)


if __name__ == "__main__":
    main()
