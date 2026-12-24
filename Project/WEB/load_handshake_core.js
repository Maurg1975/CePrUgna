(function(root,factory){
  const api=factory();
  if(typeof module==='object'&&module.exports) module.exports=api;
  else root.LoadHandshakeCore=api;
})(typeof globalThis!=='undefined'?globalThis:this,function(){
  'use strict';
  // OS 0.13.3 prints the ASCII line "SEND DATA\n" via TERMINAL/WRITE_UTF8
  // only after LOAD validates its target capacity. This gate watches the
  // *received LINK frames*, not the asynchronous 80x30 paint queue.
  class Gate {
    constructor(){
      this.line='';this.done=false;this.timer=null;
      this.promise=new Promise((resolve,reject)=>{this.resolve=resolve;this.reject=reject});
      // A gate may be cancelled before wait() attaches an observer. Avoid an
      // unhandled rejection in that short interval without suppressing errors.
      this.promise.catch(()=>{});
    }
    settle(error){
      if(this.done)return;
      this.done=true;
      if(this.timer!==null){clearTimeout(this.timer);this.timer=null}
      if(error)this.reject(error instanceof Error?error:new Error(String(error)));
      else this.resolve();
    }
    observe(frame){
      if(this.done||frame.endpoint!==3||frame.opcode!==1)return;
      for(const b of frame.payload){
        if(b===10){
          const line=this.line;this.line='';
          if(line==='SEND DATA'){this.settle();return}
          if(/^ERR(?:\s|$)/.test(line)||line==='NOT LOADED'){
            this.settle(new Error('OS refused LOAD: '+line));return;
          }
        } else if(b===13){/* canonical LF; tolerate CRLF */}
        else if(b>=32&&b<=126){
          // Full-line match: a previous module's output or a substring must
          // not falsely authorize a DATA/BEGIN transfer.
          this.line+=String.fromCharCode(b);
          if(this.line.length>160)this.line='';
        }else this.line='';
      }
    }
    wait(timeoutMs=8500){
      if(!this.done&&this.timer===null)this.timer=setTimeout(()=>{
        this.settle(new Error('timeout waiting for OS SEND DATA; no DATA/BEGIN was sent. OS transfer state is unknown: check the Shell before retrying.'));
      },timeoutMs);
      return this.promise;
    }
    cancel(reason='LOAD handshake cancelled'){this.settle(new Error(reason))}
  }
  return {Gate};
});
