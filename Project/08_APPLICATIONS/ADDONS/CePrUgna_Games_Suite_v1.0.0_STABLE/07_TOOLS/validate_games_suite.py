#!/usr/bin/env python3
from pathlib import Path
import hashlib,json,re,sys
p=Path(__file__).resolve().parents[1];m=json.loads((p/'MANIFEST.json').read_text())
assert m['version']=='1.0.0' and m['status']=='STABLE'
assert len(m['applications'])==11
names=set()
for a in m['applications']:
 names.add(a['name']);d=p/a['artifactDirectory'];b=(d/a['binary']).read_bytes()
 assert len(b)==a['bytes'] and (sum(b)&65535)==int(a['sum16'],16)
 assert hashlib.sha256(b).hexdigest()==a['sha256']
 paste=(d/a['paste']).read_text().splitlines();header=f"LOAD {len(b)} 0x{sum(b)&65535:04X}"
 assert paste[0]==header and bytes.fromhex(''.join(paste[1:]))==b,a['name']
assert len(names)==11
for g in ('BRAZIL','RUSSIAN','INTERNATIONAL'):
 d=p/'03_APPS'/(g+'GAME_v0.1.3_RC2')
 assert d.is_dir()
 assert (d/(g+'GAME_v0.1.3_RC2.cepr')).is_file()
assert len((p/'09_REQUIRED_OS_STABLE/CePrUgna_OS_Shell_v0.13.3_DATA_OFFSET_STABLE.bin').read_bytes())==23440
for line in (p/'SHA256SUMS.txt').read_text().splitlines():
 expected,rel=line.split('  ',1)
 assert hashlib.sha256((p/rel).read_bytes()).hexdigest()==expected,rel
assert not list(p.rglob('*.zip'))
print('PASS Games 1.0.0 STABLE: 11/11 current apps, PASTE/BIN, OS 0.13.3, SHA256 integrity')
