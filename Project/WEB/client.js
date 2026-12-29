'use strict';
const C=TerminalCore,TP=TerminalPresentation,D=DataCore,M=ModulePasteCore,LH=LoadHandshakeCore,SR=TransportRuntime,O=OECReceiver,V=VectorCore,R=RasterCore,$=id=>document.getElementById(id),canvas=$('screen'),screenStage=$('screenStage'),keySinkWindow=$('keySink'),ctx=canvas.getContext('2d',{alpha:false});
let keySink=keySinkWindow;
// OEC device is the owner of all three logical output states. Do not recreate on LINK transitions.
const oecDevice=new O.Receiver({
  onResponse:bytes=>sendFrame(bytes).catch(e=>log('OEC RESPONSE TX ERROR '+e.message)),
  onUpdate:()=>{}, onFrame:f=>{
    if(f.type!=='frame')return;
    if(!f.accepted){log(`OEC REJECT EP=${f.endpoint} OP=${f.opcode}`);return}
    // On VECTOR/END the new committed scene is already in vectorSurface.
    // VECTOR/CLEAR also changes pixels. Coalesce rendering to a frame; never
    // repaint per MOVE/LINE packet or on unrelated terminal/sound traffic.
    if(f.endpoint===V.EP_VECTOR&&(f.opcode===V.V_END||f.opcode===V.V_CLEAR))
      scheduleVectorPaint();
  }
});
window.oecDevice=oecDevice;
let selectedView='raw';
let model=oecDevice.terminal,serial=null,mode='console',rxFrames=0,txFrames=0,renderQueue=Promise.resolve(),wireQueue=Promise.resolve(),blink=true,composing=false;
let bundledFetching=false,connecting=false,disconnecting=false,guidedBusy=false,bootGate=null,shellGate=null,bundledGate=null;
let devShellGate=null,devResult=null;
let uploadBusy=false,transferSeq=1,activeData=null,loadHandshake=null,wireEpoch=0,linkTermPending=false,closePending=false,closeTimer=null;
let terminalQueue=[],terminalQueueHead=0,terminalDrainScheduled=false,terminalIdleResolve=null,terminalPaintWaiters=[],logScrollPending=false;
// RC2: inexpensive counters; no telemetry packets are sent to the Tang.
const perf={rxBytes:0,txBytes:0,rxFrames:0,txFrames:0,queuePeak:0,paintCount:0,paintTotalMs:0,paintMaxMs:0,lagMaxMs:0};
let perfSample={at:0,rxBytes:0,txBytes:0,rxFrames:0,txFrames:0,paintCount:0};
let perfSummary='Waiting for traffic';
let terminalPaintTimer=null,terminalDirty=false,lastTerminalPaintMs=-Infinity;
let vectorPaintScheduled=false;
// The receiver persists the VECTOR scene regardless of the chosen view.
// Schedule a native-pixel repaint only when a completed scene is visible.
function scheduleVectorPaint(){
  if(selectedView!=='vector'||vectorPaintScheduled)return;
  vectorPaintScheduled=true;
  nextPaint(()=>{
    vectorPaintScheduled=false;
    if(selectedView==='vector')renderVideo('vector');
  });
}
const TERMINAL_MIN_PAINT_MS=80; // Video is sampled, not the LINK stream.
const singleRxByte=new Uint8Array(1); // Avoid one typed-array allocation for each UART byte.

const encoder=new TextEncoder();
const TRANSITIONS=FlowCore.ROUTES,entryBoundary=new FlowCore.Boundary();
let linkTarget='terminal',sessionOwner=null,entryTimer=null,entryPassive=false;
let peerClosing=false,pendingHandoff=false,closeFence=null,connectionEpoch=0,rxQueue=Promise.resolve();
let shellSuspended=false,eventServices=null;
let breakBusy=false,breakConfirmCount=0;
const BREAK_GUARD_MS=650,BREAK_CONFIRM_TIMEOUT_MS=1800;
const breakReturn=new BreakRecoveryCore.Detector();
const returnBoundary=new FlowCore.ReturnBoundary();
function forgetReturn(){shellSuspended=false;returnBoundary.reset()}
function cancelEntry(){
  if(entryTimer!==null){clearTimeout(entryTimer);entryTimer=null}
  linkTermPending=false;entryPassive=false;entryBoundary.cancel();
}
function entryBlocksInput(){return linkTermPending&&!entryPassive}
function armEntry(kinds,{passive=false}={}){
  cancelEntry();entryBoundary.arm(kinds,{oneLine:passive});linkTermPending=true;entryPassive=passive;
  if(passive)return;
  entryTimer=setTimeout(()=>{
    entryTimer=null;
    if(linkTermPending)log('ENTRY WAIT: no supported preamble or RAW prompt. Input remains locked; check target or disconnect and recover with BREAK/S2.');
  },8000);
}
function linkInputReady(){return mode==='link'&&!closePending&&!peerClosing&&!breakBusy}

// Physical INPUT and composed TEXT are separate protocol channels.
// Use KeyboardEvent.code for physical positions, independent of keyboard layout.
const HID={ArrowUp:0x52,ArrowDown:0x51,ArrowRight:0x4f,ArrowLeft:0x50,Delete:0x4c,Home:0x4a,End:0x4d,Backspace:0x2a,Enter:0x28,Escape:0x29,F9:0x29,Tab:0x2b,' ':0x2c};
const KEY_CODES={Enter:0x28,Escape:0x29,Backspace:0x2a,Tab:0x2b,Space:0x2c,
  Minus:0x2d,Equal:0x2e,BracketLeft:0x2f,BracketRight:0x30,Backslash:0x31,
  Semicolon:0x33,Quote:0x34,Backquote:0x35,Comma:0x36,Period:0x37,Slash:0x38,
  CapsLock:0x39,PrintScreen:0x46,ScrollLock:0x47,Pause:0x48,Insert:0x49,Home:0x4a,
  PageUp:0x4b,Delete:0x4c,End:0x4d,PageDown:0x4e,ArrowRight:0x4f,ArrowLeft:0x50,
  ArrowDown:0x51,ArrowUp:0x52,NumLock:0x53,NumpadDivide:0x54,NumpadMultiply:0x55,
  NumpadSubtract:0x56,NumpadAdd:0x57,NumpadEnter:0x58,Numpad0:0x62,NumpadDecimal:0x63,
  IntlBackslash:0x64,ContextMenu:0x65,NumpadEqual:0x67,
  ControlLeft:0xe0,ShiftLeft:0xe1,AltLeft:0xe2,MetaLeft:0xe3,
  ControlRight:0xe4,ShiftRight:0xe5,AltRight:0xe6,MetaRight:0xe7};
for(let i=0;i<26;i++)KEY_CODES['Key'+String.fromCharCode(65+i)]=4+i;
for(let i=1;i<=9;i++){KEY_CODES['Digit'+i]=0x1d+i;KEY_CODES['Numpad'+i]=0x58+i;}
KEY_CODES.Digit0=0x27;
for(let i=1;i<=24;i++)KEY_CODES['F'+i]=i<=12?0x39+i:0x68+i-13;
// F9 is an intentional keyboard alias: both F9 and Escape produce INPUT HID 0x29.
KEY_CODES.F9=HID.Escape;
Object.freeze(KEY_CODES);
const KEY_ACTIONS=new Set([0x28,0x29,0x2a,0x2b,0x49,0x4a,0x4b,0x4c,0x4d,0x4e,0x4f,0x50,0x51,0x52,0x58]);
const keyboardPressed=new Set(),keyboardPhysicalPressed=new Map();let keyboardEpoch=0;
// RC4: diagnostic counters measure events actually emitted, not just keypresses.
// No text contents are retained in diagnostics or in the session log.
const keyDiag={domDown:0,domUp:0,domText:0,domEscape:0,offSink:0,txDown:0,txUp:0,txReset:0,txText:0,txErrors:0,reclaims:0,probes:0};
function keyboardStatus(){
  const host=(document.activeElement?.id||'(none)'),selected=keySink?.id||'(none)';
  const armed=canFocusKeyboard(),inFocus=document.activeElement===keySink;
  return 'focus='+host+'/'+selected+(inFocus?' OK':' NOT-OWNED')+' | LINK='+mode+'/'+(sessionOwner||'-')+' | ready='+armed+
    ' | DOM down/up/text/esc='+keyDiag.domDown+'/'+keyDiag.domUp+'/'+keyDiag.domText+'/'+keyDiag.domEscape+
    ' | TX down/up/reset/text='+keyDiag.txDown+'/'+keyDiag.txUp+'/'+keyDiag.txReset+'/'+keyDiag.txText+
    ' | stray DOM='+keyDiag.offSink+' | pressed='+keyboardPressed.size+
    ' | recoveries='+keyDiag.reclaims+' | probes='+keyDiag.probes+' | TX errors='+keyDiag.txErrors;
}
function refreshKeyboardStatus(){const e=$('keyboardDiag');if(e)e.textContent=keyboardStatus()}

