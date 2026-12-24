#!/usr/bin/env python3
"""Regression: filtered ENTER release must not block native timers in silence.
Executes the real OS instructions, with packet boundaries and virtual time.
RC1 blocks indefinitely on the trailing-release scenarios tested here.
"""
import json,struct,time
from pathlib import Path
import test_native_timer as nt
h=nt.h

def start_call(c,m,service='abi_event_next',wire=b''):
    m.clear();m.feed(wire);m.steps=0;m.tick_us=5
    c.pc=h.SYMS[service];c.r[:]=[8,6,255,0]
    c.a[0]=nt.BUF;c.a[2]=nt.STOP;c.a[3]=nt.SP

def finish(c,m,typed=False):
    h.run(c,lambda:c.pc==nt.STOP,150000)
    assert c.a[2]==nt.STOP and c.a[3]==nt.SP,c.a
    if typed:assert c.r[0]==10 and c.r[2]==0,c.r
    else:assert c.r==[8,6,0,10],c.r
    data=bytes(m[nt.BUF+i] for i in range(10))
    assert data==struct.pack('<BBBBIH',1,2,0,0,1,0),data.hex()
    assert 133000<=m.steps*5<180000,m.steps*5
    assert not m.bytes() and not m.bytes('tcp')
    assert not m.pending()

def trailing_releases():
    for lane in ['uart','tcp']:
        for release in [h.lp.key_up(0x28),h.lp.encode_frame(1,3,b'')]:
            for typed in [False,True]:
                c,m=nt.setup();m.active=lane
                nt.arm(c,m,1,1,133,133)
                h.put16(m,h.SYMS['shell_enter_release'],0x28)
                start_call(c,m,'abi_ep_recv' if typed else 'abi_event_next')
                m.feed(release,lane)
                finish(c,m,typed)
                assert h.word(m,'shell_enter_release')==0

def fragmented_release():
    release=h.lp.key_up(0x28)
    for split in [1,2,7,8,11]:
        c,m=nt.setup();nt.arm(c,m,1,1,133,133)
        h.put16(m,h.SYMS['shell_enter_release'],0x28)
        start_call(c,m,wire=release[:split])
        for _ in range(1000):c.step();m.steps+=1
        assert c.pc!=nt.STOP and h.word(m,'nt_pending')==0
        m.feed(release[split:]);finish(c,m)

def rejected_frames():
    bad=bytearray(h.lp.encode_frame(2,1,b'NOT VALID TEXT'));bad[-1]^=1
    for wire in [b'garbage',b'\xce\x50\x02',b'\xce\x50\x01\x02\x01\x01',b'\xce\x50\x01\x02\x01\0\5\0',bytes(bad)]:
        c,m=nt.setup();nt.arm(c,m,1,1,133,133)
        start_call(c,m,wire=wire);finish(c,m)
        assert h.word(m,'link_rx_len')==h.word(m,'link_rx_pos')==0
        # A later AWAIT must not expose metadata/payload from discarded TEXT.
        r,b=nt.await_(c,m)
        assert r==[8,6,0,10] and struct.unpack('<BBBBIH',b)==(1,2,0,0,2,0),(r,b)

def bounded_parser():
    c,m=nt.setup()
    for wire in [b'',b'x'*100,h.lp.key_up(0x28)*20]:
        h.put16(m,h.SYMS['shell_enter_release'],0x28)
        m.rx['uart'].clear()
        r,_,steps=nt.invoke(c,m,'link_receive_frame_cooperative',wire=wire)
        assert r[2]==6 and steps<500,(r,steps)
        assert h.word(m,'link_rx_endpoint')==h.word(m,'link_rx_opcode')==h.word(m,'link_rx_len')==0
    # The ordinary blocking receiver preserves its old filtered-input contract.
    m.rx['uart'].clear();h.put16(m,h.SYMS['shell_enter_release'],0x28)
    r,_,_=nt.invoke(c,m,'link_receive_frame',wire=h.lp.key_up(0x28)+h.lp.encode_frame(7,99,b'ok'))
    assert r[2]==0 and h.word(m,'link_rx_endpoint')==7 and h.word(m,'link_rx_opcode')==99

def actual_command():
    root=h.ROOT/'09_NATIVE_TIMER'
    h.module=lambda name:(root/('legacy/TIMERLAB_v0.1.0_RC1.bin' if name=='TIMERLAB' else name+'.bin')).read_bytes()
    for lane in ['uart','tcp']:
        c,m=nt.setup(False);h.enter(c,m,lane)
        for name in ['TIMEROSLAB','TIMERLAB']:
            h.load(c,m,name,lane,True)
            m.clear();m.steps=0;m.tick_us=5
            # Actual browser-like command key DOWN followed by its final KEY_UP.
            m.feed(h.command(name+' RUN',True)+h.lp.key_up(0x28),lane)
            h.wait_prompt(c,m,lane,True)
            out=h.text(m.bytes(lane))
            assert 'TICK 1 SEQ 1 SKIPPED 0' in out,out
            assert 'TICK 22 SEQ 22 SKIPPED 0' in out and name+' END' in out,out
            assert out.index('TICK 1 SEQ 1')<out.index('TIMER 0 FIRED (one-shot)')
            assert not any(f.endpoint==8 for f in h.frames(m.bytes(lane)))
            assert not any(nt.slot(m,i)[0] for i in range(8))
            m.tick_us=0

if __name__=='__main__':
    results=[]
    for fn in [trailing_releases,fragmented_release,rejected_frames,bounded_parser,actual_command]:
        t=time.monotonic();fn();results.append(dict(test=fn.__name__,result='PASS',seconds=round(time.monotonic()-t,3)))
        print('PASS',fn.__name__,flush=True)
    (h.ROOT/'04_TESTS/results/timer_receive_yield.json').write_text(json.dumps(results,indent=2)+'\n')
