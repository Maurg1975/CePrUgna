#!/usr/bin/env python3
"""CePrUgna 0.15.3: native ISA3 LINK cursor recovery smoke."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
import harness as h
# Enter LINK terminal: show the cursor explicitly without clearing the screen.
c,m=h.boot()
m.feed(b'LINKTERM\r'+h.CAP)
h.wait_prompt(c,m,link=True)
boundary=b'OK LINK TERMINAL 1\r\n'
assert boundary in m.bytes()
fs=h.frames(m.bytes().split(boundary,1)[1])
assert any((f.endpoint,f.opcode,f.payload)==(3,7,b'\x01') for f in fs),'Missing LINK cursor show'
assert not any((f.endpoint,f.opcode)==(3,8) for f in fs),'Unexpected screen clear'
print('PASS LINKTERM cursor visibly restored')
# Execute an independent CPM6 module. On return, the prompt's cursor is restored.
h.module=lambda name:(h.FIX/'HELLO.bin').read_bytes() if name=='HELLO' else None
c,m=h.boot();h.enter(c,m)
h.load(c,m,'HELLO',link=True)
m.feed(h.command('HELLO RUN',link=True))
h.wait_prompt(c,m,link=True,limit=8_000_000)
fs=h.frames(m.bytes())
assert any((f.endpoint,f.opcode,f.payload)==(3,7,b'\x01') for f in fs),'No cursor restoration on return'
assert b'Ciao da CePr!' in b''.join(f.payload for f in fs if (f.endpoint,f.opcode)==(3,1))
assert not any((f.endpoint,f.opcode)==(3,8) for f in fs)
print('PASS CPM6 return restores LINK Shell cursor')
