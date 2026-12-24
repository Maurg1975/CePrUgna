/* BUILD 0.4.0 RC1 - extended opcode 4. Legacy opcode 3 keeps its CPM6 contract. */
(function(root,factory){
  const api=factory();
  if(typeof module==='object' && module.exports)module.exports=api;
  else root.BuildCore=api;
})(typeof globalThis!=='undefined'?globalThis:this,function(){
'use strict';
const EP=11,LEGACY_REQUEST=1,REQUEST=3,LOAD_REQUEST=2,RESULT=128,LOAD_RESULT=129,MAX_SOURCE=32*1024*1024,READ_CHUNK=64*1024,MAX_BINARY=8*1024*1024,MAX_DIAG=160;
const STATUS=Object.freeze({OK:0,BAD_REQUEST:1,NOT_FOUND:2,NOT_TEXT:3,COMPILE_ERROR:4,STORAGE_ERROR:5,UNSUPPORTED:6,DISCONNECTED:7,BUSY:8});
const u16=(b,o)=>b[o]|(b[o+1]<<8);
const u32=(b,o)=>(b[o]|(b[o+1]<<8)|(b[o+2]<<16)|(b[o+3]<<24))>>>0;
const le16=n=>[n&255,n>>>8&255],le32=n=>[n&255,n>>>8&255,n>>>16&255,n>>>24&255];
const encoder=new TextEncoder();
function trimmedDiag(value){
  const text=String(value||'').replace(/[\x00-\x08\x0b-\x1f\x7f]/g,' ').replace(/\r?\n/g,' | ');
  const bytes=[];
  for(const char of text){const c=encoder.encode(char);if(bytes.length+c.length>MAX_DIAG)break;bytes.push(...c);}
  return bytes;
}
function makeLoadReply(requestId,status){
  return {endpoint:EP,opcode:LOAD_RESULT,payload:Uint8Array.from([...le16(requestId),LOAD_REQUEST,status])};
}
function makeReply(requestId,status,outputId=0,size=0,diag=''){
  const data=trimmedDiag(diag);
  return {endpoint:EP,opcode:RESULT,payload:Uint8Array.from([...le16(requestId),REQUEST,status,...le32(outputId),...le32(size),data.length,...data])};
}
function extendedReply(rid,status,id=0,size=0,kind=0,message=''){
  const diag=trimmedDiag(message);
  return {endpoint:EP,opcode:RESULT,payload:Uint8Array.from([...le16(rid),4,status,...le32(id),...le32(size),kind,diag.length,...diag])};
}
class BuildError extends Error{constructor(code,detail){super(detail);this.code=code}}
// IndexedDB BLOBs already reside on the browser side: LINK transports only a U32
// resource ID. Read locally in bounded chunks; the unchanged CePr compiler then
// consumes the complete decoded string. TextDecoder streaming is essential for
// multibyte UTF-8 sequences crossing a chunk boundary.
async function readSource(blob,isCurrent=()=>true){
  if(!blob||!Number.isSafeInteger(blob.size)||blob.size<0||blob.size>MAX_SOURCE)
    throw new BuildError(STATUS.NOT_TEXT,`Source exceeds ${MAX_SOURCE} bytes or has invalid size`);
  const decoder=new TextDecoder('utf-8',{fatal:true});
  const parts=[];
  for(let offset=0;offset<blob.size;offset+=READ_CHUNK){
    if(!isCurrent())throw new BuildError(STATUS.DISCONNECTED,'Session changed during source read');
    let bytes;
    try{bytes=await blob.slice(offset,Math.min(offset+READ_CHUNK,blob.size)).arrayBuffer()}
    catch(e){throw new BuildError(STATUS.STORAGE_ERROR,'Cannot read source chunk: '+(e.message||e))}
    if(!isCurrent())throw new BuildError(STATUS.DISCONNECTED,'Session changed during source read');
    try{
      const part=decoder.decode(bytes,{stream:true});
      if(part.includes('\0'))throw new BuildError(STATUS.NOT_TEXT,'NUL byte in source');
      parts.push(part);
    }catch(e){
      if(e instanceof BuildError)throw e;
      throw new BuildError(STATUS.NOT_TEXT,'Source is not valid UTF-8');
    }
  }
  try{
    const tail=decoder.decode();
    if(tail.includes('\0'))throw new BuildError(STATUS.NOT_TEXT,'NUL byte in source');
    if(tail)parts.push(tail);
  }catch(e){
    if(e instanceof BuildError)throw e;
    throw new BuildError(STATUS.NOT_TEXT,'Source is not valid UTF-8');
  }
  return parts.join('');
}
class Service{
  constructor({database,compiler,send,queueLoad=null,trace=()=>{},contentDates=()=>({})}={}){
    if(typeof send!=='function')throw new Error('send function required');
    this.database=database;this.contentDates=contentDates;this.compiler=compiler;this.send=send;this.queueLoad=queueLoad;this.trace=trace;
    this.generation=0;this.work=Promise.resolve();this.lastBuildId=0;
  }
  reset(){this.generation++;this.lastBuildId=0;this.lastProducts=null;this.onProducts?.(null)}
  handle(frame){
    if(frame.endpoint!==EP)return false;
    if(frame.opcode===RESULT)return true;
    const epoch=this.generation;
    const p=frame.payload,requestId=p.length>=2?u16(p,0):0;
    this.work=this.work.catch(()=>{}).then(async()=>{
      if(epoch!==this.generation)return;
      if(frame.opcode===LOAD_REQUEST){
        let status=STATUS.OK,bytes=null;
        try{
          if(p.length!==6||!requestId||!u32(p,2))throw new BuildError(STATUS.BAD_REQUEST,'Invalid LOAD request');
          if(!this.database||!this.queueLoad)throw new BuildError(STATUS.UNSUPPORTED,'LOAD unavailable');
          const id=u32(p,2);
          const [snapshot,mime]=await Promise.all([this.database.fileSnapshot(id),this.database.getMetadata(id,'content.type')]);
          if(!['application/x-cepr-cpm6','application/x-cepr-cpm5'].includes(mime))throw new BuildError(STATUS.NOT_TEXT,'Expected CPM5 or CPM6');
          bytes=new Uint8Array(await snapshot.blob.arrayBuffer());
          if(!bytes.length||bytes.length>MAX_BINARY)throw new BuildError(STATUS.BAD_REQUEST,'Invalid module size');
          if(epoch!==this.generation)return;
          // queueLoad must validate CPM6 and reserve the only pending gate synchronously.
          this.queueLoad(id,bytes);
          this.trace(`AUTOLOAD queued id=${id} bytes=${bytes.length}`);
        }catch(error){
          status=error instanceof BuildError?error.code:(error?.code==='NOT_FOUND'||error?.code==='NO_BLOB'?STATUS.NOT_FOUND:STATUS.STORAGE_ERROR);
          if(error?.code==='BUSY')status=STATUS.BUSY;
          if(error?.code==='INVALID_BINARY')status=STATUS.BAD_REQUEST;
          this.trace(`AUTOLOAD rejected status=${status}: ${error.message||error}`);
        }
        if(epoch===this.generation)await this.send(makeLoadReply(requestId,status),()=>epoch===this.generation);
        return;
      }
      let response;
      this.lastBuildId=0;this.lastProducts=null;this.onProducts?.(null);
      if(frame.opcode===4){
        try{
          if(!requestId||p.length<14||p.length>254||(p.length-14)%4||!u32(p,2)||p[10]>5||p[11]>1||p[12]>4||p[13])
            throw new BuildError(STATUS.BAD_REQUEST,'Invalid BUILD options');
          const libs=[];
          for(let i=14;i<p.length;i+=4){
            const id=u32(p,i);
            if(!id||libs.includes(id))throw new BuildError(STATUS.BAD_REQUEST,'Invalid library ID');
            libs.push(id);
          }
          const {row,products}=await this.buildSet(u32(p,2),u32(p,6),libs,p[10],!!p[11],p[12],epoch);
          if(epoch!==this.generation)return;
          this.lastBuildId=[5,6].includes(products.main.k)?row.id:0;
          this.lastProducts=products;
          response=extendedReply(requestId,0,row.id,row.size,products.main.k,products.diag);
          this.trace('BUILD OK id='+row.id+' '+products.diag);
          this.onProducts?.(products,row);
        }catch(e){
          const status=e instanceof BuildError?e.code:STATUS.STORAGE_ERROR;
          response=extendedReply(requestId,status,0,0,0,e.message);
          this.trace('BUILD FAILED '+e.message);
        }
        if(epoch===this.generation)await this.send(response,()=>epoch===this.generation);
        return;
      }
      try{
        if(frame.opcode===LEGACY_REQUEST)throw new BuildError(STATUS.UNSUPPORTED,'CRM BUILD requires updated DEV');
        if(frame.opcode!==REQUEST||p.length!==6||!requestId||!u32(p,2))throw new BuildError(STATUS.BAD_REQUEST,'Invalid BUILD request');
        if(!this.database||typeof this.database.publishDerived!=='function'||!this.compiler||typeof this.compiler.compile!=='function')throw new BuildError(STATUS.UNSUPPORTED,'BUILD compiler or FILE provider unavailable');
        const result=await this.compileResource(u32(p,2),epoch);
        response=makeReply(requestId,STATUS.OK,result.id,result.size,'BUILD OK');
        this.lastBuildId=result.id;
        this.trace(`BUILD OK source=${u32(p,2)} output=${result.id} bytes=${result.size}`);
      }catch(error){
        const code=error instanceof BuildError?error.code:STATUS.STORAGE_ERROR;
        const detail=error.message||String(error);
        response=makeReply(requestId,code,0,0,detail);
        this.trace(`BUILD FAILED status=${code} ${detail}`);
      }
      if(epoch!==this.generation)return;
      await this.send(response,()=>epoch===this.generation);
    }).catch(error=>this.trace(`BUILD response error: ${error.message}`));
    return true;
  }
  async buildSet(id,pid,libIds,mode,catalog,product,epoch=this.generation){
    const db=this.database,current=()=>epoch===this.generation;
    if(!this.compiler||!db?.publishDerived)throw new BuildError(STATUS.UNSUPPORTED,'Compiler or FILE unavailable');
    const inputs=[];
    const read=async (rid,pkg=false)=>{
      let snap,type,charset;
      try{
        [snap,type,charset]=await Promise.all([db.fileSnapshot(rid),db.getMetadata(rid,'content.type'),db.getMetadata(rid,'content.charset')]);
      }catch(e){throw new BuildError(['NOT_FOUND','NO_BLOB'].includes(e.code)?2:5,'ID '+rid+': '+e.message)}
      if(!(pkg?[DevTools.CPL,'application/json','text/plain']:['text/x-cepr','text/plain']).includes(type)||charset!=='utf-8')
        throw new BuildError(STATUS.NOT_TEXT,'ID '+rid+': expected UTF-8 '+(pkg?'CPL':'text'));
      inputs.push({id:rid,stamp:snap.stamp??null});
      return {text:await readSource(snap.blob,current),name:snap.entry.name};
    };
    const src=await read(id),project=pid?(await read(pid)).text:'',libraries=[];
    for(const lib of libIds){
      const {text}=await read(lib,true);
      try{const x=JSON.parse(text);if(Array.isArray(x))libraries.push(...x);else libraries.push(x)}
      catch(e){throw new BuildError(4,'CPL ID '+lib+': '+e.message)}
    }
    let products;
    try{
      products=DevTools.build(this.compiler,CeprSDK,{source:src.text,stem:src.name.replace(/\.[^.]*$/,''),project,libraries,mode,catalog,product});
    }catch(e){throw new BuildError(STATUS.COMPILE_ERROR,e.message)}
    if(!current())throw new BuildError(7,'Session changed');
    const {main}=products;
    const metadata={...this.contentDates(),'content.type':main.type,'build.source_id':String(id),
      'build.compiler':mode===0||mode===5?'CePr 0.17.7':mode<3?'SDK 0.5.0':'ISA 3.0',
      'build.module':products.name,'build.mode':products.mode,'build.catalog':products.catalog?'DEV080_RC1':'off',
      'build.warnings':products.warnings.length};
    if(typeof main.data==='string')metadata['content.charset']='utf-8';
    if(pid)metadata['build.project_id']=String(pid);
    libIds.forEach((v,i)=>metadata['build.lib.'+String(i+1).padStart(2,'0')]=String(v));
    try{
      const row=await db.publishDerived({parentId:id,name:main.name,type:'built_from',data:new Blob([main.data]),metadata,buildInputs:inputs,valid:current});
      return {row,products};
    }catch(e){throw new BuildError(e.code==='NOT_FOUND'?2:5,'Cannot publish: '+e.message)}
  }
  async compileResource(id,epoch=this.generation){
    if(typeof this.database?.publishDerived!=='function')throw new BuildError(STATUS.UNSUPPORTED,'CRM FILE publication unavailable');
    let snapshot;
    try{snapshot=await this.database.fileSnapshot(id)}
    catch(e){
      if(e?.code==='NOT_FOUND'||e?.code==='NO_BLOB')throw new BuildError(STATUS.NOT_FOUND,'Source resource does not exist or has no BLOB');
      throw new BuildError(STATUS.STORAGE_ERROR,'Cannot read source: '+e.message);
    }
    if(epoch!==this.generation)throw new BuildError(STATUS.DISCONNECTED,'Session changed');
    let kind,charset;
    try{
      [kind,charset]=await Promise.all([this.database.getMetadata(id,'content.type'),this.database.getMetadata(id,'content.charset')]);
    }catch(e){throw new BuildError(STATUS.STORAGE_ERROR,'Metadata read failed: '+e.message)}
    if((kind!=='text/plain'&&kind!=='text/x-cepr')||charset!=='utf-8')throw new BuildError(STATUS.NOT_TEXT,'Source must have content.type=text/x-cepr or text/plain, and content.charset=utf-8');
    const source=await readSource(snapshot.blob,()=>epoch===this.generation);
    // A standalone text resource contains its own MODULE/FORMAT/VERSION/COMMAND.
    // External .project resources and external libraries are deliberately not
    // inferred from names or host paths in this RC.
    let compiled;
    try{compiled=this.compiler.compile('',source,[])}
    catch(e){throw new BuildError(STATUS.COMPILE_ERROR,e.message||String(e))}
    if(compiled.kind!=='MODULE'||compiled.format!==6)throw new BuildError(STATUS.COMPILE_ERROR,'Expected a CPM6 MODULE');
    if(!compiled.bytes?.length||compiled.bytes.length>MAX_BINARY||!compiled.fitsTarget)
      throw new BuildError(STATUS.COMPILE_ERROR,'Binary does not fit target limits');
    if(epoch!==this.generation)throw new BuildError(STATUS.DISCONNECTED,'Session changed before COMMIT');
    const name=`${compiled.name}.bin`;
    let row;
    try{
      row=await this.database.publishDerived({parentId:id,type:'built_from',name,data:new Blob([Uint8Array.from(compiled.bytes)]),metadata:{
        ...this.contentDates(),
        'content.type':'application/x-cepr-cpm6',
        'build.source_id':String(id),
        'build.compiler':'CePr 0.17.7',
        'build.module':compiled.name
      }});
    }catch(e){if(e?.code==='NOT_FOUND')throw new BuildError(STATUS.NOT_FOUND,'Source no longer exists at publication');throw new BuildError(STATUS.STORAGE_ERROR,'Cannot persist binary: '+e.message)}
    if(row.id>0xffffffff)throw new BuildError(STATUS.STORAGE_ERROR,'Output ID exceeds U32');
    return row;
  }
}
return Object.freeze({EP,REQUEST,LOAD_REQUEST,RESULT,LOAD_RESULT,MAX_SOURCE,READ_CHUNK,readSource,STATUS,makeReply,makeLoadReply,Service,u16,u32,le16,le32});
});
