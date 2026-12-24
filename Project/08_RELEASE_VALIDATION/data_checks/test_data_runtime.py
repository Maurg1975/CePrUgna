#!/usr/bin/env python3
"""Compiled OS + CePr modules in functional ISA, connected to actual JS receiver.

UART/TCP are simulated; unbounded FIFOs and instant TX do not validate hardware timing.
"""
from pathlib import Path
import sys,json,struct,hashlib,zlib,subprocess
complete,probes,result=map(Path,sys.argv[1:4]);complete=complete.resolve()
sys.path.insert(0,str(complete/'03_OS/CURRENT_EVENTS/04_TESTS'))
import harness as h
HERE=Path(__file__).resolve().parent
assert hashlib.sha256(h.IMAGE).hexdigest()=='fa7e11116b1b1845f7cef8ee9a28dc6fd13908b33d8ccf016bc371b5042aa6a0'
wire=h.lp.encode_frame
u16=lambda n:struct.pack('<H',n)
begin=lambda ident,n,crc:struct.pack('<HII',ident,n,crc)
status=lambda ident,code,pos=0:wire(4,5,struct.pack('<HBI',ident,code,pos))
object_bytes=bytes((19+73*i)%256 for i in range(1024))
results=[];traces=[];checked=0
def record(name,**kw):
    results.append(dict(test=name,result='PASS',**kw));print('PASS',name,flush=True)
def setup(lane,name,link=True):
    c,m=h.boot()
    if link:h.enter(c,m,lane)
    old=h.module
    try:
        h.module=lambda n:(probes/(n+'.bin')).read_bytes();h.load(c,m,name,lane,link)
    finally:h.module=old
    return c,m
def releases(m):return sum(e[0]=='release' for e in m.events)
def invoke(c,m,line,lane,extra=b''):
    m.clear();before=releases(m);m.feed(h.command(line,True)+extra,lane);h.wait_prompt(c,m,lane,True)
    raw=m.bytes(lane);fs=h.frames(raw)
    assert h.word(m,'console_backend_link')==1 and m.active==lane and releases(m)==before
    assert all(f.endpoint!=0 for f in fs)
    return h.text(raw),fs,raw
