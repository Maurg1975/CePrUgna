#!/usr/bin/env python3
"""ISA3/OS 0.16.0 persistence migration. Mock FILE provider, not IndexedDB."""
from pathlib import Path
import sys,hashlib,struct,tempfile,subprocess,json,atexit
ROOT=Path(__file__).resolve().parents[2]
TMP=tempfile.TemporaryDirectory();atexit.register(TMP.cleanup)
APP_SPECS={'NOTE':'06_EXAMPLES/FILE/NOTE/NOTE.bin','SLOTLEDGER':'08_RELEASE_VALIDATION/PROGRAMS/SLOTLEDGER/SLOTLEDGER.bin'}
original=ROOT/'08_RELEASE_VALIDATION/FILETEST_0.1.0_STABLE/original'
for n in ('FILELAB','FILEID'):
    stem=Path(TMP.name)/n
    info=json.loads(subprocess.check_output(['node',str(ROOT/'02_TOOLCHAIN/compile_cepr.js'),str(original/(n+'.project')),str(original/(n+'.cepr')),str(stem),str(ROOT/'08_RELEASE_VALIDATION/LEGACY_FILE_053/FILE_v0.5.3_STABLE/FILE.cpl.json')],text=True))
    assert info['fitsTarget'] and not info['warnings'],info
    APP_SPECS[n]=str(stem.with_suffix('.bin'))
def sha(data):return hashlib.sha256(data).hexdigest()

def u16(buf,pos=0):return int.from_bytes(buf[pos:pos+2],'little')
def u32(buf,pos=0):return int.from_bytes(buf[pos:pos+4],'little')
def w16(x):return int(x).to_bytes(2,'little')
def w32(x):return int(x).to_bytes(4,'little')

class MiniFileHost:
    """Independent deterministic in-memory FILE endpoint test double (not production IndexedDB)."""
    def __init__(self,h):
        self.h=h;self.entries={};self.names={};self.handles={};self.next_id=100;self.next_handle=1
        self.calls=[];self.fail_once={}
    def error_next(self,opcode,status):self.fail_once[opcode]=status
    def handle(self,frame):
        assert frame.endpoint==10 and frame.opcode!=128
        p=frame.payload;rid=u16(p);assert rid!=0
        op=frame.opcode;self.calls.append(op)
        status=self.fail_once.pop(op,0)
        data=b''
        if not status:
            try:data=self.dispatch(op,p[2:])
            except KeyError:status=2
            except ValueError:status=1
        return self.h.lp.encode_frame(10,128,w16(rid)+bytes((op,status))+data)
    def dispatch(self,op,p):
        if op==1:
            assert not p
            return bytes((2,192,192,4,1))
        if op==2: # CREATE
            name=p.decode('utf-8');assert 1<=len(p)<=160
            assert len(self.handles)<4
            handle=self.next_handle;self.next_handle+=1
            self.handles[handle]={'mode':'write','name':name,'id':0,'data':b''}
            return w16(handle)+w32(0)+w32(0)
        if op in (5,9): # OPEN_READ, OPEN_EDIT
            assert len(p)==4
            rid=u32(p);entry=self.entries[rid]
            handle=self.next_handle;self.next_handle+=1
            assert len(self.handles)<4
            self.handles[handle]={'mode':'read' if op==5 else 'write','name':entry['name'],'id':rid,'data':entry['data']}
            return w16(handle)+w32(rid)+w32(len(entry['data']))
        if op==3: # WRITE
            assert len(p)>=7
            handle,offset,n=u16(p),u32(p,2),p[6]
            assert n<=192 and len(p)==7+n
            h=self.handles[handle];assert h['mode']=='write'
            old=h['data'];assert offset<=len(old)
            h['data']=old[:offset]+p[7:]+old[offset+n:]
            return w16(n)
        if op==4: # COMMIT
            assert len(p)==2
            handle=u16(p);h=self.handles[handle];assert h['mode']=='write'
            rid=h['id']
            if rid==0:
                rid=self.next_id;self.next_id+=1
            else:
                old=self.entries[rid]['name'];self.names[old].discard(rid)
            self.entries[rid]={'name':h['name'],'data':h['data']}
            self.names.setdefault(h['name'],set()).add(rid)
            h['mode']='committed';h['id']=rid
            return w32(rid)+w32(len(h['data']))
        if op==6: # READ
            assert len(p)==7
            handle,offset,n=u16(p),u32(p,2),p[6]
            assert n<=192
            h=self.handles[handle];assert h['mode']=='read'
            data=h['data'][offset:offset+n]
            return bytes((len(data), int(offset+len(data)>=len(h['data']))))+data
        if op==7: # CLOSE
            assert len(p)==2
            del self.handles[u16(p)]
            return b''
        if op==8: # STAT
            assert len(p)==4
            rid=u32(p);e=self.entries[rid]
            return w32(rid)+w32(len(e['data']))
        if op==10: # FIND
            name=p.decode('utf-8');ids=self.names.get(name,set())
            if len(ids)>1:raise ValueError('ambiguous name')
            if not ids:raise KeyError(name)
            rid=next(iter(ids));return w32(rid)+w32(len(self.entries[rid]['data']))
        if op==13: # TRUNCATE
            assert len(p)==6
            handle,new_size=u16(p),u32(p,2)
            h=self.handles[handle];assert h['mode']=='write' and new_size<=len(h['data'])
            h['data']=h['data'][:new_size]
            return w32(new_size)
        raise AssertionError('Unsupported FILE opcode in application test: '+str(op))

