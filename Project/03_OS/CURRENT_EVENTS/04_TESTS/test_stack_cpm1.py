#!/usr/bin/env python3
"""Real OS ISA3 CPU interpreter: CPM1 SDRAM stack, deep recursion, checked overflow.
Not timing-level RTL. Uses original CPU model and real assembly-compiled OS + modules.
"""
from pathlib import Path
import sys,struct
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'04_TESTS'))
sys.path.insert(0,str(ROOT/'03_TOOLS'))
import harness as h
import cpu16r4a32_isa3 as isa

h.IMAGE,h.SYMS,_=isa.assemble(ROOT/'01_SOURCE/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.asm',image_base=0x10000,image_limit=0xF000)
fw=bytearray(h.FW)
fw[0x60:0x80]=struct.pack('<HHHHIIHHIIHH',0x5043,0x314D,1,2,0x01000000,0x01800000,1,0,0x0001F000,0x00020000,2,0)
h.FW=bytes(fw)
h.module=lambda name:(ROOT/'04_TESTS/fixtures'/f'{name}.bin').read_bytes()

def command(c,m,text,contains=None):
    m.clear();m.feed((text+'\r').encode('ascii'));h.wait_prompt(c,m,limit=20_000_000)
    out=m.bytes('uart').decode('ascii','replace')
    if contains: assert contains in out,(text,out[-400:])
    return out

def test():
    c,m=h.boot()
    assert h.word(m,'module_stack_enabled')==1
    assert h.get32(m,h.SYMS['module_stack_top'])==0x01800000
    assert h.get32(m,h.SYMS['platform_module_limit'])==0x017DF000
    assert h.get32(m,h.SYMS['platform_stack_top'])==0x00020000
    assert h.get16(m,0x017DFFFC)==0x5A39
    print('PASS CPM1 map: 128KiB stack + 4KiB gap; Shell BRAM stack')
    command(c,m,'HELP','Commands:')
    assert 0x0001F000<=c.a[3]<0x20000
    print('PASS Shell BRAM state')
    h.load(c,m,'HELLO',link=False)
    oldstep=c.step
    minimum=[0xFFFFFFFF];visited=[0]
    def watch():
        oldstep()
        if 0x01000000<=c.pc<0x01800000:
            minimum[0]=min(minimum[0],c.a[3]);visited[0]+=1
    c.step=watch
    command(c,m,'HELLO RUN','Ciao da CePr!')
    assert visited[0]>0 and 0x017E0000<=minimum[0]<0x01800000
    assert 0x0001F000<=c.a[3]<0x20000
    print('PASS M5 module stack handoff and restoration')
    command(c,m,'UNLOAD HELLO','UNLOADED HELLO')
    h.load(c,m,'STACKDEEP',link=False)
    minimum[0]=0xFFFFFFFF;visited[0]=0
    command(c,m,'STACKDEEP RUN','STACK 128K RECURSION OK')
    assert 0x017E0000<=minimum[0]<0x017E8000,hex(minimum[0])
    assert h.word(m,'module_stack_fault')==0
    assert h.get16(m,0x017DFFFC)==0x5A39
    assert 0x1F000<=c.a[3]<0x20000
    print('PASS checked CPM6 120KiB recursion, minimum A3',hex(minimum[0]))
    h.load(c,m,'ARGSTACK',link=False)
    command(c,m,'ARGSTACK RUN','STACK ARGUMENTS OK')
    assert h.word(m,'module_stack_fault')==0
    print('PASS 2 U32 argument registers preserved by checked prologue')
    command(c,m,'UNLOAD ARGSTACK','UNLOADED ARGSTACK')
    command(c,m,'UNLOAD STACKDEEP','UNLOADED STACKDEEP')
    h.load(c,m,'STACKOVER',link=False)
    out=command(c,m,'STACKOVER RUN','ERR STACK OVERFLOW: MODULE ABORTED')
    assert 'STACK 128K RECURSION OK' not in out
    assert h.word(m,'module_stack_fault')==1
    assert h.get16(m,0x017DFFFC)==0x5A39,hex(h.get16(m,0x017DFFFC))
    assert 0x1F000<=c.a[3]<0x20000
    print('PASS pre-write checked overflow abort, BRAM recovery, gap intact')
    command(c,m,'STACKOVER RUN','ERR STACK LOCKED')
    command(c,m,'UNLOAD STACKOVER','UNLOADED STACKOVER')
    command(c,m,'HELP','Commands:')
    print('PASS sticky fault prevents reentry but Shell+UNLOAD still work')
    # External BREAK must restore BRAM and preserve detected guard corruption.
    m.sdram[0x017DFFFC-0x01000000]^=1
    h.recover_break(c,m)
    assert h.word(m,'module_stack_enabled')==1
    assert h.word(m,'module_stack_fault')==1
    assert 0x1F000<=c.a[3]<0x20000
    print('PASS BREAK recovers BRAM stack and latches canary damage')

    # FALLBACK: no CPM1 => existing 4KiB BRAM stack path remains, no SDRAM switch.
    h.FW=bytes(bytearray(h.FW)[:0x60]+bytearray(32)+bytearray(h.FW)[0x80:])
    c2,m2=h.boot()
    assert h.word(m2,'module_stack_enabled')==0
    assert h.get32(m2,h.SYMS['platform_module_limit'])==0x1F000
    command(c2,m2,'HELP','Commands:')
    # Guarded modules must not be accepted on platforms lacking the SDRAM stack.
    m2.clear(); obj=h.module('ARGSTACK');m2.feed((f'LOAD {len(obj)} 0x{sum(obj)&65535:04X}\r').encode())
    h.run(c2,lambda:m2.bytes('uart').endswith(b'SEND HEX\r\n'))
    m2.feed(obj.hex().encode());h.wait_prompt(c2,m2,limit=10_000_000)
    assert b'ERR ABI' in m2.bytes('uart'),m2.bytes('uart')[-200:]
    print('PASS legacy CPM1-absent fallback rejects ABI10 stack dependency')
    print('ALL STACK CPM1 TESTS PASS')
if __name__=='__main__':test()
