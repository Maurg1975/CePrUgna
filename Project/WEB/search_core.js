/* CePrUgna SEARCH v0.5.0 CRM RC1 — graph-filtered, ordered expression pages. */
(function(root){
'use strict';
const U32=0xffffffff, bytes=s=>new TextEncoder().encode(s).length;
const fold=s=>s.normalize('NFC').toLowerCase().normalize('NFC');
function text(s,max,label,empty=false){
  if(typeof s!=='string'||s.includes('\0')||bytes(s)>max||(!empty&&!s.length))throw Error('Invalid '+label+' (UTF-8 limit '+max+' bytes)');
  return s;
}
function id(n,label,zero=false){if(!Number.isInteger(n)||n<(zero?0:1)||n>U32)throw Error('Invalid '+label);return n;}
function subject(s){if(typeof s!=='string')throw Error('Invalid subject');return text(s.normalize('NFC').toLowerCase().replace(/\s+/gu,' ').trim(),128,'subject');}
function normalize(raw={}){
  if(!raw||typeof raw!=='object'||Array.isArray(raw))throw Error('Invalid search query');
  for(const k of Object.keys(raw))if(!['name','metadata','subjects','packageId'].includes(k))throw Error('Unknown filter: '+k);
  const name=raw.name===undefined?'':fold(text(raw.name,160,'name',true));
  const input=raw.subjects===undefined?[]:raw.subjects;
  if(!Array.isArray(input)||input.length>16)throw Error('Use at most 16 subject filters');
  const subjects=[...new Set(input.map(subject))];
  const meta=raw.metadata===undefined?[]:raw.metadata;
  if(!Array.isArray(meta)||meta.length>16)throw Error('Use at most 16 metadata filters');
  const metadata=meta.map(m=>{
    if(!m||typeof m!=='object'||Array.isArray(m)||Object.keys(m).some(k=>!['key','value'].includes(k)))throw Error('Invalid metadata filter');
    const key=text(m.key,96,'metadata key');if(key.startsWith('_file.'))throw Error('Internal metadata is not searchable');
    const value=m.value;
    if(typeof value==='string')text(value,128,'metadata value',true);else if(typeof value!=='number'||!Number.isFinite(value))throw Error('Invalid metadata value');
    return {key,value};
  });
  const packageId=raw.packageId===undefined?null:id(raw.packageId,'package ID');
  if(!name&&!subjects.length&&!metadata.length&&packageId===null)throw Error('Enter at least one search filter');
  return {name,subjects,metadata,packageId};
}
// All reads for a page share one readonly transaction. One candidate at a time;
// never read blobs, materialize the whole catalog, or write a derived index.
async function queryPage(volume,raw,{afterId=0,limit=25}={}){
  const q=normalize(raw);id(afterId,'continuation ID',true);
  if(!Number.isInteger(limit)||limit<1||limit>100)throw Error('Page size must be 1–100');
  const db=await volume.db();
  return new Promise((resolve,reject)=>{
    const tx=db.transaction(['entries','metadata','subjects','relations'],'readonly');
    const entries=tx.objectStore('entries'),metadata=tx.objectStore('metadata'),subjects=tx.objectStore('subjects'),relations=tx.objectStore('relations');
    const rows=[];let more=false,examined=0,reason;
    const driver=q.packageId!==null?'package':q.subjects.length?'subject':q.metadata.length?'metadata':'entries';
    function fail(e){reason=e;try{tx.abort()}catch(_){reject(e)}}
    function on(req,fn){req.onsuccess=()=>{try{fn(req.result)}catch(e){fail(e)}};}
    tx.onabort=()=>reject(reason||tx.error||Error('SEARCH transaction aborted'));
    tx.oncomplete=()=>resolve({rows,hasMore:more,nextToken:more?rows[rows.length-1].id:null,driver,examined});
    function start(){
      if(afterId===U32)return;
      let req;
      if(driver==='package')req=relations.openCursor(IDBKeyRange.bound([q.packageId,'member',afterId],[q.packageId,'member',U32],true,false));
      else if(driver==='subject')req=subjects.index('by_subject').openCursor(IDBKeyRange.only(q.subjects[0]));
      else if(driver==='metadata')req=metadata.index('by_key_value').openCursor(IDBKeyRange.only([q.metadata[0].key,q.metadata[0].value]));
      else req=entries.openCursor(IDBKeyRange.lowerBound(afterId,true));
      on(req,cursor=>{
        if(!cursor)return;
        const row=cursor.value,candidate=driver==='package'?row.target_id:driver==='entries'?row.id:row.entry_id;
        if(candidate<=afterId){
          // Compound index keys are tied; seek by primary key where available.
          if(typeof cursor.continuePrimaryKey==='function'&&driver==='subject')cursor.continuePrimaryKey(q.subjects[0],[afterId+1,q.subjects[0]]);
          else if(typeof cursor.continuePrimaryKey==='function'&&driver==='metadata')cursor.continuePrimaryKey([q.metadata[0].key,q.metadata[0].value],[afterId+1,q.metadata[0].key]);
          else cursor.continue();
          return;
        }
        examined++;
        const next=()=>cursor.continue();
        function check(entry){
          if(!entry||(q.name&&!fold(entry.name||'').includes(q.name))){next();return;}
          const checks=[];
          for(const s of q.subjects.slice(driver==='subject'?1:0))checks.push([subjects,[candidate,s],v=>!!v]);
          for(const m of q.metadata.slice(driver==='metadata'?1:0))checks.push([metadata,[candidate,m.key],v=>!!v&&v.value===m.value]);
          function step(i){
            if(i===checks.length){if(rows.length===limit){more=true;return;}rows.push(entry);next();return;}
            const [store,key,ok]=checks[i];on(store.get(key),v=>ok(v)?step(i+1):next());
          }
          step(0);
        }
        if(driver==='entries')check(row);else on(entries.get(candidate),check);
      });
    }
    try{
      if(q.packageId!==null)on(metadata.get([q.packageId,'resource.kind']),v=>{
        if(v?.value!=='package')throw Error('Package ID does not identify a package');
        on(entries.get(q.packageId),entry=>{if(!entry)throw Error('Package does not exist');start()});
      });else start();
    }catch(e){fail(e)}
  });
}
// Boolean expression grammar. Quoted values use JSON string escaping.
function parseExpression(source){
  text(source,4096,'expression');let p=0,terms=0;
  const ws=()=>{while(p<source.length&&/\s/u.test(source[p]))p++};
  const err=m=>{throw Error(m+' at character '+(p+1))};
  function take(ch){ws();if(source[p]===ch){p++;return true}return false}
  function need(ch){if(!take(ch))err('Expected '+ch)}
  function word(){ws();const m=/^[A-Za-z_][A-Za-z0-9_]*/.exec(source.slice(p));if(!m)err('Expected keyword');p+=m[0].length;return m[0].toLowerCase()}
  function keyword(k){ws();const m=/^[A-Za-z_][A-Za-z0-9_]*/.exec(source.slice(p));if(m&&m[0].toLowerCase()===k){p+=m[0].length;return true}return false}
  function quoted(){ws();const m=/^"(?:[^"\\\u0000-\u001f]|\\(?:["\\/bfnrt]|u[0-9a-fA-F]{4}))*"/.exec(source.slice(p));if(!m)err('Expected JSON quoted string');p+=m[0].length;const s=JSON.parse(m[0]);if(/[\uD800-\uDFFF]/u.test(s))err('Invalid Unicode surrogate');return s}
  function num(integer=false){ws();const m=(integer?/^[0-9]+/:/^-?(?:0|[1-9][0-9]*)(?:\.[0-9]+)?(?:[eE][+-]?[0-9]+)?/).exec(source.slice(p));if(!m)err('Expected number');p+=m[0].length;const v=Number(m[0]);if(!Number.isFinite(v))err('Invalid number');return v}
  function atom(){if(++terms>64)err('At most 64 predicates');const type=word();need(':');
    if(type==='name')return {type,value:fold(text(quoted(),160,'name'))};
    if(type==='content')return {type,value:fold(text(quoted(),1024,'content phrase'))};
    if(type==='subject')return {type,value:subject(quoted())};
    if(type==='package')return {type,value:id(num(true),'package ID')};
    if(type==='id')return {type,value:id(num(true),'resource ID')};
    if(type==='meta'){const key=text(quoted(),96,'metadata key');if(key.startsWith('_file.'))err('Internal metadata is not searchable');need('=');ws();const value=source[p]==='"'?text(quoted(),128,'metadata value',true):num();return {type,key,value}}
    err('Unknown predicate '+type);
  }
  function unary(depth){if(depth>16)err('Maximum nesting depth 16');if(keyword('not'))return {type:'not',child:unary(depth+1)};if(take('(')){const a=or(depth+1);need(')');return a}return atom()}
  function and(depth){let a=unary(depth);while(keyword('and'))a={type:'and',left:a,right:unary(depth)};return a}
  function or(depth){let a=and(depth);while(keyword('or'))a={type:'or',left:a,right:and(depth)};return a}
  const ast=or(0);ws();if(p!==source.length)err('Unexpected token; use AND or OR explicitly');return ast;
}
// Only predicates required by every matching branch may drive the candidate cursor.
function requiredIndex(a){if(a.type==='and')return requiredIndex(a.left)||requiredIndex(a.right);return ['subject','meta','package','id'].includes(a.type)?a:null}
async function queryExpressionPage(volume,source,{afterId=0,limit=25,useIndex=true,terminal=false,descending=false}={}){
 if(typeof terminal!=='boolean'||typeof descending!=='boolean')throw Error('Invalid SEARCH view');
 const ast=parseExpression(source);id(afterId,'continuation ID',true);if(!Number.isInteger(limit)||limit<1||limit>100)throw Error('Page size must be 1–100');
 if(!hasContent(ast))return queryAstPage(volume,ast,{afterId,limit,terminal,descending});
 return fulltextPage(volume,ast,{afterId,limit,useIndex,terminal,descending});
}
const MAX_TEXT_BYTES=16*1024*1024, BATCH=8;
function hasContent(a){return a.type==='content'||!!(a.left&&(hasContent(a.left)||hasContent(a.right)))||!!(a.child&&hasContent(a.child));}
// Reduce the tree against the catalog snapshot. Content leaves are deferred;
// boolean constants short-circuit without fetching a Blob.
function combine(type,l,r){
 if(type==='and'){if(l===false||r===false)return false;if(l===true)return r;if(r===true)return l;}
 else {if(l===true||r===true)return true;if(l===false)return r;if(r===false)return l;}
 return {type,left:l,right:r};
}
function matchContent(a,haystack){
 if(typeof a==='boolean')return a;
 switch(a.type){
  case 'content':return haystack!==null&&haystack.includes(a.value);
  case 'and':return matchContent(a.left,haystack)&&matchContent(a.right,haystack);
  case 'or':return matchContent(a.left,haystack)||matchContent(a.right,haystack);
  case 'not':return !matchContent(a.child,haystack);
 }
 throw Error('Invalid deferred SEARCH expression');
}
function supportedText(mime,charset){
 if(typeof mime!=='string')return false;
 const parts=mime.split(';'), kind=parts.shift().trim().toLowerCase();
 if(!/^text\/[a-z0-9!#$&^_.+\-]+$/.test(kind))return false;
 const utf8=s=>typeof s==='string'&&/^(utf-8|utf8)$/i.test(s.trim());
 if(charset!==undefined&&!utf8(charset))return false;
 for(const part of parts){if(/^\s*charset\s*=/i.test(part)){const v=part.slice(part.indexOf('=')+1).trim().replace(/^"(.*)"$/,'$1');if(!utf8(v))return false;}}
 return true;
}
async function readText(snapshot){
 if(snapshot.blob===null)return null;
 const blob=snapshot.blob;
 if(blob.size>MAX_TEXT_BYTES)throw Error('SEARCH content exceeds 16 MiB for resource '+snapshot.entry.id+'; narrow the query');
 const buffer=await blob.arrayBuffer();
 let decoded;try{decoded=new TextDecoder('utf-8',{fatal:true}).decode(buffer)}catch(e){if(e instanceof TypeError||e.name==='TypeError')return null;throw e;}
 return decoded.includes('\0')?null:fold(decoded);
}
// Only immutable Blob references cross the transaction boundary. Decode one
// resource at a time after the readonly transaction completes; never await a
// Blob while a cursor is active. Each batch is a fresh catalog snapshot.
// The derived store is a bounded, per-document normalized-text index.
// A generation marker prevents publishing a stale decode after concurrent writes,
// restore or clear. A failed cache write never suppresses a search result.
const INDEX_VERSION=1, CACHE_MAX=1024*1024;
const supportsIndex=db=>!!db.objectStoreNames?.contains('search_index');
async function publishIndex(volume,epoch,records){
 if(!records.length)return true;
 try{
  const db=await volume.db();
  if(!supportsIndex(db))return false;
  return await new Promise((resolve,reject)=>{
   const tx=db.transaction(['search_index'],'readwrite'), store=tx.objectStore('search_index');let written=false;
   tx.onabort=()=>reject(tx.error||Error('Index write aborted'));tx.oncomplete=()=>resolve(written);
   const req=store.get(0);req.onsuccess=()=>{try{if((req.result?.epoch??null)!==epoch)return;for(const row of records)store.put(row);written=true;}catch(e){try{tx.abort()}catch(_){reject(e)}}};
  });
 }catch(_){return false;}
}
async function clearIndex(volume){
 const db=await volume.db();if(!supportsIndex(db))throw Error('SEARCH index unavailable');
 const epoch=Array.from(root.crypto.getRandomValues(new Uint8Array(16)),b=>b.toString(16).padStart(2,'0')).join('');
 return new Promise((resolve,reject)=>{
  const tx=db.transaction(['search_index'],'readwrite'),store=tx.objectStore('search_index');
  tx.onabort=()=>reject(tx.error||Error('Index clear aborted'));tx.oncomplete=()=>resolve();
  store.clear();store.put({entry_id:0,epoch});
 });
}
async function decodeBatch(volume,batch,enabled,stats){
 const records=[];
 for(const item of batch.rows){
  if(item.residual===true)continue;
  if(item.cached){stats.hits++;continue;}
  if(item.blob===null){item.decoded=null;continue;}
  stats.misses++;item.decoded=await readText(item);
  if(enabled&&item.blob.size<=CACHE_MAX&&(item.decoded===null||item.decoded.length<=CACHE_MAX))records.push({entry_id:item.entry.id,version:INDEX_VERSION,size:item.entry.size,text:item.decoded});
 }
 if(records.length){if(await publishIndex(volume,batch.epoch,records))stats.stored+=records.length;else stats.skipped+=records.length;}
}
async function fulltextPage(volume,ast,{afterId,limit,useIndex,terminal,descending}){
 const enabled=useIndex&&supportsIndex(await volume.db());
 const stats={hits:0,misses:0,stored:0,skipped:0};
 const rows=[];let examined=0,driver='expression/fulltext',cursor=afterId;
 for(;;){
  const batch=await queryAstPage(volume,ast,{afterId:cursor,limit:BATCH,terminal,descending},true,enabled);
  examined+=batch.examined;driver=batch.driver+'/fulltext';
  // Decode only as many candidates as the original scan would evaluate, so
  // oversize errors after a completed page do not change pagination semantics.
  const records=[];
  for(const item of batch.rows){
   let matched=item.residual===true;
   if(!matched){
    let decoded=null;
    if(item.cached){stats.hits++;decoded=item.decoded;}
    else if(item.blob!==null){stats.misses++;decoded=await readText(item);if(enabled&&item.blob.size<=CACHE_MAX&&(decoded===null||decoded.length<=CACHE_MAX))records.push({entry_id:item.entry.id,version:INDEX_VERSION,size:item.entry.size,text:decoded});}
    matched=matchContent(item.residual,decoded);
   }
   if(matched){if(rows.length===limit){if(records.length){if(await publishIndex(volume,batch.epoch,records))stats.stored+=records.length;else stats.skipped+=records.length;}return {rows,hasMore:true,nextToken:rows[rows.length-1].id,driver,examined,index:stats};}rows.push(item.entry);}
  }
  if(records.length){if(await publishIndex(volume,batch.epoch,records))stats.stored+=records.length;else stats.skipped+=records.length;}
  if(!batch.hasMore)return {rows,hasMore:false,nextToken:null,driver,examined,index:stats};
  cursor=batch.nextToken;
 }
}
// Explicit, resumable preparation. Unsupported and >1 MiB documents remain
// uncached. >16 MiB texts are skipped here, but still produce the established
// explicit error if a search actually needs to examine them.
async function warmIndexPage(volume,{afterId=0,limit=8}={}){
 id(afterId,'continuation ID',true);if(!Number.isInteger(limit)||limit<1||limit>32)throw Error('Index page size 1–32');
 if(!supportsIndex(await volume.db()))throw Error('SEARCH index unavailable');
 const batch=await queryAstPage(volume,{type:'content',value:'x'},{afterId,limit},true,true);
 for(const item of batch.rows)if(item.blob?.size>CACHE_MAX)item.blob=null;
 const stats={hits:0,misses:0,stored:0,skipped:0};await decodeBatch(volume,batch,true,stats);
 return {processed:batch.rows.length,hasMore:batch.hasMore,nextToken:batch.nextToken,...stats};
}
async function queryAstPage(volume,ast,{afterId,limit,terminal=false,descending=false},defer=false,indexed=false){
 const packages=new Set();function visit(a){if(a.type==='package')packages.add(a.value);if(a.left){visit(a.left);visit(a.right)}if(a.child)visit(a.child)}visit(ast);
 const mandatory=requiredIndex(ast),driver=mandatory?.type||'entries', db=await volume.db();
 return new Promise((resolve,reject)=>{
  const stores=defer?['entries','metadata','subjects','relations','blobs']:['entries','metadata','subjects','relations'];if(indexed)stores.push('search_index');
  const tx=db.transaction(stores,'readonly'),searchIndex=indexed?tx.objectStore('search_index'):null;let epoch=null;
  const entries=tx.objectStore('entries'),metadata=tx.objectStore('metadata'),subjects=tx.objectStore('subjects'),relations=tx.objectStore('relations');
  const blobs=defer?tx.objectStore('blobs'):null;
  const rows=[];let more=false,examined=0,reason;
  function fail(e){reason=e;try{tx.abort()}catch(_){reject(e)}}
  function on(req,fn){req.onsuccess=()=>{try{fn(req.result)}catch(e){fail(e)}}}
  tx.onabort=()=>reject(reason||tx.error||Error('SEARCH transaction aborted'));
  tx.oncomplete=()=>resolve({rows,hasMore:more,nextToken:more?(defer?rows[rows.length-1].entry.id:rows[rows.length-1].id):null,driver:'expression/'+driver,examined,epoch});
  function evaluate(a,e,done){switch(a.type){
   case 'and':return evaluate(a.left,e,v=>v===false?done(false):evaluate(a.right,e,r=>done(combine('and',v,r))));
   case 'or':return evaluate(a.left,e,v=>v===true?done(true):evaluate(a.right,e,r=>done(combine('or',v,r))));
   case 'not':return evaluate(a.child,e,v=>done(typeof v==='boolean'?!v:{type:'not',child:v}));
   case 'content':return done(a);
   case 'name':return done(fold(e.name||'').includes(a.value));
   case 'id':return done(e.id===a.value);
   case 'subject':return on(subjects.get([e.id,a.value]),v=>done(!!v));
   case 'meta':return on(metadata.get([e.id,a.key]),v=>done(!!v&&v.value===a.value));
   case 'package':return on(relations.get([a.value,'member',e.id]),v=>done(!!v));
  }}
  const eligible=n=>descending?(afterId===0||n<afterId):n>afterId;
  const direction=descending?'prev':'next';
  function start(){if((!descending&&afterId===U32)||(descending&&afterId===1))return;
   if(driver==='id'&&!eligible(mandatory.value))return;
   let req;
   if(driver==='subject')req=subjects.index('by_subject').openCursor(IDBKeyRange.only(mandatory.value),direction);
   else if(driver==='meta')req=metadata.index('by_key_value').openCursor(IDBKeyRange.only([mandatory.key,mandatory.value]),direction);
   else if(driver==='package')req=relations.openCursor(descending?IDBKeyRange.bound([mandatory.value,'member',0],[mandatory.value,'member',afterId||U32],true,afterId!==0):IDBKeyRange.bound([mandatory.value,'member',afterId],[mandatory.value,'member',U32],true,false),direction);
   else if(driver==='id')req=entries.openCursor(IDBKeyRange.only(mandatory.value),direction);
   else req=entries.openCursor(descending?(afterId?IDBKeyRange.upperBound(afterId,true):null):IDBKeyRange.lowerBound(afterId,true),direction);
   on(req,c=>{if(!c)return;const r=c.value,candidate=driver==='package'?r.target_id:driver==='subject'||driver==='meta'?r.entry_id:r.id;
    if(!eligible(candidate)){const nextId=descending?afterId-1:afterId+1;if(typeof c.continuePrimaryKey==='function'&&driver==='subject')c.continuePrimaryKey(mandatory.value,[nextId,mandatory.value]);else if(typeof c.continuePrimaryKey==='function'&&driver==='meta')c.continuePrimaryKey([mandatory.key,mandatory.value],[nextId,mandatory.key]);else c.continue();return}
    examined++;function check(e){if(!e){c.continue();return}function matched(match){
     if(match===false){c.continue();return;}
     if(rows.length===limit){more=true;return;}
     if(!defer){rows.push(e);c.continue();return;}
     function keep(blob){rows.push({entry:e,residual:match,blob});c.continue();}
     if(match===true){keep(null);return;}
     // Cache eligibility is established at publication; content/type/charset
     // writes atomically invalidate it. Hits avoid both metadata and BLOB IO.
     if(e.size===0){keep(null);return;}
     const fetchSource=()=>on(metadata.get([e.id,'content.type']),m=>on(metadata.get([e.id,'content.charset']),ch=>{
      if(!supportedText(m?.value,ch?.value)){keep(null);return;}
      on(blobs.get(e.id),b=>{if(!(b?.data instanceof Blob)||b.data.size!==e.size)throw Error('SEARCH BLOB integrity error for resource '+e.id);keep(b.data);});
     }));
     if(searchIndex&&e.size<=CACHE_MAX)on(searchIndex.get(e.id),record=>{
      if(record?.version===INDEX_VERSION&&record.size===e.size&&(record.text===null||typeof record.text==='string')){rows.push({entry:e,residual:match,blob:null,cached:true,decoded:record.text});c.continue();}else fetchSource();
     });else fetchSource();
    }
    // Test against the entire graph, in the same transaction, before counting a match.
    function evaluateEntry(){evaluate(ast,e,matched)}
    if(terminal)on(relations.index('by_target_type').getKey(IDBKeyRange.only([e.id,'revision_of'])),key=>key===undefined?evaluateEntry():c.continue());else evaluateEntry();
    }
    if(driver==='entries'||driver==='id')check(r);else on(entries.get(candidate),check);
   });
  }
  // Validate every named package, even a short-circuited branch, to avoid silent typos.
  const ids=[...packages];function validate(i){if(i===ids.length){start();return}const n=ids[i];on(metadata.get([n,'resource.kind']),v=>{if(v?.value!=='package')throw Error('Package ID '+n+' does not identify a package');on(entries.get(n),e=>{if(!e)throw Error('Package does not exist: '+n);validate(i+1)})})}
  try{if(searchIndex)on(searchIndex.get(0),v=>{epoch=v?.epoch??null;validate(0)});else validate(0)}catch(e){fail(e)}
 });
}

root.CePrSearch=Object.freeze({version:'0.5.0 CRM RC1',viewProtocol:1,normalize,queryPage,parseExpression,queryExpressionPage,clearIndex,warmIndexPage});
})(typeof globalThis!=='undefined'?globalThis:this);
