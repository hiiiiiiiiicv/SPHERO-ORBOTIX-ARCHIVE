# How it works

## The idea: a virtual Sphero 2.0

The old apps speak the original Sphero's protocol ("v1") to a Sphero 1.0/2.0
over Bluetooth Classic or a first-generation LE link. The Mini speaks the
newer "v2" protocol over Bluetooth LE and isn't recognised by the apps at all.

Rewriting the apps isn't practical, so the patch inserts a small layer
between the app's robot SDK and the radio:

```
game  --v1 packets-->  VirtualSphero  --v2 packets-->  Sphero Mini
game  <--v1 replies--  VirtualSphero  <--v2 replies--  Sphero Mini
```

`VirtualSphero` (Java on Android, `vsphero.c` on iOS) pretends to be a
**Sphero 2.0, model 2, firmware 1.50**. It answers info questions itself
(version, Bluetooth name, battery) and translates commands that have a Mini
equivalent. Anything else is answered "OK" without touching the robot.
Nothing from the game is ever sent to the Mini unchanged.

Why a Sphero 2.0: for robots older than model 3, the Sphero app keeps level,
XP and cores in a file on the device instead of in the robot's firmware, so
no firmware save data has to be emulated.

## Where the hooks go

| App | SDK | Hook points |
|---|---|---|
| Sphero 3.5.6 Android | Unity + `com.orbotix.unity.UnityBridge` (Java) | bridge methods that scan, connect and send; firmware bridge |
| Sphero 3.5.5 iOS | Unity + RobotKit (Obj-C), `RKUNBridge`, `FKUnityBridge` | `getRobotForId:` returns a stand-in robot; discovery agents also scan for `SM-` |
| Exile 1.1.2 Android | old Orbotix SDK (`orbotix.robot.base/internal`) over a Bluetooth serial socket | `RobotProvider.findRobots`, the connect thread in `DeviceConnection`, `DeviceSession` streams |

For Exile, the SDK wants a byte stream. The patch gives it in-memory streams:
bytes the SDK writes go to VirtualSphero, and its replies come back as v1
packets (`FF FF …`) and async messages (`FF FE …`).

Every hook catches its own errors, so a problem in the Mini code can't crash
the game; it is logged instead.

## Mini (v2) packets

```
8D  flags  did  cid  seq  data…  chk  D8
```

- `flags` 0x0A for a command that wants a reply; bit 0x01 marks a response.
  Responses echo the sequence number and carry an error code.
- `chk` = 0xFF − (sum of the bytes between `8D` and `chk`) & 0xFF.
- `8D`, `D8` and `AB` inside the packet are escaped as `AB, byte & ~0x88`.
- Before commands, the link writes `usetheforce...band` to the anti-DoS
  characteristic, then wakes the Mini.

Commands used:

| v1 (game) | Mini (v2) |
|---|---|
| Roll 0x02/0x30 | drive with heading 0x16/0x07 |
| RGB LED 0x02/0x20, back LED 0x02/0x21 | user LEDs 0x1A/0x0E |
| Set heading 0x02/0x01 | reset yaw 0x16/0x06 |
| Raw motors 0x02/0x33 | raw motors 0x16/0x01 (mode 0 off, 1 forward, 2 reverse) |
| Data streaming 0x02/0x11 | sensor mask 0x18/0x00 + 0x18/0x0C; data 0x18/0x02 becomes v1 async id 3 |
| Collision detection 0x02/0x12 | 0x18/0x11; events 0x18/0x12 become v1 async id 7 |
| Sleep, ping, version, battery | answered locally / power commands |

## Quirks of the Mini

- **No stabilisation off.** The Mini rejects 0x16/0x0C with error 2. Where a
  game relies on it (Exile: "hold the ball and tilt it"), the patch sends raw
  motors off instead, so the ball goes limp.
- **Tilt sensor on the cart.** The IMU is on the inner drive cart. When the
  ball is held and tilted forward/back, the cart rolls inside the shell and
  stays level, so pitch reads ~0. With stabilisation "off", the patch reads
  the locator (odometry): the shell's nose-down angle = distance rolled /
  21 mm shell radius. It adds that to pitch and rotates the accelerometer's
  y/z by it. Which way the yaw axis turns and the sign of pitch are learned
  from the first 20 samples. Left/right tilt is unaffected.
- **Macros.** The Mini doesn't run v1 macros or orbBasic. The game uploads
  them as to an original ball (v1 0x50–0x58, 0x60–0x63); they are kept on
  the phone and played by a macro runner and a small orbBasic interpreter
  that drive the Mini. Only the temporary macro (id 255) is played; the app
  also saves macro 253 at connect, which is logged and ignored.
- **Firmware.** The apps would like to update an old Sphero's firmware. The
  firmware bridge always reports "up to date"; flash and bootloader requests
  are refused and never reach the Mini.
- **iOS writes.** Write-with-response made driving lag. The link uses
  write-without-response with a window of 2 commands awaiting the Mini's
  reply (150 ms timeout); waiting commands are coalesced by type, so only
  the newest drive command is sent.

## Dead servers

- **Soul server (iOS).** On connect the iOS app asks
  `developer.gosphero.com` for the robot's saved soul. That server is gone
  and the request hung, leaving the app stuck at "connected". The dylib
  points that one request at an address that fails at once, so the app
  uses its default soul and saves it locally.

### Redeem codes

Codes went to `…/codes.php?action=redeem&code=…`, which no longer exists.

- **Android:** the game's C# is in `Assembly-CSharp.dll` (Mono).
  `CodeRedemptionManager.GenerateCodeURL` is patched with Mono.Cecil to call
  `SpheroMiniOffline.OfflineCodes.RedeemUrl`, which writes the JSON the server
  used to send to a file and returns a `file://` URL. The game's own
  download/parse/reward code then runs unchanged.
- **iOS:** the C# is compiled to native code (IL2CPP), so the same trick
  isn't possible. An `NSURLProtocol` subclass answers the request in memory
  with HTTP 200 and the same JSON.
