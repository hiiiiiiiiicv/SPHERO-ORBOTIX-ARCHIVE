# Android: Sphero 3.5.6 and Exile 1.1.2

## You need

- Your own copy of the original app:
  - Sphero **3.5.6** (`orbotix.sphero`), as an `.apk`
  - Exile **1.1.2** (`com.orbotix.exile`), as an `.xapk` (APK + game data), or
    the `.apk` plus its `main.86.com.orbotix.exile.obb` file
- Java 11 or newer, Python 3, `zip`/`unzip`
- [apktool](https://github.com/iBotPeaches/Apktool/releases) 2.9 or newer
  (tested with 2.12.1), saved as `android/apktool.jar`
- [uber-apk-signer](https://github.com/patrickfav/uber-apk-signer/releases)
  (tested with 1.3.0), saved as `android/uber-apk-signer.jar`
- Optional, Sphero app only: the [.NET 8 SDK](https://dotnet.microsoft.com/download),
  for offline redeem codes. Without it everything else still works.

The jars can live anywhere if you set `APKTOOL=/path/apktool.jar` and
`SIGNER=/path/uber-apk-signer.jar`.

Tested on Linux. On macOS it should work as is; on Windows use WSL.

## Patch

```bash
cd android
./patch_android.sh sphero sphero-3-5-6.apk sphero-mini.apk
./patch_android.sh exile  Exile_1.1.2.xapk  exile-mini.xapk
```

The script decodes the APK, adds the Mini code (`prebuilt/smali`), hooks the
app's Bluetooth code, rebuilds and signs it with a debug key. For an `.xapk`
input with an `.xapk` output, the game data is packed back in. With an `.apk`
output, the `.obb` is copied next to it.

## Install

1. Uninstall the original app first: Android refuses an update signed with a
   different key. (On the Sphero app this loses its saved progress.)
2. Sphero app: install the `.apk`.
3. Exile:
   - Install the `.xapk` with an XAPK installer (for example APKPure's), or
   - install the `.apk` and copy the `.obb` to
     `Android/obb/com.orbotix.exile/main.86.com.orbotix.exile.obb`
     (the file size is checked; without it the game tries to download its
     data from Google Play, which fails).
4. Turn on Bluetooth and Location (Android needs Location for Bluetooth LE
   scans). Wake the Mini by shaking it or putting it on its charger.

## Using it

- **Sphero app:** connect as usual. The Mini shows up as a Sphero 2.0. Progress
  is saved on the tablet.
- **Exile:** tap Retry on the connect screen to scan. Hold the ball in your
  hand; tilt left/right and forward/back to steer. The first few seconds of
  tilting are used to work out which way your ball's axes turn.
- **Redeem codes** (Sphero app, if patched with dotnet): `ALLTRICKS`,
  `CORES100` (1–9999), `XP60` (1–9999), `TOKENS5` (1–254), a trick id, or any
  other code for every code-only trick.

## Logs

The log is written to logcat (tag `SpheroMini`) and to
`Android/data/<package>/files/sphero-mini-log.txt`. It's the first thing to
look at when something goes wrong.

## Building the Mini code from source

`prebuilt/smali` is made from `src/`. To rebuild it you also need:
`android-all.jar` (Maven: `org.robolectric:android-all:6.0.1_r3-robolectric-r1`),
`dx.jar` (Maven: `com.jakewharton.android.repackaged:dalvik-dx:14.0.0_r21`),
and the Sphero app's own classes as a jar (`d2j-dex2jar` on its
`classes.dex`), because a few classes call into it.

```bash
javac --release 8 -cp android-all.jar:app-classes.jar -d classes $(find src -name '*.java')
java -cp dx.jar com.android.dx.command.Main --dex --min-sdk-version=14 --output=mini.dex classes
mkdir tiny && cp mini.dex tiny/classes.dex && (cd tiny && zip ../tiny.apk classes.dex)
java -jar apktool.jar d -f --no-res -o tinyout tiny.apk
rm -rf prebuilt/smali/com/orbotix/unity/mini
cp -r tinyout/smali/com/orbotix/unity/mini prebuilt/smali/com/orbotix/unity/
```

Use apktool's disassembler as above (dex2jar's writes float constants apktool
rejects).

The redeem DLL is built from `offline/OfflineCodes.cs` against the app's own
`Managed/*.dll` files (C# 5, .NET 2.0 profile):

```bash
dotnet <sdk>/Roslyn/bincore/csc.dll -nostdlib -noconfig -target:library -langversion:5 \
  -out:SpheroMiniOffline.dll -r:mscorlib.dll -r:System.dll -r:System.Core.dll \
  -r:UnityEngine.dll -r:Assembly-CSharp.dll -r:Assembly-CSharp-firstpass.dll \
  -r:SpheroUnityPlugin-Internal.dll offline/OfflineCodes.cs
```
