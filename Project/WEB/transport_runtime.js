/* CePrUgna 0.3.0 RC1 — one transport contract over hardened Web Serial or localhost WS/TCP. */
(function(root,factory){const api=factory();if(typeof module==='object'&&module.exports)module.exports=api;else root.TransportRuntime=api;})(typeof globalThis!=='undefined'?globalThis:this,function(){'use strict';
class Session {
 constructor(opts={}){this.opts=opts;this.port=null;this.impl=null;this.tail=Promise.resolve();this.connected=false;this.closing=false;this.notified=false;this.transport=null;this.rxTail=Promise.resolve();}
 ready(){return this.connected&&!this.closing&&!!this.port;}
 _down(error){if(this.notified||this.closing)return;this.notified=true;this.connected=false;this.opts.onDown?.(error instanceof Error?error:new Error(String(error)));}
 async connect({transport='uart',baudRate=115200}={}){
  if(this.port)throw Error('already connected');this.transport=transport;
  if(transport==='uart'){
   const s=new SerialRuntime.Session({onBytes:b=>this.opts.onBytes?.(b),onReadError:e=>this.opts.onReadError?.(e),onDown:e=>this._down(e),onDeviceDisconnect:e=>this.opts.onDeviceDisconnect?.(e)});
   this.impl=s;try{await s.connect({baudRate});this.port=s.port;this.connected=true;}catch(e){this.impl=null;throw e}return;
  }
  if(transport==='virtual'){const s=new VirtualTransport.Session({onBytes:b=>this.opts.onBytes?.(b),onDown:e=>this._down(e)});this.impl=s;try{await s.connect();this.port=s.port;this.connected=true;}catch(e){s.release();this.impl=null;throw e;}return;}
  if(transport!=='tcp')throw Error('unknown transport '+transport);
  const proto=location.protocol==='https:'?'wss:':'ws:';
  const url=`${proto}//${location.host}/ws`;
  const ws=new WebSocket(url);ws.binaryType='arraybuffer';
  try{await new Promise((resolve,reject)=>{let done=false;const timer=setTimeout(()=>{if(!done){done=true;reject(Error('TCP bridge handshake timeout'))}},8000);ws.onopen=()=>{if(!done){done=true;clearTimeout(timer);resolve()}};ws.onerror=()=>{if(!done){done=true;clearTimeout(timer);reject(Error('Cannot open localhost bridge → W5500 TCP; see Python console'))}};ws.onclose=e=>{if(!done){done=true;clearTimeout(timer);reject(Error('TCP connection closed during handshake '+e.code))}}})}
  catch(e){try{ws.close()}catch{}throw e}
  this.impl=ws;this.port=ws;this.connected=true;
  ws.onmessage=e=>{this.rxTail=this.rxTail.then(async()=>{const v=e.data instanceof ArrayBuffer?new Uint8Array(e.data):new Uint8Array(await e.data.arrayBuffer());await this.opts.onBytes?.(v)}).catch(err=>{this.opts.onReadError?.(err);this._down(err)});};
  ws.onerror=()=>this._down(Error('TCP/WS transport error'));
  ws.onclose=e=>this._down(Error(`TCP connection closed (${e.code})`));
 }
 async write(bytes){
  if(!this.ready())throw Error('transport not writable');const data=bytes instanceof Uint8Array?bytes.slice():Uint8Array.from(bytes);
  const task=this.tail.then(async()=>{
   if(!this.ready())throw Error('transport closed before write');
   if(this.transport==='uart'||this.transport==='virtual')return this.impl.write(data);
   if(this.impl.readyState!==WebSocket.OPEN)throw Error('WebSocket is not open');
   if(this.impl.bufferedAmount>524288)throw Error('TCP send queue too large (backpressure)');
   this.impl.send(data);return data.length;
  });this.tail=task.catch(()=>{});return task;
 }
 async release(){
  if(this.closing)return;this.closing=true;this.connected=false;
  try{await this.tail.catch(()=>{});if((this.transport==='uart'||this.transport==='virtual')&&this.impl)await this.impl.release();else if(this.impl){this.impl.close(1000,'disconnect');}}
  finally{this.port=null;this.impl=null;this.closing=false;this.notified=false;this.tail=Promise.resolve();}
 }
}
function installPageCleanup(get){if(typeof window==='undefined')return;const f=()=>{try{const s=get();if(s?.port)void s.release()}catch{}};window.addEventListener('pagehide',f);}
return{Session,installPageCleanup};
});
