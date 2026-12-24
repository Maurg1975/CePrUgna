/* Continuous U8 mono PCM, CePrUgna 0.6.3 RC1.
 * Packet boundaries only account for credits; they never restart a source or
 * reset the fractional sample position. No shared memory or external assets.
 * Linear interpolation, not a band-limited high-fidelity resampler.
 */
(function(root){'use strict';
class PCMEngine {
  constructor(rate,capacity,outputRate){
    if(!Number.isInteger(rate)||rate<8000||rate>48000||!Number.isInteger(capacity)||capacity<1||capacity>4096||!Number.isFinite(outputRate)||outputRate<8000)throw Error('Invalid PCM engine configuration');
    this.rate=rate;this.capacity=capacity;this.outputRate=outputRate;
    this.samples=new Uint8Array(capacity);this.lengths=new Uint16Array(capacity);
    this.head=0;this.tail=0;this.count=0;this.blockHead=0;this.blockTail=0;this.blocks=0;this.usedInBlock=0;
    this.phase=0;this.started=false;this.closed=false;this.hadData=false;this.emptyFrames=0;this.lead=0;
    this.accepted=0;this.consumed=0;
  }
  push(bytes){
    const n=bytes?.length;
    if(this.closed||!Number.isInteger(n)||n<1||n>240||n>this.capacity-this.count)throw Error('PCM worklet size or credit violation');
    for(let i=0;i<n;i++){this.samples[this.tail]=bytes[i];this.tail=(this.tail+1)%this.capacity;}
    this.count+=n;this.lengths[this.blockTail]=n;this.blockTail=(this.blockTail+1)%this.capacity;this.blocks++;this.accepted+=n;
  }
  start(){if(!this.closed&&!this.started){this.started=true;this.lead=Math.round(this.outputRate*.025);}}
  stop(){this.closed=true;this.started=false;this.count=0;this.blocks=0;}
  render(out,notify=()=>{}){
    let credits=null,gapFrames=0;
    for(let i=0;i<out.length;i++){
      if(this.closed||!this.started){out[i]=0;continue;}
      if(this.lead>0){this.lead--;out[i]=0;continue;}
      if(!this.count){out[i]=0;if(this.hadData)this.emptyFrames++;continue;}
      if(this.emptyFrames){gapFrames+=this.emptyFrames;this.emptyFrames=0;}
      this.hadData=true;
      const a=this.samples[this.head],b=this.count>1?this.samples[(this.head+1)%this.capacity]:a;
      out[i]=(a+(b-a)*this.phase/this.outputRate-128)/128;
      // Integer-rate phase accumulator: independent of packet and render sizes.
      this.phase+=this.rate;
      while(this.phase>=this.outputRate&&this.count){
        this.phase-=this.outputRate;this.head=(this.head+1)%this.capacity;this.count--;this.consumed++;this.usedInBlock++;
        if(this.usedInBlock===this.lengths[this.blockHead]){
          if(!credits)credits=[];credits.push(this.lengths[this.blockHead]);
          this.blockHead=(this.blockHead+1)%this.capacity;this.blocks--;this.usedInBlock=0;
        }
      }
      if(!this.count)this.phase=0;
    }
    if(credits||gapFrames)notify({type:'progress',credits:credits||[],gapFrames,outputRate:this.outputRate,queuedBytes:this.count});
  }
}
if(typeof module==='object'&&module.exports)module.exports={PCMEngine};
else root.CePrPCM={PCMEngine};
if(typeof registerProcessor==='function'){
  class CePrPCMProcessor extends AudioWorkletProcessor {
    constructor(options){
      super();const o=options.processorOptions;this.engine=new PCMEngine(o.rate,o.capacity,sampleRate);
      this.port.onmessage=event=>{
        try{const m=event.data;if(m.type==='data')this.engine.push(m.bytes);else if(m.type==='start')this.engine.start();else if(m.type==='stop')this.engine.stop();}
        catch(e){this.engine.stop();this.port.postMessage({type:'error',message:e.message});}
      };
    }
    process(inputs,outputs){
      const out=outputs[0]?.[0];if(out)this.engine.render(out,message=>this.port.postMessage(message));
      return !this.engine.closed;
    }
  }
  registerProcessor('ceprugna-pcm-stream',CePrPCMProcessor);
}
})(globalThis);
