/* CePrUgna FILE immutable RC2 experimental LINK v3 endpoint 0x0A.
 * Revisions are ordinary resources with a provenance edge; no new stores.
 * Every resource is addressed by its stable uint32 ID; names are attributes.
 * Requires file_db.js (CePrFileDB) loaded before this module.
 */
(function(root,factory){
 const api=factory();if(typeof module==='object'&&module.exports)module.exports=api;
 else root.FileCore=api;
})(typeof globalThis!=='undefined'?globalThis:this,function(){
'use strict';
const EP=10,VERSION=3,MAX_READ=192,MAX_WRITE=192,MAX_NAME=160,MAX_SIZE=0xffffffff,MAX_ACTIONS=65535,MAX_META_KEY=96,MAX_META_VALUE=128,MAX_META_PAGE=32,MAX_LIST_PAGE=30,MAX_KEY_PAGE=16,MAX_REL_PAGE=16,MAX_REL_TYPE=128;
const OP=Object.freeze({HELLO:1,CREATE:2,WRITE:3,COMMIT:4,OPEN_READ:5,READ:6,CLOSE:7,STAT:8,OPEN_EDIT:9,FIND:10,RENAME:11,DELETE:12,TRUNCATE:13,META_GET:14,META_SET:15,META_FIND:16,NAME_GET:17,LIST:18,META_LIST:19,META_DELETE:20,REL_ADD:21,REL_REMOVE:22,REL_FROM:23,REL_TO:24,META_GET_TYPED:25,META_SET_TYPED:26,META_RANGE:27,SUBJECT_ADD:29,SUBJECT_REMOVE:30,SUBJECT_LIST:31,SUBJECT_FIND:32,CREATE_ORIGINAL:33,SEARCH_PAGE:34,OPEN_REVISION:35,SEARCH_VIEW:36,META_UPDATE:37,SAVE_CATALOG:38,SAVE_LINK:39,RESULT:128});
const STATUS=Object.freeze({OK:0,BAD_REQUEST:1,NOT_FOUND:2,EXISTS:3,BUSY:4,CONFLICT:5,BAD_HANDLE:6,QUOTA:7,IO:8,UNSUPPORTED:9,DISCONNECTED:10,BAD_NAME:11,AMBIGUOUS:12});
const u16=(a,o)=>((a[o]||0)|((a[o+1]||0)<<8))>>>0;
const u32=(a,o)=>((a[o]||0)|((a[o+1]||0)<<8)|((a[o+2]||0)<<16)|((a[o+3]||0)<<24))>>>0;
const le16=n=>[n&255,(n>>>8)&255];
const le32=n=>[n&255,(n>>>8)&255,(n>>>16)&255,(n>>>24)&255];
class FileError extends Error{constructor(code,message){super(message||'FILE error');this.code=code}}
function req(ok,code=STATUS.BAD_REQUEST){if(!ok)throw new FileError(code)}
function asStatus(e){
 if(e instanceof FileError)return e.code;
 if(e?.name==='QuotaExceededError')return STATUS.QUOTA;
 if(e?.name==='ConstraintError')return STATUS.EXISTS;
 return ({NOT_FOUND:2,NO_BLOB:2,CONFLICT:5,HAS_RELATIONS:5,INTEGRITY:8,BAD_ID:1,BAD_NAME:11,BAD_SIZE:1,BAD_BLOB:1,BAD_OFFSET:1,BAD_KEY:1,BAD_VALUE:1,BAD_METADATA:1,BAD_TYPE:1,BAD_RANGE:1,BAD_SUBJECT:1,UNSUPPORTED:9,IMMUTABLE:9})[e?.code]??STATUS.IO;
}
function parseName(a){
 req(a.length>0&&a.length<=MAX_NAME,STATUS.BAD_NAME);
 let s;try{s=new TextDecoder('utf-8',{fatal:true}).decode(a)}catch{throw new FileError(STATUS.BAD_NAME,'UTF-8')}
 req(s.length>0&&!s.includes('\0')&&new TextEncoder().encode(s).length===a.length,STATUS.BAD_NAME);
 return s;
}
function validId(id){req(Number.isInteger(id)&&id>0&&id<=MAX_SIZE)}
const enc=new TextEncoder();
function textBytes(bytes,max){
 req(bytes.length>0&&bytes.length<=max);
 let str;try{str=new TextDecoder('utf-8',{fatal:true}).decode(bytes)}catch{throw new FileError(STATUS.BAD_REQUEST,'Invalid UTF-8')}
 req(str.length>0&&!str.includes('\0')&&enc.encode(str).length===bytes.length);
 return str;
}
function metaKey(bytes){
 const key=textBytes(bytes,MAX_META_KEY);
 req(!key.startsWith('_file.'),STATUS.BAD_REQUEST);
 return key;
}
function metaValue(bytes){
 req(bytes.length<=MAX_META_VALUE);
 let val;try{val=new TextDecoder('utf-8',{fatal:true}).decode(bytes)}catch{throw new FileError(STATUS.BAD_REQUEST,'Invalid UTF-8')}
 req(!val.includes('\0')&&enc.encode(val).length===bytes.length);
 return val;
}

// Numeric values travel as decimal UTF-8 (not lossy U16 or string metadata).
function typedMeta(type,bytes){
 req(type===0||type===1);
 const value=metaValue(bytes);
 if(type===0)return value;
 req(value.length>0&&/^[+-]?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?$/.test(value));
 const n=Number(value);req(Number.isFinite(n));
 return n;
}
function decodedText(bytes,allowEmpty=false,max=MAX_META_KEY){
 if(allowEmpty&&bytes.length===0)return '';
 return textBytes(bytes,max);
}
function applyActions(base,actions){
 let blob=base;
 for(const a of actions){
   if(a.kind==='truncate')blob=blob.slice(0,a.size);
   else blob=new Blob([blob.slice(0,a.offset),a.blob,blob.slice(a.offset+a.blob.size)]);
 }
 return blob;
}
class Service{
 constructor({database,send,trace=()=>{},editMetadata=null,originalMetadata=null,search=null}={}){
   req(database&&typeof database.fileSnapshot==='function');req(typeof send==='function');
   this.database=database;this.search=search;this.editMetadata=editMetadata;this.originalMetadata=originalMetadata;this.send=send;this.trace=trace;this.generation=0;this.nextHandle=1;
   this.handles=new Map();this.work=Promise.resolve();
 }
 // No completed-reply cache: each CePr module numbers FILE requests from 1.
 // request_id correlates a single outstanding request with its result; it is
 // not unique across modules. The current FILE library never retransmits FILE
 // requests automatically, so caching replies across requests is unsafe.
 // Kept as a compatibility no-op for code from the previous RC.
 renewRequestContext(){}
 reset(){
   this.generation++;this.handles.clear();
   // Old asynchronous results are fenced out, keeping new LINK handles safe.
 }
 allocate(h){
   if(this.handles.size>=4)throw new FileError(STATUS.BUSY);
   for(let i=0;i<65535;i++){
     const id=this.nextHandle++;if(this.nextHandle>65535)this.nextHandle=1;
     if(!this.handles.has(id)){this.handles.set(id,h);return id}
   }
   throw new FileError(STATUS.BUSY);
 }
 getHandle(id,kind){const h=this.handles.get(id);req(h&&h.kind===kind,STATUS.BAD_HANDLE);return h}
 result(rid,op,status,data=[]){const payload=Uint8Array.from([...le16(rid),op,status,...data]);req(payload.length<=255);return {endpoint:EP,opcode:OP.RESULT,payload}}
 handle(f){
   if(f.endpoint!==EP)return false;
   if(f.opcode===OP.RESULT)return true;
   const epoch=this.generation,p=f.payload;
   this.work=this.work.catch(()=>{}).then(async()=>{
     if(epoch!==this.generation)return;
     const rid=p.length>=2?u16(p,0):0;
     let reply;
     try{const data=await this.dispatch(f.opcode,p,epoch);reply=this.result(rid,f.opcode,STATUS.OK,data)}
     catch(e){this.trace('FILE v2 op='+f.opcode+' '+(e?.message||e));reply=this.result(rid,f.opcode,asStatus(e))}
     if(epoch!==this.generation)return
     await this.send(reply,()=>epoch===this.generation);
   }).catch(e=>this.trace('FILE v2 reply: '+e.message));
   return true;
 }
 async dispatch(op,p,epoch=this.generation){
   req(p.length>=2&&p.length<=255&&u16(p,0)!==0);
   const db=this.database;
   if(op===OP.SEARCH_PAGE||op===OP.SEARCH_VIEW){
     req(this.search,STATUS.UNSUPPORTED);
     const view=op===OP.SEARCH_VIEW;
     if(view)req(this.search.viewProtocol===1,STATUS.UNSUPPORTED);
     req(p.length>=(view?9:8));const afterId=u32(p,2),limit=p[6];req(limit>=1&&limit<=60);
     const flags=view?p[7]:0;req(flags<=3);const terminal=!!(flags&1),descending=!!(flags&2);
     const expression=textBytes(p.subarray(view?8:7),view?247:248);
     try{this.search.parseExpression(expression)}catch(e){throw new FileError(STATUS.BAD_REQUEST,e.message)}
     let page;try{page=await this.search.queryExpressionPage(db,expression,{afterId,limit,terminal,descending})}catch(e){
       if(/^Package (ID |does not exist)/.test(e.message))throw new FileError(STATUS.BAD_REQUEST,e.message);
       throw e;
     }
     req(epoch===this.generation,STATUS.DISCONNECTED);
     const ids=page.rows.map(r=>r.id);req(ids.length<=limit,STATUS.IO);
     let last=afterId;for(const id of ids){validId(id);req(descending?(last===0||id<last):id>last,STATUS.IO);last=id}
     req(!page.hasMore||(ids.length===limit&&page.nextToken===last),STATUS.IO);
     return [ids.length,...le32(page.hasMore?last:0),...ids.flatMap(le32)];
   }
   if(op===OP.HELLO){req(p.length===2);return [VERSION,MAX_READ,MAX_WRITE,4,1]}
   if(op===OP.CREATE||op===OP.CREATE_ORIGINAL){const name=parseName(p.subarray(2));
     const h={kind:'write',mode:'create',original:op===OP.CREATE_ORIGINAL,name,id:0,base:new Blob([]),size:0,actions:[],metadata:new Map(),metaDeleted:new Set(),stamp:null};
     return [...le16(this.allocate(h)),...le32(0),...le32(0)];
   }
   if(op===OP.OPEN_EDIT)throw new FileError(STATUS.UNSUPPORTED,'Legacy edit disabled; use OPEN_REVISION');
   if(op===OP.OPEN_READ||op===OP.OPEN_REVISION){
     req(p.length===6);const id=u32(p,2);validId(id);
     const snap=await db.fileSnapshot(id);
     req(epoch===this.generation,STATUS.DISCONNECTED);
     req(snap.entry.size<=MAX_SIZE,STATUS.UNSUPPORTED);
     const h={kind:op===OP.OPEN_READ?'read':'write',mode:'revision',id,name:snap.entry.name,
       blob:snap.blob,base:snap.blob,stamp:snap.stamp,size:snap.entry.size,actions:[],metadata:new Map(),metaDeleted:new Set()};
     return [...le16(this.allocate(h)),...le32(id),...le32(h.size)];
   }
   if(op===OP.WRITE){
     req(p.length>=9);const h=this.getHandle(u16(p,2),'write'),offset=u32(p,4),n=p[8];
     req(n<=MAX_WRITE&&p.length===9+n);req(offset<=h.size);req(offset+n<=MAX_SIZE);
     req(h.actions.length<MAX_ACTIONS,STATUS.QUOTA);
     if(n){h.actions.push({kind:'write',offset,blob:new Blob([Uint8Array.from(p.subarray(9))])});h.size=Math.max(h.size,offset+n)}
     return le16(n);
   }
   if(op===OP.TRUNCATE){
     req(p.length===8);const h=this.getHandle(u16(p,2),'write'),size=u32(p,4);
     req(size<=h.size);req(h.actions.length<MAX_ACTIONS,STATUS.QUOTA);
     h.actions.push({kind:'truncate',size});h.size=size;return le32(size);
   }
   // RSAVE opt-in per handle. No side effects until COMMIT.
   if(op===OP.SAVE_CATALOG){
     req(p.length>=6&&p.length<=254);
     const h=this.getHandle(u32(p,2),'write');
     req(h.original||h.mode==='revision');req(!h.save);
     const csv=p.length===6?'':textBytes(p.subarray(6),248);
     req(h.original||!csv);
     h.save={csv,links:[]};return [];
   }
   if(op===OP.SAVE_LINK){
     req(p.length>=12&&p[10]===p.length-11);
     const h=this.getHandle(u32(p,2),'write'),target=u32(p,6);
     validId(target);req(h.save);req(h.save.links.length<8,STATUS.QUOTA);
     const type=textBytes(p.subarray(11),128);
     req(type!=='revision_of'&&type!=='built_from',STATUS.UNSUPPORTED);
     h.save.links.push({type,target});return [];
   }
   if(op===OP.COMMIT){
     req(p.length===4);const h=this.getHandle(u16(p,2),'write');
     const newBlob=applyActions(h.base,h.actions);req(newBlob.size===h.size,STATUS.IO);
     let metadata=Object.fromEntries(h.metadata),deletedKeys=[...h.metaDeleted];
     if(((h.mode==='create'&&h.original)||h.mode==='revision')&&this.originalMetadata){
       metadata=await this.originalMetadata({metadata,deletedKeys});
       req(epoch===this.generation,STATUS.DISCONNECTED);
     }
     const row=h.mode==='create' ? await db.fileCommitCreate(h.name,newBlob,metadata,h.save) :
       await db.publishDerived({parentId:h.id,type:'revision_of',data:newBlob,metadata,deletedKeys,save:h.save});
     h.kind='committed';h.id=row.id;h.actions=[];h.metadata.clear();h.metaDeleted.clear();
     return [...le32(row.id),...le32(row.size)];
   }
   // Direct descriptive metadata mutation; never opens a content handle.
   if(op===OP.META_UPDATE){
     req(p.length>=10);const id=u32(p,2),mode=p[6],kl=p[7],vl=p[8];validId(id);
     req((mode===0||mode===1)&&kl>=1&&kl<=MAX_META_KEY&&vl<=MAX_META_VALUE&&p.length===9+kl+vl);
     const key=metaKey(p.subarray(9,9+kl));
     if(mode===1){req(vl===0);await db.deleteMetadata(id,key);}
     else await db.setMetadata(id,key,metaValue(p.subarray(9+kl)),{textOnly:true});
     return [];
   }
   if(op===OP.META_GET){
     req(p.length>=8);const id=u32(p,2);validId(id);
     const kl=p[6];req(kl>0&&p.length===7+kl);
     const key=metaKey(p.subarray(7));
     const value=await db.getMetadata(id,key);
     req(value!==null,STATUS.NOT_FOUND);
     req(typeof value==='string',STATUS.UNSUPPORTED);
     const b=enc.encode(value);req(b.length<=MAX_META_VALUE,STATUS.UNSUPPORTED);
     return [b.length,...b];
   }
   if(op===OP.META_SET){
     req(p.length>=7);const h=this.getHandle(u16(p,2),'write');
     const kl=p[4],vl=p[5];req(kl>0&&kl<=MAX_META_KEY&&vl<=MAX_META_VALUE&&p.length===6+kl+vl);
     const key=metaKey(p.subarray(6,6+kl)),value=metaValue(p.subarray(6+kl));
     req(h.metadata.has(key)||h.metadata.size<16,STATUS.QUOTA);
     h.metadata.set(key,value);h.metaDeleted.delete(key);return [];
   }
   if(op===OP.META_FIND){
     req(p.length>=10);const afterId=u32(p,2),limit=p[6],kl=p[7],vl=p[8];
     req(limit>=1&&limit<=MAX_META_PAGE&&kl>0&&kl<=MAX_META_KEY&&vl<=MAX_META_VALUE&&p.length===9+kl+vl);
     const key=metaKey(p.subarray(9,9+kl)),value=metaValue(p.subarray(9+kl));
     const ids=await db.findByMetadataPage(key,value,afterId,limit);
     const next=ids.length===limit?ids[ids.length-1]:0;
     return [ids.length,...le32(next),...ids.flatMap(le32)];
   }
   // Native paged directory: ordered by permanent resource ID.
   if(op===OP.LIST){
     req(p.length===7);const after=u32(p,2),limit=p[6];
     req(limit>=1&&limit<=MAX_LIST_PAGE);
     const page=await db.listPage(after,limit);
     for(const r of page.rows){validId(r.id);req(r.size>=0&&r.size<=MAX_SIZE,STATUS.UNSUPPORTED)}
     const next=page.more?page.rows[page.rows.length-1].id:0;
     return [page.rows.length,...le32(next),...page.rows.flatMap(r=>[...le32(r.id),...le32(r.size)])];
   }
   // Metadata catalog returns KEYS only; use META_GET_TYPED for values.
   if(op===OP.META_LIST){
     req(p.length>=8);const id=u32(p,2),limit=p[6],kl=p[7];validId(id);
     req(limit>=1&&limit<=MAX_KEY_PAGE&&kl<=MAX_META_KEY&&p.length===8+kl);
     const after=decodedText(p.subarray(8),true);
     const page=await db.listMetadataKeysPage(id,after,limit);
     return [page.keys.length,page.more?1:0,...page.keys.flatMap(k=>{const b=enc.encode(k);return [b.length,...b]})];
   }
   if(op===OP.META_DELETE){
     req(p.length>=6);const h=this.getHandle(u16(p,2),'write'),kl=p[4];
     req(kl>=1&&kl<=MAX_META_KEY&&p.length===5+kl);
     const key=metaKey(p.subarray(5));
     req(h.metaDeleted.has(key)||h.metaDeleted.size<16,STATUS.QUOTA);
     h.metadata.delete(key);h.metaDeleted.add(key);return [];
   }
   if(op===OP.REL_ADD||op===OP.REL_REMOVE){
     req(p.length>=12);const source=u32(p,2),target=u32(p,6),tl=p[10];
     validId(source);validId(target);req(tl>=1&&tl<=MAX_REL_TYPE&&p.length===11+tl);
     const type=textBytes(p.subarray(11),MAX_REL_TYPE);
     if(op===OP.REL_ADD)await db.addRelation(source,type,target);
     else await db.removeRelation(source,type,target);
     return [];
   }
   if(op===OP.REL_FROM||op===OP.REL_TO){
     req(p.length>=12);const id=u32(p,2),limit=p[6],afterOther=u32(p,7),tl=p[11];
     validId(id);req(limit>=1&&limit<=MAX_REL_PAGE&&tl<=MAX_REL_TYPE&&p.length===12+tl);
     req((tl===0&&afterOther===0)||(tl>0&&afterOther>0));
     const afterType=decodedText(p.subarray(12),true,MAX_REL_TYPE);
     const page=await db.relationPage(id,op===OP.REL_FROM?'out':'in',afterType,afterOther,limit);
     return [page.rows.length,page.more?1:0,...page.rows.flatMap(r=>{
       validId(r.other);const b=enc.encode(r.type);req(b.length>0&&b.length<=MAX_REL_TYPE,STATUS.UNSUPPORTED);
       return [...le32(r.other),b.length,...b];
     })];
   }
   if(op===OP.META_GET_TYPED){
     req(p.length>=8);const id=u32(p,2),kl=p[6];validId(id);
     req(kl>=1&&kl<=MAX_META_KEY&&p.length===7+kl);
     const key=metaKey(p.subarray(7)),value=await db.getMetadata(id,key);
     req(value!==null,STATUS.NOT_FOUND);
     const type=typeof value==='number'?1:0;
     req(type===1||typeof value==='string',STATUS.UNSUPPORTED);
     const bytes=enc.encode(String(value));req(bytes.length<=MAX_META_VALUE,STATUS.UNSUPPORTED);
     return [type,bytes.length,...bytes];
   }
   if(op===OP.META_SET_TYPED){
     req(p.length>=8);const h=this.getHandle(u16(p,2),'write'),type=p[4],kl=p[5],vl=p[6];
     req(kl>=1&&kl<=MAX_META_KEY&&vl<=MAX_META_VALUE&&p.length===7+kl+vl);
     const key=metaKey(p.subarray(7,7+kl)),value=typedMeta(type,p.subarray(7+kl));
     req(h.metadata.has(key)||h.metadata.size<16,STATUS.QUOTA);
     h.metadata.set(key,value);h.metaDeleted.delete(key);return [];
   }
   if(op===OP.META_RANGE){
     req(p.length>=11);const after=u32(p,2),limit=p[6],type=p[7],kl=p[8],al=p[9],bl=p[10];
     req(limit>=1&&limit<=MAX_META_PAGE&&kl>=1&&kl<=MAX_META_KEY&&al<=MAX_META_VALUE&&bl<=MAX_META_VALUE&&p.length===11+kl+al+bl);
     const key=metaKey(p.subarray(11,11+kl)),
       a=typedMeta(type,p.subarray(11+kl,11+kl+al)),
       b=typedMeta(type,p.subarray(11+kl+al));
     req(a<=b);
     const page=await db.findByMetadataRangePage(key,a,b,after,limit);
     const next=page.more?page.ids[page.ids.length-1]:0;
     return [page.ids.length,...le32(next),...page.ids.flatMap(le32)];
   }
   // 28 reserved for experimental NAME_PAGE. Subject mutations commit immediately.
   if(op===OP.SUBJECT_ADD||op===OP.SUBJECT_REMOVE){
     req(p.length>=7&&p.length<=254);const id=u32(p,2);validId(id);
     const subject=textBytes(p.subarray(6),248);
     if(op===OP.SUBJECT_ADD)await db.addSubject(id,subject);
     else await db.removeSubject(id,subject);
     return [];
   }
   if(op===OP.SUBJECT_LIST){
     req(p.length>=8);const id=u32(p,2),limit=p[6],n=p[7];validId(id);
     req(limit>=1&&limit<=16&&n<=128&&p.length===8+n);
     const after=decodedText(p.subarray(8),true,128);
     const page=await db.listSubjectsPage(id,after,limit);
     return [page.subjects.length,page.more?1:0,...page.subjects.flatMap(s=>{const b=enc.encode(s);return [b.length,...b]})];
   }
   if(op===OP.SUBJECT_FIND){
     req(p.length>=8);const after=u32(p,2),limit=p[6];req(limit>=1&&limit<=32);
     const subject=textBytes(p.subarray(7),248);
     const page=await db.findBySubjectPage(subject,after,limit);
     const next=page.more?page.ids[page.ids.length-1]:0;
     return [page.ids.length,...le32(next),...page.ids.flatMap(le32)];
   }
   if(op===OP.READ){
     req(p.length===9);const h=this.getHandle(u16(p,2),'read'),offset=u32(p,4),n=p[8];req(n<=MAX_READ);
     const count=Math.min(n,Math.max(0,h.size-offset));
     const bytes=new Uint8Array(await h.blob.slice(offset,offset+count).arrayBuffer());
     return [bytes.length,offset+bytes.length>=h.size?1:0,...bytes];
   }
   if(op===OP.CLOSE){
     req(p.length===4);const id=u16(p,2);req(this.handles.has(id),STATUS.BAD_HANDLE);
     this.handles.delete(id);return [];
   }
   if(op===OP.STAT){req(p.length===6);const id=u32(p,2);validId(id);
     const row=await db.get(id);req(row,STATUS.NOT_FOUND);req(row.size<=MAX_SIZE,STATUS.UNSUPPORTED);
     return [...le32(id),...le32(row.size)];
   }
   if(op===OP.FIND){const name=parseName(p.subarray(2));const rows=await db.findByName(name);
     req(rows.length,STATUS.NOT_FOUND);req(rows.length===1,STATUS.AMBIGUOUS);
     const row=rows[0];req(row.id<=MAX_SIZE&&row.size<=MAX_SIZE,STATUS.UNSUPPORTED);
     return [...le32(row.id),...le32(row.size)];
   }
   if(op===OP.NAME_GET){
     req(p.length===6);const id=u32(p,2);validId(id);
     const row=await db.get(id);req(row,STATUS.NOT_FOUND);
     if(row.name===null||row.name===undefined)return [0];
     req(typeof row.name==='string',STATUS.IO);
     const bytes=enc.encode(row.name);
     req(bytes.length<=MAX_NAME,STATUS.BAD_NAME);
     return [bytes.length,...bytes];
   }
   if(op===OP.RENAME){req(p.length>6);const id=u32(p,2);validId(id);
     const name=parseName(p.subarray(6));await db.rename(id,name);return [];
   }
   if(op===OP.DELETE){req(p.length===6);const id=u32(p,2);validId(id);
     await db.deleteEntry(id);return [];
   }
   throw new FileError(STATUS.UNSUPPORTED);
 }
}
return {EP,VERSION,OP,STATUS,MAX_READ,MAX_WRITE,FileError,Service,le16,le32,u16,u32};
});
