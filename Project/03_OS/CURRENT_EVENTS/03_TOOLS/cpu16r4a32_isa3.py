#!/usr/bin/env python3
"""Assembler/disassembler + functional reference model for CPU16-R4A32 ISA 3.0 Final 1.0.

Architectural data width: 16 bits (R0-R3).
Architectural address width: 32 bits (A0-A3, PC, EPC, memory addresses).
Primary encoding: bits 7:4 opcode, 3:2 A, 1:0 B.
Instruction lengths are 1, 3, or 5 bytes.
"""
from __future__ import annotations
import argparse, ast, re
from pathlib import Path

class AsmError(Exception): pass
class CPUFault(Exception): pass

R_RE = re.compile(r'^R([0-3])$', re.I)
A_RE = re.compile(r'^A([0-3])$', re.I)
SYM_RE = re.compile(r'\b[A-Za-z_][A-Za-z0-9_]*\b')

OP_MOV_RR=0x0; OP_ADD_RR=0x1; OP_SUB=0x2; OP_NAND=0x3; OP_LT=0x4; OP_R_MISC=0x5
OP_LD16=0x6; OP_ST16=0x7; OP_MOV_AA=0x8; OP_ADDA_R=0x9; OP_LD16_BD=0xA; OP_ST16_BD=0xB
OP_LD32=0xC; OP_ST32=0xD; OP_BRANCH=0xE; OP_SYS=0xF
ENC_IRET=0xF0; ENC_JMP_REL=0xF1
ENC_JMP_A_BASE=0xF4   # F4..F7
ENC_LDA32_BASE=0xF8   # F8..FB
ENC_ADDAI_BASE=0xFC   # FC..FF

VEC_RESET=0x00000000; VEC_ILL=0x00000020; VEC_IRQ=0x00000040
CAUSE_NONE=0; CAUSE_ILL=1; CAUSE_IRQ=2
REF_IMAGE_LIMIT=65536

CYCLES={
    'RR':4, 'SHR':4, 'MOV_AA':4, 'ADDA_R':4,
    'LD16_REG':5, 'ST16_REG':4, 'LD16_EXT':7, 'ST16_EXT':6,
    'LD32':7, 'ST32':5, 'LD32_REL':9, 'ST32_REL':7, 'EXT16':5, 'IMM32':7,
    'JMPA':4, 'IRET':4,
}

def strip_comment(s): return s.split(';',1)[0].strip()
def split_operands(text):
    out=[]; cur=''; depth=0
    for ch in text:
        if ch in '[(': depth += 1
        elif ch in '])': depth -= 1
        if ch==',' and depth==0: out.append(cur.strip()); cur=''
        else: cur+=ch
    if cur.strip(): out.append(cur.strip())
    return out

def rnum(s):
    m=R_RE.fullmatch(s.strip()); return None if not m else int(m.group(1))
def anum(s):
    m=A_RE.fullmatch(s.strip()); return None if not m else int(m.group(1))

def safe_eval(expr,symbols):
    expr=expr.strip()
    try: node=ast.parse(expr,mode='eval')
    except SyntaxError as e: raise AsmError(f'bad expression {expr!r}: {e}')
    def ev(n):
        if isinstance(n,ast.Expression): return ev(n.body)
        if isinstance(n,ast.Constant) and isinstance(n.value,int): return n.value
        if isinstance(n,ast.Name):
            if n.id not in symbols: raise AsmError(f'unknown symbol {n.id}')
            return symbols[n.id]
        if isinstance(n,ast.UnaryOp) and isinstance(n.op,(ast.UAdd,ast.USub,ast.Invert)):
            v=ev(n.operand)
            if isinstance(n.op,ast.UAdd): return +v
            if isinstance(n.op,ast.USub): return -v
            return ~v
        if isinstance(n,ast.BinOp) and isinstance(n.op,(ast.Add,ast.Sub,ast.Mult,ast.FloorDiv,ast.Mod,ast.LShift,ast.RShift,ast.BitOr,ast.BitAnd,ast.BitXor)):
            a,b=ev(n.left),ev(n.right)
            if isinstance(n.op,ast.Add): return a+b
            if isinstance(n.op,ast.Sub): return a-b
            if isinstance(n.op,ast.Mult): return a*b
            if isinstance(n.op,ast.FloorDiv): return a//b
            if isinstance(n.op,ast.Mod): return a%b
            if isinstance(n.op,ast.LShift): return a<<b
            if isinstance(n.op,ast.RShift): return a>>b
            if isinstance(n.op,ast.BitOr): return a|b
            if isinstance(n.op,ast.BitAnd): return a&b
            if isinstance(n.op,ast.BitXor): return a^b
        raise AsmError(f'unsupported expression {expr!r}')
    return ev(node)

