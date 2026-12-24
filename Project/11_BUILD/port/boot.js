(async()=>{
 const el=id=>document.getElementById(id);
 function probe(factory){
   return new Promise((ok,fail)=>{
     const name='CePrUgna_Portable_probe_'+Date.now()+'_'+Math.random();
     const request=factory.open(name,1);
     request.onupgradeneeded=()=>request.result.createObjectStore('check');
     request.onerror=()=>fail(request.error);
     request.onsuccess=()=>{
       const db=request.result;
       const cleanup=()=>{db.close();factory.deleteDatabase(name)};
       try{
         const tx=db.transaction('check','readwrite'),os=tx.objectStore('check');
         tx.onabort=()=>{cleanup();fail(tx.error)};
         os.add(new Blob(['test']),1);const read=os.get(1);
         tx.oncomplete=()=>{cleanup();read.result?.size===4?ok():fail(Error('Blob unavailable'))};
       }catch(e){cleanup();fail(e)}
     }
   });
 }
 try{
   try{
     const factory=window.indexedDB,range=window.IDBKeyRange;
     if(!range||!factory)throw Error('Storage disabled');
     await Promise.race([probe(factory),new Promise((_,fail)=>setTimeout(()=>fail(Error('timeout')),4800))]);
     PV.db=factory;PV.range=range;
   }catch{
     PV.db=CPFallback.indexedDB;PV.range=CPFallback.IDBKeyRange;PV.temporary=true;
   }
   for(const node of document.querySelectorAll('script[data-pv-code]')){
     const s=document.createElement('script');s.textContent=node.textContent;node.replaceWith(s);
   }
   await fileVolume.db();
   await portableStart();
 }catch(e){
   el('pvInfo').textContent='Could not start CePrUgna. Open the downloaded file in Chrome or another up-to-date browser.';
   el('pvWarning').textContent=String(e.message||e);
 }
})();
