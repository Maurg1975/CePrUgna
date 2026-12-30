/* CePrUgna 3.9.0 — Web Serial and the virtual R4A32. */
(function(root,factory){const api=factory();if(typeof module==='object'&&module.exports)module.exports=api;else root.TransportRuntime=api;})(typeof globalThis!=='undefined'?globalThis:this,function(){'use strict';
class Session {
 constructor(opts={}){this.opts=opts;this.port=null;this.impl=null;this.tail=Promise.resolve();this.connected=false;this.closing=false;this.notified=false;this.transport=null;}
 ready(){return this.connected&&!this.closing&&!!this.port;}
 _down(error){if(this.notified||this.closing)return;this.notified=true;this.connected=false;this.opts.onDown?.(error instanceof Error?error:new Error(String(error)));}
 async connect({transport='uart',baudRate=115200}={}){
  if(this.port)throw Error('already connected');this.transport=transport;
  if(transport==='uart'){
   const s=new SerialRuntime.Session({onBytes:b=>this.opts.onBytes?.(b),onReadError:e=>this.opts.onReadError?.(e),onDown:e=>this._down(e),onDeviceDisconnect:e=>this.opts.onDeviceDisconnect?.(e)});
   this.impl=s;try{await s.connect({baudRate});this.port=s.port;this.connected=true;}catch(e){this.impl=null;throw e}return;
  }
  if(transport==='virtual'){const s=new VirtualTransport.Session({onBytes:b=>this.opts.onBytes?.(b),onDown:e=>this._down(e)});this.impl=s;try{await s.connect();this.port=s.port;this.connected=true;}catch(e){s.release();this.impl=null;throw e;}return;}
  throw Error('unknown transport '+transport);
 }
 async write(bytes){
  if(!this.ready())throw Error('transport not writable');const data=bytes instanceof Uint8Array?bytes.slice():Uint8Array.from(bytes);
  const task=this.tail.then(async()=>{
   if(!this.ready())throw Error('transport closed before write');
   return this.impl.write(data);
  });this.tail=task.catch(()=>{});return task;
 }
 async release(){
  if(this.closing)return;this.closing=true;this.connected=false;
  try{await this.tail.catch(()=>{});if(this.impl)await this.impl.release();}
  finally{this.port=null;this.impl=null;this.closing=false;this.notified=false;this.tail=Promise.resolve();}
 }
}
function installPageCleanup(get){if(typeof window==='undefined')return;const f=()=>{try{const s=get();if(s?.port)void s.release()}catch{}};window.addEventListener('pagehide',f);}
return{Session,installPageCleanup};
});
