#!/usr/bin/env node
/* IndexedDB transaction/index model for the additive native API. No browser/hardware claim. */
'use strict';
const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const source=fs.readFileSync(__dirname+'/../browser/file_db.js','utf8');
const {webcrypto}=require('node:crypto');
const range={bound:(low,high,lowOpen=false,highOpen=false)=>({low,high,lowOpen,highOpen}),lowerBound:(low,lowOpen=false)=>({low,lowOpen}),only:(only)=>({only})};
const context={Blob,Promise,Number,Math,TextEncoder,TextDecoder,Uint8Array,crypto:webcrypto,IDBKeyRange:range,globalThis:null};context.globalThis=context;
vm.runInNewContext(source,context,{filename:'file_db.js'});
const {CePrUgnaFileV2}=context.CePrFileDB;
const backupContext={Blob,Promise,Number,Math,TextEncoder,Uint8Array,atob,btoa,crypto:webcrypto,globalThis:null};backupContext.globalThis=backupContext;
vm.runInNewContext(fs.readFileSync(__dirname+'/../browser/database_backup.js','utf8'),backupContext,{filename:'database_backup.js'});
const Backup=backupContext.CePrDatabaseBackup;
function cmp(x,y){if(Array.isArray(x)&&Array.isArray(y)){for(let i=0;i<Math.min(x.length,y.length);i++){const c=cmp(x[i],y[i]);if(c)return c}return Math.sign(x.length-y.length)}if(typeof x!==typeof y)return typeof x==='number'?-1:1;return x<y?-1:x>y?1:0}
function match(k,r){if(!r)return true;if(r.only!==undefined)return cmp(k,r.only)===0;if(r.low!==undefined&&!(cmp(k,r.low)>0||(!r.lowOpen&&cmp(k,r.low)===0)))return false;if(r.high!==undefined&&!(cmp(k,r.high)<0||(!r.highOpen&&cmp(k,r.high)===0)))return false;return true}
const saveKey=x=>JSON.stringify(x);
function cloneStores(store){return Object.fromEntries(Object.entries(store).map(([name,m])=>[name,new Map([...m].map(([k,v])=>[k,{...v}]))]));}
let active=0,blobReads=0,decodes=0,decodeHook=null,failCache=false;
class ObservedBlob extends Blob{async arrayBuffer(){assert.equal(active,0,'BLOB decoded outside transaction');decodes++;if(decodeHook){const h=decodeHook;decodeHook=null;await h()}return super.arrayBuffer()}}
function makeFake(){
 let nextId=65577;
 const store={entries:new Map(),blobs:new Map(),metadata:new Map(),relations:new Map(),subjects:new Map(),search_index:new Map()};
 const keys={entries:r=>r.id,blobs:r=>r.entry_id,metadata:r=>[r.entry_id,r.key],relations:r=>[r.source_id,r.type,r.target_id],subjects:r=>[r.entry_id,r.subject],search_index:r=>r.entry_id};
 function set(table,row){store[table].set(saveKey(keys[table](row)),{...row})}
 function get(table,key){return store[table].get(saveKey(key))}
 function tx(names,mode){active++; let pending=0,aborted=false,ended=false;const before=cloneStores(store);
   const t={oncomplete:null,onabort:null,error:null,objectStoreNames:{contains:n=>names.includes(n)}};
   function done(){if(--pending===0&&!ended)setImmediate(()=>{if(!ended&&pending===0){ended=true;active--;t.oncomplete?.()}})}
   function request(fn){pending++;const r={result:null,onsuccess:null};setImmediate(()=>{if(aborted)return;try{r.result=fn();r.onsuccess?.()}catch(e){t.error=e;t.abort()}if(!aborted)done()});return r}
   function selected(table,index){let records=[...store[table].values()];const keyOf=r=>index==='by_target_type'?[r.target_id,r.type]:index==='by_key_value'?[r.key,r.value]:index==='by_subject'?r.subject:keys[table](r);
     records.sort((a,b)=>cmp(keyOf(a),keyOf(b))||cmp(keys[table](a),keys[table](b)));return {records,keyOf};
   }
   function cursor(table,index,rangeArg){const {records,keyOf}=selected(table,index);let rows=records.filter(x=>match(keyOf(x),rangeArg)),i=0;
     const r={result:null,onsuccess:null};function step(){pending++;setImmediate(()=>{if(aborted)return;try{const row=rows[i];r.result=row?{value:{...row},continue(){i++;step()},continuePrimaryKey(k,p){assert(index);assert(cmp(keyOf(row),k)<0||cmp(keys[table](row),p)<0);do{i++}while(i<rows.length&&(cmp(keyOf(rows[i]),k)<0||(cmp(keyOf(rows[i]),k)===0&&cmp(keys[table](rows[i]),p)<0)));step()},delete(){store[table].delete(saveKey(keys[table](row)))} }:null;r.onsuccess?.()}catch(e){t.error=e;t.abort()}if(!aborted)done()})}step();return r}
   function obj(table,index=null){const {keyOf}=selected(table,index);return {
     get(k){if(table==='blobs')blobReads++;return request(()=>get(table,k)?{...get(table,k)}:undefined)},
     getAll(rangeArg){return request(()=>selected(table,index).records.filter(r=>Array.isArray(rangeArg)?cmp(keyOf(r),rangeArg)===0:match(keyOf(r),rangeArg)).map(r=>({...r})))},
     getKey(r){return request(()=>{const a=selected(table,index).records.find(row=>match(keyOf(row),r));return a?keys[table](a):undefined})},
     index(i){assert(['by_target_type','by_key_value','by_name','by_subject'].includes(i));return obj(table,i)},
     openCursor(r){return cursor(table,index,r)},
     delete(k){assert.equal(mode,'readwrite');return request(()=>store[table].delete(saveKey(k)))},
     clear(){assert.equal(mode,'readwrite');return request(()=>store[table].clear())},
     put(row){assert.equal(mode,'readwrite');return request(()=>{if(failCache&&table==='search_index'&&row.entry_id!==0)throw Error('quota');set(table,row);return keys[table](row)})},
     add(row){return request(()=>{if(table==='entries'&&row.id===undefined)row={...row,id:nextId++};const k=saveKey(keys[table](row));if(store[table].has(k)){const e=new Error('duplicate key');e.name='ConstraintError';throw e}set(table,row);return keys[table](row)})}
   }}
   t.objectStore=table=>{assert(names.includes(table),'transaction scope '+table);return obj(table)};
   t.abort=()=>{if(ended)return;ended=true;active--;aborted=true;for(const table of Object.keys(store))store[table]=before[table];setImmediate(()=>t.onabort?.())};
   setImmediate(()=>{if(!pending&&!ended){ended=true;active--;t.oncomplete?.()}});return t;
 }
 return {store,get,set,transaction:tx,objectStoreNames:{contains:n=>n in store}};
}


