'use strict';
// All assets are embedded. The worker and audio worklet receive local blob URLs.
const PV=(()=>{
 const binaries={{BINS}};
 const resources={{SCRIPTS}};
 const urls=new Map();
 function bytes(path){
   if(!Object.hasOwn(binaries,path))throw Error('Missing local asset '+path);
   const s=atob(binaries[path]),b=new Uint8Array(s.length);
   for(let i=0;i<b.length;i++)b[i]=s.charCodeAt(i);
   return b;
 }
 function scriptURL(name){
   if(!urls.has(name))urls.set(name,URL.createObjectURL(new Blob([resources[name]],{type:'text/javascript'})));
   return urls.get(name);
 }
 // If the local file viewer does not provide workers, execute the identical
 // CPU and event loop in a private closure, yielding between slices.
 function localMachine(){
   const machine={};let alive=true,rx;
   const run=(fn,ms=0)=>window.setTimeout(()=>{if(alive)fn()},ms);
   const send=m=>run(()=>machine.onmessage?.({data:m}));
   const listen=f=>{rx=f};
   machine.terminate=()=>{alive=false};
   machine.postMessage=m=>run(()=>rx(m));
   {{LOCAL_WORKER}}
   return machine;
 }
 function makeWorker(){
   let worker;
   try{worker=new Worker(scriptURL('worker'))}catch{return localMachine()}
   let started=false,init;
   const proxy={
     terminate(){worker.terminate()},
     postMessage(m,t){if(!started&&m.type==='init'){init=m;worker.postMessage(m)}else worker.postMessage(m,t)}
   };
   worker.onmessage=e=>{started=true;init=null;proxy.onmessage?.(e)};
   worker.onerror=e=>{
     if(started||!init){proxy.onerror?.(e);return}
     e.preventDefault();worker.terminate();worker=localMachine();
     worker.onmessage=ev=>proxy.onmessage?.(ev);worker.postMessage(init);init=null;
   };
   return proxy;
 }
 async function digest(data){
   if(globalThis.crypto?.subtle?.digest)return new Uint8Array(await crypto.subtle.digest('SHA-256',data));
   return CPFallback.sha256(data);
 }
 return {bytes,scriptURL,makeWorker,digest,temporary:false};
})();
