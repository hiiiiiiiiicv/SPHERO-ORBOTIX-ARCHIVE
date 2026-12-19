# Sphero Mini compatibility patches

Patches that let some old, discontinued Sphero apps drive a **Sphero Mini**,
a robot they were never written for.

This package holds **only the patch code and documentation**. It does not
contain any Sphero app, game data or artwork. Bring your own copy of the app
and patch it on your own computer.

Not affiliated with or endorsed by Sphero, Inc. "Sphero" is their trademark.
The apps belong to Sphero; this project only adds a translation layer to them.

## What works

| App | Platform | What works with a Mini |
|---|---|---|
| Sphero 3.5.6 (`orbotix.sphero`) | Android | Connect, drive, colour, aim, sensors and collisions (speed/distance missions, XP), tricks (macros and orbBasic), offline redeem codes |
| Sphero 3.5.5 | iOS (sideloaded) | Connect, drive, colour, aim, sensors, collisions, tricks, offline redeem codes |
| Exile 1.1.2 (`com.orbotix.exile`) | Android | Playable: the ball is held in the hand and tilted to steer |

Known differences from a real Sphero 2.0:

- The Mini can't turn its stabilisation off, so tricks that rely on that look
  a little different.
- The Mini's tilt sensor sits on the inner drive cart, which rolls inside the
  shell. For Exile, forward/back tilt is worked out from how far the wheels
  roll. It works, but the cart still rolls a little in the shell.
- Sphero's servers are gone. Redeem codes are answered on the device (see
  [docs/HOW-IT-WORKS.md](docs/HOW-IT-WORKS.md#redeem-codes)).

## Quick start

- **Android** (Sphero 3.5.6 or Exile 1.1.2): see [docs/ANDROID.md](docs/ANDROID.md).
  One script: `android/patch_android.sh sphero|exile <original> <output>`.
- **iOS** (Sphero 3.5.5): see [docs/IOS.md](docs/IOS.md).
  One script: `python3 ios/inject.py <original.ipa> ios/prebuilt/MiniSupport.dylib <output.ipa>`,
  then sign the IPA.

How the translation works, and the Mini's quirks:
[docs/HOW-IT-WORKS.md](docs/HOW-IT-WORKS.md).
Patching another old Sphero app: [docs/ADDING-OTHER-APPS.md](docs/ADDING-OTHER-APPS.md).

## Safety

- Nothing the app sends goes to the Mini unchanged. Every command is
  translated by a "virtual Sphero" that understands the old protocol.
- Firmware updates, flashing and jump-to-bootloader requests from the apps
  are answered with "up to date" or refused, and never reach the Mini.

## Layout

```
android/
  patch_android.sh     one-step patcher (apktool + uber-apk-signer)
  src/                 Java source of the Mini support (com.orbotix.unity.mini)
  prebuilt/smali/      that source, compiled and disassembled, ready to drop in
  prebuilt/SpheroMiniOffline.dll   offline redeem codes (built from offline/)
  offline/OfflineCodes.cs
  tools/add_hooks.py         hooks for the Sphero app
  tools/add_hooks_exile.py   hooks for Exile
  tools/patch_redeem/        .NET tool that hooks the redeem-code method
ios/
  src/                 C/Objective-C runtime source of MiniSupport.dylib
  tbd/                 hand-written iOS SDK stubs (builds on Linux, no Xcode)
  build.sh             builds the dylib
  inject.py            adds the dylib to an IPA
  prebuilt/MiniSupport.dylib
docs/
```

## License

No license has been chosen yet; add one before publishing.
