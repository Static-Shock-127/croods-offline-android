# Changing the balance

All numbers are applied at **build time** to the CSV data tables. Change them, rebuild, install over the old version.
A running game keeps buildings already placed (their timers were fixed when they started); new builds use the new numbers.

## Two layers
1. `patches/balance.txt` (`KEY = value` lines, read by `rebalance.py`): berry bush cycle and yield, eating time, wild creature visit
   time, Thunk respawn hours, XP curve scaling. Edit the numbers; do not remove keys.
2. `patches/economy.py` (constants at the top): runs after layer 1 and overwrites homes, traps, creature feeding, caves, bush
   upgrade prices, material values, hurry costs, quest/level/daily/achievement rewards, rock/tree removal price.
   The home keys in `balance.txt` (HOME_*, BUILD_*, TRAP_*) are therefore superseded by `economy.py`.

## Main knobs in `economy.py`
| Constant | Meaning |
|---|---|
| `HOME_COST` | Build price of each creature's home (coins) in unlock order; `None` = the crystal home (Bearowl, `BEAROWL_ROVIOS`) |
| `L2_MULT`, `L3_MULT` | Upgrade prices as a multiple of the build price |
| `BUILD_MIN`, `UP2_FACTOR`, `UP3_FACTOR`, `MAX_MIN` | Build time in minutes, upgrade time factors, hard cap (720 = 12 h) |
| `CYCLE_MIN`, `FEED`, `OUT` | Minutes per production cycle, food eaten per cycle, items produced per cycle |
| `OUT_L2`, `OUT_L3`, `CAP_CYCLES` | Output growth on upgrades, storage measured in cycles |
| `VALUE` | Coin value of each material (also its shop price). Keep the food chain profitable |
| `TRAP_*` | Trap prices, build and trap times, level-up material value |
| `CAVE_*`, `BUSH_COINS` | Cave upgrade costs / rewards, berry bush upgrade prices |
| `HURRY_CURVE` | Seconds to crystals for speeding things up |
| `DAILY_COINS`, `LEVEL_COIN_BASE`, `ROVIO_LEVELS`, `ACH_COINS`, `QUEST_COIN_SHARE` | Coin and crystal rewards |

Rule of thumb used by the current numbers: a home must return more coin value per cycle (`OUT * VALUE[output]`) than the food it eats
(`FEED * VALUE[food]`), roughly 1.25x to 1.5x.

## Checks after editing
```
python3 - <<'PY'
import sys; sys.path.insert(0, 'patches')
import economy
print(economy.HOME_COST, economy.BUILD_MIN)
PY
```
Build, then confirm every CSV keeps its row and column count (the game parses them by position) and that no cell is empty.
