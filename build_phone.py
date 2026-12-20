#!/usr/bin/env python3
"""Build a self-contained phone version of The Croods 1.3.1 (no PC, emulator or extra app needed).

  python3 build_phone.py --apk the_croods_1.3.1.apk --repo path/to/croods-revival --out out.apk

What it changes in the original APK (everything else is copied byte for byte):
  * lib/armeabi-v7a/libCroods.so : Rovio cloud URLs -> http://127.0.0.1:PORT (the in-app server),
                                   plus the crash guard in GameLua::update (see arm_patch.py)
  * AndroidManifest.xml          : targetSdkVersion 14 -> 24 (Android 15+ refuses to install lower)
                                   and android:name=com.croodsoffline.Boot on <application>
  * classes2.dex                 : the Java port of the fake Rovio server (LocalServer, Boot)
  * assets/offline/...           : routes + the reconstructed game data tables, from croods-revival
  * lib/x86, META-INF            : dropped (phone build; the old signature is replaced)
Then it zipaligns and signs the APK.
"""
import argparse
import hashlib
import json
import os
import re
import shutil
import struct
import subprocess
import sys
import zipfile

import arm_patch
from axml_patch import patch_manifest
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "tools"))
import pack_script

HERE = os.path.dirname(os.path.abspath(__file__))
ORIG_SHA256 = '2f754150addfb7c7d900c6dcdb3f0849c95f60b980f1863b5c35ded9b0653801'
PORT = 18734
NEW_URL = ('http://127.0.0.1:%d' % PORT).encode()
OLD_BASE = 'http://10.0.2.2:8000'                 # host used inside croods-revival's routes.json
NEW_BASE = NEW_URL.decode()
APP_CLASS = 'com.croodsoffline.Boot'
OLD_TARGET, NEW_TARGET = 14, 24
NEW_VCODE = 1420
SPLASH_SCRIPT = 'assets/data/scripts/UI/LoginScreen.lua'
ARM_LIB = 'lib/armeabi-v7a/libCroods.so'
FIXED_DATE = (2026, 12, 18, 0, 0, 0)


def run(cmd, **kw):
    env = dict(os.environ, JAVA_TOOL_OPTIONS='', _JAVA_OPTIONS='')
    r = subprocess.run(cmd, capture_output=True, text=True, env=env, **kw)
    if r.returncode != 0:
        sys.exit('command failed: %s\n%s%s' % (' '.join(cmd), r.stdout, r.stderr))
    return r.stdout + r.stderr


def check_port_matches_java():
    src = open(os.path.join(HERE, 'src/com/croodsoffline/LocalServer.java')).read()
    m = re.search(r'PORT\s*=\s*(\d+)\s*;', src)
    assert m and int(m.group(1)) == PORT, 'PORT in LocalServer.java does not match build_phone.py'


def patch_lib(data):
    assert len(NEW_URL) <= 22
    for old in (b'https://cloud.rovio.com\x00', b'http://cloud.rovio.com\x00'):
        assert data.count(old) >= 1, old
        data = data.replace(old, NEW_URL + b'\x00' * (len(old) - len(NEW_URL)))
    return arm_patch.patch(data)      # LUAERR logging + no-terminate crash guard (ARM port of the x86 patch)


def build_offline_assets(repo):
    """-> {path_in_apk: bytes} for routes.tsv, route bodies and the asset files."""
    out = {}
    routes = json.load(open(os.path.join(repo, 'server', 'routes.json'), encoding='utf-8'))
    lines = []
    for i, (path, r) in enumerate(sorted(routes.items())):
        code = r.get('code', 200)
        body = r.get('body', {})
        data = body if isinstance(body, str) else json.dumps(body)
        data = data.replace(OLD_BASE, NEW_BASE)
        assert '10.0.2.2' not in data, path
        assert '\t' not in path and '\n' not in path
        name = 'r%d.json' % i
        out['assets/offline/' + name] = (b'' if code == 204 else data.encode())
        lines.append('%s\t%d\t%s' % (path, code, name))
    out['assets/offline/routes.tsv'] = ('\n'.join(lines) + '\n').encode()
    adir = os.path.join(repo, 'server', 'assets')
    names = sorted(f for f in os.listdir(adir) if os.path.isfile(os.path.join(adir, f)))
    assert len(names) >= 20, names
    for n in names:
        out['assets/offline/files/' + n] = open(os.path.join(adir, n), 'rb').read()
    here = os.path.dirname(os.path.abspath(__file__))
    sys.path.insert(0, os.path.join(here, 'patches'))
    import rebalance
    tabs = ['xp.csv', 'factory.csv', 'habitats.csv', 'traps.csv', 'creatureLevelUp.csv', 'miscValues.csv', 'creatureEvents.csv']
    new_tabs = rebalance.apply({n: out['assets/offline/files/' + n] for n in tabs}, rebalance.load_cfg(os.path.join(here, 'patches', 'balance.txt')))
    for n in tabs:
        out['assets/offline/files/' + n] = new_tabs[n]
    import economy      # full economy overhaul (prices, times, production, rewards); runs on top of the knobs above
    etabs = ['habitats.csv', 'traps.csv', 'creatureLevelUp.csv', 'factory.csv', 'cave.csv', 'resourceconversiontable.csv',
             'costcurve.csv', 'quests.csv', 'levelrewards.csv', 'dailyBonus.csv', 'dynamicobjects.csv', 'achievements.csv']
    new_e = economy.apply({n: out['assets/offline/files/' + n] for n in etabs})
    for n in etabs:
        out['assets/offline/files/' + n] = new_e[n]
    news = open(os.path.join(here, 'patches', 'slots_menu.lua'), 'rb').read()   # (daily news removed)
    quest_fix = open(os.path.join(here, 'patches', 'quest_fix.lua'), 'rb').read()
    gemfix = open(os.path.join(here, 'patches', 'gemfix_once.lua'), 'rb').read()
    trace = b''
    if os.environ.get('TRACE'):  # debug: Lua errors carry the chain of calls that led to them
        trace = open(os.path.join(repo, 'tools', 'lua_trace.lua'), 'rb').read()
    base_iap = out['assets/offline/files/IAP']
    out['assets/offline/files/IAP'] = base_iap + quest_fix + news + trace
    out['assets/offline/once/IAP'] = base_iap + quest_fix + news + gemfix + trace
    return out