class Machine:
    def __init__(self):
        sys.path.insert(0,str(ROOT/'03_OS/CURRENT_EVENTS/04_TESTS'))
        import harness as h
        self.h=h;self.lane='uart'
        assert h.IMAGE==(ROOT/'03_OS/CURRENT_EVENTS/02_TARGET/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.bin').read_bytes()
        fw=bytearray(h.FW);fw[0x60:0x80]=struct.pack('<HHHHIIHHIIHH',0x5043,0x314D,1,2,0x01000000,0x01800000,1,0,0x0001F000,0x00020000,2,0);h.FW=bytes(fw)
        h.module=lambda name:(ROOT/APP_SPECS[name]).read_bytes()
        self.cpu,self.mem=h.boot();h.enter(self.cpu,self.mem,self.lane)
        assert h.word(self.mem,'module_stack_enabled')==1
        for name,val in [('module_next_addr',0x01000000),('arena_next_addr',0x017DF000),('platform_module_base',0x01000000),('platform_module_limit',0x017DF000)]:
            for j in range(4):self.mem[h.SYMS[name]+j]=(val>>(8*j))&255
        self.host=MiniFileHost(h)
    def load(self,name):self.h.load(self.cpu,self.mem,name,self.lane,True)
    def cmd(self,command,keyboard=None,prompt=None,host=False,max_steps=12_000_000):
        h=self.h;c=self.cpu;m=self.mem;lane=self.lane
        m.clear();m.feed(h.command(command,True),lane)
        parser=h.lp.LinkParser();last=0;text_parts=[];full=[];sent=False
        # For speed, parse only on changed transmission length.
        for i in range(max_steps):
            c.step();m.steps+=1
            assert not c.fault_lock and not c.ill_count,f'CPU fault at pc={c.pc:08X}'
            data=m.tx[lane]
            if len(data)!=last:
                packets=parser.feed(data[last:]);last=len(data)
                for f in packets:
                    full.append(f)
                    if f.endpoint==3 and f.opcode==1:text_parts.append(f.payload)
                    if f.endpoint==10:
                        assert host,f'Unexpected FILE operation {f.opcode} during {command}'
                        m.feed(self.host.handle(f),lane)
            if keyboard is not None and not sent and prompt and prompt.encode() in b''.join(text_parts):
                m.feed(h.lp.utf8_fragment(keyboard.encode())+h.lp.key_down(0x28),lane)
                sent=True
            if not m.rx[lane] and c.pc==h.SYMS['link_key_receive'] and len(data)>=len(h.FRAME_PROMPT) and data.endswith(h.FRAME_PROMPT):
                assert parser.buffered_bytes==0 and not parser.rejected_headers and not parser.rejected_checksums
                assert sent or keyboard is None,'Expected interactive prompt not reached'
                out=b''.join(text_parts).decode('utf-8')
                assert out.endswith('> '),out[-100:]
                assert not any(f.endpoint==0 and f.opcode==3 for f in full),'System error frame'
                return out,full,i+1
        raise AssertionError(f'Timeout {command}: pc={c.pc:08X}, last={b"".join(text_parts)[-150:]!r}, rx={len(m.rx[lane])}')