function keyUsage(e){return KEY_CODES[e.code]??HID[e.key];}
function releaseKeyboard(transmit=true){
  const hadKeys=keyboardPressed.size>0;keyboardPressed.clear();keyboardPhysicalPressed.clear();keyboardEpoch++;
  // The ALL_KEYS_UP fence must survive subsequent blur events. sendFrame itself
  // prevents it from crossing a LINK/transport boundary; no key-epoch predicate.
  if(transmit&&hadKeys&&linkInputReady()&&!uploadBusy)
    sendFrame(C.buildFrame(1,3)).catch(e=>log('KEY RESET ERROR '+e.message));
}
function sendPhysicalKey(op,usage){
  const epoch=keyboardEpoch;
  sendFrame(keyFrame(op,usage),()=>epoch===keyboardEpoch).catch(e=>log('KEY TX ERROR '+e.message));
}
const PASTE_FRAME_BYTES=96,PASTE_FRAME_GAP_MS=2,DATA_CHUNK_BYTES=160,DATA_CHUNK_GAP_MS=15;
const DATA_STATUS_NAME=['READY','COMPLETE','RESUME','REJECTED','BUSY','CRC_MISMATCH','UNKNOWN_TRANSFER','FAILED'];
// Keep the DOM log bounded: frame traces (especially DATA uploads) must never
// degrade keyboard latency over a long browser session. Drop oldest whole lines.
const LOG_MAX_CHARS=120000,LOG_KEEP_CHARS=90000;
let logPrunes=0;
function log(s){
  const e=$('log'),line='['+new Date().toISOString()+'] '+s+'\n';
  const node=e.firstChild&&e.firstChild.nodeType===3?e.firstChild:null;
  if(node&&typeof node.appendData==='function')node.appendData(line);
  else if(typeof document.createTextNode==='function'&&typeof e.appendChild==='function')e.appendChild(document.createTextNode(line));
  else e.textContent=(e.textContent||'')+line;
  const textNode=e.firstChild&&e.firstChild.nodeType===3?e.firstChild:null;
  const chars=textNode?textNode.length:(e.textContent||'').length;
  if(chars>LOG_MAX_CHARS){
    const all=textNode?textNode.data:e.textContent;
    const cutAt=all.indexOf('\n',chars-LOG_KEEP_CHARS);
    const remove=cutAt>=0?cutAt+1:chars-LOG_KEEP_CHARS;
    if(textNode&&typeof textNode.deleteData==='function')textNode.deleteData(0,remove);
    else e.textContent=all.slice(remove);
    logPrunes++;
  }
  if(!logScrollPending){logScrollPending=true;nextPaint(()=>{logScrollPending=false;e.scrollTop=e.scrollHeight})}
}
function traceFrames(){return !!$('traceFrames')?.checked}
function perfReport(){return 'RX '+perf.rxBytes+' B / '+perf.rxFrames+' frame; TX '+perf.txBytes+' B / '+perf.txFrames+' frame; queue '+pendingTerminalFrames()+'/'+perf.queuePeak+' peak; renders '+perf.paintCount+' max '+perf.paintMaxMs.toFixed(1)+' ms; event-loop lag peak '+perf.lagMaxMs.toFixed(0)+' ms'}
function resetPerf(){
  perf.rxBytes=perf.txBytes=perf.rxFrames=perf.txFrames=perf.queuePeak=perf.paintCount=perf.paintTotalMs=perf.paintMaxMs=perf.lagMaxMs=0;
  perfSample={at:nowMs(),rxBytes:0,txBytes:0,rxFrames:0,txFrames:0,paintCount:0};
  perfSummary='Counters reset';const el=$('perfInfo');if(el)el.textContent=perfSummary;
}
function samplePerf(){
  const t=nowMs(),sec=Math.max((t-perfSample.at)/1000,0.001),lag=Math.max(0,(t-perfSample.at)-1000);
  perf.lagMaxMs=Math.max(perf.lagMaxMs,lag);
  const fmt=n=>n.toFixed(1);
  perfSummary=`RX ${fmt((perf.rxBytes-perfSample.rxBytes)/sec/1024)} KiB/s, ${fmt((perf.rxFrames-perfSample.rxFrames)/sec)} frame/s | TX ${fmt((perf.txBytes-perfSample.txBytes)/sec/1024)} KiB/s, ${fmt((perf.txFrames-perfSample.txFrames)/sec)} frame/s | VIDEO queue ${pendingTerminalFrames()} (peak ${perf.queuePeak}) | paint ${fmt((perf.paintCount-perfSample.paintCount)/sec)}/s, max ${fmt(perf.paintMaxMs)} ms | lag peak ${Math.round(perf.lagMaxMs)} ms`;
  const el=$('perfInfo');if(el)el.textContent=perfSummary;
  perfSample={at:t,rxBytes:perf.rxBytes,txBytes:perf.txBytes,rxFrames:perf.rxFrames,txFrames:perf.txFrames,paintCount:perf.paintCount};
  refreshKeyboardStatus();
}
setInterval(samplePerf,1000);
function setTransfer(s){$('transfer').textContent=s}
function stat(){$('mode').textContent=mode.toUpperCase();$('owner').textContent=sessionOwner?sessionOwner.toUpperCase():(shellSuspended?'MODULE RAW':linkTermPending?'HANDOFF':'RAW');$('counts').textContent=`${rxFrames} / ${txFrames}`;$('sem').textContent=model.semanticErrors;$('unsup').textContent=model.unsupported;$('cursor').textContent=`${model.cursorRow},${model.cursorCol} ${model.cursorVisible?(mode==='link'||(terminalPreviewActive&&!serial?.ready())?'visible':'stored/inactive'):'hidden'}`;$('charset').textContent=`0x${model.activeCharset.toString(16).padStart(4,'0')} USER_BITMAP_8X8_256 + USER_BITMAP_8X16_256`;if(!uploadBusy)setTransfer(closePending?'waiting CLOSE_ACK':peerClosing?'sending CLOSE_ACK':linkTermPending?(entryPassive?'RAW / listening for module preamble':'waiting LINK preamble / RAW prompt'):'idle')}
function cellColor(v,def){return C.PALETTE[v==null?def:v]||C.PALETTE[def]}
// v0.6.10 RC2: EXPERIMENTAL TERMINAL presentation profiles; offline preview cursor fix.
// Consolas is used from the host OS; no font or glyph atlas is distributed.
// Each profile is rasterized directly at its target text size (no bitmap upscaling).
// Switching is permitted ONLY while disconnected, so CAPABILITIES stay coherent
// for the duration of each LINK session. Other endpoints remain 640x480.
const TERMINAL_FONT_FAMILY='Consolas, ui-monospace, monospace';
const TERMINAL_PROFILES=Object.freeze({
  '80x30-8x16':  Object.freeze({cols:80, rows:30,cellWidth:8, cellHeight:16,textPixels:14,glyphAlignX:'center',glyphAlignY:'center'}),
  '80x30-16x32':Object.freeze({cols:80, rows:30,cellWidth:16,cellHeight:32,textPixels:29,glyphAlignX:'center',glyphAlignY:'center'}),
  '80x30-24x48':Object.freeze({cols:80, rows:30,cellWidth:24,cellHeight:48,textPixels:43,glyphAlignX:'center',glyphAlignY:'center'}),
  '170x48-8x16':Object.freeze({cols:170,rows:48,cellWidth:8, cellHeight:16,textPixels:14,glyphAlignX:'center',glyphAlignY:'center'}),
  '170x48-11x22':Object.freeze({cols:170,rows:48,cellWidth:11,cellHeight:22,textPixels:20,glyphAlignX:'center',glyphAlignY:'center'}),
  '170x48-15x30':Object.freeze({cols:170,rows:48,cellWidth:15,cellHeight:30,textPixels:27,glyphAlignX:'center',glyphAlignY:'center'}),
  '170x48-22x44':Object.freeze({cols:170,rows:48,cellWidth:22,cellHeight:44,textPixels:40,glyphAlignX:'center',glyphAlignY:'center'})
});
// Visibility is a presentation decision, separate from the persistent
// TerminalModel cursor state. Inactive LINK sessions must never blink a cursor.
let terminalPreviewActive=false;
function shouldDrawTerminalCursor(){
  return model.cursorVisible && blink && (mode==='link' || (terminalPreviewActive && !serial?.ready()));
}
// v0.6.12 RC1: VECTOR native logical pixel surfaces, but wire coordinates
// stay normalized 0..65535.  CAPABILITIES stays four u16 fields, containing
// maxItems, exact reduced aspectX:aspectY, flags; NEVER pixel dimensions.
// Switching while disconnected preserves the normalized committed scene.
const VECTOR_PROFILES=Object.freeze({
  '640x480':Object.freeze({width:640,height:480}),
  '1280x720':Object.freeze({width:1280,height:720}),
  '1366x768':Object.freeze({width:1366,height:768}),
  '1920x1080':Object.freeze({width:1920,height:1080}),
  '2560x1440':Object.freeze({width:2560,height:1440}),
  '3840x2160':Object.freeze({width:3840,height:2160})
});
let selectedVectorProfile='640x480';
function vectorAspect(w,h){
  let a=w,b=h;
  while(b){const t=a%b;a=b;b=t}
  return [w/a,h/a];
}
function refreshVectorProfileLabel(){
  const p=VECTOR_PROFILES[selectedVectorProfile],aspect=vectorAspect(p.width,p.height);
  $('vectorProfileInfo').textContent=`Surface ${p.width}×${p.height} · CAPABILITIES aspect ${aspect[0]}:${aspect[1]} · 2048 items · u16 coordinates`;
  $('view').querySelector('[value="vector"]').textContent=`VECTOR ${p.width}×${p.height}`;
  $('vectorPane').querySelector('h2').textContent=`LINK VECTOR — ${p.width}×${p.height} · normalized coordinates (EP 0x05)`;
}
function changeVectorProfile(key){
  if(!VECTOR_PROFILES[key])throw Error('Unknown VECTOR profile');
  if(mode!=='console'||serial?.ready()||uploadBusy||breakBusy||linkTermPending||shellSuspended)
    throw Error('Choose VECTOR resolution while disconnected');
  if(key!==selectedVectorProfile){
    const p=VECTOR_PROFILES[key],aspect=vectorAspect(p.width,p.height);
    // Does not reset VECTOR receiver or its persistent committed scene.
    oecDevice.configureVector(aspect[0],aspect[1]);
    selectedVectorProfile=key;
    const cv=$('vectorCanvas');cv.width=p.width;cv.height=p.height;
  }
  refreshVectorProfileLabel();
  renderVideo('vector');
  updateDisplayScale();
  log('VECTOR PROFILE '+key+' · CAPABILITIES aspect '+oecDevice.vector.aspectX+':'+oecDevice.vector.aspectY+' · normalized u16 coordinates (RC1)');
}
// v0.6.11 RC1: native-size RASTER framebuffer profiles. No resampling is
// performed: GET_CAPABILITIES reports the actual logical pixel dimensions.
// Profile changes are allowed ONLY while disconnected (and reset RASTER only).
const RASTER_PROFILES=Object.freeze({
  '640x480':Object.freeze({width:640,height:480}),
  '1280x720':Object.freeze({width:1280,height:720}),
  '1366x768':Object.freeze({width:1366,height:768}),
  '1920x1080':Object.freeze({width:1920,height:1080}),
  '2560x1440':Object.freeze({width:2560,height:1440}),
  '3840x2160':Object.freeze({width:3840,height:2160})
});
let selectedRasterProfile='640x480';
function refreshRasterProfileLabel(){
  const p=RASTER_PROFILES[selectedRasterProfile];
  const mib=(p.width*p.height*4/1048576).toFixed(1);
  $('rasterProfileInfo').textContent=`CAPABILITIES ${p.width}×${p.height} pixel · framebuffer ${mib} MiB · RGB332/565/888`;
  $('view').querySelector('[value="raster"]').textContent=`RASTER ${p.width}×${p.height}`;
  $('rasterPane').querySelector('h2').textContent=`LINK RASTER — ${p.width}×${p.height} · native pixels (EP 0x06)`;
}
function changeRasterProfile(key){
  if(!RASTER_PROFILES[key])throw Error('Unknown RASTER profile');
  if(mode!=='console'||serial?.ready()||uploadBusy||breakBusy||linkTermPending||shellSuspended)
    throw Error('Choose RASTER resolution while disconnected');
  if(key!==selectedRasterProfile){
    const p=RASTER_PROFILES[key];
    oecDevice.configureRaster(p.width,p.height);
    selectedRasterProfile=key;
  }
  refreshRasterProfileLabel();
  renderVideo('raster');
  updateDisplayScale();
  log('RASTER PROFILE '+key+' · GET_CAPABILITIES '+oecDevice.raster.width+'x'+oecDevice.raster.height+' (RC1)');
}
let selectedTerminalProfile='80x30-8x16';
let TERM_PROFILE=TERMINAL_PROFILES[selectedTerminalProfile];
function activeConsolasFont(){
  // Keep 14 px for the original 80x30 / 8x16 profile to preserve the
  // v0.6.8 reference size (even on fallback-only test systems).
  if(selectedTerminalProfile==='80x30-8x16'){
    ctx.font='14px '+TERMINAL_FONT_FAMILY;
    return 14;
  }
  // Prefer original native size. If local font substitution makes it too wide,
  // reduce POINT SIZE rather than squashing the glyph through fillText(maxWidth).
  let px=TERM_PROFILE.textPixels;
  for(;px>=6;px--){
    ctx.font=px+'px '+TERMINAL_FONT_FAMILY;
    const width=ctx.measureText('W').width;
    if(width<=TERM_PROFILE.cellWidth-0.25)break;
  }
  return px;
}
function refreshTerminalProfileLabel(){
  const p=TERM_PROFILE;
  $('terminalPane').querySelector('h2').textContent=`LINK graphical terminal — ${p.cols}×${p.rows} / ${p.cellWidth}×${p.cellHeight} · Consolas native RC3`;
  $('terminalProfileInfo').textContent=`${p.cols*p.cellWidth} × ${p.rows*p.cellHeight} pixel · local Consolas font · CAPABILITIES ${p.cols}×${p.rows}`;
  $('view').querySelector('[value="terminal"]').textContent=`TERMINAL ${p.cols}×${p.rows}`;
}
function changeTerminalProfile(key){
  if(!TERMINAL_PROFILES[key])throw Error('Unknown terminal profile');
  if(mode!=='console'||serial?.ready()||uploadBusy||linkTermPending||shellSuspended)
    throw Error('Choose terminal profile before connecting');
  selectedTerminalProfile=key;TERM_PROFILE=TERMINAL_PROFILES[key];
  model=new C.TerminalModel(TERM_PROFILE.cols,TERM_PROFILE.rows);
  oecDevice.terminal=model;
  refreshTerminalProfileLabel();
  canvas.width=TERM_PROFILE.cols*TERM_PROFILE.cellWidth;
  canvas.height=TERM_PROFILE.rows*TERM_PROFILE.cellHeight;
  render();updateDisplayScale();
  log('TERMINAL PROFILE '+key+' · CAPABILITIES '+model.cols+'x'+model.rows+' (RC3)');
}
function render(){
  if(selectedView!=='terminal'){
    stat();
    if(selectedView==='vector'||selectedView==='raster')renderVideo(selectedView);
    return;
  }
  if(terminalPaintTimer!==null){clearTimeout(terminalPaintTimer);terminalPaintTimer=null}
  terminalDirty=false;
  const paintStart=nowMs();
  const {width:w,height:h}=TP.geometry(model.cols,model.rows,TERM_PROFILE);
  if(canvas.width!==w||canvas.height!==h){canvas.width=w;canvas.height=h;updateDisplayScale()}
  ctx.fillStyle=C.PALETTE[0];ctx.fillRect(0,0,w,h);
  ctx.textBaseline='top';
  ctx.textAlign='center';
  const glyphPx=activeConsolasFont();
  const topInset=Math.max(0,Math.floor((TERM_PROFILE.cellHeight-16)/16)+1);
  const cellWidth=TERM_PROFILE.cellWidth,cellHeight=TERM_PROFILE.cellHeight;
  for(let r=0;r<model.rows;r++)for(let c=0;c<model.cols;c++){
    const cell=model.cells[model.idx(r,c)],x=c*cellWidth,y=r*cellHeight;
    ctx.fillStyle=cellColor(cell.bg,0);ctx.fillRect(x,y,cellWidth,cellHeight);
    ctx.fillStyle=cellColor(cell.fg,7);
    if(cell.kind==='native'){
      // Original glyph coordinates stay native (currently 8x8), regardless
      // of cell height. Placement and clipping belong to presentation only.
      const id=cell.charset||1,format=model.charsets[id]||model.charsets[1];
      const bank=model.glyphBanks[id]||model.glyphBanks[1];
      TP.drawMonoBitmap(ctx,bank[cell.value],x,y,TERM_PROFILE,format);
    }else if(cell.kind==='utf8'){
      // Native raster at the profile's point size. Never horizontally squeeze
      // a glyph; clip unusually wide symbols to the logical terminal cell.
      const glyphWidth=ctx.measureText(cell.value).width;
      if(glyphWidth>cellWidth){
        ctx.save();ctx.beginPath();ctx.rect(x,y,cellWidth,cellHeight);ctx.clip();
        ctx.fillText(cell.value,x+cellWidth/2,y+topInset);ctx.restore();
      }else ctx.fillText(cell.value,x+cellWidth/2,y+topInset);
    }
  }
  if(shouldDrawTerminalCursor()){
    const x=model.cursorCol*cellWidth,y=model.cursorRow*cellHeight;
    ctx.strokeStyle='#ffffff';ctx.strokeRect(x+.5,y+.5,cellWidth-1,cellHeight-1);
  }
  const elapsed=nowMs()-paintStart;
  perf.paintCount++;perf.paintTotalMs+=elapsed;perf.paintMaxMs=Math.max(perf.paintMaxMs,elapsed);
  lastTerminalPaintMs=nowMs();
  stat();
}
function nowMs(){return typeof performance!=='undefined'&&typeof performance.now==='function'?performance.now():Date.now()}
function nextPaint(cb){if(typeof requestAnimationFrame==='function')return requestAnimationFrame(cb);return setTimeout(()=>cb(nowMs()),0)}
// Only video paint is rate-limited: all queued LINK frames are still applied.
function scheduleTerminalPaint(){
  terminalDirty=true;
  if(selectedView!=='terminal'||terminalPaintTimer!==null)return;
  terminalPaintTimer=setTimeout(()=>{
    terminalPaintTimer=null;
    if(terminalDirty&&selectedView==='terminal')render();
  },Math.max(0,TERMINAL_MIN_PAINT_MS-(nowMs()-lastTerminalPaintMs)));
}
// A queue cursor makes draining amortized O(1) instead of shifting the full
// array for every frame. No frames are dropped; ordering and repaint fences stay.
function pendingTerminalFrames(){return terminalQueue.length-terminalQueueHead}
function dequeueTerminalFrame(){
  if(!pendingTerminalFrames())return null;
  const f=terminalQueue[terminalQueueHead++];
  if(terminalQueueHead===terminalQueue.length){terminalQueue=[];terminalQueueHead=0}
  else if(terminalQueueHead>=1024&&terminalQueueHead*2>=terminalQueue.length){
    terminalQueue=terminalQueue.slice(terminalQueueHead);terminalQueueHead=0;
  }
  return f;
}
function beginTerminalDrain(){if(pendingTerminalFrames()===1&&!terminalIdleResolve)renderQueue=new Promise(r=>{terminalIdleResolve=r});scheduleTerminalDrain()}
function finishTerminalDrain(){if(pendingTerminalFrames())return;const r=terminalIdleResolve;terminalIdleResolve=null;if(r)r()}
function scheduleTerminalDrain(){if(terminalDrainScheduled||!pendingTerminalFrames())return;terminalDrainScheduled=true;nextPaint(drainTerminalQueue)}
function drainTerminalQueue(){terminalDrainScheduled=false;if(!pendingTerminalFrames()){finishTerminalDrain();for(const r of terminalPaintWaiters.splice(0))r();return}const start=nowMs();let n=0;do{const f=dequeueTerminalFrame();oecDevice.dispatch(f);n++}while(pendingTerminalFrames()&&n<64&&nowMs()-start<4);scheduleTerminalPaint();for(const r of terminalPaintWaiters.splice(0))setTimeout(r,0);if(pendingTerminalFrames())scheduleTerminalDrain();else finishTerminalDrain()}
function flushOutputQueue(){while(pendingTerminalFrames())oecDevice.dispatch(dequeueTerminalFrame());finishTerminalDrain();render();for(const r of terminalPaintWaiters.splice(0))r()}
function startOutputSession(){releaseKeyboard(false);fileService.reset();buildService?.reset();autoLoadGate?.cancel("LINK session reset");eventServices?.reset();flushOutputQueue();if(oecDevice.session.open)oecDevice.abortSession();oecDevice.openSession();parser.buf=[]}
function enqueueTerminalFrame(f){terminalQueue.push(f);perf.queuePeak=Math.max(perf.queuePeak,pendingTerminalFrames());beginTerminalDrain()}
function waitForTerminalPaint(){if(!pendingTerminalFrames())return Promise.resolve();return new Promise(r=>{terminalPaintWaiters.push(r);scheduleTerminalDrain()})}
function clearTerminalQueue(){terminalQueue.length=0;terminalQueueHead=0;for(const r of terminalPaintWaiters.splice(0))r();finishTerminalDrain()}
setInterval(()=>{blink=!blink;if(!pendingTerminalFrames()&&selectedView==='terminal')scheduleTerminalPaint()},450);
function resetLocal(){if(uploadBusy)throw new Error('wait for transfer completion before clearing the screen');terminalPreviewActive=false;flushOutputQueue();model=new C.TerminalModel(TERM_PROFILE.cols,TERM_PROFILE.rows);oecDevice.terminal=model;render();stat()} // Explicit LOCAL TERMINAL clear only.
function hex(b){return Array.from(b,x=>x.toString(16).padStart(2,'0')).join(' ')}
function frameLog(b){
  if(b[3]===7&&b[4]===5&&b.length>=12)return `PCM_DATA seq=${b[8]|b[9]<<8} samples=${b[6]-2}`;
  // The DATA integrity and retries are already checked by the transport and
  // reported by DATA/STATUS. A full hex dump per 160-byte chunk is unnecessary
  // for ordinary game uploads and creates large, costly DOM strings.
  if(b[3]===4&&b[4]===2&&b.length>=16){
    const p=b.subarray(8,b.length-2);
    if(p.length>=6)return `DATA_CHUNK id=${D.u16(p,0)} offset=${D.u32(p,2)} bytes=${p.length-6}`;
  }
  return hex(b);
}
function name(f){const e=f.endpoint,o=f.opcode;if(e===0&&o===1)return'SYSTEM/CLOSE';if(e===0&&o===2)return'SYSTEM/CLOSE_ACK';if(e===9)return o===1?'DISPLAY/SET':o===2?'DISPLAY/STATUS':`DISPLAY/0x${o.toString(16)}`;if(e===1)return`INPUT/0x${o.toString(16)}`;if(e===2&&o===1)return'TEXT/UTF8';if(e===4)return['RESERVED','DATA/BEGIN','DATA/CHUNK','DATA/COMMIT','DATA/ABORT','DATA/STATUS'][o]||`DATA/0x${o.toString(16)}`;if(e===3)return['RESERVED','WRITE_UTF8','SET_CURSOR','CURSOR_UP','CURSOR_DOWN','CURSOR_LEFT','CURSOR_RIGHT','CURSOR_VISIBLE','CLEAR_SCREEN','CLEAR_LINE','GET_CAPABILITIES','CAPABILITIES','SET_COLORS','SET_CHARSET','WRITE_NATIVE','DEFINE_GLYPHS'][o]||`TERMINAL/0x${o.toString(16)}`;if(e===5)return`VECTOR/0x${o.toString(16)}`;if(e===6)return`RASTER/0x${o.toString(16)}`;if(e===10)return 'FILE/'+(FileCore.OP.RESULT===o?'RESULT':Object.keys(FileCore.OP).find(k=>FileCore.OP[k]===o)||o);if(e===11)return 'BUILD/'+(o===128?'RESULT':o===129?'LOAD_RESULT':o===2?'QUEUE_LOAD':'COMPILE');if(e===8)return['RESERVED','TIMER/REQUEST','TIMER/CAPABILITIES','TIMER/ARM','TIMER/CANCEL','TIMER/CANCELALL','TIMER/STATUS'][o]||`TIMER/0x${o.toString(16)}`;return`EP${e}/OP${o}`}
function sleep(ms){return new Promise(r=>setTimeout(r,ms))}
function screenText(){const lines=[];for(let r=0;r<model.rows;r++){let s='';for(let c=0;c<model.cols;c++){const cell=model.cells[model.idx(r,c)];if(cell.kind==='utf8')s+=cell.value;else if(cell.kind==='blank')s+=' ';else s+='�'}lines.push(s.replace(/\s+$/,''))}while(lines.length&&!lines[lines.length-1])lines.pop();return lines.join('\n')+(lines.length?'\n':'')}
async function copyScreen(){const text=screenText();if(!text)throw new Error('terminal screen is empty');await navigator.clipboard.writeText(text);log(`COPIED SCREEN ${text.length} chars`)}
async function sendBytesNow(b){if(!serial||!serial.ready())throw new Error('serial not connected');const result=await serial.write(b);perf.txBytes+=b.length;return result}
function enqueueWire(fn){wireQueue=wireQueue.then(fn,fn);return wireQueue}
function sendConsoleBytes(b){if(mode!=='console'||breakBusy)return Promise.reject(new Error('RAW input unavailable during recovery or LINK'));const epoch=wireEpoch;return enqueueWire(()=>{if(epoch!==wireEpoch||mode!=='console'||breakBusy)throw new Error('console session changed or recovery in progress');return sendBytesNow(b)})}
function sendFrame(b,valid=()=>true){
  if(mode!=='link')return Promise.reject(new Error('LINK mode is not active'));
  if(breakBusy)return Promise.reject(new Error('hardware BREAK in progress'));
  // A new keystroke or command invalidates any previous LOAD decision.
  if((b[3]===1||b[3]===2)&&b[4]===1)devResult=null;
  const control=b[3]===0&&(b[4]===1||b[4]===2||b[4]===3),epoch=wireEpoch;
  if(!control&&!linkInputReady())return Promise.reject(new Error('LINK is closing; input is locked'));
  return enqueueWire(async()=>{
    if(!valid())return;
    if(epoch!==wireEpoch||mode!=='link'||breakBusy)throw new Error('LINK session changed or hardware BREAK active');
    if(!control&&!linkInputReady())throw new Error('LINK is closing; queued input cancelled');
    await sendBytesNow(b);txFrames++;perf.txFrames++;
    if(b[3]===1){if(b[4]===1)keyDiag.txDown++;else if(b[4]===2)keyDiag.txUp++;else if(b[4]===3)keyDiag.txReset++;}
    else if(b[3]===2&&b[4]===1)keyDiag.txText++;
    if(traceFrames())log('TX '+frameLog(b));
  });
}
// Fullscreen input lifecycle: no DOM reparenting. Browser focus can be lost
// when a live textarea is moved between a fullscreen subtree and the document.
// Keep separate, permanent sinks with identical handlers; only select the active one.
const fullscreenKeyboardSinks=new Map([
  [screenStage,$('fsKeySinkTerminal')],
  [$('vectorStage'),$('fsKeySinkVector')],
  [$('rasterStage'),$('fsKeySinkRaster')]
]);
let focusGeneration=0;
function activeKeyboardForFullscreen(){
  // The fullscreen root is stable across DISPLAY/SET transitions. Choose the
  // permanently mounted sink belonging to the *visible* surface, never move it.
  if(document.fullscreenElement===$('displayHost'))
    return fullscreenKeyboardSinks.get(displayStage(selectedView))||keySinkWindow;
  return fullscreenKeyboardSinks.get(document.fullscreenElement)||keySinkWindow;
}
function synchronizeKeyboardHost(){
  const next=activeKeyboardForFullscreen();
  if(keySink!==next){
    releaseKeyboard();
    keySink.value='';
    keySink=next;
    keySink.value='';
    composing=false; // An in-progress composition cannot survive a fullscreen focus switch.
  }
  return keySink;
}
function canFocusKeyboard(){return linkInputReady()&&!uploadBusy&&selectedView!=='raw';}
function focusKeyboard(){
  if(!canFocusKeyboard()||window.CePrMobile?.ownsFocus())return;
  synchronizeKeyboardHost();
  keySink.focus({preventScroll:true});
}
function recoverKeyboardAfterFullscreen(){
  const generation=++focusGeneration;
  const attempt=()=>{
    if(generation!==focusGeneration||!canFocusKeyboard())return;
    synchronizeKeyboardHost();
    // In particular do not focus an old/invisible sink after an Escape exit.
    if(document.hasFocus())keySink.focus({preventScroll:true});
  };
  attempt();
  // Some Chromium versions finish restoring focus *after* fullscreenchange.
  requestAnimationFrame(attempt);
  setTimeout(attempt,0);
}
function cancelLoadHandshake(reason){if(loadHandshake){const gate=loadHandshake;loadHandshake=null;gate.cancel(reason)}}
function rejectDataWaiters(reason){if(!activeData)return;for(const w of activeData.waiters.splice(0)){clearTimeout(w.timer);w.reject(new Error(reason))}activeData=null}
function transitionConsole(reason,{handoff=false,keepReturn=false}={}){
  bootGate?.cancel();shellGate?.cancel();bundledGate?.cancel();
  releaseKeyboard(false);
  breakBusy=false;breakReturn.reset();
  eventServices?.reset();fileService.reset();buildService?.reset();autoLoadGate?.cancel("LINK session reset");
  // Flush endpoint operations before dropping the old session. Their state survives.
  flushOutputQueue();
  if(closeTimer!==null){clearTimeout(closeTimer);closeTimer=null}
  if(!keepReturn)forgetReturn();else returnBoundary.reset();
  devShellGate?.cancel();devResult=null;
  cancelEntry();closePending=false;peerClosing=false;pendingHandoff=false;wireEpoch++;mode='console';
  terminalPreviewActive=false; // The logical cursor persists, but RAW does not display it.
  uploadBusy=false;sessionOwner=null;
  if(oecDevice.session.open)oecDevice.abortSession();parser.buf=[];
  cancelLoadHandshake('LINK session ended while waiting for SEND DATA');
  rejectDataWaiters('LINK session ended');keySink.value='';composing=false;keySink.blur();
  // A remote CLOSE from the shell is the OS's explicit handoff boundary.
  // Match complete module preambles only, until the following RAW prompt.
  if(handoff)armEntry(FlowCore.handoffKinds,{passive:true});
  // Remove a drawn cursor from the backing canvas only after the acknowledged
  // transition. Otherwise a snapshot could retain the previous white outline.
  if(selectedView==='terminal')render();
  chooseView('raw');stat();if(reason)log(reason);updateControls();
}
function receiveClose(){
  eventServices?.reset();fileService.reset();buildService?.reset();autoLoadGate?.cancel("LINK session reset");
  flushOutputQueue();
  const epoch=wireEpoch,handoff=sessionOwner==='shell',keepReturn=sessionOwner==='module'&&shellSuspended;
  if(closePending&&handoff)pendingHandoff=true;
  peerClosing=true;stat();updateControls();
  closeFence=sendFrame(C.buildFrame(0,2)).then(()=>{
    if(epoch!==wireEpoch)return;
    peerClosing=false;
    // Crossed CLOSE: our ACK ends the peer's request, but our own still needs ACK.
    if(closePending){stat();updateControls();return}
    transitionConsole('MODE -> CONSOLE (remote CLOSE acknowledged)',{handoff,keepReturn});
  }).catch(e=>{
    log('CLOSE_ACK WRITE FAILED: '+e.message+'; no RAW fallback. Reconnect and recover target.');
    throw e;
  });
}
function dataStatus(f){if(f.payload.length!==7)throw new Error('malformed DATA/STATUS');return{id:D.u16(f.payload,0),code:f.payload[2],next:D.u32(f.payload,3)}}
function handleDataStatus(f){let st;try{st=dataStatus(f)}catch(e){log('DATA STATUS ERROR '+e.message);return}const n=DATA_STATUS_NAME[st.code]||`0x${st.code.toString(16)}`;log(`DATA STATUS id=${st.id} ${n} next=${st.next}`);if(!activeData||st.id!==activeData.id)return;activeData.queue.push(st);for(let i=0;i<activeData.waiters.length;i++){const w=activeData.waiters[i];const k=activeData.queue.findIndex(x=>w.codes.has(x.code));if(k>=0){const x=activeData.queue.splice(k,1)[0];activeData.waiters.splice(i,1);clearTimeout(w.timer);w.resolve(x);i--}}}
function takeDataStatus(codes){if(!activeData)return null;const set=new Set(codes),i=activeData.queue.findIndex(x=>set.has(x.code));return i<0?null:activeData.queue.splice(i,1)[0]}
function waitDataStatus(codes,timeoutMs=8000){const now=takeDataStatus(codes);if(now)return Promise.resolve(now);if(!activeData)return Promise.reject(new Error('no active DATA transfer'));const set=new Set(codes);return new Promise((resolve,reject)=>{const w={codes:set,resolve,reject,timer:null};w.timer=setTimeout(()=>{const i=activeData?.waiters.indexOf(w)??-1;if(i>=0)activeData.waiters.splice(i,1);reject(new Error(`timeout waiting for DATA status ${[...set].map(x=>DATA_STATUS_NAME[x]||x).join('/')}`))},timeoutMs);activeData.waiters.push(w)})}
// CRM experimental isolated archive. No stable database fallback.
let archiveRestoreBusy=false;
document.getElementById('catalogTrustClock').checked=false;
const catalogClockTrusted=()=>document.getElementById('catalogTrustClock')?.checked===true;
const fileVolume=typeof indexedDB==='undefined'?null:new CePrFileDB.CePrUgnaFileV2();
const fileService=fileVolume?
  new FileCore.Service({database:fileVolume,search:CePrSearch,originalMetadata:args=>CePrCatalogMetadata.originalMetadata(args,{trusted:catalogClockTrusted()}),editMetadata:args=>CePrCatalogMetadata.editMetadata(args,{trusted:catalogClockTrusted()}),send:(result,valid)=>sendFrame(C.buildFrame(result.endpoint,result.opcode,result.payload),valid),trace:message=>log(message)}):
  {reset(){},renewRequestContext(){},handle(f){if(f.endpoint!==FileCore.EP)return false;
    const rid=f.payload.length>=2?FileCore.u16(f.payload,0):0;
    sendFrame(C.buildFrame(FileCore.EP,FileCore.OP.RESULT,[...FileCore.le16(rid),f.opcode,FileCore.STATUS.UNSUPPORTED])).catch(e=>log('FILE UNAVAILABLE '+e.message));return true;}};
