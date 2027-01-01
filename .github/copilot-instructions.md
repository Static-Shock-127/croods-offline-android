# Instructions for Copilot (project rules)

This repo builds an offline Android APK of *The Croods* (Rovio, v1.3.1) from the user's own copy of the game.
It is unofficial, non-commercial preservation tooling. Read README.md and DISCLAIMER.md first.

## Hard rules
- NEVER add, commit or paste: signing keys (`*.keystore`, `*.jks`, passwords), APK/DEX files, or any Rovio/DreamWorks
  file (game scripts, images, audio, the original APK). They are in `.gitignore`; keep it that way.
- Do not change the APK signing key or `applicationId` (`com.rovio.croods`); updates must keep working and saves must survive.
- Never bump `NEW_VCODE` in `build_phone.py` downward; each build that ships must have a higher versionCode.
- You cannot run the game. Say so when a change affects game behaviour and ask the owner to test on the phone.

## Layout
- `build_phone.py` builds, aligns and signs the APK. `axml_patch.py` edits the binary manifest. `arm_patch.py` patches the native lib.
- `smali/com/croodsoffline/` is the app's own Android code (server, save slots, title-screen slot boards, play log,
  backups). It is assembled with `smali` into `classes2.dex`; there is no Java source for this version.
- `patches/game.lua` holds all in-game fixes. `patches/tables.json` holds table changes applied after `economy.py`.
- `tools/patch_gamescript.py` changes creature diets in the player's own game script at build time.
- `patches/*.lua` run INSIDE the game engine (Lua 5.1 compiled by Rovio's Fusion engine).
- `patches/economy.py` + `patches/balance.txt` hold all balance numbers. Tables are CSV; keep column counts and line endings unchanged.
- `patches/splash_wrapper.lua` replaces the launch-page script; the original is shipped beside it as `LoginScreen_orig.lua`.

## Lua patch rules (these caused real crashes before)
- Bare globals are NOT reliable inside patches. Use `_G.name`, or `rawget(env, name) or _G[name]`. Never use `select`, `error`, `ipairs`, `type` etc. as bare names; localize them from `_G`.
- Patches must be idempotent (guard with a flag on the class table) and wrapped in `pcall`.
- Do not rely on `io` or `os`; if `os.time` is used, wrap it in `pcall`.
- Never call the save channel (`Sync.saveAsync`) from the launch page except for an explicit user action.

## Balance rules
- Nothing (build, upgrade, trap) may take longer than 720 minutes (12 h).
- A habitat must return more coin-value than it eats (see `VALUE` and the FEED/OUT tables). Keep the price ladder smooth.
- After any change to `economy.py`, regenerate and check that each CSV keeps the same number of rows and columns.

## Style
- Python 3, standard library plus `cryptography` and `py7zr` only. Keep comments short and factual.
- Write all code, comments, commit messages and documentation in English.
