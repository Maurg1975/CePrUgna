#!/usr/bin/env python3
from pathlib import Path
import subprocess,tempfile,json,hashlib
r=Path(__file__).resolve().parent
with tempfile.TemporaryDirectory() as d:
    p=Path(d)/'R0001'
    report=json.loads(subprocess.check_output(['node',str(r.parents[2]/'02_TOOLCHAIN/compile_cepr.js'),str(r/'REGFIX.project'),str(r/'REGFIX.cepr'),str(p)],text=True))
    assert report['fitsTarget'] and not report['warnings']
    b=p.with_suffix('.bin').read_bytes();assert b.count(b'R0001')==1
    for i in range(1,21):
        name=f'R{i:04d}'; expected=b.replace(b'R0001',name.encode())
        assert expected==(r/(name+'.bin')).read_bytes(),name
    print('PASS 20 fixture binaries reproducible,',len(b),'bytes each')
