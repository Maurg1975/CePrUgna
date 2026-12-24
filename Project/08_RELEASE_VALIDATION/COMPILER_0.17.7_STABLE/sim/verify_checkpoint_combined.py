"""ISA3 + minimal FILE peer for transcript checks. Not a real IndexedDB test."""
from pathlib import Path
import sys,struct,re
P=Path(__file__).resolve().parents[1]; R=Path(sys.argv[1]).resolve()
sys.path.insert(0,str(R/'03_OS/CURRENT_EVENTS/04_TESTS'))
import harness as h
h.IMAGE,h.SYMS,_=h.isa.assemble(R/'03_OS/CURRENT_EVENTS/01_SOURCE/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.asm',image_base=0x10000,image_limit=0xF000)
assert h.IMAGE==(R/'03_OS/CURRENT_EVENTS/02_TARGET/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.bin').read_bytes()
fw=bytearray(h.FW); fw[0x60:0x80]=struct.pack('<HHHHIIHHIIHH',0x5043,0x314D,1,2,0x01000000,0x01800000,1,0,0x0001F000,0x00020000,2,0); h.FW=bytes(fw)
old=h.Memory.__getitem__
def get(self,a):
    if 0xFFFFFF10<=a<=0xFFFFFF13: return ((self.steps+0xFFF0)>>(8*(a-0xFFFFFF10)))&255
    return old(self,a)
h.Memory.__getitem__=get
oldset=h.Memory.__setitem__; parser=h.lp.LinkParser(); enabled=False
files={}; handles={}; commits=[]; transcript=bytearray(); ops=[]
def handle(f):
    if f.endpoint==3 and f.opcode==1:transcript.extend(f.payload)
    if f.endpoint!=10:return
    p=f.payload; op=f.opcode; rid=struct.unpack_from('<H',p)[0]; ops.append(op)
    if op==2:
        assert p[2:]==b'COMPILER_0.17.7_RC6_TEST.log'; assert not handles
        handles[1]=(0,bytearray(),{}); data=struct.pack('<HII',1,0,0)
    elif op==9:
        id=struct.unpack_from('<I',p,2)[0]; assert id in files and not handles
        b,meta=files[id]; handles[1]=(id,bytearray(b),dict(meta)); data=struct.pack('<HII',1,id,len(b))
    elif op==3:
        fh,off,n=struct.unpack_from('<HIB',p,2); id,b,meta=handles[fh]
        assert off==len(b) and len(p)==9+n and n<=192
        b.extend(p[9:]); data=struct.pack('<H',n)
    elif op==15:
        fh,kl,vl=struct.unpack_from('<HBB',p,2); id,b,meta=handles[fh]
        meta[p[6:6+kl].decode()]=p[6+kl:].decode(); data=b''
    elif op==4:
        fh=struct.unpack_from('<H',p,2)[0]; id,b,meta=handles[fh]; id=id or (len(files)+1)
        assert meta=={'content.type':'text/plain','content.charset':'utf-8'},meta
        files[id]=(bytes(b),dict(meta)); commits.append((id,len(b)))
        print('commit',len(commits),id,len(b),flush=True); data=struct.pack('<II',id,len(b))
    elif op==7:
        fh=struct.unpack_from('<H',p,2)[0]; del handles[fh];data=b''
    else: raise AssertionError((op,p))
    m.feed(h.lp.encode_frame(10,128,struct.pack('<HBB',rid,op,0)+data))
def put(self,a,v):
    oldset(self,a,v)
    if enabled and a==h.UART:
        for f in parser.feed(bytes([v&255])):handle(f)
h.Memory.__setitem__=put
b=(P/'TEST/COMPILERTEST.bin').read_bytes(); h.module=lambda name:b
c,m=h.boot();h.enter(c,m);h.load(c,m,'COMPILERTEST',link=True)
base=h.get32(m,h.SYMS['arena_next_addr']);enabled=True
m.feed(h.command('COMPILERTEST RUN',True))
partial='--partial' in sys.argv[2:]
try: h.run(c,lambda:len(commits)>=(2 if partial else 13) and not handles,limit=250000000)
finally: print(transcript.decode(errors='replace')[-5000:],flush=True)
assert len(files)==1 and len(commits)==(2 if partial else 13)
log=files[1][0].decode(); assert 'SMALL_STATIC_TOTAL=61' in log,log
if not partial:
    assert 'TOTAL 251 FAILED=0' in log,log
    assert 'COMPILERTEST COMPLETE - PASS (4/4)' in log,log
assert 'FAIL CASE=' not in log,log
assert log in re.sub(r'COMPILERTEST: log saved ID=\d+\r?\n','',transcript.decode()).replace('\r\n','\n')
assert h.get32(m,h.SYMS['arena_next_addr'])==base
(P/('COMPILER_SIM_PARTIAL.log' if partial else 'COMPILER_TEST_SIMULATED.log')).write_text(log)
print('SIM CHECKPOINT '+('PARTIAL ' if partial else '')+'PASS',flush=True)
