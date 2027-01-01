# Changelog

Each entry is an installable build; `versionCode` rises with every one.

## v62 (1471)
Fixes
- Reaching level 31 ("maximum level") could wipe the village. Level 30 is now the last level.
- The game keeps backups of saves, including when a much smaller save would replace a bigger one.
- Crash when upgrading the Cave storage past its last picture.
- Chest icon stuck over Gran and Ugga; Ugga's finished quests can be claimed by tapping her.
- "Feed a creature" quests count feeding at the home.
- Decorations: every creature has three favourites (cheapest first), boosts work, larger reach (6 tiles, 8 for big ones).
- Clean and play boosts light up and last about two hours.

Balance and screens
- Diets: bird, Crocopup and whale eat leaves; Zeaver eats fish. Traps upgrade with the creature's food, much cheaper.
- Bearowl eats 15 berries. Illustrated guide. Polished save-slot boards on the title screen.
- Includes the earlier builds after v21 (title-screen slots, play log export, play and tap fixes).

Build
- The app code is now `smali/` (needs `smali`); Java, `javac` and `dalvik-exchange` are no longer used. Needs `py7zr`.

## v21 (1420) economy overhaul
- New price ladder for homes, traps, caves; no build/upgrade/trap longer than 12 h.
- Food chain rebalanced so every home returns more value than it eats; material values unified (Sticks 54 -> 12).
- Berry bush upgrades paid in coins (were 50/100/200 crystals).
- Rewards re-sized: quests, levels, daily bonus, achievements (coins), rock/tree removal price, hurry costs.
- Not tested on device: achievement coin rewards, bush upgrades in coins.

## v20 (1410) launch page
- Slot panel removed from the launch page (slots live in Settings only). Rovio account buttons stay hidden.
  The launch-page script is replaced inside the APK (`splash_wrapper.lua`).

## v15-v19 save slots and launch page experiments
- 3 save slots with an in-game menu, switching without restart. Launch-page panel attempts (removed in v20).

## v12-v14 balance and XP
- Editable balance knobs, XP scaling above level 11.

## v1-v11 first working offline build
- Embedded server, manifest/native patches, crash guard, NPC and quest fixes, upgrade cost fixes, full-screen.