def has_symbol(expr): return bool(SYM_RE.search(expr))
def enc16(v):
    v &= 0xffff; return bytes((v&255,(v>>8)&255))
def enc32(v):
    v &= 0xffffffff; return bytes((v&255,(v>>8)&255,(v>>16)&255,(v>>24)&255))

def dec16(mem,a):
    a&=0xffffffff; return mem[a] | (mem[(a+1)&0xffffffff]<<8)
def wr16(mem,a,v):
    a&=0xffffffff; v&=0xffff; mem[a]=v&255; mem[(a+1)&0xffffffff]=(v>>8)&255
def dec32(mem,a):
    a&=0xffffffff
    return mem[a] | (mem[(a+1)&0xffffffff]<<8) | (mem[(a+2)&0xffffffff]<<16) | (mem[(a+3)&0xffffffff]<<24)
def wr32(mem,a,v):
    a&=0xffffffff; v&=0xffffffff
    for i in range(4): mem[(a+i)&0xffffffff]=(v>>(8*i))&255

def sext16(v):
    v &= 0xffff
    return v-0x10000 if v&0x8000 else v

def parse_label_prefix(s):
    labels=[]
    while True:
        m=re.match(r'^([A-Za-z_][A-Za-z0-9_]*):\s*(.*)$',s)
        if not m: break
        labels.append(m.group(1)); s=m.group(2).strip()
        if not s: break
    return labels,s

def source_lines(path):
    out=[]
    for n,raw in enumerate(Path(path).read_text(encoding='utf-8').splitlines(),1):
        s=strip_comment(raw)
        if s: out.append((n,raw.rstrip(),s))
    return out

def parse_mem(s):
    """Return ('pc',expr) or ('areg',Areg,disp) for bracket operands."""
    s=s.strip()
    if not (s.startswith('[') and s.endswith(']')): return None
    inner=s[1:-1].strip()
    if inner.startswith('+'): return ('pc',inner[1:].strip())
    m=re.match(r'^(A[0-3])(?:\s*([+-])\s*(.+))?$',inner,re.I)
    if not m: raise AsmError(f'bad memory operand {s!r}; A0-A3 or [+d] required')
    ar=anum(m.group(1)); sign=m.group(2); expr=m.group(3)
    if sign is None: return ('areg',ar,'0')
    return ('areg',ar, expr if sign=='+' else f'-({expr})')

def safe_zero_disp(expr): return expr.strip() in ('0','+0','0x0','0X0','0x0000','0X0000')

