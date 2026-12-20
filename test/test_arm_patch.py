"""Emulate the patched ARM catch handler of GameLua::update and check what it does.
usage: python3 test/test_arm_patch.py <original the_croods_1.3.1.apk>   (needs: pip install unicorn)"""
import os, struct, sys, zipfile
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
from unicorn import *
from unicorn.arm_const import *
import arm_patch

apk = zipfile.ZipFile(sys.argv[1])
orig = apk.read('lib/armeabi-v7a/libCroods.so')
lib = arm_patch.patch(orig)

uc = Uc(UC_ARCH_ARM, UC_MODE_ARM)
uc.mem_map(0, 0x6c0000)
uc.mem_write(0, lib[:0x69308c])                       # segment 1 (r-x): vaddr == file offset
uc.mem_write(0x694330, lib[0x693330:0x693330 + 0x28bc8])   # segment 2 (rw-): vaddr = off + 0x1000
STACK = 0x7000000; uc.mem_map(STACK, 0x100000); SP = STACK + 0xF0000
EXC = 0x8000000; uc.mem_map(EXC, 0x10000)
WHAT = EXC + 0x1000
uc.mem_write(WHAT, b'attempt to index a nil value\x00')
uc.mem_write(EXC + 0xB0, struct.pack('<I', WHAT))
GOT = 0x6acb70
uc.mem_write(SP + 0x24, struct.pack('<I', GOT))
uc.reg_write(UC_ARM_REG_SP, SP); uc.reg_write(UC_ARM_REG_R5, 1)
for r in (UC_ARM_REG_R3, UC_ARM_REG_R4, UC_ARM_REG_R6, UC_ARM_REG_R7):
    uc.reg_write(r, 0xDEADBEEF)

def cstr(a):
    s = b''
    while True:
        c = uc.mem_read(a, 1)
        if c == b'\0': return s.decode()
        s += bytes(c); a += 1

events = []; info = {}
def hook(u, addr, size, _):
    lr = u.reg_read(UC_ARM_REG_LR)
    if addr == 0x536c7c:
        events.append('begin_catch'); u.reg_write(UC_ARM_REG_R0, EXC); u.reg_write(UC_ARM_REG_PC, lr)
    elif addr == 0x4d1000:
        events.append('log')
        sp = u.reg_read(UC_ARM_REG_SP)
        r0, r1, r2, r3 = (u.reg_read(x) for x in (UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_R2, UC_ARM_REG_R3))
        st = struct.unpack('<3I', bytes(u.mem_read(sp, 12)))
        info.update(r0=r0, sp=sp, r3=r3, level=st[0], fmt=cstr(st[1]), vararg=st[2],
                    what=cstr(st[2]), file=cstr(r1), func=cstr(r2),
                    tagptr=struct.unpack('<I', bytes(u.mem_read(r0, 4)))[0])
        u.reg_write(UC_ARM_REG_PC, lr)
    elif addr == 0x536d54:
        events.append('end_catch'); u.reg_write(UC_ARM_REG_PC, lr)
    elif addr in (0x537984, 0x521b94, 0x536688):
        events.append('UNEXPECTED %#x' % addr); u.emu_stop()
    elif addr == arm_patch.EXIT_CANARY:
        events.append('reached canary check'); u.emu_stop()
uc.hook_add(UC_HOOK_CODE, hook, begin=0, end=0x6c0000)
try:
    uc.emu_start(arm_patch.CATCH_BASE, 0x6bffff, count=200)
except UcError as e:
    events.append('EMU ERROR %s at pc=%#x' % (e, uc.reg_read(UC_ARM_REG_PC)))

empty_rep = struct.unpack('<I', bytes(uc.mem_read(0x6aa570, 4)))[0] + 0xC
print('events      :', events)
print('log tag obj :', hex(info['r0']), '(sp+0x94 =', hex(SP + 0x94) + ')  holds', hex(info['tagptr']), '(empty-rep+0xc =', hex(empty_rep) + ')')
print('line, level :', hex(info['r3']), info['level'])
print('file / func :', info['file'], '/', info['func'])
print('format      :', repr(info['fmt']), ' vararg ->', repr(info['what']))
print('sp balanced :', uc.reg_read(UC_ARM_REG_SP) == SP)
ok = (events == ['begin_catch', 'log', 'end_catch', 'reached canary check'] and info['r0'] == SP + 0x94
      and info['tagptr'] == empty_rep and info['r3'] == 0x337 and info['level'] == 1
      and info['fmt'] == 'LUAERR: %s' and info['what'] == 'attempt to index a nil value'
      and uc.reg_read(UC_ARM_REG_SP) == SP)
print('RESULT:', 'PASS' if ok else 'FAIL'); sys.exit(0 if ok else 1)
