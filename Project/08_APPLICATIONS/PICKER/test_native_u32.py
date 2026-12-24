#!/usr/bin/env python3
"""Native ISA3+OS regression for generic resource picker selection by ID.
Uses a deterministic FILE provider; DOES NOT test physical Tang / IndexedDB.
"""
from pathlib import Path
import os,sys,struct
ROOT=Path(__file__).resolve().parent
if not os.environ.get('CEPR_OS_TESTS'):
    raise SystemExit('Set CEPR_OS_TESTS to Complete Suite/03_OS/CURRENT_EVENTS/04_TESTS')
C=Path(os.environ['CEPR_OS_TESTS']).resolve()
sys.path.insert(0,str(C)); import harness as h
_original=h.module
h.module=lambda name:(ROOT/'PICKER.bin').read_bytes() if name=='PICKER' else _original(name)
from link_protocol import LinkParser,encode_frame,key_down,key_up,utf8_fragment

class Provider:
    def __init__(self,m):
        self.m=m
        self.docs={i:bytearray((f'Doc-{i} heading\nBody number {i}\n').encode()) for i in range(65577,65587)}
        self.meta={i:{'content.type':'text/plain','content.charset':'utf-8'} for i in self.docs}
        self.docs[65578]=bytearray('Città 65578\nBody\n'.encode('utf-8'))
        self.docs[90]=bytearray(b'NOT A TEXT DOCUMENT')
        self.meta[90]={'content.type':'application/octet-stream'}
        self.handles={};self.staged={};self.ops=[];self.next_handle=1
    def respond(self,op,p):
        rid=struct.unpack_from('<H',p)[0];status=0;ans=b''
        if op==16:
            after=struct.unpack_from('<I',p,2)[0]
            limit,kl,vl=p[6:9]
            assert 1<=limit<=32 and len(p)==9+kl+vl
            key=p[9:9+kl].decode();value=p[9+kl:].decode()
            ids=[i for i in sorted(self.docs) if i>after and self.meta[i].get(key)==value]
            selected=ids[:limit]
            # A full page indicates there might be further entries; a final empty page is permitted.
            next_after=selected[-1] if len(selected)==limit else 0
            ans=bytes([len(selected)])+struct.pack('<I',next_after)+b''.join(struct.pack('<I',i) for i in selected)
            self.ops.append(('metafind',after,tuple(selected)))
        elif op==17:
            docid=struct.unpack_from('<I',p,2)[0]
            assert len(p)==6
            if docid not in self.docs:status=2
            else:
                name=('Città 65578' if docid==65578 else '' if docid==65579 else f'Note-{docid}').encode('utf-8')
                ans=bytes([len(name)])+name
            self.ops.append(('nameget',docid))
        elif op==8:
            docid=struct.unpack_from('<I',p,2)[0]
            if docid not in self.docs:status=2
            else:ans=struct.pack('<II',docid,len(self.docs[docid]))
            self.ops.append(('stat',docid))
        elif op==5:
            docid=struct.unpack_from('<I',p,2)[0]
            if docid not in self.docs: status=2
            else:
                fh=self.next_handle;self.next_handle+=1
                self.handles[fh]=[docid,bytearray(self.docs[docid])]
                ans=struct.pack('<HII',fh,docid,len(self.docs[docid]))
            self.ops.append(('openread',docid))
        elif op==9:
            docid=struct.unpack_from('<I',p,2)[0]
            if docid not in self.docs:status=2
            else:
                fh=self.next_handle;self.next_handle+=1
                self.handles[fh]=[docid,bytearray(self.docs[docid])]
                self.staged[fh]={}
                ans=struct.pack('<HII',fh,docid,len(self.docs[docid]))
            self.ops.append(('openedit',docid))
        elif op==6:
            fh,off,limit=struct.unpack_from('<HIB',p,2)
            docid,blob=self.handles[fh]
            piece=bytes(blob[off:off+limit]);ans=bytes([len(piece),int(off+len(piece)>=len(blob))])+piece
            self.ops.append(('read',docid,off))
        elif op==7:
            fh=struct.unpack_from('<H',p,2)[0]
            self.handles.pop(fh);self.staged.pop(fh,None)
            self.ops.append(('close',fh))
        elif op==14:
            docid=struct.unpack_from('<I',p,2)[0];kl=p[6]
            assert len(p)==7+kl
            key=p[7:].decode();value=self.meta.get(docid,{}).get(key)
            if value is None:status=2
            else:
                encoded=value.encode();ans=bytes([len(encoded)])+encoded
            self.ops.append(('metaget',docid,key))
        elif op==13:
            fh,n=struct.unpack_from('<HI',p,2)
            docid,blob=self.handles[fh]
            if n>len(blob):status=1
            else:del blob[n:];ans=struct.pack('<I',n)
            self.ops.append(('truncate',docid,n))
        elif op==3:
            fh,off,n=struct.unpack_from('<HIB',p,2)
            assert len(p)==9+n
            docid,blob=self.handles[fh];assert off<=len(blob)
            blob[off:off+n]=p[9:];ans=struct.pack('<H',n)
            self.ops.append(('write',docid,n))
        elif op==15:
            fh=struct.unpack_from('<H',p,2)[0];kl,vl=p[4:6]
            assert len(p)==6+kl+vl
            key=p[6:6+kl].decode();value=p[6+kl:].decode()
            self.staged[fh][key]=value
            self.ops.append(('metaset',key,value))
        elif op==4:
            fh=struct.unpack_from('<H',p,2)[0]
            docid,blob=self.handles[fh]
            self.docs[docid]=bytearray(blob);self.meta[docid].update(self.staged[fh])
            ans=struct.pack('<II',docid,len(blob))
            self.ops.append(('commit',docid))
        else:
            raise RuntimeError(f'unexpected FILE opcode {op} payload={p.hex()}')
        self.m.feed(encode_frame(10,128,struct.pack('<HBB',rid,op,status)+ans))


