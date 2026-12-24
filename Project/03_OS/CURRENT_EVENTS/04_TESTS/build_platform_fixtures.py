#!/usr/bin/env python3
from pathlib import Path
import hashlib,subprocess,tempfile,json
p=Path(__file__).resolve().parent; r=p.parent; f=p/'fixtures'
with tempfile.TemporaryDirectory() as d:
    for n in ('CONSOLEFIX','LARGEFIX'):
        o=Path(d)/n
        report=json.loads(subprocess.check_output(['node',str(r.parents[1]/'02_TOOLCHAIN/compile_cepr.js'),str(f/(n+'.project')),str(f/(n+'.cepr')),str(o)],text=True))
        assert report['fitsTarget'] and not report['warnings'],report
        b=o.with_suffix('.bin').read_bytes(); assert b==(f/(n+'_v0.1.0.bin')).read_bytes(),n
        print('PASS exact rebuild',n,len(b),hashlib.sha256(b).hexdigest())