// Only fresh Shell replies authorize actions. Screen text is for display only.
async function devShellReply(send){
  if(devShellGate||!linkInputReady()||sessionOwner!=='shell'||uploadBusy)throw Error('Shell unavailable.');
  const epoch=wireEpoch,lines=[];
  const gate=new CePrGuided.Gate('shell',{timeout:120000,onLine:line=>{
    if(lines.length<4096)lines.push(line);
    else gate.finish(Error('Shell reply too long.'));
  }});
  devShellGate=gate;
  try{
    await send();
    await gate.promise;
    if(epoch!==wireEpoch||!linkInputReady()||sessionOwner!=='shell')throw Error('Shell session changed.');
    return lines;
  }finally{gate.cancel();devShellGate=null}
}
async function loadDevModule(id,parsed){
  const lines=await devShellReply(()=>sendModuleParsed(parsed));
  const error=lines.find(l=>l.startsWith('ERR '));
  const conflict=error?.match(/^ERR NAME EXISTS: ([A-Z_][A-Z_0-9]{0,30})$/);
  if(conflict&&lines.includes('NOT LOADED')){
    devResult={id,name:conflict[1],parsed,epoch:wireEpoch};
    return;
  }
  const name=lines.find(l=>l.startsWith('LOADED '))?.match(/^LOADED ([A-Z_][A-Z_0-9]{0,30})$/)?.[1];
  if(name&&!error&&!lines.includes('NOT LOADED')){
    const commands=lines.filter(l=>l.startsWith('+ '+name+' ')).map(l=>l.slice(2));
    devResult={id,name,commands,epoch:wireEpoch};
  }
}
async function useResident(job){
  // The resident module can have a completely different command table.
  const lines=await devShellReply(()=>sendText('HELP\n'));
  const commands=lines.filter(l=>l.startsWith(job.name+' '));
  devResult={name:job.name,commands,epoch:wireEpoch};
}
async function sameModuleBytes(blob,bytes){
  if(blob.size!==bytes.length)return false;
  // Compare the entire immutable snapshot without allocating another module-sized buffer.
  const chunkSize=64*1024;
  for(let offset=0;offset<bytes.length;offset+=chunkSize){
    const chunk=new Uint8Array(await blob.slice(offset,offset+chunkSize).arrayBuffer());
    for(let i=0;i<chunk.length;i++)if(chunk[i]!==bytes[offset+i])return false;
  }
  return true;
}
async function replaceResident(job){
  // Verify the exact archive entry before touching the resident module.
  const [snapshot,type]=await Promise.all([fileVolume.fileSnapshot(job.id),fileVolume.getMetadata(job.id,'content.type')]);
  if(type!=='application/x-cepr-'+job.parsed.format.toLowerCase()||
     !await sameModuleBytes(snapshot.blob,job.parsed.bytes))throw Error('Archive entry changed. Select the module again.');
  if(job!==devResult||job.epoch!==wireEpoch)throw Error('Shell changed. Select the module again.');
  const reply=await devShellReply(()=>sendText('UNLOAD '+job.name+'\n'));
  if(!reply.includes('UNLOADED '+job.name)||reply.some(l=>l.startsWith('ERR ')))throw Error('UNLOAD was not confirmed. No new LOAD sent.');
  if(job.epoch!==wireEpoch)throw Error('Session changed after UNLOAD.');
  await loadDevModule(job.id,job.parsed);
}
const autoLoadGate=new AutoLoadCore.Gate({
  start:async(id,parsed)=>{
    if(!linkInputReady()||uploadBusy)throw new Error('Shell or DATA channel unavailable');
    log(`AUTOLOAD starting Shell loader for resource ${id}`);
    await loadDevModule(id,parsed);
    log(`AUTOLOAD Shell reply received for resource ${id}`);
  },
  onCancel:reason=>log('AUTOLOAD cancelled: '+reason),
  onError:error=>log('AUTOLOAD ERROR: '+error.message)
});
const buildService=new BuildCore.Service({contentDates:()=>CePrCatalogMetadata.generatedDates(catalogClockTrusted()),queueLoad:(id,bytes,mime)=>{
  if(!linkInputReady()||uploadBusy)throw new Error('LINK Shell/DATA channel unavailable');
  // Parse once, then retain these exact bytes through the Shell reply and any retry.
  let parsed;
  try{
    parsed=M.fromBinary(bytes);
    if(mime!=='application/x-cepr-'+parsed.format.toLowerCase())throw Error('Module type does not match the binary.');
  }catch(e){e.code='INVALID_BINARY';throw e;}
  autoLoadGate.arm(id,parsed);
},database:fileVolume,compiler:typeof CeprEditorCore!=='undefined'?CeprEditorCore:null,send:(reply,valid)=>sendFrame(C.buildFrame(reply.endpoint,reply.opcode,reply.payload),valid),trace:message=>{log(message);updateControls()}});
window.fileVolume=fileVolume;
log('BUILD 0.4.0 ready (DEV 0.11.0)');
if(fileVolume)log('FILE CRM protocol 3 ready (isolated archive)');
const parser=new C.FrameParser(f=>{rxFrames++;perf.rxFrames++;if(traceFrames())log(`RX ${name(f)}  ${frameLog(f.raw)}`);
  if(f.endpoint===0&&f.opcode===2&&f.payload.length===0){
    if(closePending)transitionConsole('MODE -> CONSOLE (CLOSE_ACK)',{handoff:pendingHandoff,keepReturn:sessionOwner==='module'&&shellSuspended});
    else log('IGNORED unsolicited CLOSE_ACK; LINK retained');
    return;
  }
  if(loadHandshake)loadHandshake.observe(f); // RX fence: independent of the display repaint queue.
  autoLoadGate.observe(f);
  shellGate?.frame(f);bundledGate?.frame(f);devShellGate?.frame(f);
  if(f.endpoint===4&&f.opcode===5){handleDataStatus(f);return}
  if(f.endpoint===0&&f.opcode===1){
    if(f.payload.length===0)receiveClose();
    else {const res=model.handle(f.endpoint,f.opcode,f.payload);if(res.response)sendFrame(res.response).catch(e=>log('TX ERROR '+e.message))}
    return;
  }
  if(f.endpoint===DisplayCore.ENDPOINT){
    // Explicit presentation control is ordered after earlier terminal/vector/
    // raster updates, but never inferred from their contents. No OS changes.
    flushOutputQueue();
    const request=DisplayCore.process(f);
    if(request.accepted){
      chooseView(request.view);
      log('DISPLAY SELECT '+request.view.toUpperCase()+' (CePr command)');
    }else log('DISPLAY REJECT '+request.reason);
    if(request.response)sendFrame(request.response).catch(e=>log('DISPLAY STATUS TX ERROR '+e.message));
    return;
  }
  if(fileService.handle(f))return;
  if(buildService.handle(f))return;
  if(eventServices?.handle(f))return;
  if(f.endpoint===3||f.endpoint===5||f.endpoint===6){
    // Capability queries must not overtake earlier display updates.
    if((f.endpoint===3&&f.opcode===10)||(f.endpoint===5&&f.opcode===V.V_GET_CAPABILITIES)||(f.endpoint===6&&(f.opcode===R.R_GET_CAP||f.opcode===R.R_GET_CAP_V01))){flushOutputQueue();oecDevice.dispatch(f);stat();return}
    enqueueTerminalFrame(f);
  }
},why=>log('FRAME REJECT '+why));
function handleSerial(value,connection=connectionEpoch){
  const bytes=Uint8Array.from(value);perf.rxBytes+=bytes.length;
  const task=rxQueue.then(()=>consumeSerial(bytes,connection));
  rxQueue=task.catch(()=>{});return task;
}
async function consumeSerial(value,connection){
  let rawStart=-1;
  const flushRaw=end=>{
    if(rawStart<0)return;
    const raw=value.subarray(rawStart,end);rawStart=-1;
    if(!raw.length)return;
    RawConsole.append(raw);bootGate?.observe(raw);if(uploader)uploader.observe(raw);
  };
  for(let i=0;i<value.length;i++){
    if(connection!==connectionEpoch)return; // Stale bytes from a released transport.
    const b=value[i];
    if(mode==='console'){
      if(rawStart<0)rawStart=i;
      // After reconnect the browser cannot know whether the Tang is still in LINK.
      // Manual BREAK recovery must therefore recognize the *OS-confirmed* RAW
      // boundary even though the local UI currently thinks it is in CONSOLE.
      if(breakBusy&&breakReturn.push(b)){
        flushRaw(i+1);breakConfirmCount++;
        transitionConsole('HARDWARE BREAK CONFIRMED: Tang now RAW; LINK state recovered');
        continue;
      }
      const returned=shellSuspended?returnBoundary.push(b):null;
      if(returned==='break'){forgetReturn();cancelEntry();stat();updateControls();log('BREAK: suspended shell discarded')}
      let event=linkTermPending?entryBoundary.push(b):null;
      if(returned==='resume')event={type:'entry',kind:'terminal',resume:true};
      if(event?.type==='suspend'){
        shellSuspended=true;returnBoundary.reset();
        armEntry(FlowCore.moduleKinds,{passive:true});stat();updateControls();
        log('OS SUSPEND: module owns RAW; awaiting explicit OS return boundary');
      }
      if(event?.type==='prompt'||event?.type==='raw'){
        cancelEntry();stat();updateControls();log(event.type==='prompt'?'RAW prompt: no pending LINK entry':'RAW module stream: no LINK preamble');
      }else if(event?.type==='entry'){
        flushRaw(i+1);cancelEntry();linkTarget=event.kind;
        if(event.resume)forgetReturn();
        sessionOwner=TRANSITIONS[linkTarget].owner;wireEpoch++;mode='link';
        startOutputSession();log('MODE -> LINK ('+(event.resume?'OS RESUME':TRANSITIONS[linkTarget].cmd)+' boundary)');
        chooseView(TRANSITIONS[linkTarget].view);stat();updateControls();
        if(TRANSITIONS[linkTarget].view==='terminal')setTimeout(focusKeyboard,0);
      }
    }else{
      flushRaw(i);
      // OS BREAK unconditionally resets LINK ownership and emits an unframed
      // '\nBREAK\n> ' prompt. Detect that exact RAW return boundary instead of
      // feeding the new raw bytes forever to the LINK frame parser.
      if(breakReturn.push(b)){
        breakConfirmCount++;
        transitionConsole('HARDWARE BREAK CONFIRMED: OS now RAW; LINK parser released');
        RawConsole.append(encoder.encode('\nBREAK\n> '));
        continue;
      }
      singleRxByte[0]=b;parser.push(singleRxByte);
      // The next byte may already be the RAW preamble. ACK write is a real
      // ordering fence, not a timer, including CLOSE+RAW in a single RX chunk.
      if(closeFence){const fence=closeFence;try{await fence}finally{if(closeFence===fence)closeFence=null}}
    }
    // RX processing is independent of paint cadence. Awaiting a complete
    // terminal repaint here stalls Web Serial's awaited read loop and can
    // cause UART buffering pressure during high-rate character streams.
    // Display operations remain ordered in terminalQueue; capability and
    // CLOSE boundaries use flushOutputQueue() as explicit ordering fences.
  }
  flushRaw(value.length);
}
async function connect(){
 if(archiveRestoreBusy)throw Error('Archive restore in progress');
 if(connecting||disconnecting||serial?.ready())throw Error('Connection already active or starting');
 connecting=true;updateControls();
 try{
  if(serial?.port)await releaseCom(false);
  parser.buf=[];RawConsole.clear();const connection=++connectionEpoch;const transport=$('transport').value;
  const session=new SR.Session({onBytes:b=>handleSerial(b,connection),onReadError:e=>log('READ ERROR '+e.message),onDown:e=>{if(connection!==connectionEpoch)return;connectionEpoch++;if(uploader)uploader.abort(e);transitionConsole('SERIAL DOWN '+e.message);$('serialState').textContent='Connection lost — saved resources remain local; reconnect to recover.'},onDeviceDisconnect:()=>{if(connection!==connectionEpoch)return;connectionEpoch++;if(uploader)uploader.abort(Error('device disconnected'));$('serialState').textContent='Device disconnected.';transitionConsole('DEVICE DISCONNECTED')}});
  serial=session;try{await session.connect({transport,baudRate:115200});if(connection!==connectionEpoch||!session.ready())throw Error('Connection lost during startup');}catch(e){await session.release();if(serial===session)serial=null;throw e;}
  $('serialState').textContent=transport==='tcp'?'Connected TCP via localhost bridge':transport==='virtual'?'Connected CePrUgna Virtual in browser':'Connected UART 115200 8N1';terminalPreviewActive=false;if(selectedView==='terminal')render();log('CONNECTED '+transport.toUpperCase());
 }finally{connecting=false;updateControls();}
}
async function releaseCom(announce=true){
 if(uploadBusy||disconnecting)throw Error('Transfer or release in progress');
 if(!serial?.port){$('serialState').textContent='COM already released.';return;}
 disconnecting=true;updateControls();const session=serial;connectionEpoch++;
 try{await session.release();}finally{if(serial===session)serial=null;transitionConsole();disconnecting=false;updateControls();$('serialState').textContent='Disconnected — saved resources remain local.';if(announce)log('CONNECTION RELEASED');}
}
// A LAB command in the shell uses its existing TEXT channel. The OS/module
// header selects managed endpoints or the legacy STREAM compatibility path.
async function runLab(kind){
  if(mode==='console')return enterLink(kind);
  if(!linkInputReady()||sessionOwner!=='shell'||uploadBusy)throw new Error('LINK shell unavailable');
  const t=TRANSITIONS[kind];
  if(!t||!['vector','raster','termlab'].includes(kind))throw new Error('unknown LAB');
  await sendText(t.cmd+'\n');
  if(mode==='link'&&sessionOwner==='shell'){chooseView(t.view);focusKeyboard()}
  log('SHELL TX: '+t.cmd);
}
async function enterLink(kind='terminal'){if(breakBusy)throw new Error('hardware recovery in progress');if(uploadBusy)throw new Error('OS upload in progress');if(!serial||!serial.ready())throw new Error('connect first');if(mode!=='console')throw new Error('already in LINK mode');if(shellSuspended)throw new Error('module owns RAW; wait for its return or recover target');if(entryBlocksInput())throw new Error('LINK transition request already pending');const t=TRANSITIONS[kind];if(!t)throw new Error('unknown LINK target');
  // A session transition must NEVER erase output device state.
  rxFrames=txFrames=0;linkTarget=kind;armEntry([kind]);stat();updateControls();
  try{await sendConsoleBytes(encoder.encode(t.cmd+'\r'));log('CONSOLE TX: '+t.cmd+'; await '+JSON.stringify(t.marker))}catch(e){cancelEntry();updateControls();throw e}}
