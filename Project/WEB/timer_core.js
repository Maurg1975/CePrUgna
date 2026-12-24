/* CePrUgna TIMER 0.1.0 RC1: managed, session-scoped monotonic event source.
 * TIMER owns no LINK session and no EVENT AWAIT. At most one outstanding FIRED
 * write per timer; late periodic ticks are coalesced, not buffered indefinitely.
 */
(function(root,factory){const api=factory();if(typeof module==='object'&&module.exports)module.exports=api;else root.TimerCore=api;})(globalThis,function(){'use strict';
const EP_TIMER=8,OP_REQUEST=1,OP_CAPABILITIES=2,OP_ARM=3,OP_CANCEL=4,OP_CANCELALL=5,OP_STATUS=6;
const EVT_REJECTED=0,EVT_ARMED=1,EVT_FIRED=2,EVT_CANCELLED=3;
const ST_BAD_SIZE=1,ST_BAD_ID=2,ST_BAD_MODE=3,ST_BAD_DELAY=4,ST_BAD_PERIOD=5,ST_BUSY=6,ST_BAD_OPCODE=7;
const MAX_TIMERS=8,MIN_DELAY=1,MIN_PERIOD=20,MAX_DELAY=60000;
function put16(p,v){p.push(v&255,(v>>>8)&255)}
function put32(p,v){p.push(v&255,(v>>>8)&255,(v>>>16)&255,(v>>>24)&255)}
function u16(p,o){return (p[o]|p[o+1]<<8)>>>0}
function u32(p,o){return (p[o]|p[o+1]<<8|p[o+2]<<16|p[o+3]<<24)>>>0}
function frame(op,p=[]){const n=p.length;if(n>255)throw Error('TIMER payload too long');const out=new Uint8Array(n+10);out.set([0xce,0x50,1,EP_TIMER,op,0,n,(~n)&255]);out.set(p,8);let sum=0;for(let i=2;i<8+n;i++)sum=(sum+out[i])&65535;out[8+n]=sum&255;out[9+n]=sum>>>8;return out;}
function capabilities(){const p=[0,1,MAX_TIMERS,3];put16(p,MIN_DELAY);put16(p,MIN_PERIOD);put32(p,MAX_DELAY);return frame(OP_CAPABILITIES,p);}
function status(id,evt,code=0,seq=0,missed=0){const p=[id&255,evt&255,code&255,0];put32(p,seq>>>0);put16(p,Math.min(65535,Math.max(0,missed)));return frame(OP_STATUS,p);}
function decodeStatus(p){if(p.length!==10)return null;return{id:p[0],event:p[1],status:p[2],flags:p[3],sequence:u32(p,4),missed:u16(p,8)};}
class TimerReceiver{
 constructor({send,onError=()=>{},clock=()=>globalThis.performance.now(),setTimer=(fn,ms)=>setTimeout(fn,ms),clearTimer=id=>clearTimeout(id)}={}){
   if(typeof send!=='function')throw Error('TIMER requires send');
   Object.assign(this,{send,onError,clock,setTimer,clearTimer});this.generation=0;this.timers=new Map();
 }
 reset(){this.generation++;for(const r of this.timers.values())if(r.timer!==null)this.clearTimer(r.timer);this.timers.clear();}
 emit(data,rec=null){const generation=this.generation,valid=()=>generation===this.generation&&(!rec||this.timers.get(rec.id)===rec);
   const failed=e=>{if(valid()){
     this.onError(e);
     // A broken transport must not trigger unlimited immediate retries.
     if(rec){if(rec.timer!==null)this.clearTimer(rec.timer);this.timers.delete(rec.id);}
   }return false;};
   try{return Promise.resolve(this.send(data,valid)).then(()=>true,failed);}
   catch(e){return Promise.resolve(failed(e));}
 }
 handle(f){if(f.endpoint!==EP_TIMER)return false;const p=f.payload,op=f.opcode;
   if(op===OP_REQUEST){if(p.length===0)this.emit(capabilities());else this.emit(status(255,EVT_REJECTED,ST_BAD_SIZE));return true;}
   if(op===OP_ARM){this.arm(p);return true;}
   if(op===OP_CANCEL){if(p.length!==1){this.emit(status(255,EVT_REJECTED,ST_BAD_SIZE));return true;}
     const id=p[0];if(id>=MAX_TIMERS){this.emit(status(id,EVT_REJECTED,ST_BAD_ID));return true;}
     const rec=this.timers.get(id);if(rec){if(rec.timer!==null)this.clearTimer(rec.timer);this.timers.delete(id);}
     this.emit(status(id,EVT_CANCELLED));return true;}
   if(op===OP_CANCELALL){if(p.length){this.emit(status(255,EVT_REJECTED,ST_BAD_SIZE));return true;}
     for(const r of this.timers.values())if(r.timer!==null)this.clearTimer(r.timer);
     this.timers.clear();return true;}
   this.emit(status(255,EVT_REJECTED,ST_BAD_OPCODE));return true;
 }
 arm(p){const id=p.length?p[0]:255;
   let err=p.length!==10?ST_BAD_SIZE:id>=MAX_TIMERS?ST_BAD_ID:p[1]>1?ST_BAD_MODE:0;
   const delay=err?0:u32(p,2),period=err?0:u32(p,6),mode=p[1];
   if(!err&&(delay<MIN_DELAY||delay>MAX_DELAY))err=ST_BAD_DELAY;
   if(!err&&(mode===0?period!==0:period<MIN_PERIOD||period>MAX_DELAY))err=ST_BAD_PERIOD;
   if(err){this.emit(status(id,EVT_REJECTED,err));return;}
   if(this.timers.has(id)){this.emit(status(id,EVT_REJECTED,ST_BUSY));return;}
   const rec={id,mode,delay,period,first:this.clock()+delay,lastSeq:0,timer:null,pending:false};
   this.timers.set(id,rec);this.emit(status(id,EVT_ARMED),rec);this.schedule(rec);
 }
 schedule(rec){if(this.timers.get(rec.id)!==rec||rec.pending)return;
   const next=rec.mode===0?rec.first:rec.first+(rec.lastSeq*rec.period);
   rec.timer=this.setTimer(()=>{rec.timer=null;this.fire(rec);},Math.max(0,Math.ceil(next-this.clock())));
 }
 fire(rec){if(this.timers.get(rec.id)!==rec||rec.pending)return;
   const now=this.clock();if(now<rec.first){this.schedule(rec);return;}
   const seq=rec.mode===0?1:Math.min(0xffffffff,1+Math.floor((now-rec.first)/rec.period));
   if(seq<=rec.lastSeq){this.schedule(rec);return;}
   const missed=Math.max(0,seq-rec.lastSeq-1);rec.lastSeq=seq;rec.pending=true;
   this.emit(status(rec.id,EVT_FIRED,0,seq,missed),rec).then(()=>{
     if(this.timers.get(rec.id)!==rec)return;
     rec.pending=false;if(rec.mode===0)this.timers.delete(rec.id);else this.schedule(rec);
   });
 }
}
return{EP_TIMER,OP_REQUEST,OP_CAPABILITIES,OP_ARM,OP_CANCEL,OP_CANCELALL,OP_STATUS,EVT_REJECTED,EVT_ARMED,EVT_FIRED,EVT_CANCELLED,ST_BAD_SIZE,ST_BAD_ID,ST_BAD_MODE,ST_BAD_DELAY,ST_BAD_PERIOD,ST_BUSY,ST_BAD_OPCODE,MAX_TIMERS,MIN_DELAY,MIN_PERIOD,MAX_DELAY,put16,put32,u16,u32,frame,capabilities,status,decodeStatus,TimerReceiver};
});
