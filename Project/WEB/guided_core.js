/* Fresh VM startup and native LOAD confirmation: observe received bytes, never paint state. */
(function(root){'use strict';
class Gate {
 constructor(kind,{name='',timeout=15000,onLine=null}={}){
  this.onLine=onLine;
  this.kind=kind;this.name=name;this.line='';this.overflow=false;this.banner=false;this.loaded=false;this.done=false;
  this.promise=new Promise((resolve,reject)=>{this.resolve=resolve;this.reject=reject});this.promise.catch(()=>{});
  this.timer=setTimeout(()=>this.finish(Error('Timed out waiting for '+kind+' confirmation')),timeout);
 }
 finish(error){if(this.done)return;this.done=true;clearTimeout(this.timer);error?this.reject(error):this.resolve();}
 cancel(){this.finish(Error('Session changed; operation cancelled'));}
 observe(bytes){for(const b of bytes){if(this.done)return;
  if(b===13)continue;
  if(b===10){if(!this.overflow){this.onLine?.(this.line);
   if(this.kind==='boot'&&this.line.startsWith('CePrUgna OS 0.16.0'))this.banner=true;
   if(this.kind==='load'&&this.line==='LOADED '+this.name)this.loaded=true;
   if(this.kind==='load'&&(/^(ERR(?:\s|$)|NOT LOADED)/.test(this.line)))return this.finish(Error('OS refused module: '+this.line));}
   this.line='';this.overflow=false;continue;}
  if(b<32||b>126){this.overflow=true;continue;}
  if(this.line.length>=256){this.overflow=true;continue;}this.line+=String.fromCharCode(b);
  if(!this.overflow&&this.line==='> '){if(this.kind==='shell'||this.kind==='boot'&&this.banner||this.kind==='load'&&this.loaded)this.finish();else if(this.kind==='load')this.finish(Error('Shell returned without confirming LOADED '+this.name));}
 }}
 frame(f){if(f.endpoint===3&&f.opcode===1)this.observe(f.payload);}
}
root.CePrGuided={Gate};
})(globalThis);