async function closeLink(){
  if(mode!=='link')throw new Error('LINK mode is not active');
  if(peerClosing)throw new Error('peer CLOSE acknowledgement in progress');
  if(uploadBusy)throw new Error('cannot CLOSE while DATA transfer is active');
  if(closePending)throw new Error('CLOSE already sent; waiting for CLOSE_ACK');
  eventServices?.reset();
  closePending=true;stat();updateControls();
  try{await sendFrame(C.buildFrame(0,1))}
  catch(e){stat();updateControls();log('CLOSE WRITE FAILED; input remains locked. Disconnect and recover target.');throw e}
  // NEVER assume a sent CLOSE means the OS has left LINK; wait for its ACK.
  if(mode!=='link'||!closePending)return;
  log('SYSTEM/CLOSE sent; waiting for CLOSE_ACK');
  closeTimer=setTimeout(()=>{
    closeTimer=null;
    if(mode==='link'&&closePending){
      stat();updateControls();
      log('CLOSE TIMEOUT: no CLOSE_ACK after 4s. LINK and input lock retained; a late ACK is still accepted. Check target or disconnect and recover with BREAK/S2.');
    }
  },4000);
}
function utf8Chunks(text,max=255){const out=[];let cur=[];for(const ch of Array.from(text)){const b=Array.from(encoder.encode(ch));if(b.length>max)throw new Error('UTF-8 scalar exceeds payload limit');if(cur.length&&cur.length+b.length>max){out.push(Uint8Array.from(cur));cur=[]}cur.push(...b)}if(cur.length)out.push(Uint8Array.from(cur));return out}
function sendText(text,max=255,gap=0){if(!text)return Promise.resolve();if(!linkInputReady())return Promise.reject(new Error('LINK input unavailable'));let p=Promise.resolve();for(const b of utf8Chunks(text,max))p=p.then(()=>sendFrame(C.buildFrame(2,1,b))).then(()=>gap?sleep(gap):undefined);return p}
function keyFrame(op,usage){return C.buildFrame(1,op,[usage&255,(usage>>8)&255])}
function sendKeyTap(usage){return Promise.all([sendFrame(keyFrame(1,usage)),sendFrame(keyFrame(2,usage))]);}
function nextTransferId(){transferSeq=(transferSeq%0xffff)+1;return transferSeq}
function validResumeOffset(off,total){if(!Number.isInteger(off)||off<0||off>total)throw new Error('invalid DATA RESUME offset');return off}
async function sendDataObject({bytes,crc32},transferId){
  activeData={id:transferId,queue:[],waiters:[]};
  const terminalCodes=[D.ST.REJECTED,D.ST.BUSY,D.ST.CRC_MISMATCH,D.ST.UNKNOWN_TRANSFER,D.ST.FAILED];
  await sendFrame(M.beginFrame(transferId,bytes.length));
  let st=await waitDataStatus([D.ST.READY,...terminalCodes],7000);if(st.code!==D.ST.READY)throw new Error(`DATA BEGIN ${DATA_STATUS_NAME[st.code]||st.code}`);
  let off=0,restarts=0;
  while(true){
    while(off<bytes.length){
      const asyncStatus=takeDataStatus([D.ST.RESUME,...terminalCodes]);
      if(asyncStatus){if(asyncStatus.code!==D.ST.RESUME)throw new Error(`DATA ${DATA_STATUS_NAME[asyncStatus.code]||asyncStatus.code}`);off=validResumeOffset(asyncStatus.next,bytes.length);if(++restarts>16)throw new Error('too many DATA RESUME requests');log(`DATA RESUME -> ${off}`);continue}
      const part=bytes.slice(off,Math.min(bytes.length,off+DATA_CHUNK_BYTES));
      await sendFrame(M.chunkFrame(transferId,off,part));off+=part.length;setTransfer(`DATA ${off}/${bytes.length} B`);await sleep(Math.ceil((part.length+16)*10*1000/115200)+DATA_CHUNK_GAP_MS);
    }
    const late=takeDataStatus([D.ST.RESUME,...terminalCodes]);
    if(late){if(late.code!==D.ST.RESUME)throw new Error(`DATA ${DATA_STATUS_NAME[late.code]||late.code}`);off=validResumeOffset(late.next,bytes.length);if(++restarts>16)throw new Error('too many DATA RESUME requests');continue}
    await sendFrame(M.commitFrame(transferId,crc32));
    st=await waitDataStatus([D.ST.COMPLETE,D.ST.RESUME,...terminalCodes],60000);
    if(st.code===D.ST.COMPLETE){if(st.next!==bytes.length)throw new Error(`DATA COMPLETE next=${st.next}, expected=${bytes.length}`);return st}
    if(st.code===D.ST.RESUME){off=validResumeOffset(st.next,bytes.length);if(++restarts>16)throw new Error('too many DATA RESUME requests');continue}
    throw new Error(`DATA COMMIT ${DATA_STATUS_NAME[st.code]||st.code}`);
  }
}
async function sendModulePaste(text){
  const parsed=M.parse(text);
  if(!parsed)throw new Error('clipboard does not start with a CePrUgna LOAD PASTE header');
  return sendModuleParsed(parsed);
}
async function sendModuleBytes(bytes){return sendModuleParsed(M.fromBinary(bytes));}
async function sendModuleParsed(p){
  if(!linkInputReady())throw new Error('LINK input unavailable');
  if(uploadBusy)throw new Error('another transfer is active');
  releaseKeyboard();uploadBusy=true;updateControls();
  const id=nextTransferId(),gate=new LH.Gate();
  loadHandshake=gate; // Arm *before* sending LOAD: the OS can answer before sendText resolves.
  setTransfer(`WAIT SEND DATA (${p.declared} B)`);
  log(`MODULE PASTE validated: ${p.declared} bytes SUM16 0x${p.expected.toString(16).toUpperCase().padStart(4,'0')} CRC32 ${D.hex32(p.crc32)} id=${id}`);
  try{
    await sendText(p.command+'\n',PASTE_FRAME_BYTES,PASTE_FRAME_GAP_MS);
    await gate.wait(8500);
    if(loadHandshake!==gate||!linkInputReady())throw new Error('LINK session changed before DATA/BEGIN');
    loadHandshake=null;
    log(`LOAD HANDSHAKE SEND DATA confirmed id=${id}; beginning DATA transfer`);
    setTransfer(`DATA 0/${p.declared} B`);
    await sendDataObject(p,id);
    // No FILE cache exists: request IDs are local to each module; all existing
    // FILE handles remain valid across module loads. LINK reset closes them.
    setTransfer('complete');
    log(`MODULE DATA COMPLETE id=${id} ${p.declared} bytes — Shell will perform module validation`);
  }catch(e){
    setTransfer('failed');
    // A missing SEND DATA is not permission to send BEGIN or ABORT: the OS
    // may still be in its command parser. Abort only a transfer that began.
    if(mode==='link'&&activeData?.id===id){try{await sendFrame(M.abortFrame(id))}catch{}}
    if(/SEND DATA/.test(e.message))log('LOAD HANDSHAKE FAILED: '+e.message);
    throw e;
  }finally{
    if(loadHandshake===gate)loadHandshake=null;
    gate.cancel('LOAD attempt ended');
    rejectDataWaiters('transfer finished');uploadBusy=false;updateControls();focusKeyboard();
  }
}
async function handlePastedText(text){if(!linkInputReady())throw new Error('LINK input unavailable');if(uploadBusy)throw new Error('another transfer is active');let modulePaste=null;try{modulePaste=M.parse(text)}catch(e){throw e}if(modulePaste)return sendModulePaste(text);const normalized=String(text??'').replace(/\r\n?/g,'\n').replace(/\r/g,'\n');if(!normalized)return;const line=normalized.replace(/\n$/,'');if(line.includes('\n')||encoder.encode(line).length>79)throw new Error('Plain text paste supports one line up to 79 UTF-8 bytes; complete module PASTE files use DATA');releaseKeyboard();uploadBusy=true;updateControls();setTransfer(`text ${normalized.length} chars`);try{await sendText(normalized,PASTE_FRAME_BYTES,PASTE_FRAME_GAP_MS);log(`TEXT PASTE TX ${normalized.length} chars`)}finally{uploadBusy=false;stat();updateControls();focusKeyboard()}}
function attachKeyboardEvents(sink){
  sink.addEventListener('keydown',e=>{
    if(sink!==keySink)return;
    keyDiag.domDown++;if(e.key==='Escape'||e.code==='F9')keyDiag.domEscape++;
    if(!linkInputReady()||uploadBusy){e.preventDefault();return;}
    if(composing||e.isComposing||e.key==='Process')return;
    const usage=keyUsage(e);if(usage==null)return;
    if(KEY_ACTIONS.has(usage)&&!e.isComposing&&!composing)e.preventDefault();
    const physical=e.code||e.key;
    if(e.repeat||keyboardPhysicalPressed.has(physical))return;
    keyboardPhysicalPressed.set(physical,usage);
    if(keyboardPressed.has(usage))return; // Another physical alias is already down.
    keyboardPressed.add(usage);sendPhysicalKey(1,usage);
  });
  sink.addEventListener('keyup',e=>{
    if(sink!==keySink)return;keyDiag.domUp++;
    const physical=e.code||e.key;
    const usage=keyboardPhysicalPressed.get(physical);if(usage==null)return;
    keyboardPhysicalPressed.delete(physical);
    if([...keyboardPhysicalPressed.values()].includes(usage))return; // Another alias remains held.
    if(!keyboardPressed.delete(usage))return;
    if(linkInputReady()&&!uploadBusy)sendPhysicalKey(2,usage);
  });
  sink.addEventListener('compositionstart',()=>{if(sink!==keySink)return;releaseKeyboard();composing=true});
  sink.addEventListener('compositionend',()=>{if(sink!==keySink)return;composing=false;flushText()});
  sink.addEventListener('input',()=>{if(sink===keySink){keyDiag.domText++;flushText()}});
  sink.addEventListener('paste',e=>{
    if(sink!==keySink||mode!=='link')return;
    if(!linkInputReady()||uploadBusy){e.preventDefault();return}
    const text=e.clipboardData?.getData('text/plain');if(text==null)return;
    e.preventDefault();keySink.value='';
    handlePastedText(text).catch(err=>{uploadBusy=false;setTransfer('failed');log('PASTE ERROR '+err.message);focusKeyboard()});
  });
  sink.addEventListener('copy',e=>{
    if(sink!==keySink)return;
    const text=screenText();if(!text)return;
    e.clipboardData?.setData('text/plain',text);e.preventDefault();log(`COPIED SCREEN ${text.length} chars`);
  });
  sink.addEventListener('blur',()=>{if(sink===keySink)releaseKeyboard()});
}
function flushText(){if(composing||!linkInputReady()||uploadBusy)return;const text=keySink.value;if(!text)return;keySink.value='';sendText(text).catch(e=>log('TEXT TX ERROR '+e.message))}
for(const sink of [keySinkWindow,...fullscreenKeyboardSinks.values()])attachKeyboardEvents(sink);
// Observe *only*: never synthesize text or steal keystrokes from page controls.
document.addEventListener('keydown',e=>{
  if(mode==='link'&&selectedView==='terminal'&&canFocusKeyboard()&&e.target!==keySink&&
     !e.target?.closest?.('button,input,textarea,select,[contenteditable]'))keyDiag.offSink++;
},true);

