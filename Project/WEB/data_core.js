(function(root,factory){
  const api=factory();
  if(typeof module==='object'&&module.exports) module.exports=api;
  else root.DataCore=api;
})(typeof globalThis!=='undefined'?globalThis:this,function(){
  'use strict';
  const EP_SYSTEM=0x00, EP_DATA=0x04;
  const ST={READY:0,COMPLETE:1,RESUME:2,REJECTED:3,BUSY:4,CRC_MISMATCH:5,UNKNOWN_TRANSFER:6,FAILED:7};
  function u16(a,o){return (a[o]|(a[o+1]<<8))>>>0}
  function u32(a,o){return (a[o]|(a[o+1]<<8)|(a[o+2]<<16)|(a[o+3]<<24))>>>0}
  function put16(a,v){a.push(v&255,(v>>>8)&255)}
  function put32(a,v){a.push(v&255,(v>>>8)&255,(v>>>16)&255,(v>>>24)&255)}
  function buildFrame(ep,op,payload){
    payload=payload instanceof Uint8Array?payload:Uint8Array.from(payload||[]);
    if(payload.length>255) throw new Error('payload >255');
    const n=payload.length, out=new Uint8Array(10+n);
    out.set([0xCE,0x50,0x01,ep&255,op&255,0,n,(~n)&255],0); out.set(payload,8);
    let s=0; for(let i=2;i<8+n;i++)s=(s+out[i])&0xffff;
    out[8+n]=s&255; out[9+n]=(s>>>8)&255; return out;
  }
  function statusFrame(id,code,next){const p=[];put16(p,id);p.push(code&255);put32(p,next>>>0);return buildFrame(EP_DATA,5,p)}
  const CRC_TABLE=(()=>{const t=new Uint32Array(256);for(let n=0;n<256;n++){let c=n;for(let k=0;k<8;k++)c=(c&1)?(0xEDB88320^(c>>>1)):(c>>>1);t[n]=c>>>0}return t})();
  function crc32Init(){return 0xffffffff}
  function crc32Update(state,bytes){let c=state>>>0;for(const b of bytes)c=(CRC_TABLE[(c^b)&255]^(c>>>8))>>>0;return c>>>0}
  function crc32Final(state){return (state^0xffffffff)>>>0}
  function crc32(bytes){return crc32Final(crc32Update(crc32Init(),bytes))}
  class FrameParser{
    constructor(onFrame,onReject){this.onFrame=onFrame;this.onReject=onReject||(()=>{});this.buf=[]}
    push(bytes){for(const b of bytes)this.buf.push(b);this.drain()}
    drain(){
      while(true){
        while(this.buf.length&&this.buf[0]!==0xCE)this.buf.shift();
        if(this.buf.length<2)return;
        if(this.buf[1]!==0x50){this.onReject('sync');this.buf.shift();continue}
        if(this.buf.length<8)return;
        if(this.buf[2]!==1||this.buf[5]!==0){this.onReject('header');this.buf.shift();continue}
        const n=this.buf[6]; if((n^this.buf[7])!==255){this.onReject('length');this.buf.shift();continue}
        const total=10+n; if(this.buf.length<total)return;
        const f=Uint8Array.from(this.buf.slice(0,total));
        let s=0;for(let i=2;i<8+n;i++)s=(s+f[i])&0xffff;
        const wire=f[8+n]|(f[9+n]<<8);
        if(s!==wire){this.onReject('checksum');this.buf.shift();continue}
        this.buf.splice(0,total);this.onFrame({endpoint:f[3],opcode:f[4],payload:f.slice(8,8+n),raw:f});
      }
    }
  }
  class DataReceiver{
    constructor(maxObject=16*1024*1024){this.maxObject=maxObject>>>0;this.reset()}
    reset(){this.transfers=new Map();this.completed=[];this.semanticErrors=0;this.unsupported=0;this.resumeCount=0;this.failed=0;this.lastEvent='idle'}
    transfer(id){return this.transfers.get(id)}
    makeStatus(id,code,next){return statusFrame(id,code,next)}
    handle(ep,op,p){
      if(ep===EP_SYSTEM){
        if(op===1&&p.length===0){this.lastEvent='SYSTEM/CLOSE';return {accepted:true,response:buildFrame(0,2),close:true,event:this.lastEvent}}
        this.unsupported++;return {accepted:false,event:'unsupported system'};
      }
      if(ep!==EP_DATA){this.unsupported++;return {accepted:false,event:'unsupported endpoint'}}
      if(op===1){
        if(p.length!==6){this.semanticErrors++;return {accepted:false,event:'malformed BEGIN'}}
        const id=u16(p,0), total=u32(p,2); if(!id){this.semanticErrors++;return {accepted:false,event:'BEGIN id=0'}}
        if(this.transfers.has(id))return {accepted:false,response:this.makeStatus(id,ST.BUSY,0),event:`BUSY id=${id}`};
        if(total>this.maxObject)return {accepted:false,response:this.makeStatus(id,ST.REJECTED,0),event:`REJECTED id=${id} len=${total}`};
        const t={id,total,next:0,crc:crc32Init(),data:new Uint8Array(total),chunks:0};this.transfers.set(id,t);
        this.lastEvent=`BEGIN id=${id} len=${total}`;return {accepted:true,response:this.makeStatus(id,ST.READY,0),event:this.lastEvent};
      }
      if(op===2){
        if(p.length<7){this.semanticErrors++;return {accepted:false,event:'malformed CHUNK'}}
        const id=u16(p,0); if(!id){this.semanticErrors++;return {accepted:false,event:'CHUNK id=0'}}
        const off=u32(p,2), data=p.slice(6), t=this.transfers.get(id);
        if(!t)return {accepted:false,response:this.makeStatus(id,ST.UNKNOWN_TRANSFER,0),event:`UNKNOWN_TRANSFER id=${id}`};
        if(off!==t.next){this.resumeCount++;return {accepted:false,response:this.makeStatus(id,ST.RESUME,t.next),event:`RESUME id=${id} expected=${t.next} got=${off}`}}
        if((off+data.length)>t.total){this.transfers.delete(id);this.failed++;return {accepted:false,response:this.makeStatus(id,ST.FAILED,0),event:`FAILED id=${id} overrun`}}
        t.data.set(data,off);t.crc=crc32Update(t.crc,data);t.next=(t.next+data.length)>>>0;t.chunks++;
        this.lastEvent=`CHUNK id=${id} off=${off} bytes=${data.length} next=${t.next}`;return {accepted:true,event:this.lastEvent};
      }
      if(op===3){
        if(p.length!==6){this.semanticErrors++;return {accepted:false,event:'malformed COMMIT'}}
        const id=u16(p,0); if(!id){this.semanticErrors++;return {accepted:false,event:'COMMIT id=0'}}
        const declared=u32(p,2),t=this.transfers.get(id);if(!t)return {accepted:false,response:this.makeStatus(id,ST.UNKNOWN_TRANSFER,0),event:`UNKNOWN_TRANSFER id=${id}`};
        if(t.next<t.total){this.resumeCount++;return {accepted:false,response:this.makeStatus(id,ST.RESUME,t.next),event:`COMMIT RESUME id=${id} next=${t.next}`}}
        const actual=crc32Final(t.crc);this.transfers.delete(id);
        if(actual!==declared){this.failed++;return {accepted:false,response:this.makeStatus(id,ST.CRC_MISMATCH,t.total),event:`CRC_MISMATCH id=${id} declared=${hex32(declared)} actual=${hex32(actual)}`}}
        const rec={id,total:t.total,crc:actual,data:t.data,chunks:t.chunks};this.completed.push(rec);this.lastEvent=`COMPLETE id=${id} len=${t.total} crc=${hex32(actual)}`;
        return {accepted:true,response:this.makeStatus(id,ST.COMPLETE,t.total),event:this.lastEvent,completed:rec};
      }
      if(op===4){
        if(p.length!==2){this.semanticErrors++;return {accepted:false,event:'malformed ABORT'}}
        const id=u16(p,0);if(!id){this.semanticErrors++;return {accepted:false,event:'ABORT id=0'}}this.transfers.delete(id);this.lastEvent=`ABORT id=${id}`;return {accepted:true,event:this.lastEvent};
      }
      if(op===5){this.unsupported++;return {accepted:false,event:'unexpected STATUS at receiver'}}
      this.unsupported++;return {accepted:false,event:`unsupported DATA opcode ${op}`};
    }
  }
  function hex32(v){return '0x'+(v>>>0).toString(16).toUpperCase().padStart(8,'0')}
  function hex(bytes,max){const a=Array.from(bytes);const part=a.slice(0,max||a.length).map(x=>x.toString(16).padStart(2,'0')).join(' ');return part+(max&&a.length>max?' ...':'')}
  return {EP_SYSTEM,EP_DATA,ST,u16,u32,buildFrame,statusFrame,crc32,crc32Init,crc32Update,crc32Final,FrameParser,DataReceiver,hex32,hex};
});
