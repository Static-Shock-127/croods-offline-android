"""Applies patches/balance.txt (KEY = value lines) to the reconstructed data tables.
apply(files, cfg) takes {csv name: bytes} (original tables) and returns the changed copies.
Times in the tables are MINUTES (the engine multiplies them by 60)."""
import csv
import io
import re

KEYS = ['BUSH_CYCLE_MINUTES', 'BUSH_YIELD_MULTIPLIER', 'HOME_CYCLE_MINUTES', 'HOME_ITEMS_PER_CYCLE_MULTIPLIER',
        'HOME_STORAGE_CAP_MULTIPLIER', 'BUILD_UPGRADE_TIME_MULTIPLIER', 'MAX_BUILD_MINUTES', 'EATING_MINUTES',
        'TRAP_TIME_MULTIPLIER', 'RESPAWN_HOURS_MIN', 'RESPAWN_HOURS_MAX', 'WILD_VISIT_MINUTES', 'XP_REQUIRED_MULTIPLIER', 'XP_SCALE_FROM_LEVEL']


def load_cfg(path):
    cfg = {}
    for line in open(path, encoding='utf-8'):
        m = re.match(r'^\s*([A-Z_]+)\s*=\s*([0-9.]+)\s*$', line)
        if m:
            cfg[m.group(1)] = float(m.group(2))
    missing = [k for k in KEYS if k not in cfg]
    assert not missing, 'missing in balance file: %s' % missing
    for k in ('BUSH_CYCLE_MINUTES', 'HOME_CYCLE_MINUTES', 'EATING_MINUTES', 'WILD_VISIT_MINUTES', 'MAX_BUILD_MINUTES'):
        assert cfg[k] >= 1, k
    for k in KEYS:
        assert cfg[k] > 0, k
    assert cfg['RESPAWN_HOURS_MIN'] <= cfg['RESPAWN_HOURS_MAX']
    return cfg


def _read(b):
    text = b.decode('utf-8')
    nl = '\r\n' if '\r\n' in text else '\n'
    return list(csv.reader(io.StringIO(text, newline=''))), nl, text.endswith(nl)


def _write(rows, nl, trailing):
    s = io.StringIO()
    csv.writer(s, lineterminator=nl).writerows(rows)
    out = s.getvalue()
    if not trailing and out.endswith(nl):
        out = out[:-len(nl)]
    return out.encode('utf-8')


def _fmt(x):
    x = round(float(x), 4)
    return str(int(x)) if x.is_integer() else str(x)


def _rnd(x):
    return int(float(x) + 0.5)


def _edit(files, name, fn):
    rows, nl, tr = _read(files[name])
    col = {h: i for i, h in enumerate(rows[0])}
    for r in rows[1:]:
        if r:
            fn(r, col)
    files[name] = _write(rows, nl, tr)


def _scaled_time(v, mult, cap=None):
    n = float(v)
    if n <= 0:
        return v
    n = max(1, _rnd(n * mult))
    if cap is not None:
        n = min(n, int(cap))
    return _fmt(n)


def apply(files, cfg):
    files = dict(files)

    def factory(r, c):
        r[c['productionTime']] = _fmt(cfg['BUSH_CYCLE_MINUTES'])
        for k in ('outputAmount', 'outputAmount2', 'outputAmount3', 'outputAmount4'):
            r[c[k]] = _fmt(_rnd(float(r[c[k]]) * cfg['BUSH_YIELD_MULTIPLIER']))
    _edit(files, 'factory.csv', factory)

    def habitat(r, c):
        r[c['productionTime']] = _fmt(cfg['HOME_CYCLE_MINUTES'])
        for n in (1, 2, 3):
            k = 'level%d_productionPerCycle' % n
            r[c[k]] = _fmt(max(1, _rnd(float(r[c[k]]) * cfg['HOME_ITEMS_PER_CYCLE_MULTIPLIER'])))
            k = 'level%d_productionCap' % n
            r[c[k]] = _fmt(_rnd(float(r[c[k]]) * cfg['HOME_STORAGE_CAP_MULTIPLIER']))
        for k in ('constructTime', 'upgrade2Time', 'upgrade3Time'):
            r[c[k]] = _scaled_time(r[c[k]], cfg['BUILD_UPGRADE_TIME_MULTIPLIER'], cfg['MAX_BUILD_MINUTES'])
    _edit(files, 'habitats.csv', habitat)

    def trap(r, c):
        for k in ('defaultTrapTime', 'constructTime'):
            r[c[k]] = _scaled_time(r[c[k]], cfg['TRAP_TIME_MULTIPLIER'])
    _edit(files, 'traps.csv', trap)

    def creature(r, c):
        r[c['eatingTime']] = _fmt(cfg['EATING_MINUTES'])
    _edit(files, 'creatureLevelUp.csv', creature)

    rows, nl, tr = _read(files['miscValues.csv'])
    for r in rows[1:]:
        if r and r[0] == 'THUNK_RESPAWN_TIME_MIN':
            r[1] = _fmt(cfg['RESPAWN_HOURS_MIN'] * 3600)
        elif r and r[0] == 'THUNK_RESPAWN_TIME_MAX':
            r[1] = _fmt(cfg['RESPAWN_HOURS_MAX'] * 3600)
    files['miscValues.csv'] = _write(rows, nl, tr)

    rows, nl, tr = _read(files['xp.csv'])
    pts = {}
    for r in rows[1:]:
        if r:
            pts[int(r[0].split('_')[1])] = float(r[1])
    base = int(cfg['XP_SCALE_FROM_LEVEL'])
    for r in rows[1:]:
        if r:
            lvl = int(r[0].split('_')[1])
            if lvl > base and base in pts:
                r[1] = _fmt(_rnd(pts[base] + (pts[lvl] - pts[base]) * cfg['XP_REQUIRED_MULTIPLIER']))
    files['xp.csv'] = _write(rows, nl, tr)

    def spawn(r, c):
        r[c['spawnFrequency']] = _fmt(cfg['WILD_VISIT_MINUTES'])
    _edit(files, 'creatureEvents.csv', spawn)
    return files
