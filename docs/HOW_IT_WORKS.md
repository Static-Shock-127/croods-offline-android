# How it works

The original game needs Rovio's servers (login, save storage, game data, store). They are gone. This project makes the
game talk to a tiny server **inside the app itself** instead.

## Pieces
| Piece | File | Job |
|---|---|---|
| Build script | `build_phone.py` | Takes the original APK and produces the patched, aligned, signed APK |
| Manifest patch | `axml_patch.py` | Edits the binary `AndroidManifest.xml` (target SDK 24, our Application class, `android.max_aspect` for full screen, versionCode) |
| Native patch | `arm_patch.py` | ARM version of a crash guard in `libCroods.so` (`GameLua::update`): logs Lua errors instead of aborting |
| App hook | `smali/.../Boot.smali` | `Application` subclass: starts the server before the game, installs the guards |
| Server | `smali/.../LocalServer.smali` | Port of the fake Rovio server on `127.0.0.1:18734`; serves routes, data tables, the `IAP` script, saves |
| Save slots | `smali/.../SaveSlots.smali` | 3 save folders; slot 1 = `offline_saves`, 2 and 3 = `offline_saves_s2` / `_s3` |
| Diagnostics | `smali/.../Diag.smali` | Writes the report to Downloads after an abnormal exit |
| Crash guards | `MainGuard.smali`, `Cutout.smali` | Swallows harmless main-thread permission errors; full-screen over notches |
| Lua patches | `patches/*.lua` | Run inside the game engine (see below) |
| Economy | `patches/economy.py`, `patches/rebalance.py`, `patches/balance.txt` | Rewrite the CSV data tables at build time |
| Script packer | `tools/pack_script.py` | Wraps a plain Lua file the way the game stores scripts (7z + AES) |

## Startup order (verified from device logs)
1. Cold start: `/confirm`, `/content/embed/gameList/`, `/identity/2.0/access`, config, `/identityLevel2/refresh`,
   `profile/own`, `/content/embed/popup/`. Then the **splash screen** appears.
2. When the player presses Play: `/identityLevel2/time`, the asset list, `GET /storage/state` (the save), `/cdn/IAP`.
3. The downloaded `IAP` Lua script runs **after** the splash. Our gameplay patches are appended to it.

Consequence: anything that must change the splash screen cannot ride on `IAP`. That is why
`patches/splash_wrapper.lua` **replaces** `assets/data/scripts/UI/LoginScreen.lua` inside the APK; the original compiled script is
kept next to it as `LoginScreen_orig.lua` and loaded first.

## Game scripts
The game's Lua is compiled 5.1 bytecode stored as AES-256-CBC (zero IV) over a 7z archive. `tools/pack_script.py` can write
such a file from plain source (the native loader accepts source; confirmed on a device).
Inside patches:
- Only `base`, `table`, `string`, `math` exist (no `io`, no `os`).
- Bare global names are unreliable. Use `_G.name` or `rawget(env, name) or _G[name]`.
- Patches must be idempotent (flag on the class table) and wrapped in `pcall`.

## Save slots
- Settings has a "Save slots" popup (`patches/game.lua`). Switching uploads the running save with a command in the save
  "hash" field (`croods-cmd:switch:N` or `croods-cmd:new:N`), then uses the game's own sign-out / sign-in path to reload
  without restarting the app.
- The server applies the command on the **next load** (`GET /storage/state`), so everything uploaded before goes to the old slot.
- Slot info (`_G.CROODS_SLOTS`) is prepended to the `IAP` script by the server each time it flips.

## Data tables
`croods-revival` provides reconstructed CSV tables (the originals were server side). `build_phone.py` copies them into
`assets/offline/files/`, applies `rebalance.py` (knobs in `balance.txt`) and then `economy.py` (full overhaul). See
[BALANCE.md](BALANCE.md).

## What gets copied from the original APK
Everything except `META-INF/` (old signature) and `lib/x86/`. Nothing from the original APK is stored in this repository.

## Changes after v21
Table changes: `patches/tables.json`. Creature diets inside the game script: `tools/patch_gamescript.py`. App code: `smali/`.
