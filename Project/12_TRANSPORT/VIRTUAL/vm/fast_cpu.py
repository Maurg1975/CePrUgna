"""Functional ISA fast path derived from original reference; validated against it.
Requires Memory word accessors; no instruction cache or guest-specific shortcuts.
"""
from .cpu16r4a32_isa3 import *

class FastCPU(CPU16R4A32):
    def step(self,irq=False,trace=True):
        if self.fault_lock: return {'kind':'LOCK','cycles':0,'I':self.pc} if trace else None
        I=self.pc; b=self.mem[I]; op=b>>4; x=(b>>2)&3; y=b&3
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
            self.r[x]=(self.r[x]+self.mem.read16(I+1))&0xffff; kind='EXT16'; opname='ADD'; nextpc=(I+3)&0xffffffff
        elif op==OP_R_MISC and y==2:
            self.r[x]=self.mem.read16(I+1); kind='EXT16'; opname='MOV'; nextpc=(I+3)&0xffffffff
        elif op==OP_R_MISC and y==3:
            ea=(I+sext16(self.mem.read16(I+1)))&0xffffffff; self.a[x]=self.mem.read32(ea); kind='LD32_REL'; opname='MOVA'; nextpc=(I+3)&0xffffffff
        elif op==OP_LD16:
            self.r[x]=self.mem.read16(self.a[y]); kind='LD16_REG'; opname='MOV'; nextpc=(I+1)&0xffffffff
        elif op==OP_ST16:
            self.mem.write16(self.a[x],self.r[y]); kind='ST16_REG'; opname='MOV'; nextpc=(I+1)&0xffffffff
        elif op==OP_MOV_AA:
            self.a[x]=self.a[y]; kind='MOV_AA'; opname='MOVA'; nextpc=(I+1)&0xffffffff
        elif op==OP_ADDA_R:
            self.a[x]=(self.a[x]+sext16(self.r[y]))&0xffffffff; kind='ADDA_R'; opname='ADDA'; nextpc=(I+1)&0xffffffff
        elif op==OP_LD16_BD:
            ea=(self.a[y]+sext16(self.mem.read16(I+1)))&0xffffffff; self.r[x]=self.mem.read16(ea); kind='LD16_EXT'; opname='MOV'; nextpc=(I+3)&0xffffffff
        elif op==OP_ST16_BD:
            ea=(self.a[x]+sext16(self.mem.read16(I+1)))&0xffffffff; self.mem.write16(ea,self.r[y]); kind='ST16_EXT'; opname='MOV'; nextpc=(I+3)&0xffffffff
        elif op==OP_LD32:
            self.a[x]=self.mem.read32(self.a[y]); kind='LD32'; opname='MOVA'; nextpc=(I+1)&0xffffffff
        elif op==OP_ST32:
            self.mem.write32(self.a[x],self.a[y]); kind='ST32'; opname='MOVA'; nextpc=(I+1)&0xffffffff
        elif op==OP_BRANCH and y==0:
            d=sext16(self.mem.read16(I+1)); kind='EXT16'; opname='JZ'; nextpc=((I+d) if self.r[x]==0 else (I+3))&0xffffffff
        elif op==OP_BRANCH and y==1:
            d=sext16(self.mem.read16(I+1)); self.a[x]=(I+3)&0xffffffff; kind='EXT16'; opname='CALL'; nextpc=(I+d)&0xffffffff
        elif op==OP_BRANCH and y==2:
            d=sext16(self.mem.read16(I+1)); self.a[x]=(I+d)&0xffffffff; kind='EXT16'; opname='LEA'; nextpc=(I+3)&0xffffffff
        elif op==OP_BRANCH and y==3:
            ea=(I+sext16(self.mem.read16(I+1)))&0xffffffff; self.mem.write32(ea,self.a[x]); kind='ST32_REL'; opname='MOVA'; nextpc=(I+3)&0xffffffff
        elif b==ENC_JMP_REL:
            d=sext16(self.mem.read16(I+1)); kind='EXT16'; opname='JMP'; nextpc=(I+d)&0xffffffff
        elif b==ENC_IRET:
            if self.trap_active:
                kind='IRET'; opname='IRET'; nextpc=self.epc; self.trap_active=False; self.iret_count+=1
            else:
                self._trap_ill(I); self.cycles+=3; return {'kind':'ILL','cycles':3,'I':I,'op':'ILL'} if trace else None
        elif 0xF4<=b<=0xF7:
            kind='JMPA'; opname='JMP'; nextpc=self.a[b&3]
        elif 0xF8<=b<=0xFB:
            self.a[b&3]=self.mem.read32(I+1); kind='IMM32'; opname='MOVA'; nextpc=(I+5)&0xffffffff
        elif 0xFC<=b<=0xFF:
            self.a[b&3]=(self.a[b&3]+sext16(self.mem.read16(I+1)))&0xffffffff; kind='EXT16'; opname='ADDA'; nextpc=(I+3)&0xffffffff
        else:
            self._trap_ill(I); self.cycles+=3; return {'kind':'ILL','cycles':3,'I':I,'op':'ILL'} if trace else None
        cyc=CYCLES[kind]; self.cycles+=cyc; self.retired+=1
        if irq and not self.trap_active and opname!='IRET':
            self.epc=nextpc; self.cause=CAUSE_IRQ; self.trap_active=True; self.pc=VEC_IRQ; self.irq_count+=1
        else: self.pc=nextpc
        return {'kind':kind,'cycles':cyc,'I':I,'op':opname,'next':self.pc,'retired':True} if trace else None