screenStage.addEventListener('click',focusKeyboard);
async function toggleFullscreen(){
  try{
    if(document.fullscreenElement)await document.exitFullscreen();
    else await $('displayHost').requestFullscreen();
    if(selectedView!=='raw')recoverKeyboardAfterFullscreen();
  }catch(e){log('FULLSCREEN ERROR '+e.message)}
}
async function pasteClipboard(){if(!navigator.clipboard?.readText)throw new Error('Clipboard read unavailable; click terminal and use Ctrl+V');const text=await navigator.clipboard.readText();await handlePastedText(text)}
async function loadPasteFile(file){
  if(!file)throw new Error('no module file selected');
  if(/\.bin$/i.test(file.name))return sendModuleBytes(new Uint8Array(await file.arrayBuffer()));
  return handlePastedText(await file.text());
}
document.addEventListener('fullscreenchange',()=>{$('fullscreen').textContent=document.fullscreenElement?'EXIT FULLSCREEN':'FULLSCREEN';synchronizeKeyboardHost();updateDisplayScale();recoverKeyboardAfterFullscreen();if(!pendingTerminalFrames())render()});screenStage.ondblclick=toggleFullscreen;$('vectorStage').ondblclick=toggleFullscreen;$('rasterStage').ondblclick=toggleFullscreen;
window.addEventListener('focus',()=>{if(canFocusKeyboard())recoverKeyboardAfterFullscreen()});
for(const stage of fullscreenKeyboardSinks.keys())stage.addEventListener('click',()=>{if(canFocusKeyboard())focusKeyboard()});
// Hardware BREAK is not an INPUT/Escape LINK frame. The FPGA expects a
// transport-level sequence of raw 0x1B bytes preceded/followed by >=500ms
// RX silence. Never force RAW mode just because we *sent* the gesture:
// only the OS's unframed BREAK prompt proves that it took effect.
async function sendHardwareBreak(){
  if(!serial?.ready()||breakBusy||uploadBusy){
    log('HARDWARE BREAK unavailable: requires a connected transport with no active upload or recovery');return;
  }
  // Deliberate, explicit recovery: may interrupt running code on the Tang.
  // Also available in CONSOLE, whose local state is untrustworthy after a
  // browser tab closes without SYSTEM/CLOSE / CLOSE_ACK. No automatic BREAK.
  const startingMode=mode;
  breakBusy=true;
  releaseKeyboard(false);
  eventServices?.reset();fileService.reset();buildService?.reset();autoLoadGate?.cancel("LINK session reset");
  updateControls();stat();
  const epoch=wireEpoch,connection=connectionEpoch,startingConfirmations=breakConfirmCount;
  breakReturn.reset();
  log('HARDWARE BREAK requested from '+startingMode.toUpperCase()+': draining writes, 650ms quiet, 3 RAW ESC, 650ms quiet; awaiting OS BREAK prompt');
  try{
    // Queued frames are invalidated by breakBusy; no producer can add frames.
    await wireQueue.catch(()=>{});
    if(epoch!==wireEpoch||connection!==connectionEpoch||!serial?.ready())throw Error('connection changed before BREAK');
    await sleep(BREAK_GUARD_MS);
    if(epoch!==wireEpoch||connection!==connectionEpoch||mode!==startingMode||!serial?.ready())throw Error('session changed during BREAK leading guard');
    // Explicit RAW hardware gesture while LINK owns the connection.
    await sendBytesNow(Uint8Array.of(0x1B,0x1B,0x1B));
    await sleep(BREAK_GUARD_MS);
    const until=Date.now()+BREAK_CONFIRM_TIMEOUT_MS;
    while(connection===connectionEpoch&&serial?.ready()&&breakConfirmCount===startingConfirmations&&Date.now()<until)await sleep(35);
    if(breakConfirmCount>startingConfirmations&&mode==='console'){
      log('HARDWARE BREAK successful: RAW prompt verified; ENTER LINK SHELL may now be used');
    }else{
      log('HARDWARE BREAK NOT CONFIRMED: no OS BREAK/RAW prompt; target state is unknown. Do not assume LINK is closed. SAVE LOG and check Tang/S2.');
    }
  }catch(e){log('HARDWARE BREAK ERROR '+e.message)}
  finally{breakBusy=false;breakReturn.reset();stat();updateControls();if(mode==='link')recoverKeyboardAfterFullscreen()}
}
$('hardwareBreak').onclick=()=>sendHardwareBreak().catch(e=>log('HARDWARE BREAK ERROR '+e.message));
// Three deliberate, *distinct* Escape presses in a short window request a
// hardware BREAK, preserving the historical gesture through the LINK client.
// The first two presses continue to be ordinary INPUT events; the third is
// consumed by the client and initiates the guarded raw transport sequence.
// F9 shares the INPUT HID code with Escape, but is excluded from the
// triple-physical-Escape hardware BREAK gesture.
// Browsers can swallow Escape while leaving fullscreen: F9 continues to
// deliver ordinary INPUT/Escape without triggering the browser's exit.
let escGestureCount=0,escGestureLastMs=0;
document.addEventListener('keydown',e=>{
  if(e.key!=='Escape'){
    if(!['Shift','Control','Alt','Meta'].includes(e.key))escGestureCount=0;
    return;
  }
  if(e.repeat||!linkInputReady()||uploadBusy||e.target!==keySink)return;
  const now=Date.now();
  escGestureCount=(now-escGestureLastMs<=1400)?escGestureCount+1:1;
  escGestureLastMs=now;
  if(escGestureCount===3){
    escGestureCount=0;
    e.preventDefault();e.stopImmediatePropagation();
    log('THREE ESC gesture detected: requesting guarded hardware BREAK');
    sendHardwareBreak().catch(err=>log('HARDWARE BREAK ERROR '+err.message));
  }
},true);

