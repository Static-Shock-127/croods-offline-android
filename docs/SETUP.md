# Setup, build, install

## 1. What you need
- **Linux** (tested on Debian/Ubuntu). macOS/Windows: use WSL or a Linux VM.
- Python 3.8+ and `pip install -r requirements.txt` (only `cryptography`).
- JDK 8 or newer (`javac`, `keytool`).
- `zipalign`, `apksigner`, `dalvik-exchange` (the `dx` tool) and the Android API 23 `android.jar`.

Debian/Ubuntu:
```
sudo apt install openjdk-17-jdk zipalign apksigner dalvik-exchange libandroid-23-java python3-pip
pip install -r requirements.txt --break-system-packages    # or use a virtualenv
```
Other distributions (Arch, Fedora, ...): install the Android SDK **build-tools** (they contain `zipalign` and `apksigner`; `dx`
is in build-tools up to version 30) and the **platform android-23** package. The build script expects the jar at
`/usr/lib/android-sdk/platforms/android-23/android.jar` and a command named `dalvik-exchange`; if yours differ, edit
`compile_java()` in `build_phone.py` (two lines). This path has not been tested outside Debian.

Run `./check_env.sh` to see what is missing.

## 2. Get the inputs
1. `git clone https://github.com/Shelldock1/croods-revival` (reconstructed data tables; read-only input).
2. Your own copy of the game: `the_croods_1.3.1.apk`. The script checks its SHA-256
   (`2f754150addfb7c7d900c6dcdb3f0849c95f60b980f1863b5c35ded9b0653801`) and refuses any other file.

## 3. Build
```
python3 build_phone.py --apk the_croods_1.3.1.apk --repo ./croods-revival --out The_Croods_Offline.apk
```
Options: `--keystore PATH` (default `croods-phone.keystore` next to the script), `--work DIR` (scratch folder).
Set `TRACE=1` to also inject a Lua call-trace helper from croods-revival (for debugging only).
The last line should read `built The_Croods_Offline.apk <size> bytes`.

Check the result (optional):
```
apksigner verify The_Croods_Offline.apk
zipalign -c -p 4 The_Croods_Offline.apk
aapt dump badging The_Croods_Offline.apk | head -1     # shows versionCode
```

## 4. The signing key (important)
The first build creates `croods-phone.keystore`. Android only updates an installed app if the new APK has the **same signature
and a higher versionCode**. Lose the key and you must uninstall the game to update, which **deletes the saves**.
- Back it up somewhere private. It is in `.gitignore`: **never commit or share it**.
- Set `CROODS_KS_PASS=yourpassword` before the first build to use your own keystore password (otherwise the default
  `croods-offline` is used; anyone with the key file could sign as you, so keep the file private either way).
- Every release you intend to install over an older one needs a bigger `NEW_VCODE` in `build_phone.py`.

## Install on the phone
1. Copy the APK to the phone (USB, cloud drive, or `adb install -r The_Croods_Offline.apk`).
2. Open it from the Files app. Allow "install unknown apps" for that app if Android asks.
3. First time only: if the original game from Google Play is installed with a different signature, uninstall it first.
   (Original-game saves are not usable anyway: the servers are gone.)
4. Updating: install the new APK **over** the old one. Same key plus a higher versionCode keeps your saves.
5. Launch the game. It should reach the splash screen with only the Play button, then the village.

## Reports
After a crash or a force-stop, the next launch writes `croods_report_YYYYMMDD_HHMMSS.txt` to the phone's **Downloads** folder
and shows a toast. It contains the app's server log, a logcat excerpt **and your save data (base64)**, so do not post a
report publicly.
