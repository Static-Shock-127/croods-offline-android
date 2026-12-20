"""Full economy overhaul for The Croods offline (v2).

One consistent set of numbers for every table that moves coins, crystals ("Rovios"),
materials, time and XP.  Design goals:
  * nothing takes longer than 12 hours (builds, upgrades, traps)
  * smooth price ladder (x1.6-1.8 per creature tier, never the old x3 jumps)
  * every habitat turns food into MORE value than it eats, so the chain always pays
  * crystals are a spice (speed-ups, premium home), reachable from play, not a wall
  * coin faucets (quests, level rewards, daily bonus, achievements, Bearowl/Whale)
    sized against the coin sinks (homes, upgrades, traps, cave)
apply(files) takes {name: bytes} of the ORIGINAL tables and returns changed copies."""
import csv
import io

# ------------------------------------------------------------------ the knobs
TIERS = ['Molerbear', 'Girelephant', 'BunnyBeast', 'Crocopup', 'Ramu', 'Albatroceros',
         'Bearowl', 'Sharkodile', 'FishCat', 'Zeaver', 'Liyote', 'WalkingWhale']
FOOD = ['Berries', 'Carrots', 'Carrots', 'Carrots', 'Bones', 'Berries',
        'Berries', 'Bones', 'Fish', 'Berries', 'Eggs', 'Carrots']

# coin value of one unit of each material (also the shop price)
VALUE = {'Berries': 1, 'Carrots': 3, 'Stones': 5, 'Leaves': 6, 'Bones': 9, 'Feathers': 10,
         'Eggs': 15, 'Fish': 20, 'Mud': 25, 'Sticks': 12, 'Fruit': 40, 'Soup': 80,
         'Coins': 1, 'Rovios': 0}

# home price (L1) in coins; Bearowl is the crystal home
HOME_COST = [60, 120, 250, 450, 800, 1300, None, 2000, 3000, 4200, 5500, 7000]
BEAROWL_ROVIOS = (20, 30, 45)                # L1, L2, L3 in crystals
L2_MULT, L3_MULT = 1.5, 3.0                  # upgrade prices relative to L1
# minutes
BUILD_MIN = [1, 3, 10, 20, 45, 75, 90, 120, 180, 300, 240, 360]
UP2_FACTOR, UP3_FACTOR = 0.7, 1.3
MAX_MIN = 720                                # nothing above 12 hours
# production: one cycle eats FEED food and yields OUT items
CYCLE_MIN = [3, 4, 5, 6, 8, 8, 10, 10, 12, 15, 12, 15]
FEED = [6, 4, 5, 6, 5, 20, 20, 6, 4, 24, 6, 10]
OUT = [3, 3, 4, 3, 4, 3, 30, 4, 5, 3, 3, 45]
OUT_L2, OUT_L3 = 1.25, 1.5                   # output per cycle on levels 2 / 3
CAP_CYCLES = (10, 16, 24)                    # storage, in cycles of output
# traps
TRAP_COIN = [40, 90, 180, 320, 540, 800, 1100, 1500, 2000, 2700, 3500, 4500]
TRAP_BUILD_MIN = [0, 2, 3, 4, 6, 8, 10, 12, 15, 18, 20, 25]
TRAP_TIME_MIN = [5, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26]
TRAP_LEVELUP_VALUE = 30                      # coin value of level-1 upgrade materials, grows 1.35x/tier
# creature levelling (6 feeding sessions)
FEED_WEIGHTS = (3, 5, 8, 12, 18, 26)
CREATURE_FEED_VALUE = 60                     # coin value of all six sessions for tier 1, grows 1.45x/tier
# caves
CAVE_COINS = [400, 1200, 3000, 6500, 12000, 20000]
CAVE_ROVIOS = [5, 8, 12, 16, 20, 25]
CAVE_XP = [50, 100, 150, 200, 250, 300]
CAVE_RES = [60, 90, 120, 150, 180, 220]
# berry bush upgrades paid in COINS (was crystals 50/100/200 - unreachable)
BUSH_COINS = [250, 800, 2000]
# misc
DAILY_COINS = [150 + 75 * i for i in range(10)]
DAILY_ROVIOS_MULT = 1.0
LEVEL_COIN_BASE = 40
ROVIO_LEVELS = {5: 25, 10: 25, 15: 25, 20: 25, 21: 100, 25: 25, 30: 25}
HURRY_CURVE = [(60, 1), (600, 1), (3600, 3), (14400, 6), (43200, 10), (86400, 15)]
REMOVE_PRICE_MULT = 2.5
# achievements get a real coin / crystal reward (the old table paid 0 XP only)
ACH_COINS = 150
ACH_ROVIOS_EVERY = 3                         # every third achievement also pays crystals
QUEST_COIN_SHARE = 0.40                      # quest reward = this share of the tier's home price

