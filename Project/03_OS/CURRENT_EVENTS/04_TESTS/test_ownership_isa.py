"""Run real CePrUgna ISA3 emulator with current OS + actual compiled TERMDEMO."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
import harness as h
term=Path(__file__).resolve().parents[3]/'09_LIBRARIES/TERMINAL_v0.1.0_RC1/READY/TERMDEMO.bin'
assert term.exists()
h.module=lambda name: term.read_bytes()
for case in ('release_before_caps','release_after_caps','no_release','allup_before_caps'):
 print('CASE',case,flush=True)
 c,m=h.boot();h.enter(c,m,'uart');h.load(c,m,'TERMDEMO','uart',True)
 m.clear();m.feed(h.command('TERMDEMO RUN',True),'uart')
 h.run(c,lambda:m.bytes('uart').endswith(h.GETCAP),limit=18_000_000)
 if case=='release_before_caps':m.feed(h.lp.key_up(0x28)+h.CAP)
 elif case=='release_after_caps':m.feed(h.CAP+h.lp.key_up(0x28))
 elif case=='allup_before_caps':m.feed(h.lp.encode_frame(1,3,b'')+h.CAP)
 else:m.feed(h.CAP)
 h.run(c,lambda: not m.pending() and m.bytes('uart').endswith(h.FRAME_PROMPT) and b'TERMDEMO OK' in m.bytes('uart'),limit=28_000_000)
 out=h.text(m.bytes('uart'))
 assert 'TERMDEMO OK' in out,repr(out[-250:])
 assert 'TERMINAL CHECK FAILED' not in out,repr(out[-250:])
 print('PASS',case,repr(out[-120:]),flush=True)
print('ALL PASS',flush=True)
