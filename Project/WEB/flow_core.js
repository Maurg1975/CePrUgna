/* FLOW entry boundaries. A CE 50 byte pair never selects the wire protocol. */
(function(root,factory){const api=factory();if(typeof module==='object'&&module.exports)module.exports=api;else root.FlowCore=api;})(typeof globalThis!=='undefined'?globalThis:this,function(){'use strict';
const ROUTES=Object.freeze({
  suspend:{cmd:null,marker:'OK LINK SUSPEND 1\r\n',owner:'control'},
  terminal:{cmd:'LINKTERM',marker:'OK LINK TERMINAL 1\r\n',view:'terminal',owner:'shell'},
  vector:{cmd:'VECTORLAB RUN',marker:'OK VECTOR LINK 2\r\n',view:'vector',owner:'module'},
  raster:{cmd:'RASTERLAB RUN',marker:'OK RASTER LINK 2\r\n',view:'raster',owner:'module'},
  termlab:{cmd:'TERMLAB RUN',marker:'OK TERMINAL LINK 1\r\n',view:'terminal',owner:'module'},
  link:{cmd:'LINK OPEN 1',marker:'OK LINK 1\r\n',view:'terminal',owner:'module'}
});
function commandKind(text){
  const normalized=String(text??'').replace(/\r\n?/g,'\n');
  if(normalized.replace(/\n$/,'').includes('\n'))return null;
  const line=normalized.replace(/\n$/,'').trim().replace(/[ \t]+/g,' ').toUpperCase();
  return Object.keys(ROUTES).find(k=>ROUTES[k].cmd===line)||null;
}
class Boundary{
  constructor(){this.cancel()}
  cancel(){this.routes=[];this.line='';this.overflow=false;this.oneLine=false}
  arm(kinds,{oneLine=false}={}){this.cancel();this.routes=kinds.slice();this.oneLine=oneLine}
  push(byte){
    if(!this.routes.length)return null;
    if(this.line.length<160)this.line+=String.fromCharCode(byte);else this.overflow=true;
    if(!this.overflow&&(this.line==='> '||this.line==='cepr> ')){
      this.cancel();return{type:'prompt'};
    }
    if(byte!==10)return null;
    const kind=this.overflow?null:this.routes.find(k=>ROUTES[k].marker===this.line);
    this.line='';this.overflow=false;
    if(!kind){if(this.oneLine){this.cancel();return{type:'raw'}}return null}
    this.cancel();return{type:kind==='suspend'?'suspend':'entry',kind};
  }
}
// These OS control strings are reserved only while a SUSPEND is outstanding.
// The CRLF prefix prevents a module's last arbitrary bytes from swallowing RESUME.
const RESUME='\r\nOK LINK RESUME 1\r\n',BREAK='\r\nBREAK\r\n> ';
class ReturnBoundary{
  constructor(){this.reset()}
  reset(){this.tail=''}
  push(byte){
    this.tail=(this.tail+String.fromCharCode(byte)).slice(-Math.max(RESUME.length,BREAK.length));
    if(this.tail.endsWith(RESUME)){this.reset();return 'resume'}
    if(this.tail.endsWith(BREAK)){this.reset();return 'break'}
    return null;
  }
}
const moduleKinds=Object.keys(ROUTES).filter(k=>ROUTES[k].owner==='module');
return{ROUTES,commandKind,Boundary,ReturnBoundary,RESUME,moduleKinds,handoffKinds:['suspend',...moduleKinds]};
});
