"""Minimal, surgical editor for a compiled (binary) AndroidManifest.xml.

Does exactly two things, and verifies the preconditions of each:
  1. uses-sdk@targetSdkVersion: old int -> new int (in place).
  2. <application> gets android:name="<class>" (a new string is appended to the string pool and
     one 20-byte attribute is inserted in resource-id order).
Everything else in the file is copied byte for byte.
"""
import struct

RES_STRING_POOL = 0x0001
RES_XML_RESOURCE_MAP = 0x0180
RES_XML_START_ELEMENT = 0x0102
ATTR_NAME_RES_ID = 0x01010003          # android:name
ATTR_TARGET_SDK_RES_ID = 0x01010270    # android:targetSdkVersion
ATTR_VERSION_CODE_RES_ID = 0x0101021b  # android:versionCode
TYPE_STRING = 0x03
TYPE_INT_DEC = 0x10


class Pool:
    def __init__(self, data, pos):
        (self.type, self.hsize, self.size, self.count, self.style_count, self.flags,
         self.strings_start, self.styles_start) = struct.unpack('<HHIIIIII', data[pos:pos + 28])
        assert self.type == RES_STRING_POOL and self.hsize == 28
        assert self.style_count == 0 and self.styles_start == 0, 'styled strings not supported'
        assert not (self.flags & 0x100), 'UTF-8 string pool not supported (expected UTF-16)'
        self.pos = pos
        self.offsets = list(struct.unpack('<%dI' % self.count, data[pos + 28:pos + 28 + 4 * self.count]))
        assert self.strings_start == 28 + 4 * self.count
        self.strdata = data[pos + self.strings_start:pos + self.size]
        self.data = data

    def get(self, i):
        if i == 0xFFFFFFFF:
            return None
        o = self.offsets[i]
        n = struct.unpack_from('<H', self.strdata, o)[0]
        if n & 0x8000:
            n = ((n & 0x7FFF) << 16) | struct.unpack_from('<H', self.strdata, o + 2)[0]
            o += 4
        else:
            o += 2
        return self.strdata[o:o + 2 * n].decode('utf-16-le')

    def index_of(self, s):
        for i in range(self.count):
            if self.get(i) == s:
                return i
        raise KeyError(s)

    def with_added(self, s):
        """Return (new_chunk_bytes, index_of_new_string)."""
        assert len(s) < 0x8000
        enc = struct.pack('<H', len(s)) + s.encode('utf-16-le') + b'\x00\x00'
        new_off = len(self.strdata)
        strdata = self.strdata + enc
        strdata += b'\x00' * (-len(strdata) % 4)
        offsets = self.offsets + [new_off]
        ss = 28 + 4 * len(offsets)
        size = ss + len(strdata)
        head = struct.pack('<HHIIIIII', RES_STRING_POOL, 28, size, len(offsets), 0, self.flags, ss, 0)
        return head + struct.pack('<%dI' % len(offsets), *offsets) + strdata, self.count


