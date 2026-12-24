(function(){'use strict';
const panel=$('touchKeyboard'),field=$('touchText'),status=$('touchStatus'),buttons=[...panel.querySelectorAll('button[data-key]')],send=$('touchSend'),line=$('touchSendLine');
const ready=()=>!!serial?.ready()&&linkInputReady()&&!uploadBusy&&!bundledFetching;
const valid=epoch=>epoch===wireEpoch&&ready();
const api=CePrTouchInput.create({ready,epoch:()=>wireEpoch,refresh,
 async key(usage,epoch){
  if(!valid(epoch)||keyboardPressed.has(usage))throw Error('Session changed or physical key held');
  // Queue both edges together; no delayed key-up may cross a LINK boundary.
  const same=()=>epoch===wireEpoch;
  let accepted=false;
  await Promise.all([sendFrame(keyFrame(1,usage),()=>accepted=same()&&ready()),sendFrame(keyFrame(2,usage),()=>accepted&&same())]);
  if(!accepted||!same())throw Error('LINK session changed');
 },
 async text(text,epoch){if(!valid(epoch))throw Error('LINK session changed');await sendFrame(C.buildFrame(2,1,encoder.encode(text)),()=>valid(epoch));if(!valid(epoch))throw Error('LINK input changed');}
});
function refresh(){const disabled=!ready()||api.busy;for(const b of buttons)b.disabled=disabled;send.disabled=disabled;line.disabled=disabled;field.disabled=!ready();}
async function invoke(action){try{await action();status.textContent='Sent';return true;}catch(e){status.textContent=e.message;return false;}}
for(const b of buttons)b.addEventListener('click',()=>invoke(()=>api.key(b.dataset.key)));
send.addEventListener('click',async()=>{const text=field.value;if(await invoke(()=>api.text(text))&&field.value===text)field.value='';});
line.addEventListener('click',async()=>{const text=field.value;if(await invoke(()=>api.line(text))&&field.value===text)field.value='';});
// Avoid stealing the visible mobile editor's focus from subsequent display updates.
window.CePrMobile={refresh,ownsFocus:()=>panel.contains(document.activeElement)};
$('touchFit').addEventListener('change',()=>{$('displayHost').classList.toggle('touch-fit',$('touchFit').checked);});
refresh();
})();