const core=require('../browser/file_core.js'), Build=require('../browser/build_core.js'), Compiler=require('../browser/cepr_editor_core.js'), Meta=require('../browser/catalog_metadata.js');
const fake=makeFake(),db=new CePrUgnaFileV2({indexedDB:{}});db.db=async()=>fake;
let reply=null,ops=[];const svc=new core.Service({database:db,editMetadata:a=>Meta.editMetadata(a,{trusted:false}),originalMetadata:a=>Meta.originalMetadata(a,{trusted:false}),send:f=>{reply=f}});
const build=new Build.Service({database:db,compiler:Compiler,send:f=>{reply=f}});
const rl=require('readline').createInterface({input:process.stdin,crlfDelay:Infinity});
(async()=>{for await(const line of rl){try{const x=JSON.parse(line);let result;
if(x.state){const entries=[];for(const r of fake.store.entries.values()){const blob=fake.get('blobs',r.id)?.data;entries.push({...r,data:blob?Buffer.from(await blob.arrayBuffer()).toString('base64'):null,meta:[...fake.store.metadata.values()].filter(v=>v.entry_id===r.id&&v.key!=='_file.etag')});}result={entries,handles:svc.handles.size,ops};}
else if(x.seed){for(const r of x.seed){fake.set('entries',{id:r.id,name:r.name,size:Buffer.byteLength(r.text)});fake.set('blobs',{entry_id:r.id,data:new Blob([r.text])});fake.set('metadata',{entry_id:r.id,key:'content.type',value:r.mime||'text/plain'});fake.set('metadata',{entry_id:r.id,key:'content.charset',value:'utf-8'});}result={ok:true};}
else{const p=Uint8Array.from(x.payload);ops.push([x.ep,x.op]);reply=null;const service=x.ep===10?svc:build;service.handle({endpoint:x.ep,opcode:x.op,payload:p});await service.work;if(!reply)throw Error('no reply');result={ep:reply.endpoint,op:reply.opcode,payload:Array.from(reply.payload)};}
process.stdout.write(JSON.stringify(result)+'\n');}catch(e){process.stdout.write(JSON.stringify({error:e.stack})+'\n')}}})().catch(e=>{console.error(e);process.exit(1)});
