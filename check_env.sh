#!/usr/bin/env bash
# Checks that everything build_phone.py needs is installed. Usage: ./check_env.sh
missing=0
need() { if command -v "$1" >/dev/null 2>&1; then echo "  ok       $1"; else echo "  MISSING  $1   ($2)"; missing=1; fi; }
echo "Tools:"
need python3 "install Python 3"
need javac "install a JDK, version 8 or newer"
need keytool "comes with the JDK"
need zipalign "Debian/Ubuntu: apt install zipalign"
need apksigner "Debian/Ubuntu: apt install apksigner"
need dalvik-exchange "Debian/Ubuntu: apt install dalvik-exchange"
echo "Python packages:"
python3 -c "import cryptography" 2>/dev/null && echo "  ok       cryptography" || { echo "  MISSING  cryptography   (pip install -r requirements.txt)"; missing=1; }
echo "Android API 23 jar:"
if [ -f /usr/lib/android-sdk/platforms/android-23/android.jar ]; then echo "  ok       /usr/lib/android-sdk/platforms/android-23/android.jar"
else echo "  MISSING  /usr/lib/android-sdk/platforms/android-23/android.jar   (Debian/Ubuntu: apt install libandroid-23-java; elsewhere edit the path in build_phone.py)"; missing=1; fi
[ "$missing" = 0 ] && echo "All good." || { echo "Install what is missing, then run this again."; exit 1; }