class Host:
    def __init__(self):
        self.p=subprocess.Popen(['node',str(HERE/'host_receiver.js'),str(complete)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True)
        self.hashes=self.call(reset=True)['hashes']
    def call(self,frames=(),reset=False):
        self.p.stdin.write(json.dumps(dict(reset=reset,frames=[dict(endpoint=f.endpoint,opcode=f.opcode,payload=f.payload.hex()) for f in frames]))+'\n');self.p.stdin.flush()
        r=json.loads(self.p.stdout.readline());assert not r.get('error') and not r['errors'],r
        return r
    def stop(self):self.p.stdin.close();assert self.p.wait(timeout=5)==0
host=Host()
names=['io','st','state','id','total','offset','confirmed','remote','retries','crc']
class Probe:
    def __init__(self,lane):self.lane=lane;self.c,self.m=setup(lane,'DATPROBE');self.snapshot=None
    def step(self,ep,op,p=b'',want=None,atomic=False,frames=None):
        global checked
        text,fs,raw=invoke(self.c,self.m,'DATPROBE STEP',self.lane,wire(ep,op,p))
        lines=text.split('STATE\n',1)[1].split('ENDSTATE\n',1)[0].splitlines()
        s=dict(zip(names,map(int,lines)));assert len(lines)==len(names) and s['io']==0,(text,s)
        if want:
            for k,v in want.items():assert s[k]==v,(ep,op,k,v,s)
        if atomic:
            assert {k:v for k,v in s.items() if k not in ('io','st')}=={k:v for k,v in self.snapshot.items() if k not in ('io','st')},(self.snapshot,s)
        data=[f for f in fs if f.endpoint==4]
        if frames is not None:assert [(f.opcode,f.payload) for f in data]==frames,(data,frames)
        self.snapshot=s;checked+=1;return s,data
    def ctrl(self,op,p=b'',**kw):return self.step(250,op,p,**kw)
    def recv(self,ident,code,pos=0,**kw):return self.step(4,5,struct.pack('<HBI',ident,code,pos),**kw)
    def reset(self):return self.ctrl(5,want=dict(st=0,state=0,id=0,total=0,offset=0,confirmed=0,remote=65535,retries=0,crc=0),frames=[])

try:
    for lane in ['uart','tcp']:
        p=Probe(lane);p.reset()
        # Known CRC vectors + incremental update, all byte values and null guards.
        for obj in [b'',b'123456789',b'CePrUgna',bytes(range(255)),object_bytes]:
            p.ctrl(6,want=dict(st=0,crc=0),frames=[])
            acc=b''
            for off in range(0,len(obj),137):
                part=obj[off:off+137];acc+=part;p.ctrl(7,part,want=dict(st=0,crc=zlib.crc32(acc)),frames=[])
            assert p.snapshot['crc']==zlib.crc32(obj)
        p.ctrl(10,u16(1),want=dict(st=260),atomic=True,frames=[])
        p.ctrl(10,u16(0),want=dict(st=0),atomic=True,frames=[])
        record('CRC32 independent vectors and segmented updates '+lane)
        p.reset();p.ctrl(1,begin(0,1,0),want=dict(st=259),atomic=True,frames=[])
        p.ctrl(2,b'X',want=dict(st=258),atomic=True,frames=[])
        p.ctrl(3,want=dict(st=258),atomic=True,frames=[])
        p.ctrl(4,want=dict(st=0),atomic=True,frames=[])
        p.ctrl(1,begin(65535,250,0x12345678),want=dict(st=0,state=1,id=65535,total=250),frames=[(1,struct.pack('<HI',65535,250))])
        p.ctrl(1,begin(2,0,0),want=dict(st=258),atomic=True,frames=[])
        p.ctrl(2,b'X',want=dict(st=258),atomic=True,frames=[])
        p.recv(42,0,want=dict(st=256),atomic=True,frames=[])
        p.step(7,7,b'\0\0',want=dict(st=256),atomic=True,frames=[])
        p.step(4,1,b'opaque',want=dict(st=256),atomic=True,frames=[])
        p.recv(0,0,want=dict(st=259),atomic=True,frames=[])
        for n in [0,1,6,8,255]:p.step(4,5,b'X'*n,want=dict(st=257),atomic=True,frames=[])
        p.ctrl(9,want=dict(st=260),atomic=True,frames=[])
        p.recv(65535,8,want=dict(st=263),atomic=True,frames=[])
        for code in [1,2,5,6,7]:p.recv(65535,code,250 if code in (1,5) else 0,want=dict(st=264),atomic=True,frames=[])
        p.recv(65535,0,1,want=dict(st=262),atomic=True,frames=[])
        p.recv(65535,0,want=dict(st=0,state=2,remote=0),frames=[])
        p.recv(65535,0,want=dict(st=264),atomic=True,frames=[])
        p.ctrl(3,want=dict(st=262),atomic=True,frames=[])
        p.ctrl(2,want=dict(st=261),atomic=True,frames=[])
        p.ctrl(2,b'X'*250,want=dict(st=261),atomic=True,frames=[])
        p.ctrl(8,u16(1),want=dict(st=260),atomic=True,frames=[])
        p.recv(65535,2,1,want=dict(st=262),atomic=True,frames=[])
        chunk=bytes(range(249));p.ctrl(2,chunk,want=dict(st=0,offset=249,confirmed=0),frames=[(2,struct.pack('<HI',65535,0)+chunk)])
        p.ctrl(2,b'XX',want=dict(st=262),atomic=True,frames=[])
        p.recv(65535,1,250,want=dict(st=264),atomic=True,frames=[])
        p.recv(65535,2,17,want=dict(st=0,state=2,offset=17,confirmed=17,retries=1),frames=[])
        p.recv(65535,2,17,want=dict(st=0,retries=2),frames=[])
        p.recv(65535,2,16,want=dict(st=262),atomic=True,frames=[])
        p.recv(65535,2,251,want=dict(st=262),atomic=True,frames=[])
        p.ctrl(2,bytes(range(233)),want=dict(st=0,offset=250),frames=[(2,struct.pack('<HI',65535,17)+bytes(range(233)))])
        for _ in range(2):p.ctrl(3,want=dict(st=0,state=3),frames=[(3,struct.pack('<HI',65535,0x12345678))])
        p.recv(65535,1,249,want=dict(st=262),atomic=True,frames=[])
        # A queued RESUME may arrive before a valid COMPLETE from our last COMMIT.
        p.recv(65535,2,249,want=dict(st=0,state=2,offset=249,confirmed=249,retries=3),frames=[])
        p.recv(65535,1,250,want=dict(st=0,state=4,offset=250,confirmed=250,remote=1),frames=[])
        p.recv(65535,1,250,want=dict(st=256),atomic=True,frames=[])
        p.ctrl(4,want=dict(st=0),atomic=True,frames=[])
        record('Guards, atomic rejection, little-endian wire, resume offsets and completion '+lane)
        for code in [3,4,5,6,7]:
            p.reset();p.ctrl(1,begin(10,0,0),want=dict(st=0,state=1))
            if code in [5,6,7]:p.recv(10,0,want=dict(st=0,state=2))
            if code==5:p.ctrl(3,want=dict(st=0,state=3))
            p.recv(10,code,1,want=dict(st=262),atomic=True,frames=[])
            p.recv(10,code,want=dict(st=0,state=5,remote=code),frames=[])
            p.ctrl(4,want=dict(st=0),atomic=True,frames=[])
        for stage in [1,2,3]:
            p.reset();p.ctrl(1,begin(11,0,0),want=dict(st=0,state=1))
            if stage>=2:p.recv(11,0,want=dict(st=0,state=2))
            if stage==3:p.ctrl(3,want=dict(st=0,state=3))
            p.ctrl(4,want=dict(st=0,state=6),frames=[(4,u16(11))]);p.ctrl(4,want=dict(st=0),atomic=True,frames=[])
        p.reset();p.ctrl(1,begin(12,0xffffffff,0),want=dict(st=0,total=0xffffffff),frames=[(1,struct.pack('<HI',12,0xffffffff))])
        p.recv(12,0,want=dict(st=0));p.recv(12,2,0xffffffff,want=dict(st=262),atomic=True,frames=[]);p.ctrl(4,want=dict(st=0))
        record('Peer error codes, idempotent abort in all active phases, U32 maximum header '+lane)
        # Every reply here is emitted by the exact integrated endpoint_events.js.
        for n in [0,1,249,250,1024]+([65537] if lane=='uart' else []):
            obj=bytes(i%256 for i in range(n));host.call(reset=True);p.reset()
            _,fs=p.ctrl(1,begin(23,n,zlib.crc32(obj)),want=dict(st=0,state=1));r=host.call(fs)
            assert len(r['responses'])==1 and not r['completed'];f=h.frames(bytes.fromhex(r['responses'][0]))[0]
            p.step(f.endpoint,f.opcode,f.payload,want=dict(st=0,state=2))
            for off in range(0,n,249):
                data=obj[off:off+249];_,fs=p.ctrl(2,data,want=dict(st=0,offset=off+len(data)))
                r=host.call(fs);assert not r['responses'] and not r['completed']
            _,fs=p.ctrl(3,want=dict(st=0,state=3));r=host.call(fs)
            assert len(r['completed'])==1 and bytes.fromhex(r['completed'][0]['data'])==obj
            assert r['completed'][0]['crc']==zlib.crc32(obj) and not r['active']
            f=h.frames(bytes.fromhex(r['responses'][0]))[0];p.step(f.endpoint,f.opcode,f.payload,want=dict(st=0,state=4,offset=n,confirmed=n))
        record('Actual receiver: empty/1/249/250/1024 byte objects'+('/65537 U32 carry' if lane=='uart' else '')+' '+lane)
        # Actual receiver failures, including BUSY: do not abort someone else's ID.
        host.call(reset=True);p.reset();seed=h.frames(wire(4,1,struct.pack('<HI',77,1)))
        host.call(seed);_,fs=p.ctrl(1,begin(78,0,0));r=host.call(fs)
        f=h.frames(bytes.fromhex(r['responses'][0]))[0];p.step(f.endpoint,f.opcode,f.payload,want=dict(st=0,state=5,remote=4));_,fs=p.ctrl(4,frames=[]);assert host.call(fs)['active']==[77]
        host.call(reset=True);p.reset();_,fs=p.ctrl(1,begin(78,1048577,0));r=host.call(fs)
        f=h.frames(bytes.fromhex(r['responses'][0]))[0];p.step(f.endpoint,f.opcode,f.payload,want=dict(st=0,state=5,remote=3));assert not r['active']
        host.call(reset=True);p.reset();_,fs=p.ctrl(1,begin(78,1,0));r=host.call(fs)
        f=h.frames(bytes.fromhex(r['responses'][0]))[0];p.step(f.endpoint,f.opcode,f.payload)
        _,fs=p.ctrl(2,b'X');assert not host.call(fs)['responses'];_,fs=p.ctrl(3);r=host.call(fs)
        f=h.frames(bytes.fromhex(r['responses'][0]))[0];p.step(f.endpoint,f.opcode,f.payload,want=dict(st=0,state=5,remote=5));assert not r['completed'] and not r['active']
        record('Actual receiver: BUSY ownership, 1 MiB admission limit and CRC rejection '+lane)

        c,m=setup(lane,'DATADEMO');ids=[]
        waits={h.SYMS['uart_getc_raw_wait'],h.SYMS['link_recv_capture_wait']}
        def exchange(incoming):
            m.clear();before=releases(m);m.feed(incoming,lane)
            h.run(c,lambda:not m.pending() and c.pc in waits)
            raw=m.bytes(lane);fs=h.frames(raw)
            assert h.word(m,'console_backend_link')==1 and m.active==lane and releases(m)==before
            assert all(f.endpoint!=0 for f in fs)
            return raw,fs
        for scenario in ['normal-1','normal-2','lost-chunk','crc-corruption','missing-ready-cancel','malformed-status','system-error','retry-limit']:
            host.call(reset=True);raw,fs=exchange(h.command('DATADEMO RUN',True));allwire=bytearray(raw);received=[];responses=[]
            first=next(f for f in fs if (f.endpoint,f.opcode)==(4,1));ident,total=struct.unpack('<HI',first.payload);ids.append(ident);assert total==1024
            r=host.call(fs);assert len(r['responses'])==1
            if scenario=='missing-ready-cancel':incoming=wire(1,1,u16(41))
            elif scenario=='malformed-status':incoming=wire(4,5,b'bad')
            elif scenario=='system-error':incoming=wire(0,3,b'\x04\x01\x03\0\0\0')
            else:incoming=bytes.fromhex(r['responses'][0])
            dropped=False;corrupted=False;resumes=0
            for turn in range(40):
                raw,fs=exchange(incoming);allwire.extend(raw)
                outgoing=[]
                for f in fs:
                    if (f.endpoint,f.opcode)==(4,2):
                        offset=struct.unpack_from('<I',f.payload,2)[0]
                        if scenario=='lost-chunk' and offset==160 and not dropped:dropped=True;continue
                        if scenario=='crc-corruption' and not corrupted:
                            corrupted=True;f=h.frames(wire(4,2,f.payload[:6]+bytes([f.payload[6]^1])+f.payload[7:]))[0]
                    outgoing.append(f)
                r=host.call(outgoing);received.extend(r['completed']);responses.extend(r['responses'])
                if raw.endswith(h.FRAME_PROMPT):break
                if scenario=='retry-limit':
                    resumes+=1;incoming=status(ident,2,0)
                else:
                    assert r['responses'],(scenario,turn,h.text(raw));incoming=b''.join(bytes.fromhex(x) for x in r['responses'])
            else:raise AssertionError('DATADEMO failed to return: '+scenario)
            text=h.text(bytes(allwire))
            if scenario.startswith('normal') or scenario=='lost-chunk':
                assert text.endswith('DATADEMO OK\n> '),text
                assert len(received)==1 and bytes.fromhex(received[0]['data'])==object_bytes
                assert received[0]['crc']==zlib.crc32(object_bytes) and not r['active']
            elif scenario=='crc-corruption':assert 'DATADEMO ERROR 302 REMOTE 5\n> ' in text and not received and not r['active'],text
            elif scenario=='missing-ready-cancel':assert text.endswith('DATADEMO CANCELLED\n> ') and not r['active'],text
            elif scenario=='malformed-status':assert text.endswith('DATADEMO ERROR 257 REMOTE 65535\n> ') and not r['active'],text
            elif scenario=='system-error':assert text.endswith('DATADEMO ERROR 301 REMOTE 65535\n> ') and not r['active'],text
            elif scenario=='retry-limit':assert text.endswith('DATADEMO ERROR 300 REMOTE 2\n> ') and resumes==17,text
            traces.append(dict(lane=lane,scenario=scenario,wire=bytes(allwire).hex(),responses=responses,completed=[{k:v for k,v in x.items() if k!='data'} for x in received]))
            text,_,_=invoke(c,m,'ECHO DATA ALIVE',lane);assert text.endswith('DATA ALIVE\n> ')
            record('DATADEMO '+scenario+' and ECHO in same LINK '+lane)
        assert len(ids)==len(set(ids)) and ids==list(range(257,257+len(ids)))
        record('Repeated RUN uses distinct nonzero IDs '+lane)
        exchange(h.command('DATADEMO RUN',True));m.clear();m.feed(h.CLOSE,lane);h.wait_prompt(c,m,lane,False)
        assert m.bytes(lane)==h.ACK+b'> '
        record('Explicit CLOSE remains OS-owned '+lane)
    c,m=setup('uart','DATADEMO',False);m.feed(h.command('DATADEMO RUN'));h.wait_prompt(c,m)
    assert b'ERR ENDPOINT REQUIRES LINKTERM\r\n> ' in m.bytes()
    record('RAW rejects DATADEMO before entry')
    report=dict(result='PASS',scope=__doc__,os_sha256=hashlib.sha256(h.IMAGE).hexdigest(),receiver_sha256=host.hashes,checked_probe_calls=checked,results=results,traces=traces,expected_object=dict(bytes=1024,crc32=f'{zlib.crc32(object_bytes):08X}',sha256=hashlib.sha256(object_bytes).hexdigest()))
    result.parent.mkdir(parents=True,exist_ok=True);result.write_text(json.dumps(report,indent=2)+'\n')
finally:host.stop()
