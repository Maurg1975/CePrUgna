#!/usr/bin/env python3
"""Prevent regression to the pointer-double-add in FILE.RELTEXT."""
from pathlib import Path
p=Path(__file__).resolve().parents[1]/'08_RELEASE_VALIDATION/LEGACY_FILE_053/FILE_v0.5.3_STABLE/FILE.cepr'
s=p.read_text()
a=s.split('DEFINE RELTEXT U16 ',1)[1].split('DEFINE METATYPE U16',1)[0]
assert 'ADD P POS\n    LOAD LEN P 0' in a, 'length byte position changed'
assert 'LOAD LEN P 0' in a and 'ADD P 1\n    SET Q TARGET' in a, 'type copy must advance exactly 1 byte'
assert 'ADD POS 1\n    ADD P POS' not in a, 'old double-offset bug reintroduced'
# Example wire frame: [requestId2,op,status,count,more,otherId4,typeLen,typeBytes]
frame=bytes([1,0,23,0,1,0,32,0,0,0,8])+b'contains'
pos=6
length_pos=pos+4
n=frame[length_pos]
assert n==8 and frame[length_pos+1:length_pos+1+n]==b'contains'
assert frame[length_pos+(pos+5):length_pos+(pos+5)+n]!=b'contains'
print('PASS RELTEXT RC3 pointer regression: correct TYPE=contains; RC1 double offset rejected')