def compile_java(workdir):
    classes = os.path.join(workdir, 'classes')
    shutil.rmtree(classes, ignore_errors=True)
    os.makedirs(classes)
    srcs = [os.path.join(HERE, 'src/com/croodsoffline', f) for f in ('LocalServer.java', 'Boot.java', 'Diag.java', 'MainGuard.java', 'Cutout.java', 'SaveSlots.java')]
    run(['javac', '--release', '8', '-Xlint:-options', '-cp',
         '/usr/lib/android-sdk/platforms/android-23/android.jar', '-d', classes] + srcs)
    dex = os.path.join(workdir, 'classes2.dex')
    run(['dalvik-exchange', '--dex', '--output=' + dex, classes])
    return open(dex, 'rb').read()


KS_PASS = os.environ.get('CROODS_KS_PASS', 'croods-offline')   # your own keystore: set this env var to use a real password


def ensure_keystore(path):
    if not os.path.exists(path):
        run(['keytool', '-genkeypair', '-keystore', path, '-storepass', KS_PASS,
             '-keypass', KS_PASS, '-alias', 'croods', '-keyalg', 'RSA', '-keysize', '2048',
             '-validity', '36500', '-dname', 'CN=The Croods Offline (preservation build)'])


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--apk', required=True)
    ap.add_argument('--repo', required=True, help='checkout of croods-revival (for data tables)')
    ap.add_argument('--out', required=True)
    ap.add_argument('--keystore', default=os.path.join(HERE, 'croods-phone.keystore'))
    ap.add_argument('--work', default=os.path.join(HERE, 'build'))
    a = ap.parse_args()

    check_port_matches_java()
    sha = hashlib.sha256(open(a.apk, 'rb').read()).hexdigest()
    assert sha == ORIG_SHA256, 'this is not The Croods 1.3.1 APK the patch was written for: ' + sha
    os.makedirs(a.work, exist_ok=True)

    dex2 = compile_java(a.work)
    offline = build_offline_assets(a.repo)
    zin = zipfile.ZipFile(a.apk)
    unsigned = os.path.join(a.work, 'unsigned.apk')
    zout = zipfile.ZipFile(unsigned, 'w')
    seen = set()
    orig_splash = None
    for it in zin.infolist():
        n = it.filename
        if n.startswith('META-INF/') or n.startswith('lib/x86/') or n.endswith('/'):
            continue
        data = zin.read(n)
        if n == ARM_LIB:
            data = patch_lib(data)
        elif n == SPLASH_SCRIPT:
            # launch page: the original script moves aside, a plain-source wrapper takes its place
            orig_splash = data
            data = pack_script.encrypt(pack_script.pack(
                open(os.path.join(HERE, 'patches', 'splash_wrapper.lua'), 'rb').read(), 'LoginScreen.lua'))
        elif n == 'AndroidManifest.xml':
            data = patch_manifest(data, OLD_TARGET, NEW_TARGET, APP_CLASS, 1310, NEW_VCODE, max_aspect=2.6)
        zout.writestr(it, data, compress_type=it.compress_type)
        seen.add(n)
    assert ARM_LIB in seen and 'AndroidManifest.xml' in seen and 'classes.dex' in seen
    assert 'classes2.dex' not in seen
    extra = dict(offline)
    extra['classes2.dex'] = dex2
    assert orig_splash is not None
    extra[SPLASH_SCRIPT.replace('LoginScreen.lua', 'LoginScreen_orig.lua')] = orig_splash
    for n, data in sorted(extra.items()):
        zi = zipfile.ZipInfo(n, FIXED_DATE)
        zi.external_attr = 0o644 << 16
        zout.writestr(zi, data, compress_type=zipfile.ZIP_DEFLATED)
    zout.close()

    aligned = os.path.join(a.work, 'aligned.apk')
    if os.path.exists(aligned):
        os.remove(aligned)
    run(['zipalign', '-p', '-f', '4', unsigned, aligned])
    ensure_keystore(a.keystore)
    run(['apksigner', 'sign', '--ks', a.keystore, '--ks-pass', 'pass:' + KS_PASS,
         '--key-pass', 'pass:' + KS_PASS, '--ks-key-alias', 'croods',
         '--v1-signing-enabled', 'true', '--v2-signing-enabled', 'true',
         '--v3-signing-enabled', 'false', '--v4-signing-enabled', 'false',
         '--out', a.out, aligned])
    print('built', a.out, os.path.getsize(a.out), 'bytes')


if __name__ == '__main__':
    main()
