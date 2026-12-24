/* CAT-008/009/010: host-side policy, not a storage or protocol extension. */
(function(root,factory){const api=factory();if(typeof module==='object'&&module.exports)module.exports=api;else root.CePrCatalogMetadata=api;})(globalThis,function(){
'use strict';
const CHUNK=1024*1024;
function iso(ms){if(typeof ms!=='number'||!Number.isFinite(ms))return null;const date=new Date(ms);return Number.isFinite(date.getTime())?date.toISOString():null;}
function clockDate(trusted,now=Date.now){return trusted?iso(now()):null;}
function generatedDates(trusted,now=Date.now){const stamp=clockDate(trusted,now);return stamp?{'content.created':stamp,'content.modified':stamp}:{};}
async function validUtf8Text(blob){
 const decoder=new TextDecoder('utf-8',{fatal:true});
 try{for(let offset=0;offset<blob.size;offset+=CHUNK){const data=await blob.slice(offset,offset+CHUNK).arrayBuffer();if(decoder.decode(data,{stream:true}).includes('\0'))return false;}return !decoder.decode().includes('\0');}catch(e){if(e instanceof TypeError)return false;throw e;}
}
async function importMetadata(file,{useReportedModified=true}={}){
 const metadata={};
 if(file.type)metadata['content.type']=file.type;
 if(useReportedModified){const stamp=iso(file.lastModified);if(stamp)metadata['content.modified']=stamp;}
 // Only assert UTF-8 compatibility for a declared textual MIME and verified bytes.
 const mime=(file.type||'').split(';')[0].trim().toLowerCase();
 const charset=/;\s*charset\s*=\s*"?([^;"\s]+)/i.exec(file.type||'');
 if(mime.startsWith('text/')&&(!charset||/^utf-8$/i.test(charset[1]))&&await validUtf8Text(file))metadata['content.charset']='utf-8';
 return metadata;
}
async function sameBytes(a,b,isCurrent=()=>true){
 if(a.size!==b.size)return false;
 for(let offset=0;offset<a.size;offset+=CHUNK){
  if(!isCurrent())throw new Error('Session changed during content comparison');
  const [x,y]=await Promise.all([a.slice(offset,offset+CHUNK).arrayBuffer(),b.slice(offset,offset+CHUNK).arrayBuffer()]);
  const u=new Uint8Array(x),v=new Uint8Array(y);for(let i=0;i<u.length;i++)if(u[i]!==v[i])return false;
 }
 return true;
}
async function editMetadata({base,blob,metadata,deletedKeys,hasActions,isCurrent=()=>true},{trusted=false,now=Date.now}={}){
 // Explicit application metadata wins. No change for metadata-only commits,
 // identical saves, or rename (which never calls this policy).
 const key='content.modified';
 if(!hasActions||Object.hasOwn(metadata,key)||deletedKeys.includes(key)||await sameBytes(base,blob,isCurrent))return {metadata,deletedKeys};
 const stamp=clockDate(trusted,now);
 if(stamp)return {metadata:{...metadata,[key]:stamp},deletedKeys};
 // The previous timestamp no longer describes the new bytes. Omit it rather than invent a time.
 return {metadata,deletedKeys:[...deletedKeys,key]};
}
// Only for an explicitly original creation. Preserve application values and deletions.
function originalMetadata({metadata,deletedKeys},{trusted=false,now=Date.now}={}){
 const result={...metadata};
 for(const [key,value] of Object.entries(generatedDates(trusted,now)))if(!Object.hasOwn(result,key)&&!deletedKeys.includes(key))result[key]=value;
 return result;
}
return Object.freeze({iso,generatedDates,importMetadata,editMetadata,sameBytes,originalMetadata});
});