def stmt_size(s):
    low=s.lower()
    if low.startswith('.org') or low.startswith('.equ'): return 0
    if low.startswith('.byte'): return len(split_operands(s[5:].strip()))
    if low.startswith('.word') or low.startswith('.data'):
        body=s.split(None,1)[1] if ' ' in s else ''; return 2*len(split_operands(body))
    if low.startswith('.addr') or low.startswith('.dword'):
        body=s.split(None,1)[1] if ' ' in s else ''; return 4*len(split_operands(body))
    head,*rest=s.split(None,1); m=head.upper(); args=split_operands(rest[0] if rest else '')
    if m=='IRET': return 1
    if m in ('SHR','RET'): return 1
    if m=='JMP': return 1 if len(args)==1 and anum(args[0]) is not None else 3
    if m in ('JZ','CALL','LEA'): return 3
    if m=='ADD':
        if len(args)!=2: raise AsmError('ADD requires two operands')
        if rnum(args[0]) is not None:
            return 3 if args[1].strip().startswith('#') else 1
        if anum(args[0]) is not None:
            return 3 if args[1].strip().startswith('#') else 1
        raise AsmError('ADD destination must be Rn or An')
    if m in ('SUB','NAND','LT'): return 1
    if m=='MOV':
        if len(args)!=2: raise AsmError('MOV requires two operands')
        d,sr=args; rd=rnum(d); rs=rnum(sr); ad=anum(d); ass=anum(sr)
        md=parse_mem(d) if d.startswith('[') else None; ms=parse_mem(sr) if sr.startswith('[') else None
        if rd is not None and rs is not None: return 1
        if ad is not None and ass is not None: return 1
        if rd is not None and sr.startswith('#'): return 3
        if ad is not None and sr.startswith('#'): return 5
        if rd is not None and ms:
            if ms[0]=='pc': raise AsmError('16-bit data PC-relative load is not in ISA3 EXP RC1')
            return 1 if safe_zero_disp(ms[2]) else 3
        if md and rs is not None:
            if md[0]=='pc': raise AsmError('16-bit data PC-relative store is not in ISA3 EXP RC1')
            return 1 if safe_zero_disp(md[2]) else 3
        if ad is not None and ms:
            if ms[0]=='pc': return 3
            if not safe_zero_disp(ms[2]): raise AsmError('32-bit address load supports [An] or [+d]')
            return 1
        if md and ass is not None:
            if md[0]=='pc': return 3
            if not safe_zero_disp(md[2]): raise AsmError('32-bit address store supports [An] or [+d]')
            return 1
        raise AsmError(f'unsupported MOV form {s!r}')
    raise AsmError(f'unknown statement {s!r}')

def first_pass(lines, image_base=0, image_limit=REF_IMAGE_LIMIT):
    pc=image_base; symbols={}; rec=[]
    for ln,raw,s0 in lines:
        labs,s=parse_label_prefix(s0)
        for lab in labs:
            if lab in symbols: raise AsmError(f'line {ln}: duplicate symbol {lab}')
            symbols[lab]=pc
        if not s: rec.append((ln,raw,pc,'')); continue
        if s.lower().startswith('.equ'):
            body=s[4:].strip()
            if ',' in body: name,expr=body.split(',',1)
            else:
                xs=body.split(None,1)
                if len(xs)!=2: raise AsmError(f'line {ln}: .equ NAME, EXPR')
                name,expr=xs
            symbols[name.strip()]=safe_eval(expr.strip(),symbols); rec.append((ln,raw,pc,s)); continue
        if s.lower().startswith('.org'):
            new=safe_eval(s[4:].strip(),symbols)
            if not 0<=new<=0xffffffff: raise AsmError(f'line {ln}: .org outside 32-bit address space')
            if new<pc: raise AsmError(f'line {ln}: .org may not move backward')
            if new<image_base or new>image_base+image_limit: raise AsmError(f'line {ln}: .org outside selected image segment')
            pc=new; rec.append((ln,raw,pc,s)); continue
        sz=stmt_size(s); rec.append((ln,raw,pc,s)); pc+=sz
        if pc>image_base+image_limit: raise AsmError(f'line {ln}: selected image segment limit exceeded')
    return symbols,rec,pc

def rel16(expr,symbols,I):
    expr=expr.strip()
    if expr.startswith('#'): expr=expr[1:].strip()
    v=safe_eval(expr,symbols)
    if has_symbol(expr):
        d=v-I
        if not -32768<=d<=32767: raise AsmError(f'PC-relative target out of signed-16 range: {expr}')
        return d & 0xffff
    return v & 0xffff

