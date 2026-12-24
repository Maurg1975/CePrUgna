/* CePrUgna managed endpoint receivers, v0.2.0 PCMSTREAM RC1.
 * Profile wire codecs are unchanged. All asynchronous replies carry a lifetime
 * guard checked again at the transport write boundary. No receiver owns CLOSE.
 */
(function(root,factory){const api=factory();if(typeof module==='object'&&module.exports)module.exports=api;else root.EndpointEvents=api;})(globalThis,function(){'use strict';
class Services {
  constructor({Audio,Sound,Synth,Data,Timer=null,send,onInterest=()=>{},onData=()=>{},onError=()=>{},onPCM=()=>{},createAudioContext=()=>new (globalThis.AudioContext||globalThis.webkitAudioContext)(),createPCMNode=(context,options)=>new globalThis.AudioWorkletNode(context,'ceprugna-pcm-stream',{numberOfInputs:0,numberOfOutputs:1,outputChannelCount:[1],processorOptions:options}),setTimer=setTimeout,clearTimer=clearTimeout}) {
    Object.assign(this,{A:Audio,S:Sound,Y:Synth,D:Data,send,onInterest,onData,onError,onPCM,createAudioContext,createPCMNode,setTimer:(...a)=>setTimer(...a),clearTimer:(...a)=>clearTimer(...a)});
    this.context=null;this.pcmLoad=null;this.pcmReady=false;this.pcmNode=null;this.generation=0;this.family={pcm:0,sound:0,synth:0};this.timer=Timer?new Timer.TimerReceiver({send:(b,valid)=>this.send(b,valid),onError}):null;this.voices=new Map();this.soundTails=new Set();this.synths=new Map();this.configs=new Map();this.receiver=new Data.DataReceiver(1024*1024);this.interest=0;this.reset();
  }
  async enableAudio(){
    if(!this.context)this.context=this.createAudioContext();
    await this.context.resume();if(this.context.state!=='running')throw Error('Audio inactive: click ENABLE AUDIO');
    if(!this.pcmReady){
      try{
        if(!this.context.audioWorklet)throw Error('AudioWorklet unavailable: open the client through localhost');
        if(!this.pcmLoad)this.pcmLoad=this.context.audioWorklet.addModule('pcm_worklet.js');
        await this.pcmLoad;this.pcmReady=true;
      }catch(e){this.pcmLoad=null;this.onPCM({type:'unavailable',message:e.message});}
    }
    return this.context;
  }
  ready(){return this.context?.state==='running';}
  emit(bytes,family){const gen=this.generation,fg=this.family[family];const valid=()=>gen===this.generation&&(!family||fg===this.family[family]);if(!valid())return;Promise.resolve(this.send(bytes,valid)).catch(e=>{if(valid())this.onError(e);});}
  stopNode(rec){if(rec.timer!=null)this.clearTimer(rec.timer);if(rec.bendTimer!=null)this.clearTimer(rec.bendTimer);try{rec.src.onended=null;rec.src.stop();rec.src.disconnect();rec.gain?.disconnect();rec.gate?.disconnect();rec.pan?.disconnect();}catch{}}
  clearPCM(){
    this.family.pcm++;
    if(this.pcmNode){const node=this.pcmNode;this.pcmNode=null;node.port.onmessage=null;node.onprocessorerror=null;try{node.port.postMessage({type:'stop'});node.disconnect();node.port.close();}catch{}}
    this.cfg=null;this.playing=false;this.credit=0;this.seq=0;this.pcmStats={blocks:0,bytes:0,underruns:0,maxGapMs:0};
  }
  configurePCM(config){
    const node=this.createPCMNode(this.context,{rate:config.rate,capacity:config.buffer});
    const fg=this.family.pcm,gen=this.generation,valid=()=>this.pcmNode===node&&fg===this.family.pcm&&gen===this.generation;
    this.pcmNode=node;this.cfg=config;this.credit=config.buffer;
    const failed=message=>{if(valid()){this.onPCM({type:'error',message});this.clearPCM();}};
    node.port.onmessage=event=>{
      if(!valid())return;const m=event.data;
      if(m.type==='error'){failed(m.message);return;}
      if(m.type!=='progress')return;
      if(m.gapFrames>0){const gapMs=m.gapFrames*1000/m.outputRate;this.pcmStats.underruns++;this.pcmStats.maxGapMs=Math.max(this.pcmStats.maxGapMs,gapMs);this.onPCM({type:'underrun',gapMs,...this.pcmStats});}
      for(const n of m.credits||[]){
        if(!Number.isInteger(n)||n<1||n>240||n>this.cfg.buffer-this.credit){failed('Invalid internal PCM credit');return;}
        this.credit+=n;this.emit(this.A.credit(n),'pcm');
      }
    };
    node.onprocessorerror=()=>failed('AudioWorklet PCM interrupted');node.connect(this.context.destination);
  }
  // SOUND-only: keep automation in the future. AudioContext.currentTime can
  // lag the render thread by several 128-frame quanta; ramps scheduled "now"
  // can already have expired by the time a new oscillator starts audibly.
  soundStartTime(){return this.context.currentTime+0.024;}
  disconnectSound(rec){try{rec.src.disconnect();}catch{}try{rec.gain.disconnect();}catch{}try{rec.gate?.disconnect();}catch{}}
  // SOUND RC4: never change automation of an already-running attack or
  // timed note. Real-time Chromium may re-evaluate the old envelope at the
  // render-quantum boundary after cancelAndHoldAtTime(), producing clicks.
  // Each oscillator instead has an independent release gate initialized to 1.
  // Releasing the gate schedules only NEW future automation, never cancelling
  // any of the original amplitude envelope events.
  fadeOutSound(rec,t,seconds){
    if(rec.stopAt<=t){
      this.soundTails.add(rec);
      rec.src.onended=()=>{this.soundTails.delete(rec);this.disconnectSound(rec);};
      return;
    }
    const end=Math.min(t+seconds,rec.stopAt);
    const gate=rec.gate.gain;
    gate.setValueAtTime(1,t);
    if(end>t)gate.linearRampToValueAtTime(0,end);
    this.soundTails.add(rec);
    rec.src.onended=()=>{this.soundTails.delete(rec);this.disconnectSound(rec);};
    rec.stopAt=end;
    try{rec.src.stop(end);}catch(e){this.soundTails.delete(rec);this.disconnectSound(rec);}
  }
  stopSoundVoice(id,t){
    const rec=this.voices.get(id);
    if(rec){this.voices.delete(id);this.fadeOutSound(rec,t,0.005);}
    // Tails already have their fade-out scheduled. Do not hard-stop them.
  }
  clearSound(){this.family.sound++;for(const rec of [...this.voices.values(),...this.soundTails])this.stopNode(rec);this.voices.clear();this.soundTails.clear();}

  // SYNTH RC1: schedule one audio quantum ahead of the render thread. A 24ms
  // cushion allows the browser to commit envelopes before playback (as SOUND).
  synthStartTime(){return this.context.currentTime+0.024;}
  // Release is intentionally on an independent GainNode: never cancel or hold
  // the original ADSR automation of a running voice. In Chrome, cancelling a
  // running attack/decay can produce a one-quantum amplitude discontinuity.
  // releaseMs=0 gets a 5ms anti-click safety release; all positive release
  // times retain their configured duration.
  releaseSynth(rec){
    const t=this.synthStartTime(),release=rec.cfg.releaseMs>0?rec.cfg.releaseMs/1000:0.005;
    const g=rec.gate.gain;
    g.setValueAtTime(1,t);
    g.linearRampToValueAtTime(0,t+release);
    rec.src.stop(t+release);
    return t+release;
  }
  clearSynth(){this.family.synth++;for(const rec of this.synths.values())this.stopNode(rec);this.synths.clear();this.configs.clear();}
  reset(){this.generation++;this.timer?.reset();this.clearPCM();this.clearSound();this.clearSynth();this.receiver.reset();this.setInterest(0);}
  setInterest(mask){this.interest=mask;this.onInterest(mask);}
  handle(f){const {endpoint:ep,opcode:op,payload:p}=f;
    if(ep===0&&op===16){if(p.length===2&&this.D.u16(p,0)<=3)this.setInterest(this.D.u16(p,0));else this.onError(Error('Invalid SYSTEM/INTEREST'));return true;}
    if(ep===4&&op!==5){
      if(op===1&&p.length===6&&this.receiver.transfers.size&&!this.receiver.transfers.has(this.D.u16(p,0))){this.emit(this.D.statusFrame(this.D.u16(p,0),this.D.ST.BUSY,0));return true;}
      const result=this.receiver.handle(ep,op,p);if(result.response)this.emit(result.response);
      if(result.completed){this.receiver.completed=[result.completed];this.onData(result.completed);}
      return true;
    }
    if(ep===8)return this.timer?this.timer.handle(f):false;
    if(ep!==7)return false;
    try{if(op<32)this.pcm(op,p);else if(op<48)this.sound(op,p);else this.synth(op,p);}catch(e){this.onError(e);}
    return true;
  }
  pcm(op,p){const A=this.A;
    if(op===A.OP_GET_CAP&&p.length===0){this.emit(A.capabilities({minRate:8000}),'pcm');return;}
    if(op===A.OP_CONFIG){const c=A.decodeConfig(p);let status=!c?1:c.format!==1||!this.ready()||!this.pcmReady?2:c.channels!==1?3:c.rate<8000||c.rate>48000?4:c.buffer<1||c.buffer>4096?5:c.flags!==0?6:0;
      if(status){this.emit(A.configStatus(status,c),'pcm');return;}this.clearPCM();try{this.configurePCM(c);}catch(e){this.clearPCM();this.onPCM({type:'error',message:e.message});this.emit(A.configStatus(2,c),'pcm');return;}this.onPCM({type:'config',rate:c.rate,outputRate:this.context.sampleRate,buffer:c.buffer});this.emit(A.configStatus(0,c),'pcm');this.emit(A.credit(c.buffer),'pcm');return;}
    if((op===A.OP_STOP||op===A.OP_FLUSH)&&p.length===0){const c=this.cfg;if(this.pcmStats.blocks)this.onPCM({type:'summary',...this.pcmStats});this.clearPCM();if(c)this.configurePCM(c);return;}
    if(op===A.OP_START&&p.length===0&&this.cfg&&this.pcmNode&&this.ready()){if(!this.playing){this.pcmNode.port.postMessage({type:'start'});this.playing=true;}return;}
    if(op===A.OP_PCM){const block=A.decodePcm(p);if(!this.cfg||!this.pcmNode||!block||block.bytes.length>240||block.bytes.length>this.credit){this.onError(Error('PCM size or credit violation'));return;}
      if(block.seq!==this.seq)this.onError(Error(`PCM sequence gap: expected ${this.seq}, received ${block.seq}`));
      this.pcmNode.port.postMessage({type:'data',bytes:block.bytes});this.seq=(block.seq+1)&65535;this.credit-=block.bytes.length;this.pcmStats.blocks++;this.pcmStats.bytes+=block.bytes.length;}
  }
  soundStatus(v,e,s=0){this.emit(this.S.voiceStatus(v,e,s),'sound');}
  sound(op,p){const S=this.S;
    if(op===S.OP_GET_SOUND_CAP&&p.length===0){this.emit(S.soundCapabilities(),'sound');return;}
    if(op===S.OP_STOP_ALL&&p.length===0){const ids=[...this.voices.keys()],t=this.soundStartTime();for(const id of ids)this.stopSoundVoice(id,t);for(const id of ids)this.soundStatus(id,S.EVENT_STOPPED);return;}
    if(op===S.OP_STOP_VOICE&&p.length===1){if(p[0]>=8){this.soundStatus(p[0],S.EVENT_REJECTED,1);return;}this.stopSoundVoice(p[0],this.soundStartTime());this.soundStatus(p[0],S.EVENT_STOPPED);return;}
    if(op!==S.OP_PLAY_VOICE)return;const v=S.decodePlayVoice(p);
    const status=!v?5:v.voice>=8?1:!this.ready()||v.wave<1||v.wave>4?2:v.freqMilliHz<20000||v.freqMilliHz>20000000?3:v.durationMs>60000?4:0;
    if(status){this.soundStatus(v?.voice??0,S.EVENT_REJECTED,status);return;}
    const c=this.context,t=this.soundStartTime();
    const duration=v.durationMs/1000;
    const fade=duration?Math.min(0.005,duration/3):0.005;
    const end=duration?t+duration:Infinity;
    const releaseAt=duration?end-fade:Infinity;
    const old=this.voices.get(v.voice);
    const src=c.createOscillator(),gain=c.createGain(),gate=c.createGain(),target=v.volume/255*.2;
    src.type=['','square','triangle','sawtooth','sine'][v.wave];src.frequency.value=v.freqMilliHz/1000;
    gain.gain.setValueAtTime(0,t);
    gain.gain.linearRampToValueAtTime(target,t+fade);
    if(duration){gain.gain.setValueAtTime(target,releaseAt);gain.gain.linearRampToValueAtTime(0,end);}
    gate.gain.value=1;src.connect(gain);gain.connect(gate);gate.connect(c.destination);
    const rec={src,gain,gate,voice:v.voice,target,startedAt:t,attack:fade,stopAt:end,releaseAt};this.voices.set(v.voice,rec);
    src.onended=()=>{this.soundTails.delete(rec);const active=this.voices.get(v.voice)===rec;if(active){this.voices.delete(v.voice);this.soundStatus(v.voice,S.EVENT_ENDED);}this.disconnectSound(rec);};
    src.start(t);if(duration)src.stop(end);
    if(old){this.fadeOutSound(old,t,fade);this.soundStatus(v.voice,S.EVENT_STOPPED);}
    this.soundStatus(v.voice,S.EVENT_STARTED);
  }
  synthStatus(v,e,s=0){this.emit(this.Y.synthStatus(v,e,s),'synth');}
  synth(op,p){const Y=this.Y;
    if(op===Y.OP_GET_SYNTH_CAP&&p.length===0){this.emit(Y.synthCapabilities(),'synth');return;}
    if(op===Y.OP_RESET_SYNTH&&p.length===0){const ids=[...this.synths.keys()];this.clearSynth();for(const id of ids)this.synthStatus(id,Y.EVENT_STOPPED);return;}
    if(op===Y.OP_CONFIG_VOICE){const v=Y.decodeConfigVoice(p),status=!v?8:v.voice>=8?1:!this.ready()||v.source<1||v.source>5?2:v.attackMs>10000||v.decayMs>10000||v.releaseMs>10000?3:v.pan===-128?4:this.synths.has(v.voice)?5:0;if(status){this.synthStatus(v?.voice??0,Y.EVENT_REJECTED,status);return;}this.configs.set(v.voice,v);this.synthStatus(v.voice,Y.EVENT_CONFIGURED);return;}
    if(op===Y.OP_NOTE_ON){const v=Y.decodeNoteOn(p),cfg=this.configs.get(v?.voice),status=!v?8:v.voice>=8?1:!cfg||!this.ready()?6:this.synths.has(v.voice)?5:(cfg.source===5?v.freqMilliHz!==0:v.freqMilliHz<20000||v.freqMilliHz>20000000)?7:0;if(status){this.synthStatus(v?.voice??0,Y.EVENT_REJECTED,status);return;}
      const c=this.context,src=cfg.source===5?c.createBufferSource():c.createOscillator(),gain=c.createGain(),gate=c.createGain(),pan=c.createStereoPanner(),t=this.synthStartTime(),target=v.velocity/255*.18;
      if(cfg.source===5){const b=c.createBuffer(1,c.sampleRate*2,c.sampleRate),out=b.getChannelData(0);for(let i=0;i<out.length;i++)out[i]=Math.random()*2-1;src.buffer=b;src.loop=true;}else{src.type=['','square','triangle','sawtooth','sine'][cfg.source];src.frequency.value=v.freqMilliHz/1000;}
      pan.pan.value=cfg.pan/127;const attack=cfg.attackMs>0?cfg.attackMs/1000:0.005;
      gain.gain.setValueAtTime(0,t);gain.gain.linearRampToValueAtTime(target,t+attack);gain.gain.linearRampToValueAtTime(target*cfg.sustain/255,t+attack+cfg.decayMs/1000);
      gate.gain.setValueAtTime(1,t);src.connect(gain);gain.connect(gate);gate.connect(pan);pan.connect(c.destination);
      const rec={src,gain,gate,pan,cfg,ending:false,timer:null,bendTimer:null,startedAt:t};this.synths.set(v.voice,rec);src.start(t);this.synthStatus(v.voice,Y.EVENT_STARTED);
      rec.timer=this.setTimer(()=>{if(this.synths.get(v.voice)===rec&&!rec.ending)this.synthStatus(v.voice,Y.EVENT_SUSTAIN);},Math.ceil(24+attack*1000+cfg.decayMs));return;
    }
    if(op===Y.OP_NOTE_OFF){const voice=p[0],rec=this.synths.get(voice),status=p.length!==1?8:voice>=8?1:!rec?9:rec.ending?10:0;if(status){this.synthStatus(voice??0,Y.EVENT_REJECTED,status);return;}rec.ending=true;this.clearTimer(rec.timer);this.clearTimer(rec.bendTimer);
      rec.src.onended=()=>{if(this.synths.get(voice)!==rec)return;this.synths.delete(voice);rec.src.disconnect();rec.gain.disconnect();rec.gate.disconnect();rec.pan.disconnect();this.synthStatus(voice,Y.EVENT_ENDED);};
      this.releaseSynth(rec);this.synthStatus(voice,Y.EVENT_RELEASED);return;}
    if(op===Y.OP_PITCH_BEND){const v=Y.decodePitchBend(p),rec=this.synths.get(v?.voice),status=!v?8:v.voice>=8?1:!rec?9:rec.ending?10:rec.cfg.source===5?11:Math.abs(v.cents)>2400||v.rampMs>5000?12:0;if(status){this.synthStatus(v?.voice??0,Y.EVENT_REJECTED,status);return;}this.clearTimer(rec.bendTimer);const t=this.context.currentTime,d=rec.src.detune;if(d.cancelAndHoldAtTime)d.cancelAndHoldAtTime(t);else{d.cancelScheduledValues(t);d.setValueAtTime(d.value,t);}d.linearRampToValueAtTime(v.cents,t+v.rampMs/1000);rec.bendTimer=this.setTimer(()=>{if(this.synths.get(v.voice)===rec&&!rec.ending)this.synthStatus(v.voice,Y.EVENT_BEND_DONE);},v.rampMs);}
  }
}
return {Services};});
