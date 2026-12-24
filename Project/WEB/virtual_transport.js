/* Worker transport, compatible with the existing byte-stream Session contract. */
(function(root){'use strict';
class Session{
 constructor(opts={}){this.opts=opts;this.pending=new Map();this.seq=0;this.closed=false;this.rxTail=Promise.resolve();}
 async connect(){const load=async path=>{const r=await fetch(path);if(!r.ok)throw Error('image load '+r.status);return new Uint8Array(await r.arrayBuffer());};const [fw,os]=await Promise.all([load('virtual_images/serial_loader.bin'),load('virtual_images/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.bin')]);if(this.closed)throw Error('connection cancelled');this.worker=new Worker('virtual_worker.js');try{await new Promise((resolve,reject)=>{const timeout=setTimeout(()=>reject(Error('worker startup timeout')),8000);this.startupReject=e=>{clearTimeout(timeout);reject(e);};this.worker.onmessage=e=>{const m=e.data;if(m.type==='ready'){clearTimeout(timeout);this.startupReject=null;resolve();}else if(m.type==='bytes'){this.rxTail=this.rxTail.then(async()=>{if(this.closed)return;await this.opts.onBytes?.(m.bytes);if(!this.closed)this.worker.postMessage({type:'ack',count:m.bytes.length});}).catch(e=>this.fail(e));}else if(m.type==='reply'){const p=this.pending.get(m.id);if(p){this.pending.delete(m.id);clearTimeout(p.timer);m.error?p.reject(Error(m.error)):p.resolve(m.value);}}else if(m.type==='fatal')this.fail(Error(m.error));};this.worker.onerror=e=>this.fail(Error(e.message||'worker error'));this.worker.postMessage({type:'init',fw,os},[fw.buffer,os.buffer]);});}catch(e){this.release();throw e;}this.port=this.worker;}
 request(type,fields){if(this.closed||!this.worker)return Promise.reject(Error('worker not connected'));return new Promise((resolve,reject)=>{const id=++this.seq;const timer=setTimeout(()=>{this.pending.delete(id);reject(Error('worker request timeout'));},10000);this.pending.set(id,{resolve,reject,timer});try{this.worker.postMessage({type,id,...fields});}catch(e){clearTimeout(timer);this.pending.delete(id);reject(e);}});}
 write(bytes){return this.request('write',{bytes});}
 debug(command){return this.request('debug',{command});}
 fail(e){if(this.closed)return;this.startupReject?.(e);this.release();this.opts.onDown?.(e);}
 release(){this.closed=true;this.startupReject?.(Error('worker closed'));this.startupReject=null;this.worker?.terminate();this.worker=null;this.port=null;for(const p of this.pending.values()){clearTimeout(p.timer);p.reject(Error('worker closed'));}this.pending.clear();}
}
root.VirtualTransport={Session};
})(globalThis);