# ------------------------------------------------------------------ helpers

def _read(b):
    text = b.decode('utf-8')
    nl = '\r\n' if '\r\n' in text else '\n'
    return list(csv.reader(io.StringIO(text, newline=''))), nl, text.endswith(nl)


def _write(rows, nl, trailing, delim=','):
    s = io.StringIO()
    csv.writer(s, lineterminator=nl, delimiter=delim).writerows(rows)
    out = s.getvalue()
    if not trailing and out.endswith(nl):
        out = out[:-len(nl)]
    return out.encode('utf-8')


def _fmt(x):
    x = round(float(x), 4)
    return str(int(x)) if x.is_integer() else str(x)


def nice(x):
    """Round a price to a friendly number (2 significant steps)."""
    x = float(x)
    if x < 20:
        return max(1, int(round(x)))
    if x < 100:
        return int(round(x / 5.0) * 5)
    if x < 1000:
        return int(round(x / 10.0) * 10)
    if x < 10000:
        return int(round(x / 50.0) * 50)
    return int(round(x / 500.0) * 500)


def _minutes(m):
    return max(1, min(MAX_MIN, int(round(m))))


def tier_of(name):
    for i, t in enumerate(TIERS):
        if name.replace('_', '').lower().startswith(t.lower()):
            return i
    return None


def home_coin_equiv(i):
    return HOME_COST[i] if HOME_COST[i] else 2000


def _csv_edit(files, name, fn, delim=','):
    text = files[name].decode('utf-8')
    nl = '\r\n' if '\r\n' in text else '\n'
    rows = list(csv.reader(io.StringIO(text, newline=''), delimiter=delim))
    col = {h: i for i, h in enumerate(rows[0])}
    for n, r in enumerate(rows[1:], 1):
        if r:
            fn(n - 1, r, col)
    files[name] = _write(rows, nl, text.endswith(nl), delim)


# ------------------------------------------------------------------ tables

