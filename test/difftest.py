"""Differential test: Java LocalServer (from the built APK) vs the original fake_rovio.py."""
import hashlib, http.client, json, os, shutil, signal, socket, subprocess, sys, tempfile, time

# usage: python3 test/difftest.py <built.apk> <path to croods-revival checkout>
APK = sys.argv[1]
REPO = sys.argv[2]
HERE = os.path.dirname(os.path.abspath(__file__))
JPORT, PPORT = 18734, 8000
ENV = dict(os.environ, JAVA_TOOL_OPTIONS='', _JAVA_OPTIONS='')
tmp = tempfile.mkdtemp()
procs = []

def wait(port):
    for _ in range(100):
        try: socket.create_connection(('127.0.0.1', port), 1).close(); return
        except OSError: time.sleep(0.1)
    raise SystemExit('server on %d did not start' % port)

def start_py():
    d = os.path.join(tmp, 'py'); shutil.copytree(os.path.join(REPO, 'server'), d, dirs_exist_ok=True)
    p = subprocess.Popen([sys.executable, 'fake_rovio.py'], cwd=d, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    procs.append(p); wait(PPORT); return p

def start_java(datadir):
    subprocess.run(['javac', '--release', '8', '-Xlint:-options', '-cp', os.path.join(HERE, '../build/classes'), '-d', HERE, os.path.join(HERE, 'Run.java')], check=True, env=ENV, capture_output=True)
    p = subprocess.Popen(['java', '-cp', HERE + ':' + os.path.join(HERE, '../build/classes'), 'Run', APK, datadir], env=ENV, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)
    procs.append(p); wait(JPORT); return p

def req(port, method, target, body=None, headers=None):
    c = http.client.HTTPConnection('127.0.0.1', port, timeout=20)
    c.request(method, target, body=body, headers=headers or {})
    r = c.getresponse(); data = r.read(); c.close()
    return r.status, r.getheader('Content-Type'), r.getheader('Content-Length'), data

def norm(b):
    return b.replace(b'http://10.0.2.2:8000', b'http://127.0.0.1:18734')

fails = 0; total = 0
def both(label, method, target, body=None, headers=None, status_only=False, timefix=False):
    global fails, total
    total += 1
    j = req(JPORT, method, target, body, headers); p = req(PPORT, method, target, body, headers)
    pj, jj = norm(p[3]), j[3]
    if timefix:
        import re
        pj = re.sub(rb'\d{10}', b'T', pj); jj = re.sub(rb'\d{10}', b'T', jj)
    ok = (j[0] == p[0]) if status_only else (j[0] == p[0] and j[1] == p[1] and jj == pj and int(j[2]) == len(j[3]))
    if not ok:
        fails += 1
        print('FAIL', label, method, target[:80], '\n  java:', j[0], j[1], j[3][:200], '\n  py:  ', p[0], p[1], pj[:200])
    return j

try:
    start_py(); jp = start_java(os.path.join(tmp, 'jdata'))
    routes = json.load(open(os.path.join(REPO, 'server/routes.json')))
    names = sorted(os.listdir(os.path.join(REPO, 'server/assets')))

    for path in list(routes) + ['/nope', '/', '/identity/2.0/access/extra']:
        for m in ('GET', 'POST', 'PUT', 'DELETE'):
            both('route', m, path, body=(b'a=b' if m != 'GET' else None), timefix=True)
    both('head', 'HEAD', '/identity/2.0/config', status_only=True) if False else None

    # assets list: all, one, missing, duplicates, subdir, encoded, none
    q = '&'.join('assetNames=' + n for n in names)
    both('assets-all', 'GET', '/assets/2.0/asset?' + q)
    both('assets-one', 'GET', '/assets/2.0/asset?assetNames=cave.csv')
    both('assets-missing', 'GET', '/assets/2.0/asset?assetNames=cave.csv&assetNames=nope.csv&assetNames=xp.csv')
    both('assets-dup', 'GET', '/assets/2.0/asset?assetNames=xp.csv&assetNames=xp.csv')
    both('assets-subdir', 'GET', '/assets/2.0/asset?assetNames=sub/dir/quests.csv')
    both('assets-enc', 'GET', '/assets/2.0/asset?assetNames=quests%2Ecsv&assetNames=cave+csv')
    both('assets-none', 'GET', '/assets/2.0/asset')
    both('assets-blank', 'GET', '/assets/2.0/asset?assetNames=&other=1')
    both('assets-post', 'POST', '/assets/2.0/asset?assetNames=cave.csv', body=b'x=y')
    for n in names:
        both('cdn', 'GET', '/cdn/' + n)
    both('cdn-missing', 'GET', '/cdn/missing.csv')
    both('cdn-subdir', 'GET', '/cdn/foo/quests.csv')
    both('cdn-empty', 'GET', '/cdn/')

    # storage
    K = 'stone_save_key'
    both('st-empty', 'GET', '/storage/state?key=' + K)
    both('st-nokey', 'GET', '/storage/state')
    val = 'AbC-_x9=='
    form = 'key=%s&value=%s&hash=zzz&force=0' % (K, val)
    both('st-post', 'POST', '/storage/state', form.encode(), {'Content-Type': 'application/x-www-form-urlencoded'})
    both('st-get', 'GET', '/storage/state?key=' + K)
    both('st-get2', 'GET', '/storage/state?key=%s&key=missing&key=%s' % (K, K))
    tricky = 'a+b%2Bc%2Fd%3D%C3%A9%E2%82%AC%F0%9F%98%80%25zz%2'          # '+' literal, utf8, bad %
    both('st-tricky', 'POST', '/storage/state', ('key=k2&value=' + tricky).encode())
    both('st-tricky-get', 'GET', '/storage/state?key=k2')
    both('st-multi', 'POST', '/storage/state', b'key=m1&value=v1&key=m2&value=v2&key=m3')
    both('st-multi-get', 'GET', '/storage/state?key=m1&key=m2&key=m3')
    both('st-quote', 'POST', '/storage/state', b'key=q1&value=%22%5C%0A%09%08%0C%01%7F')
    both('st-quote-get', 'GET', '/storage/state?key=q1')
    both('st-badbody', 'POST', '/storage/state', b'&&=&=&key')
    both('st-emptyval', 'POST', '/storage/state', b'key=e1&value=')
    both('st-put', 'PUT', '/storage/state', b'key=put1&value=zz')       # PUT is not storage-write in the original
    both('st-put-get', 'GET', '/storage/state?key=put1')
    both('st-keyenc', 'GET', '/storage/state?key=a%20b+c')
    big = 'B' * 300000
    both('st-big', 'POST', '/storage/state', ('key=big&value=' + big).encode())
    both('st-big-get', 'GET', '/storage/state?key=big')
    both('st-overwrite', 'POST', '/storage/state', ('key=' + K + '&value=NEW').encode())
    both('st-overwrite-get', 'GET', '/storage/state?key=' + K)

    # unsupported methods: status only
    both('options', 'OPTIONS', '/identity/2.0/config', status_only=True)

    # keep-alive + sequential requests on ONE connection
    for port in (JPORT, PPORT):
        c = http.client.HTTPConnection('127.0.0.1', port, timeout=20)
        res = []
        for t in ('/identity/2.0/config', '/cdn/xp.csv', '/storage/state?key=m1', '/identity/2.0/config'):
            c.request('GET', t); r = c.getresponse(); d = r.read(); res.append((r.status, len(norm(d) if port == PPORT else d)))
        c.close()
        if port == JPORT: jres = res
        else: pres = res
    total += 1
    if jres != pres: fails += 1; print('FAIL keepalive', jres, pres)

    # curl: Expect: 100-continue on a large POST, and HTTP/1.0 close semantics
    for label, extra in (('curl-100continue', []), ('curl-http10', ['--http1.0'])):
        outs = []
        for port in (JPORT, PPORT):
            r = subprocess.run(['curl', '-s', '-m', '20', '-w', '|%{http_code}|%{size_download}', '-X', 'POST', '--data-binary',
                                'key=curlbig&value=' + 'C' * 20000, 'http://127.0.0.1:%d/storage/state' % port] + extra,
                               capture_output=True)
            outs.append(norm(r.stdout))
        total += 1
        if outs[0] != outs[1]: fails += 1; print('FAIL', label, outs[0][:100], outs[1][:100])
    # chunked request body (Java extra; python ignores it), just must answer 200 with the value
    r = subprocess.run(['curl', '-s', '-m', '20', '-H', 'Transfer-Encoding: chunked', '--data-binary', 'key=ch&value=chunked-ok',
                        'http://127.0.0.1:%d/storage/state' % JPORT], capture_output=True)
    total += 1
    if b'chunked-ok' not in r.stdout: fails += 1; print('FAIL chunked', r.stdout)

    # concurrency: 40 parallel asset downloads on Java
    import concurrent.futures as cf
    def dl(i): return hashlib.md5(req(JPORT, 'GET', '/cdn/quests.csv')[3]).hexdigest()
    with cf.ThreadPoolExecutor(20) as ex: hs = set(ex.map(dl, range(40)))
    total += 1
    if len(hs) != 1: fails += 1; print('FAIL concurrency', hs)

    # persistence across a Java restart
    before = req(JPORT, 'GET', '/storage/state?key=m1&key=big&key=k2')
    jp.kill(); jp.wait(); time.sleep(0.5)
    jp = start_java(os.path.join(tmp, 'jdata'))
    after = req(JPORT, 'GET', '/storage/state?key=m1&key=big&key=k2')
    total += 1
    if before[3] != after[3] or before[0] != 200: fails += 1; print('FAIL persistence', before[0], after[0])
finally:
    for p in procs:
        try: p.kill()
        except Exception: pass
    shutil.rmtree(tmp, ignore_errors=True)
print('checks: %d, failures: %d' % (total, fails))
sys.exit(1 if fails else 0)
