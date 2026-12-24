#!/usr/bin/env python3
from pathlib import Path
import sys,hashlib
root=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(root/'03_TOOLS'))
import cpu16r4a32_isa3 as isa
src=root/'01_SOURCE/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.asm'
img,syms,_=isa.assemble(src,image_base=0x10000,image_limit=0xF000)
target=root/'02_TARGET/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.bin'
if '--check' in sys.argv:
 assert target.read_bytes()==img,'OS image differs from source build'
else:
 target.write_bytes(img)
 (root/'02_TARGET/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.sym').write_text('\n'.join(f'{k} = 0x{v:08X}' for k,v in sorted(syms.items()))+'\n')
print('PASS OS 0.16.0 DYNAMIC REGISTRY RC1',len(img),'bytes',hashlib.sha256(img).hexdigest())
