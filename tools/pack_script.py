"""Inverse of declua.py: wrap plain bytes the way the game stores a script
(AES-256-CBC, zero IV, PKCS7, over a single-file 7z archive with an LZMA stream).
The LZMA stream is written by a tiny literal-only encoder WITHOUT an end marker, like 7-Zip does."""
import struct, zlib
from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes
K = b'STcoQwkaTFyptI9F9CoSpHFxm3jTWqhe'

def lzma_literals(data, lc=3, lp=0, pb=2):
    low, rng, cache, csize, out = 0, 0xFFFFFFFF, 0, 1, bytearray()
    def shift():
        nonlocal low, cache, csize
        if low < 0xFF000000 or low >= (1 << 32):
            carry = low >> 32
            t = cache
            while True:
                out.append((t + carry) & 0xFF)
                t = 0xFF
                csize -= 1
                if csize == 0: break
            cache = (low >> 24) & 0xFF
        csize += 1
        low = (low & 0x00FFFFFF) << 8
    def bit(probs, i, b):
        nonlocal low, rng
        p = probs[i]
        bound = (rng >> 11) * p
        if b == 0:
            rng = bound; probs[i] = p + ((2048 - p) >> 5)
        else:
            low += bound; rng -= bound; probs[i] = p - (p >> 5)
        while rng < (1 << 24):
            rng = (rng << 8) & 0xFFFFFFFF
            shift()
    is_match = [1024] * (12 << 4)
    lit = [1024] * (0x300 << (lc + lp))
    prev = 0
    for pos, c in enumerate(data):
        ps = pos & ((1 << pb) - 1)
        bit(is_match, ps, 0)              # state is always 0 (only literals): index state*16+posState
        base = 0x300 * (((pos & ((1 << lp) - 1)) << lc) + (prev >> (8 - lc)))
        sym = 1
        for k in range(7, -1, -1):
            b = (c >> k) & 1
            bit(lit, base + sym, b)
            sym = (sym << 1) | b
        prev = c
    for _ in range(5): shift()
    return bytes(out)

def num(n):
    if n < 0x80: return bytes([n])
    if n < 0x4000: return bytes([0x80 | (n >> 8), n & 0xFF])
    if n < 0x200000: return bytes([0xC0 | (n >> 16), n & 0xFF, (n >> 8) & 0xFF])
    raise ValueError('too big')

def pack(data, name='file.lua', mtime=0x01cec5b932aad080):
    packed = lzma_literals(data)
    nm = (name + '\0').encode('utf-16-le')
    hdr = (b'\x01\x04\x06\x00\x01\x09' + num(len(packed)) + b'\x00' +
           b'\x07\x0b\x01\x00\x01\x23\x03\x01\x01\x05\x5d\x00\x00\x01\x00' +
           b'\x0c' + num(len(data)) + b'\x00' +
           b'\x08\x0a\x01' + struct.pack('<I', zlib.crc32(data) & 0xFFFFFFFF) + b'\x00\x00' +
           b'\x05\x01' + b'\x11' + num(len(nm) + 1) + b'\x00' + nm +
           b'\x14\x0a\x01\x00' + struct.pack('<Q', mtime) +
           b'\x15\x06\x01\x00\x20\x80\xed\x81' + b'\x00\x00')
    nxt = struct.pack('<QQI', len(packed), len(hdr), zlib.crc32(hdr) & 0xFFFFFFFF)
    start = b'7z\xbc\xaf\x27\x1c\x00\x04' + struct.pack('<I', zlib.crc32(nxt) & 0xFFFFFFFF) + nxt
    return start + packed + hdr

def encrypt(blob):
    pad = 16 - len(blob) % 16
    blob += bytes([pad]) * pad
    return Cipher(algorithms.AES(K), modes.CBC(b'\0' * 16)).encryptor().update(blob)

if __name__ == '__main__':
    import sys
    open(sys.argv[3], 'wb').write(encrypt(pack(open(sys.argv[1], 'rb').read(), sys.argv[2])))
