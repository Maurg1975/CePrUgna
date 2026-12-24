/* CePrUgna MUSIC Scheduler extension v0.1 RC1: experimental AUDIO EP7 opcodes 0x40..0x45.
 * Adds scheduled SOUND-style sine voices; original SOUND/SYNTH/PCM service methods untouched.
 * Registers as a receiver wrapper and uses Services.context. No remote clock synchronization.
 */
(function(root,factory){const api=factory(root);if(typeof module==='object'&&module.exports)module.exports=api;else root.MusicSchedulerRC1=api;})(globalThis,function(root){'use strict';
const EP=7, HELLO=0x40,BEGIN=0x41,BATCH=0x42,COMMIT=0x43,STATUS=0x44,CANCEL=0x45;
const u16=(p,i)=>p[i]|p[i+1]<<8, u32=(p,i)=>(p[i]|p[i+1]<<8|p[i+2]<<16|p[i+3]<<24)>>>0;
const metrics={session:0,accepted:0,late:0,frames:0,rejected:0,firstScheduledAt:null,expected:0};
function update(s){metrics.session=s?.sid||0;metrics.accepted=s?.accepted||0;metrics.late=s?.late||0;metrics.frames=s?.nextSeq||0;metrics.rejected=s?.rejected||0;metrics.firstScheduledAt=s?.anchor??null;metrics.expected=s?.expected||0;
  const label=root.document?.getElementById('musicMetrics');if(label)label.textContent=`MUSIC RC1 | session ${metrics.session} | queued ${metrics.accepted} | late ${metrics.late} | batches ${metrics.frames} | rejects ${metrics.rejected}`;
}
function status(A,sid,seq,result,accepted,late){return A.buildFrame(EP,STATUS,[sid&255,(sid>>>8)&255,seq&255,result&255,accepted&255,(accepted>>>8)&255,late&255,(late>>>8)&255]);}
function clearMusic(service){const old=service.music;service.music=null;if(old){for(const rec of old.nodes){try{rec.onended=null;rec.stop();rec.disconnect();}catch{}}old.nodes.clear();}update(null);}
function install(EndpointEvents, Audio){
 const p=EndpointEvents.Services.prototype;if(p.__musicSchedulerRC1)return;p.__musicSchedulerRC1=true;
 const oldHandle=p.handle,oldReset=p.reset;
 p.reset=function(){clearMusic(this);return oldReset.call(this);};
 p.handle=function(f){if(f.endpoint!==EP||![HELLO,BEGIN,BATCH,COMMIT,CANCEL].includes(f.opcode))return oldHandle.call(this,f);
   const op=f.opcode,b=f.payload||new Uint8Array(),s=this.music;
   const send=(sid,seq,result,a=s?.accepted||0,l=s?.late||0)=>this.emit(status(Audio,sid,seq,result,a,l));
   if(op===HELLO){send(0,253,b.length?1:!this.ready()?2:0,0,0);return true;}
   if(op===BEGIN){if(b.length!==6){send(0,255,1,0,0);return true;}const sid=u16(b,0),lead=u16(b,2),flags=u16(b,4);
     if(!this.ready()){send(sid,255,2,0,0);return true;}if(!sid||lead<200||lead>3000||flags){send(sid,255,5,0,0);return true;}
     clearMusic(this);this.music={sid,anchor:this.context.currentTime+lead/1000,nextSeq:0,accepted:0,late:0,rejected:0,expected:0,lastOffset:-1,nodes:new Set(),committed:false};update(this.music);send(sid,255,0,0,0);return true;
   }
   if(op===CANCEL){const sid=b.length===2?u16(b,0):0;if(s&&sid===s.sid)clearMusic(this);return true; /* FIRE-AND-FORGET: no orphan ACK after ESC/abort */}
   if(!s){send(b.length>=2?u16(b,0):0,op===BATCH?b[2]:254,3,0,0);return true;}
   if(op===COMMIT){const sid=b.length===4?u16(b,0):0, expected=b.length===4?u16(b,2):0;
     if(b.length!==4||sid!==s.sid||s.committed||expected!==s.accepted||expected!==16){s.rejected++;update(s);send(sid,254,5);return true;}
     s.committed=true;s.expected=expected;update(s);send(sid,254,0);return true;}
   const sid=b.length>=2?u16(b,0):0,seq=b.length>=3?b[2]:255,count=b.length>=4?b[3]:0;
   if(!this.ready()){send(sid,seq,2);return true;}
   if(sid!==s.sid){send(sid,seq,3);return true;}
   if(s.committed||seq!==s.nextSeq){s.rejected++;update(s);send(sid,seq,4);return true;}
   if(count<1||count>8||b.length!==4+count*9||s.accepted+count>64){s.rejected++;update(s);send(sid,seq,5);return true;}
   const notes=[];
   for(let i=0;i<count;i++){const off=4+i*9;const ms=u16(b,off),hz=u32(b,off+2),dur=u16(b,off+6),vel=b[off+8];
     if(ms>12000||hz<20000||hz>20000000||dur<20||dur>2000||vel<1||notes.length&&ms<=(notes.length?notes[notes.length-1].ms:s.lastOffset)){s.rejected++;update(s);send(sid,seq,5);return true;}
     notes.push({ms,hz,dur,vel});}
   for(const n of notes){const t=s.anchor+n.ms/1000;const now=this.context.currentTime;
     if(t<now+0.024){s.late++;continue;}
     const src=this.context.createOscillator(),gain=this.context.createGain(),end=t+n.dur/1000,fade=Math.min(.005,n.dur/3000),target=n.vel/255*.18;
     src.type='sine';src.frequency.value=n.hz/1000;
     gain.gain.setValueAtTime(0,t);gain.gain.linearRampToValueAtTime(target,t+fade);
     gain.gain.setValueAtTime(target,end-fade);gain.gain.linearRampToValueAtTime(0,end);
     src.connect(gain);gain.connect(this.context.destination);s.nodes.add(src);
     src.onended=()=>{s.nodes.delete(src);try{src.disconnect();gain.disconnect();}catch{}};
     src.start(t);src.stop(end);
   }
   s.nextSeq++;s.accepted+=notes.length;s.lastOffset=notes[notes.length-1].ms;update(s);send(sid,seq,0);return true;
 };
}
return {install,metrics,HELLO,BEGIN,BATCH,COMMIT,STATUS,CANCEL,clearMusic};
});
