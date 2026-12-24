// Reference OS/ROM assembler adapted from CePr SDK 0.5.0 and cpu16r4a32_isa3.py.
(function(){'use strict';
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

  // Integer expressions for the reference ISA assembler. No dynamic evaluation.
  function parseExpr(expr,symbols){
    const tokens=expr.match(/0[xX][\da-fA-F_]+|0[bB][01_]+|0[oO][0-7_]+|[\d][\d_]*|[a-zA-Z_]\w*|\/\/|<<|>>|\S/g)||[];
    const precedence=new Map(['|','^','&','<< >>','+ -','* // %'].flatMap((g,i)=>g.split(' ').map(k=>[k,i+1])));
    let index=0;
    const bad=()=>{throw Error('Invalid expression '+expr)};
    function calc(min=1){
      let t=tokens[index++],v;
      if(!t)bad();
      if(t==='('){v=calc();if(tokens[index++]!==')')bad()}
      else if(t==='~'||t==='+'||t==='-'){v=calc(7);v=t==='~'?~v:t==='-'?-v:v}
      else if(/^\d/.test(t))v=BigInt(t.replaceAll('_',''));
      else if(Object.hasOwn(symbols,t))v=BigInt(symbols[t]);
      else throw Error('Unknown term '+t);
      while(precedence.get(tokens[index])>=min){
        let op=tokens[index++],b=calc(precedence.get(op)+1);
        if((op==='<<'||op==='>>')&&(b<0n||b>1024n))bad();
        switch(op){
          case '+':v+=b;break; case '-':v-=b;break; case '*':v*=b;break;
          case '&':v&=b;break; case '|':v|=b;break; case '^':v^=b;break;
          case '<<':v<<=b;break;case '>>':v>>=b;break;
          default:{let q=v/b;if((v<0n)!==(b<0n)&&v%b)q--;v=op==='%'?v-q*b:q;}
        }
        if(v>>4096n!==0n&&v>>4096n!==-1n)bad();
      }
      return v;
    }
    const n=Number(calc());
    if(index!==tokens.length||!Number.isSafeInteger(n))bad();
    return n;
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
      while(/^([A-Za-z_]\w*):/.test(text)){
        lines.push({ln:ln+1,label,text:'',raw:rawLines[ln]});
        label=text.split(':')[0];text=text.slice(label.length+1).trim();
      }
      text=text.replace(/^\.data\b/i,'.word').replace(/^\.addr\b/i,'.dword')
        .replace(/^\.equ\s+(\w+)\s+(?!,)/i,'.equ $1,')
        .replace(/\[\s*(A[0-3])\s*\+\s*(?:0|0x0|0x0000)\s*\]/gi,'[$1]')
        .replace(/\[\s+/g,'[').replace(/\s+\]/g,']');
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

  function assembleRaw(source,base=0,limit=0xf000){
    const lines=parseSource(source);
    const symbols=Object.create(null); let pc=base;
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
      if(m){ const previous=pc;pc=readExpr(m[1],rec); if(!Number.isSafeInteger(pc) || pc<0 || pc>0xFFFFFFFF) throw new Error(`line ${rec.ln}: .org out of U32 address range`); if(pc<previous || pc>base+limit)throw Error("Invalid .org at line "+rec.ln); continue; }
      pc += instructionSize(rec.text);if(pc>base+limit)throw Error("Image exceeds target at line "+rec.ln);
    }
    // pass 2
    pc=base; const bytes=[]; const listing=[];
    function emit(v){ if(pc>=base+limit)throw Error("Image too large"); bytes[pc]=v&255; pc++; }
    function emit16(v){ for(const b of le16(v)) emit(b); }
    function emit32(v){ for(const b of le32(v)) emit(b); }
    function checked(v,lo,hi,rec,kind){
      if(lo<0)return v; // Reference assembler masks immediates and data on emission.
      if(!Number.isSafeInteger(v) || v<lo || v>hi)
        throw new Error(`line ${rec.ln}: ${kind} ${v} out of range (${lo}..${hi}); refusing silent truncation`);
      return v;
    }
    function rel16(target, I, rec){ target=target.replace(/^#/,'');const v=readExpr(target,rec);if(!/\b[A-Za-z_]\w*\b/.test(target))return v&65535; const d=v-I; if(!Number.isSafeInteger(d) || d<-32768 || d>32767) throw new Error(`line ${rec.ln}: relative target out of range (${d})`); return d; }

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
      if(op==='IRET'){ if(args.length)throw Error('IRET takes no arguments');emit(0xF0); }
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
        else { emit(0xF1); emit16(rel16(args[0],start,rec)); }
      }
      else if(op==='JZ'){
        if(args.length!==2||!isDataReg(args[0])) throw new Error(`line ${rec.ln}: bad JZ`);
        emit(enc(0xE,regIndex(args[0]),0)); emit16(rel16(args[1],start,rec));
      }
      else if(op==='CALL'){
        if(args.length!==2||!isAddrReg(args[0])) throw new Error(`line ${rec.ln}: bad CALL`);
        emit(enc(0xE,regIndex(args[0]),1)); emit16(rel16(args[1],start,rec));
      }
      else if(op==='LEA'){
        if(args.length!==2||!isAddrReg(args[0])) throw new Error(`line ${rec.ln}: bad LEA`);
        emit(enc(0xE,regIndex(args[0]),2)); emit16(rel16(args[1],start,rec));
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
          else if(isAddrReg(d) && (mm=s.match(/^\[\+(.+)\]$/i))) { emit(enc(5,regIndex(d),3)); emit16(rel16(mm[1],start,rec)); }
          else if((mm=d.match(/^\[\+(.+)\]$/i)) && isAddrReg(s)) { emit(enc(0xE,regIndex(s),3)); emit16(rel16(mm[1],start,rec)); }
          else throw new Error(`line ${rec.ln}: unsupported MOV '${rec.text}'`);
        }
      }
      else throw new Error(`line ${rec.ln}: unsupported op ${op}`);
      listing.push({addr:start,bytes:bytes.slice(start,pc),text:rec.raw});
    }
    // Fill sparse holes with zero if any .org advanced pc.
    const max=Math.max(bytes.length,pc); const out=new Uint8Array(max); for(let i=0;i<max;i++) out[i]=bytes[i]??0;
    return {bytes:out.slice(base),symbols,listing};
  }
  globalThis.DevISA={assemble:assembleRaw};
})();
