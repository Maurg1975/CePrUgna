#!/usr/bin/env python3
"""Authentic ISA3 OS: LINKTERM -> CLOSE -> LINKTERM, including real endpoint replay.
Does not claim hardware or timing validation.
"""
import json, subprocess
from pathlib import Path
import harness as h

HERE=Path(__file__).resolve().parent
TERM=HERE/'fixtures/terminal_core.js'
ASSERT_JS=HERE/'test_link_reentry_replay.js'
BOUNDARY=b'OK LINK TERMINAL 1\r\n'
for lane in ('uart','tcp'):
    cpu,device=h.boot()
    streams=[]
    def entry():
        device.clear()
        device.feed(b'LINKTERM\r'+h.CAP,lane)
        h.wait_prompt(cpu,device,lane,link=True)
        raw=device.bytes(lane)
        assert raw.count(BOUNDARY)==1,raw[:100]
        _,encoded=raw.split(BOUNDARY,1)
        frames=h.frames(encoded)
        assert (frames[0].endpoint,frames[0].opcode)==(3,10),'must query terminal capabilities first'
        assert all(not(f.endpoint==3 and f.opcode in (2,8)) for f in frames),'reentry must not home/clear persistent terminal'
        assert any(f.endpoint==3 and f.opcode==1 and f.payload==b'\n' for f in frames), 'new session must start below previous content'
        streams.append(encoded)
    entry()
    device.clear()
    device.feed(h.command('ECHO PRESERVED_SESSION_CONTENT',True),lane)
    h.wait_prompt(cpu,device,lane,link=True)
    streams.append(device.bytes(lane))
    device.clear();device.feed(h.CLOSE,lane)
    h.wait_prompt(cpu,device,lane,link=False)
    assert device.bytes(lane)==h.ACK+b'> '
    entry()
    assert h.word(device,'console_backend_link')==1
    # Replay real wire frames through production JS TerminalModel, same instance across CLOSE.
    report=json.dumps({'lane':lane,'frames':[[{'endpoint':f.endpoint,'opcode':f.opcode,'payload':list(f.payload)} for f in h.frames(stream)] for stream in streams]})
    result=subprocess.run(['node',str(ASSERT_JS),str(TERM)],input=report,text=True,capture_output=True,check=True)
    print(result.stdout.strip(),flush=True)
print('PASS real ISA3 OS LINK reentry on UART and TCP',flush=True)
