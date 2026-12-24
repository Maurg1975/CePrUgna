'use strict';
// Input producers are explicitly subscribed by SYSTEM/INTEREST, never by
// recognizing shell command text. One in-flight write + up to five snapshots.
let inputInterest=0,inputGeneration=0,inputFlight=false,inputPending=new Map(),lastGamepad='',lastDataURL=null;
function updateEventControls(){
  const ready=!!serial?.ready()&&linkInputReady()&&sessionOwner==='shell'&&!uploadBusy;
  $('runEventLab').disabled=!ready||inputInterest!==0;
}
function inputMask(mask){inputGeneration++;inputPending.clear();lastGamepad='';inputInterest=mask;$('inputState').textContent=mask===0?'Input: shell':mask===1?'Pointer active · Esc/F9 to exit':mask===2?'Gamepad active · Esc/F9 to exit':'Pointer and gamepad active · Esc/F9 to exit';
  if(mask){chooseView('vector');focusKeyboard();}updateEventControls();
}
function queueInput(bit,frame){if(!(inputInterest&bit)||!linkInputReady()||uploadBusy)return;
  if(bit===2){inputPending.delete(8);inputPending.delete(9);}
  if(frame[4]===5&&inputPending.has(5)){const old=inputPending.get(5).frame;frame=PointerCore.moveRel(s16(PointerCore.s16(old,8)+PointerCore.s16(frame,8)),s16(PointerCore.s16(old,10)+PointerCore.s16(frame,10)));}
  inputPending.set(frame[4],{bit,frame,generation:inputGeneration});}
