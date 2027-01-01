"""Changes what some creatures eat, inside the game's own definitions script.

Works on the player's copy at build time: decrypt, change one instruction per creature, encrypt again.
"""
import io
import os
import tempfile

import py7zr
from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes

import pack_script

SCRIPT = 'assets/data/scripts/definitions/GameObjects.lua'
# (what the creature produces, what it ate, what it eats now)
DIETS = [
    (b'CURRENCY_FEATHER', b'CURRENCY_BERRY', b'CURRENCY_LEAF'),    # Albatroceros
    (b'CURRENCY_BONE', b'CURRENCY_CARROT', b'CURRENCY_LEAF'),      # Crocopup
    (b'CURRENCY_COIN', b'CURRENCY_CARROT', b'CURRENCY_LEAF'),      # Walking whale
    (b'CURRENCY_STICK', b'CURRENCY_BERRY', b'CURRENCY_FISH'),      # Zeaver
]


def decrypt(data):
    c = Cipher(algorithms.AES(pack_script.K), modes.CBC(bytes(16))).decryptor()
    plain = c.update(data) + c.finalize()
    with tempfile.TemporaryDirectory() as tmp:
        with py7zr.SevenZipFile(io.BytesIO(plain[:-plain[-1]])) as z:
            name = z.getnames()[0]
            z.extractall(tmp)
        with open(os.path.join(tmp, name), 'rb') as f:
            return f.read()


def change_diet(code, produces, old, new):
    """code: compiled Lua 5.1. Finds the creature by what it produces and repoints its feedCurrency."""
    d = bytearray(code)
    isz, ssz, num = d[7], d[8], d[10]
    pos = [12]
    hits = []

    def u(n):
        v = int.from_bytes(d[pos[0]:pos[0] + n], 'little')
        pos[0] += n
        return v

    def s():
        n = u(ssz)
        b = bytes(d[pos[0]:pos[0] + n - 1]) if n else b''
        pos[0] += n
        return b

    def function():
        s(); u(isz); u(isz); u(4)
        n = u(isz)
        base = pos[0]
        ins = [u(4) for _ in range(n)]
        k = []
        for _ in range(u(isz)):
            t = u(1)
            if t == 1:
                k.append(u(1))
            elif t == 3:
                u(num); k.append(None)
            elif t == 4:
                k.append(s())
            else:
                k.append(None)

        def loads(i, value):                         # is instruction i "LOADK value"?
            return i & 63 == 1 and k[i >> 14] == value

        for pc, i in enumerate(ins):
            if loads(i, b'feedCurrency') and any(loads(j, produces) for j in ins[pc + 1:pc + 12]):
                for q in range(pc + 1, pc + 4):
                    if loads(ins[q], old):
                        hits.append((base + 4 * q, ins[q], k.index(new)))
        for _ in range(u(isz)):
            function()
        for _ in range(u(isz)):
            u(isz)
        for _ in range(u(isz)):
            s(); u(isz); u(isz)
        for _ in range(u(isz)):
            s()

    function()
    assert len(hits) == 1, (produces, hits)
    at, ins, index = hits[0]
    d[at:at + 4] = ((ins & 0x3FFF) | (index << 14)).to_bytes(4, 'little')
    return bytes(d)


def patch(data):
    code = decrypt(data)
    for diet in DIETS:
        code = change_diet(code, *diet)
    return pack_script.encrypt(pack_script.pack(code, 'GameObjects.lua'))
