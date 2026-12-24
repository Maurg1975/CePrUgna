/* CePrUgna MUSIC Rolling v0.2.7 MULTIVOICE CLOCK SYNC RC1 (experimental).
 * Wire-compatible with v0.2.0: EP7, BATCH32 0x46 and all ACK/status layouts unchanged.
 * No changes to original SOUND/SYNTH/PCM or MUSIC16 receiver.
 * Capacity is still 24. Retire a stopped oscillator without waiting on an onended JS task
 * only when audioContext.currentTime > scheduled stop + 12ms safety margin.
 */
(function(root,factory){
  const api=factory(root);
  if(typeof module==='object'&&module.exports)module.exports=api;
  else root.MusicRollingRC2=api;
})(globalThis,function(root){'use strict';
const EP=7,HELLO=0x40,BEGIN=0x41,COMMIT=0x43,CANCEL=0x45,STATUS=0x44,BATCH32=0x46,WAVE_CHUNK=0x47,WAVE_APPLY=0x48,WAVE_CHUNK_SLOT=0x49,WAVE_APPLY_SLOT=0x4A,VOICE_SET=0x4B,BATCH_VOICE32=0x4C,MUSIC_SYNC=0x4D;
const MIN_LEAD=.024,MAX_AHEAD=3.2,MAX_ACTIVE=24,MAX_NOTES=2048,MAX_SEQ=252;
const RETIRE_MARGIN=.012, TRACE_LIMIT=512;
const u16=(b,i)=>(b[i]|b[i+1]<<8)>>>0;
const u32=(b,i)=>(b[i]|b[i+1]<<8|b[i+2]<<16|b[i+3]<<24)>>>0;
const metrics={version:'Christmas RC14 / multivoice 15000 ms',rolling:false,accepted:0,late:0,rejected:0,batches:0,
 active:0,aheadMs:0,minLeadMs:0,errors:0,peakNodes:0,reclaimed:0,endedCallbacks:0,
 capacityRejects:0,lastCapacity:null};
let currentService=null,lastTrace=null;
const roundMs=secs=>Number((secs*1000).toFixed(3));
function getState(s){
 if(!s._rollingAudit)s._rollingAudit={meta:new Map(),history:[],peakNodes:0,peakFuture:0,peakPlaying:0,
  rejectedCapacity:0,rejectedAhead:0,reclaimedExpired:0,endedCallbacks:0,
  maxCallbackLagMs:0,lastCapacity:null,errors:0};
 return s._rollingAudit;
}
function classify(s,now){
 const a=getState(s);let future=0,playing=0,expired=0;
 for(const rec of a.meta.values()){
  if(now<rec.start)future++;
  else if(now<rec.end)playing++;
  else expired++;
 }
 return {raw:s.nodes.size,tracked:a.meta.size,unknown:Math.max(0,s.nodes.size-a.meta.size),
   future,playing,expired};
}
function entry(s,c,event,extra={}){
 const a=getState(s),now=c?.currentTime??0,occupancy=classify(s,now);
 a.peakNodes=Math.max(a.peakNodes,occupancy.raw);
 a.peakFuture=Math.max(a.peakFuture,occupancy.future);
 a.peakPlaying=Math.max(a.peakPlaying,occupancy.playing);
 a.history.push({event,atAudioSec:Number(now.toFixed(6)),seq:s.nextSeq,accepted:s.accepted,
  ...occupancy,...extra});
 if(a.history.length>TRACE_LIMIT)a.history.shift();
}
function removeRecord(s,src,reason,now){
 const a=getState(s),rec=a.meta.get(src);
 if(!rec)return false; // idempotent; queued onended may run after a clock-based retirement
 a.meta.delete(src);s.nodes.delete(src);
 try{src.onended=null;src.disconnect();rec.gain.disconnect();}catch(e){a.errors++;}
 if(reason==='onended'){
  a.endedCallbacks++;
  a.maxCallbackLagMs=Math.max(a.maxCallbackLagMs,roundMs(Math.max(0,now-rec.end)));
 }else a.reclaimedExpired++;
 return true;
}
function retireExpired(s,now){
 const a=getState(s);let count=0;
 for(const [src,rec] of a.meta){
  if(rec.end+RETIRE_MARGIN<now){
   if(removeRecord(s,src,'clock',now))count++;
  }
 }
 if(count)entry(s,{currentTime:now},'reclaim_expired',{count,marginMs:roundMs(RETIRE_MARGIN)});
 return count;
}
function snapshot(s,c){
 const now=c?.currentTime??0,occ=classify(s,now),a=getState(s);
 return {sessionId:s.sid,audioTimeSeconds:Number(now.toFixed(6)),accepted:s.accepted,late:s.late,
  batches:s.nextSeq,committed:!!s.committed,capacity:MAX_ACTIVE,timbreMode:s.customWave?'program-wave':s.timbreMode||'sine',waveUploaded:s.waveWritten||0,waveHarmonics:s.waveHarmonics||0,slots:s.waveSlots?.map(v=>({written:v.written,harmonics:v.harmonics,ready:!!v.wave}))||[],voices:s.voices?.map(v=>v?({slot:v.slot,volume:v.volume,attackMs:v.attackMs,releaseMs:v.releaseMs}):null)||[],...occ,
  peakNodes:a.peakNodes,peakFuture:a.peakFuture,peakPlaying:a.peakPlaying,
  capacityRejects:a.rejectedCapacity,aheadRejects:a.rejectedAhead,
  clockSyncCount:s.clockSyncCount||0,
  reclaimedExpired:a.reclaimedExpired,endedCallbacks:a.endedCallbacks,
  maxCallbackLagMs:a.maxCallbackLagMs,lastCapacity:a.lastCapacity,
  errors:a.errors,history:a.history.slice()};
}
function traceForExport(){
 const s=currentService?.music;
 return {title:'CePrUgna MUSIC Rolling Queue Audit',version:metrics.version,
  sample:'AudioContext time and browser event callbacks; not PCM or hardware timing.',
  waveform:null, // No built-in preset: waveform source is the CePr program
  limit:MAX_ACTIVE,retireMarginMs:roundMs(RETIRE_MARGIN),
  state:s?.rolling?snapshot(s,currentService?.context):lastTrace,
  noLiveSession:!s?.rolling};
}
function update(s,c){
 metrics.rolling=!!s?.rolling;metrics.accepted=s?.accepted||0;metrics.late=s?.late||0;
 metrics.rejected=s?.rejected||0;metrics.batches=s?.nextSeq||0;
 metrics.active=s?.nodes?.size||0;
 metrics.aheadMs=s?.lastEnd&&c?Math.max(0,Math.round((s.lastEnd-c.currentTime)*1000)):0;
 metrics.minLeadMs=Number.isFinite(s?.minLeadMs)?Math.round(s.minLeadMs):0;
 const a=s?.rolling?getState(s):null;
 metrics.peakNodes=a?.peakNodes||0;metrics.reclaimed=a?.reclaimedExpired||0;
 metrics.endedCallbacks=a?.endedCallbacks||0;metrics.capacityRejects=a?.rejectedCapacity||0;
 metrics.lastCapacity=a?.lastCapacity||null;
 const m=root.document?.getElementById('musicRollingMetrics');
 if(m)m.textContent=`ROLLING | batch ${metrics.batches} | note ${metrics.accepted} | late ${metrics.late}`+
   ` | nodes ${metrics.active}/${MAX_ACTIVE} peak ${metrics.peakNodes}`+
   ` | end ${metrics.endedCallbacks} reclaim ${metrics.reclaimed} | full ${metrics.capacityRejects}`;
}
function status(A,sid,seq,code,a=0,l=0){return A.buildFrame(EP,STATUS,[sid&255,sid>>>8&255,seq&255,code&255,a&255,a>>>8&255,l&255,l>>>8&255]);}
function install(EndpointEvents,Audio){
 const p=EndpointEvents.Services.prototype;
 if(p.__musicRollingRC2)return;
 p.__musicRollingRC2=true;
 const original=p.handle,reset=p.reset;
 p.reset=function(){
  if(this.music?.rolling)lastTrace=snapshot(this.music,this.context);
  const result=reset.call(this);if(currentService===this)currentService=null;update(null);return result;
 };
 p.handle=function(f){
  const b=f.payload||new Uint8Array(),op=f.opcode,s=this.music;
  if(f.endpoint!==EP)return original.call(this,f);
  const respond=(sid,seq,code,a=s?.accepted||0,l=s?.late||0)=>this.emit(status(Audio,sid,seq,code,a,l));
  if(op===CANCEL&&s?.rolling){
   lastTrace=snapshot(s,this.context);
   const result=original.call(this,f);currentService=null;update(null);return result;
  }
  if(op===HELLO&&b.length===1&&b[0]===2){respond(0,253,this.ready()?0:2,0,0);return true;}
  if(op===BEGIN&&b.length===6&&u16(b,4)===1){
   const sid=u16(b,0),lead=u16(b,2);
   if(!this.ready()){respond(sid,255,2,0,0);return true;}
   if(!sid||lead<500||lead>3000){respond(sid,255,5,0,0);return true;}
   if(s?.rolling)lastTrace=snapshot(s,this.context);
   const old=new Uint8Array(b);old[4]=0;
   const done=original.call(this,{...f,payload:old});
   if(this.music&&this.music.sid===sid){
    const next=this.music;next.rolling=true;next.minLeadMs=Infinity;
    next.lastMs32=-1;next.lastEnd=0;next.timbreMode='sine';
    next.waveBytes=new Uint8Array(256);next.waveWritten=0;next.customWave=null;next.waveHarmonics=0;next.waveSlots=Array.from({length:4},()=>({bytes:new Uint8Array(256),written:0,wave:null,harmonics:0}));next.voices=Array(4).fill(null);currentService=this;
    getState(next);entry(next,this.context,'begin',{leadMs:lead});update(next,this.context);
   }
   return done;
  }
  // Generic signed 8-bit periodic WAVE, supplied by CPU in four sequential chunks.
  // No preset names and no audio-domain interpretation of musical instruments.
  // WAVE_CHUNK [SID U16LE, OFFSET U8 (0,64,128,192), COUNT=64, DATA s8[64]].
  // WAVE_APPLY [SID U16LE, HARMONICS U8 (1..128)]; only before first note.
  if(op===WAVE_CHUNK||op===WAVE_APPLY){
   const sid=b.length>=2?u16(b,0):0,seq=op===WAVE_CHUNK?252:251;
   let code=0;
   if(!this.ready())code=2;
   else if(!s||!s.rolling||sid!==s.sid)code=3;
   else if(s.committed||s.nextSeq!==0||s.accepted!==0)code=4;
   else if(op===WAVE_CHUNK){
    if(b.length!==68||b[3]!==64||b[2]!==s.waveWritten||s.waveWritten>=256||s.customWave)code=5;
    else{
     s.waveBytes.set(b.subarray(4,68),s.waveWritten);s.waveWritten+=64;
     entry(s,this.context,'wave_chunk',{offset:b[2],written:s.waveWritten});
    }
   }else{
    if(b.length!==3||b[2]<1||b[2]>128||s.waveWritten!==256||s.customWave)code=5;
    else{
     try{
      const gen=root.MusicWaveCore;
      if(!gen)throw Error('generic wave helper missing');
      const {wave}=gen.instantiate(this.context,s.waveBytes,b[2]);
      s.customWave=wave;s.waveHarmonics=b[2];s.timbreMode='program-wave';
      entry(s,this.context,'wave_apply',{harmonics:b[2],samples:256,source:'CePr program'});
     }catch(e){code=8;entry(s,this.context,'wave_error',{error:String(e)});}
    }
   }
   if(code!==0&&s?.rolling){s.rejected++;entry(s,this.context,'wave_reject',{code,opcode:op});}
   update(s,this.context);respond(sid,seq,code);return true;
  }
  // Multivoice extension: four raw waveform slots and four numerical voice configs.
  // No instrument names, musical modes, presets, or per-client timbral choices.
  // All writes are acknowledged before any note is admitted.
  if(op===WAVE_CHUNK_SLOT||op===WAVE_APPLY_SLOT||op===VOICE_SET){
   const sid=b.length>=2?u16(b,0):0;
   const ack=op===WAVE_CHUNK_SLOT?250:op===WAVE_APPLY_SLOT?249:248;
   let code=0;
   if(!this.ready())code=2;
   else if(!s||!s.rolling||sid!==s.sid)code=3;
   else if(s.committed||s.nextSeq!==0||s.accepted!==0)code=4;
   else if(op===WAVE_CHUNK_SLOT){
    // [SID U16LE, SLOT U8, OFFSET U8, COUNT U8=64, S8[64]]
    const slot=b[2],ofs=b[3],cnt=b[4];
    const rec=s.waveSlots?.[slot];
    if(b.length!==69||!rec||cnt!==64||ofs!==rec.written||rec.written>=256||rec.wave)code=5;
    else{
     rec.bytes.set(b.subarray(5,69),rec.written);rec.written+=64;
     entry(s,this.context,'wave_slot_chunk',{slot,offset:ofs,written:rec.written});
    }
   }else if(op===WAVE_APPLY_SLOT){
    // [SID U16LE, SLOT U8, HARMONICS U8=1..128]
    const slot=b[2],harmonics=b[3],rec=s.waveSlots?.[slot];
    if(b.length!==4||!rec||!Number.isInteger(harmonics)||harmonics<1||harmonics>128||rec.written!==256||rec.wave)code=5;
    else try{
     if(!root.MusicWaveCore)throw Error('wave helper missing');
     rec.wave=root.MusicWaveCore.instantiate(this.context,rec.bytes,harmonics).wave;
     rec.harmonics=harmonics;
     entry(s,this.context,'wave_slot_apply',{slot,harmonics});
    }catch(e){code=8;entry(s,this.context,'wave_slot_error',{slot,error:String(e)});}
   }else{
    // [SID U16LE, VOICE U8, SLOT U8, VOLUME U8, ATTACK_MS U16LE, RELEASE_MS U16LE]
    const voice=b[2],slot=b[3],volume=b[4];
    const attack=b.length>=7?u16(b,5):0,release=b.length>=9?u16(b,7):0;
    const rec=s.waveSlots?.[slot];
    if(b.length!==9||voice>3||!rec?.wave||attack>1000||release>1000)code=5;
    else{
     s.voices[voice]={slot,volume,attackMs:attack,releaseMs:release,wave:rec.wave};
     entry(s,this.context,'voice_set',{voice,slot,volume,attackMs:attack,releaseMs:release});
    }
   }
   if(code!==0&&s?.rolling){s.rejected++;entry(s,this.context,'multivoice_reject',{code,opcode:op});}
   update(s,this.context);respond(sid,ack,code);return true;
  }
  // MUSIC_SYNC: CPU determines the origin of the score clock AFTER all wave/voice
  // configuration ACKs. The client knows only a numerical lookahead in ms.
  // [SID U16LE, LEAD_MS U16LE] -> STATUS ACK seq 247, no notes/voice changes.
  // This avoids reserving an excessive lookahead merely to cover upload latency.
  if(op===MUSIC_SYNC){
   const sid=b.length>=2?u16(b,0):0;
   let code=0;
   if(!this.ready())code=2;
   else if(!s||!s.rolling||sid!==s.sid)code=3;
   else if(s.committed||s.nextSeq!==0||s.accepted!==0||s.nodes.size!==0)code=4;
   else if(b.length!==4||u16(b,2)<500||u16(b,2)>3000||
           !s.waveSlots?.every(v=>!!v.wave)||!s.voices?.every(v=>!!v))code=5;
   else{
    const lead=u16(b,2);
    s.anchor=this.context.currentTime+lead/1000;
    s.minLeadMs=Infinity;s.lastMs32=-1;s.lastEnd=0;
    s.clockSyncCount=(s.clockSyncCount||0)+1;
    entry(s,this.context,'music_sync',{leadMs:lead,anchor:s.anchor,syncCount:s.clockSyncCount});
   }
   if(code!==0&&s?.rolling){s.rejected++;entry(s,this.context,'music_sync_reject',{code});}
   update(s,this.context);respond(sid,247,code);return true;
  }
  if(op===COMMIT&&s?.rolling){
   const sid=b.length>=2?u16(b,0):0,expected=b.length===4?u16(b,2):0;
   if(b.length!==4||sid!==s.sid||s.committed||expected!==s.accepted||expected<1||expected>MAX_NOTES){
    s.rejected++;entry(s,this.context,'commit_reject',{expected});update(s,this.context);
    respond(sid,254,5);return true;
   }
   s.committed=true;s.expected=expected;
   entry(s,this.context,'commit',{expected});update(s,this.context);
   respond(sid,254,0);return true;
  }
  if(op!==BATCH32&&op!==BATCH_VOICE32)return original.call(this,f);
  const service=this,sid=b.length>=2?u16(b,0):0,seq=b.length>=3?b[2]:255,
    count=b.length>=4?b[3]:0;
  function reject(code,extra={}){
   if(s){
    s.rejected++;const a=getState(s);
    if(code===6)a.rejectedAhead++;
    if(code===7){
     a.rejectedCapacity++;
     a.lastCapacity={sequence:seq,accepted:s.accepted,count,
       ...classify(s,service.context.currentTime),...extra};
    }
    entry(s,service.context,'batch_reject',{code,count,...extra});update(s,service.context);
   }
   respond(sid,seq,code);return true;
  }
  if(!this.ready())return reject(2);
  if(!s||!s.rolling||s.sid!==sid)return reject(3);
  if(s.committed||seq!==s.nextSeq||seq>=MAX_SEQ)return reject(4);
  const perNote=op===BATCH_VOICE32?12:11;
  if(count<1||count>8||b.length!==4+count*perNote||s.accepted+count>MAX_NOTES)return reject(5);
  const notes=[];let prev=s.lastMs32;const now=this.context.currentTime;
  for(let i=0;i<count;i++){
   const o=4+i*perNote,ms=u32(b,o),hz=u32(b,o+4),dur=u16(b,o+8),vel=b[o+10],voice=op===BATCH_VOICE32?b[o+11]:null;
   if(ms<=prev||ms>3600000||hz<20000||hz>20000000||dur<20||dur>(op===BATCH_VOICE32?15000:2000)||vel<1)return reject(5,{noteIndex:i,ms,hz,durationMs:dur,velocity:vel,previousMs:prev,maxDurationMs:op===BATCH_VOICE32?15000:2000});
   if(op===BATCH_VOICE32&&(voice>3||!s.voices?.[voice]))return reject(5);
   const t=s.anchor+ms/1000;
   if(t>now+MAX_AHEAD)return reject(6,{msAhead:roundMs(t-now)});
   notes.push({ms,hz,dur,vel,t,voice});prev=ms;
  }
  // Only stopped nodes older than the audio-clock safety margin can be reclaimed.
  // This is not a change to note length or sound; it prevents delayed JS onended
  // callback dispatch from holding capacity credits after the audio has ended.
  const pruned=retireExpired(s,now);
  const toPlay=notes.filter(n=>n.t>=now+MIN_LEAD);
  if(s.nodes.size+toPlay.length>MAX_ACTIVE)return reject(7,
    {incoming:toPlay.length,pruned,capacity:MAX_ACTIVE});
  const built=[];
  try{
   for(const n of toPlay){
    const src=this.context.createOscillator(),gain=this.context.createGain(),
      end=n.t+n.dur/1000,voice=n.voice===null?null:s.voices[n.voice],
      target=n.vel/255*.18*(voice?voice.volume/255:1),
      attack=voice?Math.min(voice.attackMs/1000,n.dur/2000):Math.min(.005,n.dur/3000),
      release=voice?Math.min(voice.releaseMs/1000,n.dur/2000):Math.min(.005,n.dur/3000);
    if(voice){
     src.setPeriodicWave(voice.wave);
    }else if(s.customWave){
     src.setPeriodicWave(s.customWave);
    }else src.type='sine';
    src.frequency.value=n.hz/1000;
    gain.gain.setValueAtTime(0,n.t);gain.gain.linearRampToValueAtTime(target,n.t+attack);
    gain.gain.setValueAtTime(target,end-release);gain.gain.linearRampToValueAtTime(0,end);
    src.connect(gain);gain.connect(this.context.destination);built.push({src,gain,n,end});
   }
  }catch(e){
   for(const rec of built){try{rec.src.disconnect();rec.gain.disconnect();}catch{}}
   metrics.errors++;return reject(8);
  }
  const a=getState(s);
  for(const rec of built){
   s.nodes.add(rec.src);a.meta.set(rec.src,{start:rec.n.t,end:rec.end,gain:rec.gain});
   rec.src.onended=()=>{
    if(removeRecord(s,rec.src,'onended',this.context.currentTime))update(s,this.context);
   };
   try{rec.src.start(rec.n.t);rec.src.stop(rec.end);}catch(e){
    metrics.errors++;a.errors++;s.late++;
    try{rec.src.stop();}catch{}
    removeRecord(s,rec.src,'failed',this.context.currentTime);
   }
  }
  s.late+=notes.length-toPlay.length;s.accepted+=notes.length;s.nextSeq++;s.lastMs32=prev;
  for(const n of notes){
   s.lastEnd=Math.max(s.lastEnd||0,n.t+n.dur/1000);
   s.minLeadMs=Math.min(s.minLeadMs,(n.t-now)*1000);
  }
  entry(s,this.context,'batch_accept',{seq,count,incoming:toPlay.length,pruned});
  update(s,this.context);respond(sid,seq,0);return true;
 };
}
function getSessionTimbreMode(){const s=currentService?.music;return s?.rolling&&!s?.committed?s.timbreMode:null;}
return {install,metrics,BATCH32,MAX_AHEAD,MAX_ACTIVE,RETIRE_MARGIN,getTrace:traceForExport,getSessionTimbreMode};
});
