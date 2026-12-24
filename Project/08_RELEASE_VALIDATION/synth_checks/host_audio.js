// Deterministic Web Audio API substitute, around the UNCHANGED integrated receiver.
// Checks commands, lifetimes and callbacks only: no rendering, audio output or timing claim.
'use strict';
const path=require('path'),fs=require('fs'),crypto=require('crypto');
function createHost(complete){
 const root=path.resolve(complete,'06_WEB/CURRENT_BROWSER'),load=n=>require(path.join(root,n));
 const A=load('audio_core.js'),S=load('sound_core.js'),Y=load('synth_core.js'),D=load('data_core.js'),E=load('endpoint_events.js');
 const packets=[],errors=[],timers=new Map(),nodes=[];let nextTimer=1,nextNode=1;
 const param=()=>({value:0,events:[],setValueAtTime(v,t){this.value=v;this.events.push(['set',v,t]);},linearRampToValueAtTime(v,t){this.value=v;this.events.push(['ramp',v,t]);},cancelAndHoldAtTime(t){this.events.push(['hold',t]);},cancelScheduledValues(t){this.events.push(['cancel',t]);}});
 const context={state:'suspended',currentTime:0,sampleRate:48000,destination:{},resume:async()=>{context.state='running';},
  createOscillator:()=>node('oscillator'),createGain:()=>node('gain'),createStereoPanner:()=>node('pan'),createBufferSource:()=>node('buffer'),
  createBuffer:(ch,n,rate)=>({duration:n/rate,getChannelData:()=>new Float32Array(n)})};
 function node(kind){
  const n={id:nextNode++,kind,gain:param(),pan:param(),frequency:param(),detune:param(),connections:[],active:false,endAt:null,savedEnd:null,
   connect(other){this.connections.push(other);},disconnect(){this.connections=[];},
   start(){this.active=true;this.savedEnd=this.onended;},stop(time){if(time===undefined){this.active=false;this.endAt=null;}else this.endAt=time;}};
  nodes.push(n);return n;
 }
 const service=new E.Services({Audio:A,Sound:S,Synth:Y,Data:D,send:(b,valid)=>packets.push({bytes:Buffer.from(b),valid}),onError:e=>errors.push(e.message),createAudioContext:()=>context,
  setTimer:(fn,ms)=>{const id=nextTimer++;timers.set(id,{fn,time:context.currentTime+ms/1000});return id;},clearTimer:id=>timers.delete(id)});
 const handle=f=>service.handle(f);
 const handleWire=b=>handle({endpoint:b[3],opcode:b[4],payload:Uint8Array.from(b.slice(8,-2))});
 function advance(ms){
  context.currentTime+=ms/1000;
  for(const [id,t] of [...timers])if(t.time<=context.currentTime){timers.delete(id);t.fn();}
  for(const n of [...nodes])if(n.active&&n.endAt!==null&&n.endAt<=context.currentTime){n.active=false;n.endAt=null;n.onended?.();}
 }
 function drain(){const out=packets.splice(0);return out.filter(x=>x.valid()).map(x=>x.bytes.toString('hex'));}
 function snapshot(){return {voices:[...service.voices].map(([id,r])=>({id,node:r.src.id,wave:r.src.type,freq:r.src.frequency.value,gain:r.gain.gain.value,endAt:r.src.endAt})),pcm:{config:service.cfg,credit:service.credit,playing:service.playing,seq:service.seq},synth:[...service.synths].map(([id,r])=>({id,node:r.src.id,source:r.cfg.source,wave:r.src.type,freq:r.src.frequency.value,gain:r.gain.gain.value,gainEvents:r.gain.gain.events,pan:r.pan.pan.value,detune:r.src.detune.value,detuneEvents:r.src.detune.events,ending:r.ending,endAt:r.src.endAt,loop:!!r.src.loop,bufferDuration:r.src.buffer?.duration})),configs:[...service.configs.values()],context:context.state};}
 const hashes={};for(const n of ['sound_core.js','endpoint_events.js','audio_core.js','synth_core.js','data_core.js'])hashes[n]=crypto.createHash('sha256').update(fs.readFileSync(path.join(root,n))).digest('hex');
 return {A,S,Y,D,service,context,packets,errors,nodes,timers,handle,handleWire,advance,drain,snapshot,hashes};
}
module.exports={createHost};