function flushInput(){if(inputFlight||!inputPending.size)return;const [op,item]=inputPending.entries().next().value;inputPending.delete(op);inputFlight=true;
  sendFrame(item.frame,()=>item.generation===inputGeneration&&!!(inputInterest&item.bit)).catch(e=>{if(item.generation===inputGeneration)log('INPUT ERROR '+e.message);}).finally(()=>{inputFlight=false;});
}
eventServices=new EndpointEvents.Services({Audio:AudioCore,Sound:SoundCore,Synth:SynthCore,Data:DataCore,Timer:typeof TimerCore!=='undefined'?TimerCore:null,send:(b,valid)=>sendFrame(b,valid),onInterest:inputMask,onError:e=>log('ENDPOINT ERROR '+e.message),onPCM:s=>{
  if(s.type==='underrun')log(`PCM UNDERRUN gap=${s.gapMs.toFixed(1)} ms count=${s.underruns}`);
  else if(s.type==='summary')log(`PCM SUMMARY blocks=${s.blocks} bytes=${s.bytes} underruns=${s.underruns} maxGap=${s.maxGapMs.toFixed(1)} ms engine=worklet`);
  else if(s.type==='config')log(`PCM CONFIG input=${s.rate} Hz output=${s.outputRate} Hz buffer=${s.buffer} engine=worklet`);
  else log(`PCM ${s.type.toUpperCase()}: ${s.message}`);
},onData:rec=>{
  if(lastDataURL)URL.revokeObjectURL(lastDataURL);lastDataURL=URL.createObjectURL(new Blob([rec.data],{type:'application/octet-stream'}));const a=$('downloadData');a.href=lastDataURL;a.download=`CePrUgna_DATA_${rec.id}_${rec.total}.bin`;a.hidden=false;a.textContent=`DOWNLOAD DATA · ${rec.total} bytes`;log(`DATA RECEIVED ${rec.total} B CRC32 ${DataCore.hex32(rec.crc)}`);
}});
window.eventServices=eventServices;
const pointerCanvas=$('vectorCanvas'),s16=n=>Math.max(-32768,Math.min(32767,Math.round(n)));
pointerCanvas.addEventListener('pointermove',e=>{if(!(inputInterest&1)||selectedView!=='vector')return;
  if(e.shiftKey)queueInput(1,PointerCore.moveRel(s16(e.movementX),s16(e.movementY)));
  else{const r=pointerCanvas.getBoundingClientRect();queueInput(1,PointerCore.moveAbs(PointerCore.norm(e.clientX-r.left,r.width),PointerCore.norm(e.clientY-r.top,r.height)));}
});
pointerCanvas.addEventListener('pointerdown',e=>{if(!(inputInterest&1))return;e.preventDefault();pointerCanvas.setPointerCapture?.(e.pointerId);focusKeyboard();queueInput(1,PointerCore.buttons(e.buttons));flushInput();});
pointerCanvas.addEventListener('pointerup',e=>{queueInput(1,PointerCore.buttons(e.buttons));flushInput();});
pointerCanvas.addEventListener('pointercancel',()=>queueInput(1,PointerCore.buttons(0)));
pointerCanvas.addEventListener('contextmenu',e=>{if(inputInterest&1)e.preventDefault();});
pointerCanvas.addEventListener('wheel',e=>{if(!(inputInterest&1)||selectedView!=='vector')return;e.preventDefault();const old=inputPending.get(7)?.frame,p=old?.slice(8,-2),dx=(p?PointerCore.s16(p,0):0)+e.deltaX,dy=(p?PointerCore.s16(p,2):0)+e.deltaY;queueInput(1,PointerCore.wheel(s16(dx),s16(dy)));},{passive:false});
$('vectorStage').addEventListener('click',focusKeyboard);
// INPUT/Escape is available outside the active key sink for pointer/gamepad
// interaction too. F9 has exactly the same INPUT code as physical Escape.
document.addEventListener('keydown',e=>{if(inputInterest&&linkInputReady()&&!uploadBusy&&(e.key==='Escape'||e.code==='F9'||e.key==='F9')&&e.target!==keySink){e.preventDefault();if(e.repeat)return;sendKeyTap(HID.Escape).catch(err=>log('ESC/F9 ERROR '+err.message));}});
function neutralInputs(){releaseKeyboard();queueInput(1,PointerCore.buttons(0));queueInput(2,GamepadCore.neutral());lastGamepad='';flushInput();}
window.addEventListener('blur',neutralInputs);document.addEventListener('visibilitychange',()=>{if(document.hidden)neutralInputs();});
setInterval(()=>{
  if((inputInterest&2)&&linkInputReady()&&!document.hidden){let gp;try{gp=Array.from(navigator.getGamepads?.()||[]).find(g=>g?.connected);}catch{}
    const state=gp?GamepadCore.fromWebGamepad(gp):null,b=state?GamepadCore.state(state.layout,state.axes,state.values,state.mask):GamepadCore.neutral(),key=Array.from(b).join(',');
    if(key!==lastGamepad){lastGamepad=key;queueInput(2,b);}}
  flushInput();
},40);
// A touch gesture activates on pointerup (not pointerdown). Do not let a
// pending resume from an earlier gesture prevent a fresh trusted retry.
let audioAttempt=0,observedAudioContext=null;
function reportAudio(){
  const active=eventServices.ready();
  $('audioState').textContent=active?(eventServices.pcmReady?'Audio active · continuous PCM':'SOUND/SYNTH active · PCM unavailable or preparing'):'Audio inactive · tap ENABLE AUDIO';
  $('enableAudio').hidden=active;
}
function unlockAudio(){
  const attempt=++audioAttempt;
  // Call synchronously within the trusted event, before any await.
  const work=eventServices.enableAudio();
  const context=eventServices.context;
  if(context&&context!==observedAudioContext){
    observedAudioContext=context;
    context.addEventListener('statechange',()=>{if(eventServices.context===context)reportAudio();});
  }
  reportAudio();
  let timer;
  const deadline=new Promise((resolve,reject)=>{timer=setTimeout(()=>{
    if(eventServices.ready())resolve();else reject(Error('Audio activation pending; tap ENABLE AUDIO again'));
  },3000);});
  // A slow PCM worklet must not conceal a running synthesis context. Late
  // completions refresh from the real context state, never an old result.
  work.then(()=>reportAudio(),()=>reportAudio());
  return Promise.race([work,deadline]).then(()=>{
    if(!eventServices.ready())throw Error('Audio context not running');
    reportAudio();
  }).catch(e=>{if(attempt===audioAttempt){reportAudio();log('AUDIO UNLOCK ERROR '+e.message);}throw e;}).finally(()=>clearTimeout(timer));
}
function autoUnlockAudio(e){
  if(!e.isTrusted||eventServices.ready())return;
  if(e.type==='pointerdown'&&e.pointerType!=='mouse')return;
  if(e.type==='pointerup'&&e.pointerType==='mouse')return;
  if(e.type==='keydown'&&(e.repeat||['Shift','Control','Alt','Meta','Tab','Escape'].includes(e.key)))return;
  if(e.target===$('enableAudio')&&e.type!=='keydown')return; // direct click below
  void unlockAudio().catch(()=>{});
}
for(const type of ['pointerdown','pointerup','touchend','click','keydown'])document.addEventListener(type,autoUnlockAudio,true);
$('enableAudio').onclick=()=>{void unlockAudio().catch(()=>{});};
reportAudio();
$('runEventLab').onclick=async()=>{try{if(!linkInputReady()||sessionOwner!=='shell'||uploadBusy)throw Error('Enter LINK Shell and load the module');const lab=$('eventLab').value;if(['AUDIO','SOUND','SYNTH'].includes(lab))await unlockAudio();chooseView('terminal');await sendText(lab+'LAB RUN\n');focusKeyboard();}catch(e){log('LAB ERROR '+e.message);}};
window.addEventListener('pagehide',()=>{eventServices.reset();if(lastDataURL)URL.revokeObjectURL(lastDataURL);});
updateEventControls();
