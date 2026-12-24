/* CePrUgna generic periodic waveform renderer: 256 signed 8-bit PCM samples,
 * programmable number of harmonics. No built-in waveform presets or instrument-specific logic.
 * Converts waveform supplied by CPU into browser-native WebAudio PeriodicWave.
 */
(function(root,factory){const api=factory();if(typeof module==='object'&&module.exports)module.exports=api;else root.MusicWaveCore=api;})(globalThis,function(){'use strict';
function coefficients(data,harmonics){
 if(!data||data.length!==256||!Number.isInteger(harmonics)||harmonics<1||harmonics>128)throw Error('invalid wave parameters');
 const real=new Float32Array(harmonics+1),imag=new Float32Array(harmonics+1);
 let energy=0;
 for(let k=1;k<=harmonics;k++){
  let r=0,i=0;for(let j=0;j<256;j++){
   const v=data[j]>127?data[j]-256:data[j],angle=2*Math.PI*k*j/256;
   r+=v*Math.cos(angle);i+=v*Math.sin(angle);
  }
  r*=2/256;i*=2/256;energy+=r*r+i*i;real[k]=r;imag[k]=i;
 }
 if(!(energy>1e-12))throw Error('empty or DC-only waveform');
 const scale=1/Math.sqrt(energy);
 for(let k=1;k<=harmonics;k++){real[k]*=scale;imag[k]*=scale;}
 return {real,imag,harmonics,energy};
}
function instantiate(ctx,bytes,harmonics){
 if(!ctx||typeof ctx.createPeriodicWave!=='function')throw Error('WebAudio PeriodicWave unavailable');
 const c=coefficients(bytes,harmonics);
 return {wave:ctx.createPeriodicWave(c.real,c.imag,{disableNormalization:true}),...c};
}
return {coefficients,instantiate};
});
