// Only the exported client and its own icons belong in this cache.
const base=self.registration.scope,prefix='CePrUgna-350:'+base+':',key=prefix+JSON.stringify(files);
self.addEventListener('install',e=>e.waitUntil((async()=>{
 const cache=await caches.open(key);
 for(const [name,expected] of Object.entries(files)){
  const url=new URL(name,base);
  const r=await fetch(url,{cache:'reload'});
  if(!r.ok)throw Error('Missing '+name);
  const digest=await crypto.subtle.digest('SHA-256',await r.clone().arrayBuffer());
  if(Array.from(new Uint8Array(digest),c=>c.toString(16).padStart(2,'0')).join('')!==expected)throw Error('Invalid '+name);
  await cache.put(url,r);
 }
})()));
self.addEventListener('activate',e=>e.waitUntil((async()=>{
 for(const old of await caches.keys())if(old.startsWith(prefix)&&old!==key)await caches.delete(old);
 await self.clients.claim();
})()));
self.addEventListener('fetch',e=>{
 if(e.request.method!=='GET'||!e.request.url.startsWith(base))return;
 const path=e.request.url.slice(base.length).split('?')[0]||'index.html';
 if(!Object.hasOwn(files,path))return;
 e.respondWith(caches.open(key).then(async c=>(await c.match(new URL(path,base)))||fetch(e.request)));
});