async function reclaimKeyboard(){
  if(!canFocusKeyboard()){log('KEY RECLAIM unavailable: LINK input not ready');refreshKeyboardStatus();return;}
  synchronizeKeyboardHost();
  releaseKeyboard(false);composing=false;
  for(const sink of [keySinkWindow,...fullscreenKeyboardSinks.values()])sink.value='';
  keyDiag.reclaims++;
  try{await sendFrame(C.buildFrame(1,3));}
  catch(e){keyDiag.txErrors++;log('KEY RECLAIM RESET ERROR '+e.message)}
  focusKeyboard();requestAnimationFrame(()=>{if(canFocusKeyboard())focusKeyboard()});
  log('KEY RECLAIM '+keyboardStatus());refreshKeyboardStatus();
}
async function probeShell(){
  if(!linkInputReady()||uploadBusy||sessionOwner!=='shell'){
    log('SHELL PROBE unavailable: requires idle LINK Shell');return;
  }
  keyDiag.probes++;
  log('SHELL PROBE TX: ECHO INPUTPROBE + ENTER via LINK TEXT (check terminal for INPUTPROBE)');
  try{await sendText('ECHO INPUTPROBE\n');}
  catch(e){keyDiag.txErrors++;log('SHELL PROBE ERROR '+e.message)}
  focusKeyboard();refreshKeyboardStatus();
}
$('reclaimKeyboard').onclick=()=>reclaimKeyboard().catch(e=>log('RECLAIM ERROR '+e.message));
$('probeShell').onclick=()=>probeShell().catch(e=>log('PROBE ERROR '+e.message));
$('connect').onclick=()=>connect().catch(e=>log('CONNECT ERROR '+e.message));$('disconnect').onclick=()=>{if(connecting||guidedBusy)return;if(serial?.ready()&&!confirm('Disconnect? Unsaved edits may be lost. Virtual RAM and modules are lost when the VM closes. Saved resources remain in this browser.'))return;releaseCom(true).catch(e=>log('DISCONNECT ERROR '+e.message))};$('enter').onclick=()=>enterLink('terminal').catch(e=>log('ENTER ERROR '+e.message));$('runVectorLab').onclick=()=>runLab('vector').catch(e=>log('VECTORLAB ERROR '+e.message));$('runRasterLab').onclick=()=>runLab('raster').catch(e=>log('RASTERLAB ERROR '+e.message));$('runTermLab').onclick=()=>runLab('termlab').catch(e=>log('TERMLAB ERROR '+e.message));$('close').onclick=()=>closeLink().catch(e=>log('CLOSE ERROR '+e.message));$('reset').onclick=()=>{try{resetLocal()}catch(e){log(e.message)}};$('fullscreen').onclick=toggleFullscreen;$('copyScreen').onclick=()=>copyScreen().catch(e=>log('COPY ERROR '+e.message));$('pasteClipboard').onclick=()=>pasteClipboard().catch(e=>{log('PASTE ERROR '+e.message);focusKeyboard()});$('pasteFile').addEventListener('change',async()=>{try{await loadPasteFile($('pasteFile').files?.[0])}catch(e){log('MODULE FILE ERROR '+e.message)}finally{$('pasteFile').value='';focusKeyboard()}});
if(!('serial'in navigator))$('serialState').textContent='UART requires Chrome/Edge with Web Serial; TCP remains available.';SR.installPageCleanup(()=>serial);resetLocal();

