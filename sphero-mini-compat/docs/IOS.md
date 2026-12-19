# iOS: Sphero 3.5.5

## You need

- Your own decrypted copy of the Sphero **3.5.5** IPA (`cryptid 0`; an IPA
  pulled from the App Store on a device is encrypted and won't work).
- Python 3.
- A way to sign and install IPAs: a free Apple ID with a sideloading tool
  (AltStore, Sideloadly), a paid developer account, or an IPA signing service.

## Patch

```bash
python3 -I ios/inject.py sphero_3.5.5.ipa ios/prebuilt/MiniSupport.dylib sphero-mini.ipa
```

`inject.py`:

1. adds a load command for `@executable_path/Frameworks/MiniSupport.dylib` to
   the app binary, in the free space after its existing load commands (the
   app's code is not changed);
2. copies the dylib into `Payload/sphero.app/Frameworks/`;
3. adds the Bluetooth permission text iOS 13+ requires, and Files-app access
   so the log can be read;
4. writes an unsigned IPA.

Sign `sphero-mini.ipa` with your signing tool. It signs the dylib too.

## Using it

- Allow Bluetooth when asked. Wake the Mini (shake it, or put it on its
  charger) and connect from the game as usual.
- **First-launch lag:** the very first launch after a fresh install runs
  very slowly (game commands arrive about a second apart). Force-quit the
  app and open it again; later launches are smooth. When updating, install
  the new build over the old app rather than deleting it first.
- **Redeem codes:** `ALLTRICKS`, `CORES100` (1–9999), `XP60` (1–9999),
  `TOKENS5` (1–254), a trick id (spaces and dashes ignored, e.g.
  `CHARIOTSPIN`), or any other code for the next of the four code-only tricks
  (the game takes one trick per answer, so enter a code four times for all).

## Logs

`sphero-mini-log.txt`, in the Files app under On My iPhone > Sphero.
Normal driving shows `game ->` lines about 33 ms apart. A `link:` line every
15 s means commands had to wait for the Mini.

## Building the dylib (Linux, no Xcode)

Needs clang-18 and lld-18 (`apt install clang-18 lld-18`).

```bash
ios/build.sh     # writes ios/build/MiniSupport.dylib
```

It compiles `ios/src/*.c` for arm64 iOS 12+ and links against the
hand-written stubs in `ios/tbd/` instead of the iOS SDK. If you call a new
libc, Foundation or Objective-C runtime function, add its symbol to the right
`.tbd` file or the link fails.

The code is plain C that uses the Objective-C runtime directly
(`objc_msgSend`, `class_addMethod`, `method_setImplementation`), so no
Objective-C compiler support or headers are needed.

| File | Job |
|---|---|
| `hooks.c` | Runs at load. Swaps methods in the app's RobotKit/Unity bridge, rewrites the dead soul-server URL |
| `link.c` | CoreBluetooth: scan for `SM-…`, connect, handshake, write queue with flow control |
| `v2packet.c` | Mini (v2) packet encode/decode |
| `vsphero.c` | The virtual Sphero 2.0: v1 commands in, Mini commands out, v1 replies back |
| `tricks.c` | Macro and orbBasic runner for tricks |
| `redeem.c` | Answers redeem-code requests in memory (NSURLProtocol) |
| `log.c` | The log file |