def habitats(files):
    order = {'HABITAT_' + t: i for i, t in enumerate(
        ['MOLERBEAR', 'GIRELEPHANT', 'BUNNY_BEAST', 'CROCOPUP', 'RAMU', 'ALBATROCEROS', 'BEAROWL',
         'SHARKODILE', 'FISHCAT', 'ZEAVER', 'LIYOTE', 'WALKING_WHALE'])}

    def fn(_, r, c):
        i = order[r[c['Habitat']]]
        if HOME_COST[i] is None:
            costs = [('Rovios', v) for v in BEAROWL_ROVIOS]
        else:
            b = HOME_COST[i]
            costs = [('Coins', b), ('Coins', nice(b * L2_MULT)), ('Coins', nice(b * L3_MULT))]
        for lvl, (kind, amt) in zip((1, 2, 3), costs):
            pre = '' if lvl == 1 else 'level%d_' % lvl
            r[c[pre + 'itemType_1']], r[c[pre + 'itemCost_1']] = kind, str(amt)
            r[c[pre + 'itemType_2']], r[c[pre + 'itemCost_2']] = '-', '0'
            if pre == '':
                r[c['itemType_3']], r[c['itemCost_3']] = '-', '0'
        if TIERS[i] == 'WalkingWhale':           # keeps its small sticks surcharge on the last level
            r[c['level3_itemType_2']], r[c['level3_itemCost_2']] = 'Sticks', '10'
        build = BUILD_MIN[i]
        r[c['constructTime']] = str(_minutes(build))
        r[c['upgrade2Time']] = str(_minutes(max(2, build * UP2_FACTOR)))
        r[c['upgrade3Time']] = str(_minutes(max(3, build * UP3_FACTOR)))
        r[c['productionTime']] = str(CYCLE_MIN[i])
        outs = [OUT[i], max(OUT[i] + 1, int(round(OUT[i] * OUT_L2))), max(OUT[i] + 2, int(round(OUT[i] * OUT_L3)))]
        for n in (1, 2, 3):
            r[c['level%d_productionPerCycle' % n]] = str(outs[n - 1])
            r[c['level%d_productionCap' % n]] = str(outs[n - 1] * CAP_CYCLES[n - 1])
            r[c['level%d_feedAmount' % n]] = str(FEED[i])
        r[c['removePrice']] = str(max(10, nice(HOME_COST[i] * 0.1 if HOME_COST[i] else 200)))
    _csv_edit(files, 'habitats.csv', fn)


def traps(files):
    order = {t: i for i, t in enumerate(TIERS)}

    def fn(_, r, c):
        i = order[r[c['trappedCreature']]]
        r[c['itemType_1']], r[c['itemCost_1']] = 'Coins', str(TRAP_COIN[i])
        v = TRAP_LEVELUP_VALUE * (1.35 ** i)
        res1, res2 = r[c['levelUpResource1']], 'Sticks'
        unit1 = max(VALUE.get(res1, 3), 3)      # berries are abundant: count them as 3 so numbers stay readable
        # three levels: 1x, 2.5x, 5x the base value; second material is sticks (cheap)
        for lvl, k in ((1, 1.0), (2, 2.5), (3, 5.0)):
            r[c['resourceCount1Lvl%d' % lvl]] = str(min(150, max(3, int(round(v * k * 0.7 / unit1)))))
            r[c['resourceCount2Lvl%d' % lvl]] = str(max(1, int(round(v * k * 0.3 / VALUE['Sticks']))))
        r[c['defaultTrapTime']] = str(TRAP_TIME_MIN[i])
        r[c['constructTime']] = str(TRAP_BUILD_MIN[i])
    _csv_edit(files, 'traps.csv', fn)


def creature_levels(files):
    order = {t: i for i, t in enumerate(TIERS)}

    def fn(_, r, c):
        i = order[r[c['Creature']]]
        unit = max(VALUE.get(r[c['feedCurrency']], 3), 3)   # berries count as 3: readable amounts
        total = CREATURE_FEED_VALUE * (1.45 ** i)
        s = float(sum(FEED_WEIGHTS))
        prev = 0
        for n, w in enumerate(FEED_WEIGHTS, 1):
            amt = min(120, max(2, int(round(total * w / s / unit))))
            amt = max(amt, prev + 1) if n > 1 else amt
            r[c['feedPerSession%d' % n]] = str(amt)
            prev = amt
    _csv_edit(files, 'creatureLevelUp.csv', fn)


def factory(files):
    def fn(_, r, c):
        for n, amt in zip((2, 3, 4), BUSH_COINS):
            r[c['level%d_itemType_1' % n]] = 'Coins'
            r[c['level%d_itemCost_1' % n]] = str(amt)
            r[c['level%d_itemType_2' % n]] = '-'
            r[c['level%d_itemCost_2' % n]] = '0'
    _csv_edit(files, 'factory.csv', fn)


