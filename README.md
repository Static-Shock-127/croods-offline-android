# croods-offline-android

Unofficial, non-commercial **game-preservation** tooling. It turns **your own legitimate copy** of
*The Croods* (Rovio, Android v1.3.1, package `com.rovio.croods`) into one self-contained APK that plays
**fully offline** on a phone: no PC server, no emulator, no extra app.

> This repository contains **only tooling** (build script, Java and Lua patches, balance tables, docs).
> It contains **no** Rovio or DreamWorks files: no original APK, no modified APK, no game scripts, images or audio.
> You must supply your own copy of the game. Read [DISCLAIMER.md](DISCLAIMER.md).

Built on the fan project [croods-revival](https://github.com/Shelldock1/croods-revival) by Shelldock1, which
provides the reconstructed server data tables. Check that project for its own terms.

## What you get
- Offline play: a port of the fake Rovio server runs inside the app on `127.0.0.1:18734`.
- Works on modern Android (target SDK raised, full-screen, notch aware).
- Fixes for offline play (stuck NPCs and quests, upgrade costs not deducted).
- **3 save slots**, shown on the title screen, with automatic backups.
- Rovio account buttons hidden on the launch page.
- A full **economy overhaul** (prices, build times capped at 12 h, production, rewards). Numbers are in `patches/economy.py`.
- Crash/diagnostic reports written to Downloads after an abnormal exit.

## Quick start (about 15 minutes)
1. Install the tools: see [docs/SETUP.md](docs/SETUP.md), then run `./check_env.sh`.
2. Get the files:
   ```
   git clone https://github.com/Shelldock1/croods-revival     # data tables, needed once
   ```
   plus your own `the_croods_1.3.1.apk` (SHA-256 `2f754150addfb7c7d900c6dcdb3f0849c95f60b980f1863b5c35ded9b0653801`).
3. Build:
   ```
   python3 build_phone.py --apk the_croods_1.3.1.apk --repo ./croods-revival --out The_Croods_Offline.apk
   ```
4. Copy `The_Croods_Offline.apk` to the phone and install it (see [docs/SETUP.md](docs/SETUP.md#install-on-the-phone)).

## Documentation
| File | What is in it |
|---|---|
| [docs/SETUP.md](docs/SETUP.md) | Tools, build, install, update, keystore |
| [docs/HOW_IT_WORKS.md](docs/HOW_IT_WORKS.md) | Architecture: what each file does and why |
| [docs/BALANCE.md](docs/BALANCE.md) | How to change prices, times and rewards |
| [docs/GIT_WORKFLOW.md](docs/GIT_WORKFLOW.md) | Branches, applying or undoing a change, releasing |
| [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) | Build and runtime problems, reading reports |
| [CHANGELOG.md](CHANGELOG.md) | What changed in each version |

## Limits (honest list)
- The phone must support running 32-bit ARM applications (`armeabi-v7a`). If your device is 64-bit-only and lacks native 32-bit support, you may need a compatibility solution such as Armbat to run the game.
- Tested by the author on one phone (Android 17). The sandbox used to write the code cannot run the game, so every behaviour change needs a test on a real device.
- Not tested on device: achievement coin rewards and berry-bush upgrades paid in coins (see CHANGELOG).
