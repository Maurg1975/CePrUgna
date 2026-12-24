/* Shared cases: real IndexedDB in browser, FIFO model under Node. */
async function backupCases({v,backup,search,test,eq,ok,injectFailure}){
 const b=s=>new Blob([s]);
 const dump=async()=>JSON.parse(await (await backup.exportDatabase(v)).blob.text());
 const sign=async p=>{const hash=await crypto.subtle.digest('SHA-256',new TextEncoder().encode(JSON.stringify(p.data)));p.sha256=Array.from(new Uint8Array(hash),x=>x.toString(16).padStart(2,'0')).join('');return JSON.stringify(p)};
 const reject=async fn=>{let failed=false;try{await fn()}catch{failed=true}ok(failed,'Expected rejection')};
 let a,c,d,bin,deleted,saved,handle;
 await test('backup empty archive includes allocator zero',async()=>{const p=await dump();eq(p.data.archive_state,[{key:'high_id',value:0}]);eq(p.data.entries,[]);await backup.parseDatabase(JSON.stringify(p))});
 await test('snapshot all authoritative stores including empty Blob and deleted highest ID',async()=>{
   a=await v.fileCommitCreate('hello.cepr',b('old text'),{'content.type':'text/plain','author':'Maurizio','number':42});
   c=await v.publishDerived({parentId:a.id,type:'revision_of',data:b('new text')});
   d=await v.publishDerived({parentId:a.id,type:'revision_of',data:b('other branch')});
   bin=await v.publishDerived({parentId:c.id,type:'built_from',name:'hello.bin',data:new Blob([Uint8Array.of(0,255,42)],{type:'application/octet-stream'})});
   await v.addRelation(d.id,'ordinary',bin.id);await v.addSubject(a.id,'Demo');await v.create({name:'empty'});
   deleted=await v.create({name:'deleted highest'});await v.deleteEntry(deleted.id);
   saved=await dump();eq(saved.data.archive_state,[{key:'high_id',value:deleted.id}]);ok(!saved.data.entries.some(x=>x.id===deleted.id));eq(saved.data.entries.length,5);eq(saved.data.blobs.length,5);eq(saved.data.relations.length,4);eq(saved.data.subjects.length,1);
   handle=await backup.parseDatabase(JSON.stringify(saved));eq(handle.counts.highId,deleted.id);
 });
 await test('checksum, legacy format, missing allocator, orphan and provenance validation',async()=>{
   const clone=()=>JSON.parse(JSON.stringify(saved));let p=clone();p.data.entries[0].name='changed';await reject(()=>backup.parseDatabase(JSON.stringify(p)));
   p=clone();p.version=2;await reject(()=>backup.parseDatabase(JSON.stringify(p)));
   const mutations=[p=>delete p.data.archive_state,p=>p.data.archive_state[0].value=0,p=>p.data.archive_state.push({key:'high_id',value:8}),p=>p.data.blobs=p.data.blobs.filter(x=>x.entry_id!==p.data.entries.find(e=>e.size===0).id),p=>p.data.relations[0].target_id=999999,p=>{const r=p.data.relations.find(r=>r.type==='revision_of');[r.target_id,r.source_id]=[r.source_id,r.target_id]}];
   for(const mutate of mutations){p=clone();mutate(p);const signed=await sign(p);await reject(()=>backup.parseDatabase(signed))}
 });
 await test('validated handle cannot be forged or mutated',async()=>{ok(Object.isFrozen(handle)&&Object.isFrozen(handle.counts));await reject(()=>backup.replaceDatabase(v,{counts:handle.counts}));eq((await dump()).data,saved.data)});
 await test('restore exactly replays allocator and all authoritative rows, invalidates SEARCH',async()=>{
   const transient=await v.create({name:'transient',data:b('later history'),metadata:{'content.type':'text/plain'}});eq(transient.id,deleted.id+1);
   await v.rename(a.id,'renamed');await v.setMetadata(a.id,'author','changed');await v.removeRelation(d.id,'ordinary',bin.id);await v.addSubject(c.id,'new subject');
   const q=async s=>Array.from((await search.queryExpressionPage(v,`content:"${s}"`,{limit:32})).rows,r=>r.id);
   eq(await q('later history'),[transient.id]);await backup.replaceDatabase(v,handle);eq((await dump()).data,saved.data);eq(await q('later history'),[]);eq(await q('new text'),[c.id]);
   const next=await v.create({name:'new timeline',data:b('replacement'),metadata:{'content.type':'text/plain'}});eq(next.id,transient.id);eq(await (await v.getBlob(next.id)).text(),'replacement');eq(await q('later history'),[]);
 });
 await test('restore failure rolls back every authoritative store and allocator',async()=>{const before=await dump();await injectFailure(async()=>await reject(()=>backup.replaceDatabase(v,handle)));eq((await dump()).data,before.data)});
 await test('backup of empty archive with nonzero allocator resumes exact next ID',async()=>{
   const p=await dump();const h=p.data.archive_state[0].value;for(const k of ['entries','blobs','metadata','relations','subjects'])p.data[k]=[];
   const empty=await backup.parseDatabase(await sign(p));await backup.replaceDatabase(v,empty);eq((await dump()).data.archive_state,[{key:'high_id',value:h}]);eq((await dump()).data.entries,[]);eq((await v.create({name:'after empty'})).id,h+1);
 });
 await test('allocator exhaustion survives restore and rejects create atomically',async()=>{const p=await dump();p.data.archive_state[0].value=0xffffffff;await backup.replaceDatabase(v,await backup.parseDatabase(await sign(p)));const before=await dump();await reject(()=>v.create({name:'overflow'}));eq((await dump()).data,before.data)});
}
if(typeof module!=='undefined')module.exports=backupCases;