def cave(files):
    def fn(i, r, c):
        r[c['UpgradeCostCoins']] = str(CAVE_COINS[i])
        r[c['UpgradeCostRovio']] = str(CAVE_ROVIOS[i])
        r[c['RewardXP']] = str(CAVE_XP[i])
        for k in ('Carrots', 'Sticks', 'Mud', 'Stones', 'Feathers', 'Bones', 'Fish', 'Leaves',
                  'Berries', 'Soup', 'Eggs', 'Fruit'):
            v = CAVE_RES[i]
            # expensive materials are given in smaller amounts so a cave level is worth about the same
            if VALUE[k] >= 20:
                v = max(10, int(v * 0.4))
            elif VALUE[k] >= 9:
                v = int(v * 0.7)
            if k == 'Soup':
                v = max(5, int(v * 0.15))
            r[c[k]] = str(v)
    _csv_edit(files, 'cave.csv', fn)


def conversion(files):
    def fn(_, r, c):
        k = r[c['ResourceName']]
        if k in VALUE and k not in ('Coins', 'Rovios'):
            r[c['ConvertCoin']] = str(VALUE[k])
            r[c['ConvertRovio']] = str(max(1, -(-VALUE[k] // 30)))
    _csv_edit(files, 'resourceconversiontable.csv', fn)


def hurry(files):
    rows, nl, tr = _read(files['costcurve.csv'])
    files['costcurve.csv'] = _write([rows[0]] + [[str(t), str(c)] for t, c in HURRY_CURVE], nl, tr)


def quests(files):
    def fn(_, r, c):
        name = r[c['questName']]
        if r[c['questGiverType']] == 'ACHIEVEMENT':
            n = int(r[c['order']])
            r[c['rewardType_2']] = 'Coins'
            r[c['rewardQuantity_2']] = str(ACH_COINS + 25 * n)
            return
        i = tier_of(name)
        if i is not None and r[c['rewardType_1']] == 'Coins':
            r[c['rewardQuantity_1']] = str(nice(home_coin_equiv(i) * QUEST_COIN_SHARE))
        elif r[c['rewardType_1']] == 'Coins':
            r[c['rewardQuantity_1']] = str(nice(int(r[c['rewardQuantity_1']]) * 1.5))
    _csv_edit(files, 'quests.csv', fn)


def achievements(files):
    def fn(_, r, c):
        n = int(r[c['order']])
        r[c['rewardType_2']] = 'Coins'
        r[c['rewardQuantity_2']] = str(ACH_COINS + 25 * n)
    _csv_edit(files, 'achievements.csv', fn)


def level_rewards(files):
    rows, nl, tr = _read(files['levelrewards.csv'])
    for r in rows[1:]:
        if not r:
            continue
        lvl = int(r[0])
        if r[1] == 'Coins':
            r[2] = str(nice(LEVEL_COIN_BASE * lvl * (1 + lvl / 30.0)))
        elif r[1] == 'Rovios':
            r[2] = str(ROVIO_LEVELS.get(lvl, int(r[2])))
    files['levelrewards.csv'] = _write(rows, nl, tr)


def daily(files):
    text = files['dailyBonus.csv'].decode('utf-8')
    nl = '\r\n' if '\r\n' in text else '\n'
    rows = list(csv.reader(io.StringIO(text, newline=''), delimiter=';'))
    for n, r in enumerate(rows[1:]):
        if r:
            r[2] = str(DAILY_COINS[n % 10])
            r[10] = str(max(5, int(round(int(r[10]) * DAILY_ROVIOS_MULT))))
    files['dailyBonus.csv'] = _write(rows, nl, text.endswith(nl), ';')


def dynamic_objects(files):
    def fn(_, r, c):
        r[c['removePrice']] = str(nice(int(r[c['removePrice']]) * REMOVE_PRICE_MULT))
    _csv_edit(files, 'dynamicobjects.csv', fn)


def apply(files):
    files = dict(files)
    for fn in (habitats, traps, creature_levels, factory, cave, conversion, hurry, quests,
               level_rewards, daily, dynamic_objects, achievements):
        fn(files)
    return files
