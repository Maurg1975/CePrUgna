async function saveCases({v,w,test,snapshot,rpc,write,commit,open}){
 const start=async (name='save-check')=>u16(await rpc(OP.CREATE_ORIGINAL,enc(name)),0);
 const close=h=>rpc(OP.CLOSE,le16(h));
 const stage=(h,csv='',status)=>rpc(OP.SAVE_CATALOG,[...le32(h),...enc(csv)],status);
 const link=(h,id,t='see_also',status)=>rpc(OP.SAVE_LINK,[...le32(h),...le32(id),enc(t).length,...enc(t)],status);
 async function failed(h,status){
   const before=await snapshot();
   await rpc(OP.COMMIT,le16(h),status);
   await close(h);eq(await snapshot(),before);
 }
 let orig,tip;
 await test('RSAVE staging and cancellation leave every store untouched',async()=>{
   const before=await snapshot(),h=await start();
   await stage(h,'one, two');await write(h,'draft');eq(await snapshot(),before);
   await close(h);eq(await snapshot(),before);
 });
 await test('RSAVE normalizes CSV and publishes searchable metadata',async()=>{
   const h=await start(),k=enc('resource.description'),d=enc('RSAVE demo');
   await stage(h,'   , città, CITTÀ, città,  Due   parole, ,');
   await rpc(OP.META_SET,[...le16(h),k.length,d.length,...k,...d]);await write(h,'content');
   orig=await commit(h);await close(h);
   eq(await v.listSubjects(orig),['città','due parole']);
   const r=await CePrSearch.queryExpressionPage(v,'subject:"città" AND meta:"resource.description"="RSAVE demo"');
   eq(r.rows.map(x=>x.id),[orig]);
 });
 await test('RSAVE revision inherits description and subjects with separate provenance',async()=>{
   const h=await open(orig);
   await stage(h);await link(h,orig);tip=await commit(h);await close(h);
   eq(await v.listSubjects(tip),await v.listSubjects(orig));
   eq(await v.getMetadata(tip,'resource.description'),'RSAVE demo');
   eq((await v.relationsFrom(tip)).map(r=>[r.type,r.target_id]),[['revision_of',orig],['see_also',orig]]);
 });
 await test('RSAVE protects provenance and validates handle, order and length',async()=>{
   const h=await start();await link(h,orig,'x',STATUS.BAD_REQUEST);
   await stage(h);await stage(h,'x',STATUS.BAD_REQUEST);
   await link(h,orig,'revision_of',STATUS.UNSUPPORTED);await link(h,orig,'built_from',STATUS.UNSUPPORTED);
   await close(h);await stage(h,'',STATUS.BAD_HANDLE);
 });
 await test('RSAVE rejects whitespace names and excessive subject bytes',async()=>{
   let h=await start('   ');await stage(h);await failed(h,STATUS.BAD_NAME);
   h=await start();await stage(h,'è'.repeat(65));await failed(h,STATUS.BAD_REQUEST);
 });
 await test('RSAVE caller links support 8 targets and cancel safely',async()=>{
   const h=await start();await stage(h);
   for(let i=0;i<8;i++)await link(h,orig,'type'+i);
   await link(h,orig,'overflow',STATUS.QUOTA);await close(h);
 });
 await test('RSAVE target deleted from second tab rolls back all stores',async()=>{
   const t=await v.create({name:'disappearing'}),h=await start();await stage(h,'test');
   await link(h,t.id);await write(h,'abc');await w.deleteEntry(t.id);await failed(h,STATUS.NOT_FOUND);
 });
 await test('RSAVE duplicate edge rolls back revision, subjects and ID counter',async()=>{
   const h=await open(orig);await stage(h);await link(h,tip);await link(h,tip);await failed(h,STATUS.EXISTS);
 });
 await test('RSAVE injected relation write failure rolls back create and revision',async()=>{
   for(const h of [await start(),await open(orig)]){
     await stage(h);await write(h,'abc');await link(h,tip);
     const original=IDBObjectStore.prototype.add;
     IDBObjectStore.prototype.add=function(row,...args){
       if(this.name==='relations')throw new DOMException('Injected storage failure','QuotaExceededError');
       return original.call(this,row,...args);
     };
     try{await failed(h,STATUS.QUOTA)}finally{IDBObjectStore.prototype.add=original}
   }
 });
}
