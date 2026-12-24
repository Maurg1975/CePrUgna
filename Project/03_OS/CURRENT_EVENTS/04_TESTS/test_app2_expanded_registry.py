#!/usr/bin/env python3
"""Native ISA3+OS direct EDITOR OPEN ID regression.
Uses a deterministic FILE provider; DOES NOT test physical Tang / IndexedDB.
"""
from pathlib import Path
import os,sys,struct
ROOT=Path(__file__).resolve().parent
C=ROOT
sys.path.insert(0,str(C)); import harness as h
_original=h.module
h.module=lambda name:(ROOT.parents[2]/'08_APPLICATIONS'/name/f'{name}.bin').read_bytes() if name in ('EDITOR','FILES') else (ROOT.parent/'10_HARDWARE_TEST'/f'{name}.bin').read_bytes() if name.startswith('R00') else _original(name)
from link_protocol import LinkParser,encode_frame,key_down,key_up,utf8_fragment

class Provider:
    def __init__(self,m):
        self.m=m
        self.docs={i:bytearray((f'Doc-{i} heading\nBody number {i}\n').encode()) for i in range(41,51)}
        self.meta={i:{'content.type':'text/plain','content.charset':'utf-8'} for i in self.docs}
        self.docs[42]=bytearray('Città 42\nBody\n'.encode('utf-8'))
        self.docs[90]=bytearray(b'NOT A TEXT DOCUMENT')
        self.meta[90]={'content.type':'application/octet-stream'}
        self.handles={};self.staged={};self.ops=[];self.next_handle=1;self.newnames={};self.names={41:"same"};self.meta[42]["content.type"]="text/x-cepr"
    def respond(self,op,p):
        rid=struct.unpack_from('<H',p)[0];status=0;ans=b''
        if op==18:
            after,limit=struct.unpack_from('<IB',p,2)
            ids=[i for i in sorted(self.docs) if i>after][:limit]
            ans=bytes([len(ids)])+struct.pack('<I',0)+b''.join(struct.pack('<II',i,len(self.docs[i])) for i in ids)
            self.ops.append(('list',after))
        elif op==2:
            fh=self.next_handle;self.next_handle+=1
            name=p[2:].decode();self.newnames[fh]=name
            self.handles[fh]=[0,bytearray()];self.staged[fh]={}
            ans=struct.pack('<HII',fh,0,0);self.ops.append(('create',name))
        elif op==16:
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
                name=('Città 42' if docid==42 else '' if docid==43 else f'Note-{docid}').encode('utf-8')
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
            if docid==0:
                docid=max(self.docs)+1;self.names[docid]=self.newnames.pop(fh);self.meta[docid]={}
                self.handles[fh][0]=docid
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
h.load(c,m,'EDITOR',link=True)
h.load(c,m,'FILES',link=True)
# Relocate existing EDITOR and FILES registry entries, not their payloads.
old_table=h.get32(m,h.SYMS['module_table_ptr']);old_bases=[h.get32(m,old_table+14*i+8) for i in range(2)]
for i in range(1,21):h.load(c,m,f'R{i:04d}',link=True)
new_table=h.get32(m,h.SYMS['module_table_ptr']);assert new_table!=old_table and h.word(m,'module_count')==22
assert [h.get32(m,new_table+14*i+8) for i in range(2)]==old_bases
print('PASS relocated registry containing existing EDITOR and FILES',flush=True)
provider=Provider(m)
parser=LinkParser();last=0
from collections import deque

def drive(command, actions, limit=15_000_000):
 global last
 steps=deque(actions);seen=[]
 m.feed(h.command(command,True))
 for i in range(limit):
  c.step();m.steps+=1
  if c.fault_lock or c.ill_count:raise RuntimeError(f'ISA FAULT pc={c.pc:x}')
  raw=m.tx["uart"];part=bytes(raw[last:]) if len(raw)!=last else b"";last=len(raw)
  if part:
   for f in parser.feed(part):
    if f.endpoint==10 and f.opcode!=128:provider.respond(f.opcode,f.payload)
    if (f.endpoint,f.opcode)==(3,10):m.feed(h.CAP)
    if f.endpoint==3 and f.opcode==1:
     seen.append(f.payload)
     if steps and steps[0][0] in f.payload:
      _,data=steps.popleft();m.feed(data)
  if not steps and c.pc==h.SYMS['link_key_receive'] and raw.endswith(h.FRAME_PROMPT) and not m.pending():
   return seen
 raise RuntimeError((command,list(steps),seen[-10:],provider.ops[-10:],hex(c.pc)))

def key(k):return key_down(k)+key_up(k)
def cmd(s):return h.command(s,True)

ops=len(provider.ops)
drive('FILES RUN',[(b'E Open',key(59)),(b'E Open',key(41))]);assert sum(x[0]=='list' for x in provider.ops[ops:])>=2;print('PASS list and F2 refresh',flush=True)
ops=len(provider.ops)
drive('FILES RUN',[(b'E Open',key(81)+utf8_fragment(b'e')),(b'F2 Save',key(41)),(b'E Open',key(41))]);assert ('stat',42) in provider.ops[ops:];assert sum(x[0]=='list' for x in provider.ops[ops:])>=2;assert h.word(m,'app2_stage')==0;print('PASS FILES -> EDITOR OPEN -> FILES',flush=True)
ops=len(provider.ops)
drive('FILES RUN',[(b'E Open',utf8_fragment(b'n')),(b'Enter Confirm',utf8_fragment(b'RC1 test')+key(40)),(b'E Open',key(41))]);nid=max(provider.docs);assert provider.names[nid]=='RC1 test' and provider.docs[nid]==b'' and provider.meta[nid]=={'content.type':'text/plain','content.charset':'utf-8'};assert not provider.handles;print('PASS create empty UTF-8 text and close',flush=True)
