#!/usr/bin/env python3
"""Run existing library tests on the current OS in the functional ISA model.

Usage: python test_current_runtime.py COMPLETE_ROOT AUDIT_OUTPUT RESULT_JSON
No physical target, RTL timings or real transport are modeled here.
"""
from pathlib import Path
import sys,json,time,re

complete,audit,result=map(Path,sys.argv[1:4])
sys.path.insert(0,str(complete.resolve()/'03_OS/CURRENT_EVENTS/04_TESTS'))
import harness as h

records=json.loads((audit/'compatibility.json').read_text())['modules']
selected=[x for x in records if x['group']=='ds' or x['name'] in ['GRIDTEST','FOURTEST','NAVALTEST','TRISAITEST','DRAUGHTSTEST']]
results=json.loads(result.read_text())['results'] if '--resume' in sys.argv and result.exists() else []
for row in selected:
    if any(x['name']==row['name'] for x in results):continue
    start=time.monotonic()
    c,m=h.boot();h.enter(c,m,'uart')
    data=(audit/row['artifact']).read_bytes()
    original=h.module
    try:
        h.module=lambda name:data
        h.load(c,m,row['name'],'uart',True)
    finally:h.module=original
    before=sum(e[0]=='release' for e in m.events)
    m.feed(h.command(row['name']+' RUN',True))
    h.wait_prompt(c,m,'uart',True,30_000_000)
    text=h.text(m.bytes())
    assert 'FAIL' not in text and 'ERR ' not in text,(row['name'],text)
    if row['name']=='GRIDTEST':
        assert 'index=6 valid=1 fetch=42\noutside=0\n' in text,text
    elif row['name']=='TRISAITEST':
        assert re.search(r'empty=[1-9]\n',text) and 'reply=5\n' in text,text
        assert 'winpos=3 winner=2\n' in text and 'blockpos=3 cell=2\n' in text,text
    else:assert 'PASS' in text,(row['name'],text)
    assert h.word(m,'console_backend_link')==1 and m.active=='uart'
    assert sum(e[0]=='release' for e in m.events)==before
    assert not any(f.endpoint==0 for f in h.frames(m.bytes()))
    m.clear();m.feed(h.command('ECHO LIBRARIES ALIVE',True));h.wait_prompt(c,m,link=True)
    assert 'LIBRARIES ALIVE\n> ' in h.text(m.bytes())
    entry={'name':row['name'],'group':row['group'],'result':'PASS','seconds':round(time.monotonic()-start,3),'output':text,'lane':'uart','link_session_retained':True}
    results.append(entry);print('PASS',row['name'],entry['seconds'],flush=True)
    result.parent.mkdir(parents=True,exist_ok=True)
    result.write_text(json.dumps({'scope':'Real current OS and module machine code in functional ISA model; UART MMIO is simulated; not physical hardware','results':results},indent=2)+'\n')