def encode_instruction(s,symbols,I):
    head,*rest=s.split(None,1); m=head.upper(); args=split_operands(rest[0] if rest else '')
    if m=='IRET':
        if args: raise AsmError('IRET takes no operands')
        return bytes([ENC_IRET])
    if m=='SHR':
        if len(args)!=1 or rnum(args[0]) is None: raise AsmError('SHR form is SHR Rn')
        return bytes([(OP_R_MISC<<4)|(rnum(args[0])<<2)|0])
    if m=='RET':
        if len(args)!=1 or anum(args[0]) is None: raise AsmError('RET form is RET An')
        return bytes([ENC_JMP_A_BASE|anum(args[0])])
    if m=='ADD':
        if len(args)!=2: raise AsmError('ADD requires two operands')
        rd,ad=rnum(args[0]),anum(args[0]); rhs=args[1].strip()
        if rd is not None:
            rs=rnum(rhs)
            if rs is not None: return bytes([(OP_ADD_RR<<4)|(rd<<2)|rs])
            if rhs.startswith('#'): return bytes([(OP_R_MISC<<4)|(rd<<2)|1])+enc16(safe_eval(rhs[1:],symbols))
            raise AsmError('ADD R form is ADD Rd,Rs or ADD Rd,#imm16')
        if ad is not None:
            rs=rnum(rhs)
            if rs is not None: return bytes([(OP_ADDA_R<<4)|(ad<<2)|rs])
            if rhs.startswith('#'): return bytes([ENC_ADDAI_BASE|ad])+enc16(safe_eval(rhs[1:],symbols))
            raise AsmError('ADD A form is ADD Ad,Rs or ADD Ad,#simm16')
        raise AsmError('ADD destination must be Rn or An')
    if m in ('SUB','NAND','LT'):
        if len(args)!=2: raise AsmError(f'{m} requires Rd,Rs')
        rd,rs=rnum(args[0]),rnum(args[1])
        if rd is None or rs is None: raise AsmError(f'{m} form is {m} Rd,Rs')
        op={'SUB':OP_SUB,'NAND':OP_NAND,'LT':OP_LT}[m]
        return bytes([(op<<4)|(rd<<2)|rs])
    if m=='JZ':
        if len(args)!=2 or rnum(args[0]) is None: raise AsmError('JZ form is JZ Rn,target')
        return bytes([(OP_BRANCH<<4)|(rnum(args[0])<<2)|0])+enc16(rel16(args[1],symbols,I))
    if m=='CALL':
        if len(args)!=2 or anum(args[0]) is None: raise AsmError('CALL form is CALL Alink,target')
        return bytes([(OP_BRANCH<<4)|(anum(args[0])<<2)|1])+enc16(rel16(args[1],symbols,I))
    if m=='LEA':
        if len(args)!=2 or anum(args[0]) is None: raise AsmError('LEA form is LEA Ad,target')
        return bytes([(OP_BRANCH<<4)|(anum(args[0])<<2)|2])+enc16(rel16(args[1],symbols,I))
    if m=='JMP':
        if len(args)!=1: raise AsmError('JMP requires target or An')
        ar=anum(args[0])
        if ar is not None: return bytes([ENC_JMP_A_BASE|ar])
        return bytes([ENC_JMP_REL])+enc16(rel16(args[0],symbols,I))
    if m!='MOV': raise AsmError(f'unknown instruction {m}')
    if len(args)!=2: raise AsmError('MOV requires two operands')
    d,sr=args; rd=rnum(d); rs=rnum(sr); ad=anum(d); ass=anum(sr)
    md=parse_mem(d) if d.startswith('[') else None; ms=parse_mem(sr) if sr.startswith('[') else None
    if rd is not None and rs is not None: return bytes([(OP_MOV_RR<<4)|(rd<<2)|rs])
    if ad is not None and ass is not None: return bytes([(OP_MOV_AA<<4)|(ad<<2)|ass])
    if rd is not None and sr.startswith('#'): return bytes([(OP_R_MISC<<4)|(rd<<2)|2])+enc16(safe_eval(sr[1:],symbols))
    if ad is not None and sr.startswith('#'): return bytes([ENC_LDA32_BASE|ad])+enc32(safe_eval(sr[1:],symbols))
    if rd is not None and ms:
        if ms[0]=='pc': raise AsmError('16-bit data PC-relative load is not in ISA3 EXP RC1')
        _,ab,disp=ms
        if safe_zero_disp(disp): return bytes([(OP_LD16<<4)|(rd<<2)|ab])
        return bytes([(OP_LD16_BD<<4)|(rd<<2)|ab])+enc16(safe_eval(disp,symbols))
    if md and rs is not None:
        if md[0]=='pc': raise AsmError('16-bit data PC-relative store is not in ISA3 EXP RC1')
        _,aa,disp=md
        if safe_zero_disp(disp): return bytes([(OP_ST16<<4)|(aa<<2)|rs])
        return bytes([(OP_ST16_BD<<4)|(aa<<2)|rs])+enc16(safe_eval(disp,symbols))
    if ad is not None and ms:
        if ms[0]=='pc': return bytes([(OP_R_MISC<<4)|(ad<<2)|3])+enc16(rel16(ms[1],symbols,I))
        _,aa,disp=ms
        if not safe_zero_disp(disp): raise AsmError('MOV Ad,[As] has no displacement in ISA3 EXP RC1')
        return bytes([(OP_LD32<<4)|(ad<<2)|aa])
    if md and ass is not None:
        if md[0]=='pc': return bytes([(OP_BRANCH<<4)|(ass<<2)|3])+enc16(rel16(md[1],symbols,I))
        _,aa,disp=md
        if not safe_zero_disp(disp): raise AsmError('MOV [Aa],As has no displacement in ISA3 EXP RC1')
        return bytes([(OP_ST32<<4)|(aa<<2)|ass])
    raise AsmError(f'unsupported MOV form: {d}, {sr}')

