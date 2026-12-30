/* CPR4 streaming loader for a user-selected image. No automatically selected image or automated FPGA reset. */
(function(root,factory){const api=factory();if(typeof module==='object'&&module.exports)module.exports=api;else root.BootstrapCore=api;})(typeof globalThis!=='undefined'?globalThis:this,function(){'use strict';
const MAX_OS_BYTES=0xf000; // Tang CPR4 loader application limit (1..0xF000 inclusive).
function sum16(a){let n=0;for(const b of a)n=(n+b)&65535;return n}
async function validateImage(a){
 if(!(a instanceof Uint8Array)||a.length<1||a.length>MAX_OS_BYTES)
  throw Error('invalid CPR4 image size (expected 1..'+MAX_OS_BYTES+' bytes)');
 return true;
}
class CPR4Uploader{
 constructor({onStatus=()=>{}}={}){this.onStatus=onStatus;this.buffer='';this.waiter=null;this.failed=null;}
 status(s){this.onStatus(s)}
 resetBuffer(){this.buffer=''}
 observe(bytes){if(this.failed)return;for(const b of bytes)this.buffer+=String.fromCharCode(b);if(this.buffer.length>4096)this.buffer=this.buffer.slice(-4096);this.check()}
 check(){const w=this.waiter;if(!w)return;const found=this.buffer.indexOf(w.token);const err=this.buffer.search(/ERR [A-Z0-9_]+\r?\n/);if(err>=0&&(found<0||err<found)){const end=this.buffer.indexOf('\n',err);const error=this.buffer.slice(err,end+1).trim();w.reject(Error('Loader: '+error));return}if(found>=0)w.resolve(this.buffer.slice(0,found+w.token.length))}
 wait(token,ms){if(this.waiter)throw Error('overlapping CPR4 waits');if(this.failed)throw this.failed;
  const response=new Promise((resolve,reject)=>{
  const w={token,timer:null,resolve:value=>{clearTimeout(w.timer);if(this.waiter===w)this.waiter=null;resolve(value)},reject:err=>{clearTimeout(w.timer);if(this.waiter===w)this.waiter=null;reject(err)}};
  this.waiter=w;w.timer=setTimeout(()=>w.reject(Error('timeout waiting for '+JSON.stringify(token)+'; press S2 to restart the loader before retrying')),ms);this.check();
  });
  // The reply may fail while the sender is still awaiting a write.
  response.catch(()=>{});
  return response;
 }
 abort(reason){this.failed=reason instanceof Error?reason:Error(String(reason));if(this.waiter)this.waiter.reject(this.failed)}
 async run(a,write){
  const size=a.length,header=new Uint8Array(8),chk=sum16(a);header.set([67,80,82,52,size&255,size>>8,chk&255,chk>>8]);
  this.status('CPR4 header '+size+' B / SUM16 0x'+chk.toString(16).padStart(4,'0'));
  this.resetBuffer();let got=this.wait('GO\r\n',12000);await write(header);await got;
  this.status('Image data 0/'+size+' B');this.resetBuffer();got=this.wait('LOADED\r\n',65000);
  // Keep the tested 115200 baud pacing for the UART FIFO.
  const n=128, delay=14;
  for(let off=0;off<size;off+=n){if(this.failed)throw this.failed;await write(a.subarray(off,Math.min(size,off+n)));this.status('Image data '+Math.min(size,off+n)+'/'+size+' B');if(off+n<size)await new Promise(r=>setTimeout(r,delay))}
  await got;
  this.status('CPR4 loaded; requesting RUN');this.resetBuffer();got=this.wait('RUN\r\n',12000);await write(Uint8Array.of(82));await got;
  this.status('RUN confirmed · See the board output below.');return true;
 }
}
return{CPR4Uploader,validateImage,sum16,MAX_OS_BYTES};
});
