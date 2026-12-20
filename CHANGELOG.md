# Changelog

Each entry is an installable build; `versionCode` rises with every one.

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