def assemble(path, image_base=0, image_limit=REF_IMAGE_LIMIT):
    lines=source_lines(path); symbols,records,endpc=first_pass(lines, image_base=image_base, image_limit=image_limit)
    image=bytearray(); listing=[]
    for ln,raw,I,s in records:
        if not s: continue
        low=s.lower()
        if low.startswith('.equ'): continue
        if low.startswith('.org'):
            new=safe_eval(s[4:].strip(),symbols)
            off=new-image_base
            if off>len(image): image.extend(b'\0'*(off-len(image)))
            continue
        off=I-image_base
        if off<0: raise AsmError(f'line {ln}: address before selected image base')
        if off>len(image): image.extend(b'\0'*(off-len(image)))
        if low.startswith('.byte'):
            data=bytes(safe_eval(x,symbols)&255 for x in split_operands(s[5:].strip()))
        elif low.startswith('.word') or low.startswith('.data'):
            body=s.split(None,1)[1] if ' ' in s else ''; data=b''.join(enc16(safe_eval(x,symbols)) for x in split_operands(body))
        elif low.startswith('.addr') or low.startswith('.dword'):
            body=s.split(None,1)[1] if ' ' in s else ''; data=b''.join(enc32(safe_eval(x,symbols)) for x in split_operands(body))
        else: data=encode_instruction(s,symbols,I)
        if len(image)==off: image.extend(data)
        else:
            need=off+len(data)-len(image)
            if need>0: image.extend(b'\0'*need)
            image[off:off+len(data)]=data
        listing.append(f'{I:08X}: {data.hex(" ").upper():<15} {raw.strip()}')
    return bytes(image),symbols,listing

