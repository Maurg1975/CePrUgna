/* CePrUgna DEV auto-LOAD: queue until the LINK Shell has printed a fresh prompt.
 * No blind time delay; the ordinary validated Shell LOAD -> DATA pipeline owns installation.
 */
(function(root,factory){
  const api=factory();
  if(typeof module==='object'&&module.exports)module.exports=api;
  else root.AutoLoadCore=api;
})(typeof globalThis!=='undefined'?globalThis:this,function(){
'use strict';
class Gate {
  constructor({start,onError=()=>{},onCancel=()=>{},timeoutMs=15000}={}){
    if(typeof start!=='function')throw new Error('start function required');
    this.start=start;this.onError=onError;this.onCancel=onCancel;this.timeoutMs=timeoutMs;
    this.pending=null;this.tail='';this.timer=null;
  }
  arm(id,parsed){
    if(this.pending){const e=new Error('another automatic LOAD is pending');e.code='BUSY';throw e;}
    if(!Number.isInteger(id)||id<=0||!(parsed?.bytes instanceof Uint8Array)||!parsed.bytes.length)
      throw new Error('invalid auto-LOAD');
    this.pending={id,parsed};this.tail='';
    this.timer=setTimeout(()=>{if(this.pending){this.cancel('Shell prompt timeout');this.onError(new Error('Automatic LOAD timed out waiting for Shell prompt'));}},this.timeoutMs);
  }
  cancel(reason='session changed'){
    if(this.timer!==null){clearTimeout(this.timer);this.timer=null;}
    if(this.pending){this.pending=null;this.tail='';this.onCancel(reason);}
  }
  observe(frame){
    if(!this.pending||frame.endpoint!==3||frame.opcode!==1)return false;
    // Shell emits a standalone "> " after a newline when a module returns.
    // Frame splitting is handled; only bytes arriving AFTER arming count.
    const p=frame.payload;
    for(let i=0;i<p.length;i++){
      const b=p[i];if(b===10||b===13)this.tail='\n';
      else if(b>=32&&b<=126)this.tail=(this.tail+String.fromCharCode(b)).slice(-80);
      else this.tail=(this.tail+'?').slice(-80);
      if(this.tail.endsWith('\n> ')){
        const job=this.pending;this.pending=null;this.tail='';
        if(this.timer!==null){clearTimeout(this.timer);this.timer=null;}
        Promise.resolve().then(()=>this.start(job.id,job.parsed)).catch(this.onError);
        return true;
      }
    }
    return false;
  }
}
return Object.freeze({Gate});
});