m=Machine();host=m.host
for app in APP_SPECS:m.load(app)
passed=0
def go(cmd,expected,keyboard=None,prompt=None,opens=0):
    global passed
    out,frames,steps=m.cmd(cmd,keyboard,prompt,True)
    assert expected in out,(cmd,out,expected)
    assert len(host.handles)==opens,(cmd,host.handles)
    assert m.h.word(m.mem,'module_stack_fault')==0
    passed+=1;print('PASS',cmd,repr(expected),flush=True)
    return frames

go('FILELAB CHECK','RUN SAVE FIRST')
f=go('FILELAB SAVE','FILE CONTENT OK');assert [x.opcode for x in f if x.endpoint==10]==[2,3,4,7,5,6,7];assert host.entries[100]['data']==b'CEPRUGNA FILE 0.2 OK!'
go('FILELAB CHECK','FILE CONTENT OK')
host.error_next(2,7);go('FILELAB SAVE','FILE REMOTE ERROR STATUS=7');assert len(host.entries)==1
go('FILEID GET','RUN PUT FIRST')
f=go('FILEID PUT','FILEID SAVED 200','persist053.bin','Name (e.g. binary.dat):');assert [x.opcode for x in f if x.endpoint==10]==[2,3,3,4,7]
payload=host.entries[101]['data'];expected=bytearray(200);expected[1]=255;expected[2]=13;expected[192]=128;expected[199]=127;assert payload==expected
go('FILEID GET','FILEID BINARY OK')
go('NOTE SHOW','FILE REMOTE ERROR STATUS=2')
go('NOTE EDIT','NOTE SALVATA','First note','NOTE: scrivi una riga');nid=next(iter(host.names['note0.txt']));assert host.entries[nid]['data']==b'First note'
go('NOTE SHOW','First note')
go('NOTE EDIT','NOTE SALVATA','B','NOTE: scrivi una riga');assert host.names['note0.txt']=={nid} and host.entries[nid]['data']==b'B'
go('NOTE SHOW','\nB\n')
host.error_next(10,12);go('NOTE EDIT','NOTE: AMBIGUOUS NAME OR FILE ERROR','No write','NOTE: scrivi una riga');assert host.entries[nid]['data']==b'B'
go('SLOTLEDGER INIT','INIT COMMITTED')
go('SLOTLEDGER SHOW','SEQ=1 A=100 B=100')
go('SLOTLEDGER MOVE','UPDATE COMMITTED')
go('SLOTLEDGER SHOW','SEQ=2 A=99 B=101')
go('SLOTLEDGER BACK','UPDATE COMMITTED')
go('SLOTLEDGER SHOW','SEQ=3 A=100 B=100')
committed={k:v.copy() for k,v in host.entries.items()};go('SLOTLEDGER STAGE','STAGED',opens=1);assert host.entries==committed
go('SLOTLEDGER SHOW','SEQ=3 A=100 B=100');assert host.entries==committed
go('SLOTLEDGER CORRUPTTEST','CORRUPTTEST COMPLETE - PASS')
assert all(host.entries[k]==v for k,v in committed.items())
go('SLOTLEDGER CRASHINIT','CRASHINIT: DIAG SEQ=1 COMMITTED')
go('SLOTLEDGER CRASHMOVE','UPDATE COMMITTED')
go('SLOTLEDGER CRASHSHOW','SEQ=2 A=99 B=101')
print(f'TOTAL {passed} PASS, FILE operations={len(host.calls)}',flush=True)
