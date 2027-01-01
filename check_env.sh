#!/usr/bin/env bash
# Checks that everything build_phone.py needs is installed. Usage: ./check_env.sh
missing=0
need() { if command -v "$1" >/dev/null 2>&1; then echo "  ok       $1"; else echo "  MISSING  $1   ($2)"; missing=1; fi; }
echo "Tools:"
need python3 "install Python 3"
need keytool "comes with the JDK"
need zipalign "Debian/Ubuntu: apt install zipalign"
need apksigner "Debian/Ubuntu: apt install apksigner"
need smali "Debian/Ubuntu: apt install smali"
echo "Python packages:"
python3 -c "import cryptography, py7zr" 2>/dev/null && echo "  ok       cryptography, py7zr" || { echo "  MISSING  cryptography / py7zr   (pip install -r requirements.txt)"; missing=1; }
[ "$missing" = 0 ] && echo "All good." || { echo "Install what is missing, then run this again."; exit 1; }
