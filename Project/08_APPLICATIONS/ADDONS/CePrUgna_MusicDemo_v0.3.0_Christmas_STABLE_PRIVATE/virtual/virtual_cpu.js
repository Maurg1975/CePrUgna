/* Functional R4A32 ISA3 port of vm/cpu16r4a32_isa3.py. Not RTL timing. */
(function(root){'use strict';
const U=x=>x>>>0, S=x=>(x<<16)>>16;
const C={RR:4,SHR:4,MOV_AA:4,ADDA_R:4,LD16_REG:5,ST16_REG:4,LD16_EXT:7,ST16_EXT:6,LD32:7,ST32:5,LD32_REL:9,ST32_REL:7,EXT16:5,IMM32:7,JMPA:4,IRET:4};
class CPU {
 constructor(mem){Object.assign(this,{mem,r:[0,0,0,0],a:[0,0,0,0],pc:0,epc:0,cause:0,trap_active:false,fault_lock:false,retired:0,cycles:0,ill_count:0,irq_count:0,iret_count:0});}
 state(){const {mem,...s}=this;return {...s,r:[...s.r],a:[...s.a]};}
 ill(I,trace){this.ill_count++;if(this.trap_active)this.fault_lock=true;else Object.assign(this,{epc:I,cause:1,trap_active:true,pc:32});this.cycles+=3;return trace?{kind:'ILL',cycles:3,I,op:'ILL'}:undefined;}
 step(irq=false,trace=true){
  if(this.fault_lock)return trace?{kind:'LOCK',cycles:0,I:this.pc}:undefined;
  const I=this.pc,m=this.mem,r=this.r,a=this.a,b=m.read8(I),x=(b>>2)&3,y=b&3;
  let n=U(I+1),k='RR',o='MOV',d;
  switch(b>>4){
   case 0:r[x]=r[y];break;
   case 1:r[x]=(r[x]+r[y])&65535;o='ADD';break;
   case 2:r[x]=(r[x]-r[y])&65535;o='SUB';break;
   case 3:r[x]=~(r[x]&r[y])&65535;o='NAND';break;
   case 4:r[x]=+(r[x]<r[y]);o='LT';break;
   case 5:if(y===0){r[x]>>>=1;k='SHR';o='SHR';break;}n=U(I+3);d=m.read16(I+1);k='EXT16';if(y===1){r[x]=(r[x]+d)&65535;o='ADD';}else if(y===2)r[x]=d;else{a[x]=m.read32(U(I+S(d)));k='LD32_REL';o='MOVA';}break;
   case 6:r[x]=m.read16(a[y]);k='LD16_REG';break;
   case 7:m.write16(a[x],r[y]);k='ST16_REG';break;
   case 8:a[x]=a[y];k='MOV_AA';o='MOVA';break;
   case 9:a[x]=U(a[x]+S(r[y]));k='ADDA_R';o='ADDA';break;
   case 10:r[x]=m.read16(U(a[y]+S(m.read16(I+1))));n=U(I+3);k='LD16_EXT';break;
   case 11:m.write16(U(a[x]+S(m.read16(I+1))),r[y]);n=U(I+3);k='ST16_EXT';break;
   case 12:a[x]=m.read32(a[y]);k='LD32';o='MOVA';break;
   case 13:m.write32(a[x],a[y]);k='ST32';o='MOVA';break;
   case 14:d=S(m.read16(I+1));n=U(I+3);k='EXT16';if(y===0){if(!r[x])n=U(I+d);o='JZ';}else if(y===1){a[x]=n;n=U(I+d);o='CALL';}else if(y===2){a[x]=U(I+d);o='LEA';}else{m.write32(U(I+d),a[x]);k='ST32_REL';o='MOVA';}break;
   case 15:if(b===240){if(!this.trap_active)return this.ill(I,trace);n=this.epc;this.trap_active=false;this.iret_count++;k=o='IRET';}else if(b===241){n=U(I+S(m.read16(I+1)));k='EXT16';o='JMP';}else if(b<244)return this.ill(I,trace);else if(b<248){n=a[y];k='JMPA';o='JMP';}else if(b<252){a[y]=m.read32(I+1);n=U(I+5);k='IMM32';o='MOVA';}else{a[y]=U(a[y]+S(m.read16(I+1)));n=U(I+3);k='EXT16';o='ADDA';}break;
  }
  const cycles=C[k];this.cycles+=cycles;this.retired++;if(irq&&!this.trap_active&&o!=='IRET'){Object.assign(this,{epc:n,cause:2,trap_active:true,pc:64});this.irq_count++;}else this.pc=n;
  return trace?{kind:k,cycles,I,op:o,next:this.pc,retired:true}:undefined;
 }
}
const UART=0xffffff00,TIMER=0xffffff10;
class Memory{
 constructor(fw=new Uint8Array(),clock=()=>performance.now()){Object.assign(this,{fw,clock,ws:new Uint8Array(4096),app:new Uint8Array(65536),sdram:new Uint8Array(8388608),rx:[],head:0,tx:[],active:false,start:clock(),word:0});}
 get pending(){return this.rx.length-this.head;}
 enqueue(bytes){if(this.head){this.rx=this.rx.slice(this.head);this.head=0;}if(this.rx.length+bytes.length>1048576)throw Error('RX queue limit');for(const b of bytes)this.rx.push(b);}
 drain(){const b=Uint8Array.from(this.tx);this.tx=[];return b;}
 peek(a){a=U(a);if(a>=0x1000000&&a<0x1800000)return this.sdram[a-0x1000000];if(a<0xf000)return this.fw[a]||0;if(a<0x10000)return this.ws[a-0xf000];if(a<0x20000)return this.app[a-0x10000];return null;}
 read8(a){a=U(a);const v=this.peek(a);if(v!==null)return v;if(a===UART){if(this.pending){this.active=true;return this.rx[this.head++];}return 0;}if(a===UART+2){if(this.pending)this.active=true;return 2|+!!this.pending|(this.active?24:0);}if(a>=TIMER&&a<TIMER+4){if(!(a&1))this.word=(U(Math.floor((this.clock()-this.start)*1000))>>>(a===TIMER+2?16:0))&65535;return (this.word>>>(a&1?8:0))&255;}return 0;}
 write8(a,v){a=U(a);v&=255;if(a>=0x1000000&&a<0x1800000)this.sdram[a-0x1000000]=v;else if(a>=0xf000&&a<0x10000)this.ws[a-0xf000]=v;else if(a>=0x10000&&a<0x20000)this.app[a-0x10000]=v;else if(a===UART)this.tx.push(v);else if(a===UART+4&&(v&4))this.active=false;}
 read16(a){return this.read8(a)|(this.read8(a+1)<<8);}
 read32(a){return U(this.read16(a)|(this.read16(a+2)<<16));}
 write16(a,v){this.write8(a,v);this.write8(a+1,v>>>8);}
 write32(a,v){this.write16(a,v);this.write16(a+2,v>>>16);}
}
class Machine{
 constructor(fw,os,clock){if(!(fw instanceof Uint8Array)||fw.length===0||fw.length>0xf000||!(os instanceof Uint8Array)||os.length===0||os.length>0xf000)throw Error('invalid firmware/OS image');this.mem=new Memory(fw,clock);this.cpu=new CPU(this.mem);this.mem.app.set(os);this.mem.ws.set([0xa5,0xc3],4);this.mem.enqueue([82]);}
 step(trace=false){const t=this.cpu.step(false,trace);if(this.cpu.fault_lock||this.cpu.ill_count)throw Error('ISA fault PC='+this.cpu.pc.toString(16)+' EPC='+this.cpu.epc.toString(16));return t;}
}
root.VirtualCPU={CPU,Memory,Machine};if(typeof module==='object')module.exports=root.VirtualCPU;
})(globalThis);
