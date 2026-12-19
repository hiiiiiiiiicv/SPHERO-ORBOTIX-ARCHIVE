# Sphero / Orbotix Archive

Open-source tools for keeping old Sphero (Orbotix) apps and games alive with a
**Sphero Mini**, and a browser battery checker for the Mini. Use them, fork them, build on them.

Not affiliated with or endorsed by Sphero, Inc. "Sphero" is
their trademark. This repository holds only original code and documentation:
no Sphero apps, game data, artwork or sounds. Bring your own copy of an app to patch it.

## What's here

| Folder | What it is |
|---|---|
| [`sphero-mini-compat/`](sphero-mini-compat/) | Patch kit that lets old Sphero apps drive a Sphero Mini: Sphero 3.5.6 (Android), Sphero 3.5.5 (iOS) and Exile 1.1.2 (Android). A "virtual Sphero" translates the old Sphero 2.0 protocol for the Mini, including sensors, collisions, macros, orbBasic tricks and offline redeem codes. See its [README](sphero-mini-compat/README.md). |
| [`browser-apps/mini-battery/`](browser-apps/mini-battery/) | A small page that shows a Sphero Mini's battery level over Web Bluetooth. |

The battery page needs no install: open it through the included `start.cmd`
(Windows) or any local web server, in Chrome or Edge.

## Safety

Nothing an old app sends reaches the Mini unchanged. Firmware update, flashing
and bootloader requests are answered or refused and never reach the ball.

## License

[MIT](LICENSE).
