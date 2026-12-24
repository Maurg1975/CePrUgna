#!/usr/bin/env python3
"""Rebuild RC1 current modules with external CePrUgna Dev Suite 1.15.4.
Usage: python 07_TOOLS/rebuild_rc1.py /path/to/dev/02_TOOLCHAIN/CORE
Requires Node.js and all package .cpl.json already included in Games Suite.
Does not promote experimental packages.
"""
from pathlib import Path
import sys,re,subprocess
base=Path(__file__).resolve().parents[1]
if len(sys.argv)!=2:raise SystemExit(__doc__)
compiler=Path(sys.argv[1]).resolve()/'compile_module.js'
if not compiler.is_file():raise SystemExit(f'No compiler: {compiler}')
libs=list(base.glob('01_LIBRARIES/**/*.cpl.json'))+list(base.glob('02_GAMES/**/*.cpl.json'))
for d in sorted((base/'03_APPS').iterdir()):
 if '_RC1' not in d.name:continue
 src=next(d.glob('*.cepr'));proj=next(d.glob('*.project'))
 deps=[]
 for n,v in re.findall(r'^USE (\w+) ([\d.]+)',proj.read_text(),re.M):
  m=[p for p in libs if p.name==f'{n}_{v.replace(".","_")}.cpl.json']
  if not m and v=='0':m=[p for p in libs if p.name.startswith(n+'_')]
  if not m:raise SystemExit('Missing library '+n+' '+v)
  deps.append(str(m[0]))
 cmd=['node',str(compiler),str(proj),str(src),str(src.with_suffix(''))]+deps
 subprocess.run(cmd,check=True)
 print('Built',d.name)
