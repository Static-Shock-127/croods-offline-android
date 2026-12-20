"""ARM (armeabi-v7a) port of croods-revival's x86 crash guard for GameLua::update.

Original behaviour: any Lua error reaches the outer catch in GameLua::update, which logs
"Lua error! Crashing app..." and calls std::terminate().
Patched behaviour: the log line prints the real error ("LUAERR: <what()>"), the catch is
ended, and update() returns through its stack-canary check, so the next frame runs normally.

All offsets are for the 1.3.1 armeabi-v7a libCroods.so (vaddr == file offset in the text segment).
Every replaced word is asserted, so a different library build fails loudly instead of corrupting.
"""
import struct

CATCH_BASE = 0x177ad8
END_CATCH = 0x536d54          # PLT stub of __cxa_end_catch (target of the original `bl` at 0x177bac)
EXIT_CANARY = 0x1773e4        # ldr ip,[sp,#0x28] ... canary check, add sp, pop {.., pc}
GOT_LIT = 0x177710            # literal pool word 0xffffda00 (GOT offset of the empty-string rep)
INNER_FLAG_OFF = 0x177be4     # strb r5,[r8,#0x138]: marks "Lua failed, show error screen"
FMT_OLD = b'Lua error! Crashing app...\x00'
FMT_NEW = b'LUAERR: %s\x00'
WHAT_OFF = 0xB0               # Throwable::what() is `ldr r0,[r0,#0xb0]` on ARM (0xac on x86)

NOP = 0xE1A00000              # mov r0, r0


def _b(src, dst, link=False):
    imm = (dst - (src + 8)) // 4
    assert (dst - (src + 8)) % 4 == 0 and -(1 << 23) <= imm < (1 << 23)
    return (0xEB000000 if link else 0xEA000000) | (imm & 0xFFFFFF)


def _ldr_lit(rd, src, lit):
    off = lit - (src + 8)
    return (0xE59F0000 if off >= 0 else 0xE51F0000) | (rd << 12) | abs(off)


# (address, old word, new word) -- old words are what the 1.3.1 library has today
EDITS = [
    (0x177adc, 0xE51F23D4, 0xE590E000 | WHAT_OFF),                  # ldr lr,[r0,#0xb0]   (exception->what())
    (0x177ae0, 0xE59D1024, _ldr_lit(2, 0x177ae0, GOT_LIT)),         # ldr r2,[pc,..]      (moved up one slot)
    (0x177ae4, 0xE28D4E26, 0xE59D1024),                             # ldr r1,[sp,#0x24]   (moved up one slot)
    (0x177aec, 0xE3003337, 0xE7910002),                             # ldr r0,[r1,r2]
    (0x177af0, 0xE7910002, 0xE3003337),                             # movw r3,#0x337
    (0x177b08, 0xE52401CC, 0xE58D0094),                             # str r0,[sp,#0x94]   (empty log-tag string)
    (0x177b10, 0xE1A00004, 0xE28D0094),                             # add r0,sp,#0x94
    (0x177b14, 0xE88D1020, 0xE88D5020),                             # stm sp,{r5,ip,lr}   (+ vararg = what())
    (0x177b1c, 0xE1A00004, _b(0x177b1c, END_CATCH, link=True)),     # bl __cxa_end_catch
    (0x177b20, 0xEB0EA81B, _b(0x177b20, EXIT_CANARY)),              # b  canary check / return
    (0x177b24, 0xEB0EFF96, NOP),                                    # (was: bl std::terminate)
    (0x177b28, 0xEAFFFFE7, NOP),                                    # (unreachable)
    (INNER_FLAG_OFF, 0xE5C85138, NOP),                              # keep GameLua+0x138 cleared
]


def patch(data):
    data = bytearray(data)
    # sanity: untouched words the new code relies on
    for addr, word in ((0x177ad8, 0xEB0EFC67), (0x177ae8, 0xE51FC3DC), (0x177af4, 0xE08FC00C),
                       (0x177af8, 0xE51F13E8), (0x177afc, 0xE51F23E8), (0x177b00, 0xE280000C),
                       (0x177b04, 0xE08F1001), (0x177b0c, 0xE08F2002), (0x177b18, 0xEB0D6538)):
        assert struct.unpack_from('<I', data, addr)[0] == word, hex(addr)
    for addr, old, new in EDITS:
        assert struct.unpack_from('<I', data, addr)[0] == old, 'unexpected bytes at %#x' % addr
        struct.pack_into('<I', data, addr, new)
    assert data.count(FMT_OLD) == 1
    i = bytes(data).index(FMT_OLD)
    data[i:i + len(FMT_OLD)] = FMT_NEW.ljust(len(FMT_OLD), b'\x00')
    return bytes(data)
