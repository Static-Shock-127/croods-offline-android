# Troubleshooting

## Build
| Message | Cause / fix |
|---|---|
| `MISSING ...` from `check_env.sh` | Install that tool (see SETUP.md) |
| `this is not The Croods 1.3.1 APK ...` | The APK is not the 1.3.1 file the script was written for. Use the exact file (SHA-256 in README) |
| `javac: error` about `android.jar` | Install the API 23 jar or fix its path in `compile_java()` |
| `dalvik-exchange: command not found` | Install `dalvik-exchange` (or point the script at `dx`/`d8`) |
| Port check assertion | `PORT` in `build_phone.py` must match `LocalServer.java` (18734) |
| "Picked up JAVA_TOOL_OPTIONS" lines | Harmless; run with `JAVA_TOOL_OPTIONS= _JAVA_OPTIONS=` to hide them |

## Install
| Message | Fix |
|---|---|
| "App not installed" / conflict | Another version with a different signature is installed. Uninstall it (saves are lost), or build with the original keystore |
| "Downgrade" error | `NEW_VCODE` is not higher than the installed one |
| "Incompatible" / does not run | The phone has no 32-bit ARM support |

## In the game
- **Report file:** crash, force-stop or an error writes `croods_report_*.txt` to Downloads on the next launch. A normal exit
  writes nothing. If you need a report, force-stop the game once and open it again.
- **What to look for in a report:** `=== previous process exits ===` (did it crash or was it closed), `LUAERR` lines (a Lua error),
  `=== server log ===` (the requests the game made), `=== last java crash ===`.
- **Reports contain your save data.** Do not publish them.
- **Harmless lines:** `getDeviceId SecurityException`, `Key "interval" not found`, 404 for `/catalog3/products` and `/collector/events`.
- **Switching slots does nothing:** make sure you used the Save slots button in Settings and wait for the reload to finish.

## Developing without a phone
The author's sandbox cannot run the game; every game-behaviour change must be tested on a device. Static checks you can run:
`python3 -m py_compile build_phone.py`, `luac5.1 -p patches/*.lua`, `python3 test/test_arm_patch.py <orig.apk>` (needs `unicorn`),
`python3 test/difftest.py <built.apk> <croods-revival>`.