$('loadLastBuild').onclick=async()=>{try{if(!fileVolume||!buildService.lastBuildId)throw new Error('No successful BUILD in this browser session');if(!linkInputReady())throw new Error('Exit DEV with Q and return to the LINK Shell before loading');const snap=await fileVolume.fileSnapshot(buildService.lastBuildId);const mime=await fileVolume.getMetadata(buildService.lastBuildId,'content.type');if(!['application/x-cepr-cpm6','application/x-cepr-cpm5'].includes(mime))throw new Error('Last build resource is not an executable module');await sendModuleBytes(new Uint8Array(await snap.blob.arrayBuffer()));log('BUILD loaded; invoke its MODULE COMMAND from Shell')}catch(e){log('BUILD LOAD ERROR '+e.message)}};


// Browser Client v0.4.0 RC3 FLOW: acknowledged shell/module handoff; persistent OEC output.
let uploader=null;

let rasterPaintImage=null;
function renderVideo(which){
  if(which==='raster'){
    const surface=oecDevice.rasterSurface,cv=$('rasterCanvas'),cx=cv.getContext('2d',{alpha:false});
    const dimensionChanged=cv.width!==surface.width||cv.height!==surface.height;
    if(dimensionChanged){cv.width=surface.width;cv.height=surface.height;rasterPaintImage=null}
    if(!rasterPaintImage||rasterPaintImage.width!==surface.width||rasterPaintImage.height!==surface.height)
      rasterPaintImage=cx.createImageData(surface.width,surface.height);
    rasterPaintImage.data.set(surface.image);cx.putImageData(rasterPaintImage,0,0);
    if(dimensionChanged)updateDisplayScale();
  }else if(which==='vector'){
    const cv=$('vectorCanvas'),cx=cv.getContext('2d',{alpha:false});
    // VECTOR uses the selected native pixel surface, with no antialiased strokes.
    // Rebuild from the persistent committed scene, so view switches and LINK
    // reentry keep the same deterministic pixels (one logical pixel per point).
    const surface=oecDevice.vectorSurface,w=cv.width,h=cv.height;
    const image=cx.createImageData(w,h),pixels=image.data;
    const bg=surface.background;
    for(let i=0;i<pixels.length;i+=4){
      pixels[i]=bg[0];pixels[i+1]=bg[1];pixels[i+2]=bg[2];pixels[i+3]=255;
    }
    let point=null,color=[255,255,255];
    const plot=(x,y)=>{
      const i=(y*w+x)*4;
      pixels[i]=color[0];pixels[i+1]=color[1];pixels[i+2]=color[2];pixels[i+3]=255;
    };
    for(const op of surface.scene){
      if(op.kind==='color'){color=op.color;continue}
      const xy=[V.mapCoord(op.x,w),V.mapCoord(op.y,h)];
      if(op.kind==='move'){point=xy;continue}
      if(op.kind!=='line'||!point)continue;
      // Integer Bresenham covers all octants and includes both endpoints.
      // mapCoord already bounds both coordinates to the canvas grid.
      let [x0,y0]=point;const [x1,y1]=xy;
      const dx=Math.abs(x1-x0),dy=-Math.abs(y1-y0);
      const sx=x0<x1?1:-1,sy=y0<y1?1:-1;
      let err=dx+dy;
      while(true){
        plot(x0,y0);
        if(x0===x1&&y0===y1)break;
        const e2=2*err;
        if(e2>=dy){err+=dy;x0+=sx}
        if(e2<=dx){err+=dx;y0+=sy}
      }
      point=xy;
    }
    cx.putImageData(image,0,0);
  }
}
// v0.6.8 RC4: display scaling plus integer fullscreen pixel fit. Native backing stores, OEC state,
// 16-bit VECTOR coordinates and terminal cell geometry are unchanged.
// Width/height CSS properties live on each stage, not on the canvas itself:
// fullscreen can still override them without changing the 0.6.4 fit policy.
const graphicalViews={terminal:['screenStage','screen'],vector:['vectorStage','vectorCanvas'],raster:['rasterStage','rasterCanvas']};
let displayScaleMode='auto';
let lastDisplayRatio=0;
function pixelDensity(){return Math.max(.25,Math.min(16,Number(window.devicePixelRatio)||1))}
function displayCanvas(view){return $(graphicalViews[view][1])}
function displayStage(view){return $(graphicalViews[view][0])}
function viewportSize(){
  const vv=window.visualViewport;
  return {width:Math.max(1,Math.floor(vv?.width||window.innerWidth||document.documentElement.clientWidth||1)),height:Math.max(1,Math.floor(vv?.height||window.innerHeight||document.documentElement.clientHeight||1))};
}
function computeFullscreenScale(view){
  const cv=displayCanvas(view),nativeWidth=Math.max(1,cv.width),nativeHeight=Math.max(1,cv.height);
  const vp=viewportSize();
  const fit=Math.floor(Math.min(vp.width/nativeWidth,vp.height/nativeHeight));
  return Number.isFinite(fit)&&fit>=1?fit:1;
}
function updateFullscreenScale(){
  for(const view of Object.keys(graphicalViews)){
    const cv=displayCanvas(view),stage=displayStage(view),scale=computeFullscreenScale(view);
    stage.style.setProperty('--fullscreen-display-width',(cv.width*scale)+'px');
    stage.style.setProperty('--fullscreen-display-height',(cv.height*scale)+'px');
    stage.dataset.fullscreenScale=String(scale);
  }
}
function computeAutoScale(){
  const view=graphicalViews[selectedView]?selectedView:'terminal';
  const cv=displayCanvas(view),nativeWidth=Math.max(1,cv.width);
  // In windowed mode only integer CSS scales are offered. A logical pixel
  // remains a uniform NxN CSS-pixel block, while actual physical exactness
  // still depends on display scaling (devicePixelRatio).
  // Allow for main/panel/wrapper gutters, not just the raw canvas.
  const available=Math.max(0,window.innerWidth-88);
  for(const scale of [4,3,2,1]){
    if(scale*nativeWidth<=available+0.01)return scale;
  }
  // Scroll rather than shrink native pixels in narrow windows.
  return 1;
}
function updateDisplayScale(){
  const dpr=pixelDensity();
  const scale=displayScaleMode==='auto'?computeAutoScale():Number(displayScaleMode);
  const effective=Number.isFinite(scale)&&scale>0?scale:1;
  // Higher factors can use a wider client, but never resize the native buffer.
  const activeView=graphicalViews[selectedView]?selectedView:'terminal';
  const contentWidth=displayCanvas(activeView).width*effective;
  // Match AUTO's chosen integer scale with its actual container width.
  // A large window can show 3x/4x without being clipped by the former 1920px cap.
  const mainMaxWidth=displayScaleMode==='auto'?Math.max(1100,Math.ceil(contentWidth+88)):(effective>1?Math.max(1920,Math.ceil(contentWidth+88)):1100);
  document.documentElement.style.setProperty('--client-max-width',mainMaxWidth+'px');
  for(const view of Object.keys(graphicalViews)){
    const cv=displayCanvas(view),stage=displayStage(view);
    stage.style.setProperty('--display-width',(cv.width*effective)+'px');
    stage.style.setProperty('--display-height',(cv.height*effective)+'px');
  }
  const phys=effective*dpr,compatible=Math.abs(phys-Math.round(phys))<1e-6;
  const cv=graphicalViews[selectedView]?displayCanvas(selectedView):displayCanvas('terminal');
  const fmt=x=>Number(x.toFixed(3)).toString();
  const fullscreenView=document.fullscreenElement&&graphicalViews[selectedView]?selectedView:null;
  const fullscreenNote=fullscreenView?(' · fullscreen '+computeFullscreenScale(fullscreenView)+'× pixel-perfect integer fit'):' · fullscreen uses integer pixel fit';
  $('displayScaleInfo').textContent=(displayScaleMode==='auto'?'AUTO · ':'')+
    fmt(effective)+'× · '+fmt(cv.width*effective)+'×'+fmt(cv.height*effective)+' CSS px · '+
    (compatible?fmt(Math.round(phys))+' physical px/logical px (nominal)':'non-integer physical scale — may be uneven')+
    fullscreenNote;
  lastDisplayRatio=dpr;
  updateFullscreenScale();
}

$('terminalProfile').addEventListener('change',()=>{
  try{changeTerminalProfile($('terminalProfile').value)}
  catch(e){$('terminalProfile').value=selectedTerminalProfile;log('TERMINAL PROFILE ERROR '+e.message)}
});
$('vectorProfile').addEventListener('change',()=>{
  try{changeVectorProfile($('vectorProfile').value)}
  catch(e){$('vectorProfile').value=selectedVectorProfile;log('VECTOR PROFILE ERROR '+e.message)}
});
refreshVectorProfileLabel();
$('rasterProfile').addEventListener('change',()=>{
  try{changeRasterProfile($('rasterProfile').value)}
  catch(e){$('rasterProfile').value=selectedRasterProfile;log('RASTER PROFILE ERROR '+e.message)}
});
refreshRasterProfileLabel();

