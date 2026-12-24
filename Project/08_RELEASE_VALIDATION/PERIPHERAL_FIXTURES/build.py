#!/usr/bin/env python3
"""Rebuild peripheral test modules to an external output directory; verify accepted binaries."""
from pathlib import Path
import argparse,hashlib,json,subprocess
h=Path(__file__).resolve().parent;r=h.parents[1]
p=argparse.ArgumentParser();p.add_argument('output',type=Path);a=p.parse_args();out=a.output.resolve();assert r not in out.parents and out!=r,'Choose output outside suite';out.mkdir(parents=True,exist_ok=True)
for n,e in json.loads((h/'EXPECTED_BUILDS.json').read_text()).items():
 deps=[str(next((r/'09_LIBRARIES').glob(x+'_v*/'+x+'.cpl.json'))) for x in e['dependencies']]
 x=json.loads(subprocess.check_output(['node',str(r/'02_TOOLCHAIN/compile_cepr.js'),str(h/(n+'.project')),str(h/(n+'.cepr')),str(out/n),*deps],text=True));assert x['fitsTarget'] and not x['warnings'],x
 b=(out/(n+'.bin')).read_bytes();assert len(b)==e['bytes'] and hashlib.sha256(b).hexdigest()==e['sha256'],n
 print('PASS exact rebuild',n,len(b),e['sha256'])