fw=bytearray(h.FW)
fw[0x60:0x80]=struct.pack('<HHHHIIHHIIHH',0x5043,0x314D,1,2,0x01000000,0x01800000,1,0,0x0001F000,0x00020000,2,0)
h.FW=bytes(fw)
c,m=h.boot();assert h.word(m,'module_stack_enabled')==1;h.enter(c,m)
def put32(addr,val):
 for j in range(4):m[addr+j]=(val>>(8*j))&255
put32(h.SYMS['module_next_addr'],0x01000000)
put32(h.SYMS['arena_next_addr'],0x017DF000)
put32(h.SYMS['platform_module_base'],0x01000000)
put32(h.SYMS['platform_module_limit'],0x017DF000)
h.load(c,m,'PICKER',link=True)
parser=LinkParser(); provider=Provider(m)
last=0;menus=['N','P','1'];state='menus';terminal_text=[]
m.feed(h.command('PICKER TEXT',True))
for i in range(25_000_000):
    c.step();m.steps+=1
    if c.fault_lock or c.ill_count:raise RuntimeError(f'ISA FAULT pc={c.pc:x}')
    raw=m.bytes();part=raw[last:];last=len(raw)
    if part:
        for f in parser.feed(part):
            if f.endpoint==10 and f.opcode!=128:provider.respond(f.opcode,f.payload)
            if (f.endpoint,f.opcode)==(3,10):m.feed(h.CAP)
            if f.endpoint==3 and f.opcode==1:
                terminal_text.append(f.payload)
                if state=='menus' and b'1-8 Select' in f.payload:
                    choice=menus.pop(0)
                    m.feed(h.command(choice,True))
                    if not menus:state='selection'
    if state=='selection' and c.pc==h.SYMS['link_key_receive'] and raw.endswith(h.FRAME_PROMPT):
        state='done';break
else:
    raise TimeoutError(f'timeout state={state} menus={menus} pc={c.pc:x} ops={provider.ops[-12:]} tail={m.bytes()[-200:]}')
queries=[x for x in provider.ops if x[0]=='metafind']
assert [q[1] for q in queries]==[0,65584,0],queries
assert [q[2] for q in queries]==[tuple(range(65577,65585)),(65585,65586),tuple(range(65577,65585))],queries
assert all(x[0] in ('metafind','nameget') for x in provider.ops),provider.ops
assert len([x for x in provider.ops if x[0]=='nameget'])==18
output=b''.join(terminal_text)
assert 'Città 65578'.encode('utf-8') in output,output[-1500:]
assert b'[unnamed]' in output,output[-1500:]
assert b'PICKER: Selected ID 65577' in output,output[-1500:]
assert not provider.handles
print('PASS PICKER TEXT: pagination N/P, NAME_GET UTF-8 and unnamed, selection U32 ID 65577 (above 65535), NO BLOB reads/writes')
print('steps',m.steps,'FILE requests',len(provider.ops))
