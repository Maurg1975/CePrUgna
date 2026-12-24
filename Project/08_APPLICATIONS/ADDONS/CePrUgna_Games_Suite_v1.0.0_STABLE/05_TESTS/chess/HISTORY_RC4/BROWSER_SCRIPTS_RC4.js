
/* CePrUgna R4A32 ISA 3.0 functional browser emulator engine.
 * Browser Emulator 0.2.1: default UTF-8 console profile for CePrUgna OS 0.6+; engine unchanged; OS 0.8+ namespace behavior is implemented entirely in the loaded OS image.
 * Pure JavaScript ES6. No dependencies.
 * Ported mechanically from the released Python Final 1.0 reference model.
 */
(function(root, factory) {
  const api = factory();
  if (typeof module !== 'undefined' && module.exports) module.exports = api;
  root.CePrugna = api;
})(typeof globalThis !== 'undefined' ? globalThis : this, function() {
  'use strict';

  const OP_MOV_RR=0x0, OP_ADD_RR=0x1, OP_SUB=0x2, OP_NAND=0x3, OP_LT=0x4, OP_R_MISC=0x5;
  const OP_LD16=0x6, OP_ST16=0x7, OP_MOV_AA=0x8, OP_ADDA_R=0x9, OP_LD16_BD=0xA, OP_ST16_BD=0xB;
  const OP_LD32=0xC, OP_ST32=0xD, OP_BRANCH=0xE;
  const ENC_IRET=0xF0, ENC_JMP_REL=0xF1, ENC_JMP_A_BASE=0xF4, ENC_LDA32_BASE=0xF8, ENC_ADDAI_BASE=0xFC;

  const VEC_RESET=0x00000000, VEC_ILL=0x00000020, VEC_IRQ=0x00000040;
  const CAUSE_NONE=0, CAUSE_ILL=1, CAUSE_IRQ=2;
  const APP_BASE=0x00010000, APP_LIMIT=0x0001F000, APP_STACK_TOP=0x00020000;
  const UART_BASE=0xFFFFFF00, TIMER_BASE=0xFFFFFF10;
  const TIMER_DIV=27; // 27 MHz CPU / 1 MHz timer

  const CYCLES = Object.freeze({
    RR:4, SHR:4, MOV_AA:4, ADDA_R:4,
    LD16_REG:5, ST16_REG:4, LD16_EXT:7, ST16_EXT:6,
    LD32:7, ST32:5, LD32_REL:9, ST32_REL:7, EXT16:5, IMM32:7,
    JMPA:4, IRET:4
  });

  function u32(x) { return x >>> 0; }
  function sext16(v) { v &= 0xFFFF; return (v & 0x8000) ? v - 0x10000 : v; }

  class ReferencePlatformMemory {
    constructor(outputCallback=null) {
      this.low = new Uint8Array(65536);       // 00000000-0000FFFF
      this.app = new Uint8Array(65536);       // 00010000-0001FFFF
      this.rx = [];
      this.rxHead = 0;
      this.rxOverrun = false;
      this.uartEmptyPollCount = 0;
      this.outputCallback = outputCallback;
      this.txBytes = [];
      this.timerCount = 0;
      this.timerCompare = 0xFFFFFFFF;
      this.timerPending = false;
      this.timerIrqEnable = false;
      this.timerPhase = 0;
    }

    rawGet(a) {
      a = u32(a);
      if (a < 0x00010000) return this.low[a];
      if (a >= 0x00010000 && a < 0x00020000) return this.app[a - 0x00010000];
      return 0; // unmapped reference-platform space
    }
    rawSet(a, v, force=false) {
      a = u32(a); v &= 0xFF;
      if (a < 0x0000F000) { if (force) this.low[a] = v; return; } // firmware ROM
      if (a < 0x00010000) { this.low[a] = v; return; }             // firmware workspace RAM
      if (a < 0x00020000) { this.app[a - 0x00010000] = v; return; } // application RAM
      // all other non-MMIO writes are acknowledged but have no effect
    }
    load(bytes, base=APP_BASE, force=false) {
      base = u32(base);
      for (let i=0; i<bytes.length; i++) this.rawSet(base+i, bytes[i], force);
    }
    readBlock(base, size) {
      const out = new Uint8Array(size);
      for (let i=0; i<size; i++) out[i] = this.rawGet(base+i);
      return out;
    }
    clearRange(base, endExclusive) {
      for (let a=base>>>0; a<(endExclusive>>>0); a++) this.rawSet(a, 0);
    }

    feedByte(v) { this.rx.push(v & 0xFF); }
    feedBytes(bytes) { for (const b of bytes) this.feedByte(b); }
    feedText(text) {
      // CePrUgna OS console text is byte-oriented. Browser strings are
      // converted to canonical internal UTF-8 bytes before entering UART RX.
      const bytes = new TextEncoder().encode(String(text));
      this.feedBytes(bytes);
    }
    rxReady() { return this.rxHead < this.rx.length; }
    consumeRx() {
      if (!this.rxReady()) return 0;
      const v = this.rx[this.rxHead++] & 0xFF;
      if (this.rxHead > 1024 && this.rxHead * 2 > this.rx.length) {
        this.rx = this.rx.slice(this.rxHead); this.rxHead = 0;
      }
      return v;
    }
    clearRx() { this.rx=[]; this.rxHead=0; }

    get timerIrq() { return !!(this.timerPending && this.timerIrqEnable); }
    resetDevices() {
      this.clearRx(); this.rxOverrun=false; this.uartEmptyPollCount=0;
      this.timerCount=0; this.timerCompare=0xFFFFFFFF;
      this.timerPending=false; this.timerIrqEnable=false; this.timerPhase=0;
    }
    advanceCycles(cycles) {
      if (cycles <= 0) return;
      const total = this.timerPhase + Number(cycles);
      const ticks = Math.floor(total / TIMER_DIV);
      this.timerPhase = total % TIMER_DIV;
      if (!ticks) return;
      // Functional model: compare is equality on each 1 MHz tick.
      for (let i=0; i<ticks; i++) {
        this.timerCount = u32(this.timerCount + 1);
        if (this.timerCount === this.timerCompare) this.timerPending = true;
      }
    }
    timerReadByte(a) {
      const off = u32(a - TIMER_BASE);
      if (off <= 3) return (this.timerCount >>> (8*off)) & 0xFF;
      if (off >=4 && off <=7) return (this.timerCompare >>> (8*(off-4))) & 0xFF;
      if (off===8) return this.timerIrqEnable ? 1 : 0;
      if (off===9) return 0;
      if (off===10) return (this.timerPending?1:0) | (this.timerIrq?2:0);
      if (off===11) return 0;
      return 0;
    }
    timerWriteByte(a, v) {
      const off = u32(a - TIMER_BASE); v &= 0xFF;
      if (off>=4 && off<=7) {
        const shift = 8*(off-4);
        const mask = u32(0xFF << shift);
        this.timerCompare = u32((this.timerCompare & u32(~mask)) | u32(v << shift));
      } else if (off===8) {
        this.timerIrqEnable = !!(v & 1);
        if (v & 2) this.timerPending=false;
      }
    }

    read8(a) {
      a = u32(a);
      if (a>=UART_BASE && a<=u32(UART_BASE+5)) {
        const off = u32(a-UART_BASE);
        if (off===0) return this.consumeRx();
        if (off===1) return 0;
        if (off===2) {
          const ready=this.rxReady();
          if (!ready) this.uartEmptyPollCount++;
          return (ready?1:0) | 0x02 | (this.rxOverrun?0x04:0);
        }
        if (off===3) return 0;
        if (off===4) return this.rxOverrun?1:0;
        return 0;
      }
      if (a>=TIMER_BASE && a<=u32(TIMER_BASE+0x0B)) return this.timerReadByte(a);
      return this.rawGet(a);
    }
    write8(a,v) {
      a=u32(a); v&=0xFF;
      if (a>=UART_BASE && a<=u32(UART_BASE+5)) {
        const off=u32(a-UART_BASE);
        if (off===0) {
          this.txBytes.push(v);
          if (this.outputCallback) this.outputCallback(v);
        } else if (off===4 && (v&1)) this.rxOverrun=false;
        return;
      }
      if (a>=TIMER_BASE && a<=u32(TIMER_BASE+0x0B)) { this.timerWriteByte(a,v); return; }
      this.rawSet(a,v);
    }
    read16(a) {
      a=u32(a); return this.read8(a) | (this.read8(u32(a+1))<<8);
    }
    write16(a,v) {
      a=u32(a); v&=0xFFFF; this.write8(a,v&0xFF); this.write8(u32(a+1),(v>>>8)&0xFF);
    }
    read32(a) {
      a=u32(a);
      return u32(this.read8(a) + this.read8(u32(a+1))*0x100 + this.read8(u32(a+2))*0x10000 + this.read8(u32(a+3))*0x1000000);
    }
    write32(a,v) {
      a=u32(a); v=u32(v);
      this.write8(a,v&0xFF); this.write8(u32(a+1),(v>>>8)&0xFF);
      this.write8(u32(a+2),(v>>>16)&0xFF); this.write8(u32(a+3),(v>>>24)&0xFF);
    }
  }

  class CPU16R4A32 {
    constructor(mem=null) {
      this.mem = mem || new ReferencePlatformMemory();
      this.r = new Uint16Array(4); this.a = new Uint32Array(4);
      this.reset(VEC_RESET);
    }
    reset(entry=VEC_RESET) {
      this.r.fill(0); this.a.fill(0);
      this.pc=u32(entry); this.epc=0; this.cause=0; this.trapActive=false; this.faultLock=false;
      this.retired=0; this.cycles=0; this.illCount=0; this.irqCount=0; this.iretCount=0;
    }
    trapIll(I) {
      this.illCount++;
      if (this.trapActive) { this.faultLock=true; return; }
      this.epc=u32(I); this.cause=CAUSE_ILL; this.trapActive=true; this.pc=VEC_ILL;
    }
    step() {
      if (this.faultLock) return {kind:'LOCK',cycles:0,I:this.pc,op:'LOCK'};
      const I=this.pc>>>0, b=this.mem.read8(I), op=b>>>4, x=(b>>>2)&3, y=b&3;
      const f16=()=>this.mem.read16(u32(I+1));
      const f32=()=>this.mem.read32(u32(I+1));
      let kind='ILL', nextpc=null, opname='ILL';

      if (op===OP_MOV_RR) { this.r[x]=this.r[y]; kind='RR'; opname='MOV'; nextpc=u32(I+1); }
      else if (op===OP_ADD_RR) { this.r[x]=(this.r[x]+this.r[y])&0xFFFF; kind='RR'; opname='ADD'; nextpc=u32(I+1); }
      else if (op===OP_SUB) { this.r[x]=(this.r[x]-this.r[y])&0xFFFF; kind='RR'; opname='SUB'; nextpc=u32(I+1); }
      else if (op===OP_NAND) { this.r[x]=(~(this.r[x]&this.r[y]))&0xFFFF; kind='RR'; opname='NAND'; nextpc=u32(I+1); }
      else if (op===OP_LT) { this.r[x]=(this.r[x] < this.r[y])?1:0; kind='RR'; opname='LT'; nextpc=u32(I+1); }
      else if (op===OP_R_MISC && y===0) { this.r[x]=(this.r[x]>>>1)&0xFFFF; kind='SHR'; opname='SHR'; nextpc=u32(I+1); }
      else if (op===OP_R_MISC && y===1) { this.r[x]=(this.r[x]+f16())&0xFFFF; kind='EXT16'; opname='ADD'; nextpc=u32(I+3); }
      else if (op===OP_R_MISC && y===2) { this.r[x]=f16(); kind='EXT16'; opname='MOV'; nextpc=u32(I+3); }
      else if (op===OP_R_MISC && y===3) { const ea=u32(I+sext16(f16())); this.a[x]=this.mem.read32(ea); kind='LD32_REL'; opname='MOVA'; nextpc=u32(I+3); }
      else if (op===OP_LD16) { this.r[x]=this.mem.read16(this.a[y]); kind='LD16_REG'; opname='MOV'; nextpc=u32(I+1); }
      else if (op===OP_ST16) { this.mem.write16(this.a[x],this.r[y]); kind='ST16_REG'; opname='MOV'; nextpc=u32(I+1); }
      else if (op===OP_MOV_AA) { this.a[x]=this.a[y]; kind='MOV_AA'; opname='MOVA'; nextpc=u32(I+1); }
      else if (op===OP_ADDA_R) { this.a[x]=u32(this.a[x]+sext16(this.r[y])); kind='ADDA_R'; opname='ADDA'; nextpc=u32(I+1); }
      else if (op===OP_LD16_BD) { const ea=u32(this.a[y]+sext16(f16())); this.r[x]=this.mem.read16(ea); kind='LD16_EXT'; opname='MOV'; nextpc=u32(I+3); }
      else if (op===OP_ST16_BD) { const ea=u32(this.a[x]+sext16(f16())); this.mem.write16(ea,this.r[y]); kind='ST16_EXT'; opname='MOV'; nextpc=u32(I+3); }
      else if (op===OP_LD32) { this.a[x]=this.mem.read32(this.a[y]); kind='LD32'; opname='MOVA'; nextpc=u32(I+1); }
      else if (op===OP_ST32) { this.mem.write32(this.a[x],this.a[y]); kind='ST32'; opname='MOVA'; nextpc=u32(I+1); }
      else if (op===OP_BRANCH && y===0) { const d=sext16(f16()); kind='EXT16'; opname='JZ'; nextpc=u32(this.r[x]===0 ? I+d : I+3); }
      else if (op===OP_BRANCH && y===1) { const d=sext16(f16()); this.a[x]=u32(I+3); kind='EXT16'; opname='CALL'; nextpc=u32(I+d); }
      else if (op===OP_BRANCH && y===2) { const d=sext16(f16()); this.a[x]=u32(I+d); kind='EXT16'; opname='LEA'; nextpc=u32(I+3); }
      else if (op===OP_BRANCH && y===3) { const ea=u32(I+sext16(f16())); this.mem.write32(ea,this.a[x]); kind='ST32_REL'; opname='MOVA'; nextpc=u32(I+3); }
      else if (b===ENC_JMP_REL) { const d=sext16(f16()); kind='EXT16'; opname='JMP'; nextpc=u32(I+d); }
      else if (b===ENC_IRET) {
        if (this.trapActive) { kind='IRET'; opname='IRET'; nextpc=this.epc>>>0; this.trapActive=false; this.iretCount++; }
        else { this.trapIll(I); this.cycles+=3; return {kind:'ILL',cycles:3,I,op:'ILL'}; }
      }
      else if (b>=ENC_JMP_A_BASE && b<=0xF7) { kind='JMPA'; opname='JMP'; nextpc=this.a[b&3]>>>0; }
      else if (b>=ENC_LDA32_BASE && b<=0xFB) { this.a[b&3]=f32(); kind='IMM32'; opname='MOVA'; nextpc=u32(I+5); }
      else if (b>=ENC_ADDAI_BASE && b<=0xFF) { this.a[b&3]=u32(this.a[b&3]+sext16(f16())); kind='EXT16'; opname='ADDA'; nextpc=u32(I+3); }
      else { this.trapIll(I); this.cycles+=3; return {kind:'ILL',cycles:3,I,op:'ILL'}; }

      const cyc=CYCLES[kind]; this.cycles+=cyc; this.retired++;
      this.pc=nextpc>>>0;
      return {kind,cycles:cyc,I,op:opname,next:this.pc,retired:true};
    }
  }

  class Machine {
    constructor({firmwareBytes=null, outputCallback=null}={}) {
      this.mem=new ReferencePlatformMemory(outputCallback);
      this.cpu=new CPU16R4A32(this.mem);
      this.firmwareBytes=firmwareBytes ? new Uint8Array(firmwareBytes) : new Uint8Array();
      if (this.firmwareBytes.length) this.mem.load(this.firmwareBytes,0,true);
      this.appBytes=new Uint8Array(); this.appBase=APP_BASE;
    }
    setOutputCallback(cb) { this.mem.outputCallback=cb; }
    loadApplication(bytes, {base=APP_BASE, entry=APP_BASE}={}) {
      bytes = new Uint8Array(bytes);
      base=u32(base); entry=u32(entry);
      if (base===APP_BASE && bytes.length > APP_LIMIT-APP_BASE) throw new Error(`Application too large: ${bytes.length} bytes; max ${APP_LIMIT-APP_BASE}`);
      // Stable app region is cleared so stale tail data cannot affect a new image.
      if (base===APP_BASE) this.mem.clearRange(APP_BASE, APP_LIMIT);
      this.mem.load(bytes,base); this.appBytes=new Uint8Array(bytes); this.appBase=base;
      this.resetApp(entry);
    }
    resetApp(entry=this.appBase || APP_BASE) {
      this.cpu.reset(entry);
      this.mem.resetDevices();
    }
    hardwareReset() {
      this.cpu.reset(VEC_RESET);
      this.mem.resetDevices();
    }
    acceptTimerIrqAfterRetirement(info) {
      if (info.retired && this.mem.timerIrq && !this.cpu.trapActive && info.op!=='IRET') {
        this.cpu.epc=this.cpu.pc>>>0; this.cpu.cause=CAUSE_IRQ; this.cpu.trapActive=true;
        this.cpu.pc=VEC_IRQ; this.cpu.irqCount++;
      }
    }
    step() {
      const info=this.cpu.step();
      this.mem.advanceCycles(info.cycles||0);
      this.acceptTimerIrqAfterRetirement(info);
      return info;
    }
    runInstructions(max=10000) {
      let n=0, info=null;
      while(n<max && !this.cpu.faultLock) { info=this.step(); n++; }
      return {executed:n,last:info,faultLock:this.cpu.faultLock};
    }
  }

  return {
    ReferencePlatformMemory, CPU16R4A32, Machine,
    APP_BASE, APP_LIMIT, APP_STACK_TOP, UART_BASE, TIMER_BASE,
    VEC_RESET, VEC_ILL, VEC_IRQ, CAUSE_NONE, CAUSE_ILL, CAUSE_IRQ,
    sext16, u32
  };
});




'use strict';

'use strict';

const CeprSDK = (() => {
  const ABI = Object.freeze({
    AND: 0x00010080,
    OR: 0x00010084,
    XOR: 0x00010088,
    NOT: 0x0001008C,
    SHL: 0x00010090,
    MUL: 0x00010094,
    DIV: 0x00010098,
    MOD: 0x0001009C,
    PUTC: 0x000100A0,
    WRITE: 0x000100A4,
    PARSE16: 0x000100A8,
    PRINT16: 0x000100AC,
    GETC: 0x000100B0,
    GET_ABI_INFO: 0x000100B4,
    PARSE32: 0x000100B8,
    PRINT32: 0x000100BC,
    SEND: 0x000100C0,
    RECV: 0x000100C4,
  });

  function u16(v){ return v & 0xFFFF; }
  function u32(v){ return v >>> 0; }
  function le16(v){ v=u16(v); return [v&255,(v>>>8)&255]; }
  function le32(v){ v=u32(v); return [v&255,(v>>>8)&255,(v>>>16)&255,(v>>>24)&255]; }
  function isDataReg(s){ return /^R[0-3]$/i.test(s); }
  function isAddrReg(s){ return /^A[0-3]$/i.test(s); }
  function regIndex(s){ return Number(s[1]); }
  function identOK(s){ return /^[A-Z_][A-Z0-9_]{0,30}$/.test(s); }

  function splitArgs(s){
    const out=[]; let cur='', depth=0;
    for (let i=0;i<s.length;i++) {
      const c=s[i];
      if(c==='[') depth++;
      else if(c===']') depth--;
      if(c===',' && depth===0){ out.push(cur.trim()); cur=''; }
      else cur+=c;
    }
    if(cur.trim() || s.includes(',')) out.push(cur.trim());
    return out;
  }

  function parseExpr(expr, symbols){
    expr=String(expr).trim();
    if(!expr) throw new Error('empty expression');
    let i=0,total=0, sign=1, expectTerm=true;
    while(i<expr.length){
      while(/\s/.test(expr[i]||'')) i++;
      if(i>=expr.length) break;
      if(expectTerm && (expr[i]==='+' || expr[i]==='-')) { sign = expr[i]==='-'?-1:1; i++; while(/\s/.test(expr[i]||'')) i++; }
      let start=i;
      while(i<expr.length && expr[i]!=='+' && expr[i]!=='-') i++;
      let term=expr.slice(start,i).trim();
      if(!term) throw new Error(`bad expression: ${expr}`);
      let v;
      if(/^0x[0-9a-f]+$/i.test(term)) v=parseInt(term,16);
      else if(/^\d+$/.test(term)) v=parseInt(term,10);
      else if(/^[A-Za-z_][A-Za-z0-9_]*$/.test(term)) {
        if(!(term in symbols)) throw new Error(`unknown symbol ${term} in expression ${expr}`);
        v=symbols[term];
      } else throw new Error(`unsupported expression term '${term}'`);
      total += sign*v;
      sign=1; expectTerm=false;
      while(/\s/.test(expr[i]||'')) i++;
      if(i<expr.length) { sign=expr[i]==='-'?-1:1; i++; expectTerm=true; }
    }
    return total;
  }

  function stripComment(line){
    line=String(line); let quoted=false;
    for(let i=0;i<line.length;i++){
      const c=line[i];
      if(c==='"'){
        if(quoted && line[i+1]==='"'){ i++; continue; }
        quoted=!quoted; continue;
      }
      if(c===';' && !quoted) return line.slice(0,i).trim();
    }
    return line.trim();
  }

  function parseSource(source){
    const lines=[];
    const rawLines=String(source).replace(/\r/g,'').split('\n');
    for(let ln=0;ln<rawLines.length;ln++){
      let text=stripComment(rawLines[ln]);
      if(!text) continue;
      let label=null;
      const lm=text.match(/^([A-Za-z_][A-Za-z0-9_]*):\s*(.*)$/);
      if(lm){ label=lm[1]; text=lm[2].trim(); }
      lines.push({ln:ln+1,label,text,raw:rawLines[ln]});
    }
    return lines;
  }

  function instructionSize(text){
    const t=text.trim();
    if(!t) return 0;
    if(/^\.equ\b/i.test(t)) return 0;
    if(/^\.org\b/i.test(t)) return 0;
    let m=t.match(/^\.word\s+(.+)$/i); if(m) return splitArgs(m[1]).length*2;
    m=t.match(/^\.byte\s+(.+)$/i); if(m) return splitArgs(m[1]).length;
    const op=(t.match(/^([A-Za-z]+)\b/)||[])[1]?.toUpperCase();
    if(!op) throw new Error(`cannot parse '${t}'`);
    if(['IRET'].includes(op)) return 1;
    if(['SHR','RET'].includes(op)) return 1;
    if(op==='JMP') {
      const a=t.replace(/^JMP\s+/i,'').trim(); return isAddrReg(a)?1:3;
    }
    if(['JZ','CALL','LEA'].includes(op)) return 3;
    if(['SUB','NAND','LT'].includes(op)) return 1;
    if(op==='ADD'){
      const a=splitArgs(t.replace(/^ADD\s+/i,''));
      if(a.length!==2) throw new Error(`bad ADD '${t}'`);
      if(a[1].startsWith('#')) return 3;
      return 1;
    }
    if(op==='MOV'){
      const a=splitArgs(t.replace(/^MOV\s+/i,''));
      if(a.length!==2) throw new Error(`bad MOV '${t}'`);
      if(a[1].startsWith('#')) return isAddrReg(a[0])?5:3;
      const mem1=/^\[.*\]$/.test(a[0]), mem2=/^\[.*\]$/.test(a[1]);
      if(mem1||mem2){
        const mem=mem1?a[0]:a[1];
        if(/^\[\+/.test(mem)) return 3;
        if(/[+-].+\]$/.test(mem)) return 3;
        return 1;
      }
      return 1;
    }
    throw new Error(`unsupported instruction '${t}'`);
  }

  function assemble(source){
    const lines=parseSource(source);
    const symbols={}; let pc=0; let orgBase=0;
    // pre-collect .equ that are immediately evaluable, and labels in pass 1
    for(const rec of lines){
      if(rec.label){
        if(rec.label in symbols) throw new Error(`line ${rec.ln}: duplicate symbol ${rec.label}`);
        symbols[rec.label]=pc;
      }
      if(!rec.text) continue;
      let m=rec.text.match(/^\.equ\s+([A-Za-z_][A-Za-z0-9_]*)\s*,\s*(.+)$/i);
      if(m){
        const name=m[1]; if(name in symbols) throw new Error(`line ${rec.ln}: duplicate symbol ${name}`);
        symbols[name]=parseExpr(m[2],symbols); continue;
      }
      m=rec.text.match(/^\.org\s+(.+)$/i);
      if(m){ pc=parseExpr(m[1],symbols); if(pc<0) throw new Error(`line ${rec.ln}: negative .org`); if(orgBase===0) orgBase=pc; continue; }
      pc += instructionSize(rec.text);
    }
    // pass 2
    pc=0; const bytes=[]; const listing=[];
    function emit(v){ bytes[pc]=v&255; pc++; }
    function emit16(v){ for(const b of le16(v)) emit(b); }
    function emit32(v){ for(const b of le32(v)) emit(b); }
    function rel16(target, I, rec){ const d=target-I; if(d<-32768||d>32767) throw new Error(`line ${rec.ln}: relative target out of range (${d})`); return d; }

    for(const rec of lines){
      if(!rec.text) continue;
      const start=pc;
      let m=rec.text.match(/^\.equ\b/i); if(m) continue;
      m=rec.text.match(/^\.org\s+(.+)$/i); if(m){ pc=parseExpr(m[1],symbols); continue; }
      m=rec.text.match(/^\.word\s+(.+)$/i); if(m){ for(const e of splitArgs(m[1])) emit16(parseExpr(e,symbols)); listing.push({addr:start,bytes:bytes.slice(start,pc),text:rec.raw}); continue; }
      m=rec.text.match(/^\.byte\s+(.+)$/i); if(m){ for(const e of splitArgs(m[1])) emit(parseExpr(e,symbols)); listing.push({addr:start,bytes:bytes.slice(start,pc),text:rec.raw}); continue; }

      const parts=rec.text.trim().match(/^([A-Za-z]+)\s*(.*)$/); if(!parts) throw new Error(`line ${rec.ln}: cannot parse`);
      const op=parts[1].toUpperCase(), rest=parts[2].trim();
      const args=rest?splitArgs(rest):[];
      const enc=(opc,x,y)=>((opc<<4)|(x<<2)|y)&255;
      if(op==='IRET'){ emit(0xF0); }
      else if(op==='SHR'){
        if(args.length!==1||!isDataReg(args[0])) throw new Error(`line ${rec.ln}: bad SHR`);
        emit(enc(5,regIndex(args[0]),0));
      }
      else if(op==='RET'){
        if(args.length!==1||!isAddrReg(args[0])) throw new Error(`line ${rec.ln}: bad RET`);
        emit(0xF4+regIndex(args[0]));
      }
      else if(op==='JMP'){
        if(args.length!==1) throw new Error(`line ${rec.ln}: bad JMP`);
        if(isAddrReg(args[0])) emit(0xF4+regIndex(args[0]));
        else { emit(0xF1); emit16(rel16(parseExpr(args[0],symbols),start,rec)); }
      }
      else if(op==='JZ'){
        if(args.length!==2||!isDataReg(args[0])) throw new Error(`line ${rec.ln}: bad JZ`);
        emit(enc(0xE,regIndex(args[0]),0)); emit16(rel16(parseExpr(args[1],symbols),start,rec));
      }
      else if(op==='CALL'){
        if(args.length!==2||!isAddrReg(args[0])) throw new Error(`line ${rec.ln}: bad CALL`);
        emit(enc(0xE,regIndex(args[0]),1)); emit16(rel16(parseExpr(args[1],symbols),start,rec));
      }
      else if(op==='LEA'){
        if(args.length!==2||!isAddrReg(args[0])) throw new Error(`line ${rec.ln}: bad LEA`);
        emit(enc(0xE,regIndex(args[0]),2)); emit16(rel16(parseExpr(args[1],symbols),start,rec));
      }
      else if(['SUB','NAND','LT'].includes(op)){
        if(args.length!==2||!isDataReg(args[0])||!isDataReg(args[1])) throw new Error(`line ${rec.ln}: bad ${op}`);
        const opc={SUB:2,NAND:3,LT:4}[op]; emit(enc(opc,regIndex(args[0]),regIndex(args[1])));
      }
      else if(op==='ADD'){
        if(args.length!==2) throw new Error(`line ${rec.ln}: bad ADD`);
        const d=args[0],s=args[1];
        if(isDataReg(d) && isDataReg(s)) emit(enc(1,regIndex(d),regIndex(s)));
        else if(isDataReg(d) && s.startsWith('#')) { emit(enc(5,regIndex(d),1)); emit16(parseExpr(s.slice(1),symbols)); }
        else if(isAddrReg(d) && isDataReg(s)) emit(enc(9,regIndex(d),regIndex(s)));
        else if(isAddrReg(d) && s.startsWith('#')) { emit(0xFC+regIndex(d)); emit16(parseExpr(s.slice(1),symbols)); }
        else throw new Error(`line ${rec.ln}: unsupported ADD '${rec.text}'`);
      }
      else if(op==='MOV'){
        if(args.length!==2) throw new Error(`line ${rec.ln}: bad MOV`);
        const d=args[0],s=args[1];
        if(isDataReg(d)&&isDataReg(s)) emit(enc(0,regIndex(d),regIndex(s)));
        else if(isDataReg(d)&&s.startsWith('#')) { emit(enc(5,regIndex(d),2)); emit16(parseExpr(s.slice(1),symbols)); }
        else if(isAddrReg(d)&&isAddrReg(s)) emit(enc(8,regIndex(d),regIndex(s)));
        else if(isAddrReg(d)&&s.startsWith('#')) { emit(0xF8+regIndex(d)); emit32(parseExpr(s.slice(1),symbols)); }
        else {
          let mm;
          if(isDataReg(d) && (mm=s.match(/^\[(A[0-3])\]$/i))) emit(enc(6,regIndex(d),regIndex(mm[1])));
          else if((mm=d.match(/^\[(A[0-3])\]$/i)) && isDataReg(s)) emit(enc(7,regIndex(mm[1]),regIndex(s)));
          else if(isAddrReg(d) && (mm=s.match(/^\[(A[0-3])\]$/i))) emit(enc(0xC,regIndex(d),regIndex(mm[1])));
          else if((mm=d.match(/^\[(A[0-3])\]$/i)) && isAddrReg(s)) emit(enc(0xD,regIndex(mm[1]),regIndex(s)));
          else if(isDataReg(d) && (mm=s.match(/^\[(A[0-3])\s*([+-])\s*(.+)\]$/i))) { emit(enc(0xA,regIndex(d),regIndex(mm[1]))); let val=parseExpr(mm[3],symbols); if(mm[2]==='-') val=-val; emit16(val); }
          else if((mm=d.match(/^\[(A[0-3])\s*([+-])\s*(.+)\]$/i)) && isDataReg(s)) { emit(enc(0xB,regIndex(mm[1]),regIndex(s))); let val=parseExpr(mm[3],symbols); if(mm[2]==='-') val=-val; emit16(val); }
          else if(isAddrReg(d) && (mm=s.match(/^\[\+(.+)\]$/i))) { emit(enc(5,regIndex(d),3)); emit16(rel16(parseExpr(mm[1],symbols),start,rec)); }
          else if((mm=d.match(/^\[\+(.+)\]$/i)) && isAddrReg(s)) { emit(enc(0xE,regIndex(s),3)); emit16(rel16(parseExpr(mm[1],symbols),start,rec)); }
          else throw new Error(`line ${rec.ln}: unsupported MOV '${rec.text}'`);
        }
      }
      else throw new Error(`line ${rec.ln}: unsupported op ${op}`);
      listing.push({addr:start,bytes:bytes.slice(start,pc),text:rec.raw});
    }
    // Fill sparse holes with zero if any .org advanced pc.
    const max=Math.max(bytes.length,pc); const out=new Uint8Array(max); for(let i=0;i<max;i++) out[i]=bytes[i]??0;
    return {bytes:out,symbols,listing};
  }

  function parseVersionString(s){
    const m=String(s).trim().match(/^(\d+)\.(\d+)\.(\d+)$/); if(!m) throw new Error(`bad version '${s}', expected M.m.p`);
    const v=m.slice(1).map(Number); if(v.some(x=>x<0||x>65535)) throw new Error('version fields must fit 16 bits'); return v;
  }

  // Same lexical rules as the Base Shell: SPACE/TAB separators, double-quoted
  // arguments, and doubled quote inside a quoted argument. Punctuation has no
  // parser role here. The ISA parser remains separate and unchanged.
  function tokenizeSDK(line){
    line=String(line); const out=[]; let i=0;
    while(i<line.length){
      while(line[i]===' '||line[i]==='\t') i++;
      if(i>=line.length) break;
      if(line[i]==='"'){
        i++; let v='';
        while(true){
          if(i>=line.length) throw new Error('unterminated quote');
          if(line[i]==='"'){
            if(line[i+1]==='"'){ v+='"'; i+=2; continue; }
            i++; break;
          }
          v+=line[i++];
        }
        if(i<line.length && line[i]!==' ' && line[i]!=='\t') throw new Error('text after closing quote without whitespace');
        out.push({value:v,quoted:true});
      } else {
        let j=i; while(j<line.length && line[j]!==' ' && line[j]!=='\t') j++;
        const v=line.slice(i,j); if(v.includes('"')) throw new Error('quote inside bare token');
        out.push({value:v,quoted:false}); i=j;
      }
    }
    return out;
  }

  function parseLibraryProject(text){
    const model={name:null,version:[0,1,0],uses:[],publics:{},commands:[],inlines:new Set(),fixeds:new Set()};
    const lines=String(text).replace(/\r/g,'').split('\n');
    for(let i=0;i<lines.length;i++){
      const raw=lines[i]; if(!raw.trim()) continue;
      let t; try{ t=tokenizeSDK(raw); }catch(e){ throw new Error(`project line ${i+1}: ${e.message}`); }
      if(!t.length) continue;
      if(t[0].quoted) throw new Error(`project line ${i+1}: directive cannot be quoted`);
      const op=t[0].value.toUpperCase();
      if(op==='REM') continue;
      if(op==='LIBRARY'){
        if(t.length!==2 || t[1].quoted) throw new Error(`project line ${i+1}: LIBRARY <namespace>`);
        model.name=t[1].value.toUpperCase(); continue;
      }
      if(op==='VERSION'){
        if(t.length!==4 || t.slice(1).some(x=>x.quoted || !/^\d+$/.test(x.value))) throw new Error(`project line ${i+1}: VERSION <major> <minor> <patch>`);
        model.version=t.slice(1).map(x=>Number(x.value));
        if(model.version.some(x=>x<0||x>65535)) throw new Error(`project line ${i+1}: version fields must fit 16 bits`);
        continue;
      }
      if(op==='USE'){
        if(t.length!==3 || t[1].quoted || t[2].quoted) throw new Error(`project line ${i+1}: USE <namespace> <major|major.minor.patch>`);
        const req=parseUseRequirement(t[2].value,`project line ${i+1}`);
        model.uses.push({name:t[1].value.toUpperCase(),...req}); continue;
      }
      if(op==='PUBLIC'){
        // PUBLIC <api-name> <assembly-symbol> <return-type> [argument-type ...]
        if(t.length<4 || t[1].quoted || t[2].quoted || t.slice(3).some(x=>x.quoted)) throw new Error(`project line ${i+1}: PUBLIC <name> <symbol> <return-type> [arg-type ...]`);
        const name=t[1].value.toUpperCase(), symbol=t[2].value;
        const ret=t[3].value.toUpperCase(), args=t.slice(4).map(x=>x.value.toUpperCase());
        model.publics[name]={name,args,ret,symbol}; continue;
      }
      if(op==='INLINE'){
        if(t.length!==2 || t[1].quoted) throw new Error(`project line ${i+1}: INLINE <public-name>`);
        model.inlines.add(t[1].value.toUpperCase()); continue;
      }
      if(op==='FIXED'){
        if(t.length!==2 || t[1].quoted) throw new Error(`project line ${i+1}: FIXED <assembly-symbol>`);
        const sym=t[1].value;
        if(!/^[A-Za-z_][A-Za-z0-9_]*$/.test(sym)) throw new Error(`project line ${i+1}: invalid FIXED symbol ${sym}`);
        model.fixeds.add(sym); continue;
      }
      if(op==='COMMAND'){
        if(t.length!==4 || t.slice(1).some(x=>x.quoted)) throw new Error(`project line ${i+1}: COMMAND <name> <namespace> <public-name>`);
        model.commands.push({name:t[1].value.toUpperCase(),lib:t[2].value.toUpperCase(),func:t[3].value.toUpperCase()}); continue;
      }
      throw new Error(`project line ${i+1}: unsupported directive '${t[0].value}'`);
    }
    if(!model.name) throw new Error('LIBRARY name is required');
    if(!identOK(model.name)) throw new Error(`invalid library/runtime namespace ${model.name}`);
    const useSeen=new Set(); for(const u of model.uses){ if(!identOK(u.name)) throw new Error(`invalid USE namespace ${u.name}`); if(useSeen.has(u.name)) throw new Error(`duplicate USE ${u.name}`); useSeen.add(u.name); }
    const seen=new Set(); for(const c of model.commands){ if(!identOK(c.name)||!identOK(c.lib)||!identOK(c.func)) throw new Error(`invalid COMMAND declaration`); if(seen.has(c.name)) throw new Error(`duplicate command ${c.name}`); seen.add(c.name); }
    for(const [name,f] of Object.entries(model.publics)){ if(!identOK(name) || !/^[A-Za-z_][A-Za-z0-9_]*$/.test(f.symbol)) throw new Error(`invalid PUBLIC ${name}`); }
    for(const name of model.inlines){ if(!model.publics[name]) throw new Error(`INLINE ${name}: no matching PUBLIC declaration`); model.publics[name].inline=true; }
    return model;
  }

  function parseUseRequirement(raw,context='USE'){
    const text=String(raw||'').trim();
    if(/^\d+$/.test(text)){
      const major=Number(text); if(major<0||major>65535) throw new Error(`${context}: USE major must fit 16 bits`);
      return {major};
    }
    const v=parseVersionString(text);
    return {major:v[0],version:v.join('.')};
  }
  function useRequirementText(u){ return u && u.version ? String(u.version) : String(Number(u.major)); }
  function packageMatchesUse(pkg,u){ return u && u.version ? pkg.version===u.version : pkg.versionArray[0]===Number(u.major); }

  function makeLibraryPackage(projectText, source){
    const p=parseLibraryProject(projectText), exact=p.uses.some(u=>u.version);
    return {
      format:'CePrUgnaLibrary',formatVersion:exact?2:1,name:p.name,version:p.version.join('.'),uses:p.uses,
      functions:p.publics,source:String(source||''),suggestedCommands:p.commands,fixedSymbols:Array.from(p.fixeds),
      sdkLexicalProfile:'Shell Grammar compatible 0.6'
    };
  }

  function compareVer(a,b){ for(let i=0;i<3;i++){ if(a[i]!==b[i]) return a[i]-b[i]; } return 0; }
  function normalizePackage(pkg){
    const formatVersion=Number(pkg&&pkg.formatVersion);
    if(!pkg || pkg.format!=='CePrUgnaLibrary' || (formatVersion!==1&&formatVersion!==2)) throw new Error('not a supported CePrUgnaLibrary package (v1/v2)');
    const name=String(pkg.name||'').toUpperCase(); if(!identOK(name)) throw new Error(`invalid library name ${pkg.name}`);
    const version=parseVersionString(pkg.version);
    const allowed=new Set(['U16','U32','STR','VOID']);
    const functions={};
    for(const [rawName,rawF] of Object.entries(pkg.functions||{})){
      const fnName=String(rawName).toUpperCase(), f={...rawF};
      if(!identOK(fnName)) throw new Error(`library ${name}: invalid public name ${rawName}`);
      if(!f.symbol || !/^[A-Za-z_][A-Za-z0-9_]*$/.test(f.symbol)) throw new Error(`library ${name}: invalid symbol for ${fnName}`);
      f.ret=String(f.ret||'').toUpperCase(); f.args=(f.args||[]).map(x=>String(x).toUpperCase()); f.name=fnName; f.inline=Boolean(f.inline);
      if(!allowed.has(f.ret) || f.args.some(x=>!allowed.has(x)||x==='VOID')) throw new Error(`library ${name}: unsupported type in ${fnName}`);
      functions[fnName]=f;
    }
    const uses=(Array.isArray(pkg.uses)?pkg.uses:[]).map((x,idx)=>{
      const depName=String(x&&x.name||'').toUpperCase(); if(!identOK(depName)) throw new Error(`library ${name}: invalid USE namespace at index ${idx}`);
      let req;
      if(x && x.version!=null){
        if(formatVersion<2) throw new Error(`library ${name}: exact USE pins require CePrUgnaLibrary formatVersion 2`);
        req=parseUseRequirement(String(x.version),`library ${name} USE ${depName}`);
        if(x.major!=null && Number(x.major)!==req.major) throw new Error(`library ${name}: USE ${depName} major/version mismatch`);
      } else {
        if(x==null || !Number.isInteger(Number(x.major)) || Number(x.major)<0 || Number(x.major)>65535) throw new Error(`library ${name}: invalid USE major for ${depName}`);
        req={major:Number(x.major)};
      }
      return {name:depName,...req};
    });
    const fixedSymbols=(Array.isArray(pkg.fixedSymbols)?pkg.fixedSymbols:[]).map(x=>String(x));
    const fixedSeen=new Set();
    for(const sym of fixedSymbols){
      if(!/^[A-Za-z_][A-Za-z0-9_]*$/.test(sym)) throw new Error(`library ${name}: invalid FIXED symbol ${sym}`);
      if(fixedSeen.has(sym)) throw new Error(`library ${name}: duplicate FIXED symbol ${sym}`);
      fixedSeen.add(sym);
    }
    return {...pkg,formatVersion,name,functions,uses,fixedSymbols,versionArray:version};
  }

  function typedImmediateLiteralValue(token){
    const s=String(token||''); if(!s.startsWith('#')) return null;
    const body=s.slice(1);
    try{
      if(/^0x[0-9a-f]+$/i.test(body) || /^\d+$/.test(body)) return BigInt(body);
    }catch(_){}
    return null;
  }

  function validateTypedImmediateLiteral(token,type,context){
    const v=typedImmediateLiteralValue(token); if(v===null) return;
    const max=type==='U16'?0xFFFFn:type==='U32'?0xFFFFFFFFn:null;
    if(max!==null && (v<0n || v>max)) throw new Error(`${context}: ${type} immediate ${token} is out of range (0..${type==='U16'?'65535':'4294967295'})`);
  }

  function collectSourceDefinitions(pkg){
    const defs=[]; const lines=String(pkg.source||'').replace(/\r/g,'').split('\n');
    for(let i=0;i<lines.length;i++){
      const clean=stripComment(lines[i]); if(!clean) continue;
      const lm=clean.match(/^([A-Za-z_][A-Za-z0-9_]*):/); if(lm) defs.push({name:lm[1],line:i+1,kind:'label'});
      const em=clean.match(/^(?:[A-Za-z_][A-Za-z0-9_]*:\s*)?\.equ\s+([A-Za-z_][A-Za-z0-9_]*)\s*,/i); if(em) defs.push({name:em[1],line:i+1,kind:'equ'});
    }
    return defs;
  }

  function validateLinkedSymbols(ordered){
    const exactReserved=new Set(['module_base','module_descs','module_name','module_end','msg_result','msg_bad_number']);
    const prefixReserved=['ABI_','cmd_','name_','sig_','__sdk_str_'];
    const seen=new Map();
    for(const pkg of ordered){
      for(const d of collectSourceDefinitions(pkg)){
        if(exactReserved.has(d.name) || prefixReserved.some(p=>d.name.startsWith(p)))
          throw new Error(`symbol collision: ${pkg.name} line ${d.line} defines reserved linker symbol '${d.name}'`);
        if(seen.has(d.name)){
          const p=seen.get(d.name);
          throw new Error(`symbol collision: '${d.name}' is defined by ${p.pkg} line ${p.line} and ${pkg.name} line ${d.line}`);
        }
        seen.set(d.name,{pkg:pkg.name,line:d.line});
      }
    }
  }

  function exprSymbols(expr){
    const out=[];
    const re=/[A-Za-z_][A-Za-z0-9_]*/g; let m;
    while((m=re.exec(String(expr)))) out.push(m[0]);
    return out;
  }

  function parseRelocCoefficient(expr,coeffs){
    expr=String(expr).trim();
    if(!expr) throw new Error('empty PIC expression');
    let i=0,total=0,sign=1,expectTerm=true;
    while(i<expr.length){
      while(/\s/.test(expr[i]||'')) i++;
      if(i>=expr.length) break;
      if(expectTerm && (expr[i]==='+' || expr[i]==='-')) { sign=expr[i]==='-'?-1:1; i++; while(/\s/.test(expr[i]||'')) i++; }
      const start=i;
      while(i<expr.length && expr[i]!=='+' && expr[i]!=='-') i++;
      const term=expr.slice(start,i).trim();
      if(!term) throw new Error(`bad PIC expression: ${expr}`);
      let c=0;
      if(/^0x[0-9a-f]+$/i.test(term) || /^\d+$/.test(term)) c=0;
      else if(/^[A-Za-z_][A-Za-z0-9_]*$/.test(term)) {
        if(!(term in coeffs)) throw new Error(`unknown symbol ${term} in PIC expression ${expr}`);
        c=coeffs[term];
      } else throw new Error(`unsupported PIC expression term '${term}'`);
      total += sign*c; sign=1; expectTerm=false;
      while(/\s/.test(expr[i]||'')) i++;
      if(i<expr.length){ sign=expr[i]==='-'?-1:1; i++; expectTerm=true; }
    }
    return total;
  }

  function auditPIC(source,options={}){
    const lines=parseSource(source);
    const fixed=new Set(options.fixedSymbols||[]);
    const abiFixed=new Set(Object.keys(ABI).map(k=>'ABI_'+k));
    const coeffs={};
    const values={};
    const warnings=[]; const checks=[];
    for(const rec of lines){
      if(rec.label){ coeffs[rec.label]=1; values[rec.label]=null; }
      if(!rec.text) continue;
      const em=rec.text.match(/^\.equ\s+([A-Za-z_][A-Za-z0-9_]*)\s*,\s*(.+)$/i);
      if(em){
        const name=em[1],expr=em[2];
        coeffs[name]=parseRelocCoefficient(expr,coeffs);
        try{ values[name]=parseExpr(expr,Object.fromEntries(Object.entries(values).filter(([,v])=>v!==null))); }catch(_){ values[name]=null; }
      }
    }
    for(const sym of fixed){
      if(!(sym in coeffs)) throw new Error(`PIC FIXED ${sym}: symbol is not defined in linked module`);
      if(coeffs[sym]!==0) throw new Error(`PIC FIXED ${sym}: an internal/relocating symbol cannot be declared fixed`);
    }
    const isAllowedFixedSymbol=s=>abiFixed.has(s)||fixed.has(s);
    const coeff=expr=>parseRelocCoefficient(expr,coeffs);
    const symbolic=expr=>exprSymbols(expr);
    function fail(rec,msg){ throw new Error(`PIC ERROR line ${rec.ln}: ${msg}`); }
    function checkAbsoluteExpr(rec,expr,context){
      const c=coeff(expr); checks.push({line:rec.ln,context,expr,coefficient:c});
      if(c!==0) fail(rec,`${context} encodes internal symbol '${expr}' as an absolute value; use LEA/PC-relative addressing or an offset from module_base`);
    }
    function checkPCRelativeTarget(rec,expr,context){
      const c=coeff(expr); checks.push({line:rec.ln,context,expr,coefficient:c});
      if(c!==1) fail(rec,`${context} target '${expr}' is not module-relative; PC-relative targets must relocate with the module`);
    }
    function warnNumericAddress(rec,reg,expr){
      const e=String(expr).trim();
      let v=null;
      if(/^0x[0-9a-f]+$/i.test(e)) v=parseInt(e,16)>>>0;
      else if(/^\d+$/.test(e)) v=Number(e)>>>0;
      if(v===null) return;
      const abiVals=new Set(Object.values(ABI).map(x=>x>>>0));
      if(v>=0x00010000 && v<=0x0001FFFF && !abiVals.has(v))
        warnings.push({code:'PIC_NUMERIC_ADDRESS_SUSPECT',line:rec.ln,message:`line ${rec.ln}: ${reg} receives literal 0x${v.toString(16).toUpperCase().padStart(8,'0')} in the reference OS/module address region. Numeric U32 values cannot be proven to be addresses; verify that this is data, not a fixed internal pointer.`});
    }
    function requireAnnotatedFixedSymbols(rec,expr,context){
      for(const sym of symbolic(expr)){
        if(coeffs[sym]===0 && !isAllowedFixedSymbol(sym) && values[sym]!==null)
          fail(rec,`${context} uses absolute symbolic value '${sym}' without FIXED ${sym}; annotate only profile-declared fixed/MMIO resources`);
      }
    }
    for(const rec of lines){
      if(!rec.text) continue;
      let m=rec.text.match(/^\.org\s+(.+)$/i);
      if(m){
        const e=m[1].trim(); checkAbsoluteExpr(rec,e,'.org');
        let v; try{ v=parseExpr(e,Object.fromEntries(Object.entries(values).filter(([,x])=>x!==null))); }catch(_){ v=null; }
        if(v!==null && v!==0) fail(rec,`.org must be zero in a standard PIC module (got ${e})`);
        continue;
      }
      m=rec.text.match(/^\.(word|byte)\s+(.+)$/i);
      if(m){ for(const e of splitArgs(m[2])) checkAbsoluteExpr(rec,e,`.${m[1].toLowerCase()}`); continue; }
      const pm=rec.text.trim().match(/^([A-Za-z]+)\s*(.*)$/); if(!pm) continue;
      const op=pm[1].toUpperCase(),rest=pm[2].trim(),args=rest?splitArgs(rest):[];
      if(op==='JMP' && args.length===1 && !isAddrReg(args[0])) { checkPCRelativeTarget(rec,args[0],'JMP'); continue; }
      if(op==='JZ' && args.length===2){ checkPCRelativeTarget(rec,args[1],'JZ'); continue; }
      if(op==='CALL' && args.length===2){ checkPCRelativeTarget(rec,args[1],'CALL'); continue; }
      if(op==='LEA' && args.length===2){ checkPCRelativeTarget(rec,args[1],'LEA'); continue; }
      if(op==='MOV' && args.length===2){
        for(const a of args){
          const pr=String(a).match(/^\[\+(.+)\]$/i);
          if(pr) checkPCRelativeTarget(rec,pr[1],'PC-relative MOV');
          const md=String(a).match(/^\[A[0-3]\s*[+-]\s*(.+)\]$/i);
          if(md) checkAbsoluteExpr(rec,md[1],'memory displacement');
        }
        const src=args[1];
        if(/^#/.test(src)){
          const expr=src.slice(1); checkAbsoluteExpr(rec,expr,'MOV immediate');
          if(isAddrReg(args[0])) { requireAnnotatedFixedSymbols(rec,expr,'address-register immediate'); warnNumericAddress(rec,args[0],expr); }
        }
        continue;
      }
      if(op==='ADD' && args.length===2 && /^#/.test(args[1])){ checkAbsoluteExpr(rec,args[1].slice(1),'ADD immediate'); continue; }
    }
    return {status:'PASS',symbolicChecks:checks.length,warnings,fixedSymbols:Array.from(fixed).sort()};
  }

  function chooseLibrary(store,name,requirement){
    name=String(name).toUpperCase();
    const req=typeof requirement==='object'&&requirement!==null ? requirement : {major:Number(requirement)};
    const candidates=store.filter(x=>x.name===name && packageMatchesUse(x,req)).sort((a,b)=>compareVer(b.versionArray,a.versionArray));
    if(!candidates.length) throw new Error(`missing library ${name} ${req.version?'exact '+req.version:'major '+req.major}`);
    return candidates[0];
  }

  function resolveLibraryClosure(store,rootPkg){
    const byName=new Map();
    for(const pkg of store){ if(!byName.has(pkg.name)) byName.set(pkg.name,[]); byName.get(pkg.name).push(pkg); }
    for(const xs of byName.values()) xs.sort((a,b)=>compareVer(b.versionArray,a.versionArray));
    const constraints=new Map();
    function addConstraint(map,req){
      const r={name:String(req.name).toUpperCase(),major:Number(req.major),...(req.version?{version:String(req.version)}:{})};
      if(!map.has(r.name)) map.set(r.name,[]); map.get(r.name).push(r);
    }
    addConstraint(constraints,{name:rootPkg.name,major:rootPkg.versionArray[0],version:rootPkg.version});
    for(const dep of rootPkg.uses||[]) addConstraint(constraints,dep);
    function cloneConstraints(src){ const out=new Map(); for(const [k,v] of src) out.set(k,v.slice()); return out; }
    let failure='';
    function selectedValid(selected,cons){
      for(const [name,pkg] of selected){
        const rs=cons.get(name)||[];
        if(rs.some(r=>!packageMatchesUse(pkg,r))){
          failure=`conflicting requirements for ${name}: selected ${pkg.version}, requires ${rs.map(useRequirementText).join(' & ')}`;
          return false;
        }
      }
      return true;
    }
    function search(selected,cons){
      if(!selectedValid(selected,cons)) return null;
      const pending=Array.from(cons.keys()).filter(name=>!selected.has(name));
      if(!pending.length) return selected;
      let target=null,candidates=null;
      for(const name of pending){
        const rs=cons.get(name)||[], xs=(byName.get(name)||[]).filter(pkg=>rs.every(r=>packageMatchesUse(pkg,r)));
        if(!xs.length){
          const available=(byName.get(name)||[]).map(x=>x.version).join(', ')||'none';
          failure=`unsatisfied library ${name}: requires ${rs.map(useRequirementText).join(' & ')}; available ${available}`;
          return null;
        }
        if(target===null || xs.length<candidates.length){ target=name; candidates=xs; }
      }
      for(const pkg of candidates){
        const nextSelected=new Map(selected); nextSelected.set(target,pkg);
        const nextCons=cloneConstraints(cons); for(const dep of pkg.uses||[]) addConstraint(nextCons,dep);
        const solved=search(nextSelected,nextCons); if(solved) return solved;
      }
      return null;
    }
    const selected=new Map([[rootPkg.name,rootPkg]]), solved=search(selected,constraints);
    if(!solved) throw new Error(failure||'unable to resolve library dependency constraints');
    return solved;
  }

  function abiLayout(args){
    let r=0,a=0;
    return args.map((type,index)=>{
      if(type==='U16'){
        if(r>3) throw new Error('too many U16 arguments for Base ABI registers');
        return {index,type,reg:`R${r++}`,cls:'R'};
      }
      if(type==='U32' || type==='STR'){
        // A2 is the link register and A3 the software stack pointer. Public SDK
        // calls deliberately use A0/A1 only for value/address arguments.
        if(a>1) throw new Error('too many U32/STR arguments for SDK ABI (A0/A1)');
        return {index,type,reg:`A${a++}`,cls:'A'};
      }
      throw new Error(`unsupported argument type ${type}`);
    });
  }

  function signatureSuffix(args){
    return args.map(t=>t==='U16'?' <u16>':t==='U32'?' <u32>':' <text>').join('');
  }

  function emitCallAbs(service,after){
    return `    MOV A1,#${service}\n    LEA A2,${after}\n    JMP A1\n`;
  }

  function genericCommandWrapper(cmd,target){
    const safe=cmd.name.toLowerCase(), fn=target.symbol, layout=abiLayout(target.args);
    const hasArgs=target.args.length>0, hasResult=target.ret!=='VOID';
    const argvOff=4, argsBase=8, resultOff=(hasArgs?argsBase+4*target.args.length:4);
    const frame=(hasArgs?8+4*target.args.length:4)+(hasResult?4:0);
    const lines=[];
    const L=x=>`cmd_${safe}_${x}`;
    lines.push(`cmd_${safe}:`,`    ADD A3,#-${frame}`,`    MOV [A3],A2`);
    if(hasArgs){
      lines.push(`    MOV A1,A3`,`    ADD A1,#${argvOff}`,`    MOV [A1],A0`);
    }
    function slotAddr(off){ lines.push(`    MOV A1,A3`); if(off) lines.push(`    ADD A1,#${off}`); }
    for(let i=0;i<target.args.length;i++){
      const typ=target.args[i], off=argsBase+4*i;
      // A0 <- argv[i]
      lines.push(`    MOV A1,A3`,`    ADD A1,#${argvOff}`,`    MOV A0,[A1]`);
      if(i) lines.push(`    ADD A0,#${i*4}`);
      lines.push(`    MOV A0,[A0]`);
      if(typ==='STR'){
        slotAddr(off); lines.push(`    MOV [A1],A0`);
      } else if(typ==='U16'){
        lines.push(`    MOV R1,#0`,`    MOV A1,#ABI_PARSE16`,`    LEA A2,${L('arg'+i+'_parsed')}`,`    JMP A1`,`${L('arg'+i+'_parsed')}:`,`    JZ R2,${L('arg'+i+'_ok')}`,`    JMP ${L('bad_number')}`,`${L('arg'+i+'_ok')}:`);
        slotAddr(off); lines.push(`    MOV [A1],R0`);
      } else if(typ==='U32'){
        lines.push(`    MOV R1,#0`,`    MOV A1,#ABI_PARSE32`,`    LEA A2,${L('arg'+i+'_parsed')}`,`    JMP A1`,`${L('arg'+i+'_parsed')}:`,`    JZ R2,${L('arg'+i+'_ok')}`,`    JMP ${L('bad_number')}`,`${L('arg'+i+'_ok')}:`);
        slotAddr(off); lines.push(`    MOV [A1],A0`);
      }
    }
    // Load typed argument registers from stable frame slots.
    for(const a of layout){
      lines.push(`    MOV A2,A3`,`    ADD A2,#${argsBase+4*a.index}`);
      lines.push(a.cls==='R'?`    MOV ${a.reg},[A2]`:`    MOV ${a.reg},[A2]`);
    }
    lines.push(`    CALL A2,${fn}`);
    if(hasResult){
      lines.push(`    MOV A1,A3`,`    ADD A1,#${resultOff}`);
      if(target.ret==='U16') lines.push(`    MOV [A1],R0`);
      else lines.push(`    MOV [A1],A0`);
      lines.push(`    LEA A0,msg_result`,`    MOV A1,#ABI_WRITE`,`    LEA A2,${L('after_prefix')}`,`    JMP A1`,`${L('after_prefix')}:`);
      lines.push(`    MOV A2,A3`,`    ADD A2,#${resultOff}`);
      if(target.ret==='U16'){
        lines.push(`    MOV R0,[A2]`,`    MOV R1,#16`,`    MOV A1,#ABI_PRINT16`,`    LEA A2,${L('after_result')}`,`    JMP A1`,`${L('after_result')}:`);
      } else if(target.ret==='U32'){
        lines.push(`    MOV A0,[A2]`,`    MOV R1,#16`,`    MOV A1,#ABI_PRINT32`,`    LEA A2,${L('after_result')}`,`    JMP A1`,`${L('after_result')}:`);
      } else if(target.ret==='STR'){
        lines.push(`    MOV A0,[A2]`,`    MOV A1,#ABI_WRITE`,`    LEA A2,${L('after_result')}`,`    JMP A1`,`${L('after_result')}:`);
      }
      lines.push(`    MOV R0,#0x000A`,`    MOV A1,#ABI_PUTC`,`    LEA A2,${L('after_newline')}`,`    JMP A1`,`${L('after_newline')}:`);
    }
    lines.push(`    JMP ${L('return')}`);
    if(target.args.some(t=>t==='U16'||t==='U32')){
      lines.push(`${L('bad_number')}:`,`    LEA A0,msg_bad_number`,`    MOV A1,#ABI_WRITE`,`    LEA A2,${L('after_bad')}`,`    JMP A1`,`${L('after_bad')}:`);
    }
    lines.push(`${L('return')}:`,`    MOV A2,[A3]`,`    ADD A3,#${frame}`,`    RET A2`);
    return '\n'+lines.join('\n')+'\n';
  }

  function commandShape(target){
    if(target.args.length>2) throw new Error(`auto command wrapper supports at most two arguments (${target.name})`);
    abiLayout(target.args); // validates register capacity
    return {min:target.args.length,max:target.args.length,suffix:signatureSuffix(target.args),wrapper:genericCommandWrapper};
  }

  function asciiBytes(s){ return Array.from(new TextEncoder().encode(s)); }
  function byteDirective(s){ return '.byte '+asciiBytes(s).concat([0]).map(x=>'0x'+x.toString(16).toUpperCase().padStart(2,'0')).join(','); }

  function emitParallelMoves(moves){
    const pending=moves.filter(m=>m.dest!==m.src).map(m=>({...m}));
    const out=[];
    while(pending.length){
      const sources=new Set(pending.map(m=>m.src));
      const idx=pending.findIndex(m=>!sources.has(m.dest));
      if(idx<0) return null; // register cycle; conservative fallback to normal ABI call
      const m=pending.splice(idx,1)[0];
      out.push(`    MOV ${m.dest},${m.src}`);
    }
    return out;
  }

  function emitDirectTypedArgs(layout,args,pkg,fnName,lineNo,literals){
    const moves=[], late=[];
    for(const a of layout){
      const tok=args[a.index], typ=a.type, dest=a.reg;
      if(typ==='STR'){
        if(tok.quoted){ late.push({kind:'STR',dest,value:tok.value}); continue; }
        const v=tok.value.toUpperCase();
        if(!/^A[01]$/.test(v)) throw new Error(`${pkg.name} source line ${lineNo}: ${fnName} STR accepts a quoted string or A0/A1`);
        moves.push({dest,src:v}); continue;
      }
      if(tok.quoted) throw new Error(`${pkg.name} source line ${lineNo}: ${fnName} ${typ} does not accept quoted text`);
      const v=tok.value.toUpperCase();
      if(typ==='U16'){
        if(/^R[0-3]$/.test(v)){ moves.push({dest,src:v}); continue; }
        if(/^#/.test(tok.value)){ validateTypedImmediateLiteral(tok.value,'U16',`${pkg.name} source line ${lineNo}: ${fnName}`); late.push({kind:'IMM',dest,value:tok.value}); continue; }
        throw new Error(`${pkg.name} source line ${lineNo}: ${fnName} U16 accepts R0-R3 or #immediate`);
      }
      if(typ==='U32'){
        if(/^A[01]$/.test(v)){ moves.push({dest,src:v}); continue; }
        if(/^#/.test(tok.value)){ validateTypedImmediateLiteral(tok.value,'U32',`${pkg.name} source line ${lineNo}: ${fnName}`); late.push({kind:'IMM',dest,value:tok.value}); continue; }
        throw new Error(`${pkg.name} source line ${lineNo}: ${fnName} U32 accepts A0/A1 or #immediate`);
      }
      throw new Error(`${pkg.name} source line ${lineNo}: unsupported inline type ${typ}`);
    }
    const out=emitParallelMoves(moves); if(out===null) return null;
    // Materialize constants only after all register-to-register moves, so a
    // destination overwritten by an immediate cannot destroy a still-needed source.
    for(const x of late){
      if(x.kind==='IMM') out.push(`    MOV ${x.dest},${x.value}`);
      else {
        const lit=`__sdk_str_${literals.length}`; literals.push({label:lit,value:x.value});
        out.push(`    LEA ${x.dest},${lit}`);
      }
    }
    return out;
  }

  function extractInlineBody(pkg,fn,uniqueId){
    const raw=String(pkg.source||'').replace(/\r/g,'').split('\n');
    const publicSymbols=new Set(Object.values(pkg.functions).map(f=>f.symbol));
    let start=-1, firstRemainder='';
    for(let i=0;i<raw.length;i++){
      const clean=stripComment(raw[i]);
      const m=clean.match(/^([A-Za-z_][A-Za-z0-9_]*):\s*(.*)$/);
      if(m && m[1]===fn.symbol){ start=i; firstRemainder=m[2]||''; break; }
    }
    if(start<0) throw new Error(`library ${pkg.name}: INLINE ${fn.name} cannot find symbol ${fn.symbol}`);
    let end=raw.length;
    for(let i=start+1;i<raw.length;i++){
      const clean=stripComment(raw[i]);
      const m=clean.match(/^([A-Za-z_][A-Za-z0-9_]*):/);
      if(m && publicSymbols.has(m[1])){ end=i; break; }
    }
    let body=[];
    if(firstRemainder.trim()) body.push(firstRemainder);
    body.push(...raw.slice(start+1,end));
    if(body.some(x=>/^\s*\.org\b/i.test(stripComment(x)) || /^\s*\.equ\b/i.test(stripComment(x))))
      throw new Error(`library ${pkg.name}: INLINE ${fn.name} cannot contain .org/.equ`);

    // Every label inside an inline body becomes expansion-local.
    const locals=[];
    for(const line of body){
      const m=stripComment(line).match(/^([A-Za-z_][A-Za-z0-9_]*):/); if(m) locals.push(m[1]);
    }
    const rename=new Map(locals.map(x=>[x,`__sdk_inl_${uniqueId}_${x}`]));
    body=body.map(line=>{
      let z=line;
      for(const [a,b] of rename) z=z.replace(new RegExp(`\\b${a}\\b`,'g'),b);
      return z;
    });

    const effective=[];
    for(let i=0;i<body.length;i++) if(stripComment(body[i]).trim()) effective.push(i);
    if(!effective.length) throw new Error(`library ${pkg.name}: INLINE ${fn.name} has empty body`);
    const lastEff=effective[effective.length-1];
    let sawRet=false, needsEnd=false;
    const endLabel=`__sdk_inl_${uniqueId}_end`;
    body=body.map((line,i)=>{
      const clean=stripComment(line);
      const lm=clean.match(/^(?:([A-Za-z_][A-Za-z0-9_]*):\s*)?(RET\s+A2)\s*$/i);
      if(lm){
        sawRet=true; const prefix=lm[1]?lm[1]+':':'';
        if(i===lastEff) return prefix; // fall through at the call site
        needsEnd=true; return (prefix?prefix+' ':'')+`JMP ${endLabel}`;
      }
      if(/\bRET\b/i.test(clean) || /\bIRET\b/i.test(clean))
        throw new Error(`library ${pkg.name}: INLINE ${fn.name} only supports RET A2 exits`);
      return line;
    });
    if(!sawRet) throw new Error(`library ${pkg.name}: INLINE ${fn.name} has no RET A2`);
    if(needsEnd) body.push(`${endLabel}:`);
    return body.join('\n');
  }

  function expandLibrarySource(source,pkg,selected,literals,ctx){
    ctx=ctx||{counter:0,required:new Set(),stats:{inlinedCalls:0,normalCalls:0,inlineFallbacks:0},inlineStack:new Set()};
    const direct=new Set([pkg.name,...pkg.uses.map(x=>x.name)]);
    const rawLines=String(source||'').replace(/\r/g,'').split('\n'); const out=[];
    for(let i=0;i<rawLines.length;i++){
      const raw=rawLines[i], clean=stripComment(raw);
      if(!clean){ out.push(raw); continue; }
      const lm=clean.match(/^([A-Za-z_][A-Za-z0-9_]*):\s*(.*)$/); let label='', body=clean;
      if(lm){ label=lm[1]+':'; body=lm[2].trim(); if(!body){ out.push(raw); continue; } }
      let tok; try{ tok=tokenizeSDK(body); }catch(_){ out.push(raw); continue; }
      if(tok.length<2 || tok[0].quoted || tok[1].quoted){ out.push(raw); continue; }
      const ns=tok[0].value.toUpperCase(), fnName=tok[1].value.toUpperCase();
      if(!direct.has(ns)){ out.push(raw); continue; }
      const targetPkg=selected.get(ns); if(!targetPkg) throw new Error(`${pkg.name} source line ${i+1}: namespace ${ns} is not resolved`);
      const fn=targetPkg.functions[fnName]; if(!fn) throw new Error(`${pkg.name} source line ${i+1}: ${ns} ${fnName} is not a public library operation`);
      const args=tok.slice(2); if(args.length!==fn.args.length) throw new Error(`${pkg.name} source line ${i+1}: ${ns} ${fnName} expects ${fn.args.length} argument(s)`);
      const layout=abiLayout(fn.args);

      const inlineKey=`${targetPkg.name}.${fnName}`;
      if(fn.inline && !ctx.inlineStack.has(inlineKey)){
        const directArgs=emitDirectTypedArgs(layout,args,pkg,`${ns} ${fnName}`,i+1,literals);
        if(directArgs!==null){
          const id=ctx.counter++;
          const inlineBody=extractInlineBody(targetPkg,fn,id);
          ctx.inlineStack.add(inlineKey);
          const expandedBody=expandLibrarySource(inlineBody,targetPkg,selected,literals,ctx);
          ctx.inlineStack.delete(inlineKey);
          const gen=[]; if(label) gen.push(label);
          gen.push(`    ; SDK INLINE expansion: ${ns} ${fnName} ${fn.args.join(' ')} -> ${fn.ret}`);
          gen.push(...directArgs);
          if(expandedBody.trim()) gen.push(expandedBody);
          out.push(gen.join('\n')); ctx.stats.inlinedCalls++; continue;
        }
        ctx.stats.inlineFallbacks++;
      }

      // Normal ABI-call expansion (v0.3.2-compatible path).
      ctx.required.add(targetPkg.name); ctx.stats.normalCalls++;
      const frame=4+4*fn.args.length, argsBase=4;
      const gen=[]; if(label) gen.push(label);
      gen.push(`    ; SDK expansion: ${ns} ${fnName} ${fn.args.join(' ')} -> ${fn.ret}`);
      gen.push(`    ADD A3,#-${frame}`,`    MOV [A3],A2`);
      for(let ai=0;ai<fn.args.length;ai++){
        const typ=fn.args[ai], a=args[ai], off=argsBase+4*ai;
        if(a.quoted) continue;
        const v=a.value.toUpperCase();
        const isReg=(typ==='U16'&&/^R[0-3]$/.test(v)) || ((typ==='U32'||typ==='STR')&&/^A[01]$/.test(v));
        if(!isReg) continue;
        gen.push(`    MOV A2,A3`,`    ADD A2,#${off}`,`    MOV [A2],${v}`);
      }
      for(let ai=0;ai<fn.args.length;ai++){
        const typ=fn.args[ai], a=args[ai], off=argsBase+4*ai;
        if(!a.quoted){
          const v=a.value.toUpperCase();
          if((typ==='U16'&&/^R[0-3]$/.test(v)) || ((typ==='U32'||typ==='STR')&&/^A[01]$/.test(v))) continue;
        }
        gen.push(`    MOV A2,A3`,`    ADD A2,#${off}`);
        if(typ==='STR'){
          if(a.quoted){ const lit=`__sdk_str_${literals.length}`; literals.push({label:lit,value:a.value}); gen.push(`    LEA A0,${lit}`,`    MOV [A2],A0`); }
          else throw new Error(`${pkg.name} source line ${i+1}: ${ns} ${fnName} STR accepts a quoted string or A0/A1`);
        } else if(typ==='U16'){
          if(a.quoted || !/^#/.test(a.value)) throw new Error(`${pkg.name} source line ${i+1}: ${ns} ${fnName} U16 accepts R0-R3 or #immediate`);
          validateTypedImmediateLiteral(a.value,'U16',`${pkg.name} source line ${i+1}: ${ns} ${fnName}`);
          gen.push(`    MOV R3,${a.value}`,`    MOV [A2],R3`);
        } else if(typ==='U32'){
          if(a.quoted || !/^#/.test(a.value)) throw new Error(`${pkg.name} source line ${i+1}: ${ns} ${fnName} U32 accepts A0/A1 or #immediate`);
          validateTypedImmediateLiteral(a.value,'U32',`${pkg.name} source line ${i+1}: ${ns} ${fnName}`);
          gen.push(`    MOV A0,${a.value}`,`    MOV [A2],A0`);
        }
      }
      for(const a of layout) gen.push(`    MOV A2,A3`,`    ADD A2,#${argsBase+4*a.index}`,`    MOV ${a.reg},[A2]`);
      gen.push(`    CALL A2,${fn.symbol}`);
      gen.push(`    MOV A2,[A3]`,`    ADD A3,#${frame}`);
      out.push(gen.join('\n'));
    }
    return out.join('\n');
  }

  function buildModule(projectText, localSource, libraryPackages){
    const project=parseLibraryProject(projectText);
    const currentPkg=normalizePackage(makeLibraryPackage(projectText,localSource));
    const store=[...libraryPackages.map(normalizePackage).filter(x=>x.name!==currentPkg.name),currentPkg];
    const selected=resolveLibraryClosure(store,currentPkg);
    const useMap=new Map(project.uses.map(x=>[x.name,x])); const resolved=[];
    for(const cmd of project.commands){
      let pkg;
      if(cmd.lib===project.name) pkg=currentPkg;
      else {
        if(!useMap.has(cmd.lib)) throw new Error(`COMMAND ${cmd.name}: ${cmd.lib} is not declared with USE`);
        pkg=selected.get(cmd.lib); if(!pkg) throw new Error(`COMMAND ${cmd.name}: unresolved library ${cmd.lib}`);
      }
      const f=pkg.functions[cmd.func]; if(!f) throw new Error(`COMMAND ${cmd.name}: ${cmd.lib} ${cmd.func} not found`);
      const shape=commandShape(f); resolved.push({...cmd,target:f,targetPkg:pkg,shape});
    }
    if(!resolved.length) throw new Error('runtime module needs at least one COMMAND');
    const warnings=[];
    if(resolved.length>32) warnings.push({code:'OS090_COMMAND_SLOTS',message:`OS 0.9.0 STABLE reference has 32 dynamic command slots; this module exports ${resolved.length} commands and is expected to be rejected by that target.`});

    const literals=[];
    const ctx={counter:0,required:new Set([currentPkg.name]),stats:{inlinedCalls:0,normalCalls:0,inlineFallbacks:0},inlineStack:new Set()};
    // Command wrappers are always out-of-line entry points and therefore require
    // the package containing the target symbol to be linked.
    for(const c of resolved) ctx.required.add(c.targetPkg.name);

    const expandedMap=new Map();
    expandedMap.set(currentPkg.name,expandLibrarySource(currentPkg.source,currentPkg,selected,literals,ctx));
    const processed=new Set([currentPkg.name]);
    const queue=[];
    for(const name of ctx.required) if(name!==currentPkg.name) queue.push(name);
    while(queue.length){
      const name=queue.shift(); if(processed.has(name)) continue;
      const pkg=selected.get(name); if(!pkg) throw new Error(`internal link error: required package ${name} is not selected`);
      expandedMap.set(name,expandLibrarySource(pkg.source,pkg,selected,literals,ctx));
      processed.add(name);
      for(const n of ctx.required) if(!processed.has(n) && !queue.includes(n)) queue.push(n);
    }

    const ordered=[currentPkg,...Array.from(processed).filter(n=>n!==currentPkg.name).map(n=>selected.get(n)).sort((a,b)=>a.name.localeCompare(b.name))];
    validateLinkedSymbols(ordered);
    const omitted=Array.from(selected.keys()).filter(n=>!processed.has(n)).sort();
    ctx.stats.linkedPackages=ordered.map(x=>x.name); ctx.stats.omittedInlineOnlyPackages=omitted;

    const descs=resolved.map(c=>`    .word name_${c.name.toLowerCase()}-module_base, cmd_${c.name.toLowerCase()}-module_base, ${c.shape.min}, ${c.shape.max}, sig_${c.name.toLowerCase()}-module_base`).join('\n');
    const rawStreamRequired=ordered.some(pkg=>/\bABI_(?:SEND|RECV)\b/.test(expandedMap.get(pkg.name)||''));
    const requiredAbiMinor=rawStreamRequired?5:4;
    const requiredAbiFeatures=rawStreamRequired?0x001F:0x000F;
    let asm=`; Generated by CePrUgna Browser SDK v0.3.18 STABLE (PIC core lineage v0.3.6)\n; Typed source operations + explicit INLINE + smart static link -> Module Format 5\n\n`+
`.equ ABI_AND, 0x${ABI.AND.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_OR, 0x${ABI.OR.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_XOR, 0x${ABI.XOR.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_NOT, 0x${ABI.NOT.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_SHL, 0x${ABI.SHL.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_MUL, 0x${ABI.MUL.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_DIV, 0x${ABI.DIV.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_MOD, 0x${ABI.MOD.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_PUTC, 0x${ABI.PUTC.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_WRITE, 0x${ABI.WRITE.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_PARSE16, 0x${ABI.PARSE16.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_PRINT16, 0x${ABI.PRINT16.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_GETC, 0x${ABI.GETC.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_GET_ABI_INFO, 0x${ABI.GET_ABI_INFO.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_PARSE32, 0x${ABI.PARSE32.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_PRINT32, 0x${ABI.PRINT32.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_SEND, 0x${ABI.SEND.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_RECV, 0x${ABI.RECV.toString(16).toUpperCase().padStart(8,'0')}\n\n`+
`.org 0x00000000\nmodule_base:\n`+
`    .word 0x5043,0x354D\n    .word 5\n    .word ${resolved.length}\n    .word module_descs-module_base\n    .word module_name-module_base\n    .word module_end-module_base\n    .word 0\n    .word ${requiredAbiMinor}\n    .word 0x${requiredAbiFeatures.toString(16).toUpperCase().padStart(4,'0')}\n    .word ${project.version[0]},${project.version[1]},${project.version[2]}\n\nmodule_descs:\n${descs}\n\n`;
    for(const c of resolved) asm += c.shape.wrapper(c,c.target)+'\n';
    asm += `\n; ---- linked sources after SDK INLINE/call expansion ----\n`;
    const expandedParts=[];
    for(const pkg of ordered){
      const ex=(expandedMap.get(pkg.name)||'').trim();
      if(ex){ expandedParts.push(`; [${pkg.name} ${pkg.version}]\n${ex}`); asm += `\n; [${pkg.name} ${pkg.version}]\n${ex}\n`; }
    }
    if(omitted.length) asm += `\n; Inline-only packages omitted from out-of-line link: ${omitted.join(', ')}\n`;
    if(literals.length){ asm+='\n; ---- generated string literals ----\n'; for(const l of literals) asm += `${l.label}: ${byteDirective(l.value)}\n`; }
    asm += `\n; ---- module metadata strings ----\nmodule_name: ${byteDirective(project.name)}\n`;
    for(const c of resolved){
      asm += `name_${c.name.toLowerCase()}: ${byteDirective(c.name)}\n`;
      asm += `sig_${c.name.toLowerCase()}: ${byteDirective(c.name+c.shape.suffix)}\n`;
    }
    asm += `msg_result: ${byteDirective('= ')}\nmsg_bad_number: ${byteDirective('ERR NUMBER\n'.replace('\\n','\n'))}\nmodule_end:\n`;

    const fixedSymbols=[];
    for(const pkg of ordered) for(const sym of (pkg.fixedSymbols||[])) if(!fixedSymbols.includes(sym)) fixedSymbols.push(sym);
    const picAudit=auditPIC(asm,{fixedSymbols});
    for(const w of picAudit.warnings) warnings.push(w);
    const assembled=assemble(asm), bytes=assembled.bytes;
    const sum=Array.from(bytes).reduce((a,b)=>(a+b)&0xFFFF,0);
    const hex=Array.from(bytes).map(b=>b.toString(16).toUpperCase().padStart(2,'0')).join('');
    const load=`LOAD ${bytes.length} 0x${sum.toString(16).toUpperCase().padStart(4,'0')}`, paste=load+'\n'+hex+'\n';
    return {project,resolved,selected:Array.from(selected.values()),linked:ordered,warnings,inlineStats:ctx.stats,picAudit,requiredAbi:{major:0,minor:requiredAbiMinor,features:requiredAbiFeatures},expanded:expandedParts.join('\n\n'),asm,bytes,sum,hex,load,paste,symbols:assembled.symbols,listing:assembled.listing};
  }

  const BUNDLED_MATHX = normalizePackage({
    format:'CePrUgnaLibrary',formatVersion:1,name:'MATHX',version:'1.1.0',uses:[],
    functions:{
      SQUARE:{name:'SQUARE',args:['U16'],ret:'U16',symbol:'mathx_square'},
      DOUBLE:{name:'DOUBLE',args:['U16'],ret:'U16',symbol:'mathx_double'},
      SUM:{name:'SUM',args:['U16','U16'],ret:'U16',symbol:'mathx_sum'},
    },
    source:`; MathX library 1.1.0 - ordinary bundled SDK library\nmathx_square:\n    MOV R1,R0\n    MOV R2,#0\nmathx_square_loop:\n    JZ R1,mathx_square_done\n    ADD R2,R0\n    ADD R1,#-1\n    JMP mathx_square_loop\nmathx_square_done:\n    MOV R0,R2\n    RET A2\n\nmathx_double:\n    ADD R0,R0\n    RET A2\n\nmathx_sum:\n    ADD R0,R1\n    RET A2\n`, suggestedCommands:[]
  });

  const BUNDLED_TEXT = normalizePackage({
    format:'CePrUgnaLibrary',formatVersion:1,name:'TEXT',version:'1.1.0',uses:[],
    functions:{
      ECHO:{name:'ECHO',args:['STR'],ret:'VOID',symbol:'text_echo'},
      PRINT16:{name:'PRINT16',args:['U16'],ret:'VOID',symbol:'text_print16'},
      PRINT32:{name:'PRINT32',args:['U32'],ret:'VOID',symbol:'text_print32'},
    },
    source:`; TEXT library 1.1.0 - ordinary bundled SDK library\ntext_echo:\n    ADD A3,#-4\n    MOV [A3],A2\n    MOV A1,#ABI_WRITE\n    LEA A2,text_echo_after_write\n    JMP A1\ntext_echo_after_write:\n    MOV R0,#0x000A\n    MOV A1,#ABI_PUTC\n    LEA A2,text_echo_after_lf\n    JMP A1\ntext_echo_after_lf:\n    MOV A2,[A3]\n    ADD A3,#4\n    RET A2\n\ntext_print16:\n    ADD A3,#-4\n    MOV [A3],A2\n    MOV R1,#16\n    MOV A1,#ABI_PRINT16\n    LEA A2,text_print16_after\n    JMP A1\ntext_print16_after:\n    MOV R0,#0x000A\n    MOV A1,#ABI_PUTC\n    LEA A2,text_print16_lf\n    JMP A1\ntext_print16_lf:\n    MOV A2,[A3]\n    ADD A3,#4\n    RET A2\n\ntext_print32:\n    ADD A3,#-4\n    MOV [A3],A2\n    MOV R1,#16\n    MOV A1,#ABI_PRINT32\n    LEA A2,text_print32_after\n    JMP A1\ntext_print32_after:\n    MOV R0,#0x000A\n    MOV A1,#ABI_PUTC\n    LEA A2,text_print32_lf\n    JMP A1\ntext_print32_lf:\n    MOV A2,[A3]\n    ADD A3,#4\n    RET A2\n`, suggestedCommands:[]
  });

  // Compatibility aliases are internal only; the UI deliberately calls these
  // "bundled" libraries because they are not CPU/OS built-ins.
  const BUILTIN_MATHX=BUNDLED_MATHX, BUILTIN_TEXT=BUNDLED_TEXT;
  return {assemble,tokenizeSDK,parseLibraryProject,parseUseRequirement,useRequirementText,packageMatchesUse,chooseLibrary,resolveLibraryClosure,makeLibraryPackage,normalizePackage,buildModule,expandLibrarySource,collectSourceDefinitions,validateLinkedSymbols,auditPIC,BUNDLED_MATHX,BUNDLED_TEXT,BUILTIN_MATHX,BUILTIN_TEXT,identOK};
})();

if(typeof module!=='undefined' && module.exports) module.exports=CeprSDK;


'use strict';

function createCeprLang(CeprSDK){
  if(!CeprSDK) throw new Error('CeprSDK required');

  function ident(s, what='identifier'){
    s=String(s||'').toUpperCase();
    if(!/^[A-Z_][A-Z0-9_]{0,30}$/.test(s)) throw new Error(`invalid ${what} '${s}'`);
    return s;
  }
  function stripComment(line){
    line=String(line); let quoted=false;
    for(let i=0;i<line.length;i++){
      const c=line[i];
      if(c==='"'){
        if(quoted && line[i+1]==='"'){i++;continue;}
        quoted=!quoted; continue;
      }
      if(c===';' && !quoted) return line.slice(0,i).trim();
    }
    return line.trim();
  }
  function toks(line,ln){try{return CeprSDK.tokenizeSDK(line);}catch(e){throw new Error(`line ${ln}: ${e.message}`);}}
  function opKey(ns,op){return `${String(ns).toUpperCase()}.${String(op).toUpperCase()}`;}

  class Registry{
    constructor(){this.map=new Map();this.libs=new Map();this.byOperation=new Map();this.standardOwners=new Map();}
    addLibrary(lib){
      const ns=ident(lib.name,'namespace');
      if(this.libs.has(ns)) throw new Error(`duplicate compiler library ${ns}`);
      const standard=lib.standard!==false;
      const norm={name:ns,version:String(lib.version||'0.0.0'),description:String(lib.description||''),standard,ops:[]};
      for(const raw of lib.operations||[]){
        const op=ident(raw.name,'operation'),d={...raw,namespace:ns,name:op,standard};
        const k=opKey(ns,op); if(this.map.has(k)) throw new Error(`duplicate compiler operation ${k}`);
        if(standard){const owner=this.standardOwners.get(op);if(owner)throw new Error(`standard-library operation collision ${op}: ${owner} and ${ns}`);this.standardOwners.set(op,ns);}
        this.map.set(k,d); norm.ops.push(d);
        if(!this.byOperation.has(op))this.byOperation.set(op,[]);
        this.byOperation.get(op).push(d);
      }
      this.libs.set(ns,norm);return this;
    }
    get(ns,op){return this.map.get(opKey(ns,op));}
    candidates(op){return (this.byOperation.get(String(op).toUpperCase())||[]).slice();}
    resolveTokens(tokens,line){
      if(!tokens.length||tokens[0].quoted)throw new Error(`line ${line}: expected operation [arguments ...]`);
      const first=ident(tokens[0].value,'operation');
      // Explicit canonical form: NAMESPACE OPERATION args...
      if(this.libs.has(first)){
        if(tokens.length<2||tokens[1].quoted)throw new Error(`line ${line}: namespace ${first} requires an operation name`);
        const op=ident(tokens[1].value,'operation'),def=this.get(first,op);
        if(!def)throw new Error(`line ${line}: unknown compiler operation ${first} ${op}`);
        return{ns:first,op,def,args:tokens.slice(2),explicit:true};
      }
      // Short form: OPERATION args...; legal only when globally unambiguous.
      const found=this.candidates(first);
      if(!found.length)throw new Error(`line ${line}: unknown compiler operation ${first}`);
      if(found.length>1){
        const choices=found.map(d=>`${d.namespace} ${d.name}`).sort().join(', ');
        throw new Error(`line ${line}: ambiguous compiler operation ${first}; namespace required: ${choices}`);
      }
      const def=found[0];
      return{ns:def.namespace,op:def.name,def,args:tokens.slice(1),explicit:false};
    }
    list(){return Array.from(this.libs.values());}
  }

  function parseSource(source,registry){
    const root={type:'root',children:[],line:0},stack=[root];
    const lines=String(source||'').replace(/\r/g,'').split('\n');
    for(let i=0;i<lines.length;i++){
      const ln=i+1,clean=stripComment(lines[i]); if(!clean)continue;
      const t=toks(clean,ln); if(!t.length)continue;
      if(!t[0].quoted&&t[0].value.toUpperCase()==='END'){
        if(t.length>2||t.slice(1).some(x=>x.quoted))throw new Error(`line ${ln}: END takes at most one optional block tag`);
        if(stack.length===1)throw new Error(`line ${ln}: END without an open block`);
        if(t.length===2){const tag=ident(t[1].value,'END block tag'),top=stack[stack.length-1];if(tag!==top.op&&tag!==top.ns)throw new Error(`line ${ln}: END ${tag} does not match open block ${top.ns} ${top.op} from line ${top.line}`);}
        stack.pop();continue;
      }
      const r=registry.resolveTokens(t,ln);
      const node={type:'op',ns:r.ns,op:r.op,args:r.args,line:ln,raw:lines[i],children:[],def:r.def,explicitNamespace:r.explicit};
      stack[stack.length-1].children.push(node);if(r.def.block)stack.push(node);
    }
    if(stack.length!==1){const n=stack[stack.length-1];throw new Error(`line ${n.line}: block ${n.ns} ${n.op} is missing END`);}
    return root;
  }

  function parseProject(text){
    const p={kind:null,module:null,library:null,name:null,version:[0,3,0],uses:[],publics:[],commands:[]};
    const lines=String(text||'').replace(/\r/g,'').split('\n');
    for(let i=0;i<lines.length;i++){
      const ln=i+1,clean=stripComment(lines[i]);if(!clean)continue;const t=toks(clean,ln);if(!t.length)continue;
      if(t[0].quoted)throw new Error(`project line ${ln}: directive cannot be quoted`);const d=t[0].value.toUpperCase();
      if(d==='REM')continue;
      if(d==='MODULE'){
        if(t.length!==2||t[1].quoted)throw new Error(`project line ${ln}: MODULE <name>`);
        if(p.kind)throw new Error(`project line ${ln}: choose exactly one of MODULE or LIBRARY`);
        p.kind='MODULE';p.module=ident(t[1].value,'module name');p.name=p.module;continue;
      }
      if(d==='LIBRARY'){
        if(t.length!==2||t[1].quoted)throw new Error(`project line ${ln}: LIBRARY <namespace>`);
        if(p.kind)throw new Error(`project line ${ln}: choose exactly one of MODULE or LIBRARY`);
        p.kind='LIBRARY';p.library=ident(t[1].value,'library namespace');p.name=p.library;continue;
      }
      if(d==='VERSION'){if(t.length!==4||t.slice(1).some(x=>x.quoted||!/^\d+$/.test(x.value)))throw new Error(`project line ${ln}: VERSION <major> <minor> <patch>`);p.version=t.slice(1).map(x=>Number(x.value));if(p.version.some(x=>x<0||x>65535))throw new Error(`project line ${ln}: version field out of range`);continue;}
      if(d==='USE'){
        if(t.length!==3||t[1].quoted||t[2].quoted)throw new Error(`project line ${ln}: USE <namespace> <major|major.minor.patch>`);
        const req=CeprSDK.parseUseRequirement(t[2].value,`project line ${ln}`);
        p.uses.push({name:ident(t[1].value,'USE namespace'),...req});continue;
      }
      if(d==='PUBLIC'){
        if(t.length<2||t.length>3||t.slice(1).some(x=>x.quoted))throw new Error(`project line ${ln}: PUBLIC <operation> [function]`);
        const op=ident(t[1].value,'public operation'),func=ident((t[2]||t[1]).value,'public function');p.publics.push({name:op,func});continue;
      }
      if(d==='COMMAND'){
        if(t.length!==3||t[1].quoted||t[2].quoted)throw new Error(`project line ${ln}: COMMAND <shell-name> <function>`);
        p.commands.push({name:ident(t[1].value,'command name'),func:ident(t[2].value,'function name')});continue;
      }
      throw new Error(`project line ${ln}: unsupported directive ${t[0].value}`);
    }
    if(!p.kind)throw new Error('MODULE or LIBRARY name is required');
    if(p.kind==='MODULE'&&!p.commands.length)throw new Error('MODULE project requires at least one COMMAND');
    if(p.kind==='LIBRARY'&&p.commands.length)throw new Error('LIBRARY project cannot declare COMMAND; expose functions with PUBLIC');
    if(p.kind==='MODULE'&&p.publics.length)throw new Error('MODULE project cannot declare PUBLIC; use COMMAND for Shell exports');
    const useSeen=new Set();for(const u of p.uses){if(useSeen.has(u.name))throw new Error(`duplicate USE ${u.name}`);if(u.name===p.name)throw new Error(`USE ${u.name}: project cannot import itself`);useSeen.add(u.name);}
    const seen=new Set();for(const c of p.commands){if(seen.has(c.name))throw new Error(`duplicate COMMAND ${c.name}`);seen.add(c.name);}
    const pubSeen=new Set();for(const x of p.publics){if(pubSeen.has(x.name))throw new Error(`duplicate PUBLIC ${x.name}`);pubSeen.add(x.name);}
    return p;
  }

  function cloneRegistry(base){
    const out=new Registry();
    for(const l of base.list())out.addLibrary({name:l.name,version:l.version,description:l.description,standard:l.standard,operations:l.ops.map(o=>({...o}))});
    return out;
  }

  function chooseImportedPackage(store,req){
    try{return CeprSDK.chooseLibrary(store,req.name,req);}catch(e){
      throw new Error(String(e.message).replace(/^missing library /,'missing CePr library '));
    }
  }

  function registerImportedLibrary(reg,pkg){
    if(reg.libs.has(pkg.name))throw new Error(`USE ${pkg.name}: namespace conflicts with a compiler library`);
    const operations=Object.values(pkg.functions).map(fn=>({name:fn.name,clobbersLink:true,compile(ctx,node){compileExternalCall(ctx,node,pkg.name,fn);}}));
    reg.addLibrary({name:pkg.name,version:pkg.version,description:`Imported CePr/SDK library ${pkg.name} ${pkg.version}`,standard:false,operations});
  }

  function registryForProject(project,libraryPackages){
    const reg=cloneRegistry(registry),store=(libraryPackages||[]).map(CeprSDK.normalizePackage),selected=[];
    for(const u of project.uses){const pkg=chooseImportedPackage(store,u);selected.push(pkg);registerImportedLibrary(reg,pkg);}
    return{registry:reg,selected};
  }

  function subtreeClobbersLink(node){const c=node.def?.clobbersLink;if(typeof c==='function'?c(node):c)return true;for(const x of node.children||[])if(subtreeClobbersLink(x))return true;return false;}

  class Context{
    constructor(project,registry){
      this.project=project;this.registry=registry;this.consts=new Map();this.vars=new Map();this.arrays=new Map();this.funcs=new Map();this.runtimeUses=new Map();
      this.symbolPrefix=`cepl_${String(project.name).toLowerCase()}`;
      this.lines=[];this.labelCounter=0;this.currentFunction=null;this.currentFunctionEnd=null;this.currentScope=null;this.scopeStack=[];this.scopeByNode=new Map();this.scopes=[];this.strings=[];this.stringMap=new Map();this.loopRegStack=[];this.stackBias=0;this.readOccurrences=0;this.needsReadHelper=false;
      this.stats={sourceOperations:0,blocks:0,conditions:0,compilerLibraries:new Set(),runtimeLibraries:new Set(),peepholeRemoved:0,directAbiCalls:0,branchFusions:0};
    }
    emit(...xs){for(const x of xs)if(x!==''&&x!=null)this.lines.push(String(x));}
    label(prefix){return `${this.symbolPrefix}_${prefix}_${this.labelCounter++}`;}
    useCompiler(ns){this.stats.compilerLibraries.add(ns);}
    enterScope(scope){if(!scope)return;this.scopeStack.push(scope);this.currentScope=scope;}
    leaveScope(){if(!this.scopeStack.length)throw new Error('internal: scope stack underflow');this.scopeStack.pop();this.currentScope=this.scopeStack[this.scopeStack.length-1]||null;}
    scopeFor(node){return this.scopeByNode.get(node)||null;}
    nearestAllocScope(node){if(!this.currentScope||!this.currentScope.allocatable)throw new Error(`line ${node.line}: declaration requires an allocatable scope`);return this.currentScope;}
    scopedSymbol(name){name=String(name).toUpperCase();for(let s=this.currentScope;s;s=s.parent){if(s.scalars?.has(name))return s.scalars.get(name);if(s.arrays?.has(name))return s.arrays.get(name);}return null;}
    literalU16(tok,node){
      if(tok.quoted)return null;const raw=String(tok.value),name=raw.toUpperCase();
      if(this.consts.has(name)){const c=this.consts.get(name);if(c.type==='BYTE'||c.type==='U16')return c.value;return null;}
      let v=null;if(/^0x[0-9a-f]+$/i.test(raw))v=parseInt(raw,16);else if(/^\d+$/.test(raw))v=parseInt(raw,10);if(v==null)return null;if(v<0||v>65535)throw new Error(`line ${node.line}: U16 literal ${raw} out of range`);return v;
    }
    literalByte(tok,node){const v=this.literalU16(tok,node);if(v==null)return null;if(v>255)throw new Error(`line ${node.line}: BYTE literal ${tok.value} out of range`);return v;}
    tryLiteralU16(tok,node){try{return this.literalU16(tok,node);}catch(_){return null;}}
    literalS16(tok,node){
      if(tok.quoted)return null;const raw=String(tok.value),name=raw.toUpperCase();
      if(this.consts.has(name)){const c=this.consts.get(name);if(c.type==='S16')return c.value; if(c.type==='BYTE')return c.value; return null;}
      let v=null;if(/^-?\d+$/.test(raw))v=parseInt(raw,10);else if(/^0x[0-9a-f]+$/i.test(raw)){const x=parseInt(raw,16);if(x<=0x7FFF)v=x;}
      if(v==null)return null;if(v<-32768||v>32767)throw new Error(`line ${node.line}: S16 literal ${raw} out of range`);return v;
    }
    literalWord16(tok,node){
      const sv=this.literalS16(tok,node);if(sv!=null)return sv&0xFFFF;
      return this.literalU16(tok,node);
    }
    literalU32(tok,node){
      if(tok.quoted)return null;const raw=String(tok.value),name=raw.toUpperCase();
      if(this.consts.has(name)){const c=this.consts.get(name);if(c.type==='U32')return c.value;return null;}
      let v=null;if(/^0x[0-9a-f]+$/i.test(raw))v=parseInt(raw,16);else if(/^\d+$/.test(raw))v=Number(raw);if(v==null)return null;if(v<0||v>0xFFFFFFFF)throw new Error(`line ${node.line}: U32 literal ${raw} out of range`);return v>>>0;
    }
    signed16(tok,node){if(tok.quoted)throw new Error(`line ${node.line}: expected signed 16-bit offset`);const s=tok.value;let v=null;if(/^-?\d+$/.test(s))v=parseInt(s,10);else if(/^0x[0-9a-f]+$/i.test(s))v=parseInt(s,16);if(v==null||v<-32768||v>32767)throw new Error(`line ${node.line}: offset ${s} out of signed 16-bit range`);return v;}
    symbolInfo(name,node){name=ident(name,'symbol');const scoped=this.scopedSymbol(name);if(scoped)return scoped;if(this.currentFunction?.paramMap?.has(name))return this.currentFunction.paramMap.get(name);if(this.vars.has(name))return this.vars.get(name);if(this.arrays.has(name))return this.arrays.get(name);if(this.consts.has(name))return this.consts.get(name);throw new Error(`line ${node.line}: unknown symbol ${name}`);}
    varInfo(name,node){const v=this.symbolInfo(name,node);if(v.kind==='array')throw new Error(`line ${node.line}: ${v.name} is an array, not a scalar`);if(v.kind==='const')throw new Error(`line ${node.line}: ${v.name} is constant and not writable`);return v;}
    valueType(tok,node){
      if(tok.quoted)return 'STR';const raw=String(tok.value);
      if(/^-\d+$/.test(raw)){const v=Number(raw);if(!Number.isFinite(v)||v<-32768)throw new Error(`line ${node.line}: signed literal ${raw} out of S16 range`);return 'S16';}
      if(/^0x[0-9a-f]+$/i.test(raw)||/^\d+$/.test(raw)){const v=Number(raw);if(!Number.isFinite(v)||v<0||v>0xFFFFFFFF)throw new Error(`line ${node.line}: numeric literal ${raw} out of range`);return v<=65535?'U16':'U32';}
      const n=ident(tok.value,'value');if(this.consts.has(n))return this.consts.get(n).type;if(this.arrayByName(n))return 'U32';return this.varInfo(n,node).type;
    }
    addrOfStorage(v,areg){if(v.kind==='param'||v.kind==='local'||(v.kind==='array'&&v.local)){this.emit(`    MOV ${areg},A3`);const off=(v.offset||0)+this.stackBias;if(off)this.emit(`    ADD ${areg},#${off}`);}else this.emit(`    LEA ${areg},${v.label}`);}
    stackStorageOffset(v,extra=0){if(v.kind!=='param'&&v.kind!=='local')return null;const off=(v.offset||0)+this.stackBias+extra;return off>=0&&off<=32767?off:null;}
    emitStackLoad(v,reg,extra=0){const off=this.stackStorageOffset(v,extra);if(off==null)return false;this.emit(off===0?`    MOV ${reg},[A3]`:`    MOV ${reg},[A3+${off}]`);this.stats.stackRelativeLoads=(this.stats.stackRelativeLoads||0)+1;return true;}
    emitStackStore(v,reg,extra=0){const off=this.stackStorageOffset(v,extra);if(off==null)return false;this.emit(off===0?`    MOV [A3],${reg}`:`    MOV [A3+${off}],${reg}`);this.stats.stackRelativeStores=(this.stats.stackRelativeStores||0)+1;return true;}
    loadU16(tok,reg,node,addrReg='A0'){
      const lit=this.literalU16(tok,node);if(lit!=null){this.emit(`    MOV ${reg},#${lit}`);return;}
      if(tok.quoted)throw new Error(`line ${node.line}: expected U16/BYTE value`);const n=ident(tok.value,'value');if(this.consts.has(n))throw new Error(`line ${node.line}: constant ${n} is not U16/BYTE`);const v=this.varInfo(n,node);if(v.type!=='U16'&&v.type!=='BYTE')throw new Error(`line ${node.line}: ${v.name} is not U16/BYTE`);if(this.emitStackLoad(v,reg))return;this.addrOfStorage(v,addrReg);this.emit(`    MOV ${reg},[${addrReg}]`);
    }
    loadS16(tok,reg,node,addrReg='A0'){
      const lit=this.literalS16(tok,node);if(lit!=null){this.emit(`    MOV ${reg},#${lit}`);return;}
      if(tok.quoted)throw new Error(`line ${node.line}: expected S16/BYTE value`);const n=ident(tok.value,'value');
      if(this.consts.has(n)){const c=this.consts.get(n);if(c.type==='S16'||c.type==='BYTE'){this.emit(`    MOV ${reg},#${c.value}`);return;}throw new Error(`line ${node.line}: constant ${n} is not S16/BYTE`);}
      const v=this.varInfo(n,node);if(v.type!=='S16'&&v.type!=='BYTE')throw new Error(`line ${node.line}: ${v.name} is not S16/BYTE`);if(this.emitStackLoad(v,reg))return;this.addrOfStorage(v,addrReg);this.emit(`    MOV ${reg},[${addrReg}]`);
    }
    loadWord16(tok,reg,node,addrReg='A0'){
      const lit=this.literalWord16(tok,node);if(lit!=null){this.emit(`    MOV ${reg},#${lit}`);return;}
      if(tok.quoted)throw new Error(`line ${node.line}: expected 16-bit value`);const n=ident(tok.value,'value');if(this.consts.has(n)){const c=this.consts.get(n);if(['BYTE','U16','S16'].includes(c.type)){this.emit(`    MOV ${reg},#${c.value}`);return;}throw new Error(`line ${node.line}: ${n} is not a 16-bit scalar`);}const v=this.varInfo(n,node);if(!['BYTE','U16','S16'].includes(v.type))throw new Error(`line ${node.line}: ${v.name} is not a 16-bit scalar`);if(this.emitStackLoad(v,reg))return;this.addrOfStorage(v,addrReg);this.emit(`    MOV ${reg},[${addrReg}]`);
    }
    loadByte(tok,reg,node,addrReg='A0'){
      const lit=this.literalByte(tok,node);if(lit!=null){this.emit(`    MOV ${reg},#${lit}`);return;}
      if(tok.quoted)throw new Error(`line ${node.line}: expected BYTE value`);const n=ident(tok.value,'value');if(this.consts.has(n)){const c=this.consts.get(n);if(c.type!=='BYTE')throw new Error(`line ${node.line}: ${n} is not BYTE`);this.emit(`    MOV ${reg},#${c.value}`);return;}const v=this.varInfo(n,node);if(v.type!=='BYTE')throw new Error(`line ${node.line}: ${v.name} is not BYTE`);if(this.emitStackLoad(v,reg))return;this.addrOfStorage(v,addrReg);this.emit(`    MOV ${reg},[${addrReg}]`);
    }
    storeU16(name,reg,node,addrReg='A0'){const v=this.varInfo(name,node);if(v.type!=='U16'&&v.type!=='BYTE')throw new Error(`line ${node.line}: ${v.name} is not U16/BYTE`);if(this.emitStackStore(v,reg))return;this.addrOfStorage(v,addrReg);this.emit(`    MOV [${addrReg}],${reg}`);}
    storeS16(name,reg,node,addrReg='A0'){const v=this.varInfo(name,node);if(v.type!=='S16')throw new Error(`line ${node.line}: ${v.name} is not S16`);if(this.emitStackStore(v,reg))return;this.addrOfStorage(v,addrReg);this.emit(`    MOV [${addrReg}],${reg}`);}
    loadU32(tok,areg,node){
      const lit=this.literalU32(tok,node);if(lit!=null){this.emit(`    MOV ${areg},#${lit}`);return;}
      if(tok.quoted)throw new Error(`line ${node.line}: expected U32 value`);const n=ident(tok.value,'value');
      const ar=this.arrayByName(n);if(ar){this.addrOfStorage(ar,areg);return;}
      if(this.consts.has(n))throw new Error(`line ${node.line}: constant ${n} is not U32`);
      const v=this.varInfo(n,node);if(v.type!=='U32')throw new Error(`line ${node.line}: ${v.name} is not U32`);const tmp=areg==='A0'?'A1':'A0';this.addrOfStorage(v,tmp);this.emit(`    MOV ${areg},[${tmp}]`);
    }
    storeU32(name,areg,node){const v=this.varInfo(name,node);if(v.type!=='U32')throw new Error(`line ${node.line}: ${v.name} is not writable U32`);const tmp=areg==='A0'?'A1':'A0';this.addrOfStorage(v,tmp);this.emit(`    MOV [${tmp}],${areg}`);}
    loadU32Words(tok,lowReg,highReg,node,addrReg='A0'){
      const lit=this.literalU32(tok,node);if(lit!=null){this.emit(`    MOV ${lowReg},#${lit&0xFFFF}`,`    MOV ${highReg},#${(lit>>>16)&0xFFFF}`);return;}
      if(tok.quoted)throw new Error(`line ${node.line}: expected U32 value`);const n=ident(tok.value,'value'),ar=this.arrayByName(n);
      if(ar){this.addrOfStorage(ar,addrReg);this.emit('    ADD A3,#-4');this.stackBias+=4;this.emit(`    MOV [A3],${addrReg}`,`    MOV ${lowReg},[A3]`,`    MOV ${highReg},[A3+2]`,'    ADD A3,#4');this.stackBias-=4;return;}
      const v=this.varInfo(n,node);if(v.type!=='U32')throw new Error(`line ${node.line}: ${v.name} is not U32`);const off=this.stackStorageOffset(v);if(off!=null&&off<=32765){this.emit(off===0?`    MOV ${lowReg},[A3]`:`    MOV ${lowReg},[A3+${off}]`,`    MOV ${highReg},[A3+${off+2}]`);this.stats.stackRelativeLoads=(this.stats.stackRelativeLoads||0)+2;return;}this.addrOfStorage(v,addrReg);this.emit(`    MOV ${lowReg},[${addrReg}]`,`    MOV ${highReg},[${addrReg}+2]`);
    }
    storeU32Words(name,lowReg,highReg,node,addrReg='A0'){const v=this.varInfo(name,node);if(v.type!=='U32')throw new Error(`line ${node.line}: ${v.name} is not writable U32`);const off=this.stackStorageOffset(v);if(off!=null&&off<=32765){this.emit(off===0?`    MOV [A3],${lowReg}`:`    MOV [A3+${off}],${lowReg}`,`    MOV [A3+${off+2}],${highReg}`);this.stats.stackRelativeStores=(this.stats.stackRelativeStores||0)+2;return;}this.addrOfStorage(v,addrReg);this.emit(`    MOV [${addrReg}],${lowReg}`,`    MOV [${addrReg}+2],${highReg}`);}
    emitAddUnsigned16ToAddr(areg,reg,tmp='R2',thr='R3'){
      const low=this.label('addr_u16_low'),done=this.label('addr_u16_done');this.emit(`    MOV ${tmp},${reg}`,`    MOV ${thr},#0x8000`,`    LT ${tmp},${thr}`,`    JZ ${tmp},${low}`,`    ADD ${areg},${reg}`,`    JMP ${done}`,`${low}:`,`    ADD ${reg},#-32768`,`    ADD ${areg},#16384`,`    ADD ${areg},#16384`,`    ADD ${areg},${reg}`,`${done}:`);
    }
    loadString(tok,areg,node){
      if(tok.quoted){const l=this.stringLiteral(tok.value);this.emit(`    LEA ${areg},${l}`);return;}
      const n=ident(tok.value,'text');if(this.consts.has(n)){const c=this.consts.get(n);if(c.type!=='STR')throw new Error(`line ${node.line}: ${n} is not STR`);const l=this.stringLiteral(c.value);this.emit(`    LEA ${areg},${l}`);return;}
      const ar=this.arrayByName(n);if(ar){if(ar.type!=='BYTE')throw new Error(`line ${node.line}: ${n} is not a BYTE text buffer`);this.addrOfStorage(ar,areg);return;}
      const v=this.varInfo(n,node);if(v.type==='U32'){this.loadU32(tok,areg,node);return;}if(v.type!=='STR')throw new Error(`line ${node.line}: ${v.name} is not STR/U32/BYTE-array text`);const tmp=areg==='A0'?'A1':'A0';this.addrOfStorage(v,tmp);this.emit(`    MOV ${areg},[${tmp}]`);
    }
    loadTextAddress(tok,areg,node){this.loadString(tok,areg,node);}
    emitLoadByte(areg,outReg='R0',scratch='R1'){if(outReg===scratch)throw new Error('internal byte load register conflict');this.emit(`    MOV ${outReg},[${areg}]`,`    MOV ${scratch},#0x00FF`,`    NAND ${outReg},${scratch}`,`    NAND ${outReg},${outReg}`);}
    emitStoreByte(areg,valueReg='R0',scratch1='R1',scratch2='R2'){if(new Set([valueReg,scratch1,scratch2]).size!==3)throw new Error('internal byte store register conflict');this.emit(`    MOV ${scratch1},[${areg}]`,`    MOV ${scratch2},#0xFF00`,`    NAND ${scratch1},${scratch2}`,`    NAND ${scratch1},${scratch1}`,`    NAND ${scratch1},${scratch1}`,`    NAND ${valueReg},${valueReg}`,`    NAND ${scratch1},${valueReg}`,`    MOV [${areg}],${scratch1}`,`    NAND ${valueReg},${valueReg}`);}
    storeString(name,areg,node){const v=this.varInfo(name,node);if(v.type!=='STR')throw new Error(`line ${node.line}: ${v.name} is not writable STR`);const tmp=areg==='A0'?'A1':'A0';this.addrOfStorage(v,tmp);this.emit(`    MOV [${tmp}],${areg}`);}
    loadAddress(tok,areg,node){
      if(tok.quoted)throw new Error(`line ${node.line}: expected address`);const n=ident(tok.value,'address'),ar=this.arrayByName(n);if(ar){this.addrOfStorage(ar,areg);return;}const v=this.symbolInfo(n,node);if(v.kind==='const'){if(v.type!=='U32')throw new Error(`line ${node.line}: ${n} is not an address/U32`);this.emit(`    MOV ${areg},#${v.value}`);return;}if(v.type!=='U32')throw new Error(`line ${node.line}: ${n} is not an address/U32`);this.loadU32(tok,areg,node);
    }
    arrayByName(name){name=String(name).toUpperCase();for(let s=this.currentScope;s;s=s.parent)if(s.arrays?.has(name))return s.arrays.get(name);return this.arrays.get(name)||null;}
    arrayFromToken(tok){if(!tok||tok.quoted)return null;return this.arrayByName(tok.value);}
    arrayElemSize(array){return array.type==='BYTE'?1:array.type==='U32'?4:2;}
    arrayIndexLiteral(array,tok,node){const idx=this.literalU16(tok,node);if(idx==null)return null;if(idx>=array.count)throw new Error(`line ${node.line}: array index ${idx} out of range for ${array.name}[${array.count}]`);if(idx>32767)throw new Error(`line ${node.line}: array index ${idx} exceeds current R4A32 indexed-address range`);return idx;}
    loadArrayElementAddress(array,indexTok,areg,node,indexReg='R0'){
      const idx=this.arrayIndexLiteral(array,indexTok,node),size=this.arrayElemSize(array);this.addrOfStorage(array,areg);
      if(idx!=null){if(idx===0)return;const off=idx*size;if(off<=32767){this.emit(`    ADD ${areg},#${off}`);return;}this.emit(`    MOV ${indexReg},#${idx}`);for(let k=0;k<size;k++)this.emit(`    ADD ${areg},${indexReg}`);return;}
      if(indexTok.quoted)throw new Error(`line ${node.line}: array index must be U16/BYTE`);const t=this.valueType(indexTok,node);if(t!=='U16'&&t!=='BYTE')throw new Error(`line ${node.line}: array index must be U16/BYTE`);if(array.count>32768)throw new Error(`line ${node.line}: dynamic indexing of ${array.name} requires at most 32768 elements`);this.loadU16(indexTok,indexReg,node,areg==='A0'?'A1':'A0');for(let k=0;k<size;k++)this.emit(`    ADD ${areg},${indexReg}`);
    }
    staticMemOffset(baseTok,indexTok,node){const a=this.arrayFromToken(baseTok);if(a){const idx=this.arrayIndexLiteral(a,indexTok,node);if(idx==null)return null;const off=idx*this.arrayElemSize(a);return off<=32767?off:null;}try{return this.signed16(indexTok,node);}catch(_){return null;}}
    typeCompatible(expected,tok,node){
      if(expected==='BYTE'){const lit=this.literalByte(tok,node);if(lit!=null)return true;return !tok.quoted&&this.valueType(tok,node)==='BYTE';}
      if(expected==='U16'){const lit=this.literalU16(tok,node);if(lit!=null)return true;const t=this.valueType(tok,node);return t==='U16'||t==='BYTE';}
      if(expected==='S16'){const lit=this.literalS16(tok,node);if(lit!=null)return true;const t=this.valueType(tok,node);return t==='S16'||t==='BYTE';}
      if(expected==='U32'){if(this.literalU32(tok,node)!=null)return true;return !tok.quoted&&this.valueType(tok,node)==='U32';}
      if(expected==='STR'){return this.valueType(tok,node)==='STR';}
      return false;
    }
    loadTyped(tok,type,node,rreg='R3',areg='A0'){
      if(type==='BYTE')this.loadByte(tok,rreg,node,areg==='A0'?'A1':'A0');
      else if(type==='U16')this.loadU16(tok,rreg,node,areg==='A0'?'A1':'A0');
      else if(type==='S16')this.loadS16(tok,rreg,node,areg==='A0'?'A1':'A0');
      else if(type==='U32')this.loadU32(tok,areg,node);
      else if(type==='STR')this.loadString(tok,areg,node);
      else throw new Error(`line ${node.line}: unsupported value type ${type}`);
    }
    storeTyped(name,type,node,rreg='R0',areg='A0'){
      const d=this.varInfo(name,node);if(type==='BYTE'||type==='U16'){if(d.type!==type&&!(type==='BYTE'&&d.type==='U16'))throw new Error(`line ${node.line}: return ${type} cannot be stored in ${d.type}`);this.storeU16(d.name,rreg,node,'A1');return;}
      if(type==='S16'){if(d.type!=='S16')throw new Error(`line ${node.line}: return S16 requires S16 destination`);this.storeS16(d.name,rreg,node,'A1');return;}
      if(type==='U32'){if(d.type!=='U32')throw new Error(`line ${node.line}: return U32 requires U32 destination`);this.storeU32(d.name,areg,node);return;}
      if(type==='STR'){if(d.type!=='STR')throw new Error(`line ${node.line}: return STR requires STR destination`);this.storeString(d.name,areg,node);return;}
      throw new Error(`line ${node.line}: unsupported return type ${type}`);
    }
    stringLiteral(text){text=String(text);if(this.stringMap.has(text))return this.stringMap.get(text);const label=`${this.symbolPrefix}_str_${this.strings.length}`;this.strings.push({label,text});this.stringMap.set(text,label);return label;}
    directAbi(service,setup=[]){const after=this.label('abi_after');this.emit(...setup,`    MOV A1,#${service}`,`    LEA A2,${after}`,'    JMP A1',`${after}:`);this.stats.directAbiCalls++;}
    resolveCondition(tokens,node){const r=this.registry.resolveTokens(tokens,node.line);if(!r.def.condition)throw new Error(`line ${node.line}: ${r.ns} ${r.op} is not a condition operation`);return r;}
    emitFalseBranch(tokens,node,falseLabel){const r=this.resolveCondition(tokens,node);this.useCompiler(r.ns);this.stats.conditions++;const cn={...node,ns:r.ns,op:r.op,args:r.args,def:r.def};if(r.def.compileFalseBranch){r.def.compileFalseBranch(this,cn,falseLabel);this.stats.branchFusions++;return;}r.def.compileCondition(this,cn);this.emit(`    JZ R0,${falseLabel}`);}
    compileNode(node){this.useCompiler(node.ns);this.stats.sourceOperations++;if(node.def.block)this.stats.blocks++;const scope=this.scopeFor(node);if(scope)this.enterScope(scope);try{if(node.def.compile)node.def.compile(this,node);else throw new Error(`line ${node.line}: ${node.ns} ${node.op} has no compiler`);}finally{if(scope)this.leaveScope();}}
    sameBare(a,b){return !!a&&!!b&&!a.quoted&&!b.quoted&&String(a.value).toUpperCase()===String(b.value).toUpperCase();}
    noteFused(nodes){for(const n of nodes){this.useCompiler(n.ns);this.stats.sourceOperations++;if(n.def?.block)this.stats.blocks++;}this.stats.localFusions=(this.stats.localFusions||0)+1;}
    nodeReferences(node,name){name=String(name).toUpperCase();for(const a of node.args||[]){if(!a.quoted&&String(a.value).toUpperCase()===name)return true;}for(const c of node.children||[])if(this.nodeReferences(c,name))return true;return false;}
    freeLoopReg(){for(const r of ['R2','R3'])if(!this.loopRegStack.includes(r))return r;return null;}
    writtenSymbol(node,name){name=String(name).toUpperCase();if(node.ns==='FUNC'&&node.op==='CALL')return true;if(node.ns==='ASM')return true;if((node.ns==='DATA'&&node.op==='SET')||(node.ns==='MATH'&&['ADD','SUB','MUL','DIV','MOD'].includes(node.op))||(node.ns==='MEM'&&node.op==='LOAD')){if(node.args[0]&&!node.args[0].quoted&&String(node.args[0].value).toUpperCase()===name)return true;}for(const c of node.children||[])if(this.writtenSymbol(c,name))return true;return false;}
    complementKey(args,node){let r;try{r=this.resolveCondition(args,node);}catch(_){return null;}if(r.ns!=='CMP')return null;const op=r.op,a=r.args[0],b=r.args[1];
      if(op==='NZ'&&r.args.length===1&&!a.quoted)return {kind:'ZERO',name:ident(a.value),sense:'NZ',symbols:[ident(a.value)]};
      if((op==='EQ'||op==='NE')&&r.args.length===2){const z0=this.tryLiteralU16(a,node),z1=this.tryLiteralU16(b,node);if(z0===0&&!b.quoted)return {kind:'ZERO',name:ident(b.value),sense:op==='EQ'?'Z':'NZ',symbols:[ident(b.value)]};if(z1===0&&!a.quoted)return {kind:'ZERO',name:ident(a.value),sense:op==='EQ'?'Z':'NZ',symbols:[ident(a.value)]};if(!a.quoted&&!b.quoted&&/^[A-Za-z_][A-Za-z0-9_]*$/.test(a.value)&&/^[A-Za-z_][A-Za-z0-9_]*$/.test(b.value))return {kind:'PAIR',a:ident(a.value),b:ident(b.value),sense:op,symbols:[ident(a.value),ident(b.value)]};}
      return null;}
    areComplements(a,b){if(!a||!b||a.kind!==b.kind)return false;if(a.kind==='ZERO')return a.name===b.name&&a.sense!==b.sense;if(a.kind==='PAIR')return a.a===b.a&&a.b===b.b&&((a.sense==='EQ'&&b.sense==='NE')||(a.sense==='NE'&&b.sense==='EQ'));return false;}
    tryCompileComplementaryIf(nodes,i){const a=nodes[i],b=nodes[i+1];if(!(a&&b&&a.ns==='FLOW'&&a.op==='IF'&&b.ns==='FLOW'&&b.op==='IF'))return 0;const ka=this.complementKey(a.args,a),kb=this.complementKey(b.args,b);if(!this.areComplements(ka,kb))return 0;for(const sym of ka.symbols)for(const c of a.children||[])if(this.writtenSymbol(c,sym))return 0;
      this.noteFused([a,b]);this.useCompiler('CMP');this.stats.conditions+=2;this.stats.complementFusions=(this.stats.complementFusions||0)+1;const els=this.label('if_else'),end=this.label('if_pair_end');this.emitFalseBranch(a.args,a,els);this.compileChildren(a.children);this.emit(`    JMP ${end}`,`${els}:`);this.compileChildren(b.children);this.emit(`${end}:`);return 2;}
    tryCompileCountedLoop(nodes,i){
      const init=nodes[i],w=nodes[i+1];if(!(init&&w&&init.ns==='DATA'&&init.op==='SET'&&w.ns==='FLOW'&&w.op==='WHILE'))return 0;
      if(init.args.length!==2||init.args[0].quoted)return 0;const v=ident(init.args[0].value,'loop variable'),iv=this.tryLiteralU16(init.args[1],init);if(iv==null)return 0;
      let cond;try{cond=this.resolveCondition(w.args,w);}catch(_){return 0;}if(cond.ns!=='CMP'||cond.op!=='LT'||cond.args.length!==2||!this.sameBare(cond.args[0],init.args[0]))return 0;
      const limit=cond.args[1];const kids=w.children||[];if(!kids.length)return 0;const inc=kids[kids.length-1];if(!(inc.ns==='MATH'&&inc.op==='ADD'&&inc.args.length===2&&this.sameBare(inc.args[0],init.args[0])))return 0;
      const step=this.tryLiteralU16(inc.args[1],inc);if(step==null||step===0||step>32767)return 0;
      for(const k of kids.slice(0,-1))if(this.nodeReferences(k,v))return 0;
      if(subtreeClobbersLink(w))return 0;const reg=this.freeLoopReg();if(!reg)return 0;
      const d=this.varInfo(v,init);if(d.type!=='U16')return 0;
      this.noteFused([init,w,inc]);this.useCompiler('CMP');this.stats.conditions++;this.stats.branchFusions++;this.stats.countedLoops=(this.stats.countedLoops||0)+1;
      const start=this.label('count_begin'),end=this.label('count_end');this.emit(`    MOV ${reg},#${iv}`,`${start}:`,`    MOV R0,${reg}`);this.loadU16(limit,'R1',w,'A0');this.emit('    LT R0,R1',`    JZ R0,${end}`);
      this.storeU16(v,reg,init,'A0');this.loopRegStack.push(reg);this.compileChildren(kids.slice(0,-1));this.loopRegStack.pop();this.loadU16({value:v,quoted:false},reg,init,'A0');this.emit(`    ADD ${reg},#${step}`,`    JMP ${start}`,`${end}:`);this.storeU16(v,reg,init,'A0');return 2;
    }
    tryCompileAt(nodes,i){
      const n=nodes[i];
      // Generic reduction fusion:
      // DATA SET ACC 0; (MEM LOAD TMP BASE OFF; MATH ADD ACC TMP)+
      // Keep ACC in R0 and the base address in A0, preserving the visible final
      // values of both ACC and TMP at the end of the fused run.
      if(n?.ns==='DATA'&&n.op==='SET'&&n.args.length===2&&!n.args[0].quoted&&this.tryLiteralU16(n.args[1],n)===0){
        const acc=ident(n.args[0].value,'accumulator'); let j=i+1,groups=[];let tmp=null,base=null;
        while(j+1<nodes.length){const a=nodes[j],b=nodes[j+1];
          if(!(a.ns==='MEM'&&a.op==='LOAD'&&b.ns==='MATH'&&b.op==='ADD'))break;
          if(a.args.length!==3||b.args.length!==2||a.args[0].quoted||b.args[0].quoted)break;
          const t=ident(a.args[0].value,'temporary'),d=ident(b.args[0].value,'accumulator');
          if(d!==acc||!this.sameBare(b.args[1],a.args[0])||t===acc)break;
          const bs=!a.args[1].quoted?ident(a.args[1].value,'address'):null;if(!bs)break;const ba=this.arrayFromToken(a.args[1]);if(ba&&ba.type!=='U16')break;
          if(this.staticMemOffset(a.args[1],a.args[2],a)==null)break;
          if(tmp===null){tmp=t;base=bs;}else if(tmp!==t||base!==bs)break;
          const dv=this.varInfo(acc,n),tv=this.varInfo(tmp,a);if(dv.type!=='U16'||tv.type!=='U16')break;
          groups.push({load:a,add:b});j+=2;
        }
        if(groups.length>=2){
          this.noteFused([n,...groups.flatMap(g=>[g.load,g.add])]);
          this.emit('    MOV R0,#0');
          this.loadAddress(groups[0].load.args[1],'A0',groups[0].load);
          for(const g of groups){const off=this.staticMemOffset(g.load.args[1],g.load.args[2],g.load);this.emit(off===0?'    MOV R1,[A0]':`    MOV R1,[A0${off>=0?'+':''}${off}]`,'    ADD R0,R1');}
          this.storeU16(acc,'R0',n,'A1');
          this.storeU16(tmp,'R1',groups[groups.length-1].load,'A1');
          return j-i;
        }
      }
      // Consecutive stores to the same base and from the same value: materialize
      // base/value only once. This is useful for table initialization in general.
      if(n?.ns==='MEM'&&n.op==='STORE'&&n.args.length===3){
        const storeArray=this.arrayFromToken(n.args[0]);if(storeArray&&storeArray.type!=='U16')return 0;let j=i+1,run=[n];while(j<nodes.length){const x=nodes[j];if(!(x.ns==='MEM'&&x.op==='STORE'&&x.args.length===3&&this.sameBare(x.args[0],n.args[0])&&((x.args[2].quoted===n.args[2].quoted)&&String(x.args[2].value).toUpperCase()===String(n.args[2].value).toUpperCase())))break;if(this.staticMemOffset(x.args[0],x.args[1],x)==null)break;run.push(x);j++;}
        if(run.length>=2){const firstOff=this.staticMemOffset(n.args[0],n.args[1],n);if(firstOff!=null){this.noteFused(run);this.loadAddress(n.args[0],'A0',n);this.loadU16(n.args[2],'R0',n,'A1');for(const x of run){const off=this.staticMemOffset(x.args[0],x.args[1],x);this.emit(off===0?'    MOV [A0],R0':`    MOV [A0${off>=0?'+':''}${off}],R0`);}return run.length;}}
      }
      // U32/address SET immediately followed by an immediate ADD to the same
      // destination: avoid storing and reloading the intermediate pointer.
      if(n?.ns==='DATA'&&n.op==='SET'&&i+1<nodes.length){const b=nodes[i+1];if(b.ns==='MATH'&&b.op==='ADD'&&n.args.length===2&&b.args.length===2&&!n.args[0].quoted&&!b.args[0].quoted&&ident(n.args[0].value)===ident(b.args[0].value)){
        const d=this.varInfo(n.args[0].value,n),lit=this.tryLiteralU16(b.args[1],b);if(d.type==='U32'&&lit!=null&&lit<=32767){this.noteFused([n,b]);this.loadU32(n.args[1],'A0',n);if(lit)this.emit(`    ADD A0,#${lit}`);this.storeU32(d.name,'A0',n);return 2;}
      }}
      return 0;
    }
    compileChildren(nodes){for(let i=0;i<nodes.length;){let used=this.tryCompileComplementaryIf(nodes,i);if(!used)used=this.tryCompileCountedLoop(nodes,i);if(!used)used=this.tryCompileAt(nodes,i);if(used){i+=used;continue;}this.compileNode(nodes[i]);i++;}}
  }

  const registry=new Registry();

  registry.addLibrary({name:'DATA',version:'0.13.0',standard:true,description:'Typed data with BYTE/U16/S16/U32/STR scalars and BYTE/U16/S16/U32 arrays. VAR/ARRAY bind to the nearest allocatable compiler-library scope.',operations:[
    {name:'CONST',topLevel:true,compile(){throw new Error('internal: DATA CONST compiled after declaration pass');}},
    {name:'VAR',scopeDeclare(ctx,node,scope){const d=parseVarDecl(ctx,node,'local');allocateScoped(ctx,scope,d,node,'scalar');},compile(ctx,node){const scope=ctx.nearestAllocScope(node);if(node.args.length<1||node.args[0].quoted)throw new Error(`line ${node.line}: DATA VAR <name> <type> <initial>`);const name=ident(node.args[0].value,'local variable'),v=scope.scalars?.get(name);if(!v)throw new Error(`line ${node.line}: scoped VAR ${name} was not declared`);if(v.type==='BYTE'||v.type==='U16'){ctx.loadU16({value:String(v.init),quoted:false},'R0',node,'A0');ctx.storeU16(name,'R0',node,'A1');}else if(v.type==='S16'){ctx.loadS16({value:String(v.init),quoted:false},'R0',node,'A0');ctx.storeS16(name,'R0',node,'A1');}else if(v.type==='U32'){ctx.emit(`    MOV A0,#${v.init>>>0}`);ctx.storeU32(name,'A0',node);}else if(v.type==='STR'){ctx.emit('    MOV A0,#0');ctx.storeString(name,'A0',node);}}},
    {name:'ARRAY',scopeDeclare(ctx,node,scope){const d=parseArrayDecl(ctx,node,'local');allocateScoped(ctx,scope,d,node,'array');},compile(ctx,node){const scope=ctx.nearestAllocScope(node);if(node.args.length<1||node.args[0].quoted)throw new Error(`line ${node.line}: DATA ARRAY <name> <BYTE|U16|S16|U32> <count> [initial]`);const name=ident(node.args[0].value,'local array'),a=scope.arrays?.get(name);if(!a)throw new Error(`line ${node.line}: scoped ARRAY ${name} was not declared`);ctx.addrOfStorage(a,'A0');ctx.emit(`    MOV R1,#${a.count}`);const loop=ctx.label('local_fill'),done=ctx.label('local_fill_done');if(a.type==='BYTE'){ctx.emit(`    MOV R0,#${a.init}`,`${loop}:`,`    JZ R1,${done}`);ctx.emitStoreByte('A0','R0','R2','R3');ctx.emit('    ADD A0,#1','    ADD R1,#-1',`    JMP ${loop}`,`${done}:`);}else if(a.type==='U32'){ctx.emit(`    MOV A1,#${a.init>>>0}`,`${loop}:`,`    JZ R1,${done}`,'    MOV [A0],A1','    ADD A0,#4','    ADD R1,#-1',`    JMP ${loop}`,`${done}:`);}else{ctx.emit(`    MOV R2,#${a.init}`,`${loop}:`,`    JZ R1,${done}`,'    MOV [A0],R2','    ADD A0,#2','    ADD R1,#-1',`    JMP ${loop}`,`${done}:`);}}},
    {name:'SET',compile(ctx,node){
      if(!ctx.currentFunction)throw new Error(`line ${node.line}: DATA SET must be inside a function`);if(node.args.length!==2||node.args[0].quoted)throw new Error(`line ${node.line}: DATA SET <dest> <value>`);
      const d=ctx.varInfo(node.args[0].value,node);if(!node.args[1].quoted&&/^[A-Za-z_][A-Za-z0-9_]*$/.test(node.args[1].value)&&ident(node.args[1].value,'value')===d.name)return;
      if(d.type==='BYTE'){if(!ctx.typeCompatible('BYTE',node.args[1],node))throw new Error(`line ${node.line}: BYTE assignment requires BYTE or 0..255 literal`);ctx.loadByte(node.args[1],'R0',node,'A0');ctx.storeU16(d.name,'R0',node,'A1');return;}
      if(d.type==='U16'){ctx.loadU16(node.args[1],'R0',node,'A0');ctx.storeU16(d.name,'R0',node,'A1');return;}
      if(d.type==='S16'){if(!ctx.typeCompatible('S16',node.args[1],node))throw new Error(`line ${node.line}: S16 assignment requires S16/BYTE or signed literal`);ctx.loadS16(node.args[1],'R0',node,'A0');ctx.storeS16(d.name,'R0',node,'A1');return;}
      if(d.type==='U32'){ctx.loadU32(node.args[1],'A0',node);ctx.storeU32(d.name,'A0',node);return;}
      if(d.type==='STR'){ctx.loadString(node.args[1],'A0',node);ctx.storeString(d.name,'A0',node);return;}
      throw new Error(`line ${node.line}: unsupported DATA SET type ${d.type}`);
    }}
  ]});

  registry.addLibrary({name:'MATH',version:'0.13.0',standard:true,description:'Type-directed integer arithmetic. U16/S16 use 16-bit wrap semantics; U32 ADD/SUB are full-width; signed MUL/DIV/MOD reuse Base ABI unsigned primitives with sign normalization.',operations:[
    {name:'ADD',compile(ctx,node){
      if(node.args.length!==2||node.args[0].quoted)throw new Error(`line ${node.line}: MATH ADD <dest> <value>`);const d=ctx.varInfo(node.args[0].value,node);
      if(d.type==='U16'){ctx.addrOfStorage(d,'A0');ctx.emit('    MOV R0,[A0]');const lit=ctx.literalU16(node.args[1],node);if(lit!=null)ctx.emit(`    ADD R0,#${lit}`);else{ctx.loadU16(node.args[1],'R1',node,'A1');ctx.emit('    ADD R0,R1');}ctx.emit('    MOV [A0],R0');return;}
      if(d.type==='S16'){ctx.addrOfStorage(d,'A0');ctx.emit('    MOV R0,[A0]');const lit=ctx.literalS16(node.args[1],node);if(lit!=null)ctx.emit(`    ADD R0,#${lit}`);else{ctx.loadS16(node.args[1],'R1',node,'A1');ctx.emit('    ADD R0,R1');}ctx.emit('    MOV [A0],R0');return;}
      if(d.type==='U32'){
        const slit=ctx.literalS16(node.args[1],node),t=ctx.valueType(node.args[1],node);
        if(slit!=null||t==='S16'||t==='BYTE'||t==='U16'){
          if(slit==null){if(t==='S16'||t==='BYTE')ctx.loadS16(node.args[1],'R1',node,'A0');else ctx.loadU16(node.args[1],'R1',node,'A0');}
          ctx.addrOfStorage(d,'A1');ctx.emit('    MOV A0,[A1]');
          if(slit!=null){if(slit)ctx.emit(`    ADD A0,#${slit}`);}else if(t==='S16'||t==='BYTE')ctx.emit('    ADD A0,R1');else ctx.emitAddUnsigned16ToAddr('A0','R1','R2');ctx.emit('    MOV [A1],A0');return;
        }
        if(t!=='U32')throw new Error(`line ${node.line}: U32 ADD requires U32/U16/S16/BYTE-compatible operand`);
        ctx.addrOfStorage(d,'A0');ctx.emit('    ADD A3,#-4');ctx.stackBias+=4;ctx.loadU32Words(node.args[1],'R1','R2',node,'A1');ctx.emit('    MOV [A3],R2','    MOV R0,[A0]','    MOV R2,R0','    ADD R0,R1','    MOV R3,R0','    LT R3,R2','    MOV R2,[A0+2]','    MOV R1,[A3]','    ADD R2,R1','    ADD R2,R3','    MOV [A0],R0','    MOV [A0+2],R2','    ADD A3,#4');ctx.stackBias-=4;return;
      }
      throw new Error(`line ${node.line}: MATH ADD destination must be U16, S16 or U32`);
    }},
    {name:'SUB',compile(ctx,node){
      if(node.args.length!==2||node.args[0].quoted)throw new Error(`line ${node.line}: MATH SUB <dest> <value>`);const d=ctx.varInfo(node.args[0].value,node);
      if(d.type==='U16'){ctx.addrOfStorage(d,'A0');ctx.emit('    MOV R0,[A0]');const lit=ctx.literalU16(node.args[1],node);if(lit!=null&&lit<=32768){if(lit)ctx.emit(`    ADD R0,#${-lit}`);}else{ctx.loadU16(node.args[1],'R1',node,'A1');ctx.emit('    SUB R0,R1');}ctx.emit('    MOV [A0],R0');return;}
      if(d.type==='S16'){ctx.addrOfStorage(d,'A0');ctx.emit('    MOV R0,[A0]');const lit=ctx.literalS16(node.args[1],node);if(lit!=null&&lit!==-32768)ctx.emit(`    ADD R0,#${-lit}`);else{ctx.loadS16(node.args[1],'R1',node,'A1');ctx.emit('    SUB R0,R1');}ctx.emit('    MOV [A0],R0');return;}
      if(d.type==='U32'){
        const slit=ctx.literalS16(node.args[1],node),t=ctx.valueType(node.args[1],node);
        if(slit!=null&&slit!==-32768){ctx.addrOfStorage(d,'A1');ctx.emit('    MOV A0,[A1]');if(slit)ctx.emit(`    ADD A0,#${-slit}`);ctx.emit('    MOV [A1],A0');return;}
        if(t==='S16'){ctx.loadS16(node.args[1],'R1',node,'A0');ctx.addrOfStorage(d,'A1');ctx.emit('    MOV A0,[A1]','    MOV R2,R1','    MOV R3,#0x8000','    LT R2,R3');const neg=ctx.label('u32_sub_s16_neg'),sdone=ctx.label('u32_sub_s16_done');ctx.emit(`    JZ R2,${neg}`,'    MOV R2,#0','    SUB R2,R1','    ADD A0,R2',`    JMP ${sdone}`,`${neg}:`,'    MOV R2,#0','    SUB R2,R1');ctx.emitAddUnsigned16ToAddr('A0','R2','R0','R3');ctx.emit(`${sdone}:`,'    MOV [A1],A0');return;}
        if(t==='U16'||t==='BYTE'){ctx.loadU16(node.args[1],'R1',node,'A1');ctx.addrOfStorage(d,'A0');ctx.emit('    MOV R0,[A0]','    MOV R2,R0','    MOV R3,R2','    LT R3,R1','    SUB R0,R1','    MOV R2,[A0+2]','    SUB R2,R3','    MOV [A0],R0','    MOV [A0+2],R2');return;}
        if(t!=='U32')throw new Error(`line ${node.line}: U32 SUB requires U32/U16/S16/BYTE-compatible operand`);
        ctx.addrOfStorage(d,'A0');ctx.emit('    ADD A3,#-4');ctx.stackBias+=4;
        ctx.loadU32Words(node.args[1],'R1','R2',node,'A1');ctx.emit('    MOV [A3],R2','    MOV R0,[A0]','    MOV R2,R0','    MOV R3,R2','    LT R3,R1','    SUB R0,R1','    MOV R2,[A0+2]','    MOV R1,[A3]','    SUB R2,R1','    SUB R2,R3','    MOV [A0],R0','    MOV [A0+2],R2','    ADD A3,#4');ctx.stackBias-=4;return;
      }
      throw new Error(`line ${node.line}: MATH SUB destination must be U16, S16 or U32`);
    }},
    {name:'MUL',clobbersLink:true,compile(ctx,node){if(node.args.length!==2||node.args[0].quoted)throw new Error(`line ${node.line}: MATH MUL <dest> <value>`);const d=ctx.varInfo(node.args[0].value,node);if(d.type==='U16'){const lit=ctx.tryLiteralU16(node.args[1],node);if(lit!=null){ctx.addrOfStorage(d,'A0');if(lit===0){ctx.emit('    MOV R0,#0','    MOV [A0],R0');ctx.stats.constantMulLowered=(ctx.stats.constantMulLowered||0)+1;return;}if(lit===1){ctx.stats.constantMulLowered=(ctx.stats.constantMulLowered||0)+1;return;}ctx.emit('    MOV R0,[A0]');if((lit&(lit-1))===0){let shifts=0,v=lit;while(v>1){shifts++;v>>>=1;}for(let i=0;i<shifts;i++)ctx.emit('    ADD R0,R0');ctx.emit('    MOV [A0],R0');ctx.stats.constantMulLowered=(ctx.stats.constantMulLowered||0)+1;return;}ctx.emit('    MOV R1,R0','    MOV R0,#0');let v=lit>>>0,bit=0;while(v){if(v&1)ctx.emit('    ADD R0,R1');v>>>=1;if(v)ctx.emit('    ADD R1,R1');bit++;}ctx.emit('    MOV [A0],R0');ctx.stats.constantMulLowered=(ctx.stats.constantMulLowered||0)+1;return;}ctx.loadU16(node.args[0],'R0',node,'A0');ctx.loadU16(node.args[1],'R1',node,'A1');ctx.directAbi('ABI_MUL');ctx.storeU16(d.name,'R0',node,'A0');return;}if(d.type!=='S16')throw new Error(`line ${node.line}: MUL destination must be U16/S16`);if(!ctx.typeCompatible('S16',node.args[1],node))throw new Error(`line ${node.line}: signed MUL requires S16/BYTE operand`);ctx.loadS16(node.args[0],'R0',node,'A0');ctx.loadS16(node.args[1],'R1',node,'A1');ctx.emit('    ADD A3,#-4');ctx.stackBias+=4;const l0=ctx.label('smul_l0'),l1=ctx.label('smul_l1'),n1=ctx.label('smul_n1'),after=ctx.label('smul_sign');ctx.emit('    MOV R3,#0x8000','    MOV R2,R0','    LT R2,R3',`    JZ R2,${l0}`,'    MOV R2,#0',`    JMP ${l1}`,`${l0}:`,'    MOV R2,#1','    MOV R3,#0','    SUB R3,R0','    MOV R0,R3',`${l1}:`,'    MOV [A3],R2','    MOV R3,#0x8000','    MOV R2,R1','    LT R2,R3',`    JZ R2,${n1}`,`    JMP ${after}`,`${n1}:`,'    MOV R2,[A3]','    MOV R3,#1','    SUB R3,R2','    MOV [A3],R3','    MOV R2,#0','    SUB R2,R1','    MOV R1,R2',`${after}:`);ctx.directAbi('ABI_MUL');const pos=ctx.label('smul_pos');ctx.emit('    MOV R2,[A3]',`    JZ R2,${pos}`,'    MOV R1,#0','    SUB R1,R0','    MOV R0,R1',`${pos}:`);ctx.storeS16(d.name,'R0',node,'A0');ctx.emit('    ADD A3,#4');ctx.stackBias-=4;}},
    {name:'DIV',clobbersLink:true,compile(ctx,node){compileDivMod(ctx,node,'DIV');}},
    {name:'MOD',clobbersLink:true,compile(ctx,node){compileDivMod(ctx,node,'MOD');}}
  ]});

  function compileDivMod(ctx,node,kind){
    if(node.args.length!==3||node.args[0].quoted||node.args[2].quoted)throw new Error(`line ${node.line}: MATH ${kind} <dest> <value> <status>`);const d=ctx.varInfo(node.args[0].value,node),st=ctx.varInfo(node.args[2].value,node);if(st.type!=='U16'&&st.type!=='BYTE')throw new Error(`line ${node.line}: ${kind} status must be U16/BYTE`);if(d.name===st.name)throw new Error(`line ${node.line}: ${kind} result and status destinations must differ`);
    if(d.type==='U16'){ctx.loadU16(node.args[0],'R0',node,'A0');ctx.loadU16(node.args[1],'R1',node,'A1');ctx.directAbi(kind==='DIV'?'ABI_DIV':'ABI_MOD');ctx.storeU16(d.name,'R0',node,'A0');ctx.storeU16(st.name,'R2',node,'A1');return;}
    if(d.type!=='S16'||!ctx.typeCompatible('S16',node.args[1],node))throw new Error(`line ${node.line}: ${kind} destination/operand must both be U16 or signed S16/BYTE-compatible`);
    ctx.loadS16(node.args[0],'R0',node,'A0');ctx.loadS16(node.args[1],'R1',node,'A1');ctx.emit('    ADD A3,#-4');ctx.stackBias+=4;const lhsPos=ctx.label('sdiv_lhs_pos'),lhsDone=ctx.label('sdiv_lhs_done'),rhsPos=ctx.label('sdiv_rhs_pos'),rhsDone=ctx.label('sdiv_rhs_done');ctx.emit('    MOV R3,#0x8000','    MOV R2,R0','    LT R2,R3',`    JZ R2,${lhsPos}_neg`,'    MOV R2,#0',`    JMP ${lhsDone}`,`${lhsPos}_neg:`,'    MOV R2,#1','    MOV R3,#0','    SUB R3,R0','    MOV R0,R3',`${lhsDone}:`,'    MOV [A3+2],R2','    MOV [A3],R2','    MOV R3,#0x8000','    MOV R2,R1','    LT R2,R3',`    JZ R2,${rhsPos}_neg`,`    JMP ${rhsDone}`,`${rhsPos}_neg:`,'    MOV R2,[A3]','    MOV R3,#1','    SUB R3,R2','    MOV [A3],R3','    MOV R2,#0','    SUB R2,R1','    MOV R1,R2',`${rhsDone}:`);ctx.directAbi(kind==='DIV'?'ABI_DIV':'ABI_MOD');ctx.emit('    MOV R3,R2');const signDone=ctx.label('sdiv_sign_done');ctx.emit(kind==='DIV'?'    MOV R2,[A3]':'    MOV R2,[A3+2]',`    JZ R2,${signDone}`,'    MOV R1,#0','    SUB R1,R0','    MOV R0,R1',`${signDone}:`);ctx.storeS16(d.name,'R0',node,'A0');ctx.storeU16(st.name,'R3',node,'A1');ctx.emit('    ADD A3,#4');ctx.stackBias-=4;
  }

  registry.addLibrary({name:'BIT' ,version:'0.13.0',standard:true,description:'Type-directed bit operations over BYTE/U16/S16/U32. S16 shifts are logical bit shifts; BYTE results are masked to 8 bits.',operations:[
    {name:'NAND',compile(ctx,node){compileBitBinary(ctx,node,'NAND');}},
    {name:'NOT',compile(ctx,node){compileBitUnary(ctx,node,'NOT');}},
    {name:'AND',compile(ctx,node){compileBitBinary(ctx,node,'AND');}},
    {name:'OR',compile(ctx,node){compileBitBinary(ctx,node,'OR');}},
    {name:'XOR',compile(ctx,node){compileBitBinary(ctx,node,'XOR');}},
    {name:'SHL',compile(ctx,node){compileBitUnary(ctx,node,'SHL');}},
    {name:'SHR',compile(ctx,node){compileBitUnary(ctx,node,'SHR');}}
  ]});

  function bitLoadForType(ctx,type,tok,reg,node,addrReg){if(type==='BYTE'){if(!ctx.typeCompatible('BYTE',tok,node))throw new Error(`line ${node.line}: BYTE bit operation requires BYTE operand`);ctx.loadByte(tok,reg,node,addrReg);}else if(type==='U16'){if(!ctx.typeCompatible('U16',tok,node))throw new Error(`line ${node.line}: U16 bit operation requires U16/BYTE operand`);ctx.loadU16(tok,reg,node,addrReg);}else if(type==='S16'){if(!ctx.typeCompatible('S16',tok,node))throw new Error(`line ${node.line}: S16 bit operation requires S16/BYTE operand`);ctx.loadS16(tok,reg,node,addrReg);}else throw new Error(`line ${node.line}: unsupported 16-bit bit type ${type}`);}
  function bitMaskByte(ctx,reg,scratch){ctx.emit(`    MOV ${scratch},#0x00FF`,`    NAND ${reg},${scratch}`,`    NAND ${reg},${reg}`);}
  function bit16Apply(ctx,op,a,b=null,tmp='R2'){
    if(op==='NAND')ctx.emit(`    NAND ${a},${b}`);else if(op==='AND')ctx.emit(`    NAND ${a},${b}`,`    NAND ${a},${a}`);else if(op==='OR')ctx.emit(`    NAND ${a},${a}`,`    NAND ${b},${b}`,`    NAND ${a},${b}`);else if(op==='XOR')ctx.emit(`    MOV ${tmp},${a}`,`    NAND ${tmp},${b}`,`    NAND ${a},${tmp}`,`    NAND ${b},${tmp}`,`    NAND ${a},${b}`);
  }
  function compileBitBinary(ctx,node,op){if(node.args.length!==2||node.args[0].quoted)throw new Error(`line ${node.line}: BIT ${op} <dest> <value>`);const d=ctx.varInfo(node.args[0].value,node);if(d.type==='U32'){if(!ctx.typeCompatible('U32',node.args[1],node))throw new Error(`line ${node.line}: U32 ${op} requires U32 operand`);ctx.loadU32Words(node.args[0],'R0','R1',node,'A0');ctx.loadU32Words(node.args[1],'R2','R3',node,'A1');if(op==='XOR'){ctx.emit('    ADD A3,#-4');ctx.stackBias+=4;ctx.emit('    MOV [A3],R1','    MOV [A3+2],R3');bit16Apply(ctx,'XOR','R0','R2','R1');ctx.emit('    MOV R1,[A3]','    MOV R2,[A3+2]');bit16Apply(ctx,'XOR','R1','R2','R3');ctx.emit('    ADD A3,#4');ctx.stackBias-=4;}else{bit16Apply(ctx,op,'R0','R2','R3');bit16Apply(ctx,op,'R1','R3','R2');}ctx.storeU32Words(d.name,'R0','R1',node,'A0');return;}if(!['BYTE','U16','S16'].includes(d.type))throw new Error(`line ${node.line}: ${op} destination must be BYTE/U16/S16/U32`);ctx.addrOfStorage(d,'A0');ctx.emit('    MOV R0,[A0]');bitLoadForType(ctx,d.type,node.args[1],'R1',node,'A1');bit16Apply(ctx,op,'R0','R1','R2');if(d.type==='BYTE')bitMaskByte(ctx,'R0','R2');ctx.emit('    MOV [A0],R0');}
  function compileBitUnary(ctx,node,op){if(node.args.length!==1||node.args[0].quoted)throw new Error(`line ${node.line}: BIT ${op} <dest>`);const d=ctx.varInfo(node.args[0].value,node);if(d.type==='U32'){ctx.loadU32Words(node.args[0],'R0','R1',node,'A0');if(op==='NOT')ctx.emit('    NAND R0,R0','    NAND R1,R1');else if(op==='SHL'){const no=ctx.label('u32_shl_no_carry'),done=ctx.label('u32_shl_done');ctx.emit('    MOV R2,R0','    MOV R3,#0x8000','    LT R2,R3','    ADD R0,R0','    ADD R1,R1',`    JZ R2,${no}` ,`    JMP ${done}`,`${no}:`,'    ADD R1,#1',`${done}:`);}else if(op==='SHR'){const no=ctx.label('u32_shr_no_carry'),done=ctx.label('u32_shr_done');ctx.emit('    MOV R2,R1','    SHR R1','    MOV R3,R1','    ADD R3,R3','    SUB R2,R3','    SHR R0',`    JZ R2,${no}`,'    ADD R0,#0x8000',`${no}:`);}ctx.storeU32Words(d.name,'R0','R1',node,'A0');return;}if(!['BYTE','U16','S16'].includes(d.type))throw new Error(`line ${node.line}: ${op} destination must be BYTE/U16/S16/U32`);ctx.addrOfStorage(d,'A0');ctx.emit('    MOV R0,[A0]');if(op==='NOT')ctx.emit('    NAND R0,R0');else if(op==='SHL')ctx.emit('    ADD R0,R0');else ctx.emit('    SHR R0');if(d.type==='BYTE')bitMaskByte(ctx,'R0','R1');ctx.emit('    MOV [A0],R0');}

  registry.addLibrary({name:'CMP',version:'0.13.0',standard:true,description:'Type-directed conditions. S16 uses signed ordering; U32 EQ/NE/LT/NZ operate on the full 32-bit value.',operations:[
    {name:'LT',condition:true,compileCondition(ctx,node){if(node.args.length!==2)throw new Error(`line ${node.line}: CMP LT <a> <b>`);const ta=ctx.valueType(node.args[0],node),tb=ctx.valueType(node.args[1],node);if(ta==='U32'||tb==='U32'){if(!ctx.typeCompatible('U32',node.args[0],node)||!ctx.typeCompatible('U32',node.args[1],node))throw new Error(`line ${node.line}: U32 LT requires U32-compatible operands`);ctx.loadU32Words(node.args[0],'R0','R1',node,'A0');ctx.loadU32Words(node.args[1],'R2','R3',node,'A1');const heq=ctx.label('u32_lt_heq'),done=ctx.label('u32_lt_done');ctx.emit('    MOV R2,R1','    SUB R2,R3',`    JZ R2,${heq}`,'    LT R1,R3','    MOV R0,R1',`    JMP ${done}`,`${heq}:`);ctx.loadU32Words(node.args[1],'R2','R3',node,'A1');ctx.emit('    LT R0,R2',`${done}:`);return;}const signed=ta==='S16'||tb==='S16';if(signed){if(!ctx.typeCompatible('S16',node.args[0],node)||!ctx.typeCompatible('S16',node.args[1],node))throw new Error(`line ${node.line}: signed LT requires S16/BYTE-compatible operands`);ctx.loadS16(node.args[0],'R0',node,'A0');ctx.loadS16(node.args[1],'R1',node,'A1');ctx.emit('    ADD R0,#0x8000','    ADD R1,#0x8000','    LT R0,R1');}else{ctx.loadWord16(node.args[0],'R0',node,'A0');ctx.loadWord16(node.args[1],'R1',node,'A1');ctx.emit('    LT R0,R1');}},compileFalseBranch(ctx,node,f){this.compileCondition(ctx,node);ctx.emit(`    JZ R0,${f}`);}},
    {name:'EQ',condition:true,compileCondition(ctx,node){compileEqNe(ctx,node,true);},compileFalseBranch(ctx,node,f){compileEqNeFalse(ctx,node,true,f);}},
    {name:'NE',condition:true,compileCondition(ctx,node){compileEqNe(ctx,node,false);},compileFalseBranch(ctx,node,f){compileEqNeFalse(ctx,node,false,f);}},
    {name:'NZ',condition:true,compileCondition(ctx,node){if(node.args.length!==1)throw new Error(`line ${node.line}: CMP NZ <value>`);if(ctx.valueType(node.args[0],node)==='U32'){ctx.loadU32Words(node.args[0],'R0','R1',node,'A0');ctx.emit('    NAND R0,R0','    NAND R1,R1','    NAND R0,R1');}else ctx.loadWord16(node.args[0],'R0',node,'A0');},compileFalseBranch(ctx,node,f){this.compileCondition(ctx,node);ctx.emit(`    JZ R0,${f}`);}}
  ]});

  function compileEqNe(ctx,node,wantEq){if(node.args.length!==2)throw new Error(`line ${node.line}: CMP ${wantEq?'EQ':'NE'} <a> <b>`);const ta=ctx.valueType(node.args[0],node),tb=ctx.valueType(node.args[1],node);if(ta==='U32'||tb==='U32'){if(!ctx.typeCompatible('U32',node.args[0],node)||!ctx.typeCompatible('U32',node.args[1],node))throw new Error(`line ${node.line}: U32 ${wantEq?'EQ':'NE'} requires U32-compatible operands`);ctx.loadU32Words(node.args[0],'R0','R1',node,'A0');ctx.loadU32Words(node.args[1],'R2','R3',node,'A1');ctx.emit('    SUB R0,R2','    SUB R1,R3','    NAND R0,R0','    NAND R1,R1','    NAND R0,R1');const z=ctx.label('u32_eq_zero'),done=ctx.label('u32_eq_done');ctx.emit(`    JZ R0,${z}`,`    MOV R0,#${wantEq?0:1}`,`    JMP ${done}`,`${z}:`,`    MOV R0,#${wantEq?1:0}`,`${done}:`);return;}ctx.loadWord16(node.args[0],'R0',node,'A0');ctx.loadWord16(node.args[1],'R1',node,'A1');ctx.emit('    SUB R0,R1');const z=ctx.label('eqne_zero'),done=ctx.label('eqne_done');ctx.emit(`    JZ R0,${z}`,`    MOV R0,#${wantEq?0:1}`,`    JMP ${done}`,`${z}:`,`    MOV R0,#${wantEq?1:0}`,`${done}:`);}

  function compileEqNeFalse(ctx,node,wantEq,f){
    if(node.args.length!==2)throw new Error(`line ${node.line}: CMP ${wantEq?'EQ':'NE'} <a> <b>`);const ta=ctx.valueType(node.args[0],node),tb=ctx.valueType(node.args[1],node);if(ta==='U32'||tb==='U32'){compileEqNe(ctx,node,wantEq);ctx.emit(`    JZ R0,${f}`);return;}
    if(ctx.sameBare(node.args[0],node.args[1])){if(!wantEq)ctx.emit(`    JMP ${f}`);return;}
    const a0=ctx.tryLiteralU16(node.args[0],node),a1=ctx.tryLiteralU16(node.args[1],node);if(a0!=null&&a1!=null){const truth=wantEq?(a0===a1):(a0!==a1);if(!truth)ctx.emit(`    JMP ${f}`);return;}
    let val=null;if(a1===0)val=node.args[0];else if(a0===0)val=node.args[1];if(val){ctx.loadWord16(val,'R0',node,'A0');if(wantEq){const t=ctx.label('eq_zero_true');ctx.emit(`    JZ R0,${t}`,`    JMP ${f}`,`${t}:`);}else ctx.emit(`    JZ R0,${f}`);return;}
    ctx.loadWord16(node.args[0],'R0',node,'A0');ctx.loadWord16(node.args[1],'R1',node,'A1');ctx.emit('    SUB R0,R1');if(wantEq){const t=ctx.label('eq_true');ctx.emit(`    JZ R0,${t}`,`    JMP ${f}`,`${t}:`);}else ctx.emit(`    JZ R0,${f}`);
  }

  registry.addLibrary({name:'FLOW',version:'0.9.0',standard:true,description:'General IF/ELSE/WHILE block expansion; condition semantics remain delegated.',operations:[
    {name:'IF',block:true,compile(ctx,node){if(!ctx.currentFunction)throw new Error(`line ${node.line}: FLOW IF must be inside a function`);const marks=(node.children||[]).map((x,i)=>x.ns==='FLOW'&&x.op==='ELSE'?i:-1).filter(i=>i>=0);if(marks.length>1)throw new Error(`line ${node.line}: IF contains more than one ELSE`);if(!marks.length){const end=ctx.label('if_end');ctx.emitFalseBranch(node.args,node,end);ctx.compileChildren(node.children);ctx.emit(`${end}:`);return;}const k=marks[0],m=node.children[k];if(m.args.length)throw new Error(`line ${m.line}: ELSE takes no arguments`);const els=ctx.label('if_else'),end=ctx.label('if_end');ctx.emitFalseBranch(node.args,node,els);ctx.compileChildren(node.children.slice(0,k));ctx.emit(`    JMP ${end}`,`${els}:`);ctx.compileChildren(node.children.slice(k+1));ctx.emit(`${end}:`);}},
    {name:'ELSE',compile(ctx,node){throw new Error(`line ${node.line}: ELSE is valid only directly inside IF`);}},
    {name:'WHILE',block:true,compile(ctx,node){if(!ctx.currentFunction)throw new Error(`line ${node.line}: FLOW WHILE must be inside a function`);const start=ctx.label('while_begin'),end=ctx.label('while_end');ctx.emit(`${start}:`);ctx.emitFalseBranch(node.args,node,end);ctx.compileChildren(node.children);ctx.emit(`    JMP ${start}`,`${end}:`);}}
  ]});

  registry.addLibrary({name:'MEM',version:'0.13.0',standard:true,description:'Typed BYTE/U16/S16/U32 array and raw-memory access. COPY has memmove semantics and is safe for overlapping regions. FILL infers array width/length.',operations:[
    {name:'LOAD',compile(ctx,node){
      if(node.args.length!==3||node.args[0].quoted)throw new Error(`line ${node.line}: MEM LOAD <dest> <array/index | address/byte-offset>`);const d=ctx.varInfo(node.args[0].value,node),a=ctx.arrayFromToken(node.args[1]);
      if(a){ctx.loadArrayElementAddress(a,node.args[2],'A0',node,'R1');if(a.type==='BYTE'){if(d.type!=='BYTE')throw new Error(`line ${node.line}: BYTE array LOAD requires BYTE destination`);ctx.emitLoadByte('A0','R0','R1');ctx.storeU16(d.name,'R0',node,'A1');return;}if(a.type==='U16'||a.type==='S16'){if(d.type!==a.type)throw new Error(`line ${node.line}: ${a.type} array LOAD requires ${a.type} destination`);ctx.emit('    MOV R0,[A0]');if(a.type==='S16')ctx.storeS16(d.name,'R0',node,'A1');else ctx.storeU16(d.name,'R0',node,'A1');return;}if(a.type==='U32'){if(d.type!=='U32')throw new Error(`line ${node.line}: U32 array LOAD requires U32 destination`);ctx.emit('    MOV A1,[A0]');ctx.storeU32(d.name,'A1',node);return;}}
      const off=ctx.signed16(node.args[2],node);ctx.loadAddress(node.args[1],'A0',node);if(off)ctx.emit(`    ADD A0,#${off}`);if(d.type==='BYTE'){ctx.emitLoadByte('A0','R0','R1');ctx.storeU16(d.name,'R0',node,'A1');}else if(d.type==='U16'||d.type==='S16'){ctx.emit('    MOV R0,[A0]');if(d.type==='S16')ctx.storeS16(d.name,'R0',node,'A1');else ctx.storeU16(d.name,'R0',node,'A1');}else if(d.type==='U32'){ctx.emit('    MOV A1,[A0]');ctx.storeU32(d.name,'A1',node);}else throw new Error(`line ${node.line}: raw LOAD supports BYTE/U16/S16/U32 destinations`);
    }},
    {name:'STORE',compile(ctx,node){
      if(node.args.length!==3)throw new Error(`line ${node.line}: MEM STORE <array/index | address/byte-offset> <value>`);const a=ctx.arrayFromToken(node.args[0]);
      if(a){if(a.type==='U32'){if(!ctx.typeCompatible('U32',node.args[2],node))throw new Error(`line ${node.line}: U32 array STORE requires U32 value`);ctx.loadArrayElementAddress(a,node.args[1],'A0',node,'R1');ctx.emit('    ADD A3,#-4');ctx.stackBias+=4;ctx.emit('    MOV [A3],A0');ctx.loadU32(node.args[2],'A1',node);ctx.emit('    MOV A0,[A3]','    ADD A3,#4');ctx.stackBias-=4;ctx.emit('    MOV [A0],A1');return;}ctx.loadArrayElementAddress(a,node.args[1],'A0',node,'R1');if(a.type==='BYTE'){if(!ctx.typeCompatible('BYTE',node.args[2],node))throw new Error(`line ${node.line}: BYTE array STORE requires BYTE or 0..255 literal`);ctx.loadByte(node.args[2],'R0',node,'A1');ctx.emitStoreByte('A0','R0','R1','R2');}else if(a.type==='S16'){if(!ctx.typeCompatible('S16',node.args[2],node))throw new Error(`line ${node.line}: S16 array STORE requires S16/BYTE value`);ctx.loadS16(node.args[2],'R0',node,'A1');ctx.emit('    MOV [A0],R0');}else{ctx.loadU16(node.args[2],'R0',node,'A1');ctx.emit('    MOV [A0],R0');}return;}
      const off=ctx.signed16(node.args[1],node),t=ctx.valueType(node.args[2],node);if(t==='U32'){ctx.loadAddress(node.args[0],'A0',node);if(off)ctx.emit(`    ADD A0,#${off}`);ctx.emit('    ADD A3,#-4');ctx.stackBias+=4;ctx.emit('    MOV [A3],A0');ctx.loadU32(node.args[2],'A1',node);ctx.emit('    MOV A0,[A3]','    ADD A3,#4');ctx.stackBias-=4;ctx.emit('    MOV [A0],A1');}else{ctx.loadAddress(node.args[0],'A0',node);if(off)ctx.emit(`    ADD A0,#${off}`);if(t==='S16')ctx.loadS16(node.args[2],'R0',node,'A1');else if(t==='BYTE')ctx.loadByte(node.args[2],'R0',node,'A1');else ctx.loadU16(node.args[2],'R0',node,'A1');if(t==='BYTE')ctx.emitStoreByte('A0','R0','R1','R2');else ctx.emit('    MOV [A0],R0');}
    }},
    {name:'COPY',clobbersLink(node){return node.args.length===3;},compile(ctx,node){
      if(node.args.length!==2&&node.args.length!==3)throw new Error(`line ${node.line}: MEM COPY <dest-array> <source-array> | <dest-address> <source-address> <byte-count>`);let countTok=null,staticArrays=false;if(node.args.length===2){const da=ctx.arrayFromToken(node.args[0]),sa=ctx.arrayFromToken(node.args[1]);if(!da||!sa)throw new Error(`line ${node.line}: two-argument COPY requires ARRAY operands`);const db=da.count*ctx.arrayElemSize(da),sb=sa.count*ctx.arrayElemSize(sa);if(db<sb)throw new Error(`line ${node.line}: COPY destination ${da.name} is smaller than source ${sa.name}`);if(da.name===sa.name)return;countTok={value:String(sb),quoted:false};staticArrays=true;}else countTok=node.args[2];
      if(staticArrays){ctx.loadU16(countTok,'R3',node,'A0');ctx.loadAddress(node.args[0],'A0',node);ctx.loadAddress(node.args[1],'A1',node);const loop=ctx.label('copy_static'),done=ctx.label('copy_static_done');ctx.emit(`${loop}:`,`    JZ R3,${done}`);ctx.emitLoadByte('A1','R0','R1');ctx.emitStoreByte('A0','R0','R1','R2');ctx.emit('    ADD A0,#1','    ADD A1,#1','    ADD R3,#-1',`    JMP ${loop}`,`${done}:`);return;}
      ctx.loadU16(countTok,'R3',node,'A0');const empty=ctx.label('copy_empty'),cmpDone=ctx.label('copy_cmp_done'),forward=ctx.label('copy_forward'),back=ctx.label('copy_back'),floop=ctx.label('copy_floop'),bloop=ctx.label('copy_bloop'),done=ctx.label('copy_done');ctx.emit(`    JZ R3,${empty}`,'    ADD A3,#-8');ctx.stackBias+=8;ctx.loadAddress(node.args[0],'A0',node);ctx.emit('    MOV [A3],A0');ctx.loadAddress(node.args[1],'A1',node);ctx.emit('    MOV A2,A3','    ADD A2,#4','    MOV [A2],A1','    MOV A0,[A3]','    MOV A2,A3','    ADD A2,#4','    MOV A1,[A2]','    MOV R0,[A3+2]','    MOV R1,[A3+6]','    MOV R2,R0','    SUB R2,R1',`    JZ R2,${cmpDone}_low`,'    LT R0,R1','    MOV R2,R0',`    JMP ${cmpDone}`,`${cmpDone}_low:`,'    MOV R0,[A3]','    MOV R1,[A3+4]','    LT R0,R1','    MOV R2,R0',`${cmpDone}:`,'    ADD A3,#8');ctx.stackBias-=8;ctx.emit(`    JZ R2,${back}`,`${forward}:`,`${floop}:`);ctx.emitLoadByte('A1','R0','R1');ctx.emitStoreByte('A0','R0','R1','R2');ctx.emit('    ADD A0,#1','    ADD A1,#1','    ADD R3,#-1',`    JZ R3,${done}`,`    JMP ${floop}`,`${back}:`,'    MOV R2,R3','    ADD R2,#-1');ctx.emitAddUnsigned16ToAddr('A0','R2','R0','R1');ctx.emit('    MOV R2,R3','    ADD R2,#-1');ctx.emitAddUnsigned16ToAddr('A1','R2','R0','R1');ctx.emit(`${bloop}:`);ctx.emitLoadByte('A1','R0','R1');ctx.emitStoreByte('A0','R0','R1','R2');ctx.emit('    ADD R3,#-1',`    JZ R3,${done}`,'    ADD A0,#-1','    ADD A1,#-1',`    JMP ${bloop}`,`${empty}:`,`${done}:`);
    }},
    {name:'FILL',compile(ctx,node){
      if(node.args.length!==2&&node.args.length!==3)throw new Error(`line ${node.line}: MEM FILL <array> <value> | <address> <word-count> <value>`);const a=ctx.arrayFromToken(node.args[0]);let countTok,valueTok;if(node.args.length===2){if(!a)throw new Error(`line ${node.line}: two-argument FILL requires an ARRAY`);countTok={value:String(a.count),quoted:false};valueTok=node.args[1];}else{countTok=node.args[1];valueTok=node.args[2];}const loop=ctx.label('mem_fill'),done=ctx.label('mem_fill_done');
      if(a&&a.type==='U32'){ctx.loadU16(countTok,'R1',node,'A0');ctx.loadU32(valueTok,'A1',node);ctx.loadAddress(node.args[0],'A0',node);ctx.emit(`${loop}:`,`    JZ R1,${done}`,'    MOV [A0],A1','    ADD A0,#4','    ADD R1,#-1',`    JMP ${loop}`,`${done}:`);return;}
      ctx.loadAddress(node.args[0],'A0',node);ctx.loadU16(countTok,'R1',node,'A1');if(a&&a.type==='BYTE'){ctx.loadByte(valueTok,'R0',node,'A1');ctx.emit(`${loop}:`,`    JZ R1,${done}`);ctx.emitStoreByte('A0','R0','R2','R3');ctx.emit('    ADD A0,#1','    ADD R1,#-1',`    JMP ${loop}`,`${done}:`);}else{if(a&&a.type==='S16')ctx.loadS16(valueTok,'R2',node,'A1');else ctx.loadU16(valueTok,'R2',node,'A1');ctx.emit(`${loop}:`,`    JZ R1,${done}`,'    MOV [A0],R2','    ADD A0,#2','    ADD R1,#-1',`    JMP ${loop}`,`${done}:`);}
    }}
  ]});

  registry.addLibrary({name:'SEQ',version:'0.2.0',standard:true,description:'General sequence algorithms over BYTE/U16/S16 arrays or explicit 16-bit address/count ranges. U32 arrays remain available through MEM operations; FIND returns the sequence length when no match exists.',operations:[
    {name:'SUM',compile(ctx,node){
      if(node.args.length!==2&&node.args.length!==3)throw new Error(`line ${node.line}: SEQ SUM <dest> <array> | <dest> <address> <word-count>`);if(node.args[0].quoted)throw new Error(`line ${node.line}: SUM destination must be U16`);const d=ctx.varInfo(node.args[0].value,node);const a=ctx.arrayFromToken(node.args[1]);if(a&&a.type==='U32')throw new Error(`line ${node.line}: SUM over U32 arrays is not part of SEQ 0.13; use explicit U32 arithmetic`);if(a&&a.type==='S16'){if(d.type!=='S16')throw new Error(`line ${node.line}: S16 SUM destination must be S16`);}else if(d.type!=='U16')throw new Error(`line ${node.line}: SUM destination must be U16`);let countTok;if(node.args.length===2){if(!a)throw new Error(`line ${node.line}: two-argument SUM requires an ARRAY`);countTok={value:String(a.count),quoted:false};}else countTok=node.args[2];ctx.loadAddress(node.args[1],'A0',node);ctx.loadU16(countTok,'R1',node,'A1');ctx.emit('    MOV R0,#0');const loop=ctx.label('seq_sum'),done=ctx.label('seq_sum_done');ctx.emit(`${loop}:`,`    JZ R1,${done}`);if(a&&a.type==='BYTE'){ctx.emitLoadByte('A0','R2','R3');ctx.emit('    ADD R0,R2','    ADD A0,#1');}else ctx.emit('    MOV R2,[A0]','    ADD R0,R2','    ADD A0,#2');ctx.emit('    ADD R1,#-1',`    JMP ${loop}`,`${done}:`);if(a&&a.type==='S16')ctx.storeS16(d.name,'R0',node,'A1');else ctx.storeU16(d.name,'R0',node,'A1');
    }},
    {name:'COUNT',compile(ctx,node){
      if(node.args.length!==3&&node.args.length!==4)throw new Error(`line ${node.line}: SEQ COUNT <dest> <array> <value> | <dest> <address> <word-count> <value>`);if(node.args[0].quoted)throw new Error(`line ${node.line}: COUNT destination must be U16`);const d=ctx.varInfo(node.args[0].value,node);if(d.type!=='U16')throw new Error(`line ${node.line}: COUNT destination must be U16`);const a=ctx.arrayFromToken(node.args[1]);if(a&&a.type==='U32')throw new Error(`line ${node.line}: COUNT over U32 arrays is not part of SEQ 0.13`);let countTok,valueTok;if(node.args.length===3){if(!a)throw new Error(`line ${node.line}: three-argument COUNT requires an ARRAY`);countTok={value:String(a.count),quoted:false};valueTok=node.args[2];}else{countTok=node.args[2];valueTok=node.args[3];}ctx.loadAddress(node.args[1],'A0',node);ctx.loadU16(countTok,'R1',node,'A1');if(a&&a.type==='BYTE')ctx.loadByte(valueTok,'R2',node,'A1');else if(a&&a.type==='S16')ctx.loadS16(valueTok,'R2',node,'A1');else ctx.loadU16(valueTok,'R2',node,'A1');ctx.emit('    MOV R0,#0');const loop=ctx.label('seq_count'),skip=ctx.label('seq_count_skip'),done=ctx.label('seq_count_done');ctx.emit(`${loop}:`,`    JZ R1,${done}`);if(a&&a.type==='BYTE')ctx.emitLoadByte('A0','R3','R2');else ctx.emit('    MOV R3,[A0]');/* reload comparison value if BYTE because byte load uses R2 scratch */if(a&&a.type==='BYTE')ctx.loadByte(valueTok,'R2',node,'A1');ctx.emit('    SUB R3,R2',`    JZ R3,${skip}_hit`,`    JMP ${skip}`,`${skip}_hit:`,'    ADD R0,#1',`${skip}:`,a&&a.type==='BYTE'?'    ADD A0,#1':'    ADD A0,#2','    ADD R1,#-1',`    JMP ${loop}`,`${done}:`);ctx.storeU16(d.name,'R0',node,'A1');
    }},
    {name:'FIND',compile(ctx,node){
      if(node.args.length!==3&&node.args.length!==4)throw new Error(`line ${node.line}: SEQ FIND <dest-index> <array> <value> | <dest-index> <address> <word-count> <value>`);if(node.args[0].quoted)throw new Error(`line ${node.line}: FIND destination must be U16`);const d=ctx.varInfo(node.args[0].value,node);if(d.type!=='U16')throw new Error(`line ${node.line}: FIND destination must be U16`);const a=ctx.arrayFromToken(node.args[1]);if(a&&a.type==='U32')throw new Error(`line ${node.line}: FIND over U32 arrays is not part of SEQ 0.13`);let countTok,valueTok;if(node.args.length===3){if(!a)throw new Error(`line ${node.line}: three-argument FIND requires an ARRAY`);countTok={value:String(a.count),quoted:false};valueTok=node.args[2];}else{countTok=node.args[2];valueTok=node.args[3];}ctx.loadAddress(node.args[1],'A0',node);ctx.loadU16(countTok,'R1',node,'A1');if(a&&a.type==='BYTE')ctx.loadByte(valueTok,'R2',node,'A1');else if(a&&a.type==='S16')ctx.loadS16(valueTok,'R2',node,'A1');else ctx.loadU16(valueTok,'R2',node,'A1');ctx.emit('    MOV R0,#0');const loop=ctx.label('seq_find'),found=ctx.label('seq_find_found'),done=ctx.label('seq_find_done');ctx.emit(`${loop}:`,`    JZ R1,${done}`);if(a&&a.type==='BYTE')ctx.emitLoadByte('A0','R3','R2');else ctx.emit('    MOV R3,[A0]');if(a&&a.type==='BYTE')ctx.loadByte(valueTok,'R2',node,'A1');ctx.emit('    SUB R3,R2',`    JZ R3,${found}`,a&&a.type==='BYTE'?'    ADD A0,#1':'    ADD A0,#2','    ADD R0,#1','    ADD R1,#-1',`    JMP ${loop}`,`${found}:`,`${done}:`);ctx.storeU16(d.name,'R0',node,'A1');
    }}
  ]});

  registry.addLibrary({name:'TEXT',version:'0.1.0',standard:true,description:'Minimal byte-string operations over NUL-terminated text: byte length, bounded text copy, lexical compare, and typed numeric parse.',operations:[
    {name:'LENGTH',compile(ctx,node){if(node.args.length!==2||node.args[0].quoted)throw new Error(`line ${node.line}: TEXT LENGTH <dest-u16> <text>`);const d=ctx.varInfo(node.args[0].value,node);if(d.type!=='U16')throw new Error(`line ${node.line}: LENGTH destination must be U16`);ctx.loadTextAddress(node.args[1],'A0',node);ctx.emit('    MOV R0,#0');const loop=ctx.label('text_len'),done=ctx.label('text_len_done');ctx.emit(`${loop}:`);ctx.emitLoadByte('A0','R1','R2');ctx.emit(`    JZ R1,${done}`,'    ADD R0,#1','    ADD A0,#1',`    JMP ${loop}`,`${done}:`);ctx.storeU16(d.name,'R0',node,'A1');}},
    {name:'TEXTCOPY',compile(ctx,node){if(node.args.length!==3||node.args[0].quoted||node.args[2].quoted)throw new Error(`line ${node.line}: TEXT TEXTCOPY <byte-array-dest> <text> <status>`);const a=ctx.arrayFromToken(node.args[0]);if(!a||a.type!=='BYTE')throw new Error(`line ${node.line}: TEXTCOPY destination must be a BYTE ARRAY`);const st=ctx.varInfo(node.args[2].value,node);if(st.type!=='U16'&&st.type!=='BYTE')throw new Error(`line ${node.line}: TEXTCOPY status must be U16/BYTE`);ctx.loadAddress(node.args[0],'A0',node);ctx.loadTextAddress(node.args[1],'A1',node);ctx.emit(`    MOV R3,#${a.count}`);const loop=ctx.label('text_copy'),last=ctx.label('text_copy_last'),fit=ctx.label('text_copy_fit'),trunc=ctx.label('text_copy_trunc'),done=ctx.label('text_copy_done');ctx.emit(`    JZ R3,${trunc}`,`${loop}:`,'    MOV R2,R3','    ADD R2,#-1',`    JZ R2,${last}`);ctx.emitLoadByte('A1','R0','R2');ctx.emit(`    JZ R0,${fit}`);ctx.emitStoreByte('A0','R0','R1','R2');ctx.emit('    ADD A0,#1','    ADD A1,#1','    ADD R3,#-1',`    JMP ${loop}`,`${last}:`);ctx.emitLoadByte('A1','R0','R2');ctx.emit(`    JZ R0,${fit}`,`    JMP ${trunc}`,`${fit}:`,'    MOV R0,#0');ctx.emitStoreByte('A0','R0','R1','R2');ctx.emit('    MOV R0,#0',`    JMP ${done}`,`${trunc}:`,'    MOV R0,#0');ctx.emitStoreByte('A0','R0','R1','R2');ctx.emit('    MOV R0,#1',`${done}:`);ctx.storeU16(st.name,'R0',node,'A1');}},
    {name:'COMPARE',compile(ctx,node){if(node.args.length!==3||node.args[0].quoted)throw new Error(`line ${node.line}: TEXT COMPARE <dest-u16> <a> <b>`);const d=ctx.varInfo(node.args[0].value,node);if(d.type!=='U16')throw new Error(`line ${node.line}: COMPARE destination must be U16`);ctx.loadTextAddress(node.args[1],'A0',node);ctx.loadTextAddress(node.args[2],'A1',node);const loop=ctx.label('text_cmp'),same=ctx.label('text_cmp_same'),less=ctx.label('text_cmp_less'),greater=ctx.label('text_cmp_greater'),done=ctx.label('text_cmp_done');ctx.emit(`${loop}:`);ctx.emitLoadByte('A0','R0','R2');ctx.emitLoadByte('A1','R1','R2');ctx.emit('    MOV R2,R0','    SUB R2,R1',`    JZ R2,${same}`,'    MOV R2,R0','    LT R2,R1',`    JZ R2,${greater}`,`${less}:`,'    MOV R0,#1',`    JMP ${done}`,`${greater}:`,'    MOV R0,#2',`    JMP ${done}`,`${same}:`,`    JZ R0,${done}`,'    ADD A0,#1','    ADD A1,#1',`    JMP ${loop}`,`${done}:`);ctx.storeU16(d.name,'R0',node,'A1');}},
    {name:'PARSE',clobbersLink:true,compile(ctx,node){if(node.args.length!==4||node.args[0].quoted||node.args[3].quoted)throw new Error(`line ${node.line}: TEXT PARSE <dest-u16/u32> <text> <base> <status>`);const d=ctx.varInfo(node.args[0].value,node),st=ctx.varInfo(node.args[3].value,node);if(!['U16','U32'].includes(d.type))throw new Error(`line ${node.line}: PARSE destination must be U16/U32`);if(st.type!=='U16'&&st.type!=='BYTE')throw new Error(`line ${node.line}: PARSE status must be U16/BYTE`);if(d.name===st.name)throw new Error(`line ${node.line}: PARSE value and status destinations must differ`);ctx.loadTextAddress(node.args[1],'A0',node);ctx.loadU16(node.args[2],'R1',node,'A1');if(d.type==='U16'){ctx.directAbi('ABI_PARSE16');ctx.storeU16(d.name,'R0',node,'A0');}else{ctx.directAbi('ABI_PARSE32');ctx.storeU32(d.name,'A0',node);}ctx.storeU16(st.name,'R2',node,'A1');}}
  ]});

  function argLayout(params,allowSpill=false){
    let r=0,a=0,s=0;
    return params.map(p=>{
      if(p.type==='BYTE'||p.type==='U16'||p.type==='S16'){
        if(r<=3)return {...p,cls:'R',reg:`R${r++}`};
        if(!allowSpill)throw new Error('function has too many 16-bit parameters for the register ABI (max 4)');
        return {...p,cls:'S',spill:s++};
      }
      if(p.type==='U32'||p.type==='STR'){
        if(a<=1)return {...p,cls:'A',reg:`A${a++}`};
        if(!allowSpill)throw new Error('function has too many U32/STR parameters for the register ABI (max 2)');
        return {...p,cls:'S',spill:s++};
      }
      throw new Error(`unsupported parameter type ${p.type}`);
    });
  }
  function spillBytes(layout){return layout.filter(p=>p.cls==='S').length*4;}


  function compileExternalCall(ctx,node,libName,fn){
    let dest=null,args=node.args;
    if(fn.ret!=='VOID'){
      if(args.length<1||args[0].quoted)throw new Error(`line ${node.line}: ${libName} ${fn.name} requires destination followed by ${fn.args.length} argument(s)`);
      dest=ident(args[0].value,'destination');args=args.slice(1);
    }
    if(args.length!==fn.args.length)throw new Error(`line ${node.line}: ${libName} ${fn.name} expects ${fn.args.length} argument(s)${fn.ret!=='VOID'?' after destination':''}`);
    for(let i=0;i<args.length;i++)if(!ctx.typeCompatible(fn.args[i],args[i],node))throw new Error(`line ${node.line}: argument ${i+1} for ${libName} ${fn.name} is not compatible with ${fn.args[i]}`);
    const layout=argLayout(fn.args.map((type,index)=>({name:`P${index}`,type,index}))),ac=layout.filter(p=>p.cls==='A').length;
    if(ac<=1){
      for(let i=0;i<layout.length;i++){const p=layout[i];if(p.cls!=='R')continue;ctx.loadU16(args[i],p.reg,node,'A0');}
      for(let i=0;i<layout.length;i++){const p=layout[i];if(p.cls!=='A')continue;if(p.type==='U32')ctx.loadU32(args[i],p.reg,node);else ctx.loadString(args[i],p.reg,node);}
      ctx.emit(`    ${libName} ${fn.name}${layout.length?' '+layout.map(x=>x.reg).join(' '):''}`);
    }else{
      const temp=4*args.length;if(temp){ctx.emit(`    ADD A3,#-${temp}`);ctx.stackBias+=temp;}
      for(let i=0;i<args.length;i++){const p=layout[i],off=4*i;if(p.cls==='R'){ctx.loadU16(args[i],'R3',node,'A0');ctx.emit('    MOV A2,A3');if(off)ctx.emit(`    ADD A2,#${off}`);ctx.emit('    MOV [A2],R3');}else{if(p.type==='U32')ctx.loadU32(args[i],'A0',node);else ctx.loadString(args[i],'A0',node);ctx.emit('    MOV A2,A3');if(off)ctx.emit(`    ADD A2,#${off}`);ctx.emit('    MOV [A2],A0');}}
      for(let i=0;i<layout.length;i++){const p=layout[i],off=4*i;ctx.emit('    MOV A2,A3');if(off)ctx.emit(`    ADD A2,#${off}`);ctx.emit(`    MOV ${p.reg},[A2]`);}ctx.emit(`    ${libName} ${fn.name}${layout.length?' '+layout.map(x=>x.reg).join(' '):''}`);if(temp){ctx.emit(`    ADD A3,#${temp}`);ctx.stackBias-=temp;}
    }
    ctx.stats.runtimeLibraries.add(libName);
    if(fn.ret!=='VOID')ctx.storeTyped(dest,fn.ret,node,'R0','A0');
  }

  registry.addLibrary({name:'FUNC',version:'0.11.0',standard:true,description:'Typed functions with register-first internal calls and transparent stack passing for excess parameters. DEFINE is an allocatable-scope provider; function semantics stay in FUNC while local DATA allocation is supplied through the generic scope contract.',operations:[
    {name:'DEFINE',block:true,scopeProvider:{kind:'function',allocatable:true,open(ctx,node){
      const name=ident(node.args[0]?.value,'function'),f=ctx.funcs.get(name);if(!f)throw new Error(`line ${node.line}: internal missing function declaration ${name}`);const layout=argLayout(f.params,true);f.needsLinkSave=(node.children||[]).some(subtreeClobbersLink)||layout.some(p=>p.cls==='A');const linkBytes=f.needsLinkSave?4:0;f.paramMap=new Map();for(let i=0;i<layout.length;i++)f.paramMap.set(layout[i].name,{...layout[i],kind:'param',offset:linkBytes+4*i});return{owner:f,startOffset:linkBytes+4*f.params.length};},close(ctx,node,scope){const f=scope.owner;f.frame=(scope.nextOffset+3)&~3;const hasSpills=argLayout(f.params,true).some(p=>p.cls==='S'),limit=hasSpills?32764:32768;if(f.frame>limit)throw new Error(`line ${node.line}: function ${f.name} stack frame ${f.frame} exceeds ${limit} bytes`);f.scope=scope;}},compile(ctx,node){
      if(ctx.currentFunction)throw new Error(`line ${node.line}: nested FUNC DEFINE is not supported`);const name=ident(node.args[0]?.value,'function'),f=ctx.funcs.get(name);if(!f)throw new Error(`line ${node.line}: internal missing function declaration ${name}`);const last=node.children?.[node.children.length-1];if(!last||last.ns!=='FUNC'||last.op!=='RETURN')throw new Error(`line ${node.line}: function ${name} must end with RETURN`);const layout=argLayout(f.params,true),scope=ctx.scopeFor(node);if(!scope)throw new Error(`line ${node.line}: internal missing allocatable scope for ${name}`);
      const prev=ctx.currentFunction,prevEnd=ctx.currentFunctionEnd,prevBias=ctx.stackBias;ctx.currentFunction=f;ctx.currentFunctionEnd=f.end;ctx.stackBias=0;ctx.emit(`${f.label}:`);if(f.frame)ctx.emit(`    ADD A3,#-${f.frame}`);if(f.needsLinkSave)ctx.emit('    MOV [A3],A2');
      for(const p0 of layout){const p=f.paramMap.get(p0.name);if(p.cls==='R'){const off=p.offset;if(off===0)ctx.emit(`    MOV [A3],${p.reg}`);else ctx.emit(`    MOV [A3+${off}],${p.reg}`);}else if(p.cls==='A'){ctx.emit('    MOV A2,A3');if(p.offset)ctx.emit(`    ADD A2,#${p.offset}`);ctx.emit(`    MOV [A2],${p.reg}`);}}
      const spilled=layout.filter(p=>p.cls==='S');
      for(const p0 of spilled){const p=f.paramMap.get(p0.name),srcOff=4*p0.index;ctx.emit('    MOV A0,A3');if(f.frame)ctx.emit(`    ADD A0,#${f.frame}`);if(srcOff)ctx.emit(`    ADD A0,#${srcOff}`);ctx.emit(p.type==='U32'||p.type==='STR'?'    MOV A1,[A0]':'    MOV R3,[A0]','    MOV A0,A3');if(p.offset)ctx.emit(`    ADD A0,#${p.offset}`);ctx.emit(p.type==='U32'||p.type==='STR'?'    MOV [A0],A1':'    MOV [A0],R3');}
      ctx.compileChildren(node.children);ctx.emit(`${f.end}:`);if(f.needsLinkSave)ctx.emit('    MOV A2,[A3]');if(f.frame)ctx.emit(`    ADD A3,#${f.frame}`);ctx.emit('    RET A2');ctx.currentFunction=prev;ctx.currentFunctionEnd=prevEnd;ctx.stackBias=prevBias;
    }},
    {name:'RETURN',compile(ctx,node){if(!ctx.currentFunctionEnd)throw new Error(`line ${node.line}: FUNC RETURN outside function`);const f=ctx.currentFunction;if(f.ret==='VOID'){if(node.args.length)throw new Error(`line ${node.line}: VOID function RETURN takes no value`);}else{if(node.args.length!==1)throw new Error(`line ${node.line}: ${f.ret} function RETURN requires one value`);if(!ctx.typeCompatible(f.ret,node.args[0],node))throw new Error(`line ${node.line}: RETURN value is not compatible with ${f.ret}`);if(f.ret==='BYTE')ctx.loadByte(node.args[0],'R0',node,'A0');else if(f.ret==='U16')ctx.loadU16(node.args[0],'R0',node,'A0');else if(f.ret==='S16')ctx.loadS16(node.args[0],'R0',node,'A0');else if(f.ret==='U32')ctx.loadU32(node.args[0],'A0',node);else if(f.ret==='STR')ctx.loadString(node.args[0],'A0',node);}ctx.emit(`    JMP ${ctx.currentFunctionEnd}`);}},
    {name:'CALL',clobbersLink:true,compile(ctx,node){
      if(node.args.length<1||node.args[0].quoted)throw new Error(`line ${node.line}: FUNC CALL [dest] <name> [args ...]`);if(!ctx.currentFunction)throw new Error(`line ${node.line}: FUNC CALL outside function`);
      let f,dest=null,argStart=1;const first=ident(node.args[0].value,'call target');if(ctx.funcs.has(first)&&ctx.funcs.get(first).ret==='VOID'){f=ctx.funcs.get(first);}else{if(node.args.length<2||node.args[1].quoted)throw new Error(`line ${node.line}: non-VOID CALL requires destination and function name`);dest=first;const fn=ident(node.args[1].value,'function');f=ctx.funcs.get(fn);if(!f)throw new Error(`line ${node.line}: unknown function ${fn}`);if(f.ret==='VOID')throw new Error(`line ${node.line}: VOID function ${fn} must be called without destination`);argStart=2;}
      if(!f)throw new Error(`line ${node.line}: unknown function ${first}`);const args=node.args.slice(argStart);if(args.length!==f.params.length)throw new Error(`line ${node.line}: FUNC CALL ${f.name} expects ${f.params.length} argument(s)`);for(let i=0;i<args.length;i++)if(!ctx.typeCompatible(f.params[i].type,args[i],node))throw new Error(`line ${node.line}: argument ${i+1} for ${f.name} is not compatible with ${f.params[i].type}`);
      const layout=argLayout(f.params,true),ac=layout.filter(p=>p.cls==='A').length,spills=layout.filter(p=>p.cls==='S');
      if(!spills.length&&ac<=1){
        for(let i=0;i<layout.length;i++){const p=layout[i];if(p.cls!=='R')continue;if(p.type==='BYTE')ctx.loadByte(args[i],p.reg,node,'A0');else if(p.type==='S16')ctx.loadS16(args[i],p.reg,node,'A0');else ctx.loadU16(args[i],p.reg,node,'A0');}
        for(let i=0;i<layout.length;i++){const p=layout[i];if(p.cls!=='A')continue;if(p.type==='U32')ctx.loadU32(args[i],p.reg,node);else ctx.loadString(args[i],p.reg,node);}
        ctx.emit(`    CALL A2,${f.label}`);
      }else if(!spills.length){
        const temp=4*args.length;if(temp){ctx.emit(`    ADD A3,#-${temp}`);ctx.stackBias+=temp;}
        for(let i=0;i<args.length;i++){const p=layout[i],off=4*i;if(p.cls==='R'){if(p.type==='BYTE')ctx.loadByte(args[i],'R3',node,'A0');else if(p.type==='S16')ctx.loadS16(args[i],'R3',node,'A0');else ctx.loadU16(args[i],'R3',node,'A0');ctx.emit('    MOV A2,A3');if(off)ctx.emit(`    ADD A2,#${off}`);ctx.emit('    MOV [A2],R3');}else{if(p.type==='U32')ctx.loadU32(args[i],'A0',node);else ctx.loadString(args[i],'A0',node);ctx.emit('    MOV A2,A3');if(off)ctx.emit(`    ADD A2,#${off}`);ctx.emit('    MOV [A2],A0');}}
        for(let i=0;i<layout.length;i++){const p=layout[i],off=4*i;ctx.emit('    MOV A2,A3');if(off)ctx.emit(`    ADD A2,#${off}`);ctx.emit(`    MOV ${p.reg},[A2]`);}ctx.emit(`    CALL A2,${f.label}`);if(temp){ctx.emit(`    ADD A3,#${temp}`);ctx.stackBias-=temp;}
      }else{
        const temp=4*args.length;if(temp){ctx.emit(`    ADD A3,#-${temp}`);ctx.stackBias+=temp;}
        for(let i=0;i<args.length;i++){const p=layout[i],off=4*i;if(p.type==='BYTE')ctx.loadByte(args[i],'R3',node,'A0');else if(p.type==='U16')ctx.loadU16(args[i],'R3',node,'A0');else if(p.type==='S16')ctx.loadS16(args[i],'R3',node,'A0');else if(p.type==='U32')ctx.loadU32(args[i],'A0',node);else ctx.loadString(args[i],'A0',node);ctx.emit('    MOV A2,A3');if(off)ctx.emit(`    ADD A2,#${off}`);ctx.emit(p.type==='U32'||p.type==='STR'?'    MOV [A2],A0':'    MOV [A2],R3');}
        for(let i=0;i<layout.length;i++){const p=layout[i];if(p.cls==='S')continue;const off=4*i;ctx.emit('    MOV A2,A3');if(off)ctx.emit(`    ADD A2,#${off}`);ctx.emit(`    MOV ${p.reg},[A2]`);}
        ctx.emit(`    CALL A2,${f.label}`);if(temp){ctx.emit(`    ADD A3,#${temp}`);ctx.stackBias-=temp;}
        ctx.stats.stackPassedArguments=(ctx.stats.stackPassedArguments||0)+spills.length;
      }
      if(f.ret!=='VOID')ctx.storeTyped(dest,f.ret,node,'R0','A0');
    }}
  ]});

  registry.addLibrary({name:'CONSOLE',version:'0.12.1',standard:true,description:'General console I/O over Base ABI 0.5. PRINT is typed; GETC is primitive input; READ performs canonical interactive line input with remote echo, BS/DEL editing and bounded NUL termination (status 0 OK, 1 truncated, 2 I/O).',operations:[
    {name:'WRITE',clobbersLink:true,compile(ctx,node){if(node.args.length!==1)throw new Error(`line ${node.line}: CONSOLE WRITE <text>`);ctx.loadString(node.args[0],'A0',node);ctx.directAbi('ABI_WRITE');}},
    {name:'LINE',clobbersLink:true,compile(ctx,node){if(node.args.length!==1||!node.args[0].quoted)throw new Error(`line ${node.line}: CONSOLE LINE currently requires quoted text`);const l=ctx.stringLiteral(node.args[0].value+'\n');ctx.directAbi('ABI_WRITE',[`    LEA A0,${l}`]);}},
    {name:'NL',clobbersLink:true,compile(ctx,node){if(node.args.length)throw new Error(`line ${node.line}: CONSOLE NL takes no arguments`);ctx.directAbi('ABI_PUTC',['    MOV R0,#0x000A']);}},
    {name:'PRINT',clobbersLink:true,compile(ctx,node){if(node.args.length!==2)throw new Error(`line ${node.line}: CONSOLE PRINT <numeric-value> <base>`);const t=ctx.valueType(node.args[0],node);ctx.loadU16(node.args[1],'R1',node,'A1');if(t==='BYTE'||t==='U16'){ctx.loadU16(node.args[0],'R0',node,'A0');ctx.directAbi('ABI_PRINT16');return;}if(t==='S16'){const neg=ctx.label('print_s16_neg'),out=ctx.label('print_s16_out');ctx.loadS16(node.args[0],'R0',node,'A0');ctx.emit('    MOV R2,R0','    MOV R3,#0x8000','    LT R2,R3',`    JZ R2,${neg}`,`    JMP ${out}`,`${neg}:`);ctx.directAbi('ABI_PUTC',['    MOV R0,#45']);ctx.loadS16(node.args[0],'R0',node,'A0');ctx.emit('    MOV R2,#0','    SUB R2,R0','    MOV R0,R2',`${out}:`);ctx.directAbi('ABI_PRINT16');return;}if(t==='U32'){ctx.loadU32(node.args[0],'A0',node);ctx.directAbi('ABI_PRINT32');return;}throw new Error(`line ${node.line}: PRINT supports BYTE/U16/S16/U32; use WRITE for STR`);}},
    {name:'PUTC',clobbersLink:true,compile(ctx,node){if(node.args.length!==1)throw new Error(`line ${node.line}: CONSOLE PUTC <byte/u16>`);ctx.loadU16(node.args[0],'R0',node,'A0');ctx.directAbi('ABI_PUTC');}},
    {name:'GETC',clobbersLink:true,compile(ctx,node){if(node.args.length!==2||node.args.some(a=>a.quoted))throw new Error(`line ${node.line}: CONSOLE GETC <byte-dest> <status-dest>`);const d=ctx.varInfo(node.args[0].value,node),st=ctx.varInfo(node.args[1].value,node);if(d.type!=='BYTE')throw new Error(`line ${node.line}: GETC destination must be BYTE`);if(st.type!=='U16'&&st.type!=='BYTE')throw new Error(`line ${node.line}: GETC status must be U16/BYTE`);if(d.name===st.name)throw new Error(`line ${node.line}: GETC byte and status destinations must differ`);ctx.directAbi('ABI_GETC');ctx.emit('    MOV R1,#0x00FF','    NAND R0,R1','    NAND R0,R0');ctx.storeU16(d.name,'R0',node,'A0');ctx.storeU16(st.name,'R2',node,'A1');}},
    {name:'READ',clobbersLink:true,compile(ctx,node){
      if(node.args.length!==2||node.args.some(a=>a.quoted))throw new Error(`line ${node.line}: CONSOLE READ <byte-array> <status-dest>`);const a=ctx.arrayFromToken(node.args[0]);if(!a||a.type!=='BYTE')throw new Error(`line ${node.line}: READ destination must be a BYTE ARRAY`);if(a.count<1||a.count>32768)throw new Error(`line ${node.line}: READ BYTE ARRAY size must be 1..32768`);const st=ctx.varInfo(node.args[1].value,node);if(st.type!=='U16'&&st.type!=='BYTE')throw new Error(`line ${node.line}: READ status must be U16/BYTE`);
      if(ctx.readOccurrences>=2){ctx.needsReadHelper=true;ctx.stats.readHelperCalls=(ctx.stats.readHelperCalls||0)+1;ctx.addrOfStorage(a,'A0');ctx.emit(`    MOV R0,#${a.count}`,`    CALL A2,${ctx.symbolPrefix}_helper_readline`);ctx.storeU16(st.name,'R0',node,'A1');return;}
      ctx.stats.inlineReadCalls=(ctx.stats.inlineReadCalls||0)+1;
      const loop=ctx.label('read_loop'),ioerr=ctx.label('read_ioerr'),lineend=ctx.label('read_lineend'),backspace=ctx.label('read_backspace'),full=ctx.label('read_full'),finish=ctx.label('read_finish');const temp=8;ctx.emit(`    ADD A3,#-${temp}`);ctx.stackBias+=temp;ctx.emit('    MOV R0,#0','    MOV [A3],R0','    MOV [A3+4],R0',`${loop}:`);ctx.directAbi('ABI_GETC');ctx.emit(`    JZ R2,${loop}_iook`,`    JMP ${ioerr}`,`${loop}_iook:`,'    MOV R1,#0x00FF','    NAND R0,R1','    NAND R0,R0','    MOV R1,R0','    ADD R1,#-10',`    JZ R1,${lineend}`,'    MOV R1,R0','    ADD R1,#-8',`    JZ R1,${backspace}`,'    MOV R1,R0','    ADD R1,#-127',`    JZ R1,${backspace}`,'    MOV R1,[A3]',`    ADD R1,#-${a.count-1}`,`    JZ R1,${full}`);
      ctx.addrOfStorage(a,'A0');ctx.emit('    MOV R1,[A3]','    ADD A0,R1');ctx.emitStoreByte('A0','R0','R1','R2');ctx.emit('    MOV R1,[A3]','    ADD R1,#1','    MOV [A3],R1');ctx.directAbi('ABI_PUTC');ctx.emit(`    JMP ${loop}`,`${backspace}:`,'    MOV R1,[A3]',`    JZ R1,${loop}`,'    ADD R1,#-1','    MOV [A3],R1');ctx.directAbi('ABI_PUTC',['    MOV R0,#0x0008']);ctx.directAbi('ABI_PUTC',['    MOV R0,#0x0020']);ctx.directAbi('ABI_PUTC',['    MOV R0,#0x0008']);ctx.emit(`    JMP ${loop}`,`${full}:`,'    MOV R1,#1','    MOV [A3+4],R1',`    JMP ${loop}`,`${ioerr}:`,'    MOV R1,#2','    MOV [A3+4],R1',`    JMP ${finish}`,`${lineend}:`);ctx.directAbi('ABI_PUTC',['    MOV R0,#0x000A']);ctx.emit(`${finish}:`);
      ctx.addrOfStorage(a,'A0');ctx.emit('    MOV R1,[A3]','    ADD A0,R1','    MOV R0,#0');ctx.emitStoreByte('A0','R0','R1','R2');ctx.emit('    MOV R0,[A3+4]');ctx.storeU16(st.name,'R0',node,'A0');ctx.emit(`    ADD A3,#${temp}`);ctx.stackBias-=temp;
    }}
  ]});

  registry.addLibrary({name:'STREAM',version:'1.0.0',standard:true,description:'Transparent explicit-length byte stream over Base ABI 0.5. Unlike CONSOLE, SEND/RECV never translate CR/LF, interpret NUL, echo or edit bytes.',operations:[
    {name:'SEND',clobbersLink:true,compile(ctx,node){
      if(node.args.length!==3||node.args.some(a=>a.quoted))throw new Error(`line ${node.line}: STREAM SEND <byte-array> <count> <status-dest>`);
      const a=ctx.arrayFromToken(node.args[0]);if(!a||a.type!=='BYTE')throw new Error(`line ${node.line}: SEND source must be a BYTE ARRAY`);
      const lit=ctx.tryLiteralU16(node.args[1],node);if(lit!=null&&lit>a.count)throw new Error(`line ${node.line}: SEND count ${lit} exceeds ${a.name}[${a.count}]`);
      const ct=ctx.valueType(node.args[1],node);if(lit==null&&ct!=='U16'&&ct!=='BYTE')throw new Error(`line ${node.line}: SEND count must be U16/BYTE`);
      const st=ctx.varInfo(node.args[2].value,node);if(st.type!=='U16'&&st.type!=='BYTE')throw new Error(`line ${node.line}: SEND status must be U16/BYTE`);
      ctx.loadU16(node.args[1],'R0',node,'A1');ctx.addrOfStorage(a,'A0');ctx.directAbi('ABI_SEND');ctx.storeU16(st.name,'R2',node,'A1');
    }},
    {name:'RECV',clobbersLink:true,compile(ctx,node){
      if(node.args.length!==4||node.args.some(a=>a.quoted))throw new Error(`line ${node.line}: STREAM RECV <byte-array> <count> <received-dest> <status-dest>`);
      const a=ctx.arrayFromToken(node.args[0]);if(!a||a.type!=='BYTE')throw new Error(`line ${node.line}: RECV destination must be a BYTE ARRAY`);
      const lit=ctx.tryLiteralU16(node.args[1],node);if(lit!=null&&lit>a.count)throw new Error(`line ${node.line}: RECV count ${lit} exceeds ${a.name}[${a.count}]`);
      const ct=ctx.valueType(node.args[1],node);if(lit==null&&ct!=='U16'&&ct!=='BYTE')throw new Error(`line ${node.line}: RECV count must be U16/BYTE`);
      const got=ctx.varInfo(node.args[2].value,node),st=ctx.varInfo(node.args[3].value,node);if(got.type!=='U16'&&got.type!=='BYTE')throw new Error(`line ${node.line}: RECV received count must be U16/BYTE`);if(st.type!=='U16'&&st.type!=='BYTE')throw new Error(`line ${node.line}: RECV status must be U16/BYTE`);if(got.name===st.name)throw new Error(`line ${node.line}: RECV received and status destinations must differ`);
      ctx.loadU16(node.args[1],'R0',node,'A1');ctx.addrOfStorage(a,'A0');ctx.directAbi('ABI_RECV');ctx.storeU16(got.name,'R0',node,'A0');ctx.storeU16(st.name,'R2',node,'A1');
    }}
  ]});

  registry.addLibrary({name:'ASM' ,version:'0.7.0',standard:true,description:'Explicit R4A32 escape hatch.',operations:[{name:'EMIT',clobbersLink:true,compile(ctx,node){if(node.args.length!==1||!node.args[0].quoted)throw new Error(`line ${node.line}: ASM EMIT requires one quoted R4A32 line`);ctx.emit('    '+node.args[0].value);}}]});

  function bytesDirective(text){const b=Array.from(new TextEncoder().encode(String(text)));b.push(0);return '.byte '+b.map(x=>'0x'+x.toString(16).toUpperCase().padStart(2,'0')).join(',');}
  function peephole(lines,stats){const out=[];for(let i=0;i<lines.length;i++){const line=lines[i],jm=line.match(/^\s*JMP\s+([A-Za-z_][A-Za-z0-9_]*)\s*$/i);if(jm){let j=i+1;while(j<lines.length&&!String(lines[j]).trim())j++;if(j<lines.length&&String(lines[j]).trim()===jm[1]+':'){stats.peepholeRemoved++;continue;}}out.push(line);}return out;}

  function declareConst(ctx,node){
    if(!(node.ns==='DATA'&&node.op==='CONST'))return false;if(node.args.length!==3||node.args[0].quoted||node.args[1].quoted)throw new Error(`line ${node.line}: DATA CONST <name> <BYTE|U16|U32|STR> <value>`);const name=ident(node.args[0].value,'constant'),type=node.args[1].value.toUpperCase();if(!['BYTE','U16','S16','U32','STR'].includes(type))throw new Error(`line ${node.line}: unsupported CONST type ${type}`);if(ctx.consts.has(name)||ctx.vars.has(name)||ctx.arrays.has(name))throw new Error(`line ${node.line}: duplicate data symbol ${name}`);let value;if(type==='STR'){if(!node.args[2].quoted)throw new Error(`line ${node.line}: STR constant requires quoted text`);value=node.args[2].value;}else if(type==='BYTE'){value=ctx.literalByte(node.args[2],node);if(value==null)throw new Error(`line ${node.line}: BYTE constant requires 0..255 literal`);}else if(type==='U16'){value=ctx.literalU16(node.args[2],node);if(value==null)throw new Error(`line ${node.line}: U16 constant requires literal`);}else if(type==='S16'){value=ctx.literalS16(node.args[2],node);if(value==null)throw new Error(`line ${node.line}: S16 constant requires -32768..32767 literal`);}else{value=ctx.literalU32(node.args[2],node);if(value==null)throw new Error(`line ${node.line}: U32 constant requires literal`);}ctx.consts.set(name,{name,type,kind:'const',value});return true;
  }
  function parseVarDecl(ctx,node,scope='global'){
    if(node.args.length!==3||node.args[0].quoted||node.args[1].quoted)throw new Error(`line ${node.line}: DATA VAR <name> <BYTE|U16|S16|U32|STR> <initial>`);const name=ident(node.args[0].value,'variable'),type=node.args[1].value.toUpperCase();if(!['BYTE','U16','S16','U32','STR'].includes(type))throw new Error(`line ${node.line}: unsupported VAR type ${type}`);let init;if(type==='BYTE'){init=ctx.literalByte(node.args[2],node);if(init==null)throw new Error(`line ${node.line}: BYTE initial value must be 0..255 literal`);}else if(type==='U16'){init=ctx.literalU16(node.args[2],node);if(init==null)throw new Error(`line ${node.line}: U16 initial value must be literal`);}else if(type==='S16'){init=ctx.literalS16(node.args[2],node);if(init==null)throw new Error(`line ${node.line}: S16 initial value must be -32768..32767 literal`);}else if(type==='U32'){init=ctx.literalU32(node.args[2],node);if(init==null)throw new Error(`line ${node.line}: U32 initial value must be literal`);}else{const z=ctx.literalU32(node.args[2],node);if(z!==0)throw new Error(`line ${node.line}: STR variable initial value must be 0; assign text at runtime with SET`);init=0;}return{name,type,kind:scope==='global'?'global':'local',init};
  }
  function parseArrayDecl(ctx,node,scope='global'){
    if(node.args.length<3||node.args.length>4||node.args[0].quoted||node.args[1].quoted)throw new Error(`line ${node.line}: DATA ARRAY <name> <BYTE|U16|S16|U32> <count> [initial]`);const name=ident(node.args[0].value,'array'),type=node.args[1].value.toUpperCase();if(!['BYTE','U16','S16','U32'].includes(type))throw new Error(`line ${node.line}: arrays support BYTE/U16/S16/U32`);const count=ctx.literalU16(node.args[2],node);if(count==null||count<1)throw new Error(`line ${node.line}: array count must be 1..65535`);let init=0;if(node.args[3]){if(type==='BYTE')init=ctx.literalByte(node.args[3],node);else if(type==='U16')init=ctx.literalU16(node.args[3],node);else if(type==='S16')init=ctx.literalS16(node.args[3],node);else init=ctx.literalU32(node.args[3],node);}if(init==null)throw new Error(`line ${node.line}: array initial value is out of range for ${type}`);return{name,type,kind:'array',count,init,local:scope!=='global'};
  }
  function declareTop(ctx,node){
    if(node.ns!=='DATA')return false;
    if(node.op==='VAR'){const v=parseVarDecl(ctx,node,'global');if(ctx.consts.has(v.name)||ctx.vars.has(v.name)||ctx.arrays.has(v.name))throw new Error(`line ${node.line}: duplicate data symbol ${v.name}`);v.label=`${ctx.symbolPrefix}_data_${v.name.toLowerCase()}`;ctx.vars.set(v.name,v);return true;}
    if(node.op==='ARRAY'){const a=parseArrayDecl(ctx,node,'global');if(ctx.consts.has(a.name)||ctx.vars.has(a.name)||ctx.arrays.has(a.name))throw new Error(`line ${node.line}: duplicate data symbol ${a.name}`);a.label=`${ctx.symbolPrefix}_array_${a.name.toLowerCase()}`;ctx.arrays.set(a.name,a);return true;}
    return false;
  }
  function allocateScoped(ctx,scope,d,node,kind){
    if(!scope||!scope.allocatable)throw new Error(`line ${node.line}: ${d.name} has no allocatable scope`);if(scope.paramNames?.has(d.name)||scope.scalars.has(d.name)||scope.arrays.has(d.name)||ctx.consts.has(d.name)||ctx.vars.has(d.name)||ctx.arrays.has(d.name))throw new Error(`line ${node.line}: scoped symbol ${d.name} conflicts with an existing symbol`);d.offset=scope.nextOffset;if(kind==='scalar'){scope.scalars.set(d.name,d);scope.nextOffset+=4;}else{scope.arrays.set(d.name,d);scope.nextOffset+=d.count*(d.type==='BYTE'?1:d.type==='U32'?4:2);scope.nextOffset=(scope.nextOffset+3)&~3;}
  }
  function prepareScopes(ctx,root){
    const walk=(nodes,parentScope)=>{for(const n of nodes||[]){let scope=parentScope;const sp=n.def?.scopeProvider;if(sp){const meta=sp.open?sp.open(ctx,n,parentScope)||{}:{};scope={id:ctx.scopes.length,kind:String(sp.kind||'scope'),allocatable:sp.allocatable!==false,parent:parentScope,node:n,owner:meta.owner||null,scalars:new Map(),arrays:new Map(),nextOffset:Number(meta.startOffset!=null?meta.startOffset:(parentScope?.nextOffset||0)),paramNames:new Set(meta.owner?.params?.map(p=>p.name)||[])};ctx.scopes.push(scope);ctx.scopeByNode.set(n,scope);}if(n.def?.scopeDeclare&&scope)n.def.scopeDeclare(ctx,n,scope);walk(n.children,scope);if(sp?.close)sp.close(ctx,n,scope);if(sp&&parentScope)parentScope.nextOffset=Math.max(parentScope.nextOffset,scope.nextOffset);}};walk(root.children,null);
  }

  function declareFunction(ctx,node){
    if(!(node.ns==='FUNC'&&node.op==='DEFINE'))return false;
    if(node.args.length<1||node.args[0].quoted)throw new Error(`line ${node.line}: FUNC DEFINE <name> [return-type] [param type ...] | FUNC DEFINE <name> SIGNATURE [RETURNS <type>] [PARAMS <param> <type> ...]`);
    const name=ident(node.args[0].value,'function');if(ctx.funcs.has(name))throw new Error(`line ${node.line}: duplicate function ${name}`);
    let rest=node.args.slice(1),ret='VOID';const types=new Set(['VOID','BYTE','U16','S16','U32','STR']);
    const word=i=>rest[i]&&!rest[i].quoted?String(rest[i].value).toUpperCase():null;
    if(word(0)==='SIGNATURE'&&(word(1)==='RETURNS'||word(1)==='PARAMS')){
      rest=rest.slice(1);
      if(word(0)==='RETURNS'){
        if(!word(1)||!types.has(word(1)))throw new Error(`line ${node.line}: RETURNS requires VOID, BYTE, U16, S16, U32 or STR`);
        ret=word(1);rest=rest.slice(2);
      }
      if(rest.length){
        if(word(0)!=='PARAMS')throw new Error(`line ${node.line}: SIGNATURE syntax is SIGNATURE [RETURNS <type>] [PARAMS <name> <type> ...]`);
        rest=rest.slice(1);
      }
    }else if(rest.length&&!rest[0].quoted&&types.has(rest[0].value.toUpperCase())){ret=rest[0].value.toUpperCase();rest=rest.slice(1);}
    if(rest.length%2)throw new Error(`line ${node.line}: function parameters are <name> <type> pairs`);
    const params=[];for(let i=0;i<rest.length;i+=2){if(rest[i].quoted||rest[i+1].quoted)throw new Error(`line ${node.line}: bad function parameter`);const pn=ident(rest[i].value,'parameter'),pt=rest[i+1].value.toUpperCase();if(!['BYTE','U16','S16','U32','STR'].includes(pt))throw new Error(`line ${node.line}: unsupported parameter type ${pt}`);if(params.some(p=>p.name===pn))throw new Error(`line ${node.line}: duplicate parameter ${pn}`);params.push({name:pn,type:pt,index:params.length});}
    const layout=argLayout(params,true),stage=params.length*4;if(stage>32764)throw new Error(`line ${node.line}: function ${name} requires ${stage} bytes to stage its parameters; maximum is 32764`);
    ctx.funcs.set(name,{name,label:`${ctx.symbolPrefix}_fn_${name.toLowerCase()}`,end:ctx.label(`fn_${name.toLowerCase()}_return`),params,ret});return true;
  }

  function sdkType(t){return t==='BYTE'||t==='S16'?'U16':t;}

  function emitReadHelper(ctx){
    if(!ctx.needsReadHelper)return;
    const p=ctx.symbolPrefix,fn=`${p}_helper_readline`,loop=`${fn}_loop`,iook=`${fn}_iook`,ioerr=`${fn}_ioerr`,lineend=`${fn}_lineend`,backspace=`${fn}_backspace`,full=`${fn}_full`,finish=`${fn}_finish`;
    ctx.stats.sharedReadHelpers=1;
    ctx.emit('','; ---- shared CONSOLE READ helper ----',`${fn}:`,'    ADD A3,#-20','    MOV [A3],A2','    MOV A1,A3','    ADD A1,#4','    MOV [A1],A0','    MOV R1,R0','    ADD R1,#-1','    MOV [A3+8],R1','    MOV R1,#0','    MOV [A3+12],R1','    MOV [A3+16],R1',`${loop}:`);
    ctx.emit('    MOV A1,#ABI_GETC',`    LEA A2,${loop}_abi_getc_after`,'    JMP A1',`${loop}_abi_getc_after:`,`    JZ R2,${iook}`,`    JMP ${ioerr}`,`${iook}:`,'    MOV R1,#0x00FF','    NAND R0,R1','    NAND R0,R0','    MOV R1,R0','    ADD R1,#-10',`    JZ R1,${lineend}`,'    MOV R1,R0','    ADD R1,#-8',`    JZ R1,${backspace}`,'    MOV R1,R0','    ADD R1,#-127',`    JZ R1,${backspace}`,'    MOV R1,[A3+12]','    MOV R2,[A3+8]','    SUB R1,R2',`    JZ R1,${full}`);
    ctx.emit('    MOV A0,A3','    ADD A0,#4','    MOV A0,[A0]','    MOV R1,[A3+12]','    ADD A0,R1','    MOV R1,[A0]','    MOV R2,#0xFF00','    NAND R1,R2','    NAND R1,R1','    NAND R1,R1','    NAND R0,R0','    NAND R1,R0','    MOV [A0],R1','    NAND R0,R0','    MOV R1,[A3+12]','    ADD R1,#1','    MOV [A3+12],R1','    MOV A1,#ABI_PUTC',`    LEA A2,${loop}_abi_putc_after`,'    JMP A1',`${loop}_abi_putc_after:`,`    JMP ${loop}`);
    ctx.emit(`${backspace}:`,'    MOV R1,[A3+12]',`    JZ R1,${loop}`,'    ADD R1,#-1','    MOV [A3+12],R1','    MOV R0,#0x0008','    MOV A1,#ABI_PUTC',`    LEA A2,${backspace}_abi1_after`,'    JMP A1',`${backspace}_abi1_after:`,'    MOV R0,#0x0020','    MOV A1,#ABI_PUTC',`    LEA A2,${backspace}_abi2_after`,'    JMP A1',`${backspace}_abi2_after:`,'    MOV R0,#0x0008','    MOV A1,#ABI_PUTC',`    LEA A2,${backspace}_abi3_after`,'    JMP A1',`${backspace}_abi3_after:`,`    JMP ${loop}`);
    ctx.emit(`${full}:`,'    MOV R1,#1','    MOV [A3+16],R1',`    JMP ${loop}`,`${ioerr}:`,'    MOV R1,#2','    MOV [A3+16],R1',`    JMP ${finish}`,`${lineend}:`,'    MOV R0,#0x000A','    MOV A1,#ABI_PUTC',`    LEA A2,${lineend}_abi_after`,'    JMP A1',`${lineend}_abi_after:`,`${finish}:`);
    ctx.emit('    MOV A0,A3','    ADD A0,#4','    MOV A0,[A0]','    MOV R1,[A3+12]','    ADD A0,R1','    MOV R0,#0','    MOV R1,[A0]','    MOV R2,#0xFF00','    NAND R1,R2','    NAND R1,R1','    NAND R1,R1','    NAND R0,R0','    NAND R1,R0','    MOV [A0],R1','    NAND R0,R0','    MOV R0,[A3+16]','    MOV A2,[A3]','    ADD A3,#20','    RET A2');
  }
  function countConsoleReads(root){let n=0;const walk=xs=>{for(const x of xs||[]){if(x.ns==='CONSOLE'&&x.op==='READ')n++;walk(x.children);}};walk(root.children);return n;}

  function compile(projectText,source,libraryPackages=[]){
    const project=parseProject(projectText),rr=registryForProject(project,libraryPackages),activeRegistry=rr.registry,ast=parseSource(source,activeRegistry),ctx=new Context(project,activeRegistry);ctx.readOccurrences=countConsoleReads(ast);ctx.stats.readOccurrences=ctx.readOccurrences;
    for(const n of ast.children)if(n.ns==='DATA'&&n.op==='CONST')declareConst(ctx,n);
    for(const n of ast.children)if(n.ns==='DATA'&&(n.op==='VAR'||n.op==='ARRAY'))declareTop(ctx,n);
    for(const n of ast.children)if(n.ns==='FUNC'&&n.op==='DEFINE')declareFunction(ctx,n);
    prepareScopes(ctx,ast);
    for(const n of ast.children){if(n.ns==='DATA'&&(n.op==='CONST'||n.op==='VAR'||n.op==='ARRAY'))continue;if(!(n.ns==='FUNC'&&n.op==='DEFINE'))throw new Error(`line ${n.line}: only CONST, VAR, ARRAY and DEFINE are valid at top level`);ctx.compileNode(n);}
    for(const c of project.commands){const f=ctx.funcs.get(c.func);if(!f)throw new Error(`COMMAND ${c.name}: function ${c.func} is not defined`);if(f.params.length>2)throw new Error(`COMMAND ${c.name}: Module Format 5 SDK wrapper supports at most two parameters`);argLayout(f.params);if(f.params.some(p=>p.type==='BYTE'||p.type==='S16')||f.ret==='S16')throw new Error(`COMMAND ${c.name}: BYTE/S16 command values are internal-language only; expose them as U16 at the Shell boundary`);}
    for(const x of project.publics){const f=ctx.funcs.get(x.func);if(!f)throw new Error(`PUBLIC ${x.name}: function ${x.func} is not defined`);argLayout(f.params);if(f.params.some(p=>p.type==='BYTE'||p.type==='S16')||f.ret==='BYTE'||f.ret==='S16')throw new Error(`PUBLIC ${x.name}: BYTE/S16 are internal-language types; expose them as U16 at a library boundary`);}
    emitReadHelper(ctx);
    if(ctx.strings.length){ctx.emit('','; ---- language string literals ----');for(const st of ctx.strings)ctx.emit(`${st.label}: ${bytesDirective(st.text)}`);}
    if(ctx.vars.size){ctx.emit('','; ---- language scalar data ----');for(const v of ctx.vars.values()){if(v.type==='BYTE'||v.type==='U16'||v.type==='S16')ctx.emit(`${v.label}: .word ${v.init}`);else ctx.emit(`${v.label}: .word ${v.init&0xFFFF},${(v.init>>>16)&0xFFFF}`);}}
    if(ctx.arrays.size){ctx.emit('','; ---- language arrays ----');for(const a of ctx.arrays.values()){if(a.type==='BYTE'){ctx.emit(`${a.label}: .byte ${Array(a.count).fill(a.init).join(',')}`);}else if(a.type==='U32'){const words=[];for(let i=0;i<a.count;i++)words.push(a.init&0xFFFF,(a.init>>>16)&0xFFFF);ctx.emit(`${a.label}: .word ${words.join(',')}`);}else{ctx.emit(`${a.label}: .word ${Array(a.count).fill(a.init).join(',')}`);}}}
    ctx.lines=peephole(ctx.lines,ctx.stats);const asmSource=ctx.lines.join('\n')+'\n';
    let sdkProject=`REM "Generated by CePrUgna Language 0.15.5 STABLE user-library profile"\nLIBRARY ${project.name}\nVERSION ${project.version.join(' ')}\n`;
    for(const u of project.uses)sdkProject+=`USE ${u.name} ${CeprSDK.useRequirementText(u)}\n`;
    if(project.kind==='MODULE'){
      for(const c of project.commands){const f=ctx.funcs.get(c.func),api=`ENTRY_${c.name}`;sdkProject+=`PUBLIC ${api} ${f.label} ${sdkType(f.ret)}${f.params.map(p=>' '+sdkType(p.type)).join('')}\nCOMMAND ${c.name} ${project.name} ${api}\n`;}
    }else{
      for(const x of project.publics){const f=ctx.funcs.get(x.func);sdkProject+=`PUBLIC ${x.name} ${f.label} ${sdkType(f.ret)}${f.params.map(p=>' '+sdkType(p.type)).join('')}\n`;}
    }
    const libraryPackage=project.kind==='LIBRARY'?CeprSDK.normalizePackage(CeprSDK.makeLibraryPackage(sdkProject,asmSource)):null;
    const localVars=ctx.scopes.reduce((n,s)=>n+s.scalars.size,0),localArrays=ctx.scopes.reduce((n,s)=>n+s.arrays.size,0);const stat={...ctx.stats,compilerLibraries:Array.from(ctx.stats.compilerLibraries).sort(),runtimeLibraries:Array.from(ctx.stats.runtimeLibraries).sort(),constants:ctx.consts.size,variables:ctx.vars.size,arrays:ctx.arrays.size,localVariables:localVars,localArrays,allocatableScopes:ctx.scopes.filter(s=>s.allocatable).length,functions:ctx.funcs.size,stringLiterals:ctx.strings.length};return{project,ast,assemblySource:asmSource,sdkProject,libraryPackage,selectedLibraries:rr.selected,stats:stat,registry:activeRegistry};
  }
  return{compile,parseProject,parseSource,registry};
}

if(typeof module!=='undefined'&&module.exports)module.exports=createCeprLang;
if(typeof globalThis!=='undefined')globalThis.createCeprLang=createCeprLang;


'use strict';
const OS_B64='8QABAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADxAx0AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADx/g4A8QAPAPEDDwDxCg8A8QsPAPEMDwDxGg8A8TEPAPFBAgDxeAIA8fUGAPGZCwDx3wEA8b0OAPHGCADx0wwA8WsBAPGRAQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAOoGAPETEuI2IszpbhPi9R7pDALidx/pBgLi1yTpIQLi0STpowIJ6CwACVn//+gTAAlZ/v/oFQDivyHp4gHx1v/ikiHp2QHxzf/ioSHp0AHxxP/gwf/i2SFw4nckwOmYA+nGBPGw///8/935EP///6ECAMf/BAD2//z/3fkA////oQIABFoEADY15BIAUgEAtAQAUgAAVgIA8R4ABFoBADY15A8AYVb/ADEwVgAA8QkAUgAAVgEAx/8EAPb//P/e6bj/5BMACVn//+j2/1IAAFoEAPEGAFoAAMv/BAD2//z/3umF///+/3zpj/8JWf//6AoA6XT/fPHy/+lt/2chBFoCAEbkBgDx4v//AgDL/wQA9v/8/935AP///6UCAFoCADY15Pj/dMf/BAD2//z/3v/+/3wM7BUAYFb/ADEw6dT//AEAXf//8e7/Y1oAAP8CAMv/BAD2//z/3v/+/3wM5tQgVgAAdewdAOlT/+gGAPEXAGRaAP82NRRx/AEAXf//8eb/WgAAYyP/AgDL/wQA9v/8/97//P/c//7/ff/+/3/pHP/oBgDxKwDiiiBk5A8AVgAAcQReCgAn5Of/BF4NACfkBgDxDQDibCBWAQBxUgoAb/8CAGf/AgDD/wQAy/8EAPb//P/e//7/ff/+/37//v9/BFoKACbkCQDpGP/xDwBSDQDpD/9SCgDpCf9v/wIAa/8CAGf/AgDL/wQA9v/8/95gVv8AMTDgDADpuP/8AQDx8f/L/wQA9lIKAPGn///8/95aAAD//v9+6Uf/Bmv/AgDkBgDxTgAEXgoAJ+ReAAReCAAn5CAABF5/ACfkGAAOVlAATezR/3D8AQBZAQDpZP/xxP/owf/8//9Z//9SCADpgv5SIADpfP5SCADpdv7xpv9WAAAmkVIAAHDpjf/iHR/pbP/pKv7xCgBSAABw6Xr/y/8EAPb//P/e5mcfUgAAdOpxIlIAAOb6IWRe/wA3NeTtAAleIAAr6N8ACV4JACvo1wAIXggAS+jzANb9BABRAQAJXiIAK+gGAPEmAAhZ///ozwAIWf7/6AYA8UwA//z/3eYPH1oBAHbH/wQA8ToAZF7/ADc15CoACV4gACvoFQAJXgkAK+gNAHn8AQD+AQDx4P/8AQBWAAB5/gEA8X3/VgAAefFpAPwBAGRe/wA3NeRlAAleIgAr6A0AefwBAP4BAPHo/6gBAF7/ADs6XiIAK+gpAPwBAFYAAHn+AQBkXv8ANzXkKQAJXiAAK+gbAAleCQAr6BMA8SkAViIAef4BAPwCAPGm//wBAPEQ/1YAAMv/BAD2UgAAVgEAy/8EAPZSAABWAgDL/wQA9lIAAFYDAMv/BAD2bANW/wAxMOAmAARaYQBG5AYA8RUABFp7AEbkDQBR4P9WAP89Pxxz/AEA8db/9mBa/wAyMGVa/wA2NQgp6AcAUgEA9uAMAPwBAP0BAPHi/1IAAPb//P/eXgAA5t0Xl2XkKwD//P/ipvrcfcP/BADmbSDF6bz/4AkAXQoA8d//5rkXl1IAAMv/BAD2UgEAy/8EAPb//P/eXgAA5iwel2XkKACB/AgAwAHpRg7mMSDF6YD/4AkAXQwA8eL/5gsel1IAAMv/BAD2UgEAy/8EAPb//P/egfwIAMDqfB3YoQQA//7/fK0CAAcfCx8fHuamHpdj4DYA//z/3WHiWx3A6fEN5twf/QQAxeko/8f/BADgDgD9CgBjUf//fPHX//8CAFIAAMv/BAD2/wIAUgEAy/8EAPb//P/e6R7/4AwA6Vf/4EMA8VIB4vUcYFH//6UEAKkGAAxN7AYA8Z0ADkzsBgDxlQClAgD//P/mpPndfcf/BADiyRxgUf//4mQf/AQA6nEA9eK4HGAMVgIATewGAPG+AOKrHGDgBgDx8QD//P/d4j0f/AQAwOlb/sf/BADpIv/gBgDxsQDihBxgUf7/pQQAqQYADE3sBgDxVAAOTOwGAPFMAKECAOJ+HMDpFA2E4lwcYFH+/+L3HvwIAOoEAPXL/wQA9qEIAP/+/3zigxrpKvxj/wIA//z/4gT53HzD/wQA6Rf86S/8y/8EAPahCAD//v984lsa6QL84rMewOn7+1IgAOm6+2P/AgDiGhzA6bAM6ef76f/7y/8EAPbiMhrp2fviih7A6dL74jsa6cz7y/8EAPbiIhrpwfvich7A6br7UiAA6Xn74mUe/AQAwOmq++nC+8v/BAD24m0b6Zz7y/8EAPbi8hnpkfviQh7A6Yr76aL7y/8EAPb//P/e//7/fWBe/wAzMOCdAWfkDADppAHobgDxkAFWCgB9BF4wACfkBgDx1ACgAQBe/wAzMAReeAAn5C4ABF5YACfkJgAEXmIAJ+QoAAReQgAn5CAABF5vACfkIgAEXk8AJ+QaAPGZAFYQAH38AgDxhgBWAgB9/AIA8XwAVggAffwCAPFyAGBe/wAzMF4wACPgBgDxawCgAQBe/wAzMGdeEAAn5BYAZ14CACfkIQBnXggAJ+QsAPFIAAReeAAn5DQABF5YACfkLADxNQAEXmIAJ+QhAAReQgAn5BkA8SIABF5vACfkDgAEXk8AJ+QGAPEPAPwCAGBe/wAzMOCwAFIAAP/+/3xsWv8APj/sjgALUjAASOgGAPERAAtSOgBI6AkAXdD/8TIAC1JBAEjoBgDxEQALUkcASOgJAF3J//EZAAtSYQBI6AYA8WAAC1JnAEjoWABdqf8LpwIASehNAGP/AgAJVgIAKegqAGtWCAAp6BIAa1YKACnoEAAQEBAQ8RQAEBAQ8Q4ABBUJGhoCEfEEABAT/AEA8Wv/Y/8CAFoAAP8CAMv/BAD2/wIAUgAAWgEA/wIAy/8EAPYJXgIAK+gfAAleCAAr6BcACV4KACvoDwAJXhAAK+gHAFoBAPZaAAD2//z/3v/+/31gXv8AMzDggQFn5AwA6cP/6G4A8XQBVgoAfQReMAAn5AYA8dQAoAEAXv8AMzAEXngAJ+QuAAReWAAn5CYABF5iACfkKAAEXkIAJ+QgAARebwAn5CIABF5PACfkGgDxmQBWEAB9/AIA8YYAVgIAffwCAPF8AFYIAH38AgDxcgBgXv8AMzBeMAAj4AYA8WsAoAEAXv8AMzBnXhAAJ+QWAGdeAgAn5CEAZ14IACfkLADxSAAEXngAJ+Q0AAReWAAn5CwA8TUABF5iACfkIQAEXkIAJ+QZAPEiAARebwAn5A4ABF5PACfkBgDxDwD8AgBgXv8AMzDglADm5hhSAAB0tAIAYF7/ADMw4HIA6TgK5AYA8XgADGcLSehxAP/+/38JXgIAK+g0AAleCAAr6BoACV4KACvoHgDpYgDpXwDpXADpWQDxGADpUwDpUADpTQDxDADpXwDxBgDpQQBv/wIA5n8YYQgTdARG5AwAoQIAUQEAtAIA/AEA8Yv/5mQYwVoAAP8CAMv/BAD2+AAAAABaAQD/AgDL/wQA9uZFGGEEWgCARloBACkQdKECABAStAIA9v/8/97mKRhhpQIA5iYYdLUCAOnW/+nT/+nQ/+YWGGGlAgAIXgCAS14BAC4QFRfm/xdpDhh2AkOpAgAZGLYCAMv/BAD2//z/3sBWAADpHPzL/wQA9v/8/96E/QQAxf/8/93AVgAA6QP86AwA/wQAWgEA8SUAw/8EAP/+/3xWAADp6fvoDAD/AgBaAQDxCwAEY/8CAFoAAMv/BAD2BFoKAEbkCQBRMADxBvdRNwDxAPf//P/eVg8ANDX//v99UFBQUFYPADQ1//7/fVBQUFBWDwA0Nf/+/31QUFBQVg8ANDX//v99UjAA6cb2UngA6cD2Y/8CAOmo/2P/AgDpof9j/wIA6Zr/Y/8CAOmT/8v/BAD2//z/3v/+/3zpCf3oDgD/AgBaAQDL/wQA9mP/AgAJXhAAK+gZAAleAgAr6BcACV4IACvoFQDprADxEgDpZP/xDADpEQDxBgDpTgBaAADL/wQA9v/8/97//v98UjAA6T/2UmIA6Tn2XhAAYwRaAIBG5AwAUjAA6Sf28QkAUjEA6R72YxB8Xf//7AYA8d///wIAy/8EAPb//P/e//7/fFIwAOn89VJvAOn29eImFmTkLABjWgAADE3sBgDxCgAhWQEA8fT/fP/8/9wCUTAA6dD1w/8EAPwCAPHW//8CAMv/BAD2//z/3v/+/3z//v9SAAB84u0VZOROAKMCAFoAAAxN7AYA8QoAIVkBAPH0/7wCAG/sBgDxGgDoCgBeAQB/8RAADV3//+wJAPwCAPHJ///8/9wCUTAA6Wf1w/8EAPwCAPG0//8EAMv/BAD2//z/3ubPFdTm1xV16bv76AsAWgEAy/8EAPbmzRVSAAB05r4VZQleAgAr6BkACV4IACvoFwAJXhAAK+gVAF4AAPErAF4gAPEMAF4LAPEGAF4IAOaXFXfppwDpiADmixVh5okVZSHgHwDx7v/pkgDpcwDmYhVh4AYA8fP/oQIA4AYA8er/5lsVZQleCgAr6DUAUjAA6b/05kkVZQleAgAr6BQACV4IACvoFQBSeADppfTxEgBSYgDpnPTxCQBSbwDpk/TmJRVtXf//AxDmIBWUYelx/ewGAPHw/1oAAMv/BAD2//z/3QjmARVhBBXm/xSVdlEBAObzFHTH/wQA9ubeFFIAAHS0AgDm2hR05toUUiAAdObBFKECAARaAIBGWgEAKebCFHbmrhRhBFoAgEZaAQApEHShAgAQErQCAOalFGEQ5qIUZRHmmxR05pEUYQRaAIBGWgEAKRB0oQIAEBK0AgDmgBRh5noUZQhJ6AYA8RAAIeZvFHTmZRRhUQEAdOZnFGFR//904AYA8Yn/5k8UYaUCAOZAFHS1AgDmRxRh9v/8/97//P/c4okS6ePzw/8EAFYQAOlM/unx88v/BAD2//z/3v/+/3ziaRLpw/Nj/wIA6YT86dTzy/8EAPbiNBLxrvNSAABWBQBaBQBeHwD2MTBaAAD2MDUxWgAA9gg5DD42AzFaAAD2MFoAAPYQWgAA9gxSAADkCgATVf//8fn/WgAA9uQXAF4AAAhJ6AgAA1oAAPYhXQEA8fL/WgEA9uQQAAhJ6AcAWgAA9iHx9v9aAQD2//z/3uKsEOk08+ZBDWHgHgChCAD//P/iCPDcfMP/BADpG/PpM/P9CgDx5P/mrRNh4GYA//z/3YH8CADA6i8T2KEEAP/+/3ytAgAHHwsfHx7mVRSXY+A0AIP8AgDAYOINE8DpnwPp1vJSIADplfKhCADi+hLA6YwD6cPy6dvy/QoAY1H//3zxzv//AgDH/wQA/QwA8Zz/y/8EAPbiIBDxnfL//P/eDITsGQDB6ZDy/QQAXf//7AwAUiAA6Uby8e3/6Zbyy/8EAPb//P/e6dz66AkA6bj+8SQCEemU/vEdAv/8/97pxfroCQDpof7xDQIh6X3+8QYC//z/3umu+ugJAOmK/vH2ATHpZv7x7wH//P/e6Zf66AkA6XP+8d8B6YLv6U3+8dYB//z/3ul++ugJAOla/vHGAelt7+k0/vG9Af/8/97pZfroCQDpQf7xrQHpWO/pG/7xpAH//P/e6Uz66AkA6Sj+8ZQB6Uvv6QL+8YsB//z/3ukz+ugJAOkP/vF7Aek27+gMAOJNEOmx8fFsAend/fFmAf/8/97pDvroCQDp6v3xVgHpFe/oDADiKBDpjPHxRwHpuP3xQQH//P/e6en56AkA6cX98RUA6QDv6AwA4vkP6Wfx8QYA6Xzxy/8EAPb//P/e//z/3IT9BADBVgAA6cr16AwA/wQA6Y/98TEABOQVAOlw9+gPAP8EAOK8D+kq8fEbAATDwP8EAOmq7ugMAOKbD+kV8fEGAOlB/cv/BAD2//z/3v/8/9yE/QQAwVYAAOl49egMAP8EAOk9/fFSAATpIffoDwD/BADibQ/p2/DxPwD//v98Z/8CAMP//v99wFYAAOkm9+gPAP8GAOI+D+m48PEcAGf/AgD/BADpS+7oDADiNA/povDxBgDpt/DL/wQA9v/8/97//P/chP0EAMFWAADpBfXoDAD/BADpyvzxMQAE5BUA6av26A8A/wQA4vcO6WXw8RsABMPA/wQA6fXt6AwA4tYO6VDw8QYA6Vz8y/8EAPbL/wQA9v/8/97plvjoCQDpgvzxJQDpne3pXPzxHAD//P/e6X346AkA6Wn88QwA6Yjt6UP88QMAy/8EAPb5AAABAOIZENH5APABAOIUENH5AAACAOIPENFSAADiDBBw4goQcPhgAAAAYFZDUCHgBAD2oAIAVk0xIeAEAPagBABWAQAh4AQA9qwGAOxjAANWCABE5AYA8VgA/AgAxPwEAMz8BABg/AQABFIBADQ15BMA56sP76wPVgEA5q4PUgEAdKD8/1YCADEw4A0A75gP5psPUgEAdF3//+wGAPHA/+KJD2DgCwDihA9g4AQA9vkAAAEA4mkP0fkA8AEA4mQP0fkAAAIA4l8P0fb/+v98vgIAvwQACF4AgEvoBwCQ8Q0AUQCA/ABA/ABAkGOrAgCvBAD/BgD2//T/3ov+BADY/gQA2aMGAKcKAAgp6AcAQfEKAKMEAKcIAEHL/wwA9v/0/96L/gQA2P4EANmjBgCnCgAIKegHAEHxFQCjBACnCAAIKegHAEHxBgBSAQDL/wwA9v/8/97i8g7A6XL/y/8EAPb//P/e4rgOwOYUEumK/+AGAOILEua4DtTiwA5SAABw4rsOcOIfD1ZmAHD8AgBV///kBgDx9v/i2A9WIABw/AoAVf//5AYA8fb/cMv/BAD2CF4wAEvoBgDxRgAIXjoAS+gKAFHQ/1YAAPYIXkEAS+gGAPESAAheRwBL6AoAUcn/VgAA9gheYQBL6AYA8RIACF5nAEvoCgBRqf9WAAD2VgEA9v/8/97pSez//v986VPs5BoACVn+/+hgAOk17GchBFrKAUbkQQDx5v///v986SHsCGP/AgB+CF4bACvoMgAIXiAAK+jJ/wheDQAr6MH/CF4KACvouf8IXgkAK+ix/+lR//EbAFIAAFYCAPESAFIAAFYDAPEJAFIAAFYEAP8CAMv/BAD2//z/3ul5/+QGAPEgAP/+/3zpbP/kCQD/AgDxEAAIY/8CABAQEBASVgAAy/8EAPb//P/eYVpDUCLgBgDxVgGhAgBaTTUi4AYA8UkBoQQAWgUAIuAGAPE8AaEMAOJfDWgi4AYA8S4BoQ4AWgAAIuAGAPERAVIFAKkQAELgBgDxBAGhEgBaHwA6MjDgBgDx9QClBgDk/wDiHw1gCBleIABO7AYA8ccA4hENYFoQACjoxAChCAAIXhoAS+gGAPHWAAkaDhoaG60IAB7i8gxgCEvoBgDxwAChCgDi4Qxw6RMB4AYA8ZgA4t4MxKEKAOnh/emJAeAGAPGVAOLLDMSlBgChCADpy/2EYeKyDHDp5ADgBgDxaQChAgDpgwDgBgDxdQChCADpiADgBgDxaQChBACpBgAOTOwGAPFbAP/8/91h6Y796bkBx/8EAOAGAPE+AP0KAFX//+QGAPGu/+JoDMSlBgBSAADL/wQA9lIFAMv/BAD2UgYAy/8EAPZSAwDL/wQA9lIEAMv/BAD2UgIAy/8EAPZSAQDL/wQA9uIhDGgMTuwHAFIAAPZSAQD2//z/3v/8/93mCAxpDE7sKgDpEf2EbVb/AD0/7BEAUQEA/QEADE7sEgDx7P9SAADH/wQAy/8EAPZSAQDH/wQAy/8EAPb//P/e//z/3f/+/3zpsP/gBgDxaABj6cj8hF4AAGFa/wAyMOBOAF0BAFofAEvoBgDxSgAEWl8AJuQzAARaQQBG5AYA8Q4ABFpbAEbkBgDxHQAHVf//5CUABFowAEbkBgDxGgAEWjoARuQSAP0BAPGv/+wJAFIAAPEGAFIBAP8CAMf/BADL/wQA9v/8/97//P/cXgAA5lkHl2XkHAD//P/m1+fdfcf/BADD6fDs4FUAXQIA8eL/XgAA5uoEl2XkHAD//P/ms+fdfcf/BADD6czs4DEAXQoA8eL/XgAA5lQLl2XkGgCB/AgAwAHpbvuEw+mq7OAPAF0MAPHk/1IAAPEGAFIBAP8EAMv/BAD2//z/3v/8/9xSAAD//v985rkKxa0GAKEIAOm5+4T//P/dYemw+4SD/AYAwOli7Mf/BADgBgDxGQBjUQEAfFYBAAgp6AwA/wIAUgEA8RUA/QoAXf//7AYA8cb//wIAUgAA/wQAy/8EAPb//P/e4lIKYOli++kT6sv/BAD2//z/3v/+/32hCADpTPuE4mYLYOAJAPwKAPH5/2FwoQIAsAIAoQQAsAQAoQYAsAYAoQgAsAgA//z/3P/8/93i+AjpyuniCQrAoAoA6Yb66b3pUiAA6Xzpx6EIAOLyCcDpcvrpqenpwenH/wQAw/8EAP0KAPwKAGdV//995AYA8Z7//wIA4skJxKUGAOK0CWARcMv/BAD2//z/3uKzCcTioQlopQYAKf/+/37ilwlkDR8fAx8c4vUJk6EKAHBr/wIAsgIAqQYAsgQAUgAAsAYA/AgA0eJuCWRVAQBxy/8EAPb//P/ewP/8/9zp++riVQlg4GAAUf//DB8fBx8d5q0Jl//8/91hgfwIAMDpx/mH/QQAxekA6+BHAIf9BADF6b8A4BcA4usH6eXog/wEAMDp3ejp9ejxnQDi7Afp0ejHYYH8CADA6Y356cTo6dzo8YQA4q4H6bjo/wQA8X4Ax2GB/AgAwOlu+f/8/9ypBACtAgAHHwMfHxzi/wmTVgAAcfwKAFn//+gGAPHz/4f9BADFoQIA4q0IcIH8CADA6pgI2FIAAHS0AgC0BAC0BgCB/AgA+gAAAADS4osIZFX//3HiNgfpSujD6Ubo6V7o/wQA8QMA/wQA/wQAy/8EAPb//P/e//z/3V4AAObCCJdl5B8AgfwIAMAB6dz4x+kZ6uAJAF0MAPHl/1IAAPEGAFIBAP8EAMv/BAD2//z/3ule8OgJAOk69PHqAeCcAeIcCHDiGghx4gIIwOYYCNTmDAhh6ZT45ucHxeng+OByAeJnBum+5+b9B8Xi8Qdg4vMHcFIAAOLqB3Di6Ads7FoA6SH65AYA8VsB//7/fOLSB2gYcuLOB2xd//9z7DEA6QP65AkA/wIA8ToB4rUHaBhy4rEHbF3//3MQEBAQEBAQEGv/AgASdP0CAPGw/2P/AgB0/QIA8QMA4ogHYOKCB2Qh4BIA4pEG6Tvn4hUG6TXn8TQB4nEHxOna+eCMAAhZ/v/oWwAIWf3/6GkACFn8/+g+AAhZ+//oGQAIWfr/6CEA4l4G6f/m4tkF6fnm8fgA4lsG6fDm4soF6erm8ekA4l8G6eHm4rsF6dvm8doA4mIG6dLm4qwF6czm8csA4n4F6cPm6aL86djm4pcF6bfm8bYA4nsF6a7m6Y386cPm4oIF6aLm8aEA//7/feLaBsTiRAXpkeahCgDp1/fpiObpoObixAbEZ/8CAOlv/OkC/eK2BsDmqgZh6TL35qMGYQhWAQA5OugGAPwBAOaBBtTxVwDiigXpT+bxTgDidwXpRubxRQAJWf7/6BoACVn9/+gcAAlZ/P/oHgDidQXpKObxGwDiuAXpH+bxEgDivAXpFubxCQDivgXpDebpy+Ti5ATpBObxAwDL/wQA9uLmBen25fEAAP4d4Q8AAAAAYh4DHnwQAAAAAGceCR6CEAAABwBtHg4eJxsCAAIAfR4THvEZAQABAJIeGh6pEAIAAgClHh4ewBACAAIAsR4iHtcQAgACAL0eJx7fEgEAAQDKHise7hACAAIA0h4vHgcRAgACAN4eMh4gEQIAAgDpHjYe+BIBAAEA9R46HjkRAgACAP0ePh5SEQIAAgAJH0IedxECAAIAFR9GHpwRAgACACEfTB7DEQIAAgA2H1IeFRICAAIASh9aHogSAgACAGEfAAAAAAAAAAAAAEhFTFAAQUJPVVQARUNITwBMT0FEAFVOTE9BRABBREQAU1VCAE5BTkQATk9UAEFORABPUgBYT1IAU0hMAE1VTABESVYATU9EAFBSSU5UAFBBUlNFAFBSSU5UMzIAUEFSU0UzMgBIRUxQAEFCT1VUAEVDSE8gW3RleHQgLi4uXQBMT0FEIDxieXRlcz4gPHN1bTE2PgBVTkxPQUQgPG5hbWVzcGFjZT4AQUREIDxhPiA8Yj4AU1VCIDxhPiA8Yj4ATkFORCA8YT4gPGI+AE5PVCA8YT4AQU5EIDxhPiA8Yj4AT1IgPGE+IDxiPgBYT1IgPGE+IDxiPgBTSEwgPGE+AE1VTCA8YT4gPGI+AERJViA8YT4gPGI+AE1PRCA8YT4gPGI+AFBSSU5UIDx2YWx1ZT4gPGJhc2U+AFBBUlNFIDx0ZXh0PiA8YmFzZT4AUFJJTlQzMiA8dmFsdWU+IDxiYXNlPgBQQVJTRTMyIDx0ZXh0PiA8YmFzZT4AoR+lH6gfrB+xH7YfuR++H8Ifxh/LH9Af1h/eH+Yf6x9aHlIe+B/9HwAATU9WAExUAFNIUgBNT1ZBAEFEREEASloAQ0FMTABMRUEASk1QAElSRVQAUFVUQwBXUklURQBQQVJTRTE2AFBSSU5UMTYAR0VUQwBHRVRfQUJJX0lORk8AU0VORABSRUNWAENlUHJVZ25hIE9TIFNoZWxsIDAuOS4wIFNUQUJMRQpSNEEzMiBJU0EgMy4wCkJ5dGUgdGV4dCAvIENvbnNvbGUgQUJJIDAuNSArIFJhdyBTdHJlYW0KTW9kdWxlIEZvcm1hdCA1IC8gbmFtZXNwYWNlZCBjb21tYW5kcwpUeXBlIEhFTFAuCgBjZXByPiAAQ29tbWFuZHM6CgBDZVByVWduYSBPUyAwLjkuMCBTVEFCTEUKU2luZ2xlLXRhc2sgbmFtZXNwYWNlZCByZWdpc3RyeSBzaGVsbC4KQnl0ZS1vcmllbnRlZCB0ZXh0OyBhYnN0cmFjdCBjb25zb2xlOyByYXcgYnl0ZSBzdHJlYW07IE1vZHVsZSBGb3JtYXQgNS4KVTMyIHJ1bnRpbWUgbW9kdWxlIHBsYWNlbWVudDsgUGxhdGZvcm0gTWVtb3J5IEFCSSBDUE0xIHdpdGggbGVnYWN5IGZhbGxiYWNrLgoAVVNBR0U6IABFUlIgVU5LTk9XTjogACA8Y29tbWFuZD4gW2FyZ3MgLi4uXQoARVJSIE5VTUJFUgoARVJSIEJBU0UKAEVSUiBESVYwCgA9IABTRU5EIEhFWAoATE9BREVEIABFUlIgTkFNRSBFWElTVFM6IABFUlIgTkFNRSBJTlZBTElEOiAATk9UIExPQURFRAoAVU5MT0FERUQgAEVSUiBOTyBNT0RVTEVTCgBFUlIgTk8gU1VDSCBNT0RVTEU6IABFUlIgVU5MT0FEIEZJUlNUOiAAKyAARVJSIFNJWkUKAEVSUiBNT0RVTEUgU1BBQ0UKAEVSUiBIRVgKAEVSUiBTVU0KAEVSUiBNT0RVTEUKAEVSUiBDT01NQU5EIFNMT1RTCgBFUlIgTU9EVUxFIFNMT1RTCgBFUlIgQUJJCgBFUlIgVElNRU9VVAoARVJSIEFCT1JUCgBFUlIgSU8KAEVSUiBVTlRFUk1JTkFURUQgUVVPVEUKAEVSUiBTWU5UQVgKAEVSUiBUT08gTUFOWSBBUkdTCgBGQVVMVCBJTEwKAACAABAAAkAACAABAAAAECfoA2QACgABAAAAAAAAAAAAAAABAADwAQAAAAIAAAAAAAAAAQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA';
const SAMPLE_PROJECT=`REM "CePrUgna SDK v0.3.6 PIC sample"
REM "One PUBLIC signature drives library reuse, source operations and optional shell commands"
LIBRARY CALCTEST
VERSION 0 3 0
USE MATHX 1
USE TEXT 1

PUBLIC INC calctest_inc U16 U16
PUBLIC ID32 calctest_id32 U32 U32
PUBLIC ECHOBACK calctest_echoback STR STR
PUBLIC DEMO calctest_demo VOID

COMMAND SQ MATHX SQUARE
COMMAND SUM MATHX SUM
COMMAND INC CALCTEST INC
COMMAND ID32 CALCTEST ID32
COMMAND SAY TEXT ECHO
COMMAND ECHOBACK CALCTEST ECHOBACK
COMMAND DEMO CALCTEST DEMO
`;
const SAMPLE_SOURCE=`; Native R4A32 assembly remains unchanged.
calctest_inc:
    ADD R0,#1
    RET A2

; U32 and STR values use A0 as the standard return register.
calctest_id32:
    RET A2

calctest_echoback:
    RET A2

; Namespaced SDK operations are typed function calls.
; Inputs are marshalled from the written operands; U16 results return in R0,
; U32/STR results in A0. A2/A3 are preserved by the expansion.
calctest_demo:
    TEXT ECHO "fatto"
    MOV R1,#5
    MATHX SUM R1 #7
    TEXT PRINT16 R0
    CALCTEST ID32 #0x12345678
    TEXT PRINT32 A0
    CALCTEST ECHOBACK "testo"
    TEXT ECHO A0
    RET A2
`;
const projectEl=document.getElementById('projectText'),sourceEl=document.getElementById('localSource'),expandedEl=document.getElementById('expandedSource'),asmEl=document.getElementById('generatedAsm'),buildStatus=document.getElementById('buildStatus'),buildMeta=document.getElementById('buildMeta'),terminal=document.getElementById('terminal'),emuStatus=document.getElementById('emuStatus');
let importedLibraries=[],lastBuild=null,machine=null,termText='',terminalTextNode=null,decoder=new TextDecoder('utf-8',{fatal:false}),terminalQueue=Promise.resolve(),terminalBusy=false;
function b64bytes(s){const raw=atob(s),out=new Uint8Array(raw.length);for(let i=0;i<raw.length;i++)out[i]=raw.charCodeAt(i)&255;return out;}
function escapeHtml(s){return String(s).replace(/[&<>\"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','\"':'&quot;'}[c]));}
function allLibraries(){return [CeprSDK.BUNDLED_MATHX,CeprSDK.BUNDLED_TEXT,...importedLibraries];}
function storageDocumentId(){const raw=((globalThis.location&&location.pathname)||'sdk').split('/').pop()||'sdk';return raw.replace(/[^A-Za-z0-9_.-]/g,'_');}
const STORAGE_PREFIX='cepr-sdk-v0318stable:'+storageDocumentId()+':';
function storageKey(name){return STORAGE_PREFIX+name;}
function saveLibraryState(){localStorage.setItem(storageKey('libraries'),JSON.stringify(importedLibraries));}
function saveState(){try{localStorage.setItem(storageKey('native-project'),projectEl.value);localStorage.setItem(storageKey('native-source'),sourceEl.value);saveLibraryState();}catch(_){}}
function loadState(){try{projectEl.value=localStorage.getItem(storageKey('native-project'))||SAMPLE_PROJECT;sourceEl.value=localStorage.getItem(storageKey('native-source'))||SAMPLE_SOURCE;const x=JSON.parse(localStorage.getItem(storageKey('libraries'))||'[]');importedLibraries=Array.isArray(x)?x.map(CeprSDK.normalizePackage):[];}catch(_){projectEl.value=SAMPLE_PROJECT;sourceEl.value=SAMPLE_SOURCE;importedLibraries=[];}}
function renderLibraries(){const list=document.getElementById('libraryList'),bundled=[CeprSDK.BUNDLED_MATHX,CeprSDK.BUNDLED_TEXT];const libs=[...bundled,...importedLibraries];list.innerHTML=libs.map((p,i)=>{const funcs=Object.entries(p.functions||{}).map(([n,f])=>n+' '+(f.args||[]).join(' ')+' -> '+f.ret+(f.inline?' [INLINE]':'')).join(', ')||'none',isBundled=i<bundled.length;return `<div class="lib"><strong>${escapeHtml(p.name)}</strong> ${escapeHtml(p.version)} ${isBundled?'<span class="muted">(bundled)</span>':''}<br><span class="small muted">public / source operations: ${escapeHtml(funcs)}${(p.uses||[]).length?' · uses: '+escapeHtml(p.uses.map(x=>x.name+' '+CeprSDK.useRequirementText(x)).join(', ')):''}</span>${!isBundled?`<br><button class="danger small" data-remove-lib="${i-bundled.length}" style="margin-top:6px">Remove</button>`:''}</div>`}).join('');list.querySelectorAll('[data-remove-lib]').forEach(b=>b.addEventListener('click',()=>{importedLibraries.splice(Number(b.dataset.removeLib),1);renderLibraries();saveState();}));}
function setBuildMessage(msg,kind=''){buildStatus.className='status '+kind;buildStatus.textContent=msg;}
function renderBuildMeta(b){if(!b){buildMeta.innerHTML='';return;}const libs=b.selected.map(x=>x.name+' '+x.version).join(', '),linked=(b.linked||b.selected).map(x=>x.name+' '+x.version).join(', '),st=b.inlineStats||{};buildMeta.innerHTML=`<div class="kv"><b>Runtime namespace</b><span>${escapeHtml(b.project.name)}</span></div><div class="kv"><b>Version</b><span>${b.project.version.join('.')}</span></div><div class="kv"><b>Image</b><span>${b.bytes.length} B</span></div><div class="kv"><b>SUM16</b><span>0x${b.sum.toString(16).toUpperCase().padStart(4,'0')}</span></div><div class="kv"><b>Commands</b><span>${escapeHtml(b.resolved.map(x=>x.name).join(', '))}</span></div><div class="kv"><b>Typed API</b><span>${escapeHtml(Object.values(b.project.publics).map(f=>f.name+' '+f.args.join(' ')+' -> '+f.ret).join(', ')||'none')}</span></div><div class="kv"><b>Build-time closure</b><span>${escapeHtml(libs)}</span></div><div class="kv"><b>Out-of-line link</b><span>${escapeHtml(linked)}</span></div><div class="kv"><b>INLINE</b><span>${st.inlinedCalls||0} expanded, ${st.normalCalls||0} calls, ${st.inlineFallbacks||0} fallbacks</span></div><div class="kv"><b>PIC audit</b><span>${b.picAudit?escapeHtml(b.picAudit.status+' · '+b.picAudit.symbolicChecks+' symbolic checks'):'n/a'}</span></div><div class="kv"><b>Warnings</b><span>${(b.warnings||[]).length}</span></div>`;}
function build(){saveState();try{lastBuild=CeprSDK.buildModule(projectEl.value,sourceEl.value,allLibraries());expandedEl.value=lastBuild.expanded;asmEl.value=lastBuild.asm;const warnText=(lastBuild.warnings||[]).map(w=>'WARNING '+w.code+': '+w.message).join('\n');setBuildMessage(`PASS\n${lastBuild.load}\nPIC AUDIT ${lastBuild.picAudit?.status||'N/A'}\nNo unresolved runtime module imports.${warnText?'\n'+warnText:''}`,'ok');renderBuildMeta(lastBuild);for(const id of ['downloadBinBtn','downloadPasteBtn','downloadAsmBtn'])document.getElementById(id).disabled=false;return lastBuild;}catch(e){lastBuild=null;expandedEl.value='';asmEl.value='';renderBuildMeta(null);setBuildMessage('BUILD ERROR\n'+e.message,'err');for(const id of ['downloadBinBtn','downloadPasteBtn','downloadAsmBtn'])document.getElementById(id).disabled=true;throw e;}}
function downloadBlob(name,data,type='application/octet-stream'){const blob=data instanceof Blob?data:new Blob([data],{type}),a=document.createElement('a');a.href=URL.createObjectURL(blob);a.download=name;document.body.appendChild(a);a.click();setTimeout(()=>{URL.revokeObjectURL(a.href);a.remove();},0);}
function exportLibrary(){try{const p=CeprSDK.makeLibraryPackage(projectEl.value,sourceEl.value);downloadBlob(`${p.name}_${p.version}.cpl.json`,JSON.stringify(p,null,2)+'\n','application/json');setBuildMessage(`Exported library ${p.name} ${p.version}.`,'ok');}catch(e){setBuildMessage('LIBRARY ERROR\n'+e.message,'err');}}
function ensureTerminalTextNode(){if(terminalTextNode&&terminalTextNode.parentNode===terminal)return terminalTextNode;if(terminal.childNodes.length===1&&terminal.firstChild.nodeType===Node.TEXT_NODE){terminalTextNode=terminal.firstChild;return terminalTextNode;}terminal.replaceChildren();terminalTextNode=document.createTextNode(termText);terminal.appendChild(terminalTextNode);return terminalTextNode;}
function terminalHasSelection(){const sel=window.getSelection();return !!(sel&&sel.rangeCount&&!sel.isCollapsed&&terminal.contains(sel.anchorNode)&&terminal.contains(sel.focusNode));}
function trimTerminalBuffer(){if(termText.length<=60000)return;let cut=termText.length-50000;if(cut>0&&cut<termText.length){const c=termText.charCodeAt(cut),p=termText.charCodeAt(cut-1);if(c>=0xDC00&&c<=0xDFFF&&p>=0xD800&&p<=0xDBFF)cut++;}termText=termText.slice(cut);const node=ensureTerminalTextNode();node.deleteData(0,Math.min(cut,node.length));}
function appendTerminalByte(v){if(v===13)return;const keepSelection=terminalHasSelection(),node=ensureTerminalTextNode();if(v===10){termText+='\n';node.appendData('\n');decoder=new TextDecoder('utf-8',{fatal:false});}else if(v===8||v===127){if(termText.length){let n=1;const last=termText.charCodeAt(termText.length-1);if(last>=0xDC00&&last<=0xDFFF&&termText.length>1){const prev=termText.charCodeAt(termText.length-2);if(prev>=0xD800&&prev<=0xDBFF)n=2;}termText=termText.slice(0,-n);node.deleteData(Math.max(0,node.length-n),Math.min(n,node.length));}}else{const chunk=decoder.decode(Uint8Array.of(v),{stream:true});if(chunk){termText+=chunk;node.appendData(chunk);}}trimTerminalBuffer();if(!keepSelection)terminal.scrollTop=terminal.scrollHeight;}
function clearTerminal(){termText='';decoder=new TextDecoder('utf-8',{fatal:false});terminal.replaceChildren();terminalTextNode=document.createTextNode('');terminal.appendChild(terminalTextNode);}
function updateEmuStatus(){if(!machine){emuStatus.textContent='Emulator idle. Click Reset OS or Build & Run.';terminal.classList.remove('ready');return;}const c=machine.cpu;emuStatus.textContent=`PC=${(c.pc>>>0).toString(16).toUpperCase().padStart(8,'0')}  ILL=${c.illCount}  IRQ=${c.irqCount}  FAULT_LOCK=${c.faultLock?1:0}${terminalBusy?'  INPUT=BUSY':'  INPUT=READY'}`;emuStatus.className='status '+(c.faultLock?'err':'ok');terminal.classList.toggle('ready',!terminalBusy&&!c.faultLock);}
async function runUntilAfter(needle,start,max=3000000){let n=0;while(n<max){machine.runInstructions(6000);n+=6000;if(machine.cpu.faultLock)throw new Error('FAULT LOCK');if(termText.indexOf(needle,start)>=0){updateEmuStatus();return;}if((n%120000)===0)await new Promise(r=>setTimeout(r,0));}throw new Error(`timeout waiting for '${needle}'`);}
const EMU_SLICE_INSTRUCTIONS=6000, EMU_YIELD_INSTRUCTIONS=120000, UART_WAIT_POLL_THRESHOLD=16;
async function runUntilPrompt(start,max=null,allowInputWait=true){
  let n=0;
  const target=machine;
  while(max==null || n<max){
    if(machine!==target)return 'cancelled';
    const outputBefore=termText.length;
    const pollsBefore=target.mem.uartEmptyPollCount||0;
    target.runInstructions(EMU_SLICE_INSTRUCTIONS); n+=EMU_SLICE_INSTRUCTIONS;
    if(target.cpu.faultLock)throw new Error('FAULT LOCK');
    const tail=termText.slice(start);
    if(tail.includes('cepr>')&&termText.trimEnd().endsWith('cepr>')&&!target.mem.rxReady()){updateEmuStatus();return 'prompt';}
    if(allowInputWait&&!target.mem.rxReady()&&termText.length===outputBefore&&((target.mem.uartEmptyPollCount||0)-pollsBefore)>=UART_WAIT_POLL_THRESHOLD){
      updateEmuStatus(); return 'input';
    }
    if((n%EMU_YIELD_INSTRUCTIONS)===0)await new Promise(r=>setTimeout(r,0));
  }
  throw new Error('timeout waiting for completed cepr> prompt');
}
async function bootOS(){clearTerminal();terminalBusy=true;updateEmuStatus();machine=new CePrugna.Machine({outputCallback:appendTerminalByte});machine.loadApplication(b64bytes(OS_B64),{base:CePrugna.APP_BASE,entry:CePrugna.APP_BASE});await runUntilPrompt(0,3000000,false);terminalBusy=false;updateEmuStatus();focusTerminal();}
async function loadBuiltModule(b){let mark=termText.length;machine.mem.feedText(b.load+'\r');await runUntilAfter('SEND HEX',mark);mark=termText.length;machine.mem.feedText(b.hex);const loadBudget=Math.max(3000000,(b.bytes?.length||0)*512);await runUntilAfter('LOADED '+b.project.name,mark,loadBudget);await runUntilPrompt(mark,Math.max(3000000,(b.bytes?.length||0)*64),false);}
async function buildAndRun(){try{const b=build();setBuildMessage('Build PASS. Booting embedded OS 0.9.0 STABLE…','ok');await bootOS();terminalBusy=true;updateEmuStatus();await loadBuiltModule(b);terminalBusy=false;setBuildMessage(`PASS: built and loaded on embedded emulator. Tap/click the terminal and type directly in it.\nILL=${machine.cpu.illCount} FAULT_LOCK=${machine.cpu.faultLock?1:0}`,'ok');updateEmuStatus();focusTerminal();}catch(e){terminalBusy=false;setBuildMessage('RUN ERROR\n'+e.message,'err');updateEmuStatus();}}
async function runUntilRxDrained(max=240000){let n=0;while(n<max){machine.runInstructions(1200);n+=1200;if(machine.cpu.faultLock)throw new Error('FAULT LOCK');if(!machine.mem.rxReady()){machine.runInstructions(2400);updateEmuStatus();return;}if((n%24000)===0)await new Promise(r=>setTimeout(r,0));}throw new Error('timeout while delivering terminal input');}
function enqueueTerminalInput(bytes,waitForPrompt=false){terminalQueue=terminalQueue.then(async()=>{if(!machine||machine.cpu.faultLock)return;terminalBusy=true;updateEmuStatus();const mark=termText.length;machine.mem.feedBytes(bytes);try{if(waitForPrompt)await runUntilPrompt(mark);else await runUntilRxDrained();}finally{terminalBusy=false;updateEmuStatus();focusTerminal();}}).catch(e=>{terminalBusy=false;setBuildMessage('EMU ERROR\n'+e.message,'err');updateEmuStatus();});}
function textToTerminalBytes(text){return new TextEncoder().encode(String(text));}
function normalizeTerminalPaste(text){return String(text).replace(/\r\n/g,'\n').replace(/\r/g,'\n').replace(/\n/g,'\r');}
function focusTerminal(){if(terminalHasSelection())return;try{terminal.focus({preventScroll:true});}catch(_){terminal.focus();}}
terminal.addEventListener('keydown',e=>{if(!machine||machine.cpu.faultLock){e.preventDefault();return;}const altGraph=!!e.getModifierState?.('AltGraph');if((e.ctrlKey||e.metaKey||e.altKey)&&!altGraph){return;}if(e.key==='Enter'){e.preventDefault();enqueueTerminalInput(Uint8Array.of(13),true);return;}if(e.key==='Backspace'){e.preventDefault();enqueueTerminalInput(Uint8Array.of(8),false);return;}if(e.key==='Tab'){e.preventDefault();enqueueTerminalInput(Uint8Array.of(9),false);return;}if(e.key.length===1){e.preventDefault();enqueueTerminalInput(textToTerminalBytes(e.key),false);}});
// Android/iOS software keyboards often do not emit useful keydown events.
// beforeinput is generated by real editable elements, so the terminal stays visually
// one window while mobile input is translated directly to the UART.
terminal.addEventListener('beforeinput',e=>{if(!machine||machine.cpu.faultLock){if(e.cancelable)e.preventDefault();return;}const t=e.inputType||'';if(t==='insertLineBreak'||t==='insertParagraph'){if(e.cancelable)e.preventDefault();enqueueTerminalInput(Uint8Array.of(13),true);return;}if(t==='deleteContentBackward'||t==='deleteContentForward'){if(e.cancelable)e.preventDefault();enqueueTerminalInput(Uint8Array.of(8),false);return;}if((t==='insertText'||t==='insertReplacementText'||t==='insertCompositionText')&&e.data!=null){if(e.cancelable)e.preventDefault();if(e.data)enqueueTerminalInput(textToTerminalBytes(e.data),false);return;}if(t==='insertFromPaste')return;if(e.cancelable)e.preventDefault();});
terminal.addEventListener('input',()=>{if(terminal.textContent!==termText){terminal.textContent=termText;terminalTextNode=terminal.firstChild&&terminal.firstChild.nodeType===Node.TEXT_NODE?terminal.firstChild:null;}});
terminal.addEventListener('paste',e=>{if(!machine||machine.cpu.faultLock)return;const text=e.clipboardData?.getData('text/plain');if(text==null)return;e.preventDefault();const normalized=normalizeTerminalPaste(text);enqueueTerminalInput(textToTerminalBytes(normalized),normalized.endsWith('\r'));});
projectEl.addEventListener('input',saveState);sourceEl.addEventListener('input',saveState);document.getElementById('buildBtn').addEventListener('click',()=>{try{build();}catch(_){}});document.getElementById('runBtn').addEventListener('click',buildAndRun);document.getElementById('exportLibBtn').addEventListener('click',exportLibrary);document.getElementById('restoreBtn').addEventListener('click',()=>{projectEl.value=SAMPLE_PROJECT;sourceEl.value=SAMPLE_SOURCE;saveState();setBuildMessage('Sample restored.');});document.getElementById('downloadBinBtn').addEventListener('click',()=>{if(lastBuild)downloadBlob(`${lastBuild.project.name}.bin`,lastBuild.bytes);});document.getElementById('downloadPasteBtn').addEventListener('click',()=>{if(lastBuild)downloadBlob(`${lastBuild.project.name}_PASTE.txt`,lastBuild.paste,'text/plain');});document.getElementById('downloadAsmBtn').addEventListener('click',()=>{if(lastBuild)downloadBlob(`${lastBuild.project.name}_generated.asm`,lastBuild.asm,'text/plain');});document.getElementById('resetEmuBtn').addEventListener('click',async()=>{try{await bootOS();setBuildMessage('Embedded OS 0.9.0 STABLE reset. Tap/click the terminal and type directly in it.','ok');}catch(e){terminalBusy=false;setBuildMessage('EMU ERROR\n'+e.message,'err');updateEmuStatus();}});document.getElementById('clearTermBtn').addEventListener('click',()=>{clearTerminal();focusTerminal();});document.getElementById('importLib').addEventListener('change',async e=>{const f=e.target.files?.[0];if(!f)return;try{const p=CeprSDK.normalizePackage(JSON.parse(await f.text()));const idx=importedLibraries.findIndex(x=>x.name===p.name&&x.version===p.version);if(idx>=0)importedLibraries[idx]=p;else importedLibraries.push(p);renderLibraries();saveState();setBuildMessage(`Imported ${p.name} ${p.version}.`,'ok');}catch(err){setBuildMessage('IMPORT ERROR\n'+err.message,'err');}e.target.value='';});loadState();renderLibraries();updateEmuStatus();

(function(){
'use strict';
const Lang=createCeprLang(CeprSDK);
const HELLO_PROJECT=`REM "CePrUgna interactive orthodox chess with heuristic/tactical AI"
MODULE CHESSGAME
VERSION 0 1 3
USE CHESS 0.1.2
USE CHESSAI 0.1.3
COMMAND RUN RUN`;
const HELLO_SOURCE=`; CePrUgna CHESSGAME 0.1.3 RC4
; Interactive orthodox chess front-end for CHESS rules 0.1.2 RC3 + CHESSAI 0.1.3 RC4.
; ASCII board, A1..H8 input, 0/1/2 human players, Easy/Medium/Hard AI.
; RC4 keeps exact compact position history and anti-shuffle scoring, adds
; bare-king conversion for queen/rook endings, adjudicates threefold repetition,
; and reports CHESS insufficient-material draws.

DEFINE SHOWPIECE P U16
    IF EQ P 0
        WRITE "."
        RETURN
    END
    IF EQ P 1
        WRITE "P"
        RETURN
    END
    IF EQ P 2
        WRITE "N"
        RETURN
    END
    IF EQ P 3
        WRITE "B"
        RETURN
    END
    IF EQ P 4
        WRITE "R"
        RETURN
    END
    IF EQ P 5
        WRITE "Q"
        RETURN
    END
    IF EQ P 6
        WRITE "K"
        RETURN
    END
    IF EQ P 9
        WRITE "p"
        RETURN
    END
    IF EQ P 10
        WRITE "n"
        RETURN
    END
    IF EQ P 11
        WRITE "b"
        RETURN
    END
    IF EQ P 12
        WRITE "r"
        RETURN
    END
    IF EQ P 13
        WRITE "q"
        RETURN
    END
    IF EQ P 14
        WRITE "k"
        RETURN
    END
    WRITE "?"
    RETURN
END

DEFINE SHOW S U32
    VAR Y U16 7
    VAR X U16 0
    VAR SQ U16 0
    VAR P U16 0
    VAR R U16 0
    NL
    LINE "    A B C D E F G H"
    SET Y 7
    SET R 8
    WHILE LT Y 8
        WRITE "  "
        PRINT R 10
        WRITE " "
        SET X 0
        WHILE LT X 8
            SET SQ Y
            MUL SQ 8
            ADD SQ X
            CHESS PIECE P S SQ
            CALL SHOWPIECE P
            IF LT X 7
                WRITE " "
            END
            ADD X 1
        END
        WRITE " "
        PRINT R 10
        NL
        IF EQ Y 0
            SET Y 8
        ELSE
            SUB Y 1
            SUB R 1
        END
    END
    LINE "    A B C D E F G H"
    NL
    RETURN
END

DEFINE SHOWSIDE P U16
    IF EQ P 1
        WRITE "White"
    ELSE
        WRITE "Black"
    END
    RETURN
END

DEFINE PRINTPOS SQ U16
    VAR X U16 0
    VAR Y U16 0
    VAR ST U16 0
    VAR C U16 65
    SET X SQ
    MOD X 8 ST
    SET Y SQ
    DIV Y 8 ST
    ADD C X
    PUTC C
    ADD Y 1
    PRINT Y 10
    RETURN
END

DEFINE INPUTMAX U16 MAX U16
    ARRAY BUFFER BYTE 16 0
    VAR STATUS U16 0
    VAR V U16 99
    VAR LIMIT U16 0
    SET LIMIT MAX
    ADD LIMIT 1
    WHILE LT MAX V
        READ BUFFER STATUS
        IF NE STATUS 0
            RETURN 99
        END
        PARSE V BUFFER 10 STATUS
        IF NE STATUS 0
            SET V 99
        ELSE
            IF LT V LIMIT
            ELSE
                SET V 99
            END
        END
        IF EQ V 99
            WRITE "Enter a value from 0 to "
            PRINT MAX 10
            LINE "."
        END
    END
    RETURN V
END

DEFINE INPUT13 U16
    VAR V U16 0
    WHILE EQ V 0
        CALL V INPUTMAX 3
        IF EQ V 99
            RETURN 0
        END
        IF LT V 1
            SET V 0
        END
        IF EQ V 0
            LINE "Enter 1, 2 or 3."
        END
    END
    RETURN V
END

DEFINE INPUT12 U16
    VAR V U16 0
    WHILE EQ V 0
        CALL V INPUTMAX 2
        IF EQ V 99
            RETURN 0
        END
        IF LT V 1
            SET V 0
        END
        IF EQ V 0
            LINE "Enter 1 or 2."
        END
    END
    RETURN V
END

; Accept A1..H8 or a1..h8. Returns 0..63; 64 only on input stream failure.
DEFINE INPUTSQ U16
    ARRAY BUFFER BYTE 16 0
    VAR STATUS U16 0
    VAR CB BYTE 0
    VAR RB BYTE 0
    VAR EB BYTE 0
    VAR C U16 0
    VAR R U16 0
    VAR E U16 0
    VAR X U16 0
    VAR Y U16 0
    VAR SQ U16 0
    VAR OK U16 0
    WHILE EQ OK 0
        READ BUFFER STATUS
        IF NE STATUS 0
            RETURN 64
        END
        LOAD CB BUFFER 0
        LOAD RB BUFFER 1
        LOAD EB BUFFER 2
        SET C CB
        SET R RB
        SET E EB
        IF LT C 97
        ELSE
            IF LT C 105
                SUB C 32
            END
        END
        SET OK 1
        IF LT C 65
            SET OK 0
        ELSE
            IF LT C 73
            ELSE
                SET OK 0
            END
        END
        IF LT R 49
            SET OK 0
        ELSE
            IF LT R 57
            ELSE
                SET OK 0
            END
        END
        IF NZ E
            SET OK 0
        END
        IF NZ OK
            SET X C
            SUB X 65
            SET Y R
            SUB Y 49
            SET SQ Y
            MUL SQ 8
            ADD SQ X
        END
        IF EQ OK 0
            LINE "Enter a square as A1..H8 (for example E2)."
        END
    END
    RETURN SQ
END

DEFINE PROMPTPROM U16 S U32 FROM U16 TO U16
    VAR P U16 0
    VAR T U16 0
    VAR Y U16 0
    VAR ST U16 0
    VAR V U16 5
    CHESS PIECE P S FROM
    CHESS TYPE T P
    IF NE T 1
        RETURN 5
    END
    SET Y TO
    DIV Y 8 ST
    IF EQ Y 0
    ELSE
        IF EQ Y 7
        ELSE
            RETURN 5
        END
    END
    LINE "Promotion: 2 = Knight, 3 = Bishop, 4 = Rook, 5 = Queen"
    WRITE "Promote to: "
    SET V 0
    WHILE EQ V 0
        CALL V INPUTMAX 5
        IF EQ V 99
            RETURN 5
        END
        IF LT V 2
            SET V 0
        END
        IF EQ V 0
            LINE "Enter 2, 3, 4 or 5."
        END
    END
    RETURN V
END

DEFINE RUN
    ARRAY S U16 71 0
    VAR HUMANS U16 0
    VAR HUMANSIDE U16 1
    VAR DIFFW U16 2
    VAR DIFFB U16 2
    VAR DIFF U16 2
    VAR TURN U16 1
    VAR HUMAN U16 0
    VAR FROM U16 0
    VAR TO U16 0
    VAR PROM U16 5
    VAR OK U16 0
    VAR STATE U16 0
    VAR CHK U16 0
    VAR REPS U16 0

    LINE "CePrUgna CHESS 0.1.3 RC4"
    LINE "Orthodox chess. White starts."
    LINE "Upper-case pieces = White; lower-case pieces = Black."
    LINE "Human players: 0, 1 or 2"
    LINE "0 = computer vs computer"
    LINE "1 = human vs computer; 2 = human vs human"
    WRITE "Players: "
    CALL HUMANS INPUTMAX 2
    IF EQ HUMANS 99
        LINE "ERR INPUT"
        RETURN
    END

    IF EQ HUMANS 1
        LINE "Choose your side: 1 = White, 2 = Black"
        WRITE "Side: "
        CALL HUMANSIDE INPUT12
        IF EQ HUMANSIDE 0
            LINE "ERR INPUT"
            RETURN
        END
        LINE "Difficulty: 1 = Easy, 2 = Medium, 3 = Hard"
        WRITE "Computer difficulty: "
        CALL DIFF INPUT13
        IF EQ DIFF 0
            LINE "ERR INPUT"
            RETURN
        END
        IF EQ HUMANSIDE 1
            SET DIFFB DIFF
        ELSE
            SET DIFFW DIFF
        END
    ELSE
        IF EQ HUMANS 0
            LINE "Difficulty: 1 = Easy, 2 = Medium, 3 = Hard"
            WRITE "Computer White difficulty: "
            CALL DIFFW INPUT13
            IF EQ DIFFW 0
                LINE "ERR INPUT"
                RETURN
            END
            WRITE "Computer Black difficulty: "
            CALL DIFFB INPUT13
            IF EQ DIFFB 0
                LINE "ERR INPUT"
                RETURN
            END
        END
    END

    CHESS START S
    CHESSAI RESET
    CHESSAI NOTE S
    SET STATE 0
    WHILE EQ STATE 0
        CALL SHOW S
        CHESS TURN TURN S
        CHESS INCHECK CHK S TURN
        IF NZ CHK
            WRITE "Check: "
            CALL SHOWSIDE TURN
            LINE " king."
        END

        SET HUMAN 0
        IF EQ HUMANS 2
            SET HUMAN 1
        ELSE
            IF EQ HUMANS 1
                IF EQ TURN HUMANSIDE
                    SET HUMAN 1
                END
            END
        END

        IF NZ HUMAN
            WRITE "Player "
            CALL SHOWSIDE TURN
            LINE "."
            SET OK 0
            WHILE EQ OK 0
                WRITE "From (A1-H8): "
                CALL FROM INPUTSQ
                IF EQ FROM 64
                    LINE "ERR INPUT"
                    RETURN
                END
                WRITE "To (A1-H8): "
                CALL TO INPUTSQ
                IF EQ TO 64
                    LINE "ERR INPUT"
                    RETURN
                END
                CALL PROM PROMPTPROM S FROM TO
                CHESS PLAY OK S FROM TO PROM
                IF EQ OK 0
                    LINE "Illegal move. Try again."
                END
            END
        ELSE
            IF EQ TURN 1
                SET DIFF DIFFW
            ELSE
                SET DIFF DIFFB
            END
            WRITE "Computer "
            CALL SHOWSIDE TURN
            LINE " thinking..."
            CHESSAI THINK OK S DIFF
            IF EQ OK 0
                LINE "ERR AI"
                RETURN
            END
            CHESSAI FROM FROM
            CHESSAI TO TO
            CHESSAI PROM PROM
            WRITE "Computer "
            CALL SHOWSIDE TURN
            WRITE " plays "
            CALL PRINTPOS FROM
            WRITE "-"
            CALL PRINTPOS TO
            NL
            CHESS PLAY OK S FROM TO PROM
            IF EQ OK 0
                LINE "ERR AI MOVE"
                RETURN
            END
        END

        CHESSAI RECORD TURN FROM TO
        CHESS STATE STATE S
        IF EQ STATE 0
            CHESSAI NOTE S
            CHESSAI REPCOUNT REPS S
            IF LT 2 REPS
                SET STATE 6
            END
        END
    END

    CALL SHOW S
    IF EQ STATE 1
        LINE "Checkmate. White wins."
    ELSE
        IF EQ STATE 2
            LINE "Checkmate. Black wins."
        ELSE
            IF EQ STATE 3
                LINE "Draw by stalemate."
            ELSE
                IF EQ STATE 4
                    LINE "Draw by the 50-move rule."
                ELSE
                    IF EQ STATE 5
                        LINE "Draw by insufficient material."
                    ELSE
                        IF EQ STATE 6
                            LINE "Draw by threefold repetition."
                        ELSE
                            LINE "Game over."
                        END
                    END
                END
            END
        END
    END
    RETURN
END`;
const CHESS_PACKAGE={"format":"CePrUgnaLibrary","formatVersion":1,"name":"CHESS","version":"0.1.2","uses":[],"functions":{"START":{"name":"START","args":["U32"],"ret":"VOID","symbol":"cepl_chess_fn_start","inline":false},"TURN":{"name":"TURN","args":["U32"],"ret":"U16","symbol":"cepl_chess_fn_turn","inline":false},"PIECE":{"name":"PIECE","args":["U32","U16"],"ret":"U16","symbol":"cepl_chess_fn_piece","inline":false},"OWNER":{"name":"OWNER","args":["U16"],"ret":"U16","symbol":"cepl_chess_fn_owner","inline":false},"TYPE":{"name":"TYPE","args":["U16"],"ret":"U16","symbol":"cepl_chess_fn_type","inline":false},"LEGAL":{"name":"LEGAL","args":["U32","U16","U16","U16"],"ret":"U16","symbol":"cepl_chess_fn_legal","inline":false},"PLAY":{"name":"PLAY","args":["U32","U16","U16","U16"],"ret":"U16","symbol":"cepl_chess_fn_play","inline":false},"INCHECK":{"name":"INCHECK","args":["U32","U16"],"ret":"U16","symbol":"cepl_chess_fn_incheck","inline":false},"ATTACKED":{"name":"ATTACKED","args":["U32","U16","U16"],"ret":"U16","symbol":"cepl_chess_fn_attacked","inline":false},"HASMOVE":{"name":"HASMOVE","args":["U32"],"ret":"U16","symbol":"cepl_chess_fn_hasmove","inline":false},"STATE":{"name":"STATE","args":["U32"],"ret":"U16","symbol":"cepl_chess_fn_gamestate","inline":false},"HALFMOVE":{"name":"HALFMOVE","args":["U32"],"ret":"U16","symbol":"cepl_chess_fn_halfmove","inline":false},"RIGHT":{"name":"RIGHT","args":["U32","U16"],"ret":"U16","symbol":"cepl_chess_fn_right","inline":false},"EP":{"name":"EP","args":["U32"],"ret":"U16","symbol":"cepl_chess_fn_ep","inline":false}},"source":"cepl_chess_fn_get:\n    ADD A3,#-20\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV A0,#0\n    MOV A1,A3\n    ADD A1,#12\n    MOV [A1],A0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    MOV A1,A3\n    ADD A1,#12\n    MOV [A1],A0\n    MOV A0,A3\n    ADD A0,#8\n    MOV R0,[A0]\n    ADD R0,R0\n    MOV [A0],R0\n    MOV R1,[A3+8]\n    MOV A1,A3\n    ADD A1,#12\n    MOV A0,[A1]\n    MOV R2,R1\n    MOV R3,#0x8000\n    LT R2,R3\n    JZ R2,cepl_chess_addr_u16_low_28\n    ADD A0,R1\n    JMP cepl_chess_addr_u16_done_29\ncepl_chess_addr_u16_low_28:\n    ADD R1,#-32768\n    ADD A0,#16384\n    ADD A0,#16384\n    ADD A0,R1\ncepl_chess_addr_u16_done_29:\n    MOV [A1],A0\n    MOV A1,A3\n    ADD A1,#12\n    MOV A0,[A1]\n    MOV R0,[A0]\n    MOV [A3+16],R0\n    MOV R0,[A3+16]\ncepl_chess_fn_get_return_0:\n    MOV A2,[A3]\n    ADD A3,#20\n    RET A2\ncepl_chess_fn_put:\n    ADD A3,#-20\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV A0,#0\n    MOV A1,A3\n    ADD A1,#16\n    MOV [A1],A0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    MOV A1,A3\n    ADD A1,#16\n    MOV [A1],A0\n    MOV A0,A3\n    ADD A0,#8\n    MOV R0,[A0]\n    ADD R0,R0\n    MOV [A0],R0\n    MOV R1,[A3+8]\n    MOV A1,A3\n    ADD A1,#16\n    MOV A0,[A1]\n    MOV R2,R1\n    MOV R3,#0x8000\n    LT R2,R3\n    JZ R2,cepl_chess_addr_u16_low_30\n    ADD A0,R1\n    JMP cepl_chess_addr_u16_done_31\ncepl_chess_addr_u16_low_30:\n    ADD R1,#-32768\n    ADD A0,#16384\n    ADD A0,#16384\n    ADD A0,R1\ncepl_chess_addr_u16_done_31:\n    MOV [A1],A0\n    MOV A1,A3\n    ADD A1,#16\n    MOV A0,[A1]\n    MOV R0,[A3+12]\n    MOV [A0],R0\ncepl_chess_fn_put_return_1:\n    MOV A2,[A3]\n    ADD A3,#20\n    RET A2\ncepl_chess_fn_idx:\n    ADD A3,#-16\n    MOV [A3],A2\n    MOV [A3+4],R0\n    MOV [A3+8],R1\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,[A3+4]\n    MOV R1,#8\n    LT R0,R1\n    JZ R0,cepl_chess_if_else_32\n    JMP cepl_chess_if_end_33\ncepl_chess_if_else_32:\n    MOV R0,#64\n    JMP cepl_chess_fn_idx_return_2\ncepl_chess_if_end_33:\n    MOV R0,[A3+8]\n    MOV R1,#8\n    LT R0,R1\n    JZ R0,cepl_chess_if_else_34\n    JMP cepl_chess_if_end_35\ncepl_chess_if_else_34:\n    MOV R0,#64\n    JMP cepl_chess_fn_idx_return_2\ncepl_chess_if_end_35:\n    MOV R0,[A3+8]\n    MOV [A3+12],R0\n    MOV A0,A3\n    ADD A0,#12\n    MOV R0,[A0]\n    ADD R0,R0\n    ADD R0,R0\n    ADD R0,R0\n    MOV [A0],R0\n    MOV A0,A3\n    ADD A0,#12\n    MOV R0,[A0]\n    MOV R1,[A3+4]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,[A3+12]\ncepl_chess_fn_idx_return_2:\n    MOV A2,[A3]\n    ADD A3,#16\n    RET A2\ncepl_chess_fn_xof:\n    ADD A3,#-16\n    MOV [A3],A2\n    MOV [A3+4],R0\n    MOV R0,#0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,[A3+4]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chess_if_else_36\n    JMP cepl_chess_if_end_37\ncepl_chess_if_else_36:\n    MOV R0,#8\n    JMP cepl_chess_fn_xof_return_3\ncepl_chess_if_end_37:\n    MOV R0,[A3+4]\n    MOV [A3+8],R0\n    MOV R0,[A3+8]\n    MOV R1,#8\n    MOV A1,#ABI_MOD\n    LEA A2,cepl_chess_abi_after_38\n    JMP A1\ncepl_chess_abi_after_38:\n    MOV [A3+8],R0\n    MOV [A3+12],R2\n    MOV R0,[A3+8]\ncepl_chess_fn_xof_return_3:\n    MOV A2,[A3]\n    ADD A3,#16\n    RET A2\ncepl_chess_fn_yof:\n    ADD A3,#-16\n    MOV [A3],A2\n    MOV [A3+4],R0\n    MOV R0,#0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,[A3+4]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chess_if_else_39\n    JMP cepl_chess_if_end_40\ncepl_chess_if_else_39:\n    MOV R0,#8\n    JMP cepl_chess_fn_yof_return_4\ncepl_chess_if_end_40:\n    MOV R0,[A3+4]\n    MOV [A3+8],R0\n    MOV R0,[A3+8]\n    MOV R1,#8\n    MOV A1,#ABI_DIV\n    LEA A2,cepl_chess_abi_after_41\n    JMP A1\ncepl_chess_abi_after_41:\n    MOV [A3+8],R0\n    MOV [A3+12],R2\n    MOV R0,[A3+8]\ncepl_chess_fn_yof_return_4:\n    MOV A2,[A3]\n    ADD A3,#16\n    RET A2\ncepl_chess_fn_owner:\n    ADD A3,#-4\n    MOV [A3],R0\n    MOV R0,[A3]\n    MOV R1,#1\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_42\n    MOV R0,#0\n    JMP cepl_chess_fn_owner_return_5\ncepl_chess_if_end_42:\n    MOV R0,[A3]\n    MOV R1,#7\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_43\n    MOV R0,#1\n    JMP cepl_chess_fn_owner_return_5\ncepl_chess_if_end_43:\n    MOV R0,[A3]\n    MOV R1,#9\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_44\n    MOV R0,#0\n    JMP cepl_chess_fn_owner_return_5\ncepl_chess_if_end_44:\n    MOV R0,[A3]\n    MOV R1,#15\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_45\n    MOV R0,#2\n    JMP cepl_chess_fn_owner_return_5\ncepl_chess_if_end_45:\n    MOV R0,#0\ncepl_chess_fn_owner_return_5:\n    ADD A3,#4\n    RET A2\ncepl_chess_fn_type:\n    ADD A3,#-4\n    MOV [A3],R0\n    MOV R0,[A3]\n    MOV R1,#1\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_46\n    MOV R0,#0\n    JMP cepl_chess_fn_type_return_6\ncepl_chess_if_end_46:\n    MOV R0,[A3]\n    MOV R1,#7\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_47\n    MOV R0,[A3]\n    JMP cepl_chess_fn_type_return_6\ncepl_chess_if_end_47:\n    MOV R0,[A3]\n    MOV R1,#9\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_48\n    MOV R0,#0\n    JMP cepl_chess_fn_type_return_6\ncepl_chess_if_end_48:\n    MOV R0,[A3]\n    MOV R1,#15\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_49\n    MOV A0,A3\n    MOV R0,[A0]\n    ADD R0,#-8\n    MOV [A0],R0\n    MOV R0,[A3]\n    JMP cepl_chess_fn_type_return_6\ncepl_chess_if_end_49:\n    MOV R0,#0\ncepl_chess_fn_type_return_6:\n    ADD A3,#4\n    RET A2\ncepl_chess_fn_piece:\n    ADD A3,#-16\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,[A3+8]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chess_if_else_50\n    JMP cepl_chess_if_end_51\ncepl_chess_if_else_50:\n    MOV R0,#0\n    JMP cepl_chess_fn_piece_return_7\ncepl_chess_if_end_51:\n    MOV R0,[A3+8]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+12],R0\n    MOV R0,[A3+12]\ncepl_chess_fn_piece_return_7:\n    MOV A2,[A3]\n    ADD A3,#16\n    RET A2\ncepl_chess_fn_turn:\n    ADD A3,#-12\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV R0,#0\n    MOV [A3+8],R0\n    MOV R0,#69\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+8],R0\n    MOV R0,[A3+8]\ncepl_chess_fn_turn_return_8:\n    MOV A2,[A3]\n    ADD A3,#12\n    RET A2\ncepl_chess_fn_halfmove:\n    ADD A3,#-12\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV R0,#0\n    MOV [A3+8],R0\n    MOV R0,#70\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+8],R0\n    MOV R0,[A3+8]\ncepl_chess_fn_halfmove_return_9:\n    MOV A2,[A3]\n    ADD A3,#12\n    RET A2\ncepl_chess_fn_right:\n    ADD A3,#-16\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,[A3+8]\n    MOV R1,#4\n    LT R0,R1\n    JZ R0,cepl_chess_if_else_52\n    JMP cepl_chess_if_end_53\ncepl_chess_if_else_52:\n    MOV R0,#0\n    JMP cepl_chess_fn_right_return_10\ncepl_chess_if_end_53:\n    MOV A0,A3\n    ADD A0,#8\n    MOV R0,[A0]\n    ADD R0,#64\n    MOV [A0],R0\n    MOV R0,[A3+8]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+12],R0\n    MOV R0,[A3+12]\ncepl_chess_fn_right_return_10:\n    MOV A2,[A3]\n    ADD A3,#16\n    RET A2\ncepl_chess_fn_ep:\n    ADD A3,#-12\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV R0,#64\n    MOV [A3+8],R0\n    MOV R0,#68\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+8],R0\n    MOV R0,[A3+8]\ncepl_chess_fn_ep_return_11:\n    MOV A2,[A3]\n    ADD A3,#12\n    RET A2\ncepl_chess_fn_start:\n    ADD A3,#-12\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV R0,#0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+8],R0\ncepl_chess_while_begin_54:\n    MOV R0,[A3+8]\n    MOV R1,#71\n    LT R0,R1\n    JZ R0,cepl_chess_while_end_55\n    MOV R0,[A3+8]\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV A0,A3\n    ADD A0,#8\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chess_while_begin_54\ncepl_chess_while_end_55:\n    MOV R0,#0\n    MOV R1,#4\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#1\n    MOV R1,#2\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#2\n    MOV R1,#3\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#3\n    MOV R1,#5\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#4\n    MOV R1,#6\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#5\n    MOV R1,#3\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#6\n    MOV R1,#2\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#7\n    MOV R1,#4\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#8\n    MOV [A3+8],R0\ncepl_chess_while_begin_56:\n    MOV R0,[A3+8]\n    MOV R1,#16\n    LT R0,R1\n    JZ R0,cepl_chess_while_end_57\n    MOV R0,[A3+8]\n    MOV R1,#1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV A0,A3\n    ADD A0,#8\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chess_while_begin_56\ncepl_chess_while_end_57:\n    MOV R0,#48\n    MOV [A3+8],R0\ncepl_chess_while_begin_58:\n    MOV R0,[A3+8]\n    MOV R1,#56\n    LT R0,R1\n    JZ R0,cepl_chess_while_end_59\n    MOV R0,[A3+8]\n    MOV R1,#9\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV A0,A3\n    ADD A0,#8\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chess_while_begin_58\ncepl_chess_while_end_59:\n    MOV R0,#56\n    MOV R1,#12\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#57\n    MOV R1,#10\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#58\n    MOV R1,#11\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#59\n    MOV R1,#13\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#60\n    MOV R1,#14\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#61\n    MOV R1,#11\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#62\n    MOV R1,#10\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#63\n    MOV R1,#12\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#64\n    MOV R1,#1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#65\n    MOV R1,#1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#66\n    MOV R1,#1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#67\n    MOV R1,#1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#68\n    MOV R1,#64\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#69\n    MOV R1,#1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#70\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\ncepl_chess_fn_start_return_12:\n    MOV A2,[A3]\n    ADD A3,#12\n    RET A2\ncepl_chess_fn_next:\n    ADD A3,#-4\n    MOV [A3],R0\n    MOV R0,[A3]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_61\n    JMP cepl_chess_if_end_60\ncepl_chess_eq_true_61:\n    MOV R0,#2\n    JMP cepl_chess_fn_next_return_13\ncepl_chess_if_end_60:\n    MOV R0,[A3]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_63\n    JMP cepl_chess_if_end_62\ncepl_chess_eq_true_63:\n    MOV R0,#1\n    JMP cepl_chess_fn_next_return_13\ncepl_chess_if_end_62:\n    MOV R0,#0\ncepl_chess_fn_next_return_13:\n    ADD A3,#4\n    RET A2\ncepl_chess_fn_absdelta:\n    ADD A3,#-8\n    MOV [A3],R0\n    MOV [A3+4],R1\n    MOV R0,[A3]\n    MOV R1,[A3+4]\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_64\n    MOV A0,A3\n    ADD A0,#4\n    MOV R0,[A0]\n    MOV R1,[A3]\n    SUB R0,R1\n    MOV [A0],R0\n    MOV R0,[A3+4]\n    JMP cepl_chess_fn_absdelta_return_14\ncepl_chess_if_end_64:\n    MOV A0,A3\n    MOV R0,[A0]\n    MOV R1,[A3+4]\n    SUB R0,R1\n    MOV [A0],R0\n    MOV R0,[A3]\ncepl_chess_fn_absdelta_return_14:\n    ADD A3,#8\n    RET A2\ncepl_chess_fn_pathclear:\n    ADD A3,#-44\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV [A3+16],R2\n    MOV [A3+20],R3\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+28],R0\n    MOV R0,#0\n    MOV [A3+32],R0\n    MOV R0,#0\n    MOV [A3+36],R0\n    MOV R0,#0\n    MOV [A3+40],R0\n    MOV R0,[A3+8]\n    MOV [A3+24],R0\n    MOV R0,[A3+12]\n    MOV [A3+28],R0\n    MOV R0,#0\n    MOV [A3+40],R0\ncepl_chess_while_begin_65:\n    MOV R0,[A3+40]\n    JZ R0,cepl_chess_eq_zero_true_67\n    JMP cepl_chess_while_end_66\ncepl_chess_eq_zero_true_67:\n    MOV R0,[A3+24]\n    MOV R1,[A3+16]\n    LT R0,R1\n    JZ R0,cepl_chess_if_else_68\n    MOV A0,A3\n    ADD A0,#24\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chess_if_end_69\ncepl_chess_if_else_68:\n    MOV R0,[A3+16]\n    MOV R1,[A3+24]\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_70\n    MOV A0,A3\n    ADD A0,#24\n    MOV R0,[A0]\n    ADD R0,#-1\n    MOV [A0],R0\ncepl_chess_if_end_70:\ncepl_chess_if_end_69:\n    MOV R0,[A3+28]\n    MOV R1,[A3+20]\n    LT R0,R1\n    JZ R0,cepl_chess_if_else_71\n    MOV A0,A3\n    ADD A0,#28\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chess_if_end_72\ncepl_chess_if_else_71:\n    MOV R0,[A3+20]\n    MOV R1,[A3+28]\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_73\n    MOV A0,A3\n    ADD A0,#28\n    MOV R0,[A0]\n    ADD R0,#-1\n    MOV [A0],R0\ncepl_chess_if_end_73:\ncepl_chess_if_end_72:\n    MOV R0,[A3+24]\n    MOV R1,[A3+16]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_75\n    JMP cepl_chess_if_end_74\ncepl_chess_eq_true_75:\n    MOV R0,[A3+28]\n    MOV R1,[A3+20]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_77\n    JMP cepl_chess_if_end_76\ncepl_chess_eq_true_77:\n    MOV R0,#1\n    MOV [A3+40],R0\ncepl_chess_if_end_76:\ncepl_chess_if_end_74:\n    MOV R0,[A3+40]\n    JZ R0,cepl_chess_eq_zero_true_79\n    JMP cepl_chess_if_end_78\ncepl_chess_eq_zero_true_79:\n    MOV R0,[A3+24]\n    MOV R1,[A3+28]\n    CALL A2,cepl_chess_fn_idx\n    MOV [A3+32],R0\n    MOV R0,[A3+32]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+36],R0\n    MOV R0,[A3+36]\n    JZ R0,cepl_chess_if_end_80\n    MOV R0,#0\n    JMP cepl_chess_fn_pathclear_return_15\ncepl_chess_if_end_80:\ncepl_chess_if_end_78:\n    JMP cepl_chess_while_begin_65\ncepl_chess_while_end_66:\n    MOV R0,#1\ncepl_chess_fn_pathclear_return_15:\n    MOV A2,[A3]\n    ADD A3,#44\n    RET A2\ncepl_chess_fn_attacked:\n    ADD A3,#-64\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+28],R0\n    MOV R0,#0\n    MOV [A3+32],R0\n    MOV R0,#0\n    MOV [A3+36],R0\n    MOV R0,#0\n    MOV [A3+40],R0\n    MOV R0,#0\n    MOV [A3+44],R0\n    MOV R0,#0\n    MOV [A3+48],R0\n    MOV R0,#0\n    MOV [A3+52],R0\n    MOV R0,#0\n    MOV [A3+56],R0\n    MOV R0,#0\n    MOV [A3+60],R0\n    MOV R0,[A3+8]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chess_if_else_81\n    JMP cepl_chess_if_end_82\ncepl_chess_if_else_81:\n    MOV R0,#0\n    JMP cepl_chess_fn_attacked_return_16\ncepl_chess_if_end_82:\n    MOV R0,[A3+12]\n    MOV R1,#1\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_83\n    MOV R0,#0\n    JMP cepl_chess_fn_attacked_return_16\ncepl_chess_if_end_83:\n    MOV R0,#2\n    MOV R1,[A3+12]\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_84\n    MOV R0,#0\n    JMP cepl_chess_fn_attacked_return_16\ncepl_chess_if_end_84:\n    MOV R0,[A3+8]\n    CALL A2,cepl_chess_fn_xof\n    MOV [A3+16],R0\n    MOV R0,[A3+8]\n    CALL A2,cepl_chess_fn_yof\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+32],R0\ncepl_chess_while_begin_85:\n    MOV R0,[A3+32]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chess_while_end_86\n    MOV R0,[A3+32]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+36],R0\n    MOV R0,[A3+36]\n    CALL A2,cepl_chess_fn_owner\n    MOV [A3+40],R0\n    MOV R0,[A3+40]\n    MOV R1,[A3+12]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_88\n    JMP cepl_chess_if_end_87\ncepl_chess_eq_true_88:\n    MOV R0,[A3+36]\n    CALL A2,cepl_chess_fn_type\n    MOV [A3+44],R0\n    MOV R0,[A3+32]\n    CALL A2,cepl_chess_fn_xof\n    MOV [A3+24],R0\n    MOV R0,[A3+32]\n    CALL A2,cepl_chess_fn_yof\n    MOV [A3+28],R0\n    MOV R0,[A3+24]\n    MOV R1,[A3+16]\n    CALL A2,cepl_chess_fn_absdelta\n    MOV [A3+48],R0\n    MOV R0,[A3+28]\n    MOV R1,[A3+20]\n    CALL A2,cepl_chess_fn_absdelta\n    MOV [A3+52],R0\n    MOV R0,[A3+44]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_90\n    JMP cepl_chess_if_end_89\ncepl_chess_eq_true_90:\n    MOV R0,[A3+48]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_92\n    JMP cepl_chess_if_end_91\ncepl_chess_eq_true_92:\n    MOV R0,[A3+12]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_95\n    JMP cepl_chess_if_else_93\ncepl_chess_eq_true_95:\n    MOV R0,[A3+28]\n    MOV [A3+56],R0\n    MOV A0,A3\n    ADD A0,#56\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    MOV R0,[A3+56]\n    MOV R1,[A3+20]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_97\n    JMP cepl_chess_if_end_96\ncepl_chess_eq_true_97:\n    MOV R0,#1\n    JMP cepl_chess_fn_attacked_return_16\ncepl_chess_if_end_96:\n    JMP cepl_chess_if_end_94\ncepl_chess_if_else_93:\n    MOV R0,[A3+28]\n    MOV R1,#1\n    LT R0,R1\n    JZ R0,cepl_chess_if_else_98\n    JMP cepl_chess_if_end_99\ncepl_chess_if_else_98:\n    MOV R0,[A3+28]\n    MOV [A3+56],R0\n    MOV A0,A3\n    ADD A0,#56\n    MOV R0,[A0]\n    ADD R0,#-1\n    MOV [A0],R0\n    MOV R0,[A3+56]\n    MOV R1,[A3+20]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_101\n    JMP cepl_chess_if_end_100\ncepl_chess_eq_true_101:\n    MOV R0,#1\n    JMP cepl_chess_fn_attacked_return_16\ncepl_chess_if_end_100:\ncepl_chess_if_end_99:\ncepl_chess_if_end_94:\ncepl_chess_if_end_91:\ncepl_chess_if_end_89:\n    MOV R0,[A3+44]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_103\n    JMP cepl_chess_if_end_102\ncepl_chess_eq_true_103:\n    MOV R0,[A3+48]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_105\n    JMP cepl_chess_if_end_104\ncepl_chess_eq_true_105:\n    MOV R0,[A3+52]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_107\n    JMP cepl_chess_if_end_106\ncepl_chess_eq_true_107:\n    MOV R0,#1\n    JMP cepl_chess_fn_attacked_return_16\ncepl_chess_if_end_106:\ncepl_chess_if_end_104:\n    MOV R0,[A3+48]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_109\n    JMP cepl_chess_if_end_108\ncepl_chess_eq_true_109:\n    MOV R0,[A3+52]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_111\n    JMP cepl_chess_if_end_110\ncepl_chess_eq_true_111:\n    MOV R0,#1\n    JMP cepl_chess_fn_attacked_return_16\ncepl_chess_if_end_110:\ncepl_chess_if_end_108:\ncepl_chess_if_end_102:\n    MOV R0,[A3+48]\n    MOV R1,[A3+52]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_113\n    JMP cepl_chess_if_end_112\ncepl_chess_eq_true_113:\n    MOV R0,[A3+48]\n    JZ R0,cepl_chess_if_end_114\n    MOV R0,[A3+44]\n    MOV R1,#3\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_116\n    JMP cepl_chess_if_end_115\ncepl_chess_eq_true_116:\n    MOV R0,[A3+24]\n    MOV R1,[A3+28]\n    MOV R2,[A3+16]\n    MOV R3,[A3+20]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_pathclear\n    MOV [A3+60],R0\n    MOV R0,[A3+60]\n    JZ R0,cepl_chess_if_end_117\n    MOV R0,#1\n    JMP cepl_chess_fn_attacked_return_16\ncepl_chess_if_end_117:\ncepl_chess_if_end_115:\n    MOV R0,[A3+44]\n    MOV R1,#5\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_119\n    JMP cepl_chess_if_end_118\ncepl_chess_eq_true_119:\n    MOV R0,[A3+24]\n    MOV R1,[A3+28]\n    MOV R2,[A3+16]\n    MOV R3,[A3+20]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_pathclear\n    MOV [A3+60],R0\n    MOV R0,[A3+60]\n    JZ R0,cepl_chess_if_end_120\n    MOV R0,#1\n    JMP cepl_chess_fn_attacked_return_16\ncepl_chess_if_end_120:\ncepl_chess_if_end_118:\ncepl_chess_if_end_114:\ncepl_chess_if_end_112:\n    MOV R0,[A3+48]\n    JZ R0,cepl_chess_eq_zero_true_122\n    JMP cepl_chess_if_end_121\ncepl_chess_eq_zero_true_122:\n    MOV R0,[A3+52]\n    JZ R0,cepl_chess_if_end_123\n    MOV R0,[A3+44]\n    MOV R1,#4\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_125\n    JMP cepl_chess_if_end_124\ncepl_chess_eq_true_125:\n    MOV R0,[A3+24]\n    MOV R1,[A3+28]\n    MOV R2,[A3+16]\n    MOV R3,[A3+20]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_pathclear\n    MOV [A3+60],R0\n    MOV R0,[A3+60]\n    JZ R0,cepl_chess_if_end_126\n    MOV R0,#1\n    JMP cepl_chess_fn_attacked_return_16\ncepl_chess_if_end_126:\ncepl_chess_if_end_124:\n    MOV R0,[A3+44]\n    MOV R1,#5\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_128\n    JMP cepl_chess_if_end_127\ncepl_chess_eq_true_128:\n    MOV R0,[A3+24]\n    MOV R1,[A3+28]\n    MOV R2,[A3+16]\n    MOV R3,[A3+20]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_pathclear\n    MOV [A3+60],R0\n    MOV R0,[A3+60]\n    JZ R0,cepl_chess_if_end_129\n    MOV R0,#1\n    JMP cepl_chess_fn_attacked_return_16\ncepl_chess_if_end_129:\ncepl_chess_if_end_127:\ncepl_chess_if_end_123:\ncepl_chess_if_end_121:\n    MOV R0,[A3+52]\n    JZ R0,cepl_chess_eq_zero_true_131\n    JMP cepl_chess_if_end_130\ncepl_chess_eq_zero_true_131:\n    MOV R0,[A3+48]\n    JZ R0,cepl_chess_if_end_132\n    MOV R0,[A3+44]\n    MOV R1,#4\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_134\n    JMP cepl_chess_if_end_133\ncepl_chess_eq_true_134:\n    MOV R0,[A3+24]\n    MOV R1,[A3+28]\n    MOV R2,[A3+16]\n    MOV R3,[A3+20]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_pathclear\n    MOV [A3+60],R0\n    MOV R0,[A3+60]\n    JZ R0,cepl_chess_if_end_135\n    MOV R0,#1\n    JMP cepl_chess_fn_attacked_return_16\ncepl_chess_if_end_135:\ncepl_chess_if_end_133:\n    MOV R0,[A3+44]\n    MOV R1,#5\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_137\n    JMP cepl_chess_if_end_136\ncepl_chess_eq_true_137:\n    MOV R0,[A3+24]\n    MOV R1,[A3+28]\n    MOV R2,[A3+16]\n    MOV R3,[A3+20]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_pathclear\n    MOV [A3+60],R0\n    MOV R0,[A3+60]\n    JZ R0,cepl_chess_if_end_138\n    MOV R0,#1\n    JMP cepl_chess_fn_attacked_return_16\ncepl_chess_if_end_138:\ncepl_chess_if_end_136:\ncepl_chess_if_end_132:\ncepl_chess_if_end_130:\n    MOV R0,[A3+44]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_140\n    JMP cepl_chess_if_end_139\ncepl_chess_eq_true_140:\n    MOV R0,[A3+48]\n    MOV R1,#2\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_141\n    MOV R0,[A3+52]\n    MOV R1,#2\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_142\n    MOV R0,[A3+48]\n    JZ R0,cepl_chess_if_end_143\n    MOV R0,#1\n    JMP cepl_chess_fn_attacked_return_16\ncepl_chess_if_end_143:\n    MOV R0,[A3+52]\n    JZ R0,cepl_chess_if_end_144\n    MOV R0,#1\n    JMP cepl_chess_fn_attacked_return_16\ncepl_chess_if_end_144:\ncepl_chess_if_end_142:\ncepl_chess_if_end_141:\ncepl_chess_if_end_139:\ncepl_chess_if_end_87:\n    MOV A0,A3\n    ADD A0,#32\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chess_while_begin_85\ncepl_chess_while_end_86:\n    MOV R0,#0\ncepl_chess_fn_attacked_return_16:\n    MOV A2,[A3]\n    ADD A3,#64\n    RET A2\ncepl_chess_fn_kingpos:\n    ADD A3,#-28\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+12],R0\ncepl_chess_while_begin_145:\n    MOV R0,[A3+12]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chess_while_end_146\n    MOV R0,[A3+12]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+16],R0\n    MOV R0,[A3+16]\n    CALL A2,cepl_chess_fn_owner\n    MOV [A3+20],R0\n    MOV R0,[A3+20]\n    MOV R1,[A3+8]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_148\n    JMP cepl_chess_if_end_147\ncepl_chess_eq_true_148:\n    MOV R0,[A3+16]\n    CALL A2,cepl_chess_fn_type\n    MOV [A3+24],R0\n    MOV R0,[A3+24]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_150\n    JMP cepl_chess_if_end_149\ncepl_chess_eq_true_150:\n    MOV R0,[A3+12]\n    JMP cepl_chess_fn_kingpos_return_17\ncepl_chess_if_end_149:\ncepl_chess_if_end_147:\n    MOV A0,A3\n    ADD A0,#12\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chess_while_begin_145\ncepl_chess_while_end_146:\n    MOV R0,#64\ncepl_chess_fn_kingpos_return_17:\n    MOV A2,[A3]\n    ADD A3,#28\n    RET A2\ncepl_chess_fn_incheck:\n    ADD A3,#-24\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV R0,#64\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,[A3+8]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_kingpos\n    MOV [A3+12],R0\n    MOV R0,[A3+12]\n    MOV R1,#64\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_152\n    JMP cepl_chess_if_end_151\ncepl_chess_eq_true_152:\n    MOV R0,#1\n    JMP cepl_chess_fn_incheck_return_18\ncepl_chess_if_end_151:\n    MOV R0,[A3+8]\n    CALL A2,cepl_chess_fn_next\n    MOV [A3+16],R0\n    MOV R0,[A3+12]\n    MOV R1,[A3+16]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_attacked\n    MOV [A3+20],R0\n    MOV R0,[A3+20]\ncepl_chess_fn_incheck_return_18:\n    MOV A2,[A3]\n    ADD A3,#24\n    RET A2\ncepl_chess_fn_pseudo:\n    ADD A3,#-84\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV [A3+16],R2\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+28],R0\n    MOV R0,#0\n    MOV [A3+32],R0\n    MOV R0,#0\n    MOV [A3+36],R0\n    MOV R0,#0\n    MOV [A3+40],R0\n    MOV R0,#0\n    MOV [A3+44],R0\n    MOV R0,#0\n    MOV [A3+48],R0\n    MOV R0,#0\n    MOV [A3+52],R0\n    MOV R0,#0\n    MOV [A3+56],R0\n    MOV R0,#0\n    MOV [A3+60],R0\n    MOV R0,#0\n    MOV [A3+64],R0\n    MOV R0,#0\n    MOV [A3+68],R0\n    MOV R0,#64\n    MOV [A3+72],R0\n    MOV R0,#0\n    MOV [A3+76],R0\n    MOV R0,#0\n    MOV [A3+80],R0\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_154\n    JMP cepl_chess_if_end_153\ncepl_chess_eq_true_154:\n    MOV R0,#0\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_153:\n    MOV R0,[A3+8]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chess_if_else_155\n    JMP cepl_chess_if_end_156\ncepl_chess_if_else_155:\n    MOV R0,#0\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_156:\n    MOV R0,[A3+12]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chess_if_else_157\n    JMP cepl_chess_if_end_158\ncepl_chess_if_else_157:\n    MOV R0,#0\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_158:\n    MOV R0,[A3+8]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+20],R0\n    MOV R0,[A3+20]\n    CALL A2,cepl_chess_fn_owner\n    MOV [A3+28],R0\n    MOV R0,#69\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+64],R0\n    MOV R0,[A3+28]\n    MOV R1,[A3+64]\n    SUB R0,R1\n    JZ R0,cepl_chess_if_end_159\n    MOV R0,#0\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_159:\n    MOV R0,[A3+12]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+24],R0\n    MOV R0,[A3+24]\n    CALL A2,cepl_chess_fn_owner\n    MOV [A3+32],R0\n    MOV R0,[A3+32]\n    MOV R1,[A3+28]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_161\n    JMP cepl_chess_if_end_160\ncepl_chess_eq_true_161:\n    MOV R0,#0\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_160:\n    MOV R0,[A3+24]\n    CALL A2,cepl_chess_fn_type\n    MOV [A3+36],R0\n    MOV R0,[A3+36]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_163\n    JMP cepl_chess_if_end_162\ncepl_chess_eq_true_163:\n    MOV R0,#0\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_162:\n    MOV R0,[A3+20]\n    CALL A2,cepl_chess_fn_type\n    MOV [A3+36],R0\n    MOV R0,[A3+8]\n    CALL A2,cepl_chess_fn_xof\n    MOV [A3+40],R0\n    MOV R0,[A3+8]\n    CALL A2,cepl_chess_fn_yof\n    MOV [A3+44],R0\n    MOV R0,[A3+12]\n    CALL A2,cepl_chess_fn_xof\n    MOV [A3+48],R0\n    MOV R0,[A3+12]\n    CALL A2,cepl_chess_fn_yof\n    MOV [A3+52],R0\n    MOV R0,[A3+40]\n    MOV R1,[A3+48]\n    CALL A2,cepl_chess_fn_absdelta\n    MOV [A3+56],R0\n    MOV R0,[A3+44]\n    MOV R1,[A3+52]\n    CALL A2,cepl_chess_fn_absdelta\n    MOV [A3+60],R0\n    MOV R0,[A3+36]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_165\n    JMP cepl_chess_if_end_164\ncepl_chess_eq_true_165:\n    MOV R0,[A3+28]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_168\n    JMP cepl_chess_if_else_166\ncepl_chess_eq_true_168:\n    MOV R0,[A3+40]\n    MOV R1,[A3+48]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_171\n    JMP cepl_chess_if_else_169\ncepl_chess_eq_true_171:\n    MOV R0,[A3+44]\n    MOV [A3+76],R0\n    MOV A0,A3\n    ADD A0,#76\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    MOV R0,[A3+76]\n    MOV R1,[A3+52]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_173\n    JMP cepl_chess_if_end_172\ncepl_chess_eq_true_173:\n    MOV R0,[A3+24]\n    JZ R0,cepl_chess_eq_zero_true_175\n    JMP cepl_chess_if_end_174\ncepl_chess_eq_zero_true_175:\n    MOV R0,#1\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_174:\ncepl_chess_if_end_172:\n    MOV R0,[A3+44]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_177\n    JMP cepl_chess_if_end_176\ncepl_chess_eq_true_177:\n    MOV R0,[A3+44]\n    MOV [A3+76],R0\n    MOV A0,A3\n    ADD A0,#76\n    MOV R0,[A0]\n    ADD R0,#2\n    MOV [A0],R0\n    MOV R0,[A3+76]\n    MOV R1,[A3+52]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_179\n    JMP cepl_chess_if_end_178\ncepl_chess_eq_true_179:\n    MOV R0,[A3+24]\n    JZ R0,cepl_chess_eq_zero_true_181\n    JMP cepl_chess_if_end_180\ncepl_chess_eq_zero_true_181:\n    MOV R0,[A3+8]\n    MOV [A3+80],R0\n    MOV A0,A3\n    ADD A0,#80\n    MOV R0,[A0]\n    ADD R0,#8\n    MOV [A0],R0\n    MOV R0,[A3+80]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    JZ R0,cepl_chess_eq_zero_true_183\n    JMP cepl_chess_if_end_182\ncepl_chess_eq_zero_true_183:\n    MOV R0,#1\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_182:\ncepl_chess_if_end_180:\ncepl_chess_if_end_178:\ncepl_chess_if_end_176:\n    JMP cepl_chess_if_end_170\ncepl_chess_if_else_169:\n    MOV R0,[A3+56]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_185\n    JMP cepl_chess_if_end_184\ncepl_chess_eq_true_185:\n    MOV R0,[A3+44]\n    MOV [A3+76],R0\n    MOV A0,A3\n    ADD A0,#76\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    MOV R0,[A3+76]\n    MOV R1,[A3+52]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_187\n    JMP cepl_chess_if_end_186\ncepl_chess_eq_true_187:\n    MOV R0,[A3+32]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_189\n    JMP cepl_chess_if_end_188\ncepl_chess_eq_true_189:\n    MOV R0,#1\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_188:\n    MOV R0,[A3+24]\n    JZ R0,cepl_chess_eq_zero_true_191\n    JMP cepl_chess_if_end_190\ncepl_chess_eq_zero_true_191:\n    MOV R0,#68\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+72],R0\n    MOV R0,[A3+72]\n    MOV R1,[A3+12]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_193\n    JMP cepl_chess_if_end_192\ncepl_chess_eq_true_193:\n    MOV R0,#1\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_192:\ncepl_chess_if_end_190:\ncepl_chess_if_end_186:\ncepl_chess_if_end_184:\ncepl_chess_if_end_170:\n    JMP cepl_chess_if_end_167\ncepl_chess_if_else_166:\n    MOV R0,[A3+40]\n    MOV R1,[A3+48]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_196\n    JMP cepl_chess_if_else_194\ncepl_chess_eq_true_196:\n    MOV R0,[A3+44]\n    MOV R1,#1\n    LT R0,R1\n    JZ R0,cepl_chess_if_else_197\n    JMP cepl_chess_if_end_198\ncepl_chess_if_else_197:\n    MOV R0,[A3+44]\n    MOV [A3+76],R0\n    MOV A0,A3\n    ADD A0,#76\n    MOV R0,[A0]\n    ADD R0,#-1\n    MOV [A0],R0\n    MOV R0,[A3+76]\n    MOV R1,[A3+52]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_200\n    JMP cepl_chess_if_end_199\ncepl_chess_eq_true_200:\n    MOV R0,[A3+24]\n    JZ R0,cepl_chess_eq_zero_true_202\n    JMP cepl_chess_if_end_201\ncepl_chess_eq_zero_true_202:\n    MOV R0,#1\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_201:\ncepl_chess_if_end_199:\ncepl_chess_if_end_198:\n    MOV R0,[A3+44]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_204\n    JMP cepl_chess_if_end_203\ncepl_chess_eq_true_204:\n    MOV R0,[A3+44]\n    MOV [A3+76],R0\n    MOV A0,A3\n    ADD A0,#76\n    MOV R0,[A0]\n    ADD R0,#-2\n    MOV [A0],R0\n    MOV R0,[A3+76]\n    MOV R1,[A3+52]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_206\n    JMP cepl_chess_if_end_205\ncepl_chess_eq_true_206:\n    MOV R0,[A3+24]\n    JZ R0,cepl_chess_eq_zero_true_208\n    JMP cepl_chess_if_end_207\ncepl_chess_eq_zero_true_208:\n    MOV R0,[A3+8]\n    MOV [A3+80],R0\n    MOV A0,A3\n    ADD A0,#80\n    MOV R0,[A0]\n    ADD R0,#-8\n    MOV [A0],R0\n    MOV R0,[A3+80]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    JZ R0,cepl_chess_eq_zero_true_210\n    JMP cepl_chess_if_end_209\ncepl_chess_eq_zero_true_210:\n    MOV R0,#1\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_209:\ncepl_chess_if_end_207:\ncepl_chess_if_end_205:\ncepl_chess_if_end_203:\n    JMP cepl_chess_if_end_195\ncepl_chess_if_else_194:\n    MOV R0,[A3+56]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_212\n    JMP cepl_chess_if_end_211\ncepl_chess_eq_true_212:\n    MOV R0,[A3+44]\n    MOV R1,#1\n    LT R0,R1\n    JZ R0,cepl_chess_if_else_213\n    JMP cepl_chess_if_end_214\ncepl_chess_if_else_213:\n    MOV R0,[A3+44]\n    MOV [A3+76],R0\n    MOV A0,A3\n    ADD A0,#76\n    MOV R0,[A0]\n    ADD R0,#-1\n    MOV [A0],R0\n    MOV R0,[A3+76]\n    MOV R1,[A3+52]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_216\n    JMP cepl_chess_if_end_215\ncepl_chess_eq_true_216:\n    MOV R0,[A3+32]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_218\n    JMP cepl_chess_if_end_217\ncepl_chess_eq_true_218:\n    MOV R0,#1\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_217:\n    MOV R0,[A3+24]\n    JZ R0,cepl_chess_eq_zero_true_220\n    JMP cepl_chess_if_end_219\ncepl_chess_eq_zero_true_220:\n    MOV R0,#68\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+72],R0\n    MOV R0,[A3+72]\n    MOV R1,[A3+12]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_222\n    JMP cepl_chess_if_end_221\ncepl_chess_eq_true_222:\n    MOV R0,#1\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_221:\ncepl_chess_if_end_219:\ncepl_chess_if_end_215:\ncepl_chess_if_end_214:\ncepl_chess_if_end_211:\ncepl_chess_if_end_195:\ncepl_chess_if_end_167:\n    MOV R0,#0\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_164:\n    MOV R0,[A3+36]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_224\n    JMP cepl_chess_if_end_223\ncepl_chess_eq_true_224:\n    MOV R0,[A3+56]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_226\n    JMP cepl_chess_if_end_225\ncepl_chess_eq_true_226:\n    MOV R0,[A3+60]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_228\n    JMP cepl_chess_if_end_227\ncepl_chess_eq_true_228:\n    MOV R0,#1\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_227:\ncepl_chess_if_end_225:\n    MOV R0,[A3+56]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_230\n    JMP cepl_chess_if_end_229\ncepl_chess_eq_true_230:\n    MOV R0,[A3+60]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_232\n    JMP cepl_chess_if_end_231\ncepl_chess_eq_true_232:\n    MOV R0,#1\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_231:\ncepl_chess_if_end_229:\n    MOV R0,#0\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_223:\n    MOV R0,[A3+36]\n    MOV R1,#3\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_234\n    JMP cepl_chess_if_end_233\ncepl_chess_eq_true_234:\n    MOV R0,[A3+56]\n    MOV R1,[A3+60]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_236\n    JMP cepl_chess_if_end_235\ncepl_chess_eq_true_236:\n    MOV R0,[A3+56]\n    JZ R0,cepl_chess_if_end_237\n    MOV R0,[A3+40]\n    MOV R1,[A3+44]\n    MOV R2,[A3+48]\n    MOV R3,[A3+52]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_pathclear\n    MOV [A3+68],R0\n    MOV R0,[A3+68]\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_237:\ncepl_chess_if_end_235:\n    MOV R0,#0\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_233:\n    MOV R0,[A3+36]\n    MOV R1,#4\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_239\n    JMP cepl_chess_if_end_238\ncepl_chess_eq_true_239:\n    MOV R0,[A3+56]\n    JZ R0,cepl_chess_eq_zero_true_241\n    JMP cepl_chess_if_end_240\ncepl_chess_eq_zero_true_241:\n    MOV R0,[A3+60]\n    JZ R0,cepl_chess_if_end_242\n    MOV R0,[A3+40]\n    MOV R1,[A3+44]\n    MOV R2,[A3+48]\n    MOV R3,[A3+52]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_pathclear\n    MOV [A3+68],R0\n    MOV R0,[A3+68]\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_242:\ncepl_chess_if_end_240:\n    MOV R0,[A3+60]\n    JZ R0,cepl_chess_eq_zero_true_244\n    JMP cepl_chess_if_end_243\ncepl_chess_eq_zero_true_244:\n    MOV R0,[A3+56]\n    JZ R0,cepl_chess_if_end_245\n    MOV R0,[A3+40]\n    MOV R1,[A3+44]\n    MOV R2,[A3+48]\n    MOV R3,[A3+52]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_pathclear\n    MOV [A3+68],R0\n    MOV R0,[A3+68]\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_245:\ncepl_chess_if_end_243:\n    MOV R0,#0\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_238:\n    MOV R0,[A3+36]\n    MOV R1,#5\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_247\n    JMP cepl_chess_if_end_246\ncepl_chess_eq_true_247:\n    MOV R0,[A3+56]\n    MOV R1,[A3+60]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_249\n    JMP cepl_chess_if_end_248\ncepl_chess_eq_true_249:\n    MOV R0,[A3+56]\n    JZ R0,cepl_chess_if_end_250\n    MOV R0,[A3+40]\n    MOV R1,[A3+44]\n    MOV R2,[A3+48]\n    MOV R3,[A3+52]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_pathclear\n    MOV [A3+68],R0\n    MOV R0,[A3+68]\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_250:\ncepl_chess_if_end_248:\n    MOV R0,[A3+56]\n    JZ R0,cepl_chess_eq_zero_true_252\n    JMP cepl_chess_if_end_251\ncepl_chess_eq_zero_true_252:\n    MOV R0,[A3+60]\n    JZ R0,cepl_chess_if_end_253\n    MOV R0,[A3+40]\n    MOV R1,[A3+44]\n    MOV R2,[A3+48]\n    MOV R3,[A3+52]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_pathclear\n    MOV [A3+68],R0\n    MOV R0,[A3+68]\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_253:\ncepl_chess_if_end_251:\n    MOV R0,[A3+60]\n    JZ R0,cepl_chess_eq_zero_true_255\n    JMP cepl_chess_if_end_254\ncepl_chess_eq_zero_true_255:\n    MOV R0,[A3+56]\n    JZ R0,cepl_chess_if_end_256\n    MOV R0,[A3+40]\n    MOV R1,[A3+44]\n    MOV R2,[A3+48]\n    MOV R3,[A3+52]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_pathclear\n    MOV [A3+68],R0\n    MOV R0,[A3+68]\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_256:\ncepl_chess_if_end_254:\n    MOV R0,#0\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_246:\n    MOV R0,[A3+36]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_258\n    JMP cepl_chess_if_end_257\ncepl_chess_eq_true_258:\n    MOV R0,[A3+56]\n    MOV R1,#2\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_259\n    MOV R0,[A3+60]\n    MOV R1,#2\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_260\n    MOV R0,[A3+56]\n    JZ R0,cepl_chess_if_end_261\n    MOV R0,#1\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_261:\n    MOV R0,[A3+60]\n    JZ R0,cepl_chess_if_end_262\n    MOV R0,#1\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_262:\ncepl_chess_if_end_260:\ncepl_chess_if_end_259:\n    MOV R0,[A3+60]\n    JZ R0,cepl_chess_eq_zero_true_264\n    JMP cepl_chess_if_end_263\ncepl_chess_eq_zero_true_264:\n    MOV R0,[A3+56]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_266\n    JMP cepl_chess_if_end_265\ncepl_chess_eq_true_266:\n    MOV R0,[A3+28]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_269\n    JMP cepl_chess_if_else_267\ncepl_chess_eq_true_269:\n    MOV R0,[A3+8]\n    MOV R1,#4\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_271\n    JMP cepl_chess_if_end_270\ncepl_chess_eq_true_271:\n    MOV R0,[A3+12]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_273\n    JMP cepl_chess_if_end_272\ncepl_chess_eq_true_273:\n    MOV R0,#64\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    JZ R0,cepl_chess_if_end_274\n    MOV R0,#5\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    JZ R0,cepl_chess_eq_zero_true_276\n    JMP cepl_chess_if_end_275\ncepl_chess_eq_zero_true_276:\n    MOV R0,#6\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    JZ R0,cepl_chess_eq_zero_true_278\n    JMP cepl_chess_if_end_277\ncepl_chess_eq_zero_true_278:\n    MOV R0,#7\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    MOV R1,#4\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_280\n    JMP cepl_chess_if_end_279\ncepl_chess_eq_true_280:\n    MOV R0,#4\n    MOV R1,#2\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_attacked\n    MOV [A3+80],R0\n    MOV R0,[A3+80]\n    JZ R0,cepl_chess_eq_zero_true_282\n    JMP cepl_chess_if_end_281\ncepl_chess_eq_zero_true_282:\n    MOV R0,#5\n    MOV R1,#2\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_attacked\n    MOV [A3+80],R0\n    MOV R0,[A3+80]\n    JZ R0,cepl_chess_eq_zero_true_284\n    JMP cepl_chess_if_end_283\ncepl_chess_eq_zero_true_284:\n    MOV R0,#6\n    MOV R1,#2\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_attacked\n    MOV [A3+80],R0\n    MOV R0,[A3+80]\n    JZ R0,cepl_chess_eq_zero_true_286\n    JMP cepl_chess_if_end_285\ncepl_chess_eq_zero_true_286:\n    MOV R0,#1\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_285:\ncepl_chess_if_end_283:\ncepl_chess_if_end_281:\ncepl_chess_if_end_279:\ncepl_chess_if_end_277:\ncepl_chess_if_end_275:\ncepl_chess_if_end_274:\ncepl_chess_if_end_272:\n    MOV R0,[A3+12]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_288\n    JMP cepl_chess_if_end_287\ncepl_chess_eq_true_288:\n    MOV R0,#65\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    JZ R0,cepl_chess_if_end_289\n    MOV R0,#1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    JZ R0,cepl_chess_eq_zero_true_291\n    JMP cepl_chess_if_end_290\ncepl_chess_eq_zero_true_291:\n    MOV R0,#2\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    JZ R0,cepl_chess_eq_zero_true_293\n    JMP cepl_chess_if_end_292\ncepl_chess_eq_zero_true_293:\n    MOV R0,#3\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    JZ R0,cepl_chess_eq_zero_true_295\n    JMP cepl_chess_if_end_294\ncepl_chess_eq_zero_true_295:\n    MOV R0,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    MOV R1,#4\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_297\n    JMP cepl_chess_if_end_296\ncepl_chess_eq_true_297:\n    MOV R0,#4\n    MOV R1,#2\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_attacked\n    MOV [A3+80],R0\n    MOV R0,[A3+80]\n    JZ R0,cepl_chess_eq_zero_true_299\n    JMP cepl_chess_if_end_298\ncepl_chess_eq_zero_true_299:\n    MOV R0,#3\n    MOV R1,#2\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_attacked\n    MOV [A3+80],R0\n    MOV R0,[A3+80]\n    JZ R0,cepl_chess_eq_zero_true_301\n    JMP cepl_chess_if_end_300\ncepl_chess_eq_zero_true_301:\n    MOV R0,#2\n    MOV R1,#2\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_attacked\n    MOV [A3+80],R0\n    MOV R0,[A3+80]\n    JZ R0,cepl_chess_eq_zero_true_303\n    JMP cepl_chess_if_end_302\ncepl_chess_eq_zero_true_303:\n    MOV R0,#1\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_302:\ncepl_chess_if_end_300:\ncepl_chess_if_end_298:\ncepl_chess_if_end_296:\ncepl_chess_if_end_294:\ncepl_chess_if_end_292:\ncepl_chess_if_end_290:\ncepl_chess_if_end_289:\ncepl_chess_if_end_287:\ncepl_chess_if_end_270:\n    JMP cepl_chess_if_end_268\ncepl_chess_if_else_267:\n    MOV R0,[A3+8]\n    MOV R1,#60\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_305\n    JMP cepl_chess_if_end_304\ncepl_chess_eq_true_305:\n    MOV R0,[A3+12]\n    MOV R1,#62\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_307\n    JMP cepl_chess_if_end_306\ncepl_chess_eq_true_307:\n    MOV R0,#66\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    JZ R0,cepl_chess_if_end_308\n    MOV R0,#61\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    JZ R0,cepl_chess_eq_zero_true_310\n    JMP cepl_chess_if_end_309\ncepl_chess_eq_zero_true_310:\n    MOV R0,#62\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    JZ R0,cepl_chess_eq_zero_true_312\n    JMP cepl_chess_if_end_311\ncepl_chess_eq_zero_true_312:\n    MOV R0,#63\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    MOV R1,#12\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_314\n    JMP cepl_chess_if_end_313\ncepl_chess_eq_true_314:\n    MOV R0,#60\n    MOV R1,#1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_attacked\n    MOV [A3+80],R0\n    MOV R0,[A3+80]\n    JZ R0,cepl_chess_eq_zero_true_316\n    JMP cepl_chess_if_end_315\ncepl_chess_eq_zero_true_316:\n    MOV R0,#61\n    MOV R1,#1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_attacked\n    MOV [A3+80],R0\n    MOV R0,[A3+80]\n    JZ R0,cepl_chess_eq_zero_true_318\n    JMP cepl_chess_if_end_317\ncepl_chess_eq_zero_true_318:\n    MOV R0,#62\n    MOV R1,#1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_attacked\n    MOV [A3+80],R0\n    MOV R0,[A3+80]\n    JZ R0,cepl_chess_eq_zero_true_320\n    JMP cepl_chess_if_end_319\ncepl_chess_eq_zero_true_320:\n    MOV R0,#1\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_319:\ncepl_chess_if_end_317:\ncepl_chess_if_end_315:\ncepl_chess_if_end_313:\ncepl_chess_if_end_311:\ncepl_chess_if_end_309:\ncepl_chess_if_end_308:\ncepl_chess_if_end_306:\n    MOV R0,[A3+12]\n    MOV R1,#58\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_322\n    JMP cepl_chess_if_end_321\ncepl_chess_eq_true_322:\n    MOV R0,#67\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    JZ R0,cepl_chess_if_end_323\n    MOV R0,#57\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    JZ R0,cepl_chess_eq_zero_true_325\n    JMP cepl_chess_if_end_324\ncepl_chess_eq_zero_true_325:\n    MOV R0,#58\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    JZ R0,cepl_chess_eq_zero_true_327\n    JMP cepl_chess_if_end_326\ncepl_chess_eq_zero_true_327:\n    MOV R0,#59\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    JZ R0,cepl_chess_eq_zero_true_329\n    JMP cepl_chess_if_end_328\ncepl_chess_eq_zero_true_329:\n    MOV R0,#56\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+76],R0\n    MOV R0,[A3+76]\n    MOV R1,#12\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_331\n    JMP cepl_chess_if_end_330\ncepl_chess_eq_true_331:\n    MOV R0,#60\n    MOV R1,#1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_attacked\n    MOV [A3+80],R0\n    MOV R0,[A3+80]\n    JZ R0,cepl_chess_eq_zero_true_333\n    JMP cepl_chess_if_end_332\ncepl_chess_eq_zero_true_333:\n    MOV R0,#59\n    MOV R1,#1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_attacked\n    MOV [A3+80],R0\n    MOV R0,[A3+80]\n    JZ R0,cepl_chess_eq_zero_true_335\n    JMP cepl_chess_if_end_334\ncepl_chess_eq_zero_true_335:\n    MOV R0,#58\n    MOV R1,#1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_attacked\n    MOV [A3+80],R0\n    MOV R0,[A3+80]\n    JZ R0,cepl_chess_eq_zero_true_337\n    JMP cepl_chess_if_end_336\ncepl_chess_eq_zero_true_337:\n    MOV R0,#1\n    JMP cepl_chess_fn_pseudo_return_19\ncepl_chess_if_end_336:\ncepl_chess_if_end_334:\ncepl_chess_if_end_332:\ncepl_chess_if_end_330:\ncepl_chess_if_end_328:\ncepl_chess_if_end_326:\ncepl_chess_if_end_324:\ncepl_chess_if_end_323:\ncepl_chess_if_end_321:\ncepl_chess_if_end_304:\ncepl_chess_if_end_268:\ncepl_chess_if_end_265:\ncepl_chess_if_end_263:\ncepl_chess_if_end_257:\n    MOV R0,#0\ncepl_chess_fn_pseudo_return_19:\n    MOV A2,[A3]\n    ADD A3,#84\n    RET A2\ncepl_chess_fn_clearcastle:\n    ADD A3,#-12\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV R0,[A3+8]\n    JZ R0,cepl_chess_eq_zero_true_339\n    JMP cepl_chess_if_end_338\ncepl_chess_eq_zero_true_339:\n    MOV R0,#65\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\ncepl_chess_if_end_338:\n    MOV R0,[A3+8]\n    MOV R1,#7\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_341\n    JMP cepl_chess_if_end_340\ncepl_chess_eq_true_341:\n    MOV R0,#64\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\ncepl_chess_if_end_340:\n    MOV R0,[A3+8]\n    MOV R1,#56\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_343\n    JMP cepl_chess_if_end_342\ncepl_chess_eq_true_343:\n    MOV R0,#67\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\ncepl_chess_if_end_342:\n    MOV R0,[A3+8]\n    MOV R1,#63\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_345\n    JMP cepl_chess_if_end_344\ncepl_chess_eq_true_345:\n    MOV R0,#66\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\ncepl_chess_if_end_344:\ncepl_chess_fn_clearcastle_return_20:\n    MOV A2,[A3]\n    ADD A3,#12\n    RET A2\ncepl_chess_fn_applyraw:\n    ADD A3,#-72\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV [A3+16],R2\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+28],R0\n    MOV R0,#0\n    MOV [A3+32],R0\n    MOV R0,#0\n    MOV [A3+36],R0\n    MOV R0,#0\n    MOV [A3+40],R0\n    MOV R0,#0\n    MOV [A3+44],R0\n    MOV R0,#0\n    MOV [A3+48],R0\n    MOV R0,#0\n    MOV [A3+52],R0\n    MOV R0,#64\n    MOV [A3+56],R0\n    MOV R0,#0\n    MOV [A3+60],R0\n    MOV R0,#0\n    MOV [A3+64],R0\n    MOV R0,#0\n    MOV [A3+68],R0\n    MOV R0,[A3+8]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+20],R0\n    MOV R0,[A3+12]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+24],R0\n    MOV R0,[A3+20]\n    CALL A2,cepl_chess_fn_owner\n    MOV [A3+28],R0\n    MOV R0,[A3+20]\n    CALL A2,cepl_chess_fn_type\n    MOV [A3+32],R0\n    MOV R0,[A3+8]\n    CALL A2,cepl_chess_fn_xof\n    MOV [A3+36],R0\n    MOV R0,[A3+8]\n    CALL A2,cepl_chess_fn_yof\n    MOV [A3+40],R0\n    MOV R0,[A3+12]\n    CALL A2,cepl_chess_fn_xof\n    MOV [A3+44],R0\n    MOV R0,[A3+12]\n    CALL A2,cepl_chess_fn_yof\n    MOV [A3+48],R0\n    MOV R0,[A3+36]\n    MOV R1,[A3+44]\n    CALL A2,cepl_chess_fn_absdelta\n    MOV [A3+52],R0\n    MOV R0,[A3+24]\n    JZ R0,cepl_chess_if_end_346\n    MOV R0,[A3+12]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_clearcastle\ncepl_chess_if_end_346:\n    MOV R0,#68\n    MOV R1,#64\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,[A3+32]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_348\n    JMP cepl_chess_if_end_347\ncepl_chess_eq_true_348:\n    MOV R0,[A3+24]\n    JZ R0,cepl_chess_eq_zero_true_350\n    JMP cepl_chess_if_end_349\ncepl_chess_eq_zero_true_350:\n    MOV R0,[A3+52]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_352\n    JMP cepl_chess_if_end_351\ncepl_chess_eq_true_352:\n    MOV R0,#68\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+56],R0\n    MOV R0,[A3+28]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_355\n    JMP cepl_chess_if_else_353\ncepl_chess_eq_true_355:\n    MOV R0,[A3+12]\n    MOV R1,#8\n    LT R0,R1\n    JZ R0,cepl_chess_if_else_356\n    JMP cepl_chess_if_end_357\ncepl_chess_if_else_356:\n    MOV R0,[A3+12]\n    MOV [A3+60],R0\n    MOV A0,A3\n    ADD A0,#60\n    MOV R0,[A0]\n    ADD R0,#-8\n    MOV [A0],R0\n    MOV R0,[A3+60]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+24],R0\n    MOV R0,[A3+24]\n    MOV R1,#9\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_359\n    JMP cepl_chess_if_end_358\ncepl_chess_eq_true_359:\n    MOV R0,[A3+60]\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#9\n    MOV [A3+24],R0\ncepl_chess_if_end_358:\ncepl_chess_if_end_357:\n    JMP cepl_chess_if_end_354\ncepl_chess_if_else_353:\n    MOV R0,[A3+12]\n    MOV [A3+60],R0\n    MOV A0,A3\n    ADD A0,#60\n    MOV R0,[A0]\n    ADD R0,#8\n    MOV [A0],R0\n    MOV R0,[A3+60]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_360\n    MOV R0,[A3+60]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+24],R0\n    MOV R0,[A3+24]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_362\n    JMP cepl_chess_if_end_361\ncepl_chess_eq_true_362:\n    MOV R0,[A3+60]\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#1\n    MOV [A3+24],R0\ncepl_chess_if_end_361:\ncepl_chess_if_end_360:\ncepl_chess_if_end_354:\ncepl_chess_if_end_351:\ncepl_chess_if_end_349:\ncepl_chess_if_end_347:\n    MOV R0,[A3+8]\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,[A3+20]\n    MOV [A3+68],R0\n    MOV R0,[A3+32]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_364\n    JMP cepl_chess_if_end_363\ncepl_chess_eq_true_364:\n    MOV R0,[A3+28]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_367\n    JMP cepl_chess_if_else_365\ncepl_chess_eq_true_367:\n    MOV R0,[A3+48]\n    MOV R1,#7\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_369\n    JMP cepl_chess_if_end_368\ncepl_chess_eq_true_369:\n    MOV R0,[A3+16]\n    MOV R1,#2\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_370\n    MOV R0,#5\n    MOV [A3+16],R0\ncepl_chess_if_end_370:\n    MOV R0,#5\n    MOV R1,[A3+16]\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_371\n    MOV R0,#5\n    MOV [A3+16],R0\ncepl_chess_if_end_371:\n    MOV R0,[A3+16]\n    MOV [A3+68],R0\ncepl_chess_if_end_368:\n    JMP cepl_chess_if_end_366\ncepl_chess_if_else_365:\n    MOV R0,[A3+48]\n    JZ R0,cepl_chess_eq_zero_true_373\n    JMP cepl_chess_if_end_372\ncepl_chess_eq_zero_true_373:\n    MOV R0,[A3+16]\n    MOV R1,#2\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_374\n    MOV R0,#5\n    MOV [A3+16],R0\ncepl_chess_if_end_374:\n    MOV R0,#5\n    MOV R1,[A3+16]\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_375\n    MOV R0,#5\n    MOV [A3+16],R0\ncepl_chess_if_end_375:\n    MOV R0,[A3+16]\n    MOV [A3+68],R0\n    MOV A0,A3\n    ADD A0,#68\n    MOV R0,[A0]\n    ADD R0,#8\n    MOV [A0],R0\ncepl_chess_if_end_372:\ncepl_chess_if_end_366:\ncepl_chess_if_end_363:\n    MOV R0,[A3+12]\n    MOV R1,[A3+68]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,[A3+32]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_377\n    JMP cepl_chess_if_end_376\ncepl_chess_eq_true_377:\n    MOV R0,[A3+28]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_380\n    JMP cepl_chess_if_else_378\ncepl_chess_eq_true_380:\n    MOV R0,#64\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#65\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,[A3+8]\n    MOV R1,#4\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_382\n    JMP cepl_chess_if_end_381\ncepl_chess_eq_true_382:\n    MOV R0,[A3+12]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_384\n    JMP cepl_chess_if_end_383\ncepl_chess_eq_true_384:\n    MOV R0,#7\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#5\n    MOV R1,#4\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\ncepl_chess_if_end_383:\n    MOV R0,[A3+12]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_386\n    JMP cepl_chess_if_end_385\ncepl_chess_eq_true_386:\n    MOV R0,#0\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#3\n    MOV R1,#4\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\ncepl_chess_if_end_385:\ncepl_chess_if_end_381:\n    JMP cepl_chess_if_end_379\ncepl_chess_if_else_378:\n    MOV R0,#66\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#67\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,[A3+8]\n    MOV R1,#60\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_388\n    JMP cepl_chess_if_end_387\ncepl_chess_eq_true_388:\n    MOV R0,[A3+12]\n    MOV R1,#62\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_390\n    JMP cepl_chess_if_end_389\ncepl_chess_eq_true_390:\n    MOV R0,#63\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#61\n    MOV R1,#12\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\ncepl_chess_if_end_389:\n    MOV R0,[A3+12]\n    MOV R1,#58\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_392\n    JMP cepl_chess_if_end_391\ncepl_chess_eq_true_392:\n    MOV R0,#56\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#59\n    MOV R1,#12\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\ncepl_chess_if_end_391:\ncepl_chess_if_end_387:\ncepl_chess_if_end_379:\ncepl_chess_if_end_376:\n    MOV R0,[A3+32]\n    MOV R1,#4\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_394\n    JMP cepl_chess_if_end_393\ncepl_chess_eq_true_394:\n    MOV R0,[A3+8]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_clearcastle\ncepl_chess_if_end_393:\n    MOV R0,[A3+32]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_396\n    JMP cepl_chess_if_end_395\ncepl_chess_eq_true_396:\n    MOV R0,[A3+28]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_399\n    JMP cepl_chess_if_else_397\ncepl_chess_eq_true_399:\n    MOV R0,[A3+40]\n    MOV [A3+60],R0\n    MOV A0,A3\n    ADD A0,#60\n    MOV R0,[A0]\n    ADD R0,#2\n    MOV [A0],R0\n    MOV R0,[A3+60]\n    MOV R1,[A3+48]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_401\n    JMP cepl_chess_if_end_400\ncepl_chess_eq_true_401:\n    MOV R0,[A3+8]\n    MOV [A3+60],R0\n    MOV A0,A3\n    ADD A0,#60\n    MOV R0,[A0]\n    ADD R0,#8\n    MOV [A0],R0\n    MOV R0,#68\n    MOV R1,[A3+60]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\ncepl_chess_if_end_400:\n    JMP cepl_chess_if_end_398\ncepl_chess_if_else_397:\n    MOV R0,[A3+40]\n    MOV R1,#2\n    LT R0,R1\n    JZ R0,cepl_chess_if_else_402\n    JMP cepl_chess_if_end_403\ncepl_chess_if_else_402:\n    MOV R0,[A3+40]\n    MOV [A3+60],R0\n    MOV A0,A3\n    ADD A0,#60\n    MOV R0,[A0]\n    ADD R0,#-2\n    MOV [A0],R0\n    MOV R0,[A3+60]\n    MOV R1,[A3+48]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_405\n    JMP cepl_chess_if_end_404\ncepl_chess_eq_true_405:\n    MOV R0,[A3+8]\n    MOV [A3+60],R0\n    MOV A0,A3\n    ADD A0,#60\n    MOV R0,[A0]\n    ADD R0,#-8\n    MOV [A0],R0\n    MOV R0,#68\n    MOV R1,[A3+60]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\ncepl_chess_if_end_404:\ncepl_chess_if_end_403:\ncepl_chess_if_end_398:\ncepl_chess_if_end_395:\n    MOV R0,#70\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+64],R0\n    MOV R0,[A3+32]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_408\n    JMP cepl_chess_if_else_406\ncepl_chess_eq_true_408:\n    MOV R0,#0\n    MOV [A3+64],R0\n    JMP cepl_chess_if_end_407\ncepl_chess_if_else_406:\n    MOV R0,[A3+24]\n    JZ R0,cepl_chess_if_else_409\n    MOV R0,#0\n    MOV [A3+64],R0\n    JMP cepl_chess_if_end_410\ncepl_chess_if_else_409:\n    MOV A0,A3\n    ADD A0,#64\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\ncepl_chess_if_end_410:\ncepl_chess_if_end_407:\n    MOV R0,#70\n    MOV R1,[A3+64]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV R0,#69\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+60],R0\n    MOV R0,[A3+60]\n    CALL A2,cepl_chess_fn_next\n    MOV [A3+60],R0\n    MOV R0,#69\n    MOV R1,[A3+60]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\ncepl_chess_fn_applyraw_return_21:\n    MOV A2,[A3]\n    ADD A3,#72\n    RET A2\ncepl_chess_fn_copypos:\n    ADD A3,#-20\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV A2,A3\n    ADD A2,#8\n    MOV [A2],A1\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+12],R0\ncepl_chess_while_begin_411:\n    MOV R0,[A3+12]\n    MOV R1,#71\n    LT R0,R1\n    JZ R0,cepl_chess_while_end_412\n    MOV R0,[A3+12]\n    MOV A1,A3\n    ADD A1,#8\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+16],R0\n    MOV R0,[A3+12]\n    MOV R1,[A3+16]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_put\n    MOV A0,A3\n    ADD A0,#12\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chess_while_begin_411\ncepl_chess_while_end_412:\ncepl_chess_fn_copypos_return_22:\n    MOV A2,[A3]\n    ADD A3,#20\n    RET A2\ncepl_chess_fn_legal:\n    ADD A3,#-172\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV [A3+16],R2\n    MOV A0,A3\n    ADD A0,#20\n    MOV R1,#71\n    MOV R2,#0\ncepl_chess_local_fill_413:\n    JZ R1,cepl_chess_local_fill_done_414\n    MOV [A0],R2\n    ADD A0,#2\n    ADD R1,#-1\n    JMP cepl_chess_local_fill_413\ncepl_chess_local_fill_done_414:\n    MOV R0,#0\n    MOV [A3+164],R0\n    MOV R0,#0\n    MOV [A3+168],R0\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    MOV R2,[A3+16]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_pseudo\n    MOV [A3+164],R0\n    MOV R0,[A3+164]\n    JZ R0,cepl_chess_eq_zero_true_416\n    JMP cepl_chess_if_end_415\ncepl_chess_eq_zero_true_416:\n    MOV R0,#0\n    JMP cepl_chess_fn_legal_return_23\ncepl_chess_if_end_415:\n    MOV R0,#69\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+168],R0\n    ADD A3,#-8\n    MOV A0,A3\n    ADD A0,#28\n    MOV A2,A3\n    MOV [A2],A0\n    MOV A1,A3\n    ADD A1,#12\n    MOV A0,[A1]\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV A2,A3\n    MOV A0,[A2]\n    MOV A2,A3\n    ADD A2,#4\n    MOV A1,[A2]\n    CALL A2,cepl_chess_fn_copypos\n    ADD A3,#8\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    MOV R2,[A3+16]\n    MOV A0,A3\n    ADD A0,#20\n    CALL A2,cepl_chess_fn_applyraw\n    MOV R0,[A3+168]\n    MOV A0,A3\n    ADD A0,#20\n    CALL A2,cepl_chess_fn_incheck\n    MOV [A3+164],R0\n    MOV R0,[A3+164]\n    JZ R0,cepl_chess_if_end_417\n    MOV R0,#0\n    JMP cepl_chess_fn_legal_return_23\ncepl_chess_if_end_417:\n    MOV R0,#1\ncepl_chess_fn_legal_return_23:\n    MOV A2,[A3]\n    ADD A3,#172\n    RET A2\ncepl_chess_fn_play:\n    ADD A3,#-24\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV [A3+16],R2\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    MOV R2,[A3+16]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_legal\n    MOV [A3+20],R0\n    MOV R0,[A3+20]\n    JZ R0,cepl_chess_eq_zero_true_419\n    JMP cepl_chess_if_end_418\ncepl_chess_eq_zero_true_419:\n    MOV R0,#0\n    JMP cepl_chess_fn_play_return_24\ncepl_chess_if_end_418:\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    MOV R2,[A3+16]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_applyraw\n    MOV R0,#1\ncepl_chess_fn_play_return_24:\n    MOV A2,[A3]\n    ADD A3,#24\n    RET A2\ncepl_chess_fn_hasmove:\n    ADD A3,#-32\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV R0,#0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+28],R0\n    MOV R0,#69\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+8],R0\ncepl_chess_while_begin_420:\n    MOV R0,[A3+8]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chess_while_end_421\n    MOV R0,[A3+8]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+16],R0\n    MOV R0,[A3+16]\n    CALL A2,cepl_chess_fn_owner\n    MOV [A3+20],R0\n    MOV R0,[A3+20]\n    MOV R1,[A3+24]\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_423\n    JMP cepl_chess_if_end_422\ncepl_chess_eq_true_423:\n    MOV R0,#0\n    MOV [A3+12],R0\ncepl_chess_while_begin_424:\n    MOV R0,[A3+12]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chess_while_end_425\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    MOV R2,#5\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_legal\n    MOV [A3+28],R0\n    MOV R0,[A3+28]\n    JZ R0,cepl_chess_if_end_426\n    MOV R0,#1\n    JMP cepl_chess_fn_hasmove_return_25\ncepl_chess_if_end_426:\n    MOV A0,A3\n    ADD A0,#12\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chess_while_begin_424\ncepl_chess_while_end_425:\ncepl_chess_if_end_422:\n    MOV A0,A3\n    ADD A0,#8\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chess_while_begin_420\ncepl_chess_while_end_421:\n    MOV R0,#0\ncepl_chess_fn_hasmove_return_25:\n    MOV A2,[A3]\n    ADD A3,#32\n    RET A2\ncepl_chess_fn_deadmat:\n    ADD A3,#-52\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV R0,#0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+28],R0\n    MOV R0,#0\n    MOV [A3+32],R0\n    MOV R0,#0\n    MOV [A3+36],R0\n    MOV R0,#0\n    MOV [A3+40],R0\n    MOV R0,#2\n    MOV [A3+44],R0\n    MOV R0,#0\n    MOV [A3+48],R0\n    MOV R0,#0\n    MOV [A3+8],R0\ncepl_chess_while_begin_427:\n    MOV R0,[A3+8]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chess_while_end_428\n    MOV R0,[A3+8]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+12],R0\n    MOV R0,[A3+12]\n    JZ R0,cepl_chess_if_end_429\n    MOV R0,[A3+12]\n    CALL A2,cepl_chess_fn_type\n    MOV [A3+16],R0\n    MOV R0,[A3+16]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_431\n    JMP cepl_chess_if_end_430\ncepl_chess_eq_true_431:\n    MOV R0,#0\n    JMP cepl_chess_fn_deadmat_return_26\ncepl_chess_if_end_430:\n    MOV R0,[A3+16]\n    MOV R1,#4\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_433\n    JMP cepl_chess_if_end_432\ncepl_chess_eq_true_433:\n    MOV R0,#0\n    JMP cepl_chess_fn_deadmat_return_26\ncepl_chess_if_end_432:\n    MOV R0,[A3+16]\n    MOV R1,#5\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_435\n    JMP cepl_chess_if_end_434\ncepl_chess_eq_true_435:\n    MOV R0,#0\n    JMP cepl_chess_fn_deadmat_return_26\ncepl_chess_if_end_434:\n    MOV R0,[A3+16]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_437\n    JMP cepl_chess_if_end_436\ncepl_chess_eq_true_437:\n    MOV A0,A3\n    ADD A0,#36\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    MOV A0,A3\n    ADD A0,#32\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\ncepl_chess_if_end_436:\n    MOV R0,[A3+16]\n    MOV R1,#3\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_439\n    JMP cepl_chess_if_end_438\ncepl_chess_eq_true_439:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    MOV A0,A3\n    ADD A0,#32\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    MOV R0,[A3+8]\n    CALL A2,cepl_chess_fn_xof\n    MOV [A3+20],R0\n    MOV R0,[A3+8]\n    CALL A2,cepl_chess_fn_yof\n    MOV [A3+24],R0\n    MOV R0,[A3+20]\n    MOV [A3+48],R0\n    MOV A0,A3\n    ADD A0,#48\n    MOV R0,[A0]\n    MOV R1,[A3+24]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,[A3+48]\n    MOV R1,#2\n    MOV A1,#ABI_MOD\n    LEA A2,cepl_chess_abi_after_440\n    JMP A1\ncepl_chess_abi_after_440:\n    MOV [A3+48],R0\n    MOV [A3+28],R2\n    MOV R0,[A3+44]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_443\n    JMP cepl_chess_if_else_441\ncepl_chess_eq_true_443:\n    MOV R0,[A3+48]\n    MOV [A3+44],R0\n    JMP cepl_chess_if_end_442\ncepl_chess_if_else_441:\n    MOV R0,[A3+44]\n    MOV R1,[A3+48]\n    SUB R0,R1\n    JZ R0,cepl_chess_if_end_444\n    MOV R0,#3\n    MOV [A3+44],R0\ncepl_chess_if_end_444:\ncepl_chess_if_end_442:\ncepl_chess_if_end_438:\ncepl_chess_if_end_429:\n    MOV A0,A3\n    ADD A0,#8\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chess_while_begin_427\ncepl_chess_while_end_428:\n    MOV R0,[A3+32]\n    JZ R0,cepl_chess_eq_zero_true_446\n    JMP cepl_chess_if_end_445\ncepl_chess_eq_zero_true_446:\n    MOV R0,#1\n    JMP cepl_chess_fn_deadmat_return_26\ncepl_chess_if_end_445:\n    MOV R0,[A3+32]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chess_eq_true_448\n    JMP cepl_chess_if_end_447\ncepl_chess_eq_true_448:\n    MOV R0,#1\n    JMP cepl_chess_fn_deadmat_return_26\ncepl_chess_if_end_447:\n    MOV R0,[A3+36]\n    JZ R0,cepl_chess_eq_zero_true_450\n    JMP cepl_chess_if_end_449\ncepl_chess_eq_zero_true_450:\n    MOV R0,[A3+40]\n    JZ R0,cepl_chess_if_end_451\n    MOV R0,[A3+44]\n    MOV R1,#2\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_452\n    MOV R0,#1\n    JMP cepl_chess_fn_deadmat_return_26\ncepl_chess_if_end_452:\ncepl_chess_if_end_451:\ncepl_chess_if_end_449:\n    MOV R0,#0\ncepl_chess_fn_deadmat_return_26:\n    MOV A2,[A3]\n    ADD A3,#52\n    RET A2\ncepl_chess_fn_gamestate:\n    ADD A3,#-28\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV R0,#0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_hasmove\n    MOV [A3+12],R0\n    MOV R0,[A3+12]\n    JZ R0,cepl_chess_eq_zero_true_454\n    JMP cepl_chess_if_end_453\ncepl_chess_eq_zero_true_454:\n    MOV R0,#69\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+16],R0\n    MOV R0,[A3+16]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_incheck\n    MOV [A3+20],R0\n    MOV R0,[A3+20]\n    JZ R0,cepl_chess_eq_zero_true_456\n    JMP cepl_chess_if_end_455\ncepl_chess_eq_zero_true_456:\n    MOV R0,#3\n    JMP cepl_chess_fn_gamestate_return_27\ncepl_chess_if_end_455:\n    MOV R0,[A3+16]\n    CALL A2,cepl_chess_fn_next\n    MOV [A3+24],R0\n    MOV R0,[A3+24]\n    JMP cepl_chess_fn_gamestate_return_27\ncepl_chess_if_end_453:\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_deadmat\n    MOV [A3+20],R0\n    MOV R0,[A3+20]\n    JZ R0,cepl_chess_if_end_457\n    MOV R0,#5\n    JMP cepl_chess_fn_gamestate_return_27\ncepl_chess_if_end_457:\n    MOV R0,#70\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chess_fn_get\n    MOV [A3+8],R0\n    MOV R0,[A3+8]\n    MOV R1,#100\n    LT R0,R1\n    JZ R0,cepl_chess_if_end_458\n    MOV R0,#0\n    JMP cepl_chess_fn_gamestate_return_27\ncepl_chess_if_end_458:\n    MOV R0,#4\ncepl_chess_fn_gamestate_return_27:\n    MOV A2,[A3]\n    ADD A3,#28\n    RET A2\n","suggestedCommands":[],"fixedSymbols":[],"sdkLexicalProfile":"Shell Grammar compatible 0.6","versionArray":[0,1,2]};
const CHESSAI_PACKAGE={"format":"CePrUgnaLibrary","formatVersion":2,"name":"CHESSAI","version":"0.1.3","uses":[{"name":"CHESS","major":0,"version":"0.1.2"}],"functions":{"THINK":{"name":"THINK","args":["U32","U16"],"ret":"U16","symbol":"cepl_chessai_fn_think","inline":false},"RESET":{"name":"RESET","args":[],"ret":"VOID","symbol":"cepl_chessai_fn_reset","inline":false},"NOTE":{"name":"NOTE","args":["U32"],"ret":"VOID","symbol":"cepl_chessai_fn_note","inline":false},"RECORD":{"name":"RECORD","args":["U16","U16","U16"],"ret":"VOID","symbol":"cepl_chessai_fn_record","inline":false},"REPCOUNT":{"name":"REPCOUNT","args":["U32"],"ret":"U16","symbol":"cepl_chessai_fn_repcount","inline":false},"FROM":{"name":"FROM","args":[],"ret":"U16","symbol":"cepl_chessai_fn_aifromget","inline":false},"TO":{"name":"TO","args":[],"ret":"U16","symbol":"cepl_chessai_fn_aitoget","inline":false},"PROM":{"name":"PROM","args":[],"ret":"U16","symbol":"cepl_chessai_fn_aipromget","inline":false}},"source":"cepl_chessai_fn_reset:\n    MOV R0,#0\n    LEA A1,cepl_chessai_data_aihistcount\n    MOV [A1],R0\n    MOV R0,#64\n    LEA A1,cepl_chessai_data_lastwfrom\n    MOV [A1],R0\n    MOV R0,#64\n    LEA A1,cepl_chessai_data_lastwto\n    MOV [A1],R0\n    MOV R0,#64\n    LEA A1,cepl_chessai_data_lastbfrom\n    MOV [A1],R0\n    MOV R0,#64\n    LEA A1,cepl_chessai_data_lastbto\n    MOV [A1],R0\ncepl_chessai_fn_reset_return_0:\n    RET A2\ncepl_chessai_fn_record:\n    ADD A3,#-12\n    MOV [A3],R0\n    MOV [A3+4],R1\n    MOV [A3+8],R2\n    MOV R0,[A3]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_28\n    JMP cepl_chessai_if_else_26\ncepl_chessai_eq_true_28:\n    MOV R0,[A3+4]\n    LEA A1,cepl_chessai_data_lastwfrom\n    MOV [A1],R0\n    MOV R0,[A3+8]\n    LEA A1,cepl_chessai_data_lastwto\n    MOV [A1],R0\n    JMP cepl_chessai_if_end_27\ncepl_chessai_if_else_26:\n    MOV R0,[A3]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_30\n    JMP cepl_chessai_if_end_29\ncepl_chessai_eq_true_30:\n    MOV R0,[A3+4]\n    LEA A1,cepl_chessai_data_lastbfrom\n    MOV [A1],R0\n    MOV R0,[A3+8]\n    LEA A1,cepl_chessai_data_lastbto\n    MOV [A1],R0\ncepl_chessai_if_end_29:\ncepl_chessai_if_end_27:\ncepl_chessai_fn_record_return_1:\n    ADD A3,#12\n    RET A2\ncepl_chessai_fn_epkey:\n    ADD A3,#-36\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV R0,#64\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+28],R0\n    MOV R0,#0\n    MOV [A3+32],R0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS EP A0\n    MOV [A3+8],R0\n    MOV R0,[A3+8]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chessai_if_else_31\n    JMP cepl_chessai_if_end_32\ncepl_chessai_if_else_31:\n    MOV R0,#64\n    JMP cepl_chessai_fn_epkey_return_2\ncepl_chessai_if_end_32:\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS TURN A0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\ncepl_chessai_while_begin_33:\n    MOV R0,[A3+16]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chessai_while_end_34\n    MOV R0,[A3+16]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS PIECE A0 R0\n    MOV [A3+20],R0\n    MOV R0,[A3+20]\n    CHESS OWNER R0\n    MOV [A3+24],R0\n    MOV R0,[A3+24]\n    MOV R1,[A3+12]\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_36\n    JMP cepl_chessai_if_end_35\ncepl_chessai_eq_true_36:\n    MOV R0,[A3+20]\n    CHESS TYPE R0\n    MOV [A3+28],R0\n    MOV R0,[A3+28]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_38\n    JMP cepl_chessai_if_end_37\ncepl_chessai_eq_true_38:\n    MOV R0,[A3+16]\n    MOV R1,[A3+8]\n    MOV R2,#5\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS LEGAL A0 R0 R1 R2\n    MOV [A3+32],R0\n    MOV R0,[A3+32]\n    JZ R0,cepl_chessai_if_end_39\n    MOV R0,[A3+8]\n    JMP cepl_chessai_fn_epkey_return_2\ncepl_chessai_if_end_39:\ncepl_chessai_if_end_37:\ncepl_chessai_if_end_35:\n    MOV A0,A3\n    ADD A0,#16\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chessai_while_begin_33\ncepl_chessai_while_end_34:\n    MOV R0,#64\ncepl_chessai_fn_epkey_return_2:\n    MOV A2,[A3]\n    ADD A3,#36\n    RET A2\ncepl_chessai_fn_sigword:\n    ADD A3,#-40\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#1\n    MOV [A3+28],R0\n    MOV R0,#0\n    MOV [A3+32],R0\n    MOV R0,#0\n    MOV [A3+36],R0\n    MOV R0,[A3+8]\n    MOV R1,#16\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_40\n    MOV R0,[A3+8]\n    MOV [A3+12],R0\n    MOV A0,A3\n    ADD A0,#12\n    MOV R0,[A0]\n    ADD R0,R0\n    ADD R0,R0\n    MOV [A0],R0\n    MOV R0,#0\n    MOV [A3+32],R0\ncepl_chessai_while_begin_41:\n    MOV R0,[A3+32]\n    MOV R1,#4\n    LT R0,R1\n    JZ R0,cepl_chessai_while_end_42\n    MOV R0,[A3+12]\n    MOV [A3+16],R0\n    MOV A0,A3\n    ADD A0,#16\n    MOV R0,[A0]\n    MOV R1,[A3+32]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,[A3+16]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS PIECE A0 R0\n    MOV [A3+20],R0\n    MOV R0,[A3+20]\n    MOV [A3+36],R0\n    MOV R0,[A3+36]\n    MOV R1,[A3+28]\n    MOV A1,#ABI_MUL\n    LEA A2,cepl_chessai_abi_after_43\n    JMP A1\ncepl_chessai_abi_after_43:\n    MOV [A3+36],R0\n    MOV A0,A3\n    ADD A0,#24\n    MOV R0,[A0]\n    MOV R1,[A3+36]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV A0,A3\n    ADD A0,#28\n    MOV R0,[A0]\n    ADD R0,R0\n    ADD R0,R0\n    ADD R0,R0\n    ADD R0,R0\n    MOV [A0],R0\n    MOV A0,A3\n    ADD A0,#32\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chessai_while_begin_41\ncepl_chessai_while_end_42:\n    MOV R0,[A3+24]\n    JMP cepl_chessai_fn_sigword_return_3\ncepl_chessai_if_end_40:\n    MOV R0,[A3+8]\n    MOV R1,#16\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_45\n    JMP cepl_chessai_if_end_44\ncepl_chessai_eq_true_45:\n    MOV R0,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS RIGHT A0 R0\n    MOV [A3+36],R0\n    MOV A0,A3\n    ADD A0,#24\n    MOV R0,[A0]\n    MOV R1,[A3+36]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,#1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS RIGHT A0 R0\n    MOV [A3+36],R0\n    MOV A0,A3\n    ADD A0,#36\n    MOV R0,[A0]\n    ADD R0,R0\n    MOV [A0],R0\n    MOV A0,A3\n    ADD A0,#24\n    MOV R0,[A0]\n    MOV R1,[A3+36]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,#2\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS RIGHT A0 R0\n    MOV [A3+36],R0\n    MOV A0,A3\n    ADD A0,#36\n    MOV R0,[A0]\n    ADD R0,R0\n    ADD R0,R0\n    MOV [A0],R0\n    MOV A0,A3\n    ADD A0,#24\n    MOV R0,[A0]\n    MOV R1,[A3+36]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,#3\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS RIGHT A0 R0\n    MOV [A3+36],R0\n    MOV A0,A3\n    ADD A0,#36\n    MOV R0,[A0]\n    ADD R0,R0\n    ADD R0,R0\n    ADD R0,R0\n    MOV [A0],R0\n    MOV A0,A3\n    ADD A0,#24\n    MOV R0,[A0]\n    MOV R1,[A3+36]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS TURN A0\n    MOV [A3+36],R0\n    MOV A0,A3\n    ADD A0,#36\n    MOV R0,[A0]\n    ADD R0,#-1\n    MOV [A0],R0\n    MOV A0,A3\n    ADD A0,#36\n    MOV R0,[A0]\n    ADD R0,R0\n    ADD R0,R0\n    ADD R0,R0\n    ADD R0,R0\n    MOV [A0],R0\n    MOV A0,A3\n    ADD A0,#24\n    MOV R0,[A0]\n    MOV R1,[A3+36]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,[A3+24]\n    JMP cepl_chessai_fn_sigword_return_3\ncepl_chessai_if_end_44:\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_epkey\n    MOV [A3+24],R0\n    MOV R0,[A3+24]\ncepl_chessai_fn_sigword_return_3:\n    MOV A2,[A3]\n    ADD A3,#40\n    RET A2\ncepl_chessai_fn_note:\n    ADD A3,#-28\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV R0,#0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS HALFMOVE A0\n    MOV [A3+8],R0\n    MOV R0,[A3+8]\n    JZ R0,cepl_chessai_eq_zero_true_47\n    JMP cepl_chessai_if_end_46\ncepl_chessai_eq_zero_true_47:\n    LEA A0,cepl_chessai_data_aihistcount\n    MOV R0,[A0]\n    JZ R0,cepl_chessai_if_end_48\n    MOV R0,#0\n    LEA A1,cepl_chessai_data_aihistcount\n    MOV [A1],R0\ncepl_chessai_if_end_48:\ncepl_chessai_if_end_46:\n    LEA A0,cepl_chessai_data_aihistcount\n    MOV R0,[A0]\n    MOV R1,#101\n    LT R0,R1\n    JZ R0,cepl_chessai_if_else_49\n    JMP cepl_chessai_if_end_50\ncepl_chessai_if_else_49:\n    JMP cepl_chessai_fn_note_return_4\ncepl_chessai_if_end_50:\n    LEA A0,cepl_chessai_data_aihistcount\n    MOV R0,[A0]\n    MOV [A3+12],R0\n    MOV A0,A3\n    ADD A0,#12\n    MOV R0,[A0]\n    MOV R1,R0\n    MOV R0,#0\n    ADD R1,R1\n    ADD R0,R1\n    ADD R1,R1\n    ADD R1,R1\n    ADD R1,R1\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,#0\n    MOV [A3+16],R0\ncepl_chessai_while_begin_51:\n    MOV R0,[A3+16]\n    MOV R1,#18\n    LT R0,R1\n    JZ R0,cepl_chessai_while_end_52\n    MOV R0,[A3+16]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_sigword\n    MOV [A3+24],R0\n    MOV R0,[A3+12]\n    MOV [A3+20],R0\n    MOV A0,A3\n    ADD A0,#20\n    MOV R0,[A0]\n    MOV R1,[A3+16]\n    ADD R0,R1\n    MOV [A0],R0\n    LEA A0,cepl_chessai_array_aihistory\n    MOV R1,[A3+20]\n    ADD A0,R1\n    ADD A0,R1\n    MOV R0,[A3+24]\n    MOV [A0],R0\n    MOV A0,A3\n    ADD A0,#16\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chessai_while_begin_51\ncepl_chessai_while_end_52:\n    LEA A0,cepl_chessai_data_aihistcount\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\ncepl_chessai_fn_note_return_4:\n    MOV A2,[A3]\n    ADD A3,#28\n    RET A2\ncepl_chessai_fn_repcount:\n    ADD A3,#-76\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV A0,A3\n    ADD A0,#8\n    MOV R1,#18\n    MOV R2,#0\ncepl_chessai_local_fill_53:\n    JZ R1,cepl_chessai_local_fill_done_54\n    MOV [A0],R2\n    ADD A0,#2\n    ADD R1,#-1\n    JMP cepl_chessai_local_fill_53\ncepl_chessai_local_fill_done_54:\n    MOV R0,#0\n    MOV [A3+44],R0\n    MOV R0,#0\n    MOV [A3+48],R0\n    MOV R0,#0\n    MOV [A3+52],R0\n    MOV R0,#0\n    MOV [A3+56],R0\n    MOV R0,#0\n    MOV [A3+60],R0\n    MOV R0,#0\n    MOV [A3+64],R0\n    MOV R0,#0\n    MOV [A3+68],R0\n    MOV R0,#0\n    MOV [A3+72],R0\n    MOV R0,#0\n    MOV [A3+44],R0\ncepl_chessai_while_begin_55:\n    MOV R0,[A3+44]\n    MOV R1,#18\n    LT R0,R1\n    JZ R0,cepl_chessai_while_end_56\n    MOV R0,[A3+44]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_sigword\n    MOV [A3+48],R0\n    MOV A0,A3\n    ADD A0,#8\n    MOV R1,[A3+44]\n    ADD A0,R1\n    ADD A0,R1\n    MOV R0,[A3+48]\n    MOV [A0],R0\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chessai_while_begin_55\ncepl_chessai_while_end_56:\n    MOV R0,#0\n    MOV [A3+52],R0\ncepl_chessai_while_begin_57:\n    MOV R0,[A3+52]\n    LEA A1,cepl_chessai_data_aihistcount\n    MOV R1,[A1]\n    LT R0,R1\n    JZ R0,cepl_chessai_while_end_58\n    MOV R0,[A3+52]\n    MOV [A3+56],R0\n    MOV A0,A3\n    ADD A0,#56\n    MOV R0,[A0]\n    MOV R1,R0\n    MOV R0,#0\n    ADD R1,R1\n    ADD R0,R1\n    ADD R1,R1\n    ADD R1,R1\n    ADD R1,R1\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,#1\n    MOV [A3+68],R0\n    MOV R0,#0\n    MOV [A3+44],R0\ncepl_chessai_while_begin_59:\n    MOV R0,[A3+44]\n    MOV R1,#18\n    LT R0,R1\n    JZ R0,cepl_chessai_while_end_60\n    MOV R0,[A3+68]\n    JZ R0,cepl_chessai_if_end_61\n    MOV R0,[A3+56]\n    MOV [A3+60],R0\n    MOV A0,A3\n    ADD A0,#60\n    MOV R0,[A0]\n    MOV R1,[A3+44]\n    ADD R0,R1\n    MOV [A0],R0\n    LEA A0,cepl_chessai_array_aihistory\n    MOV R1,[A3+60]\n    ADD A0,R1\n    ADD A0,R1\n    MOV R0,[A0]\n    MOV [A3+64],R0\n    MOV A0,A3\n    ADD A0,#8\n    MOV R1,[A3+44]\n    ADD A0,R1\n    ADD A0,R1\n    MOV R0,[A0]\n    MOV [A3+48],R0\n    MOV R0,[A3+64]\n    MOV R1,[A3+48]\n    SUB R0,R1\n    JZ R0,cepl_chessai_if_end_62\n    MOV R0,#0\n    MOV [A3+68],R0\ncepl_chessai_if_end_62:\ncepl_chessai_if_end_61:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chessai_while_begin_59\ncepl_chessai_while_end_60:\n    MOV R0,[A3+68]\n    JZ R0,cepl_chessai_if_end_63\n    MOV A0,A3\n    ADD A0,#72\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\ncepl_chessai_if_end_63:\n    MOV A0,A3\n    ADD A0,#52\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chessai_while_begin_57\ncepl_chessai_while_end_58:\n    MOV R0,[A3+72]\ncepl_chessai_fn_repcount_return_5:\n    MOV A2,[A3]\n    ADD A3,#76\n    RET A2\ncepl_chessai_fn_get:\n    ADD A3,#-20\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV A0,#0\n    MOV A1,A3\n    ADD A1,#12\n    MOV [A1],A0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    MOV A1,A3\n    ADD A1,#12\n    MOV [A1],A0\n    MOV A0,A3\n    ADD A0,#8\n    MOV R0,[A0]\n    ADD R0,R0\n    MOV [A0],R0\n    MOV R1,[A3+8]\n    MOV A1,A3\n    ADD A1,#12\n    MOV A0,[A1]\n    MOV R2,R1\n    MOV R3,#0x8000\n    LT R2,R3\n    JZ R2,cepl_chessai_addr_u16_low_64\n    ADD A0,R1\n    JMP cepl_chessai_addr_u16_done_65\ncepl_chessai_addr_u16_low_64:\n    ADD R1,#-32768\n    ADD A0,#16384\n    ADD A0,#16384\n    ADD A0,R1\ncepl_chessai_addr_u16_done_65:\n    MOV [A1],A0\n    MOV A1,A3\n    ADD A1,#12\n    MOV A0,[A1]\n    MOV R0,[A0]\n    MOV [A3+16],R0\n    MOV R0,[A3+16]\ncepl_chessai_fn_get_return_6:\n    MOV A2,[A3]\n    ADD A3,#20\n    RET A2\ncepl_chessai_fn_put:\n    ADD A3,#-20\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV A0,#0\n    MOV A1,A3\n    ADD A1,#16\n    MOV [A1],A0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    MOV A1,A3\n    ADD A1,#16\n    MOV [A1],A0\n    MOV A0,A3\n    ADD A0,#8\n    MOV R0,[A0]\n    ADD R0,R0\n    MOV [A0],R0\n    MOV R1,[A3+8]\n    MOV A1,A3\n    ADD A1,#16\n    MOV A0,[A1]\n    MOV R2,R1\n    MOV R3,#0x8000\n    LT R2,R3\n    JZ R2,cepl_chessai_addr_u16_low_66\n    ADD A0,R1\n    JMP cepl_chessai_addr_u16_done_67\ncepl_chessai_addr_u16_low_66:\n    ADD R1,#-32768\n    ADD A0,#16384\n    ADD A0,#16384\n    ADD A0,R1\ncepl_chessai_addr_u16_done_67:\n    MOV [A1],A0\n    MOV A1,A3\n    ADD A1,#16\n    MOV A0,[A1]\n    MOV R0,[A3+12]\n    MOV [A0],R0\ncepl_chessai_fn_put_return_7:\n    MOV A2,[A3]\n    ADD A3,#20\n    RET A2\ncepl_chessai_fn_copy:\n    ADD A3,#-20\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV A2,A3\n    ADD A2,#8\n    MOV [A2],A1\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+12],R0\ncepl_chessai_while_begin_68:\n    MOV R0,[A3+12]\n    MOV R1,#71\n    LT R0,R1\n    JZ R0,cepl_chessai_while_end_69\n    MOV R0,[A3+12]\n    MOV A1,A3\n    ADD A1,#8\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_get\n    MOV [A3+16],R0\n    MOV R0,[A3+12]\n    MOV R1,[A3+16]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_put\n    MOV A0,A3\n    ADD A0,#12\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chessai_while_begin_68\ncepl_chessai_while_end_69:\ncepl_chessai_fn_copy_return_8:\n    MOV A2,[A3]\n    ADD A3,#20\n    RET A2\ncepl_chessai_fn_xof:\n    ADD A3,#-16\n    MOV [A3],A2\n    MOV [A3+4],R0\n    MOV R0,#0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,[A3+4]\n    MOV [A3+8],R0\n    MOV R0,[A3+8]\n    MOV R1,#8\n    MOV A1,#ABI_MOD\n    LEA A2,cepl_chessai_abi_after_70\n    JMP A1\ncepl_chessai_abi_after_70:\n    MOV [A3+8],R0\n    MOV [A3+12],R2\n    MOV R0,[A3+8]\ncepl_chessai_fn_xof_return_9:\n    MOV A2,[A3]\n    ADD A3,#16\n    RET A2\ncepl_chessai_fn_yof:\n    ADD A3,#-16\n    MOV [A3],A2\n    MOV [A3+4],R0\n    MOV R0,#0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,[A3+4]\n    MOV [A3+8],R0\n    MOV R0,[A3+8]\n    MOV R1,#8\n    MOV A1,#ABI_DIV\n    LEA A2,cepl_chessai_abi_after_71\n    JMP A1\ncepl_chessai_abi_after_71:\n    MOV [A3+8],R0\n    MOV [A3+12],R2\n    MOV R0,[A3+8]\ncepl_chessai_fn_yof_return_10:\n    MOV A2,[A3]\n    ADD A3,#16\n    RET A2\ncepl_chessai_fn_kingpos:\n    ADD A3,#-28\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+12],R0\ncepl_chessai_while_begin_72:\n    MOV R0,[A3+12]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chessai_while_end_73\n    MOV R0,[A3+12]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS PIECE A0 R0\n    MOV [A3+16],R0\n    MOV R0,[A3+16]\n    CHESS OWNER R0\n    MOV [A3+20],R0\n    MOV R0,[A3+20]\n    MOV R1,[A3+8]\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_75\n    JMP cepl_chessai_if_end_74\ncepl_chessai_eq_true_75:\n    MOV R0,[A3+16]\n    CHESS TYPE R0\n    MOV [A3+24],R0\n    MOV R0,[A3+24]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_77\n    JMP cepl_chessai_if_end_76\ncepl_chessai_eq_true_77:\n    MOV R0,[A3+12]\n    JMP cepl_chessai_fn_kingpos_return_11\ncepl_chessai_if_end_76:\ncepl_chessai_if_end_74:\n    MOV A0,A3\n    ADD A0,#12\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chessai_while_begin_72\ncepl_chessai_while_end_73:\n    MOV R0,#64\ncepl_chessai_fn_kingpos_return_11:\n    MOV A2,[A3]\n    ADD A3,#28\n    RET A2\ncepl_chessai_fn_finishmode:\n    ADD A3,#-36\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+28],R0\n    MOV R0,#0\n    MOV [A3+32],R0\n    MOV R0,[A3+8]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_80\n    JMP cepl_chessai_if_else_78\ncepl_chessai_eq_true_80:\n    MOV R0,#2\n    MOV [A3+12],R0\n    JMP cepl_chessai_if_end_79\ncepl_chessai_if_else_78:\n    MOV R0,#1\n    MOV [A3+12],R0\ncepl_chessai_if_end_79:\n    MOV R0,#0\n    MOV [A3+16],R0\ncepl_chessai_while_begin_81:\n    MOV R0,[A3+16]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chessai_while_end_82\n    MOV R0,[A3+16]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS PIECE A0 R0\n    MOV [A3+20],R0\n    MOV R0,[A3+20]\n    JZ R0,cepl_chessai_if_end_83\n    MOV R0,[A3+20]\n    CHESS OWNER R0\n    MOV [A3+24],R0\n    MOV R0,[A3+20]\n    CHESS TYPE R0\n    MOV [A3+28],R0\n    MOV R0,[A3+24]\n    MOV R1,[A3+12]\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_86\n    JMP cepl_chessai_if_else_84\ncepl_chessai_eq_true_86:\n    MOV R0,[A3+28]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chessai_if_end_87\n    MOV R0,#0\n    JMP cepl_chessai_fn_finishmode_return_12\ncepl_chessai_if_end_87:\n    JMP cepl_chessai_if_end_85\ncepl_chessai_if_else_84:\n    MOV R0,[A3+24]\n    MOV R1,[A3+8]\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_89\n    JMP cepl_chessai_if_end_88\ncepl_chessai_eq_true_89:\n    MOV R0,[A3+28]\n    MOV R1,#4\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_91\n    JMP cepl_chessai_if_end_90\ncepl_chessai_eq_true_91:\n    MOV R0,#1\n    MOV [A3+32],R0\ncepl_chessai_if_end_90:\n    MOV R0,[A3+28]\n    MOV R1,#5\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_93\n    JMP cepl_chessai_if_end_92\ncepl_chessai_eq_true_93:\n    MOV R0,#1\n    MOV [A3+32],R0\ncepl_chessai_if_end_92:\ncepl_chessai_if_end_88:\ncepl_chessai_if_end_85:\ncepl_chessai_if_end_83:\n    MOV A0,A3\n    ADD A0,#16\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chessai_while_begin_81\ncepl_chessai_while_end_82:\n    MOV R0,[A3+32]\ncepl_chessai_fn_finishmode_return_12:\n    MOV A2,[A3]\n    ADD A3,#36\n    RET A2\ncepl_chessai_fn_kingdist:\n    ADD A3,#-36\n    MOV [A3],A2\n    MOV [A3+4],R0\n    MOV [A3+8],R1\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+28],R0\n    MOV R0,#0\n    MOV [A3+32],R0\n    MOV R0,[A3+4]\n    CALL A2,cepl_chessai_fn_xof\n    MOV [A3+12],R0\n    MOV R0,[A3+4]\n    CALL A2,cepl_chessai_fn_yof\n    MOV [A3+16],R0\n    MOV R0,[A3+8]\n    CALL A2,cepl_chessai_fn_xof\n    MOV [A3+20],R0\n    MOV R0,[A3+8]\n    CALL A2,cepl_chessai_fn_yof\n    MOV [A3+24],R0\n    MOV R0,[A3+12]\n    MOV R1,[A3+20]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_else_94\n    MOV R0,[A3+20]\n    MOV [A3+28],R0\n    MOV A0,A3\n    ADD A0,#28\n    MOV R0,[A0]\n    MOV R1,[A3+12]\n    SUB R0,R1\n    MOV [A0],R0\n    JMP cepl_chessai_if_end_95\ncepl_chessai_if_else_94:\n    MOV R0,[A3+12]\n    MOV [A3+28],R0\n    MOV A0,A3\n    ADD A0,#28\n    MOV R0,[A0]\n    MOV R1,[A3+20]\n    SUB R0,R1\n    MOV [A0],R0\ncepl_chessai_if_end_95:\n    MOV R0,[A3+16]\n    MOV R1,[A3+24]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_else_96\n    MOV R0,[A3+24]\n    MOV [A3+32],R0\n    MOV A0,A3\n    ADD A0,#32\n    MOV R0,[A0]\n    MOV R1,[A3+16]\n    SUB R0,R1\n    MOV [A0],R0\n    JMP cepl_chessai_if_end_97\ncepl_chessai_if_else_96:\n    MOV R0,[A3+16]\n    MOV [A3+32],R0\n    MOV A0,A3\n    ADD A0,#32\n    MOV R0,[A0]\n    MOV R1,[A3+24]\n    SUB R0,R1\n    MOV [A0],R0\ncepl_chessai_if_end_97:\n    MOV R0,[A3+28]\n    MOV R1,[A3+32]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_98\n    MOV R0,[A3+32]\n    JMP cepl_chessai_fn_kingdist_return_13\ncepl_chessai_if_end_98:\n    MOV R0,[A3+28]\ncepl_chessai_fn_kingdist_return_13:\n    MOV A2,[A3]\n    ADD A3,#36\n    RET A2\ncepl_chessai_fn_edgedepth:\n    ADD A3,#-24\n    MOV [A3],A2\n    MOV [A3+4],R0\n    MOV R0,#0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,[A3+4]\n    CALL A2,cepl_chessai_fn_xof\n    MOV [A3+8],R0\n    MOV R0,[A3+4]\n    CALL A2,cepl_chessai_fn_yof\n    MOV [A3+12],R0\n    MOV R0,[A3+8]\n    MOV [A3+20],R0\n    MOV R0,#7\n    MOV [A3+16],R0\n    MOV A0,A3\n    ADD A0,#16\n    MOV R0,[A0]\n    MOV R1,[A3+8]\n    SUB R0,R1\n    MOV [A0],R0\n    MOV R0,[A3+16]\n    MOV R1,[A3+20]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_99\n    MOV R0,[A3+16]\n    MOV [A3+20],R0\ncepl_chessai_if_end_99:\n    MOV R0,[A3+12]\n    MOV R1,[A3+20]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_100\n    MOV R0,[A3+12]\n    MOV [A3+20],R0\ncepl_chessai_if_end_100:\n    MOV R0,#7\n    MOV [A3+16],R0\n    MOV A0,A3\n    ADD A0,#16\n    MOV R0,[A0]\n    MOV R1,[A3+12]\n    SUB R0,R1\n    MOV [A0],R0\n    MOV R0,[A3+16]\n    MOV R1,[A3+20]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_101\n    MOV R0,[A3+16]\n    MOV [A3+20],R0\ncepl_chessai_if_end_101:\n    MOV R0,[A3+20]\ncepl_chessai_fn_edgedepth_return_14:\n    MOV A2,[A3]\n    ADD A3,#24\n    RET A2\ncepl_chessai_fn_klegal:\n    ADD A3,#-28\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV [A3+16],R2\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,[A3+16]\n    MOV [A3+20],R0\n    MOV A0,A3\n    ADD A0,#20\n    MOV R0,[A0]\n    ADD R0,R0\n    ADD R0,R0\n    ADD R0,R0\n    MOV [A0],R0\n    MOV A0,A3\n    ADD A0,#20\n    MOV R0,[A0]\n    MOV R1,[A3+12]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,[A3+8]\n    MOV R1,[A3+20]\n    MOV R2,#5\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS LEGAL A0 R0 R1 R2\n    MOV [A3+24],R0\n    MOV R0,[A3+24]\ncepl_chessai_fn_klegal_return_15:\n    MOV A2,[A3]\n    ADD A3,#28\n    RET A2\ncepl_chessai_fn_kingmob:\n    ADD A3,#-40\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV R0,#64\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+28],R0\n    MOV R0,#0\n    MOV [A3+32],R0\n    MOV R0,#0\n    MOV [A3+36],R0\n    MOV R0,[A3+8]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_kingpos\n    MOV [A3+12],R0\n    MOV R0,[A3+12]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chessai_if_else_102\n    JMP cepl_chessai_if_end_103\ncepl_chessai_if_else_102:\n    MOV R0,#0\n    JMP cepl_chessai_fn_kingmob_return_16\ncepl_chessai_if_end_103:\n    MOV R0,[A3+12]\n    CALL A2,cepl_chessai_fn_xof\n    MOV [A3+16],R0\n    MOV R0,[A3+12]\n    CALL A2,cepl_chessai_fn_yof\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV R1,[A3+20]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_104\n    MOV R0,[A3+20]\n    MOV [A3+28],R0\n    MOV A0,A3\n    ADD A0,#28\n    MOV R0,[A0]\n    ADD R0,#-1\n    MOV [A0],R0\n    MOV R0,#0\n    MOV R1,[A3+16]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_105\n    MOV R0,[A3+16]\n    MOV [A3+24],R0\n    MOV A0,A3\n    ADD A0,#24\n    MOV R0,[A0]\n    ADD R0,#-1\n    MOV [A0],R0\n    MOV R0,[A3+12]\n    MOV R1,[A3+24]\n    MOV R2,[A3+28]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_klegal\n    MOV [A3+32],R0\n    MOV A0,A3\n    ADD A0,#36\n    MOV R0,[A0]\n    MOV R1,[A3+32]\n    ADD R0,R1\n    MOV [A0],R0\ncepl_chessai_if_end_105:\n    MOV R0,[A3+12]\n    MOV R1,[A3+16]\n    MOV R2,[A3+28]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_klegal\n    MOV [A3+32],R0\n    MOV A0,A3\n    ADD A0,#36\n    MOV R0,[A0]\n    MOV R1,[A3+32]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,[A3+16]\n    MOV R1,#7\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_106\n    MOV R0,[A3+16]\n    MOV [A3+24],R0\n    MOV A0,A3\n    ADD A0,#24\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    MOV R0,[A3+12]\n    MOV R1,[A3+24]\n    MOV R2,[A3+28]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_klegal\n    MOV [A3+32],R0\n    MOV A0,A3\n    ADD A0,#36\n    MOV R0,[A0]\n    MOV R1,[A3+32]\n    ADD R0,R1\n    MOV [A0],R0\ncepl_chessai_if_end_106:\ncepl_chessai_if_end_104:\n    MOV R0,#0\n    MOV R1,[A3+16]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_107\n    MOV R0,[A3+16]\n    MOV [A3+24],R0\n    MOV A0,A3\n    ADD A0,#24\n    MOV R0,[A0]\n    ADD R0,#-1\n    MOV [A0],R0\n    MOV R0,[A3+12]\n    MOV R1,[A3+24]\n    MOV R2,[A3+20]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_klegal\n    MOV [A3+32],R0\n    MOV A0,A3\n    ADD A0,#36\n    MOV R0,[A0]\n    MOV R1,[A3+32]\n    ADD R0,R1\n    MOV [A0],R0\ncepl_chessai_if_end_107:\n    MOV R0,[A3+16]\n    MOV R1,#7\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_108\n    MOV R0,[A3+16]\n    MOV [A3+24],R0\n    MOV A0,A3\n    ADD A0,#24\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    MOV R0,[A3+12]\n    MOV R1,[A3+24]\n    MOV R2,[A3+20]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_klegal\n    MOV [A3+32],R0\n    MOV A0,A3\n    ADD A0,#36\n    MOV R0,[A0]\n    MOV R1,[A3+32]\n    ADD R0,R1\n    MOV [A0],R0\ncepl_chessai_if_end_108:\n    MOV R0,[A3+20]\n    MOV R1,#7\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_109\n    MOV R0,[A3+20]\n    MOV [A3+28],R0\n    MOV A0,A3\n    ADD A0,#28\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    MOV R0,#0\n    MOV R1,[A3+16]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_110\n    MOV R0,[A3+16]\n    MOV [A3+24],R0\n    MOV A0,A3\n    ADD A0,#24\n    MOV R0,[A0]\n    ADD R0,#-1\n    MOV [A0],R0\n    MOV R0,[A3+12]\n    MOV R1,[A3+24]\n    MOV R2,[A3+28]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_klegal\n    MOV [A3+32],R0\n    MOV A0,A3\n    ADD A0,#36\n    MOV R0,[A0]\n    MOV R1,[A3+32]\n    ADD R0,R1\n    MOV [A0],R0\ncepl_chessai_if_end_110:\n    MOV R0,[A3+12]\n    MOV R1,[A3+16]\n    MOV R2,[A3+28]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_klegal\n    MOV [A3+32],R0\n    MOV A0,A3\n    ADD A0,#36\n    MOV R0,[A0]\n    MOV R1,[A3+32]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,[A3+16]\n    MOV R1,#7\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_111\n    MOV R0,[A3+16]\n    MOV [A3+24],R0\n    MOV A0,A3\n    ADD A0,#24\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    MOV R0,[A3+12]\n    MOV R1,[A3+24]\n    MOV R2,[A3+28]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_klegal\n    MOV [A3+32],R0\n    MOV A0,A3\n    ADD A0,#36\n    MOV R0,[A0]\n    MOV R1,[A3+32]\n    ADD R0,R1\n    MOV [A0],R0\ncepl_chessai_if_end_111:\ncepl_chessai_if_end_109:\n    MOV R0,[A3+36]\ncepl_chessai_fn_kingmob_return_16:\n    MOV A2,[A3]\n    ADD A3,#40\n    RET A2\ncepl_chessai_fn_finishbonus:\n    ADD A3,#-48\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV [A3+16],R2\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#64\n    MOV [A3+24],R0\n    MOV R0,#64\n    MOV [A3+28],R0\n    MOV R0,#0\n    MOV [A3+32],R0\n    MOV R0,#7\n    MOV [A3+36],R0\n    MOV R0,#0\n    MOV [A3+40],R0\n    MOV R0,#0\n    MOV [A3+44],R0\n    MOV R0,[A3+8]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_114\n    JMP cepl_chessai_if_else_112\ncepl_chessai_eq_true_114:\n    MOV R0,#2\n    MOV [A3+20],R0\n    JMP cepl_chessai_if_end_113\ncepl_chessai_if_else_112:\n    MOV R0,#1\n    MOV [A3+20],R0\ncepl_chessai_if_end_113:\n    MOV R0,[A3+20]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_kingpos\n    MOV [A3+24],R0\n    MOV R0,[A3+8]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_kingpos\n    MOV [A3+28],R0\n    MOV R0,[A3+24]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chessai_if_else_115\n    JMP cepl_chessai_if_end_116\ncepl_chessai_if_else_115:\n    MOV R0,#0\n    JMP cepl_chessai_fn_finishbonus_return_17\ncepl_chessai_if_end_116:\n    MOV R0,[A3+28]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chessai_if_else_117\n    JMP cepl_chessai_if_end_118\ncepl_chessai_if_else_117:\n    MOV R0,#0\n    JMP cepl_chessai_fn_finishbonus_return_17\ncepl_chessai_if_end_118:\n    MOV R0,[A3+24]\n    CALL A2,cepl_chessai_fn_edgedepth\n    MOV [A3+32],R0\n    MOV R0,[A3+32]\n    JZ R0,cepl_chessai_eq_zero_true_120\n    JMP cepl_chessai_if_end_119\ncepl_chessai_eq_zero_true_120:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#84\n    MOV [A0],R0\ncepl_chessai_if_end_119:\n    MOV R0,[A3+32]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_122\n    JMP cepl_chessai_if_end_121\ncepl_chessai_eq_true_122:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#56\n    MOV [A0],R0\ncepl_chessai_if_end_121:\n    MOV R0,[A3+32]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_124\n    JMP cepl_chessai_if_end_123\ncepl_chessai_eq_true_124:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#28\n    MOV [A0],R0\ncepl_chessai_if_end_123:\n    MOV R0,[A3+28]\n    MOV R1,[A3+24]\n    CALL A2,cepl_chessai_fn_kingdist\n    MOV [A3+36],R0\n    MOV R0,[A3+36]\n    JZ R0,cepl_chessai_eq_zero_true_126\n    JMP cepl_chessai_if_end_125\ncepl_chessai_eq_zero_true_126:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#140\n    MOV [A0],R0\ncepl_chessai_if_end_125:\n    MOV R0,[A3+36]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_128\n    JMP cepl_chessai_if_end_127\ncepl_chessai_eq_true_128:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#120\n    MOV [A0],R0\ncepl_chessai_if_end_127:\n    MOV R0,[A3+36]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_130\n    JMP cepl_chessai_if_end_129\ncepl_chessai_eq_true_130:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#100\n    MOV [A0],R0\ncepl_chessai_if_end_129:\n    MOV R0,[A3+36]\n    MOV R1,#3\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_132\n    JMP cepl_chessai_if_end_131\ncepl_chessai_eq_true_132:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#80\n    MOV [A0],R0\ncepl_chessai_if_end_131:\n    MOV R0,[A3+36]\n    MOV R1,#4\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_134\n    JMP cepl_chessai_if_end_133\ncepl_chessai_eq_true_134:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#60\n    MOV [A0],R0\ncepl_chessai_if_end_133:\n    MOV R0,[A3+36]\n    MOV R1,#5\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_136\n    JMP cepl_chessai_if_end_135\ncepl_chessai_eq_true_136:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#40\n    MOV [A0],R0\ncepl_chessai_if_end_135:\n    MOV R0,[A3+36]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_138\n    JMP cepl_chessai_if_end_137\ncepl_chessai_eq_true_138:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#20\n    MOV [A0],R0\ncepl_chessai_if_end_137:\n    MOV R0,[A3+12]\n    JZ R0,cepl_chessai_eq_zero_true_141\n    JMP cepl_chessai_if_else_139\ncepl_chessai_eq_zero_true_141:\n    MOV R0,[A3+16]\n    JZ R0,cepl_chessai_eq_zero_true_143\n    JMP cepl_chessai_if_end_142\ncepl_chessai_eq_zero_true_143:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#144\n    MOV [A0],R0\ncepl_chessai_if_end_142:\n    MOV R0,[A3+16]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_145\n    JMP cepl_chessai_if_end_144\ncepl_chessai_eq_true_145:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#126\n    MOV [A0],R0\ncepl_chessai_if_end_144:\n    MOV R0,[A3+16]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_147\n    JMP cepl_chessai_if_end_146\ncepl_chessai_eq_true_147:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#108\n    MOV [A0],R0\ncepl_chessai_if_end_146:\n    MOV R0,[A3+16]\n    MOV R1,#3\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_149\n    JMP cepl_chessai_if_end_148\ncepl_chessai_eq_true_149:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#90\n    MOV [A0],R0\ncepl_chessai_if_end_148:\n    MOV R0,[A3+16]\n    MOV R1,#4\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_151\n    JMP cepl_chessai_if_end_150\ncepl_chessai_eq_true_151:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#72\n    MOV [A0],R0\ncepl_chessai_if_end_150:\n    MOV R0,[A3+16]\n    MOV R1,#5\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_153\n    JMP cepl_chessai_if_end_152\ncepl_chessai_eq_true_153:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#54\n    MOV [A0],R0\ncepl_chessai_if_end_152:\n    MOV R0,[A3+16]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_155\n    JMP cepl_chessai_if_end_154\ncepl_chessai_eq_true_155:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#36\n    MOV [A0],R0\ncepl_chessai_if_end_154:\n    MOV R0,[A3+16]\n    MOV R1,#7\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_157\n    JMP cepl_chessai_if_end_156\ncepl_chessai_eq_true_157:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#18\n    MOV [A0],R0\ncepl_chessai_if_end_156:\n    JMP cepl_chessai_if_end_140\ncepl_chessai_if_else_139:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    ADD R0,#-30\n    MOV [A0],R0\ncepl_chessai_if_end_140:\n    MOV R0,[A3+44]\ncepl_chessai_fn_finishbonus_return_17:\n    MOV A2,[A3]\n    ADD A3,#48\n    RET A2\ncepl_chessai_fn_value:\n    ADD A3,#-4\n    MOV [A3],R0\n    MOV R0,[A3]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_159\n    JMP cepl_chessai_if_end_158\ncepl_chessai_eq_true_159:\n    MOV R0,#100\n    JMP cepl_chessai_fn_value_return_18\ncepl_chessai_if_end_158:\n    MOV R0,[A3]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_161\n    JMP cepl_chessai_if_end_160\ncepl_chessai_eq_true_161:\n    MOV R0,#320\n    JMP cepl_chessai_fn_value_return_18\ncepl_chessai_if_end_160:\n    MOV R0,[A3]\n    MOV R1,#3\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_163\n    JMP cepl_chessai_if_end_162\ncepl_chessai_eq_true_163:\n    MOV R0,#330\n    JMP cepl_chessai_fn_value_return_18\ncepl_chessai_if_end_162:\n    MOV R0,[A3]\n    MOV R1,#4\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_165\n    JMP cepl_chessai_if_end_164\ncepl_chessai_eq_true_165:\n    MOV R0,#500\n    JMP cepl_chessai_fn_value_return_18\ncepl_chessai_if_end_164:\n    MOV R0,[A3]\n    MOV R1,#5\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_167\n    JMP cepl_chessai_if_end_166\ncepl_chessai_eq_true_167:\n    MOV R0,#900\n    JMP cepl_chessai_fn_value_return_18\ncepl_chessai_if_end_166:\n    MOV R0,[A3]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_169\n    JMP cepl_chessai_if_end_168\ncepl_chessai_eq_true_169:\n    MOV R0,#0\n    JMP cepl_chessai_fn_value_return_18\ncepl_chessai_if_end_168:\n    MOV R0,#0\ncepl_chessai_fn_value_return_18:\n    ADD A3,#4\n    RET A2\ncepl_chessai_fn_eval:\n    ADD A3,#-48\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+28],R0\n    MOV R0,#0\n    MOV [A3+32],R0\n    MOV R0,#0\n    MOV [A3+36],R0\n    MOV R0,#0\n    MOV [A3+40],R0\n    MOV R0,#0\n    MOV [A3+44],R0\n    MOV R0,#0\n    MOV [A3+12],R0\ncepl_chessai_while_begin_170:\n    MOV R0,[A3+12]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chessai_while_end_171\n    MOV R0,[A3+12]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS PIECE A0 R0\n    MOV [A3+16],R0\n    MOV R0,[A3+16]\n    JZ R0,cepl_chessai_if_end_172\n    MOV R0,[A3+16]\n    CHESS OWNER R0\n    MOV [A3+20],R0\n    MOV R0,[A3+16]\n    CHESS TYPE R0\n    MOV [A3+24],R0\n    MOV R0,[A3+24]\n    CALL A2,cepl_chessai_fn_value\n    MOV [A3+36],R0\n    MOV R0,#0\n    MOV [A3+40],R0\n    MOV R0,[A3+12]\n    CALL A2,cepl_chessai_fn_xof\n    MOV [A3+28],R0\n    MOV R0,[A3+12]\n    CALL A2,cepl_chessai_fn_yof\n    MOV [A3+32],R0\n    MOV R0,[A3+24]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_174\n    JMP cepl_chessai_if_end_173\ncepl_chessai_eq_true_174:\n    MOV R0,[A3+20]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_177\n    JMP cepl_chessai_if_else_175\ncepl_chessai_eq_true_177:\n    MOV R0,[A3+32]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_179\n    JMP cepl_chessai_if_end_178\ncepl_chessai_eq_true_179:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#4\n    MOV [A0],R0\ncepl_chessai_if_end_178:\n    MOV R0,[A3+32]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_181\n    JMP cepl_chessai_if_end_180\ncepl_chessai_eq_true_181:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#8\n    MOV [A0],R0\ncepl_chessai_if_end_180:\n    MOV R0,[A3+32]\n    MOV R1,#3\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_183\n    JMP cepl_chessai_if_end_182\ncepl_chessai_eq_true_183:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#12\n    MOV [A0],R0\ncepl_chessai_if_end_182:\n    MOV R0,[A3+32]\n    MOV R1,#4\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_185\n    JMP cepl_chessai_if_end_184\ncepl_chessai_eq_true_185:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#16\n    MOV [A0],R0\ncepl_chessai_if_end_184:\n    MOV R0,[A3+32]\n    MOV R1,#5\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_187\n    JMP cepl_chessai_if_end_186\ncepl_chessai_eq_true_187:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#20\n    MOV [A0],R0\ncepl_chessai_if_end_186:\n    MOV R0,[A3+32]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_189\n    JMP cepl_chessai_if_end_188\ncepl_chessai_eq_true_189:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#24\n    MOV [A0],R0\ncepl_chessai_if_end_188:\n    MOV R0,[A3+32]\n    MOV R1,#7\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_191\n    JMP cepl_chessai_if_end_190\ncepl_chessai_eq_true_191:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#28\n    MOV [A0],R0\ncepl_chessai_if_end_190:\n    JMP cepl_chessai_if_end_176\ncepl_chessai_if_else_175:\n    MOV R0,[A3+32]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_193\n    JMP cepl_chessai_if_end_192\ncepl_chessai_eq_true_193:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#4\n    MOV [A0],R0\ncepl_chessai_if_end_192:\n    MOV R0,[A3+32]\n    MOV R1,#5\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_195\n    JMP cepl_chessai_if_end_194\ncepl_chessai_eq_true_195:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#8\n    MOV [A0],R0\ncepl_chessai_if_end_194:\n    MOV R0,[A3+32]\n    MOV R1,#4\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_197\n    JMP cepl_chessai_if_end_196\ncepl_chessai_eq_true_197:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#12\n    MOV [A0],R0\ncepl_chessai_if_end_196:\n    MOV R0,[A3+32]\n    MOV R1,#3\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_199\n    JMP cepl_chessai_if_end_198\ncepl_chessai_eq_true_199:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#16\n    MOV [A0],R0\ncepl_chessai_if_end_198:\n    MOV R0,[A3+32]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_201\n    JMP cepl_chessai_if_end_200\ncepl_chessai_eq_true_201:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#20\n    MOV [A0],R0\ncepl_chessai_if_end_200:\n    MOV R0,[A3+32]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_203\n    JMP cepl_chessai_if_end_202\ncepl_chessai_eq_true_203:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#24\n    MOV [A0],R0\ncepl_chessai_if_end_202:\n    MOV R0,[A3+32]\n    JZ R0,cepl_chessai_eq_zero_true_205\n    JMP cepl_chessai_if_end_204\ncepl_chessai_eq_zero_true_205:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#28\n    MOV [A0],R0\ncepl_chessai_if_end_204:\ncepl_chessai_if_end_176:\ncepl_chessai_if_end_173:\n    MOV R0,#1\n    MOV R1,[A3+24]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_206\n    MOV R0,[A3+24]\n    MOV R1,#6\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_207\n    MOV R0,#1\n    MOV R1,[A3+28]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_208\n    MOV R0,[A3+28]\n    MOV R1,#6\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_209\n    MOV R0,#1\n    MOV R1,[A3+32]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_210\n    MOV R0,[A3+32]\n    MOV R1,#6\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_211\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#8\n    MOV [A0],R0\ncepl_chessai_if_end_211:\ncepl_chessai_if_end_210:\ncepl_chessai_if_end_209:\ncepl_chessai_if_end_208:\n    MOV R0,#2\n    MOV R1,[A3+28]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_212\n    MOV R0,[A3+28]\n    MOV R1,#5\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_213\n    MOV R0,#2\n    MOV R1,[A3+32]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_214\n    MOV R0,[A3+32]\n    MOV R1,#5\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_215\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#8\n    MOV [A0],R0\ncepl_chessai_if_end_215:\ncepl_chessai_if_end_214:\ncepl_chessai_if_end_213:\ncepl_chessai_if_end_212:\ncepl_chessai_if_end_207:\ncepl_chessai_if_end_206:\n    MOV R0,[A3+24]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_217\n    JMP cepl_chessai_if_end_216\ncepl_chessai_eq_true_217:\n    MOV R0,[A3+20]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_220\n    JMP cepl_chessai_if_else_218\ncepl_chessai_eq_true_220:\n    MOV R0,[A3+12]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_222\n    JMP cepl_chessai_if_end_221\ncepl_chessai_eq_true_222:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#24\n    MOV [A0],R0\ncepl_chessai_if_end_221:\n    MOV R0,[A3+12]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_224\n    JMP cepl_chessai_if_end_223\ncepl_chessai_eq_true_224:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#18\n    MOV [A0],R0\ncepl_chessai_if_end_223:\n    JMP cepl_chessai_if_end_219\ncepl_chessai_if_else_218:\n    MOV R0,[A3+12]\n    MOV R1,#62\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_226\n    JMP cepl_chessai_if_end_225\ncepl_chessai_eq_true_226:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#24\n    MOV [A0],R0\ncepl_chessai_if_end_225:\n    MOV R0,[A3+12]\n    MOV R1,#58\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_228\n    JMP cepl_chessai_if_end_227\ncepl_chessai_eq_true_228:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#18\n    MOV [A0],R0\ncepl_chessai_if_end_227:\ncepl_chessai_if_end_219:\ncepl_chessai_if_end_216:\n    MOV A0,A3\n    ADD A0,#36\n    MOV R0,[A0]\n    MOV R1,[A3+40]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,[A3+20]\n    MOV R1,[A3+8]\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_231\n    JMP cepl_chessai_if_else_229\ncepl_chessai_eq_true_231:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    MOV R1,[A3+36]\n    ADD R0,R1\n    MOV [A0],R0\n    JMP cepl_chessai_if_end_230\ncepl_chessai_if_else_229:\n    MOV A0,A3\n    ADD A0,#44\n    MOV R0,[A0]\n    MOV R1,[A3+36]\n    SUB R0,R1\n    MOV [A0],R0\ncepl_chessai_if_end_230:\ncepl_chessai_if_end_172:\n    MOV A0,A3\n    ADD A0,#12\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chessai_while_begin_170\ncepl_chessai_while_end_171:\n    MOV R0,[A3+44]\ncepl_chessai_fn_eval_return_19:\n    MOV A2,[A3]\n    ADD A3,#48\n    RET A2\ncepl_chessai_fn_movebonus:\n    ADD A3,#-44\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV [A3+16],R2\n    MOV [A3+20],R3\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+28],R0\n    MOV R0,#0\n    MOV [A3+32],R0\n    MOV R0,#0\n    MOV [A3+36],R0\n    MOV R0,#0\n    MOV [A3+40],R0\n    MOV R0,[A3+8]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS PIECE A0 R0\n    MOV [A3+24],R0\n    MOV R0,[A3+24]\n    CHESS TYPE R0\n    MOV [A3+28],R0\n    MOV R0,[A3+12]\n    CALL A2,cepl_chessai_fn_xof\n    MOV [A3+32],R0\n    MOV R0,[A3+12]\n    CALL A2,cepl_chessai_fn_yof\n    MOV [A3+36],R0\n    MOV R0,#2\n    MOV R1,[A3+32]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_232\n    MOV R0,[A3+32]\n    MOV R1,#5\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_233\n    MOV R0,#2\n    MOV R1,[A3+36]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_234\n    MOV R0,[A3+36]\n    MOV R1,#5\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_235\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#12\n    MOV [A0],R0\ncepl_chessai_if_end_235:\ncepl_chessai_if_end_234:\ncepl_chessai_if_end_233:\ncepl_chessai_if_end_232:\n    MOV R0,#1\n    MOV R1,[A3+20]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_236\n    MOV R0,[A3+28]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_238\n    JMP cepl_chessai_if_end_237\ncepl_chessai_eq_true_238:\n    MOV R0,[A3+16]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_241\n    JMP cepl_chessai_if_else_239\ncepl_chessai_eq_true_241:\n    MOV R0,[A3+8]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_243\n    JMP cepl_chessai_if_end_242\ncepl_chessai_eq_true_243:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#10\n    MOV [A0],R0\ncepl_chessai_if_end_242:\n    MOV R0,[A3+8]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_245\n    JMP cepl_chessai_if_end_244\ncepl_chessai_eq_true_245:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#10\n    MOV [A0],R0\ncepl_chessai_if_end_244:\n    JMP cepl_chessai_if_end_240\ncepl_chessai_if_else_239:\n    MOV R0,[A3+8]\n    MOV R1,#57\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_247\n    JMP cepl_chessai_if_end_246\ncepl_chessai_eq_true_247:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#10\n    MOV [A0],R0\ncepl_chessai_if_end_246:\n    MOV R0,[A3+8]\n    MOV R1,#62\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_249\n    JMP cepl_chessai_if_end_248\ncepl_chessai_eq_true_249:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#10\n    MOV [A0],R0\ncepl_chessai_if_end_248:\ncepl_chessai_if_end_240:\ncepl_chessai_if_end_237:\n    MOV R0,[A3+28]\n    MOV R1,#3\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_251\n    JMP cepl_chessai_if_end_250\ncepl_chessai_eq_true_251:\n    MOV R0,[A3+16]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_254\n    JMP cepl_chessai_if_else_252\ncepl_chessai_eq_true_254:\n    MOV R0,[A3+8]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_256\n    JMP cepl_chessai_if_end_255\ncepl_chessai_eq_true_256:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#8\n    MOV [A0],R0\ncepl_chessai_if_end_255:\n    MOV R0,[A3+8]\n    MOV R1,#5\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_258\n    JMP cepl_chessai_if_end_257\ncepl_chessai_eq_true_258:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#8\n    MOV [A0],R0\ncepl_chessai_if_end_257:\n    JMP cepl_chessai_if_end_253\ncepl_chessai_if_else_252:\n    MOV R0,[A3+8]\n    MOV R1,#58\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_260\n    JMP cepl_chessai_if_end_259\ncepl_chessai_eq_true_260:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#8\n    MOV [A0],R0\ncepl_chessai_if_end_259:\n    MOV R0,[A3+8]\n    MOV R1,#61\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_262\n    JMP cepl_chessai_if_end_261\ncepl_chessai_eq_true_262:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#8\n    MOV [A0],R0\ncepl_chessai_if_end_261:\ncepl_chessai_if_end_253:\ncepl_chessai_if_end_250:\ncepl_chessai_if_end_236:\n    MOV R0,[A3+40]\ncepl_chessai_fn_movebonus_return_20:\n    MOV A2,[A3]\n    ADD A3,#44\n    RET A2\ncepl_chessai_fn_worstcap:\n    ADD A3,#-212\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV A0,A3\n    ADD A0,#12\n    MOV R1,#71\n    MOV R2,#0\ncepl_chessai_local_fill_263:\n    JZ R1,cepl_chessai_local_fill_done_264\n    MOV [A0],R2\n    ADD A0,#2\n    ADD R1,#-1\n    JMP cepl_chessai_local_fill_263\ncepl_chessai_local_fill_done_264:\n    MOV R0,#0\n    MOV [A3+156],R0\n    MOV R0,#0\n    MOV [A3+160],R0\n    MOV R0,#0\n    MOV [A3+164],R0\n    MOV R0,#0\n    MOV [A3+168],R0\n    MOV R0,#0\n    MOV [A3+172],R0\n    MOV R0,#0\n    MOV [A3+176],R0\n    MOV R0,#0\n    MOV [A3+180],R0\n    MOV R0,#0\n    MOV [A3+184],R0\n    MOV R0,#0\n    MOV [A3+188],R0\n    MOV R0,#30000\n    MOV [A3+192],R0\n    MOV R0,#0\n    MOV [A3+196],R0\n    MOV R0,#0\n    MOV [A3+200],R0\n    MOV R0,#0\n    MOV [A3+204],R0\n    MOV R0,#0\n    MOV [A3+208],R0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS TURN A0\n    MOV [A3+156],R0\n    MOV R0,#0\n    MOV [A3+160],R0\ncepl_chessai_while_begin_265:\n    MOV R0,[A3+160]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chessai_while_end_266\n    MOV R0,[A3+160]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS PIECE A0 R0\n    MOV [A3+168],R0\n    MOV R0,[A3+168]\n    CHESS OWNER R0\n    MOV [A3+172],R0\n    MOV R0,[A3+172]\n    MOV R1,[A3+156]\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_268\n    JMP cepl_chessai_if_end_267\ncepl_chessai_eq_true_268:\n    MOV R0,#0\n    MOV [A3+164],R0\ncepl_chessai_while_begin_269:\n    MOV R0,[A3+164]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chessai_while_end_270\n    MOV R0,#0\n    MOV [A3+184],R0\n    MOV R0,[A3+164]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS PIECE A0 R0\n    MOV [A3+176],R0\n    MOV R0,[A3+176]\n    CHESS OWNER R0\n    MOV [A3+180],R0\n    MOV R0,[A3+180]\n    MOV R1,[A3+8]\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_273\n    JMP cepl_chessai_if_else_271\ncepl_chessai_eq_true_273:\n    MOV R0,#1\n    MOV [A3+184],R0\n    JMP cepl_chessai_if_end_272\ncepl_chessai_if_else_271:\n    MOV R0,[A3+168]\n    CHESS TYPE R0\n    MOV [A3+180],R0\n    MOV R0,[A3+180]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_275\n    JMP cepl_chessai_if_end_274\ncepl_chessai_eq_true_275:\n    MOV R0,[A3+160]\n    CALL A2,cepl_chessai_fn_xof\n    MOV [A3+200],R0\n    MOV R0,[A3+164]\n    CALL A2,cepl_chessai_fn_xof\n    MOV [A3+204],R0\n    MOV R0,[A3+200]\n    MOV R1,[A3+204]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_else_276\n    MOV R0,[A3+204]\n    MOV [A3+208],R0\n    MOV A0,A3\n    ADD A0,#208\n    MOV R0,[A0]\n    MOV R1,[A3+200]\n    SUB R0,R1\n    MOV [A0],R0\n    JMP cepl_chessai_if_end_277\ncepl_chessai_if_else_276:\n    MOV R0,[A3+200]\n    MOV [A3+208],R0\n    MOV A0,A3\n    ADD A0,#208\n    MOV R0,[A0]\n    MOV R1,[A3+204]\n    SUB R0,R1\n    MOV [A0],R0\ncepl_chessai_if_end_277:\n    MOV R0,[A3+208]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_279\n    JMP cepl_chessai_if_end_278\ncepl_chessai_eq_true_279:\n    MOV R0,#1\n    MOV [A3+184],R0\ncepl_chessai_if_end_278:\ncepl_chessai_if_end_274:\ncepl_chessai_if_end_272:\n    MOV R0,[A3+184]\n    JZ R0,cepl_chessai_if_end_280\n    MOV R0,[A3+160]\n    MOV R1,[A3+164]\n    MOV R2,#5\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS LEGAL A0 R0 R1 R2\n    MOV [A3+184],R0\n    MOV R0,[A3+184]\n    JZ R0,cepl_chessai_if_end_281\n    ADD A3,#-8\n    MOV A0,A3\n    ADD A0,#20\n    MOV A2,A3\n    MOV [A2],A0\n    MOV A1,A3\n    ADD A1,#12\n    MOV A0,[A1]\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV A2,A3\n    MOV A0,[A2]\n    MOV A2,A3\n    ADD A2,#4\n    MOV A1,[A2]\n    CALL A2,cepl_chessai_fn_copy\n    ADD A3,#8\n    MOV R0,[A3+160]\n    MOV R1,[A3+164]\n    MOV R2,#5\n    MOV A0,A3\n    ADD A0,#12\n    CHESS PLAY A0 R0 R1 R2\n    MOV [A3+184],R0\n    MOV R0,[A3+184]\n    JZ R0,cepl_chessai_if_end_282\n    MOV R0,[A3+8]\n    MOV A0,A3\n    ADD A0,#12\n    CALL A2,cepl_chessai_fn_eval\n    MOV [A3+188],R0\n    MOV R0,[A3+196]\n    JZ R0,cepl_chessai_eq_zero_true_285\n    JMP cepl_chessai_if_else_283\ncepl_chessai_eq_zero_true_285:\n    MOV R0,[A3+188]\n    MOV [A3+192],R0\n    MOV R0,#1\n    MOV [A3+196],R0\n    JMP cepl_chessai_if_end_284\ncepl_chessai_if_else_283:\n    MOV R0,[A3+188]\n    MOV R1,[A3+192]\n    ADD R0,#0x8000\n    ADD R1,#0x8000\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_286\n    MOV R0,[A3+188]\n    MOV [A3+192],R0\ncepl_chessai_if_end_286:\ncepl_chessai_if_end_284:\ncepl_chessai_if_end_282:\ncepl_chessai_if_end_281:\ncepl_chessai_if_end_280:\n    MOV A0,A3\n    ADD A0,#164\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chessai_while_begin_269\ncepl_chessai_while_end_270:\ncepl_chessai_if_end_267:\n    MOV A0,A3\n    ADD A0,#160\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chessai_while_begin_265\ncepl_chessai_while_end_266:\n    MOV R0,[A3+196]\n    JZ R0,cepl_chessai_eq_zero_true_288\n    JMP cepl_chessai_if_end_287\ncepl_chessai_eq_zero_true_288:\n    MOV R0,[A3+8]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_eval\n    MOV [A3+192],R0\ncepl_chessai_if_end_287:\n    MOV R0,[A3+192]\ncepl_chessai_fn_worstcap_return_21:\n    MOV A2,[A3]\n    ADD A3,#212\n    RET A2\ncepl_chessai_fn_think:\n    ADD A3,#-260\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV A0,A3\n    ADD A0,#12\n    MOV R1,#71\n    MOV R2,#0\ncepl_chessai_local_fill_289:\n    JZ R1,cepl_chessai_local_fill_done_290\n    MOV [A0],R2\n    ADD A0,#2\n    ADD R1,#-1\n    JMP cepl_chessai_local_fill_289\ncepl_chessai_local_fill_done_290:\n    MOV R0,#0\n    MOV [A3+156],R0\n    MOV R0,#0\n    MOV [A3+160],R0\n    MOV R0,#0\n    MOV [A3+164],R0\n    MOV R0,#0\n    MOV [A3+168],R0\n    MOV R0,#0\n    MOV [A3+172],R0\n    MOV R0,#0\n    MOV [A3+176],R0\n    MOV R0,#0\n    MOV [A3+180],R0\n    MOV R0,#0\n    MOV [A3+184],R0\n    MOV R0,#-30000\n    MOV [A3+188],R0\n    MOV R0,#0\n    MOV [A3+192],R0\n    MOV R0,#1\n    MOV [A3+196],R0\n    MOV R0,#0\n    MOV [A3+200],R0\n    MOV R0,#0\n    MOV [A3+204],R0\n    MOV R0,#0\n    MOV [A3+208],R0\n    MOV R0,#0\n    MOV [A3+212],R0\n    MOV R0,#0\n    MOV [A3+216],R0\n    MOV R0,#0\n    MOV [A3+220],R0\n    MOV R0,#0\n    MOV [A3+224],R0\n    MOV R0,#0\n    MOV [A3+228],R0\n    MOV R0,#64\n    MOV [A3+232],R0\n    MOV R0,#64\n    MOV [A3+236],R0\n    MOV R0,#0\n    MOV [A3+240],R0\n    MOV R0,#0\n    MOV [A3+244],R0\n    MOV R0,#0\n    MOV [A3+248],R0\n    MOV R0,#0\n    MOV [A3+252],R0\n    MOV R0,#0\n    MOV [A3+256],R0\n    MOV R0,#64\n    LEA A1,cepl_chessai_data_aifrom\n    MOV [A1],R0\n    MOV R0,#64\n    LEA A1,cepl_chessai_data_aito\n    MOV [A1],R0\n    MOV R0,#5\n    LEA A1,cepl_chessai_data_aiprom\n    MOV [A1],R0\n    MOV R0,[A3+8]\n    MOV R1,#1\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_291\n    MOV R0,#1\n    MOV [A3+8],R0\ncepl_chessai_if_end_291:\n    MOV R0,#3\n    MOV R1,[A3+8]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_292\n    MOV R0,#3\n    MOV [A3+8],R0\ncepl_chessai_if_end_292:\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS TURN A0\n    MOV [A3+156],R0\n    MOV R0,[A3+156]\n    MOV R1,#1\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_293\n    MOV R0,#0\n    JMP cepl_chessai_fn_think_return_22\ncepl_chessai_if_end_293:\n    MOV R0,#2\n    MOV R1,[A3+156]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_294\n    MOV R0,#0\n    JMP cepl_chessai_fn_think_return_22\ncepl_chessai_if_end_294:\n    MOV R0,[A3+156]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_297\n    JMP cepl_chessai_if_else_295\ncepl_chessai_eq_true_297:\n    MOV R0,#2\n    MOV [A3+160],R0\n    JMP cepl_chessai_if_end_296\ncepl_chessai_if_else_295:\n    MOV R0,#1\n    MOV [A3+160],R0\ncepl_chessai_if_end_296:\n    MOV R0,[A3+156]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_eval\n    MOV [A3+228],R0\n    MOV R0,[A3+156]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_finishmode\n    MOV [A3+248],R0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS HALFMOVE A0\n    MOV [A3+244],R0\n    MOV R0,[A3+156]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_300\n    JMP cepl_chessai_if_else_298\ncepl_chessai_eq_true_300:\n    LEA A0,cepl_chessai_data_lastwfrom\n    MOV R0,[A0]\n    MOV [A3+232],R0\n    LEA A0,cepl_chessai_data_lastwto\n    MOV R0,[A0]\n    MOV [A3+236],R0\n    JMP cepl_chessai_if_end_299\ncepl_chessai_if_else_298:\n    LEA A0,cepl_chessai_data_lastbfrom\n    MOV R0,[A0]\n    MOV [A3+232],R0\n    LEA A0,cepl_chessai_data_lastbto\n    MOV R0,[A0]\n    MOV [A3+236],R0\ncepl_chessai_if_end_299:\n    MOV R0,#0\n    MOV [A3+164],R0\ncepl_chessai_while_begin_301:\n    MOV R0,[A3+164]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chessai_while_end_302\n    MOV R0,[A3+164]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS PIECE A0 R0\n    MOV [A3+172],R0\n    MOV R0,[A3+172]\n    CHESS OWNER R0\n    MOV [A3+176],R0\n    MOV R0,[A3+176]\n    MOV R1,[A3+156]\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_304\n    JMP cepl_chessai_if_end_303\ncepl_chessai_eq_true_304:\n    MOV R0,#0\n    MOV [A3+168],R0\ncepl_chessai_while_begin_305:\n    MOV R0,[A3+168]\n    MOV R1,#64\n    LT R0,R1\n    JZ R0,cepl_chessai_while_end_306\n    MOV R0,[A3+164]\n    MOV R1,[A3+168]\n    MOV R2,#5\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS LEGAL A0 R0 R1 R2\n    MOV [A3+180],R0\n    MOV R0,[A3+180]\n    JZ R0,cepl_chessai_if_end_307\n    ADD A3,#-8\n    MOV A0,A3\n    ADD A0,#20\n    MOV A2,A3\n    MOV [A2],A0\n    MOV A1,A3\n    ADD A1,#12\n    MOV A0,[A1]\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV A2,A3\n    MOV A0,[A2]\n    MOV A2,A3\n    ADD A2,#4\n    MOV A1,[A2]\n    CALL A2,cepl_chessai_fn_copy\n    ADD A3,#8\n    MOV R0,[A3+164]\n    MOV R1,[A3+168]\n    MOV R2,#5\n    MOV A0,A3\n    ADD A0,#12\n    CHESS PLAY A0 R0 R1 R2\n    MOV [A3+180],R0\n    MOV R0,[A3+180]\n    JZ R0,cepl_chessai_if_end_308\n    MOV R0,[A3+156]\n    MOV A0,A3\n    ADD A0,#12\n    CALL A2,cepl_chessai_fn_eval\n    MOV [A3+184],R0\n    MOV R0,[A3+164]\n    MOV R1,[A3+168]\n    MOV R2,[A3+156]\n    MOV R3,[A3+8]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_movebonus\n    MOV [A3+192],R0\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    MOV R1,[A3+192]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,#0\n    MOV [A3+200],R0\n    MOV R0,#0\n    MOV [A3+204],R0\n    MOV R0,[A3+248]\n    JZ R0,cepl_chessai_if_end_309\n    MOV R0,[A3+160]\n    MOV A0,A3\n    ADD A0,#12\n    CHESS INCHECK A0 R0\n    MOV [A3+200],R0\n    MOV R0,[A3+160]\n    MOV A0,A3\n    ADD A0,#12\n    CALL A2,cepl_chessai_fn_kingmob\n    MOV [A3+252],R0\n    MOV A0,A3\n    ADD A0,#12\n    CHESS HALFMOVE A0\n    MOV [A3+256],R0\n    MOV R0,[A3+252]\n    JZ R0,cepl_chessai_eq_zero_true_312\n    JMP cepl_chessai_if_else_310\ncepl_chessai_eq_zero_true_312:\n    MOV R0,[A3+200]\n    JZ R0,cepl_chessai_if_else_313\n    MOV R0,#29000\n    MOV [A3+184],R0\n    JMP cepl_chessai_if_end_314\ncepl_chessai_if_else_313:\n    MOV R0,#-25000\n    MOV [A3+184],R0\ncepl_chessai_if_end_314:\n    JMP cepl_chessai_if_end_311\ncepl_chessai_if_else_310:\n    MOV R0,[A3+256]\n    MOV R1,#100\n    LT R0,R1\n    JZ R0,cepl_chessai_if_else_315\n    MOV R0,[A3+156]\n    MOV R1,[A3+200]\n    MOV R2,[A3+252]\n    MOV A0,A3\n    ADD A0,#12\n    CALL A2,cepl_chessai_fn_finishbonus\n    MOV [A3+192],R0\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    MOV R1,[A3+192]\n    ADD R0,R1\n    MOV [A0],R0\n    JMP cepl_chessai_if_end_316\ncepl_chessai_if_else_315:\n    MOV R0,#-25000\n    MOV [A3+184],R0\ncepl_chessai_if_end_316:\ncepl_chessai_if_end_311:\ncepl_chessai_if_end_309:\n    MOV R0,#1\n    MOV R1,[A3+8]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_317\n    MOV R0,[A3+248]\n    JZ R0,cepl_chessai_eq_zero_true_319\n    JMP cepl_chessai_if_end_318\ncepl_chessai_eq_zero_true_319:\n    MOV R0,[A3+160]\n    MOV A0,A3\n    ADD A0,#12\n    CHESS INCHECK A0 R0\n    MOV [A3+200],R0\n    MOV R0,[A3+200]\n    JZ R0,cepl_chessai_if_end_320\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    ADD R0,#35\n    MOV [A0],R0\n    MOV A0,A3\n    ADD A0,#12\n    CHESS STATE A0\n    MOV [A3+204],R0\n    MOV R0,[A3+204]\n    MOV R1,[A3+156]\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_322\n    JMP cepl_chessai_if_end_321\ncepl_chessai_eq_true_322:\n    MOV R0,#29000\n    MOV [A3+184],R0\ncepl_chessai_if_end_321:\ncepl_chessai_if_end_320:\ncepl_chessai_if_end_318:\n    MOV R0,[A3+168]\n    MOV A0,A3\n    ADD A0,#12\n    CHESS PIECE A0 R0\n    MOV [A3+208],R0\n    MOV R0,[A3+208]\n    CHESS TYPE R0\n    MOV [A3+212],R0\n    MOV R0,[A3+212]\n    CALL A2,cepl_chessai_fn_value\n    MOV [A3+216],R0\n    MOV R0,[A3+168]\n    MOV R1,[A3+160]\n    MOV A0,A3\n    ADD A0,#12\n    CHESS ATTACKED A0 R0 R1\n    MOV [A3+220],R0\n    MOV R0,[A3+220]\n    JZ R0,cepl_chessai_if_end_323\n    MOV R0,[A3+212]\n    MOV R1,#6\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_326\n    JMP cepl_chessai_if_else_324\ncepl_chessai_eq_true_326:\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    ADD R0,#-200\n    MOV [A0],R0\n    JMP cepl_chessai_if_end_325\ncepl_chessai_if_else_324:\n    MOV R0,[A3+8]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_328\n    JMP cepl_chessai_if_end_327\ncepl_chessai_eq_true_328:\n    MOV R0,[A3+212]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_330\n    JMP cepl_chessai_if_end_329\ncepl_chessai_eq_true_330:\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    ADD R0,#-35\n    MOV [A0],R0\ncepl_chessai_if_end_329:\n    MOV R0,[A3+212]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_332\n    JMP cepl_chessai_if_end_331\ncepl_chessai_eq_true_332:\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    ADD R0,#-105\n    MOV [A0],R0\ncepl_chessai_if_end_331:\n    MOV R0,[A3+212]\n    MOV R1,#3\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_334\n    JMP cepl_chessai_if_end_333\ncepl_chessai_eq_true_334:\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    ADD R0,#-110\n    MOV [A0],R0\ncepl_chessai_if_end_333:\n    MOV R0,[A3+212]\n    MOV R1,#4\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_336\n    JMP cepl_chessai_if_end_335\ncepl_chessai_eq_true_336:\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    ADD R0,#-165\n    MOV [A0],R0\ncepl_chessai_if_end_335:\n    MOV R0,[A3+212]\n    MOV R1,#5\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_338\n    JMP cepl_chessai_if_end_337\ncepl_chessai_eq_true_338:\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    ADD R0,#-300\n    MOV [A0],R0\ncepl_chessai_if_end_337:\ncepl_chessai_if_end_327:\ncepl_chessai_if_end_325:\ncepl_chessai_if_end_323:\ncepl_chessai_if_end_317:\n    MOV R0,[A3+8]\n    MOV R1,#3\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_340\n    JMP cepl_chessai_if_end_339\ncepl_chessai_eq_true_340:\n    MOV R0,[A3+248]\n    JZ R0,cepl_chessai_eq_zero_true_342\n    JMP cepl_chessai_if_end_341\ncepl_chessai_eq_zero_true_342:\n    MOV R0,[A3+184]\n    MOV R1,#28000\n    ADD R0,#0x8000\n    ADD R1,#0x8000\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_343\n    MOV R0,[A3+156]\n    MOV A0,A3\n    ADD A0,#12\n    CALL A2,cepl_chessai_fn_worstcap\n    MOV [A3+184],R0\n    MOV R0,[A3+164]\n    MOV R1,[A3+168]\n    MOV R2,[A3+156]\n    MOV R3,[A3+8]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_chessai_fn_movebonus\n    MOV [A3+192],R0\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    MOV R1,[A3+192]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,[A3+200]\n    JZ R0,cepl_chessai_if_end_344\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    ADD R0,#25\n    MOV [A0],R0\ncepl_chessai_if_end_344:\ncepl_chessai_if_end_343:\ncepl_chessai_if_end_341:\ncepl_chessai_if_end_339:\n    MOV R0,[A3+184]\n    MOV R1,#28000\n    ADD R0,#0x8000\n    ADD R1,#0x8000\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_345\n    LEA A0,cepl_chessai_data_aihistcount\n    MOV R0,[A0]\n    JZ R0,cepl_chessai_if_end_346\n    MOV A0,A3\n    ADD A0,#12\n    CALL A2,cepl_chessai_fn_repcount\n    MOV [A3+224],R0\n    MOV R0,[A3+224]\n    JZ R0,cepl_chessai_if_end_347\n    MOV R0,[A3+228]\n    MOV R1,#-149\n    ADD R0,#0x8000\n    ADD R1,#0x8000\n    LT R0,R1\n    JZ R0,cepl_chessai_if_else_348\n    MOV R0,#1\n    MOV R1,[A3+224]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_350\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    ADD R0,#600\n    MOV [A0],R0\ncepl_chessai_if_end_350:\n    JMP cepl_chessai_if_end_349\ncepl_chessai_if_else_348:\n    MOV R0,#1\n    MOV R1,[A3+224]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_else_351\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    ADD R0,#-1600\n    MOV [A0],R0\n    JMP cepl_chessai_if_end_352\ncepl_chessai_if_else_351:\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    ADD R0,#-90\n    MOV [A0],R0\ncepl_chessai_if_end_352:\ncepl_chessai_if_end_349:\ncepl_chessai_if_end_347:\ncepl_chessai_if_end_346:\ncepl_chessai_if_end_345:\n    MOV R0,[A3+184]\n    MOV R1,#28000\n    ADD R0,#0x8000\n    ADD R1,#0x8000\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_353\n    MOV R0,[A3+168]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS PIECE A0 R0\n    MOV [A3+240],R0\n    MOV R0,[A3+240]\n    JZ R0,cepl_chessai_eq_zero_true_355\n    JMP cepl_chessai_if_end_354\ncepl_chessai_eq_zero_true_355:\n    MOV R0,[A3+200]\n    JZ R0,cepl_chessai_eq_zero_true_357\n    JMP cepl_chessai_if_end_356\ncepl_chessai_eq_zero_true_357:\n    MOV R0,[A3+164]\n    MOV R1,[A3+236]\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_359\n    JMP cepl_chessai_if_end_358\ncepl_chessai_eq_true_359:\n    MOV R0,[A3+168]\n    MOV R1,[A3+232]\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_362\n    JMP cepl_chessai_if_else_360\ncepl_chessai_eq_true_362:\n    MOV R0,#1\n    MOV R1,[A3+224]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_else_363\n    MOV R0,[A3+228]\n    MOV R1,#-149\n    ADD R0,#0x8000\n    ADD R1,#0x8000\n    LT R0,R1\n    JZ R0,cepl_chessai_if_else_365\n    JMP cepl_chessai_if_end_366\ncepl_chessai_if_else_365:\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    ADD R0,#-900\n    MOV [A0],R0\ncepl_chessai_if_end_366:\n    JMP cepl_chessai_if_end_364\ncepl_chessai_if_else_363:\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    ADD R0,#-900\n    MOV [A0],R0\ncepl_chessai_if_end_364:\n    JMP cepl_chessai_if_end_361\ncepl_chessai_if_else_360:\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    ADD R0,#-35\n    MOV [A0],R0\ncepl_chessai_if_end_361:\ncepl_chessai_if_end_358:\n    MOV R0,[A3+164]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CHESS PIECE A0 R0\n    MOV [A3+208],R0\n    MOV R0,[A3+208]\n    CHESS TYPE R0\n    MOV [A3+212],R0\n    MOV R0,#11\n    MOV R1,[A3+244]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_367\n    MOV R0,[A3+212]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_chessai_if_end_368\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    ADD R0,#-20\n    MOV [A0],R0\n    MOV R0,#23\n    MOV R1,[A3+244]\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_369\n    MOV A0,A3\n    ADD A0,#184\n    MOV R0,[A0]\n    ADD R0,#-20\n    MOV [A0],R0\ncepl_chessai_if_end_369:\ncepl_chessai_if_end_368:\ncepl_chessai_if_end_367:\ncepl_chessai_if_end_356:\ncepl_chessai_if_end_354:\ncepl_chessai_if_end_353:\n    MOV R0,[A3+196]\n    JZ R0,cepl_chessai_if_else_370\n    MOV R0,[A3+184]\n    MOV [A3+188],R0\n    MOV R0,[A3+164]\n    LEA A1,cepl_chessai_data_aifrom\n    MOV [A1],R0\n    MOV R0,[A3+168]\n    LEA A1,cepl_chessai_data_aito\n    MOV [A1],R0\n    MOV R0,#5\n    LEA A1,cepl_chessai_data_aiprom\n    MOV [A1],R0\n    MOV R0,#0\n    MOV [A3+196],R0\n    JMP cepl_chessai_if_end_371\ncepl_chessai_if_else_370:\n    MOV R0,[A3+188]\n    MOV R1,[A3+184]\n    ADD R0,#0x8000\n    ADD R1,#0x8000\n    LT R0,R1\n    JZ R0,cepl_chessai_if_end_372\n    MOV R0,[A3+184]\n    MOV [A3+188],R0\n    MOV R0,[A3+164]\n    LEA A1,cepl_chessai_data_aifrom\n    MOV [A1],R0\n    MOV R0,[A3+168]\n    LEA A1,cepl_chessai_data_aito\n    MOV [A1],R0\n    MOV R0,#5\n    LEA A1,cepl_chessai_data_aiprom\n    MOV [A1],R0\ncepl_chessai_if_end_372:\ncepl_chessai_if_end_371:\ncepl_chessai_if_end_308:\ncepl_chessai_if_end_307:\n    MOV A0,A3\n    ADD A0,#168\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chessai_while_begin_305\ncepl_chessai_while_end_306:\ncepl_chessai_if_end_303:\n    MOV A0,A3\n    ADD A0,#164\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_chessai_while_begin_301\ncepl_chessai_while_end_302:\n    LEA A0,cepl_chessai_data_aifrom\n    MOV R0,[A0]\n    MOV R1,#64\n    SUB R0,R1\n    JZ R0,cepl_chessai_eq_true_374\n    JMP cepl_chessai_if_end_373\ncepl_chessai_eq_true_374:\n    MOV R0,#0\n    JMP cepl_chessai_fn_think_return_22\ncepl_chessai_if_end_373:\n    MOV R0,#1\ncepl_chessai_fn_think_return_22:\n    MOV A2,[A3]\n    ADD A3,#260\n    RET A2\ncepl_chessai_fn_aifromget:\n    LEA A0,cepl_chessai_data_aifrom\n    MOV R0,[A0]\ncepl_chessai_fn_aifromget_return_23:\n    RET A2\ncepl_chessai_fn_aitoget:\n    LEA A0,cepl_chessai_data_aito\n    MOV R0,[A0]\ncepl_chessai_fn_aitoget_return_24:\n    RET A2\ncepl_chessai_fn_aipromget:\n    LEA A0,cepl_chessai_data_aiprom\n    MOV R0,[A0]\ncepl_chessai_fn_aipromget_return_25:\n    RET A2\n; ---- language scalar data ----\ncepl_chessai_data_aifrom: .word 64\ncepl_chessai_data_aito: .word 64\ncepl_chessai_data_aiprom: .word 5\ncepl_chessai_data_lastwfrom: .word 64\ncepl_chessai_data_lastwto: .word 64\ncepl_chessai_data_lastbfrom: .word 64\ncepl_chessai_data_lastbto: .word 64\ncepl_chessai_data_aihistcount: .word 0\n; ---- language arrays ----\ncepl_chessai_array_aihistory: .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0\n","suggestedCommands":[],"fixedSymbols":[],"sdkLexicalProfile":"Shell Grammar compatible 0.6","versionArray":[0,1,3]};
const FOUR_GRID_PACKAGE={"format":"CePrUgnaLibrary","formatVersion":1,"name":"GRID","version":"0.2.2","uses":[],"functions":{"INIT":{"name":"INIT","args":["U32","U32","U16","U16"],"ret":"VOID","symbol":"cepl_grid_fn_init","inline":false},"INDEX":{"name":"INDEX","args":["U32","U16","U16"],"ret":"U16","symbol":"cepl_grid_fn_index","inline":false},"VALID":{"name":"VALID","args":["U32","U16","U16"],"ret":"U16","symbol":"cepl_grid_fn_valid","inline":false},"ADDRESS":{"name":"ADDRESS","args":["U32","U16","U16"],"ret":"U32","symbol":"cepl_grid_fn_address","inline":false},"FETCH":{"name":"FETCH","args":["U32","U16","U16"],"ret":"U16","symbol":"cepl_grid_fn_fetch","inline":false},"PLACE":{"name":"PLACE","args":["U32","U16","U16","U16"],"ret":"VOID","symbol":"cepl_grid_fn_place","inline":false}},"source":"cepl_grid_fn_init:\n    ADD A3,#-20\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV A2,A3\n    ADD A2,#8\n    MOV [A2],A1\n    MOV [A3+12],R0\n    MOV [A3+16],R1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    ADD A3,#-4\n    MOV [A3],A0\n    MOV A0,A3\n    ADD A0,#12\n    MOV A1,[A0]\n    MOV A0,[A3]\n    ADD A3,#4\n    MOV [A0],A1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    ADD A0,#4\n    MOV R0,[A3+12]\n    MOV [A0],R0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    ADD A0,#6\n    MOV R0,[A3+16]\n    MOV [A0],R0\ncepl_grid_fn_init_return_0:\n    MOV A2,[A3]\n    ADD A3,#20\n    RET A2\ncepl_grid_fn_index:\n    ADD A3,#-24\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    ADD A0,#4\n    MOV R0,[A0]\n    MOV [A3+16],R0\n    MOV R0,[A3+16]\n    MOV [A3+20],R0\n    MOV R0,[A3+20]\n    MOV R1,[A3+12]\n    MOV A1,#ABI_MUL\n    LEA A2,cepl_grid_abi_after_6\n    JMP A1\ncepl_grid_abi_after_6:\n    MOV [A3+20],R0\n    MOV A0,A3\n    ADD A0,#20\n    MOV R0,[A0]\n    MOV R1,[A3+8]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,[A3+20]\ncepl_grid_fn_index_return_1:\n    MOV A2,[A3]\n    ADD A3,#24\n    RET A2\ncepl_grid_fn_valid:\n    ADD A3,#-28\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    ADD A0,#4\n    MOV R0,[A0]\n    MOV [A3+16],R0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    ADD A0,#6\n    MOV R0,[A0]\n    MOV [A3+20],R0\n    MOV R0,[A3+8]\n    MOV R1,[A3+16]\n    LT R0,R1\n    JZ R0,cepl_grid_if_end_7\n    MOV R0,[A3+12]\n    MOV R1,[A3+20]\n    LT R0,R1\n    JZ R0,cepl_grid_if_end_8\n    MOV R0,#1\n    MOV [A3+24],R0\ncepl_grid_if_end_8:\ncepl_grid_if_end_7:\n    MOV R0,[A3+24]\ncepl_grid_fn_valid_return_2:\n    MOV A2,[A3]\n    ADD A3,#28\n    RET A2\ncepl_grid_fn_address:\n    ADD A3,#-24\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV A0,#0\n    MOV A1,A3\n    ADD A1,#16\n    MOV [A1],A0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    MOV A1,[A0]\n    MOV A0,A3\n    ADD A0,#16\n    MOV [A0],A1\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_grid_fn_index\n    MOV [A3+20],R0\n    MOV A0,A3\n    ADD A0,#20\n    MOV R0,[A0]\n    ADD R0,R0\n    MOV [A0],R0\n    MOV R1,[A3+20]\n    MOV A1,A3\n    ADD A1,#16\n    MOV A0,[A1]\n    MOV R2,R1\n    MOV R3,#0x8000\n    LT R2,R3\n    JZ R2,cepl_grid_addr_u16_low_9\n    ADD A0,R1\n    JMP cepl_grid_addr_u16_done_10\ncepl_grid_addr_u16_low_9:\n    ADD R1,#-32768\n    ADD A0,#16384\n    ADD A0,#16384\n    ADD A0,R1\ncepl_grid_addr_u16_done_10:\n    MOV [A1],A0\n    MOV A1,A3\n    ADD A1,#16\n    MOV A0,[A1]\ncepl_grid_fn_address_return_3:\n    MOV A2,[A3]\n    ADD A3,#24\n    RET A2\ncepl_grid_fn_fetch:\n    ADD A3,#-24\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV A0,#0\n    MOV A1,A3\n    ADD A1,#16\n    MOV [A1],A0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_grid_fn_address\n    MOV A1,A3\n    ADD A1,#16\n    MOV [A1],A0\n    MOV A1,A3\n    ADD A1,#16\n    MOV A0,[A1]\n    MOV R0,[A0]\n    MOV [A3+20],R0\n    MOV R0,[A3+20]\ncepl_grid_fn_fetch_return_4:\n    MOV A2,[A3]\n    ADD A3,#24\n    RET A2\ncepl_grid_fn_place:\n    ADD A3,#-24\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV [A3+16],R2\n    MOV A0,#0\n    MOV A1,A3\n    ADD A1,#20\n    MOV [A1],A0\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_grid_fn_address\n    MOV A1,A3\n    ADD A1,#20\n    MOV [A1],A0\n    MOV A1,A3\n    ADD A1,#20\n    MOV A0,[A1]\n    MOV R0,[A3+16]\n    MOV [A0],R0\ncepl_grid_fn_place_return_5:\n    MOV A2,[A3]\n    ADD A3,#24\n    RET A2\n","suggestedCommands":[],"fixedSymbols":[],"sdkLexicalProfile":"Shell Grammar compatible 0.6","versionArray":[0,2,2]};
const FOUR_RULES_PACKAGE={"format":"CePrUgnaLibrary","formatVersion":1,"name":"FOUR","version":"0.1.0","uses":[{"name":"GRID","major":0}],"functions":{"START":{"name":"START","args":["U32","U32"],"ret":"VOID","symbol":"cepl_four_fn_start","inline":false},"DROP":{"name":"DROP","args":["U32","U16","U16"],"ret":"U16","symbol":"cepl_four_fn_drop","inline":false},"WINNER":{"name":"WINNER","args":["U32"],"ret":"U16","symbol":"cepl_four_fn_winner","inline":false},"FULL":{"name":"FULL","args":["U32"],"ret":"U16","symbol":"cepl_four_fn_full","inline":false},"STATE":{"name":"STATE","args":["U32"],"ret":"U16","symbol":"cepl_four_fn_state","inline":false},"NEXT":{"name":"NEXT","args":["U16"],"ret":"U16","symbol":"cepl_four_fn_next","inline":false}},"source":"cepl_four_fn_clear:\n    ADD A3,#-16\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV R0,#0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+12],R0\ncepl_four_while_begin_9:\n    MOV R0,[A3+12]\n    MOV R1,#6\n    LT R0,R1\n    JZ R0,cepl_four_while_end_10\n    MOV R0,#0\n    MOV [A3+8],R0\ncepl_four_while_begin_11:\n    MOV R0,[A3+8]\n    MOV R1,#7\n    LT R0,R1\n    JZ R0,cepl_four_while_end_12\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    MOV R2,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    GRID PLACE A0 R0 R1 R2\n    MOV A0,A3\n    ADD A0,#8\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_four_while_begin_11\ncepl_four_while_end_12:\n    MOV A0,A3\n    ADD A0,#12\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_four_while_begin_9\ncepl_four_while_end_10:\ncepl_four_fn_clear_return_0:\n    MOV A2,[A3]\n    ADD A3,#16\n    RET A2\ncepl_four_fn_start:\n    ADD A3,#-12\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV A2,A3\n    ADD A2,#8\n    MOV [A2],A1\n    ADD A3,#-16\n    MOV A1,A3\n    ADD A1,#20\n    MOV A0,[A1]\n    MOV A2,A3\n    MOV [A2],A0\n    MOV A1,A3\n    ADD A1,#24\n    MOV A0,[A1]\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV R3,#7\n    MOV A2,A3\n    ADD A2,#8\n    MOV [A2],R3\n    MOV R3,#6\n    MOV A2,A3\n    ADD A2,#12\n    MOV [A2],R3\n    MOV A2,A3\n    MOV A0,[A2]\n    MOV A2,A3\n    ADD A2,#4\n    MOV A1,[A2]\n    MOV A2,A3\n    ADD A2,#8\n    MOV R0,[A2]\n    MOV A2,A3\n    ADD A2,#12\n    MOV R1,[A2]\n    GRID INIT A0 A1 R0 R1\n    ADD A3,#16\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_four_fn_clear\ncepl_four_fn_start_return_1:\n    MOV A2,[A3]\n    ADD A3,#12\n    RET A2\ncepl_four_fn_drop:\n    ADD A3,#-28\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#6\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,[A3+12]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_four_eq_true_14\n    JMP cepl_four_if_end_13\ncepl_four_eq_true_14:\n    MOV R0,#1\n    MOV [A3+16],R0\ncepl_four_if_end_13:\n    MOV R0,[A3+12]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_four_eq_true_16\n    JMP cepl_four_if_end_15\ncepl_four_eq_true_16:\n    MOV R0,#1\n    MOV [A3+16],R0\ncepl_four_if_end_15:\n    MOV R0,[A3+16]\n    JZ R0,cepl_four_eq_zero_true_18\n    JMP cepl_four_if_end_17\ncepl_four_eq_zero_true_18:\n    MOV R0,#0\n    JMP cepl_four_fn_drop_return_2\ncepl_four_if_end_17:\n    MOV R0,[A3+8]\n    MOV R1,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    GRID VALID A0 R0 R1\n    MOV [A3+16],R0\n    MOV R0,[A3+16]\n    JZ R0,cepl_four_eq_zero_true_20\n    JMP cepl_four_if_end_19\ncepl_four_eq_zero_true_20:\n    MOV R0,#0\n    JMP cepl_four_fn_drop_return_2\ncepl_four_if_end_19:\n    MOV R0,#6\n    MOV [A3+20],R0\ncepl_four_while_begin_21:\n    MOV R0,[A3+20]\n    JZ R0,cepl_four_while_end_22\n    MOV A0,A3\n    ADD A0,#20\n    MOV R0,[A0]\n    ADD R0,#-1\n    MOV [A0],R0\n    MOV R0,[A3+8]\n    MOV R1,[A3+20]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    GRID FETCH A0 R0 R1\n    MOV [A3+24],R0\n    MOV R0,[A3+24]\n    JZ R0,cepl_four_eq_zero_true_24\n    JMP cepl_four_if_end_23\ncepl_four_eq_zero_true_24:\n    MOV R0,[A3+8]\n    MOV R1,[A3+20]\n    MOV R2,[A3+12]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    GRID PLACE A0 R0 R1 R2\n    MOV R0,#1\n    JMP cepl_four_fn_drop_return_2\ncepl_four_if_end_23:\n    JMP cepl_four_while_begin_21\ncepl_four_while_end_22:\n    MOV R0,#0\ncepl_four_fn_drop_return_2:\n    MOV A2,[A3]\n    ADD A3,#28\n    RET A2\ncepl_four_fn_line:\n    ADD A3,#-44\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV [A3+16],R2\n    MOV [A3+20],R3\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+28],R0\n    MOV R0,#0\n    MOV [A3+32],R0\n    MOV R0,#0\n    MOV [A3+36],R0\n    MOV R0,#0\n    MOV [A3+40],R0\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    GRID FETCH A0 R0 R1\n    MOV [A3+24],R0\n    MOV R0,[A3+24]\n    JZ R0,cepl_four_eq_zero_true_26\n    JMP cepl_four_if_end_25\ncepl_four_eq_zero_true_26:\n    MOV R0,#0\n    JMP cepl_four_fn_line_return_3\ncepl_four_if_end_25:\n    MOV R0,[A3+8]\n    MOV [A3+32],R0\n    MOV R0,[A3+12]\n    MOV [A3+36],R0\n    MOV R0,#1\n    MOV [A3+40],R0\ncepl_four_while_begin_27:\n    MOV R0,[A3+40]\n    MOV R1,#4\n    LT R0,R1\n    JZ R0,cepl_four_while_end_28\n    MOV A0,A3\n    ADD A0,#32\n    MOV R0,[A0]\n    MOV R1,[A3+16]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV A0,A3\n    ADD A0,#36\n    MOV R0,[A0]\n    MOV R1,[A3+20]\n    ADD R0,R1\n    MOV [A0],R0\n    MOV R0,[A3+32]\n    MOV R1,[A3+36]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    GRID FETCH A0 R0 R1\n    MOV [A3+28],R0\n    MOV R0,[A3+28]\n    MOV R1,[A3+24]\n    SUB R0,R1\n    JZ R0,cepl_four_if_end_29\n    MOV R0,#0\n    JMP cepl_four_fn_line_return_3\ncepl_four_if_end_29:\n    MOV A0,A3\n    ADD A0,#40\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_four_while_begin_27\ncepl_four_while_end_28:\n    MOV R0,[A3+24]\ncepl_four_fn_line_return_3:\n    MOV A2,[A3]\n    ADD A3,#44\n    RET A2\ncepl_four_fn_rise:\n    ADD A3,#-36\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV [A3+8],R0\n    MOV [A3+12],R1\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+20],R0\n    MOV R0,#0\n    MOV [A3+24],R0\n    MOV R0,#0\n    MOV [A3+28],R0\n    MOV R0,#0\n    MOV [A3+32],R0\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    GRID FETCH A0 R0 R1\n    MOV [A3+16],R0\n    MOV R0,[A3+16]\n    JZ R0,cepl_four_eq_zero_true_31\n    JMP cepl_four_if_end_30\ncepl_four_eq_zero_true_31:\n    MOV R0,#0\n    JMP cepl_four_fn_rise_return_4\ncepl_four_if_end_30:\n    MOV R0,[A3+8]\n    MOV [A3+24],R0\n    MOV R0,[A3+12]\n    MOV [A3+28],R0\n    MOV R0,#1\n    MOV [A3+32],R0\ncepl_four_while_begin_32:\n    MOV R0,[A3+32]\n    MOV R1,#4\n    LT R0,R1\n    JZ R0,cepl_four_while_end_33\n    MOV A0,A3\n    ADD A0,#24\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    MOV A0,A3\n    ADD A0,#28\n    MOV R0,[A0]\n    ADD R0,#-1\n    MOV [A0],R0\n    MOV R0,[A3+24]\n    MOV R1,[A3+28]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    GRID FETCH A0 R0 R1\n    MOV [A3+20],R0\n    MOV R0,[A3+20]\n    MOV R1,[A3+16]\n    SUB R0,R1\n    JZ R0,cepl_four_if_end_34\n    MOV R0,#0\n    JMP cepl_four_fn_rise_return_4\ncepl_four_if_end_34:\n    MOV A0,A3\n    ADD A0,#32\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_four_while_begin_32\ncepl_four_while_end_33:\n    MOV R0,[A3+16]\ncepl_four_fn_rise_return_4:\n    MOV A2,[A3]\n    ADD A3,#36\n    RET A2\ncepl_four_fn_winner:\n    ADD A3,#-20\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV R0,#0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+12],R0\ncepl_four_while_begin_35:\n    MOV R0,[A3+12]\n    MOV R1,#6\n    LT R0,R1\n    JZ R0,cepl_four_while_end_36\n    MOV R0,#0\n    MOV [A3+8],R0\ncepl_four_while_begin_37:\n    MOV R0,[A3+8]\n    MOV R1,#4\n    LT R0,R1\n    JZ R0,cepl_four_while_end_38\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    MOV R2,#1\n    MOV R3,#0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_four_fn_line\n    MOV [A3+16],R0\n    MOV R0,[A3+16]\n    JZ R0,cepl_four_if_end_39\n    MOV R0,[A3+16]\n    JMP cepl_four_fn_winner_return_5\ncepl_four_if_end_39:\n    MOV A0,A3\n    ADD A0,#8\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_four_while_begin_37\ncepl_four_while_end_38:\n    MOV A0,A3\n    ADD A0,#12\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_four_while_begin_35\ncepl_four_while_end_36:\n    MOV R0,#0\n    MOV [A3+8],R0\ncepl_four_while_begin_40:\n    MOV R0,[A3+8]\n    MOV R1,#7\n    LT R0,R1\n    JZ R0,cepl_four_while_end_41\n    MOV R0,#0\n    MOV [A3+12],R0\ncepl_four_while_begin_42:\n    MOV R0,[A3+12]\n    MOV R1,#3\n    LT R0,R1\n    JZ R0,cepl_four_while_end_43\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    MOV R2,#0\n    MOV R3,#1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_four_fn_line\n    MOV [A3+16],R0\n    MOV R0,[A3+16]\n    JZ R0,cepl_four_if_end_44\n    MOV R0,[A3+16]\n    JMP cepl_four_fn_winner_return_5\ncepl_four_if_end_44:\n    MOV A0,A3\n    ADD A0,#12\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_four_while_begin_42\ncepl_four_while_end_43:\n    MOV A0,A3\n    ADD A0,#8\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_four_while_begin_40\ncepl_four_while_end_41:\n    MOV R0,#0\n    MOV [A3+12],R0\ncepl_four_while_begin_45:\n    MOV R0,[A3+12]\n    MOV R1,#3\n    LT R0,R1\n    JZ R0,cepl_four_while_end_46\n    MOV R0,#0\n    MOV [A3+8],R0\ncepl_four_while_begin_47:\n    MOV R0,[A3+8]\n    MOV R1,#4\n    LT R0,R1\n    JZ R0,cepl_four_while_end_48\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    MOV R2,#1\n    MOV R3,#1\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_four_fn_line\n    MOV [A3+16],R0\n    MOV R0,[A3+16]\n    JZ R0,cepl_four_if_end_49\n    MOV R0,[A3+16]\n    JMP cepl_four_fn_winner_return_5\ncepl_four_if_end_49:\n    MOV A0,A3\n    ADD A0,#8\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_four_while_begin_47\ncepl_four_while_end_48:\n    MOV A0,A3\n    ADD A0,#12\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_four_while_begin_45\ncepl_four_while_end_46:\n    MOV R0,#3\n    MOV [A3+12],R0\ncepl_four_while_begin_50:\n    MOV R0,[A3+12]\n    MOV R1,#6\n    LT R0,R1\n    JZ R0,cepl_four_while_end_51\n    MOV R0,#0\n    MOV [A3+8],R0\ncepl_four_while_begin_52:\n    MOV R0,[A3+8]\n    MOV R1,#4\n    LT R0,R1\n    JZ R0,cepl_four_while_end_53\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_four_fn_rise\n    MOV [A3+16],R0\n    MOV R0,[A3+16]\n    JZ R0,cepl_four_if_end_54\n    MOV R0,[A3+16]\n    JMP cepl_four_fn_winner_return_5\ncepl_four_if_end_54:\n    MOV A0,A3\n    ADD A0,#8\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_four_while_begin_52\ncepl_four_while_end_53:\n    MOV A0,A3\n    ADD A0,#12\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_four_while_begin_50\ncepl_four_while_end_51:\n    MOV R0,#0\ncepl_four_fn_winner_return_5:\n    MOV A2,[A3]\n    ADD A3,#20\n    RET A2\ncepl_four_fn_full:\n    ADD A3,#-20\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV R0,#0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV R0,#0\n    MOV [A3+16],R0\n    MOV R0,#0\n    MOV [A3+12],R0\ncepl_four_while_begin_55:\n    MOV R0,[A3+12]\n    MOV R1,#6\n    LT R0,R1\n    JZ R0,cepl_four_while_end_56\n    MOV R0,#0\n    MOV [A3+8],R0\ncepl_four_while_begin_57:\n    MOV R0,[A3+8]\n    MOV R1,#7\n    LT R0,R1\n    JZ R0,cepl_four_while_end_58\n    MOV R0,[A3+8]\n    MOV R1,[A3+12]\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    GRID FETCH A0 R0 R1\n    MOV [A3+16],R0\n    MOV R0,[A3+16]\n    JZ R0,cepl_four_eq_zero_true_60\n    JMP cepl_four_if_end_59\ncepl_four_eq_zero_true_60:\n    MOV R0,#0\n    JMP cepl_four_fn_full_return_6\ncepl_four_if_end_59:\n    MOV A0,A3\n    ADD A0,#8\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_four_while_begin_57\ncepl_four_while_end_58:\n    MOV A0,A3\n    ADD A0,#12\n    MOV R0,[A0]\n    ADD R0,#1\n    MOV [A0],R0\n    JMP cepl_four_while_begin_55\ncepl_four_while_end_56:\n    MOV R0,#1\ncepl_four_fn_full_return_6:\n    MOV A2,[A3]\n    ADD A3,#20\n    RET A2\ncepl_four_fn_state:\n    ADD A3,#-16\n    MOV [A3],A2\n    MOV A2,A3\n    ADD A2,#4\n    MOV [A2],A0\n    MOV R0,#0\n    MOV [A3+8],R0\n    MOV R0,#0\n    MOV [A3+12],R0\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_four_fn_winner\n    MOV [A3+8],R0\n    MOV R0,[A3+8]\n    JZ R0,cepl_four_if_end_61\n    MOV R0,[A3+8]\n    JMP cepl_four_fn_state_return_7\ncepl_four_if_end_61:\n    MOV A1,A3\n    ADD A1,#4\n    MOV A0,[A1]\n    CALL A2,cepl_four_fn_full\n    MOV [A3+12],R0\n    MOV R0,[A3+12]\n    JZ R0,cepl_four_if_end_62\n    MOV R0,#3\n    JMP cepl_four_fn_state_return_7\ncepl_four_if_end_62:\n    MOV R0,#0\ncepl_four_fn_state_return_7:\n    MOV A2,[A3]\n    ADD A3,#16\n    RET A2\ncepl_four_fn_next:\n    ADD A3,#-4\n    MOV [A3],R0\n    MOV R0,[A3]\n    MOV R1,#1\n    SUB R0,R1\n    JZ R0,cepl_four_eq_true_64\n    JMP cepl_four_if_end_63\ncepl_four_eq_true_64:\n    MOV R0,#2\n    JMP cepl_four_fn_next_return_8\ncepl_four_if_end_63:\n    MOV R0,[A3]\n    MOV R1,#2\n    SUB R0,R1\n    JZ R0,cepl_four_eq_true_66\n    JMP cepl_four_if_end_65\ncepl_four_eq_true_66:\n    MOV R0,#1\n    JMP cepl_four_fn_next_return_8\ncepl_four_if_end_65:\n    MOV R0,#0\ncepl_four_fn_next_return_8:\n    ADD A3,#4\n    RET A2\n","suggestedCommands":[],"fixedSymbols":[],"sdkLexicalProfile":"Shell Grammar compatible 0.6","versionArray":[0,1,0]};
const FOUR_PROJECT="REM \"CePr FOUR rules regression\"\nMODULE FOURTEST\nVERSION 0 1 0\nUSE FOUR 0\nUSE GRID 0\nCOMMAND RUN RUN\n";
const FOUR_SOURCE="; FOUR regression test. Uses FOUR public rules and GRID inspection/setup.\nDEFINE RUN\n    ARRAY G U16 4 0\n    ARRAY BOARD U16 42 0\n    VAR V U16 0\n    VAR OK U16 0\n    VAR S U16 0\n\n    ; START and clear.\n    FOUR START G BOARD\n    GRID FETCH V G 0 0\n    IF NZ V\n        WRITE \"FAIL 01\"\n        NL\n        RETURN\n    END\n    GRID FETCH V G 6 5\n    IF NZ V\n        WRITE \"FAIL 02\"\n        NL\n        RETURN\n    END\n\n    ; Invalid player and column.\n    FOUR DROP OK G 0 0\n    IF NZ OK\n        WRITE \"FAIL 03\"\n        NL\n        RETURN\n    END\n    FOUR DROP OK G 7 1\n    IF NZ OK\n        WRITE \"FAIL 04\"\n        NL\n        RETURN\n    END\n\n    ; Gravity and full-column rejection.\n    FOUR DROP OK G 3 1\n    IF EQ OK 0\n        WRITE \"FAIL 05\"\n        NL\n        RETURN\n    END\n    GRID FETCH V G 3 5\n    IF NE V 1\n        WRITE \"FAIL 06\"\n        NL\n        RETURN\n    END\n\n    FOUR DROP OK G 3 2\n    GRID FETCH V G 3 4\n    IF NE V 2\n        WRITE \"FAIL 07\"\n        NL\n        RETURN\n    END\n\n    FOUR DROP OK G 3 1\n    FOUR DROP OK G 3 2\n    FOUR DROP OK G 3 1\n    FOUR DROP OK G 3 2\n    FOUR DROP OK G 3 1\n    IF NZ OK\n        WRITE \"FAIL 08\"\n        NL\n        RETURN\n    END\n\n    ; Horizontal win.\n    FOUR START G BOARD\n    FOUR DROP OK G 0 1\n    FOUR DROP OK G 1 1\n    FOUR DROP OK G 2 1\n    FOUR DROP OK G 3 1\n    FOUR STATE S G\n    IF NE S 1\n        WRITE \"FAIL 09\"\n        NL\n        RETURN\n    END\n\n    ; Vertical win.\n    FOUR START G BOARD\n    FOUR DROP OK G 6 2\n    FOUR DROP OK G 6 2\n    FOUR DROP OK G 6 2\n    FOUR DROP OK G 6 2\n    FOUR WINNER S G\n    IF NE S 2\n        WRITE \"FAIL 10\"\n        NL\n        RETURN\n    END\n\n    ; Down-right diagonal: (0,2),(1,3),(2,4),(3,5).\n    FOUR START G BOARD\n    GRID PLACE G 0 2 1\n    GRID PLACE G 1 3 1\n    GRID PLACE G 2 4 1\n    GRID PLACE G 3 5 1\n    FOUR WINNER S G\n    IF NE S 1\n        WRITE \"FAIL 11\"\n        NL\n        RETURN\n    END\n\n    ; Up-right diagonal: (0,5),(1,4),(2,3),(3,2).\n    FOUR START G BOARD\n    GRID PLACE G 0 5 2\n    GRID PLACE G 1 4 2\n    GRID PLACE G 2 3 2\n    GRID PLACE G 3 2 2\n    FOUR WINNER S G\n    IF NE S 2\n        WRITE \"FAIL 12\"\n        NL\n        RETURN\n    END\n\n    ; Full board without any four-in-a-row => draw.\n    FOUR START G BOARD\n    ; y=0: 1 1 1 2 1 2 2\n    GRID PLACE G 0 0 1\n    GRID PLACE G 1 0 1\n    GRID PLACE G 2 0 1\n    GRID PLACE G 3 0 2\n    GRID PLACE G 4 0 1\n    GRID PLACE G 5 0 2\n    GRID PLACE G 6 0 2\n    ; y=1: 2 1 1 2 2 2 1\n    GRID PLACE G 0 1 2\n    GRID PLACE G 1 1 1\n    GRID PLACE G 2 1 1\n    GRID PLACE G 3 1 2\n    GRID PLACE G 4 1 2\n    GRID PLACE G 5 1 2\n    GRID PLACE G 6 1 1\n    ; y=2: 2 1 2 1 2 1 2\n    GRID PLACE G 0 2 2\n    GRID PLACE G 1 2 1\n    GRID PLACE G 2 2 2\n    GRID PLACE G 3 2 1\n    GRID PLACE G 4 2 2\n    GRID PLACE G 5 2 1\n    GRID PLACE G 6 2 2\n    ; y=3: 2 2 2 1 2 2 1\n    GRID PLACE G 0 3 2\n    GRID PLACE G 1 3 2\n    GRID PLACE G 2 3 2\n    GRID PLACE G 3 3 1\n    GRID PLACE G 4 3 2\n    GRID PLACE G 5 3 2\n    GRID PLACE G 6 3 1\n    ; y=4: 1 2 1 2 1 2 1\n    GRID PLACE G 0 4 1\n    GRID PLACE G 1 4 2\n    GRID PLACE G 2 4 1\n    GRID PLACE G 3 4 2\n    GRID PLACE G 4 4 1\n    GRID PLACE G 5 4 2\n    GRID PLACE G 6 4 1\n    ; y=5: 1 2 1 2 2 1 2\n    GRID PLACE G 0 5 1\n    GRID PLACE G 1 5 2\n    GRID PLACE G 2 5 1\n    GRID PLACE G 3 5 2\n    GRID PLACE G 4 5 2\n    GRID PLACE G 5 5 1\n    GRID PLACE G 6 5 2\n\n    FOUR STATE S G\n    IF NE S 3\n        WRITE \"FAIL 13 state=\"\n        PRINT S 10\n        NL\n        RETURN\n    END\n\n    ; NEXT.\n    FOUR NEXT V 1\n    IF NE V 2\n        WRITE \"FAIL 14\"\n        NL\n        RETURN\n    END\n    FOUR NEXT V 2\n    IF NE V 1\n        WRITE \"FAIL 15\"\n        NL\n        RETURN\n    END\n    FOUR NEXT V 9\n    IF NZ V\n        WRITE \"FAIL 16\"\n        NL\n        RETURN\n    END\n\n    WRITE \"PASS FOUR\"\n    NL\n    RETURN\nEND\n";
const $=id=>document.getElementById(id);
const els={project:$('ceprProject'),source:$('ceprSource'),status:$('ceprStatus'),meta:$('ceprMeta'),sdk:$('ceprSdkProject'),gen:$('ceprGeneratedSource'),asm:$('ceprGeneratedAsm'),libs:$('ceprLibraryList'),cmd:$('ceprRunCommand')};
let lastCompile=null,lastCeprBuild=null;
function h(s){return String(s).replace(/[&<>\"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','\"':'&quot;'}[c]));}
function status(msg,kind=''){els.status.className='status '+kind;els.status.textContent=msg;}
function setDownloads(buildOn,libOn=false){$('ceprDownloadBinBtn').disabled=!buildOn;$('ceprDownloadPasteBtn').disabled=!buildOn;$('ceprDownloadAsmBtn').disabled=!buildOn;$('ceprDownloadLibBtn').disabled=!libOn;}
function saveCepr(){try{localStorage.setItem(storageKey('cepr-project'),els.project.value);localStorage.setItem(storageKey('cepr-source'),els.source.value);localStorage.setItem(storageKey('cepr-command'),els.cmd.value);saveLibraryState();}catch(_){}}
function loadCepr(){try{els.project.value=localStorage.getItem(storageKey('cepr-project'))||HELLO_PROJECT;els.source.value=localStorage.getItem(storageKey('cepr-source'))||HELLO_SOURCE;els.cmd.value=localStorage.getItem(storageKey('cepr-command'))||'CHESSGAME RUN';}catch(_){els.project.value=HELLO_PROJECT;els.source.value=HELLO_SOURCE;els.cmd.value='CHESSGAME RUN';}}
function renderCeprLibraries(){const libs=importedLibraries||[];els.libs.innerHTML=libs.length?libs.map((p,i)=>`<div class="lib"><strong>${h(p.name)}</strong> ${h(p.version)}<br><span class="small muted">${h(Object.keys(p.functions||{}).join(', ')||'no public functions')}</span><br><button class="danger small" data-cepr-remove="${i}" style="margin-top:6px">Remove</button></div>`).join(''):'<span class="small muted">none</span>';els.libs.querySelectorAll('[data-cepr-remove]').forEach(b=>b.addEventListener('click',()=>{importedLibraries.splice(Number(b.dataset.ceprRemove),1);renderLibraries();renderCeprLibraries();saveState();}));}
function renderMeta(c,b){if(!c){els.meta.innerHTML='';return;}const s=c.stats||{};els.meta.innerHTML=`<div class="kv"><b>Project</b><span>${h(c.project.kind+' '+c.project.name)}</span></div><div class="kv"><b>Language</b><span>0.15.5 STABLE</span></div><div class="kv"><b>Runtime libraries</b><span>${h((s.runtimeLibraries||[]).join(', ')||'none')}</span></div><div class="kv"><b>Functions</b><span>${s.functions||0}</span></div><div class="kv"><b>Image</b><span>${b?b.bytes.length+' B':'not built'}</span></div><div class="kv"><b>SUM16</b><span>${b?'0x'+b.sum.toString(16).toUpperCase().padStart(4,'0'):'n/a'}</span></div><div class="kv"><b>PIC audit</b><span>${b?b.picAudit.status:'not built'}</span></div>`;}
function compileCepr(){saveCepr();try{lastCompile=Lang.compile(els.project.value,els.source.value,importedLibraries);lastCeprBuild=null;els.sdk.value=lastCompile.sdkProject;els.gen.value=lastCompile.assemblySource;els.asm.value='';renderMeta(lastCompile,null);setDownloads(false,!!lastCompile.libraryPackage);status(`COMPILE PASS\nCePr Language 0.15.5 STABLE\nCompiler libraries: ${lastCompile.stats.compilerLibraries.join(', ')}\nRuntime libraries: ${lastCompile.stats.runtimeLibraries.join(', ')||'none'}\nBackend: shared Browser SDK 0.3.18 STABLE core`,'ok');return lastCompile;}catch(e){lastCompile=null;lastCeprBuild=null;els.sdk.value='';els.gen.value='';els.asm.value='';renderMeta(null,null);setDownloads(false,false);status('COMPILE ERROR\n'+e.message,'err');throw e;}}
function buildCepr(){const c=compileCepr();try{if(c.project.kind==='LIBRARY')throw new Error('LIBRARY projects compile to a .cpl.json package; use Download library package');lastCeprBuild=CeprSDK.buildModule(c.sdkProject,c.assemblySource,allLibraries());els.asm.value=lastCeprBuild.asm;renderMeta(c,lastCeprBuild);setDownloads(true,false);const warns=(lastCeprBuild.warnings||[]).map(w=>'WARNING '+w.code+': '+w.message).join('\n');status(`BUILD PASS\n${lastCeprBuild.load}\nPIC AUDIT ${lastCeprBuild.picAudit.status}\nCePr 0.15.5 STABLE → SDK 0.3.18 STABLE core → Module Format 5${warns?'\n'+warns:''}`,'ok');return lastCeprBuild;}catch(e){lastCeprBuild=null;els.asm.value='';renderMeta(c,null);setDownloads(false,!!c.libraryPackage);status('BUILD ERROR\n'+e.message,'err');throw e;}}
async function runCepr(){try{const b=buildCepr();status('Build PASS. Booting embedded OS 0.9.0 STABLE…','ok');await bootOS();terminalBusy=true;updateEmuStatus();await loadBuiltModule(b);const cmd=els.cmd.value.trim();if(cmd){const mark=termText.length;machine.mem.feedText(cmd+'\r');await runUntilPrompt(mark,Math.max(3000000,(b.bytes?.length||0)*64),false);}terminalBusy=false;updateEmuStatus();focusTerminal();status(`RUN PASS\n${b.load}\n${cmd?'Command: '+cmd+'\n':''}ILL=${machine.cpu.illCount} FAULT_LOCK=${machine.cpu.faultLock?1:0}`,'ok');return b;}catch(e){terminalBusy=false;status('RUN ERROR\n'+e.message,'err');updateEmuStatus();throw e;}}
function upsertPackage(p){p=CeprSDK.normalizePackage(p);const i=importedLibraries.findIndex(x=>x.name===p.name&&x.version===p.version);if(i>=0)importedLibraries[i]=p;else importedLibraries.push(p);}
function loadFourDemo(){upsertPackage(FOUR_GRID_PACKAGE);upsertPackage(FOUR_RULES_PACKAGE);els.project.value=FOUR_PROJECT;els.source.value=FOUR_SOURCE;els.cmd.value='FOURTEST RUN';renderLibraries();renderCeprLibraries();saveState();saveCepr();status('FOUR validation loaded: GRID 0.2.2 STABLE + FOUR 0.1.0 RC1.','ok');}
function restore(){els.project.value=HELLO_PROJECT;els.source.value=HELLO_SOURCE;els.cmd.value='CHESSGAME RUN';upsertPackage(CHESS_PACKAGE);upsertPackage(CHESSAI_PACKAGE);renderLibraries();renderCeprLibraries();saveCepr();status('CHESSGAME 0.1.3 RC4 restored.','ok');}
function setMode(mode){const cepr=mode!=='native';$('ceprWorkspace').classList.toggle('hidden',!cepr);$('nativeToolbar').classList.toggle('hidden',cepr);document.querySelectorAll('.nativePanel').forEach(x=>x.classList.toggle('hidden',cepr));$('modeCeprBtn').classList.toggle('modeactive',cepr);$('modeNativeBtn').classList.toggle('modeactive',!cepr);try{localStorage.setItem(storageKey('mode'),cepr?'cepr':'native');}catch(_){};if(cepr)renderCeprLibraries();}
async function loadTextFile(input,target){const f=input.files?.[0];if(!f)return;target.value=await f.text();saveCepr();input.value='';}
$('modeCeprBtn').addEventListener('click',()=>setMode('cepr'));$('modeNativeBtn').addEventListener('click',()=>setMode('native'));
els.project.addEventListener('input',saveCepr);els.source.addEventListener('input',saveCepr);els.cmd.addEventListener('input',saveCepr);
$('ceprCompileBtn').addEventListener('click',()=>{try{compileCepr();}catch(_){}});$('ceprBuildBtn').addEventListener('click',()=>{try{buildCepr();}catch(_){}});$('ceprRunBtn').addEventListener('click',()=>{runCepr().catch(()=>{});});$('ceprFourBtn').addEventListener('click',loadFourDemo);$('ceprRestoreBtn').addEventListener('click',restore);
$('ceprSourceFile').addEventListener('change',e=>loadTextFile(e.target,els.source));$('ceprProjectFile').addEventListener('change',e=>loadTextFile(e.target,els.project));
$('ceprLibFiles').addEventListener('change',async e=>{try{for(const f of Array.from(e.target.files||[]))upsertPackage(JSON.parse(await f.text()));renderLibraries();renderCeprLibraries();saveState();status('Imported CePr runtime library package(s).','ok');}catch(err){status('LIBRARY LOAD ERROR\n'+err.message,'err');}finally{e.target.value='';}});
$('ceprDownloadBinBtn').addEventListener('click',()=>{if(lastCeprBuild)downloadBlob(`${lastCeprBuild.project.name}.bin`,lastCeprBuild.bytes);});$('ceprDownloadPasteBtn').addEventListener('click',()=>{if(lastCeprBuild)downloadBlob(`${lastCeprBuild.project.name}_PASTE.txt`,lastCeprBuild.paste,'text/plain');});$('ceprDownloadAsmBtn').addEventListener('click',()=>{if(lastCeprBuild)downloadBlob(`${lastCeprBuild.project.name}_generated.asm`,lastCeprBuild.asm,'text/plain');});$('ceprDownloadLibBtn').addEventListener('click',()=>{if(lastCompile?.libraryPackage){const p=lastCompile.libraryPackage;downloadBlob(`${p.name}_${p.version.replaceAll('.', '_')}.cpl.json`,JSON.stringify(p,null,2)+'\n','application/json');}});
upsertPackage(CHESS_PACKAGE);upsertPackage(CHESSAI_PACKAGE);loadCepr();renderLibraries();renderCeprLibraries();let mode='cepr';try{mode=localStorage.getItem(storageKey('mode'))||'cepr';}catch(_){}setMode(mode);
globalThis.CeprSDK0316STABLE={Lang,compileCepr,buildCepr,runCepr,loadFourDemo,setMode,get lastCompile(){return lastCompile;},get lastBuild(){return lastCeprBuild;}};
if(new URLSearchParams(location.search).get('selftest')==='1')setTimeout(async()=>{try{setMode('cepr');loadFourDemo();const b=await runCepr();const ok=termText.includes('PASS FOUR')&&machine.cpu.illCount===0&&!machine.cpu.faultLock&&b.picAudit.status==='PASS';document.body.dataset.selftest=ok?'PASS':'FAIL';document.body.dataset.selftestBytes=String(b.bytes.length);document.body.dataset.selftestSum='0x'+b.sum.toString(16).toUpperCase().padStart(4,'0');}catch(e){document.body.dataset.selftest='ERROR';document.body.dataset.selftestError=String(e.message||e);}},0);
})();