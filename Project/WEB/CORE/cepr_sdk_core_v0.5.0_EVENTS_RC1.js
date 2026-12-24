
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
    EVENT_NEXT: 0x00010108,
    EVENT_SEND: 0x0001010C,
    EVENT_INTEREST: 0x00010110,
    EP_SEND: 0x00010100,
    EP_RECV: 0x00010104,
    SEND: 0x000100C0,
    RECV: 0x000100C4,
    MEMABI_MAGIC: 0x000100D4,
    MEM_ALLOC: 0x000100D8,
    MEM_MARK: 0x000100DC,
    MEM_RELEASE: 0x000100E4,
    MEM_RESET: 0x000100E8,
    POOL_CREATE: 0x000100EC,
    POOL_GET: 0x000100F0,
    POOL_FREE: 0x000100F4,
    POOL_DESTROY: 0x000100F8,
    MEM_GET_INFO: 0x000100FC,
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
      if(!Number.isSafeInteger(v)) throw new Error(`integer outside exact JavaScript range in expression ${expr}`);
      total += sign*v;
      if(!Number.isSafeInteger(total)) throw new Error(`integer outside exact JavaScript range in expression ${expr}`);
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
    let m=t.match(/^\.dword\s+(.+)$/i); if(m) return splitArgs(m[1]).length*4;
    m=t.match(/^\.word\s+(.+)$/i); if(m) return splitArgs(m[1]).length*2;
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

  function assembleRaw(source){
    const lines=parseSource(source);
    const symbols={}; let pc=0; let orgBase=0;
    function readExpr(expr,rec){
      try { return parseExpr(expr,symbols); }
      catch(e) { throw new Error(`line ${rec.ln}: ${e.message}`); }
    }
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
        symbols[name]=readExpr(m[2],rec); continue;
      }
      m=rec.text.match(/^\.org\s+(.+)$/i);
      if(m){ pc=readExpr(m[1],rec); if(!Number.isSafeInteger(pc) || pc<0 || pc>0xFFFFFFFF) throw new Error(`line ${rec.ln}: .org out of U32 address range`); if(orgBase===0) orgBase=pc; continue; }
      pc += instructionSize(rec.text);
    }
    // pass 2
    pc=0; const bytes=[]; const listing=[];
    function emit(v){ bytes[pc]=v&255; pc++; }
    function emit16(v){ for(const b of le16(v)) emit(b); }
    function emit32(v){ for(const b of le32(v)) emit(b); }
    function checked(v,lo,hi,rec,kind){
      if(!Number.isSafeInteger(v) || v<lo || v>hi)
        throw new Error(`line ${rec.ln}: ${kind} ${v} out of range (${lo}..${hi}); refusing silent truncation`);
      return v;
    }
    function rel16(target, I, rec){ const d=target-I; if(!Number.isSafeInteger(d) || d<-32768 || d>32767) throw new Error(`line ${rec.ln}: relative target out of range (${d})`); return d; }

    for(const rec of lines){
      if(!rec.text) continue;
      const start=pc;
      let m=rec.text.match(/^\.equ\b/i); if(m) continue;
      m=rec.text.match(/^\.org\s+(.+)$/i); if(m){ pc=checked(readExpr(m[1],rec),0,0xFFFFFFFF,rec,'.org address'); continue; }
      m=rec.text.match(/^\.dword\s+(.+)$/i); if(m){ for(const e of splitArgs(m[1])) emit32(checked(readExpr(e,rec),-2147483648,0xFFFFFFFF,rec,`.dword expression '${e}'`)); listing.push({addr:start,bytes:bytes.slice(start,pc),text:rec.raw}); continue; }
      m=rec.text.match(/^\.word\s+(.+)$/i); if(m){ for(const e of splitArgs(m[1])) emit16(checked(readExpr(e,rec),-32768,65535,rec,`.word expression '${e}'`)); listing.push({addr:start,bytes:bytes.slice(start,pc),text:rec.raw}); continue; }
      m=rec.text.match(/^\.byte\s+(.+)$/i); if(m){ for(const e of splitArgs(m[1])) emit(checked(readExpr(e,rec),-128,255,rec,`.byte expression '${e}'`)); listing.push({addr:start,bytes:bytes.slice(start,pc),text:rec.raw}); continue; }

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
        else { emit(0xF1); emit16(rel16(readExpr(args[0],rec),start,rec)); }
      }
      else if(op==='JZ'){
        if(args.length!==2||!isDataReg(args[0])) throw new Error(`line ${rec.ln}: bad JZ`);
        emit(enc(0xE,regIndex(args[0]),0)); emit16(rel16(readExpr(args[1],rec),start,rec));
      }
      else if(op==='CALL'){
        if(args.length!==2||!isAddrReg(args[0])) throw new Error(`line ${rec.ln}: bad CALL`);
        emit(enc(0xE,regIndex(args[0]),1)); emit16(rel16(readExpr(args[1],rec),start,rec));
      }
      else if(op==='LEA'){
        if(args.length!==2||!isAddrReg(args[0])) throw new Error(`line ${rec.ln}: bad LEA`);
        emit(enc(0xE,regIndex(args[0]),2)); emit16(rel16(readExpr(args[1],rec),start,rec));
      }
      else if(['SUB','NAND','LT'].includes(op)){
        if(args.length!==2||!isDataReg(args[0])||!isDataReg(args[1])) throw new Error(`line ${rec.ln}: bad ${op}`);
        const opc={SUB:2,NAND:3,LT:4}[op]; emit(enc(opc,regIndex(args[0]),regIndex(args[1])));
      }
      else if(op==='ADD'){
        if(args.length!==2) throw new Error(`line ${rec.ln}: bad ADD`);
        const d=args[0],s=args[1];
        if(isDataReg(d) && isDataReg(s)) emit(enc(1,regIndex(d),regIndex(s)));
        else if(isDataReg(d) && s.startsWith('#')) { emit(enc(5,regIndex(d),1)); emit16(checked(readExpr(s.slice(1),rec),-32768,65535,rec,'ADD Rn immediate16')); }
        else if(isAddrReg(d) && isDataReg(s)) emit(enc(9,regIndex(d),regIndex(s)));
        else if(isAddrReg(d) && s.startsWith('#')) { emit(0xFC+regIndex(d)); emit16(checked(readExpr(s.slice(1),rec),-32768,32767,rec,'ADD An signed16 immediate')); }
        else throw new Error(`line ${rec.ln}: unsupported ADD '${rec.text}'`);
      }
      else if(op==='MOV'){
        if(args.length!==2) throw new Error(`line ${rec.ln}: bad MOV`);
        const d=args[0],s=args[1];
        if(isDataReg(d)&&isDataReg(s)) emit(enc(0,regIndex(d),regIndex(s)));
        else if(isDataReg(d)&&s.startsWith('#')) { emit(enc(5,regIndex(d),2)); emit16(checked(readExpr(s.slice(1),rec),-32768,65535,rec,'MOV Rn immediate16')); }
        else if(isAddrReg(d)&&isAddrReg(s)) emit(enc(8,regIndex(d),regIndex(s)));
        else if(isAddrReg(d)&&s.startsWith('#')) { emit(0xF8+regIndex(d)); emit32(checked(readExpr(s.slice(1),rec),-2147483648,0xFFFFFFFF,rec,'MOV An immediate32')); }
        else {
          let mm;
          if(isDataReg(d) && (mm=s.match(/^\[(A[0-3])\]$/i))) emit(enc(6,regIndex(d),regIndex(mm[1])));
          else if((mm=d.match(/^\[(A[0-3])\]$/i)) && isDataReg(s)) emit(enc(7,regIndex(mm[1]),regIndex(s)));
          else if(isAddrReg(d) && (mm=s.match(/^\[(A[0-3])\]$/i))) emit(enc(0xC,regIndex(d),regIndex(mm[1])));
          else if((mm=d.match(/^\[(A[0-3])\]$/i)) && isAddrReg(s)) emit(enc(0xD,regIndex(mm[1]),regIndex(s)));
          else if(isDataReg(d) && (mm=s.match(/^\[(A[0-3])\s*([+-])\s*(.+)\]$/i))) { emit(enc(0xA,regIndex(d),regIndex(mm[1]))); let val=readExpr(mm[3],rec); if(mm[2]==='-') val=-val; emit16(checked(val,-32768,32767,rec,'MOV [An+disp] signed16 displacement')); }
          else if((mm=d.match(/^\[(A[0-3])\s*([+-])\s*(.+)\]$/i)) && isDataReg(s)) { emit(enc(0xB,regIndex(mm[1]),regIndex(s))); let val=readExpr(mm[3],rec); if(mm[2]==='-') val=-val; emit16(checked(val,-32768,32767,rec,'MOV [An+disp] signed16 displacement')); }
          else if(isAddrReg(d) && (mm=s.match(/^\[\+(.+)\]$/i))) { emit(enc(5,regIndex(d),3)); emit16(rel16(readExpr(mm[1],rec),start,rec)); }
          else if((mm=d.match(/^\[\+(.+)\]$/i)) && isAddrReg(s)) { emit(enc(0xE,regIndex(s),3)); emit16(rel16(readExpr(mm[1],rec),start,rec)); }
          else throw new Error(`line ${rec.ln}: unsupported MOV '${rec.text}'`);
        }
      }
      else throw new Error(`line ${rec.ln}: unsupported op ${op}`);
      listing.push({addr:start,bytes:bytes.slice(start,pc),text:rec.raw});
    }
    // Fill sparse holes with zero if any .org advanced pc.
    const max=Math.max(bytes.length,pc);
    // DEV host guard before allocating a sparse raw image.
    if(max>8388608)throw Error('Image exceeds 8 MiB');
    const out=new Uint8Array(max); for(let i=0;i<max;i++) out[i]=bytes[i]??0;
    return {bytes:out,symbols,listing};
  }

  // Optional, explicitly opted-in far-reference relaxation for ISA 3.0.
  // No existing source changes behaviour unless it contains `.far_scratch An`
  // (or the caller explicitly passes {farScratch:'An'}).  This is deliberate:
  // an indirect far branch necessarily overwrites a register on this ISA.
  function assemble(source,options={}){
    const raw=String(source).replace(/\r/g,'');
    const all=raw.split('\n');
    let scratch=options.farScratch||null;
    const indices=[];
    for(let i=0;i<all.length;i++){
      const t=stripComment(all[i]);
      if(/^\.far_scratch\b/i.test(t)){
        const m=t.match(/^\.far_scratch\s+(A[0-3])$/i);
        if(!m) throw new Error(`line ${i+1}: expected .far_scratch A0, A1, A2 or A3`);
        const value=m[1].toUpperCase();
        if(scratch && scratch!==value) throw new Error(`line ${i+1}: conflicting far scratch registers (${scratch} / ${value})`);
        scratch=value; indices.push(i);
      }
    }
    if(!scratch) return assembleRaw(source);
    scratch=String(scratch).toUpperCase();
    if(!/^A[0-3]$/.test(scratch) || scratch==='A3')
      throw new Error('far scratch must be A0, A1 or A2 (A3 is the stack pointer)');
    if(/\b__(?:CEPR_FAR_|CEPR_LINE_)\d+_/i.test(raw)) throw new Error('reserved __CEPR_FAR_ / __CEPR_LINE_ symbol prefix in user source');
    const omitted=new Set(indices);
    const candidates=[];
    for(let i=0;i<all.length;i++){
      if(omitted.has(i)) continue;
      const rec=parseSource(all[i])[0];
      if(!rec || !rec.text) continue;
      const pm=rec.text.match(/^([a-z]+)\s+(.+)$/i);
      if(!pm) continue;
      const op=pm[1].toUpperCase(),args=splitArgs(pm[2]);
      let kind=null,target=null,dst=null;
      if(op==='JMP'&&args.length===1&&!isAddrReg(args[0])) {kind='JMP';target=args[0];}
      if(op==='JZ'&&args.length===2&&isDataReg(args[0])) {kind='JZ';dst=args[0];target=args[1];}
      if(op==='CALL'&&args.length===2&&isAddrReg(args[0])) {kind='CALL';dst=args[0];target=args[1];}
      if(op==='LEA'&&args.length===2&&isAddrReg(args[0])) {kind='LEA';dst=args[0];target=args[1];}
      if(op==='MOV'&&args.length===2){
        const read=args[1].match(/^\[\+(.+)\]$/i),write=args[0].match(/^\[\+(.+)\]$/i);
        if(isAddrReg(args[0])&&read){kind='PCREAD';dst=args[0];target=read[1];}
        if(isAddrReg(args[1])&&write){kind='PCWRITE';dst=args[1];target=write[1];}
      }
      if(kind) candidates.push({i,ln:i+1,label:rec.label,kind,dst,target,selected:false,count:0,sign:1});
    }
    if(!candidates.length) return assembleRaw(all.filter((_,i)=>!omitted.has(i)).join('\n'));
    const index=new Map(candidates.map(c=>[c.i,c]));
    function names(c){const b=`__CEPR_FAR_${c.ln}_`;return {anchor:b+'ANCHOR',taken:b+'TAKEN',resume:b+'RESUME',veneer:b+'VENEER'};}
    function longText(c,layout){
      const ns=names(c), reg=(c.kind==='LEA'||c.kind==='PCREAD')?c.dst:scratch;
      const parts=[];
      if(c.label) parts.push(`${c.label}:`);
      if(c.kind==='JZ') parts.push(`JZ ${c.dst},${ns.taken}`,`JMP ${ns.resume}`,`${ns.taken}:`);
      if(c.kind==='CALL') parts.push(`CALL ${c.dst},${ns.veneer}`,`JMP ${ns.resume}`,`${ns.veneer}:`);
      parts.push(`LEA ${reg},${ns.anchor}`,`${ns.anchor}:`);
      const unit=c.sign>0?32767:-32768;
      for(let j=0;j<c.count;j++) parts.push(`ADD ${reg},#${unit}`);
      // The last ADD uses an expression resolved AFTER all program sizes settle.
      const sum=unit*c.count;
      const suffix=sum>0?`-${sum}`:sum<0?`+${-sum}`:'';
      const residual=layout?'0':`${c.target}-${ns.anchor}${suffix}`;
      parts.push(`ADD ${reg},#${residual}`);
      if(c.kind==='JMP'||c.kind==='JZ'||c.kind==='CALL') parts.push(`JMP ${scratch}`);
      if(c.kind==='PCREAD') parts.push(`MOV ${c.dst},[${c.dst}]`);
      if(c.kind==='PCWRITE') parts.push(`MOV [${scratch}],${c.dst}`);
      if(c.kind==='CALL'||c.kind==='JZ') parts.push(`${ns.resume}:`);
      return parts.join('\n');
    }
    function render(layout){
      return all.map((s,i)=>{
        if(omitted.has(i)) return `; explicit far scratch directive: ${scratch}`;
        const c=index.get(i);
        if(!c) return s;
        if(c.selected) return longText(c,layout);
        if(layout) return (c.label?`${c.label}:\n`:'')+`__CEPR_LINE_${c.ln}_START:\n.byte 0,0,0`;
        return s;
      }).join('\n');
    }
    let settled=false;
    for(let iter=0;iter<64;iter++){
      const layout=assembleRaw(render(true));
      const sym=layout.symbols;
      layout._farLinePositions=Object.fromEntries(candidates.filter(c=>!c.selected).map(c=>[c.i,sym[`__CEPR_LINE_${c.ln}_START`]]));
      let change=false;
      for(const c of candidates){
        // Retrieve the original instruction position even without a source label.
        const target=parseExpr(c.target,sym);
        if(!c.selected){
          // The layout listing retains one 3-byte placeholder per candidate.
          const I=layout._farLinePositions?.[c.i];
          // I is assigned from a synthetic label, see the wrapper below.
          if(I===undefined) throw new Error(`line ${c.ln}: missing far-layout position`);
          const d=target-I;
          if(d < -32768 || d > 32767){
            if(c.kind==='CALL'&&c.dst.toUpperCase()===scratch)
              throw new Error(`line ${c.ln}: far CALL link register ${c.dst} equals far scratch ${scratch}`);
            if(c.kind==='PCWRITE'&&c.dst.toUpperCase()===scratch)
              throw new Error(`line ${c.ln}: far MOV store source ${c.dst} equals far scratch ${scratch}`);
            if((c.kind==='CALL'||c.kind==='JMP'||c.kind==='JZ'||c.kind==='PCWRITE') && scratch==='A2')
              throw new Error(`line ${c.ln}: A2 scratch is unsafe for branch/call (return link); choose A0 or A1`);
            c.selected=true;change=true;
          }
        } else {
          const anchor=sym[names(c).anchor];
          const d=target-anchor;
          const needSign=d<0?-1:1;
          const needed=d>32767?Math.ceil((d-32767)/32767):d < -32768?Math.ceil((-32768-d)/32768):0;
          if(c.count<needed || (c.sign!==needSign && needed>0)){
            c.count=Math.max(c.count,needed);
            c.sign=needSign;
            change=true;
          }
        }
      }
      if(!change){settled=true;break;}
    }
    if(!settled) throw new Error('far reference relaxation did not converge after 64 passes');
    const result=assembleRaw(render(false));
    result.farRelaxations=candidates.filter(c=>c.selected).map(c=>({line:c.ln,kind:c.kind,target:c.target,scratch:(c.kind==='LEA'||c.kind==='PCREAD')?c.dst:scratch,addChunks:c.count+1}));
    return result;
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
    const model={name:null,version:[0,1,0],format:5,formatSeen:false,uses:[],publics:{},commands:[],inlines:new Set(),fixeds:new Set()};
    const lines=String(text).replace(/\r/g,'').split('\n');
    for(let i=0;i<lines.length;i++){
      const raw=lines[i]; if(!raw.trim()) continue;
      let t; try{ t=tokenizeSDK(raw); }catch(e){ throw new Error(`project line ${i+1}: ${e.message}`); }
      if(!t.length) continue;
      if(t[0].quoted) throw new Error(`project line ${i+1}: directive cannot be quoted`);
      const op=t[0].value.toUpperCase();
      if(op==='REM') continue;
      if(op==='FORMAT'){
        if(t.length!==2 || t[1].quoted || !/^(?:CPM5|CPM6)$/i.test(t[1].value) || model.formatSeen)
          throw new Error(`project line ${i+1}: FORMAT CPM5 or FORMAT CPM6 (once)`);
        model.format=t[1].value.toUpperCase()==='CPM6'?6:5;model.formatSeen=true;continue;
      }
      if(op==='LIBRARY'){
        if(t.length!==2 || t[1].quoted) throw new Error(`project line ${i+1}: LIBRARY <namespace>`);
        if(model.name!==null) throw new Error(`project line ${i+1}: duplicate LIBRARY declaration`);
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
        if(Object.prototype.hasOwnProperty.call(model.publics,name)) throw new Error(`project line ${i+1}: duplicate PUBLIC ${name}`);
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
    if(model.uses.some(u=>u.name===model.name)) throw new Error(`USE ${model.name}: project cannot import itself`);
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
      if(Object.prototype.hasOwnProperty.call(functions,fnName)) throw new Error(`library ${name}: duplicate PUBLIC ${fnName}`);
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
    const useSeen=new Set();
    for(const u of uses){
      if(u.name===name) throw new Error(`library ${name}: USE ${u.name}: library cannot import itself`);
      if(useSeen.has(u.name)) throw new Error(`library ${name}: duplicate USE ${u.name}`);
      useSeen.add(u.name);
    }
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
      m=rec.text.match(/^\.(word|byte|dword)\s+(.+)$/i);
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
    if(layout.some(a=>a.reg==='A1'))lines.push('    ; CEPR_FAR_A1_LIVE');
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
      if(layout.some(a=>a.reg==='A1'))gen.push('    ; CEPR_FAR_A1_LIVE');
      gen.push(`    CALL A2,${fn.symbol}`);
      gen.push(`    MOV A2,[A3]`,`    ADD A3,#${frame}`);
      out.push(gen.join('\n'));
    }
    return out.join('\n');
  }

  function buildModule(projectText, localSource, libraryPackages){
    const project=parseLibraryProject(projectText);
    const format=project.format;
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
    if(resolved.length>32) warnings.push({code:'OS090_COMMAND_SLOTS',message:`OS 0.9.0 RC1 reference has 32 dynamic command slots; this module exports ${resolved.length} commands and is expected to be rejected by that target.`});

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

    const descs=resolved.map(c=>format===6
      ? `    .dword name_${c.name.toLowerCase()}-module_base, cmd_${c.name.toLowerCase()}-module_base\n    .word ${c.shape.min}, ${c.shape.max}\n    .dword sig_${c.name.toLowerCase()}-module_base`
      : `    .word name_${c.name.toLowerCase()}-module_base, cmd_${c.name.toLowerCase()}-module_base, ${c.shape.min}, ${c.shape.max}, sig_${c.name.toLowerCase()}-module_base`).join('\n');
    const rawStreamRequired=ordered.some(pkg=>/\bABI_(?:SEND|RECV)\b/.test(expandedMap.get(pkg.name)||''));
    const signedPrint16Required=ordered.some(pkg=>(expandedMap.get(pkg.name)||'').includes('CEPR_REQUIRES_ABI_0_7_SIGNED_PRINT16'));
    const stackGuardRequired=ordered.some(pkg=>(expandedMap.get(pkg.name)||'').includes('CEPR_REQUIRES_ABI_0_10_STACK'));
    const eventRequired=ordered.some(pkg=>/\bABI_EVENT_(?:NEXT|SEND|INTEREST)\b/.test(expandedMap.get(pkg.name)||''));
    const endpointRequired=eventRequired||ordered.some(pkg=>/\bABI_EP_(?:SEND|RECV)\b/.test(expandedMap.get(pkg.name)||''));
    if(endpointRequired&&rawStreamRequired)throw new Error('A module cannot require both raw STREAM and OS-owned ENDPOINT services');
    const requiredAbiMinor=stackGuardRequired?10:(eventRequired?9:endpointRequired?8:(signedPrint16Required?7:(rawStreamRequired?5:4)));
    const requiredAbiFeatures=(rawStreamRequired?0x001F:0x000F)|(signedPrint16Required?0x0100:0)|(endpointRequired?0x0200:0)|(eventRequired?0x0400:0);
    let asm=`; Generated by CePrUgna SDK v0.5.0 + CePr CPM6 RC1\n; Typed source operations + static link -> Module Format ${format}\n\n`+
`.equ ABI_STACK_ABORT, 0x00010114\n`+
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
`.equ ABI_EVENT_NEXT, 0x00010108\n`+
`.equ ABI_EVENT_SEND, 0x0001010C\n`+
`.equ ABI_EVENT_INTEREST, 0x00010110\n`+
`.equ ABI_EP_SEND, 0x00010100\n`+
`.equ ABI_EP_RECV, 0x00010104\n`+
`.equ ABI_SEND, 0x${ABI.SEND.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_RECV, 0x${ABI.RECV.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ MEMABI_MAGIC_ADDR, 0x${ABI.MEMABI_MAGIC.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_MEM_ALLOC, 0x${ABI.MEM_ALLOC.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_MEM_MARK, 0x${ABI.MEM_MARK.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_MEM_RELEASE, 0x${ABI.MEM_RELEASE.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_MEM_RESET, 0x${ABI.MEM_RESET.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_POOL_CREATE, 0x${ABI.POOL_CREATE.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_POOL_GET, 0x${ABI.POOL_GET.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_POOL_FREE, 0x${ABI.POOL_FREE.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_POOL_DESTROY, 0x${ABI.POOL_DESTROY.toString(16).toUpperCase().padStart(8,'0')}\n`+
`.equ ABI_MEM_GET_INFO, 0x${ABI.MEM_GET_INFO.toString(16).toUpperCase().padStart(8,'0')}\n\n`+
`${format===6?'.far_scratch A1\n':''}.org 0x00000000\nmodule_base:\n`+
(format===6 ? `    .byte 0x43,0x50,0x4D,0x36\n    .word 6\n    .word ${resolved.length}\n    .dword module_end-module_base\n    .dword module_descs-module_base\n    .dword module_name-module_base\n    .word 0\n    .word ${requiredAbiMinor}\n    .word 0x${requiredAbiFeatures.toString(16).toUpperCase().padStart(4,'0')}\n    .word ${project.version[0]},${project.version[1]},${project.version[2]}\n\nmodule_descs:\n${descs}\n\n` : `    .word 0x5043,0x354D\n    .word 5\n    .word ${resolved.length}\n    .word module_descs-module_base\n    .word module_name-module_base\n    .word module_end-module_base\n    .word 0\n    .word ${requiredAbiMinor}\n    .word 0x${requiredAbiFeatures.toString(16).toUpperCase().padStart(4,'0')}\n    .word ${project.version[0]},${project.version[1]},${project.version[2]}\n\nmodule_descs:\n${descs}\n\n`);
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
    let picAudit=auditPIC(asm,{fixedSymbols});
    let assembled=assemble(asm), bytes=assembled.bytes;
    if(format===5 && bytes.length>65535)throw new Error(`M5 image is ${bytes.length} bytes: maximum 65535; add FORMAT CPM6 to the .project`);
    if(format===6 && bytes.length>8388608)throw new Error(`CPM6 image is ${bytes.length} bytes: exceeds physical SDRAM 8 MiB`);
    // FAR A1 BRIDGE: keep the ISA 3.0 far-jump register A1 without violating
    // the existing A0/A1 parameter ABI. Only far CALLs with a compiler-marked
    // live A1 parameter need an entry bridge. All near calls and legacy M5
    // bytecode are preserved exactly. The bridge lives immediately before the
    // callee, so its final JMP is a standard 16-bit relative branch.
    let a1Bridges=[];
    if(format===6){
      // An inserted bridge may move another formerly-near CALL out of signed16
      // range. Re-evaluate after each expansion until no unbridged live A1
      // far CALL remains; never emit a silently clobbered argument.
      for(let pass=0;pass<32;pass++){
        const srcLines=asm.split('\n');
        const protectedFar=(assembled.farRelaxations||[]).filter(f=>f.kind==='CALL' &&
          srcLines[f.line-2]?.trim()==='; CEPR_FAR_A1_LIVE');
        if(!protectedFar.length)break;
        if(pass===31)throw new Error('A1 far-call bridge resolution did not converge');
        const sites=[], targetUse=new Map();
        for(const f of protectedFar){
          const call=srcLines[f.line-1];
          const m=call?.match(/^\s*CALL\s+A2\s*,\s*([A-Za-z_][A-Za-z_0-9]*)\s*(?:;.*)?$/i);
          if(!m)throw new Error(`line ${f.line}: cannot bridge live A1: expected CALL A2,<symbol>`);
          const target=m[1], bridge=`cepr_a1_bridge_${a1Bridges.length+sites.length}`;
          // The bridge must be immediately adjacent to the actual code label.
          if(!srcLines.some(line=>new RegExp(`^\\s*${target}\\s*:`, 'i').test(line)))
            throw new Error(`cannot bridge A1: target label '${target}' is not defined in this module`);
          sites.push({lineIndex:f.line-1,target,bridge});
          const xs=targetUse.get(target)||[];xs.push(bridge);targetUse.set(target,xs);
        }
        const siteByLine=new Map(sites.map(x=>[x.lineIndex,x]));
        const result=[];
        for(let i=0;i<srcLines.length;i++){
          const line=srcLines[i];
          const m=line.match(/^\s*([A-Za-z_][A-Za-z_0-9]*)\s*:/);
          if(m && targetUse.has(m[1])){
            for(const bridge of targetUse.get(m[1]))result.push(
              `${bridge}:`, '    MOV A1,[A3]', '    ADD A3,#4', `    JMP ${m[1]}`);
          }
          const site=siteByLine.get(i);
          if(site){
            result.push('    ADD A3,#-4', '    MOV [A3],A1', `    CALL A2,${site.bridge}`);
          }else result.push(line);
        }
        asm=result.join('\n');
        assembled=assemble(asm);bytes=assembled.bytes;
        if(bytes.length>8388608)throw new Error(`CPM6 image is ${bytes.length} bytes: exceeds physical SDRAM 8 MiB`);
        a1Bridges.push(...sites.map(x=>({bridge:x.bridge,target:x.target})));
      }
      picAudit=auditPIC(asm,{fixedSymbols});
    }
    for(const w of picAudit.warnings)warnings.push(w);
    let sum=0;for(const b of bytes)sum=(sum+b)&0xffff;
    const hex=format===5?Array.from(bytes).map(b=>b.toString(16).toUpperCase().padStart(2,'0')).join(''):'';
    const load=`LOAD ${bytes.length} 0x${sum.toString(16).toUpperCase().padStart(4,'0')}`;
    const paste=format===5?load+'\n'+hex+'\n':'';
    return {project,format,resolved,selected:Array.from(selected.values()),linked:ordered,warnings,inlineStats:ctx.stats,picAudit,requiredAbi:{major:0,minor:requiredAbiMinor,features:requiredAbiFeatures},expanded:expandedParts.join('\n\n'),asm,bytes,sum,hex,load,paste,symbols:assembled.symbols,listing:assembled.listing,farRelaxations:assembled.farRelaxations||[],a1Bridges};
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

