#!/usr/bin/env python3
"""Generate original additive-synthesis tables without reading external samples."""
import math, struct, hashlib, json
from pathlib import Path

def wave(weights):
    if sum(abs(x) for x in weights)>127: raise ValueError('amplitude bound exceeded')
    return struct.pack('256b', *(round(sum(a*math.sin(2*math.pi*k*i/256) for k,a in enumerate(weights,1))) for i in range(256)))

# Four deliberately distinct additive timbres, chosen as engineering defaults.
WEIGHTS=json.loads((Path(__file__).parent/'PROFILE.json').read_text())['weights']

def generate(out):
    out.mkdir(parents=True,exist_ok=True)
    tables=[wave(w) for w in WEIGHTS]
    result=[]
    for i,b in enumerate(tables):
        p=out/f'program_wave_voice{i}_s8.bin'; p.write_bytes(b)
        v=struct.unpack('256b',b)
        assert len(b)==256 and v[0]==v[128]==0 and all(v[j]==-v[(-j)%256] for j in range(256)) and sum(v)==0
        result.append(dict(voice=i,weights=WEIGHTS[i],min=min(v),max=max(v),sha256=hashlib.sha256(b).hexdigest()))
    combined=b''.join(tables); assert len(combined)==1024 and len(set(tables))==4
    (out/'program_waves_s8.bin').write_bytes(combined)
    (out/'wave_report.json').write_text(json.dumps({'status':'PASS','tables':result,'combined_sha256':hashlib.sha256(combined).hexdigest()},indent=2)+'\n')
    return combined

if __name__=='__main__':
    p=Path(__file__).resolve().parent/'generated'
    a=generate(p); b=generate(p); assert a==b
    print('PASS: 4 distinct tables, 1024 bytes; zero DC, odd symmetry, reproducible on this runtime')
