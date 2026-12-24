#!/usr/bin/env python3
"""Current OS, synthetic modules, no Games Suite dependency. Functional ISA/MMIO only."""
import struct
import test_native_timer as nt
h=nt.h

def check_guard(m):
    assert h.word(m,'module_stack_fault')==0
    assert h.get16(m,0x017DFFFC)==0x5A39
    assert h.word(m,'nt_pending')==h.word(m,'nt_q_count')==0

def start(c,m,lane):
    m.clear();m.feed(h.command('CONSOLEFIX RUN',True),lane)
    h.run(c,lambda:m.bytes(lane).endswith(h.lp.encode_frame(3,1,b'Input: ')))
    assert h.CLOSE not in m.bytes(lane) and h.word(m,'console_backend_link')==1

def lane_test(lane):
    c,m=nt.setup(False);h.enter(c,m,lane)
    assert h.word(m,'module_stack_enabled')==1
    assert len(h.module('LARGEFIX'))>=37764
    for name in ('LARGEFIX','CONSOLEFIX'):h.load(c,m,name,lane,True)
    assert h.get32(m,h.SYMS['platform_module_base'])==0x01000000
    assert h.word(m,'module_count')==2
    m.clear();m.feed(h.command('LARGEFIX RUN',True),lane);h.wait_prompt(c,m,lane,True)
    out=h.text(m.bytes(lane));assert 'LARGEFIX PASS' in out and 'FAIL' not in out,out
    check_guard(m);print('PASS',lane,'large SDRAM module load, data and writable tail',flush=True)
    for _ in range(2):
        start(c,m,lane);m.clear();m.feed(h.lp.utf8_fragment(b'0')+h.lp.key_down(0x28),lane)
        h.wait_prompt(c,m,lane,True)
        out=h.text(m.bytes(lane));assert 'CONSOLEFIX PASS' in out and 'FAIL' not in out,out
        assert h.word(m,'console_backend_link')==1;check_guard(m)
    print('PASS',lane,'two interactive runs, input parse, return and intact stack/timer queue',flush=True)
    start(c,m,lane);m.clear();m.feed(h.CLOSE,lane);h.wait_prompt(c,m,lane)
    assert m.bytes(lane)==h.ACK+b'> ' and h.word(m,'module_count')==2
    m.clear();m.feed(h.command('ECHO recovery'),lane);h.wait_prompt(c,m,lane)
    assert b'recovery\r\n> ' in m.bytes(lane);check_guard(m)
    print('PASS',lane,'remote close while blocked, RAW recovery',flush=True)
    h.enter(c,m,lane);start(c,m,lane);m.clear();m.overrun=True;m.tick_us=100;h.wait_prompt(c,m,lane);m.tick_us=0
    assert m.bytes(lane)==b'ERR LINK I/O\r\n> ' and h.word(m,'module_count')==2;check_guard(m)
    print('PASS',lane,'overrun abort while blocked',flush=True)
    h.enter(c,m,lane);obj=h.module('CONSOLEFIX');before=h.word(m,'module_count')
    m.clear();m.feed(h.command(f'LOAD {len(obj)} 0x{sum(obj)&65535:04X}',True)+h.data_transfer(obj,0),lane)
    h.wait_prompt(c,m,lane,True);assert 'ERR DATA' in h.text(m.bytes(lane)) and h.word(m,'module_count')==before
    m.clear();m.feed(h.command(f'LOAD {len(obj)} 0x{sum(obj)&65535:04X}',True)+h.lp.encode_frame(4,1,struct.pack('<HI',7,len(obj)))+h.CLOSE,lane)
    h.wait_prompt(c,m,lane);fs=h.frames(m.bytes(lane)[:-2]);assert (fs[-1].endpoint,fs[-1].opcode)==(0,2)
    assert h.word(m,'module_count')==before and h.word(m,'link_data_active')==0;check_guard(m)
    m.clear();m.feed(h.command('ECHO recovered'),lane);h.wait_prompt(c,m,lane);assert b'recovered\r\n> ' in m.bytes(lane)
    print('PASS',lane,'DATA bad CRC and aborted LOAD preserve registry',flush=True)

if __name__=='__main__':
    for lane in ('uart','tcp'):lane_test(lane)
    print('PASS 10 platform fixture scenarios (5 per lane)',flush=True)