refreshTerminalProfileLabel();
$('displayScale').addEventListener('change',()=>{
  displayScaleMode=$('displayScale').value;
  updateDisplayScale();
});
// Width changes, desktop monitor swaps and zoom changes must recompute AUTO.
window.addEventListener('resize',updateDisplayScale);
if(window.visualViewport)window.visualViewport.addEventListener('resize',updateDisplayScale);
if(typeof ResizeObserver!=='undefined'){
  const displayWidthObserver=new ResizeObserver(()=>{
    if(displayScaleMode==='auto')updateDisplayScale();
  });
  // Screenwrap width is not affected by stage width (horizontal scrolling).
  for(const view of Object.keys(graphicalViews))
    displayWidthObserver.observe(displayStage(view).parentElement);
}
function chooseView(which){
  // DISPLAY/SET changes only the visible surface inside one fullscreen root.
  // Do not request or exit fullscreen; browsers require a user gesture for that.
  const next=['raw','terminal','vector','raster'].includes(which)?which:'raw';
  if(selectedView!==next)releaseKeyboard();
  selectedView=next;
  for(const name of ['raw','terminal','vector','raster'])$(name+'Pane').hidden=selectedView!==name;
  $('view').value=selectedView;
  if(selectedView!=='raw'){
    oecDevice.presentation.select(selectedView);
    if(selectedView==='terminal')render();else renderVideo(selectedView);
  }
  updateDisplayScale();
  if(selectedView!=='raw'&&mode==='link')focusKeyboard();
}
function updateControls(){
  if(typeof updateEventControls==='function')updateEventControls();
  const connected=!!serial?.ready();
  $('connect').disabled=archiveRestoreBusy||connected||connecting||disconnecting||guidedBusy||uploadBusy;
  $('disconnect').disabled=connecting||disconnecting||guidedBusy||uploadBusy||!serial?.port;
  $('guidedStart').disabled=archiveRestoreBusy||connected||connecting||disconnecting||guidedBusy||uploadBusy||$('transport').value!=='virtual';
  $('bootOS').disabled=!connected||mode!=='console'||uploadBusy||breakBusy||entryBlocksInput()||shellSuspended;
  $('enter').disabled=!connected||mode!=='console'||uploadBusy||breakBusy||entryBlocksInput()||shellSuspended;
  const labReady=connected&&!uploadBusy&&!breakBusy&&!entryBlocksInput()&&!shellSuspended&&(mode==='console'||(sessionOwner==='shell'&&linkInputReady()));
  for(const id of ['runVectorLab','runRasterLab','runTermLab'])$(id).disabled=!labReady;
  $('close').disabled=!connected||mode!=='link'||uploadBusy||closePending||peerClosing||breakBusy;
  // Recovery must be reachable while local mode is CONSOLE, including after
  // a failed LINKTERM entry or a CLOSE timeout. It is never automatic.
  $('hardwareBreak').disabled=!connected||serial?.transport==='virtual'||uploadBusy||breakBusy;
  for(const id of ['pasteClipboard','pasteFile'])$(id).disabled=!connected||!linkInputReady()||uploadBusy;
  $('loadBundledModule').disabled=$('bundledModule').disabled=!connected||!linkInputReady()||sessionOwner!=='shell'||uploadBusy||bundledFetching;
  $('loadLastBuild').disabled=!connected||!linkInputReady()||uploadBusy||!!autoLoadGate.pending||!buildService.lastBuildId;
  $('rawSend').disabled=!connected||mode!=='console'||uploadBusy||breakBusy||entryBlocksInput();
  $('transport').disabled=connected||connecting||disconnecting||guidedBusy||uploadBusy||breakBusy;
  $('terminalProfile').disabled=connected||mode!=='console'||uploadBusy||breakBusy||shellSuspended||linkTermPending;
  $('rasterProfile').disabled=connected||mode!=='console'||uploadBusy||breakBusy||shellSuspended||linkTermPending;
  $('vectorProfile').disabled=connected||mode!=='console'||uploadBusy||breakBusy||shellSuspended||linkTermPending;
  window.CePrMobile?.refresh();
}
// RAW shell commands that enter LINK must arm the parser BEFORE transmitting.
// The dedicated buttons and typed RAW commands share the identical transition path.
// Only a whole, single RAW command qualifies; never reinterpret arbitrary shell data.
function rawTransitionKind(text){return FlowCore.commandKind(text)}
function rawSend(text){
  if(mode!=='console'||uploadBusy||breakBusy||entryBlocksInput())throw new Error('RAW input unavailable during LINK, recovery or upload');
  if(!serial?.ready())throw new Error('connect first');
  if(entryPassive){cancelEntry();stat();updateControls()}
  const transition=shellSuspended?null:rawTransitionKind(text);
  if(transition)return enterLink(transition);
  const normal=String(text||'').replace(/\r\n?/g,'\n').replace(/\n/g,'\r');
  return sendConsoleBytes(encoder.encode(normal));
}
async function sendRawLine(){const t=$('rawInput').value;if(!t)return;await rawSend(t.endsWith('\n')?t:t+'\r');$('rawInput').value='';}
$('rawSend').onclick=()=>sendRawLine().catch(e=>log('RAW ERROR '+e.message));
$('rawInput').addEventListener('keydown',e=>{if(e.key==='Enter'&&!e.shiftKey){e.preventDefault();sendRawLine().catch(err=>log('RAW ERROR '+err.message))}});
$('view').onchange=()=>chooseView($('view').value);
$('clearRaw').onclick=()=>RawConsole.clear();
$('connect').addEventListener('click',()=>setTimeout(updateControls,0));
$('disconnect').addEventListener('click',()=>setTimeout(updateControls,0));
$('bootOS').onclick=()=>{
  // Trigger the native picker synchronously from the user gesture (Web Serial/Chrome compatible).
  if(!serial?.ready()||mode!=='console'||uploadBusy||breakBusy||entryBlocksInput()||shellSuspended)return;
  const picker=$('osFile');
  picker.value=''; // Required to receive 'change' when selecting the same file again.
  picker.click();
};
$('osFile').addEventListener('change',()=>{
  const picker=$('osFile'),file=picker.files?.[0];
  picker.value=''; // Do not retain the OS file in the UI between boots.
  if(!file)return; // User cancelled the chooser: do not start CPR4.
  bootstrapOS(file).catch(e=>log('BOOTSTRAP ERROR '+e.message));
});
async function bootstrapOS(file){
  if(!serial?.ready())throw new Error('connect first');
  if(mode!=='console')throw new Error('CLOSE LINK before OS bootstrap');
  if(uploadBusy||entryBlocksInput()||shellSuspended)throw new Error('busy session');
  if(!file)throw new Error('no OS file selected');
  cancelEntry();uploadBusy=true;updateFullscreenScale();
chooseView('raw');updateControls();
  setTransfer('reading selected OS');
  const epoch=wireEpoch;
  const thisUploader=new BootstrapCore.CPR4Uploader({onStatus:s=>{setTransfer(s);$('bootStatus').textContent=s}});
  uploader=thisUploader;
  try{
    if(!file.name.toLowerCase().endsWith('.bin'))throw new Error('select a .bin OS image');
    if(file.size<1||file.size>BootstrapCore.MAX_OS_BYTES)throw new Error('invalid CPR4 image size (expected 1..'+BootstrapCore.MAX_OS_BYTES+' bytes)');
    const bytes=new Uint8Array(await file.arrayBuffer());
    await BootstrapCore.validateImage(bytes);
    if(epoch!==wireEpoch||mode!=='console'||!serial?.ready())throw new Error('connection changed');
    const sum=BootstrapCore.sum16(bytes).toString(16).toUpperCase().padStart(4,'0');
    log('OS FILE '+file.name+' — '+bytes.length+' B / SUM16 0x'+sum+'; waiting for CPR4 loader (press S2 if the OS is already running).');
    await thisUploader.run(bytes,async(part)=>{
      if(epoch!==wireEpoch||mode!=='console')throw new Error('session changed');
      await sendConsoleBytes(part);
    },$('transport').value);
    log('BOOTSTRAP PASS — OS RUN; use ENTER LINK SHELL to start the graphical terminal.');
  }catch(e){thisUploader.abort(e);setTransfer('failed');$('bootStatus').textContent='FAILED: '+e.message;log('BOOTSTRAP FAIL '+e.message);throw e}
  finally{if(uploader===thisUploader)uploader=null;uploadBusy=false;updateControls()}
}
updateFullscreenScale();
chooseView('raw');updateControls();

// Diagnostic export changes neither LINK traffic nor endpoint state.
function saveSessionLog(){
  const when=new Date().toISOString();
  const body='CePrUgna CRM Browser Integration RC1 + FILE v3\nExported: '+when+'\n'+
    'Transport: '+$('transport').value+' | Mode: '+mode+' | Owner: '+(sessionOwner||'RAW')+'\n'+
    'Old log segments removed: '+logPrunes+' (bounded browser log)\n' +
    'Performance: '+perfReport()+'\nKeyboard: '+keyboardStatus()+'\nLatest: '+perfSummary+'\nFrame-by-frame diagnostics: '+(traceFrames()?'on':'off')+'\n\n'+$('log').textContent;
  const url=URL.createObjectURL(new Blob([body],{type:'text/plain;charset=utf-8'}));
  const a=document.createElement('a');a.href=url;a.download='CePrUgna_session_'+when.replace(/[:.]/g,'-')+'.txt';
  document.body.appendChild(a);a.click();a.remove();setTimeout(()=>URL.revokeObjectURL(url),1000);
}
if($('saveLog'))$('saveLog').onclick=saveSessionLog;

if($('resetPerf'))$('resetPerf').onclick=resetPerf;
if($('traceFrames'))$('traceFrames').onchange=()=>log('FRAME TRACE '+(traceFrames()?'ENABLED (extra overhead)':'DISABLED'));
resetPerf();

// CRM Resource Browser: isolated database, explicit import/export and guarded restore.
async function restoreArchive(run){
 if(archiveRestoreBusy||serial?.port||serial?.ready()||connecting||disconnecting||guidedBusy||uploadBusy)throw Error('Disconnect the client before restoring the archive. Close other CePrUgna tabs.');
 archiveRestoreBusy=true;updateControls();
 try{
   fileService.reset();buildService.reset();autoLoadGate.cancel('Archive restore');
   await Promise.all([fileService.work,buildService.work]);
   const result=await run();
   buildService.lastBuildId=0;
   return result;
 }finally{archiveRestoreBusy=false;updateControls();}
}
CePrResourceBrowser.mount({volume:fileVolume,log,restoreArchive});

// Restricted diagnostic API: only the current virtual transport.
window.ceprVirtualDebug = command => serial?.ready() && serial.transport === "virtual" ? serial.impl.debug(command) : Promise.reject(Error("Connect browser virtual machine first"));

// Included binary modules use exactly the same LOAD/DATA path as local files.
// No automatic run: the OS must finish validation and display its commands.
const moduleGroups=new Map();
for(const entry of CePrBundledModules){
 let group=moduleGroups.get(entry.category);if(!group){group=document.createElement('optgroup');group.label=entry.category;moduleGroups.set(entry.category,group);$('bundledModule').append(group);}
 const option=document.createElement('option');option.value=entry.name;option.textContent=entry.label+' · '+entry.name;group.append(option);
}
function showBundledInfo(){const entry=CePrBundledModules.find(x=>x.name===$('bundledModule').value);$('bundledInfo').textContent=entry?entry.version+' · '+entry.provenance+' · '+entry.size+' B · '+(entry.previously_virtual_verified?'prior virtual tests':'RC: load verified; functional coverage pending'):'';}
$('bundledModule').onchange=showBundledInfo;showBundledInfo();
const requestedBackend=new URLSearchParams(location.search).get('backend')||(location.port==='8765'?'uart':'virtual');
if(['uart','tcp','virtual'].includes(requestedBackend)&&$('transport').querySelector('option[value='+requestedBackend+']'))$('transport').value=requestedBackend;
$('transport').addEventListener('change',updateControls);updateControls();
$('loadBundledModule').onclick=async()=>{
 const entry=CePrBundledModules.find(x=>x.name===$('bundledModule').value);
 if(!entry||bundledFetching||uploadBusy||!linkInputReady()||sessionOwner!=='shell')return;
 const epoch=connectionEpoch;bundledFetching=true;updateControls();const dialog=$('guidedDialog');
 try{
  dialog.showModal();$('guidedProgress').textContent='Loading '+entry.name+' — wait for OS confirmation…';
  $('bundledStatus').textContent='Reading '+entry.name+'…';
  if(entry.name==='MUSICDEMO'&&globalThis.MusicRollingRC2?.metrics.version!=='Christmas RC14 / multivoice 15000 ms')throw Error('Wrong Christmas audio receiver');
  const response=await fetch(entry.path);if(!response.ok)throw Error('HTTP '+response.status);
  const bytes=new Uint8Array(await response.arrayBuffer());if(bytes.length!==entry.size)throw Error('Unexpected module size');
  if(globalThis.crypto?.subtle){const digest=Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256',bytes)),b=>b.toString(16).padStart(2,'0')).join('');if(digest!==entry.sha256)throw Error('Unexpected module SHA256');}
  if(epoch!==connectionEpoch||!linkInputReady()||sessionOwner!=='shell'||uploadBusy)throw Error('Shell/session changed; retry when ready');
  bundledGate=new CePrGuided.Gate('load',{name:entry.name,timeout:120000});
  await sendModuleBytes(bytes);await bundledGate.promise;
  if(epoch!==connectionEpoch||!linkInputReady()||sessionOwner!=='shell')throw Error('Shell/session changed');
  const hint={EDITOR:'EDITOR NEW | EDITOR OPEN [id] | EDITOR BROWSE',DEV:'DEV RUN | DEV NEW',FILES:'FILES RUN | E edits a text resource from its card',RIDEMO:'RIDEMO RUN | RIDEMO VIEW',RSDEMO:'RSDEMO BROWSE | RSDEMO NAV',SAVEDEMO:'SAVEDEMO RUN'}[entry.name];
  $('bundledStatus').textContent='LOADED '+entry.name+' — '+(hint||'use the commands published by the OS (e.g. '+entry.name+' RUN when available).');
 }catch(e){$('bundledStatus').textContent='Load failed: '+e.message;log('BUNDLED MODULE ERROR '+e.message);}
 finally{bundledGate?.cancel();bundledGate=null;if(dialog.open)dialog.close();bundledFetching=false;updateControls();if(linkInputReady())focusKeyboard();}
};

// One-click fresh boot. The modal blocks ordinary user input during transitions.
$('guidedDialog').addEventListener('cancel',e=>e.preventDefault());
$('guidedStart').onclick=async()=>{
 if(guidedBusy||connecting||disconnecting||serial?.ready()||$('transport').value!=='virtual')return;
 guidedBusy=true;updateControls();const status=$('guidedStatus'),dialog=$('guidedDialog');
 try{
  dialog.showModal();$('guidedProgress').textContent='Booting original firmware and OS…';
  if(serial?.port)await releaseCom(false);
  bootGate=new CePrGuided.Gate('boot',{timeout:30000});await connect();const epoch=connectionEpoch;
  await bootGate.promise;if(epoch!==connectionEpoch||!serial?.ready()||mode!=='console')throw Error('Boot session changed');
  $('guidedProgress').textContent='Opening LINK Shell…';shellGate=new CePrGuided.Gate('shell');await enterLink('terminal');await shellGate.promise;
  if(epoch!==connectionEpoch||!linkInputReady()||sessionOwner!=='shell')throw Error('Shell session changed');
  status.textContent='Ready — choose an included application below or enter a Shell command.';
 }catch(e){status.textContent='Startup not confirmed: '+e.message+'. Disconnect and retry if needed.';log('GUIDED START '+e.message);}
 finally{bootGate?.cancel();shellGate?.cancel();bootGate=shellGate=null;if(dialog.open)dialog.close();guidedBusy=false;updateControls();if(linkInputReady())focusKeyboard();}
};
