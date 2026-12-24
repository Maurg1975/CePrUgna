// Deterministic Web Audio API substitute, around the bundled PCM-corrected receiver.
// Native AudioContext/MessagePort are simulated; the real worklet processor renders PCM samples. No native output or hardware timing claim.
'use strict';
const path=require('path'),fs=require('fs'),crypto=require('crypto'),vm=require('vm');
function createHost(complete){
 const root=path.resolve(process.env.CEPR_PCM_CLIENT||path.join(__dirname,'../../06_WEB/CURRENT_BROWSER')),load=n=>require(path.join(root,n));
 const A=load('audio_core.js'),S=load('sound_core.js'),Y=load('synth_core.js'),D=load('data_core.js'),E=load('endpoint_events.js');
 const packets=[],errors=[],pcmEvents=[],timers=new Map(),nodes=[],pcmNodes=[];let nextTimer=1,nextNode=1;
 const param=()=>({value:0,events:[],setValueAtTime(v,t){this.value=v;this.events.push(['set',v,t]);},linearRampToValueAtTime(v,t){this.value=v;this.events.push(['ramp',v,t]);},cancelAndHoldAtTime(t){this.events.push(['hold',t]);},cancelScheduledValues(t){this.events.push(['cancel',t]);}});
 const context={state:'suspended',currentTime:0,sampleRate:48000,destination:{},audioWorklet:{addModule:async()=>{}},resume:async()=>{context.state='running';},
  createOscillator:()=>node('oscillator'),createGain:()=>node('gain'),createStereoPanner:()=>node('pan'),createBufferSource:()=>node('buffer'),
  createBuffer:(ch,n,rate)=>{const data=Array.from({length:ch},()=>new Float32Array(n));return {duration:n/rate,length:n,sampleRate:rate,numberOfChannels:ch,getChannelData:i=>data[i]};}};
 function node(kind){
  const n={id:nextNode++,kind,gain:param(),pan:param(),frequency:param(),detune:param(),connections:[],active:false,endAt:null,savedEnd:null,
   connect(other){this.connections.push(other);},disconnect(){this.connections=[];},
   start(time=context.currentTime){this.active=true;this.savedEnd=this.onended;this.startAt=Math.max(time,context.currentTime);if(this.kind==='buffer'&&this.buffer&&!this.loop)this.endAt=this.startAt+this.buffer.duration;},stop(time){if(time===undefined){this.active=false;this.endAt=null;}else this.endAt=time;}};
  nodes.push(n);return n;
 }
 let Processor;
 const workletContext={sampleRate:context.sampleRate,Float32Array,Uint8Array,Uint16Array,AudioWorkletProcessor:class{constructor(){this.port={onmessage:null,postMessage:m=>this.deliver(m)};}},registerProcessor:(name,cls)=>{if(name!=='ceprugna-pcm-stream')throw Error(name);Processor=cls;}};
 vm.runInNewContext(fs.readFileSync(path.join(root,'pcm_worklet.js'),'utf8'),workletContext);
 function createPCMNode(ctx,options){
  const processor=new Processor({processorOptions:options});
  const n={processor,engine:processor.engine,connected:false,closed:false,rendered:[],lastFrame:Math.round(ctx.currentTime*ctx.sampleRate),
   port:{onmessage:null,postMessage:m=>processor.port.onmessage({data:m}),close(){n.closed=true;}},
   connect(){this.connected=true;},disconnect(){this.connected=false;}};
  processor.deliver=m=>{if(!n.closed)n.port.onmessage?.({data:m});};pcmNodes.push(n);return n;
 }
 function pcmTo(t){
  const frame=Math.round(t*context.sampleRate);
  for(const n of pcmNodes){
   const count=Math.max(0,frame-n.lastFrame);n.lastFrame=frame;
   if(!n.connected||n.closed||!count)continue;
   const out=new Float32Array(count);n.processor.process([],[[out]]);n.rendered.push(out);
  }
 }
 const service=new E.Services({Audio:A,Sound:S,Synth:Y,Data:D,send:(b,valid)=>packets.push({bytes:Buffer.from(b),valid}),onError:e=>errors.push(e.message),onPCM:s=>pcmEvents.push(s),createAudioContext:()=>context,createPCMNode,
  setTimer:(fn,ms)=>{const id=nextTimer++;timers.set(id,{fn,time:context.currentTime+ms/1000});return id;},clearTimer:id=>timers.delete(id)});
 const handle=f=>service.handle(f);
 const handleWire=b=>handle({endpoint:b[3],opcode:b[4],payload:Uint8Array.from(b.slice(8,-2))});
 function advance(ms){
  if(context.state!=='running')return;
  const target=context.currentTime+ms/1000;
  for(let loops=0;loops<100000;loops++){
   const due=[...timers.values()].map(t=>t.time).concat(nodes.filter(n=>n.active&&n.endAt!==null).map(n=>n.endAt));
   const next=Math.min(...due);
   if(next>target||!Number.isFinite(next)){pcmTo(target);context.currentTime=target;return;}
   pcmTo(Math.max(context.currentTime,next));context.currentTime=Math.max(context.currentTime,next);
   for(const [id,t] of [...timers])if(t.time<=context.currentTime){timers.delete(id);t.fn();}
   for(const n of [...nodes])if(n.active&&n.endAt!==null&&n.endAt<=context.currentTime){n.active=false;n.endAt=null;n.onended?.();}
  }
  throw Error('mock timer loop limit');
 }
 function drain(){const out=packets.splice(0);return out.filter(x=>x.valid()).map(x=>x.bytes.toString('hex'));}
 function snapshot(){return {voices:[...service.voices].map(([id,r])=>({id,node:r.src.id,wave:r.src.type,freq:r.src.frequency.value,gain:r.gain.gain.value,endAt:r.src.endAt})),pcm:{config:service.cfg,credit:service.credit,playing:service.playing,seq:service.seq,prebufferBytes:service.playing?0:(service.pcmNode?.engine.count||0),active:service.playing?Array.from({length:service.pcmNode?.engine.blocks||0},()=>({rate:service.cfg.rate})):[],queuedBytes:service.pcmNode?.engine.count||0},synth:[...service.synths].map(([id,r])=>({id,node:r.src.id,source:r.cfg.source,wave:r.src.type,freq:r.src.frequency.value,gain:r.gain.gain.value,gainEvents:r.gain.gain.events,pan:r.pan.pan.value,detune:r.src.detune.value,detuneEvents:r.src.detune.events,ending:r.ending,endAt:r.src.endAt,loop:!!r.src.loop,bufferDuration:r.src.buffer?.duration})),configs:[...service.configs.values()],context:context.state};}
 const hashes={};for(const n of ['sound_core.js','endpoint_events.js','audio_core.js','synth_core.js','data_core.js','pcm_worklet.js'])hashes[n]=crypto.createHash('sha256').update(fs.readFileSync(path.join(root,n))).digest('hex');
 return {A,S,Y,D,service,context,packets,errors,pcmEvents,nodes,pcmNodes,timers,handle,handleWire,advance,drain,snapshot,hashes};
}
module.exports={createHost};
