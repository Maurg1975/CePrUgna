#!/usr/bin/env python3
from pathlib import Path
import sys,subprocess,tempfile
ROOT=Path(__file__).resolve().parents[1]
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'03_TOOLS'))
import cpu16r4a32_isa3 as isa
data,_,_=isa.assemble(HERE/'TIMERRAW.asm',image_base=0,image_limit=65535)
target=HERE/'TIMERRAW.bin'
paste=f'LOAD {len(data)} 0x{sum(data)&65535:04X}\n'+data.hex().upper()+'\n'
if '--check' in sys.argv:
    assert target.read_bytes()==data
    assert (HERE/'TIMERRAW_PASTE.txt').read_text()==paste
else:
    target.write_bytes(data);(HERE/'TIMERRAW_PASTE.txt').write_text(paste)
print('PASS TIMERRAW',len(data),'bytes')
if '--check' not in sys.argv:
    subprocess.run(['node',str(ROOT/'06_ENDPOINT_SDK/compile_module.js'),str(HERE/'TIMEROSLAB.project'),str(HERE/'TIMEROSLAB.cepr'),str(HERE/'TIMEROSLAB'),str(HERE/'library/TIMER.cpl.json')],check=True)
else:
    with tempfile.TemporaryDirectory() as d:
        stem=Path(d)/'TIMEROSLAB'
        subprocess.run(['node',str(ROOT/'06_ENDPOINT_SDK/compile_module.js'),str(HERE/'TIMEROSLAB.project'),str(HERE/'TIMEROSLAB.cepr'),str(stem),str(HERE/'library/TIMER.cpl.json')],check=True,stdout=subprocess.DEVNULL)
        for ext in ('.bin','.asm','_PASTE.txt'):
            assert Path(str(stem)+ext).read_bytes()==(HERE/('TIMEROSLAB'+ext)).read_bytes(),ext
    print('PASS TIMEROSLAB source + unchanged TIMER library rebuild')
