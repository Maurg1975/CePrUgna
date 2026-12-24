"""Original event + endpoint ABI regressions against ownership-fenced OS."""
import sys
from pathlib import Path
SRC=Path(__file__).resolve().parent.parent/'01_SOURCE'/ 'CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.asm'
BASE=Path(__file__).resolve().parent.parent
sys.path.insert(0,str(BASE/'04_TESTS'))
import harness as h
import validate_events as v
import validate_endpoints as e
from cpu16r4a32_isa3 import assemble
h.IMAGE,h.SYMS,_=assemble(SRC,image_base=0x10000,image_limit=0xF000)
v.SYMS=h.SYMS;e.SYMS=h.SYMS
for name,fn in [('EVENT ordering',v.ordering),('EVENT retention',v.retention),('EVENT console interoperability',v.console_interop),('EVENT validation',v.validation),('EVENT checksum framing',v.framing),('ENDPOINT arguments',e.arguments),('ENDPOINT cursor semantics',e.cursor)]:
 print('RUN',name,flush=True);fn();print('PASS',name,flush=True)
print('ALL ORIGINAL ABI REGRESSIONS PASS')
