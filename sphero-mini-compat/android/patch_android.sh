#!/usr/bin/env bash
# Makes an original Android app work with a Sphero Mini.
#
#   ./patch_android.sh sphero  <Sphero 3.5.6 .apk>        <output .apk>
#   ./patch_android.sh exile   <Exile 1.1.2 .apk or .xapk> <output .apk or .xapk>
#
# Needs: Java 11+, Python 3, and two jars (paths can be set with the
# environment variables APKTOOL and SIGNER):
#   apktool.jar            https://github.com/iBotPeaches/Apktool/releases (2.9 or newer)
#   uber-apk-signer.jar    https://github.com/patrickfav/uber-apk-signer/releases
# Optional, for offline redeem codes in the Sphero app: the .NET 8 SDK.
#
# The output is signed with uber-apk-signer's debug key. Uninstall the
# original app first (Android refuses an update signed with another key).
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
APKTOOL="${APKTOOL:-$HERE/apktool.jar}"
SIGNER="${SIGNER:-$HERE/uber-apk-signer.jar}"

usage() {
    sed -n '2,15p' "$0"
    exit 1
}

[ $# -eq 3 ] || usage
APP="$1"
IN="$(cd "$(dirname "$2")" && pwd)/$(basename "$2")"
OUT_DIR="$(cd "$(dirname "$3")" && pwd)"
OUT="$OUT_DIR/$(basename "$3")"
case "$APP" in sphero|exile) ;; *) usage ;; esac
[ -f "$IN" ] || { echo "input not found: $IN"; exit 1; }
for jar in "$APKTOOL" "$SIGNER"; do
    [ -f "$jar" ] || { echo "missing $jar (see the top of this script)"; exit 1; }
done

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

# An .xapk is a zip holding the .apk and the game's data file (.obb).
APK="$IN"
if [[ "$IN" == *.xapk ]]; then
    mkdir "$WORK/xapk"
    (cd "$WORK/xapk" && unzip -q "$IN")
    APK="$(ls "$WORK"/xapk/*.apk | head -1)"
fi

echo "== decoding $(basename "$APK")"
java -jar "$APKTOOL" d -f -o "$WORK/app" "$APK" >/dev/null

echo "== adding the Sphero Mini code"
mkdir -p "$WORK/app/smali/com/orbotix/unity"
rm -rf "$WORK/app/smali/com/orbotix/unity/mini"
cp -r "$HERE/prebuilt/smali/com/orbotix/unity/mini" "$WORK/app/smali/com/orbotix/unity/"

echo "== hooking the app"
if [ "$APP" = sphero ]; then
    python3 "$HERE/tools/add_hooks.py" "$WORK/app"
else
    python3 "$HERE/tools/add_hooks_exile.py" "$WORK/app"
fi

if [ "$APP" = sphero ]; then
    if command -v dotnet >/dev/null 2>&1; then
        echo "== offline redeem codes"
        M="$WORK/app/assets/bin/Data/Managed"
        dotnet run --project "$HERE/tools/patch_redeem" -- \
            "$M" "$HERE/prebuilt/SpheroMiniOffline.dll" "$WORK/Assembly-CSharp.orig.dll"
    else
        echo "== skipping offline redeem codes (no dotnet found; everything else still works)"
    fi
fi

echo "== building and signing"
java -jar "$APKTOOL" b -o "$WORK/unsigned.apk" "$WORK/app" >/dev/null
java -jar "$SIGNER" -a "$WORK/unsigned.apk" -o "$WORK/signed" >/dev/null
SIGNED="$(ls "$WORK"/signed/*.apk | head -1)"

if [[ "$OUT" == *.xapk ]]; then
    [[ "$IN" == *.xapk ]] || { echo "an .xapk output needs an .xapk input"; exit 1; }
    cp "$SIGNED" "$APK"
    rm -f "$OUT"
    (cd "$WORK/xapk" && zip -q -0 -r "$OUT" .)
else
    cp "$SIGNED" "$OUT"
    if [[ "$IN" == *.xapk ]] && ls "$WORK"/xapk/Android/obb/*/*.obb >/dev/null 2>&1; then
        OBB="$(ls "$WORK"/xapk/Android/obb/*/*.obb | head -1)"
        cp "$OBB" "$OUT_DIR/"
        echo "   The game also needs its data file: copy $(basename "$OBB")"
        echo "   to Android/obb/$(basename "$(dirname "$OBB")")/ on the device."
    fi
fi
echo "== done: $OUT"
