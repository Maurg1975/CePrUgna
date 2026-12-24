'use strict';
async function metadataCases({v,rpc,test,eq,ok,STATUS,OP,le32}){
 const enc=s=>Array.from(new TextEncoder().encode(s));
 const arg=(id,mode,k,value='')=>{let a=enc(k),b=enc(value);return [...le32(id),mode,a.length,b.length,...a,...b]};
 let a,b;
 const update=(id,mode,k,val='',status=STATUS.OK)=>rpc(OP.META_UPDATE,arg(id,mode,k,val),status);
 const content=async id=>await (await v.getBlob(id)).text();
 await test('direct metadata update on exact linked ID, no revision or content change',async()=>{a=await v.create({name:'crm-meta',data:new Blob(['original']),metadata:{'content.type':'text/plain'}});b=await v.publishDerived({parentId:a.id,type:'revision_of',data:new Blob(['child'])});const n=(await v.list()).length;await update(a.id,0,'author','Ada');await update(a.id,0,'author','Grace');eq(await v.getMetadata(a.id,'author'),'Grace');eq(await v.getMetadata(b.id,'author'),null);eq((await v.list()).length,n);eq(await content(a.id),'original');eq(await content(b.id),'child');ok((await v.relationsTo(a.id)).some(e=>e.source_id===b.id&&e.type==='revision_of'))});
 await test('delete key and empty text value without publishing',async()=>{const n=(await v.list()).length;await update(a.id,0,'x','');eq(await v.getMetadata(a.id,'x'),'');await update(a.id,1,'author');await update(a.id,1,'author');eq(await v.getMetadata(a.id,'author'),null);eq((await v.list()).length,n);eq(await content(a.id),'original')});
 await test('numeric metadata cannot be overwritten by text editor',async()=>{await v.setMetadata(a.id,'number',42);await update(a.id,0,'number','43',STATUS.CONFLICT);eq(await v.getMetadata(a.id,'number'),42);await update(a.id,1,'number');eq(await v.getMetadata(a.id,'number'),null)});
 await test('invalid or reserved metadata rejects and absent resource rejects',async()=>{await update(a.id,0,'_file.etag','forged',STATUS.BAD_REQUEST);await update(a.id,1,'x','unexpected',STATUS.BAD_REQUEST);await update(a.id,3,'x','',STATUS.BAD_REQUEST);await update(0xfffffffe,0,'x','no',STATUS.NOT_FOUND);await update(0xfffffffe,1,'x','',STATUS.NOT_FOUND);eq(await v.getMetadata(a.id,'x'),'')});
 await test('rename and metadata preserve resource graph and content',async()=>{await rpc(OP.RENAME,[...le32(a.id),...enc('renamed')]);eq((await v.get(a.id)).name,'renamed');eq(await content(a.id),'original');ok((await v.relationsTo(a.id)).some(e=>e.source_id===b.id));await rpc(OP.DELETE,le32(a.id),STATUS.CONFLICT)});
 await test('metadata operations cannot resurrect deleted resource',async()=>{const p=await v.create({name:'meta-race'});await v.deleteEntry(p.id);await update(p.id,0,'key','v',STATUS.NOT_FOUND);await update(p.id,1,'key','',STATUS.NOT_FOUND);eq((await v.listMetadata(p.id)).length,0)});
}
if(typeof module!=='undefined')module.exports=metadataCases;