def decode_one(data,p=0):
    b=data[p]; op=b>>4; a=(b>>2)&3; bb=b&3
    def w16():
        if p+2>=len(data): raise CPUFault('truncated instruction')
        return data[p+1]|(data[p+2]<<8)
    def w32():
        if p+4>=len(data): raise CPUFault('truncated instruction')
        return data[p+1]|(data[p+2]<<8)|(data[p+3]<<16)|(data[p+4]<<24)
    if op==OP_MOV_RR: return 1,f'MOV R{a},R{bb}','RR'
    if op==OP_ADD_RR: return 1,f'ADD R{a},R{bb}','RR'
    if op==OP_SUB: return 1,f'SUB R{a},R{bb}','RR'
    if op==OP_NAND: return 1,f'NAND R{a},R{bb}','RR'
    if op==OP_LT: return 1,f'LT R{a},R{bb}','RR'
    if op==OP_R_MISC:
        if bb==0: return 1,f'SHR R{a}','SHR'
        if bb==1: return 3,f'ADD R{a},#{w16():#06x}','EXT16'
        if bb==2: return 3,f'MOV R{a},#{w16():#06x}','EXT16'
        return 3,f'MOV A{a},[+{w16():#06x}]','LD32_REL'
    if op==OP_LD16: return 1,f'MOV R{a},[A{bb}]','LD16_REG'
    if op==OP_ST16: return 1,f'MOV [A{a}],R{bb}','ST16_REG'
    if op==OP_MOV_AA: return 1,f'MOV A{a},A{bb}','MOV_AA'
    if op==OP_ADDA_R: return 1,f'ADD A{a},R{bb}','ADDA_R'
    if op==OP_LD16_BD: return 3,f'MOV R{a},[A{bb}+{w16():#06x}]','LD16_EXT'
    if op==OP_ST16_BD: return 3,f'MOV [A{a}+{w16():#06x}],R{bb}','ST16_EXT'
    if op==OP_LD32: return 1,f'MOV A{a},[A{bb}]','LD32'
    if op==OP_ST32: return 1,f'MOV [A{a}],A{bb}','ST32'
    if op==OP_BRANCH:
        if bb==0: return 3,f'JZ R{a},{w16():#06x}','EXT16'
        if bb==1: return 3,f'CALL A{a},{w16():#06x}','EXT16'
        if bb==2: return 3,f'LEA A{a},{w16():#06x}','EXT16'
        if bb==3: return 3,f'MOV [+{w16():#06x}],A{a}','ST32_REL'
    if op==OP_SYS:
        if b==ENC_IRET: return 1,'IRET','IRET'
        if b==ENC_JMP_REL: return 3,f'JMP {w16():#06x}','EXT16'
        if 0xF4<=b<=0xF7: return 1,f'JMP A{b&3}','JMPA'
        if 0xF8<=b<=0xFB: return 5,f'MOV A{b&3},#{w32():#010x}','IMM32'
        if 0xFC<=b<=0xFF: return 3,f'ADD A{b&3},#{w16():#06x}','EXT16'
        return 1,f'.byte 0x{b:02X} ; ILL','ILL'
    raise AssertionError

def disassemble(data,start=0,limit=None):
    p=start; end=len(data) if limit is None else min(len(data),start+limit); out=[]
    while p<end:
        try: n,txt,_=decode_one(data,p)
        except CPUFault: n=1; txt=f'.byte 0x{data[p]:02X}'
        raw=data[p:min(end,p+n)]
        out.append(f'{p:08X}: {raw.hex(" ").upper():<15} {txt}')
        p+=n
    return out

class SparseMemory32:
    def __init__(self,image=b''):
        self.low=bytearray(65536); self.high={}
        self.low[:min(len(image),65536)]=image[:65536]
    def __getitem__(self,a):
        a &= 0xffffffff
        if a<65536: return self.low[a]
        return self.high.get(a,0)
    def __setitem__(self,a,v):
        a &= 0xffffffff; v &= 0xff
        if a<65536: self.low[a]=v
        elif v: self.high[a]=v
        else: self.high.pop(a,None)