def patch_manifest(data, old_target, new_target, app_class, old_vcode=None, new_vcode=None, max_aspect=None):
    magic, hsize, total = struct.unpack('<HHI', data[:8])
    assert magic == 0x0003 and hsize == 8 and total == len(data), 'not a binary manifest'

    # split into chunks
    chunks, pos = [], 8
    while pos < len(data):
        t, hs, sz = struct.unpack('<HHI', data[pos:pos + 8])
        assert sz >= 8 and pos + sz <= len(data)
        chunks.append([t, bytearray(data[pos:pos + sz])])
        pos += sz
    assert chunks[0][0] == RES_STRING_POOL
    pool = Pool(data, 8)
    resmap = None
    for t, c in chunks:
        if t == RES_XML_RESOURCE_MAP:
            resmap = struct.unpack('<%dI' % ((len(c) - 8) // 4), bytes(c[8:]))
    assert resmap is not None

    def res_id(name_idx):
        return resmap[name_idx] if name_idx < len(resmap) else 0

    new_pool, new_idx = pool.with_added(app_class)
    aspect_idx = None
    if max_aspect is not None:
        new_pool, aspect_idx = Pool(bytes(8) + new_pool, 8).with_added('android.max_aspect')
        assert aspect_idx == new_idx + 1
    name_attr_idx = None       # string index of the attribute name "name"
    android_ns = None          # string index of the android namespace uri
    did_target = did_app = False
    did_vcode = old_vcode is None

    # find android:name attribute info (used on <activity>) to reuse its string indices
    for t, c in chunks:
        if t != RES_XML_START_ELEMENT:
            continue
        attr_start, attr_size, attr_count = struct.unpack_from('<HHH', c, 16 + 8)
        for k in range(attr_count):
            o = 16 + attr_start + k * attr_size
            ns, nm = struct.unpack_from('<II', c, o)
            if res_id(nm) == ATTR_NAME_RES_ID and ns != 0xFFFFFFFF:
                name_attr_idx, android_ns = nm, ns
    assert name_attr_idx is not None, 'no android:name attribute found to copy indices from'

    for t, c in chunks:
        if t != RES_XML_START_ELEMENT:
            continue
        ns, el = struct.unpack_from('<II', c, 16)
        el_name = pool.get(el)
        attr_start, attr_size, attr_count, id_i, cls_i, sty_i = struct.unpack_from('<HHHHHH', c, 16 + 8)
        assert attr_size == 20
        base = 16 + attr_start
        if el_name == 'uses-sdk':
            for k in range(attr_count):
                o = base + k * 20
                nm = struct.unpack_from('<I', c, o + 4)[0]
                if res_id(nm) == ATTR_TARGET_SDK_RES_ID:
                    size, res0, dtype, val = struct.unpack_from('<HBBI', c, o + 12)
                    assert dtype == TYPE_INT_DEC and val == old_target, (dtype, val)
                    struct.pack_into('<I', c, o + 16, new_target)
                    did_target = True
        elif el_name == 'manifest' and old_vcode is not None:
            for k in range(attr_count):
                o = base + k * 20
                nm = struct.unpack_from('<I', c, o + 4)[0]
                if res_id(nm) == ATTR_VERSION_CODE_RES_ID:
                    size, res0, dtype, val = struct.unpack_from('<HBBI', c, o + 12)
                    assert dtype == TYPE_INT_DEC and val == old_vcode, (dtype, val)
                    struct.pack_into('<I', c, o + 16, new_vcode)
                    did_vcode = True
        elif el_name == 'application':
            assert id_i == 0 and cls_i == 0 and sty_i == 0
            ids = []
            for k in range(attr_count):
                o = base + k * 20
                nm = struct.unpack_from('<I', c, o + 4)[0]
                ids.append(res_id(nm))
            assert ATTR_NAME_RES_ID not in ids, 'application already has android:name'
            assert ids == sorted(ids), 'attributes not sorted by resource id'
            at = next((i for i, r in enumerate(ids) if r > ATTR_NAME_RES_ID), len(ids))
            attr = struct.pack('<IIIHBBI', android_ns, name_attr_idx, new_idx, 8, 0, TYPE_STRING, new_idx)
            ins = base + at * 20
            c[ins:ins] = attr
            struct.pack_into('<I', c, 4, len(c))                       # chunk size
            struct.pack_into('<H', c, 16 + 8 + 4, attr_count + 1)      # attributeCount
            did_app = True
    assert did_target and did_app and did_vcode, (did_target, did_app, did_vcode)

    if max_aspect is not None:
        # clone an existing <meta-data> start/end pair: android:name="android.max_aspect" android:value=<float>
        at = None
        for i, (t, c) in enumerate(chunks):
            if t == RES_XML_START_ELEMENT and pool.get(struct.unpack_from('<I', c, 20)[0]) == 'meta-data':
                at = i
                break
        assert at is not None and chunks[at + 1][0] == 0x0103, 'no <meta-data> element to clone'
        st = bytearray(chunks[at][1])
        en = bytearray(chunks[at + 1][1])
        a_start, a_size, a_count = struct.unpack_from('<HHH', st, 16 + 8)
        assert a_count == 2 and a_size == 20
        base = 16 + a_start
        ids = [res_id(struct.unpack_from('<I', st, base + k * 20 + 4)[0]) for k in range(2)]
        assert ids == [0x01010003, 0x01010024], ids      # android:name, android:value
        struct.pack_into('<I', st, base + 8, aspect_idx)
        struct.pack_into('<HBBI', st, base + 12, 8, 0, TYPE_STRING, aspect_idx)
        v = base + 20
        struct.pack_into('<I', st, v + 8, 0xFFFFFFFF)                           # value: no raw string
        struct.pack_into('<HBBI', st, v + 12, 8, 0, 0x04, struct.unpack('<I', struct.pack('<f', max_aspect))[0])
        chunks[at + 2:at + 2] = [[RES_XML_START_ELEMENT, st], [0x0103, en]]

    body = bytes(new_pool) + b''.join(bytes(c) for t, c in chunks[1:])
    return struct.pack('<HHI', 0x0003, 8, 8 + len(body)) + body
