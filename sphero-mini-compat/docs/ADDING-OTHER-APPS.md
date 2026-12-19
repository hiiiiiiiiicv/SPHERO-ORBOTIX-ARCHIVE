# Adding another old Sphero app

Many retired Sphero/Orbotix apps (Sphero Draw, Colour Grab, The Rolling Dead,
FlappyBall and others) could be made to work the same way. The
recipe below is what was done for the three apps here.

## 1. Find out which SDK the app uses

Decompile it (Android: `apktool d` and [jadx](https://github.com/skylot/jadx);
iOS: `class-dump`, or `strings`/`nm` on the binary) and look for:

| You see | SDK | Model to copy |
|---|---|---|
| `com.orbotix.unity.UnityBridge`, Unity `libunity.so` | Unity plugin over the newer Android SDK | Sphero 3.5.6 (`tools/add_hooks.py`) |
| `orbotix.robot.base.RobotProvider`, `DeviceConnection` | old Orbotix Android SDK (Bluetooth serial) | Exile (`tools/add_hooks_exile.py`, `MiniSdk.java`) |
| `com.orbotix.ConvenienceRobot`, `DiscoveryAgentLE` | newer Android SDK (2.x) | not done yet: hook the discovery agent and the robot's send method, in the same style as `add_hooks.py` |
| iOS `RKRobotDiscoveryAgent`, `RKConvenienceRobot` | RobotKit | Sphero 3.5.5 iOS (`ios/src/hooks.c`) |
| iOS `RKRobotProvider`, `RKDeviceMessenger` | old RobotKit (classic Bluetooth only) | hook the provider and messenger the same way |

## 2. Hook at the narrowest point

Find the few methods that (a) scan for robots, (b) connect, and (c) send a
v1 command or write v1 bytes. Add a hook at the start of each that says "if
this is the Mini, call our code and return". Everything above that point (the
game) stays unchanged.

- **Android:** the `add_hooks*.py` scripts insert a few smali lines at the top
  of a method: call a static method in `com.orbotix.unity.mini.MiniHooks` /
  `MiniSdk`, and return early if it returns true. Copy one and change the
  class and method names.
- **iOS:** `hooks.c` uses `class_getInstanceMethod` + `method_setImplementation`
  in a `__attribute__((constructor))` function, keeping the original IMP to
  call for non-Mini robots. Hook a real class, not an `NSProxy`
  (`RKRobotDiscoveryAgentLE` is one; hook `RKRobotDiscoveryAgent` instead).
- Inject the dylib with `ios/inject.py`. It finds the one `Payload/*.app`
  and its binary from `CFBundleExecutable`, so it works for any thin arm64
  IPA. Fat (armv7 + arm64) binaries need thinning first
  (`lipo -thin arm64`).

## 3. Reuse the virtual Sphero

`VirtualSphero` / `vsphero.c` already handle the v1 commands the apps above
use. For a new app:

1. Turn on the log, connect, and play.
2. Look for lines about unknown or unanswered commands.
3. Add a case for each: answer it locally, or translate it to a Mini command.
   Never forward bytes to the Mini unchanged, and never forward firmware or
   bootloader commands.

## 4. Watch for app-specific assumptions

Things that came up:

- The app checks the model or firmware version to decide features
  (save data on the robot vs. on the phone, firmware updates). Pick the
  version you report with care.
- The app relies on "stabilisation off" (hand-held control). The Mini
  refuses it; see the tilt workaround in [HOW-IT-WORKS.md](HOW-IT-WORKS.md).
- The app calls a dead server and waits forever. Find the request and make
  it fail fast, or answer it locally.
- The app needs data downloaded from the store (OBB files on Android).
- The app needs location permission for Bluetooth LE scans on Android, which
  an old app targeting a pre-LE SDK never asked for. `add_hooks_exile.py`
  adds it to the manifest.

## Respect the apps

These apps are still Sphero's copyrighted work. Share your patch code and
instructions, not patched copies of the apps.