class CPU16R4A32:
    def __init__(self,image=b''):
        self.mem=SparseMemory32(image)
        self.r=[0,0,0,0]; self.a=[0,0,0,0]
        self.pc=VEC_RESET; self.epc=0; self.cause=0; self.trap_active=False; self.fault_lock=False
        self.retired=0; self.cycles=0; self.ill_count=0; self.irq_count=0; self.iret_count=0
    def _trap_ill(self,I):
        self.ill_count+=1
        if self.trap_active: self.fault_lock=True; return
        self.epc=I; self.cause=CAUSE_ILL; self.trap_active=True; self.pc=VEC_ILL
    def step(self,irq=False):
        if self.fault_lock: return {'kind':'LOCK','cycles':0,'I':self.pc}
        I=self.pc; b=self.mem[I]; op=b>>4; x=(b>>2)&3; y=b&3
        def f16(): return dec16(self.mem,(I+1)&0xffffffff)
        def f32(): return dec32(self.mem,(I+1)&0xffffffff)
        kind='ILL'; nextpc=None; opname='ILL'
        if op==OP_MOV_RR:
            self.r[x]=self.r[y]; kind='RR'; opname='MOV'; nextpc=(I+1)&0xffffffff
        elif op==OP_ADD_RR:
            self.r[x]=(self.r[x]+self.r[y])&0xffff; kind='RR'; opname='ADD'; nextpc=(I+1)&0xffffffff
        elif op==OP_SUB:
            self.r[x]=(self.r[x]-self.r[y])&0xffff; kind='RR'; opname='SUB'; nextpc=(I+1)&0xffffffff
        elif op==OP_NAND:
            self.r[x]=(~(self.r[x]&self.r[y]))&0xffff; kind='RR'; opname='NAND'; nextpc=(I+1)&0xffffffff
        elif op==OP_LT:
            self.r[x]=1 if self.r[x]<self.r[y] else 0; kind='RR'; opname='LT'; nextpc=(I+1)&0xffffffff
        elif op==OP_R_MISC and y==0:
            self.r[x]=(self.r[x]>>1)&0xffff; kind='SHR'; opname='SHR'; nextpc=(I+1)&0xffffffff
        elif op==OP_R_MISC and y==1:
            self.r[x]=(self.r[x]+f16())&0xffff; kind='EXT16'; opname='ADD'; nextpc=(I+3)&0xffffffff
        elif op==OP_R_MISC and y==2:
            self.r[x]=f16(); kind='EXT16'; opname='MOV'; nextpc=(I+3)&0xffffffff
        elif op==OP_R_MISC and y==3:
            ea=(I+sext16(f16()))&0xffffffff; self.a[x]=dec32(self.mem,ea); kind='LD32_REL'; opname='MOVA'; nextpc=(I+3)&0xffffffff
        elif op==OP_LD16:
            self.r[x]=dec16(self.mem,self.a[y]); kind='LD16_REG'; opname='MOV'; nextpc=(I+1)&0xffffffff
        elif op==OP_ST16:
            wr16(self.mem,self.a[x],self.r[y]); kind='ST16_REG'; opname='MOV'; nextpc=(I+1)&0xffffffff
        elif op==OP_MOV_AA:
            self.a[x]=self.a[y]; kind='MOV_AA'; opname='MOVA'; nextpc=(I+1)&0xffffffff
        elif op==OP_ADDA_R:
            self.a[x]=(self.a[x]+sext16(self.r[y]))&0xffffffff; kind='ADDA_R'; opname='ADDA'; nextpc=(I+1)&0xffffffff
        elif op==OP_LD16_BD:
            ea=(self.a[y]+sext16(f16()))&0xffffffff; self.r[x]=dec16(self.mem,ea); kind='LD16_EXT'; opname='MOV'; nextpc=(I+3)&0xffffffff
        elif op==OP_ST16_BD:
            ea=(self.a[x]+sext16(f16()))&0xffffffff; wr16(self.mem,ea,self.r[y]); kind='ST16_EXT'; opname='MOV'; nextpc=(I+3)&0xffffffff
        elif op==OP_LD32:
            self.a[x]=dec32(self.mem,self.a[y]); kind='LD32'; opname='MOVA'; nextpc=(I+1)&0xffffffff
        elif op==OP_ST32:
            wr32(self.mem,self.a[x],self.a[y]); kind='ST32'; opname='MOVA'; nextpc=(I+1)&0xffffffff
        elif op==OP_BRANCH and y==0:
            d=sext16(f16()); kind='EXT16'; opname='JZ'; nextpc=((I+d) if self.r[x]==0 else (I+3))&0xffffffff
        elif op==OP_BRANCH and y==1:
            d=sext16(f16()); self.a[x]=(I+3)&0xffffffff; kind='EXT16'; opname='CALL'; nextpc=(I+d)&0xffffffff
        elif op==OP_BRANCH and y==2:
            d=sext16(f16()); self.a[x]=(I+d)&0xffffffff; kind='EXT16'; opname='LEA'; nextpc=(I+3)&0xffffffff
        elif op==OP_BRANCH and y==3:
            ea=(I+sext16(f16()))&0xffffffff; wr32(self.mem,ea,self.a[x]); kind='ST32_REL'; opname='MOVA'; nextpc=(I+3)&0xffffffff
        elif b==ENC_JMP_REL:
            d=sext16(f16()); kind='EXT16'; opname='JMP'; nextpc=(I+d)&0xffffffff
        elif b==ENC_IRET:
            if self.trap_active:
                kind='IRET'; opname='IRET'; nextpc=self.epc; self.trap_active=False; self.iret_count+=1
            else:
                self._trap_ill(I); self.cycles+=3; return {'kind':'ILL','cycles':3,'I':I,'op':'ILL'}
        elif 0xF4<=b<=0xF7:
            kind='JMPA'; opname='JMP'; nextpc=self.a[b&3]
        elif 0xF8<=b<=0xFB:
            self.a[b&3]=f32(); kind='IMM32'; opname='MOVA'; nextpc=(I+5)&0xffffffff
        elif 0xFC<=b<=0xFF:
            self.a[b&3]=(self.a[b&3]+sext16(f16()))&0xffffffff; kind='EXT16'; opname='ADDA'; nextpc=(I+3)&0xffffffff
        else:
            self._trap_ill(I); self.cycles+=3; return {'kind':'ILL','cycles':3,'I':I,'op':'ILL'}
        cyc=CYCLES[kind]; self.cycles+=cyc; self.retired+=1
        if irq and not self.trap_active and opname!='IRET':
            self.epc=nextpc; self.cause=CAUSE_IRQ; self.trap_active=True; self.pc=VEC_IRQ; self.irq_count+=1
        else: self.pc=nextpc
        return {'kind':kind,'cycles':cyc,'I':I,'op':opname,'next':self.pc,'retired':True}

