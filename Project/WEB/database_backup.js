/* CRM backup v3: complete authoritative snapshot, derived index rebuilt. */
(function(root){
'use strict';
const FORMAT='CePrUgna.file-database',VERSION=3,SCHEMA=4;
const STORES=['entries','blobs','metadata','relations','subjects','archive_state'];
const validated=new WeakMap();
const MAX_BINARY=64*1024*1024; // RC1 limits: fail rather than create a partial backup.
const MAX_PACKAGE=96*1024*1024;
const MAX_ROWS=250000;
function demand(ok,message){if(!ok)throw Error(message)}
const validId=x=>Number.isSafeInteger(x)&&x>0&&x<=0xffffffff;
const utf8Size=x=>new TextEncoder().encode(x).length;
const normalizedSubject=s=>s.normalize('NFC').toLowerCase().replace(/\s+/gu,' ').trim();
const validSize=x=>Number.isSafeInteger(x)&&x>=0&&x<=MAX_BINARY;
const obj=x=>x&&typeof x==='object'&&!Array.isArray(x);
const exact=(x,keys)=>obj(x)&&Object.keys(x).length===keys.length&&keys.every(k=>Object.hasOwn(x,k));
const compatible=db=>db.objectStoreNames.length===STORES.length+1&&[...STORES,'search_index'].every(n=>db.objectStoreNames.contains(n));
function encode(bytes){
 const chunks=[];
 for(let i=0;i<bytes.length;i+=24576){
  const part=bytes.subarray(i,i+24576);let s='';
  for(let j=0;j<part.length;j++)s+=String.fromCharCode(part[j]);
  chunks.push(btoa(s));
 }
 return chunks.join('');
}
function decode(text,size){
 demand(typeof text==='string'&&text.length%4===0&&/^[A-Za-z0-9+/]*={0,2}$/.test(text),'Invalid base64 BLOB');
 const len=Math.floor(text.length/4)*3-(text.endsWith('==')?2:text.endsWith('=')?1:0);
 demand(len===size,'BLOB length mismatch');
 const bytes=new Uint8Array(size);let pos=0;
 for(let i=0;i<text.length;i+=32768){
  const part=atob(text.slice(i,i+32768));
  for(let j=0;j<part.length;j++)bytes[pos++]=part.charCodeAt(j);
 }
 demand(pos===size,'Truncated BLOB');return bytes;
}
async function digest(text){
 demand(root.crypto?.subtle?.digest,'SHA-256 requires localhost or HTTPS');
 const bytes=new TextEncoder().encode(text);
 const sha=await root.crypto.subtle.digest('SHA-256',bytes);
 return Array.from(new Uint8Array(sha),b=>b.toString(16).padStart(2,'0')).join('');
}
function validateRows(data,checkBinary){
 demand(exact(data,STORES)&&STORES.every(k=>Array.isArray(data[k])),'Missing FILE database stores');
 demand(data.archive_state.length===1 && exact(data.archive_state[0],['key','value']) && data.archive_state[0].key==='high_id' && Number.isSafeInteger(data.archive_state[0].value) && data.archive_state[0].value>=0 && data.archive_state[0].value<=0xffffffff,'Invalid archive allocator');
 const high=data.archive_state[0].value;
 const total=STORES.reduce((sum,k)=>sum+data[k].length,0);
 demand(total<=MAX_ROWS,'Database exceeds the RC1 limit of '+MAX_ROWS+' records');
 const ids=new Set(),bids=new Set(),metadataKeys=new Set(),relationKeys=new Set(),subjectKeys=new Set();
 let bytes=0;
 for(const row of data.entries){
  demand(exact(row,['id','name','size'])&&validId(row.id)&&row.id<=high,'Invalid entry ID or allocator below existing ID');
  demand(typeof row.name==='string'&&row.name.length>0&&utf8Size(row.name)<=160&&!row.name.includes('\0'),'Invalid entry name');
  demand(validSize(row.size),'Invalid entry size (RC1 supports at most 64 MiB total)');
  demand(!ids.has(row.id),'Duplicate entry #'+row.id);ids.add(row.id);
 }
 const sizes=new Map(data.entries.map(e=>[e.id,e.size]));
 for(const row of data.blobs){
  demand(exact(row,['entry_id','mediaType','encoding','data'])&&validId(row.entry_id)&&ids.has(row.entry_id),'Orphan or invalid BLOB');
  demand(!bids.has(row.entry_id),'Duplicate BLOB for #'+row.entry_id);bids.add(row.entry_id);
  demand(typeof row.mediaType==='string'&&row.mediaType.length<=255,'Invalid BLOB media type');
  demand(row.encoding==='base64'&&typeof row.data==='string','Invalid BLOB encoding');
  const size=sizes.get(row.entry_id);
  demand(validSize(size),'Invalid BLOB size');
  if(checkBinary){
   const encodedSize=Math.floor(row.data.length/4)*3-(row.data.endsWith('==')?2:row.data.endsWith('=')?1:0);
   demand(encodedSize===size,'BLOB size mismatch for #'+row.entry_id);
  }
  bytes+=size;
  demand(bytes<=MAX_BINARY,'Database BLOBs exceed the 64 MiB RC1 limit');
 }
 for(const row of data.entries)demand(bids.has(row.id),'Missing BLOB for #'+row.id);
 for(const row of data.metadata){
  demand(exact(row,['entry_id','key','value'])&&validId(row.entry_id)&&ids.has(row.entry_id),'Orphan or invalid metadata');
  demand(typeof row.key==='string'&&utf8Size(row.key)>0&&utf8Size(row.key)<=96&&!row.key.includes('\0'),'Invalid metadata key');
  demand((typeof row.value==='string'&&!row.value.includes('\0')||typeof row.value==='number'&&Number.isFinite(row.value))&&utf8Size(String(row.value))<=128,'Invalid typed metadata value');
  const key=JSON.stringify([row.entry_id,row.key]);
  demand(!metadataKeys.has(key),'Duplicate metadata row');metadataKeys.add(key);
 }
 for(const row of data.relations){
  demand(exact(row,['source_id','type','target_id'])&&validId(row.source_id)&&ids.has(row.source_id)&&validId(row.target_id)&&ids.has(row.target_id),'Dangling relation');
  demand(typeof row.type==='string'&&utf8Size(row.type)>0&&utf8Size(row.type)<=128&&!row.type.includes('\0'),'Invalid relation type');
  if(['revision_of','built_from'].includes(row.type)) demand(row.source_id>row.target_id,'Invalid provenance direction');
  const key=JSON.stringify([row.source_id,row.type,row.target_id]);
  demand(!relationKeys.has(key),'Duplicate relation row');relationKeys.add(key);
 }
 for(const row of data.subjects){
  demand(exact(row,['entry_id','subject'])&&validId(row.entry_id)&&ids.has(row.entry_id),'Orphan or invalid subject');
  demand(typeof row.subject==='string'&&row.subject===normalizedSubject(row.subject)&&utf8Size(row.subject)>0&&utf8Size(row.subject)<=128&&!row.subject.includes('\0'),'Invalid or noncanonical subject');
  const key=JSON.stringify([row.entry_id,row.subject]);
  demand(!subjectKeys.has(key),'Duplicate subject');subjectKeys.add(key);
 }
 return {entries:data.entries.length,blobs:data.blobs.length,metadata:data.metadata.length,relations:data.relations.length,subjects:data.subjects.length,binaryBytes:bytes,highId:high};
}
async function snapshot(volume){
 const db=await volume.db();
 demand(compatible(db),'Incompatible archive schema');
 return new Promise((resolve,reject)=>{
  let tx,reason=null,blobBytes=0,rows=0;
  const data={entries:[],blobs:[],metadata:[],relations:[],subjects:[],archive_state:[]};
  try{tx=db.transaction(STORES,'readonly')}catch(e){reject(e);return}
  const fail=e=>{reason=e;try{tx.abort()}catch{}};
  tx.onabort=()=>reject(reason||tx.error||Error('Snapshot aborted'));
  tx.oncomplete=()=>resolve(data);
  for(const name of STORES){
   const request=tx.objectStore(name).openCursor();
   request.onsuccess=()=>{
    try{
     const cursor=request.result;if(!cursor)return;
     const row=cursor.value;rows++;
     demand(rows<=MAX_ROWS,'Too many database rows for RC1 backup');
     if(name==='blobs'){
      demand(row.data instanceof Blob,'Corrupt BLOB in database');
      blobBytes+=row.data.size;
      demand(blobBytes<=MAX_BINARY,'Database BLOBs exceed the 64 MiB RC1 limit');
      data.blobs.push({entry_id:row.entry_id,blob:row.data});
     }else data[name].push(row);
     cursor.continue();
    }catch(e){fail(e)}
   };
  }
 });
}
async function exportDatabase(volume){
 const source=await snapshot(volume); // Single transaction: consistent across all authoritative stores.
 const data={entries:source.entries.map(e=>({id:e.id,name:e.name,size:e.size})),blobs:[],metadata:source.metadata.map(m=>({entry_id:m.entry_id,key:m.key,value:m.value})),relations:source.relations.map(r=>({source_id:r.source_id,type:r.type,target_id:r.target_id})),subjects:source.subjects.map(s=>({entry_id:s.entry_id,subject:s.subject})),archive_state:source.archive_state.map(s=>({key:s.key,value:s.value}))};
 for(const b of source.blobs){
  const bytes=new Uint8Array(await b.blob.arrayBuffer());
  data.blobs.push({entry_id:b.entry_id,mediaType:b.blob.type||'',encoding:'base64',data:encode(bytes)});
 }
 const counts=validateRows(data,true);
 const body=JSON.stringify(data);
 const packageObject={format:FORMAT,version:VERSION,schema:SCHEMA,sha256:await digest(body),data};
 const text=JSON.stringify(packageObject)+'\n';
 const blob=new Blob([text],{type:'application/json'});
 demand(blob.size<=MAX_PACKAGE,'Database backup exceeds the 96 MiB RC1 JSON limit');
 return {blob,counts};
}
async function parseDatabase(text){
 demand(typeof text==='string'&&new TextEncoder().encode(text).length<=MAX_PACKAGE,'Database backup exceeds the 96 MiB RC1 limit');
 let pack;try{pack=JSON.parse(text)}catch(e){throw Error('Invalid JSON backup: '+e.message)}
 demand(obj(pack)&&pack.format===FORMAT&&pack.version===VERSION&&pack.schema===SCHEMA,'Unsupported FILE database backup format or schema');
 demand(typeof pack.sha256==='string'&&/^[0-9a-f]{64}$/.test(pack.sha256),'Missing database SHA-256');
 const data=pack.data;
 demand(obj(data),'Missing database payload');
 const actual=await digest(JSON.stringify(data));
 demand(actual===pack.sha256,'SHA-256 mismatch: database backup is corrupt or modified');
 const counts=validateRows(data,true);
 const restoredBlobs=[],sizes=new Map(data.entries.map(e=>[e.id,e.size]));
 for(const b of data.blobs){
  const size=sizes.get(b.entry_id);
  restoredBlobs.push({entry_id:b.entry_id,data:new Blob([decode(b.data,size)],{type:b.mediaType})});
 }
 const handle=Object.freeze({counts:Object.freeze({...counts})});
 validated.set(handle,{entries:data.entries,blobs:restoredBlobs,metadata:data.metadata,relations:data.relations,subjects:data.subjects,archive_state:data.archive_state});
 return handle;
}
function token(){
 demand(root.crypto?.getRandomValues,'Secure random generator unavailable');
 const bytes=new Uint8Array(16);root.crypto.getRandomValues(bytes);
 return Array.from(bytes,b=>b.toString(16).padStart(2,'0')).join('');
}
async function countCurrent(volume){
 const db=await volume.db();
 demand(compatible(db),'Incompatible archive schema');
 return new Promise((resolve,reject)=>{
  const tx=db.transaction(['entries'],'readonly');let count=0;
  const req=tx.objectStore('entries').count();req.onsuccess=()=>{count=req.result};
  tx.oncomplete=()=>resolve(count);tx.onabort=()=>reject(tx.error||Error('Count aborted'));
 });
}
async function replaceDatabase(volume,parsed){
 const records=validated.get(parsed);
 demand(records,'No validated database backup selected');
 // A restore replaces the complete archive. Caller must quiesce all sessions.
 const db=await volume.db();
 demand(compatible(db),'Incompatible archive schema');
 return new Promise((resolve,reject)=>{
  let tx,reason=null;
  const derived=db.objectStoreNames?.contains('search_index');
  const writeStores=derived?[...STORES,'search_index']:STORES;
  try{
   try{tx=db.transaction(writeStores,'readwrite',{durability:'strict'})}
   catch{tx=db.transaction(writeStores,'readwrite')}
  }catch(e){reject(e);return}
  const fail=e=>{reason=e;try{tx.abort()}catch{}};
  tx.onabort=()=>reject(reason||tx.error||Error('Database restore aborted; original database retained'));
  tx.oncomplete=()=>resolve(parsed.counts);
  // Clear all stores before inserting any rows; transaction is all-or-nothing.
  const clearRequests=writeStores.map(name=>tx.objectStore(name).clear());
  clearRequests[clearRequests.length-1].onsuccess=()=>{
   try{
    if(derived)tx.objectStore('search_index').put({entry_id:0,epoch:token()});
    const queue=STORES.flatMap(name=>records[name].map(row=>({name,row})));
    let offset=0;
    function batch(){
     try{
      const until=Math.min(queue.length,offset+200);
      let last=null;
      for(;offset<until;offset++)last=tx.objectStore(queue[offset].name).add(queue[offset].row);
      if(offset<queue.length&&last)last.onsuccess=batch;
     }catch(e){fail(e)}
    }
    batch();
   }catch(e){fail(e)}
  };
 });
}
root.CePrDatabaseBackup=Object.freeze({FORMAT,VERSION,MAX_PACKAGE,MAX_BINARY,exportDatabase,parseDatabase,replaceDatabase,countCurrent});
})(typeof globalThis!=='undefined'?globalThis:this);