def main():
    ap=argparse.ArgumentParser(); sp=ap.add_subparsers(dest='cmd',required=True)
    aa=sp.add_parser('asm'); aa.add_argument('input'); aa.add_argument('-o','--output',required=True); aa.add_argument('--listing'); aa.add_argument('--symbols'); aa.add_argument('--base',type=lambda x:int(x,0),default=0); aa.add_argument('--limit',type=lambda x:int(x,0),default=REF_IMAGE_LIMIT)
    dd=sp.add_parser('dis'); dd.add_argument('input'); dd.add_argument('--start',type=lambda x:int(x,0),default=0); dd.add_argument('--limit',type=lambda x:int(x,0))
    ns=ap.parse_args()
    if ns.cmd=='asm':
        data,syms,lst=assemble(ns.input,image_base=ns.base,image_limit=ns.limit); Path(ns.output).write_bytes(data)
        if ns.listing: Path(ns.listing).write_text('\n'.join(lst)+'\n')
        if ns.symbols: Path(ns.symbols).write_text('\n'.join(f'{k}={v:#010x}' for k,v in sorted(syms.items(),key=lambda kv:kv[1]))+'\n')
        print(f'wrote {len(data)} bytes')
    else:
        data=Path(ns.input).read_bytes(); print('\n'.join(disassemble(data,ns.start,ns.limit)))
if __name__=='__main__': main()
