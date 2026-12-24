/* CePrUgna CRM Browser Integration RC1.
 * Indexed queries, resource details, relations and descriptive edits.
 * Restore uses the disconnected-client coordinator and schema-4 archive.
 */
(function(root){
'use strict';
const PAGE_SIZE=25;
const bytes=s=>new TextEncoder().encode(s).length;
const $=id=>document.getElementById(id);

// A single IndexedDB readonly transaction per page. Never materialize the
// complete resource catalog. Name queries are indexed, case-sensitive prefixes;
// metadata queries use the existing compound [key,value] index.
async function queryPage(volume, query, token=null){
  if(query.mode==='expression')return root.CePrSearch.queryExpressionPage(volume,query.expression,{afterId:token??0,limit:PAGE_SIZE});
  if(query.mode==='combined')return root.CePrSearch.queryPage(volume,query.filters,{afterId:token??0,limit:PAGE_SIZE});
  const db=await volume.db();
  const mode=query.mode;
  if(!['all','id','name','metadata'].includes(mode))throw Error('Unknown search mode');
  return new Promise((resolve,reject)=>{
    const stores=mode==='metadata'?['entries','metadata']:['entries'];
    let tx;
    try{tx=db.transaction(stores,'readonly')}catch(e){reject(e);return}
    const entries=tx.objectStore('entries');
    const found=[];
    let hasMore=false;
    const abort=error=>{try{tx.abort()}catch(_e){} reject(error)};
    tx.onerror=()=>{}; // tx.onabort reports the original cause.
    tx.onabort=()=>reject(tx.error||Error('Resource query aborted'));
    tx.oncomplete=()=>resolve({rows:found.filter(Boolean),hasMore,nextToken:found.length?makeToken(found[found.length-1],mode):null});
    const accept=(cursor,record)=>{
      if(found.length>=PAGE_SIZE){hasMore=true;return}
      if(mode==='metadata'){
        // Read the matching entry inside the SAME readonly transaction.
        const position=found.length;
        found.push({id:cursor.value.entry_id,loading:true});
        const req=entries.get(cursor.value.entry_id);
        req.onsuccess=()=>{found[position]=req.result||null};
      }else found.push(record);
      cursor.continue();
    };
    function makeToken(row,kind){return kind==='name'?{name:row.name,id:row.id}:row.id}
    try{
      if(mode==='id'){
        const req=entries.get(query.id);
        req.onsuccess=()=>{if(req.result)found.push(req.result)};
        return;
      }
      let cursorReq;
      if(mode==='all'){
        const range=token==null?null:IDBKeyRange.lowerBound(token,true);
        cursorReq=entries.openCursor(range);
      }else if(mode==='name'){
        const min=token?.name??query.name;
        cursorReq=entries.index('by_name').openCursor(IDBKeyRange.bound(min,query.name+'\uffff'));
      }else{
        const valueKey=[query.key,query.value];
        cursorReq=tx.objectStore('metadata').index('by_key_value').openCursor(IDBKeyRange.only(valueKey));
      }
      cursorReq.onsuccess=()=>{
        try{
          const cursor=cursorReq.result;
          if(!cursor)return;
          if(mode==='name'&&token&&cursor.key===token.name&&cursor.primaryKey<=token.id){
            cursor.continuePrimaryKey(token.name,token.id+1);
            return;
          }
          if(mode==='metadata'&&token!=null&&cursor.value.entry_id<=token){
            cursor.continuePrimaryKey([query.key,query.value],[token+1,query.key]);
            return;
          }
          accept(cursor,cursor.value);
        }catch(e){abort(e)}
      };
    }catch(e){abort(e)}
  });
}


// Directional relation query. Only PAGE_SIZE rows are joined with their
// referenced entry in a single read-only transaction, never getAll().
// OUT follows the [source_id,type,target_id] primary key; IN follows the
// existing by_target_type index, whose duplicate keys sort by primary key.
async function queryRelationsPage(volume, resourceId, direction, token=null){
  if(!Number.isSafeInteger(resourceId)||resourceId<=0)throw Error('Invalid resource ID');
  if(direction!=='out'&&direction!=='in')throw Error('Invalid relation direction');
  const db=await volume.db();
  return new Promise((resolve,reject)=>{
    let tx;
    try{tx=db.transaction(['relations','entries'],'readonly')}
    catch(e){reject(e);return}
    const relations=tx.objectStore('relations');
    const entries=tx.objectStore('entries');
    const rows=[];
    let hasMore=false;
    const abort=error=>{try{tx.abort()}catch(_e){}reject(error)};
    tx.onerror=()=>{};
    tx.onabort=()=>reject(tx.error||Error('Relation query aborted'));
    tx.oncomplete=()=>{
      const last=rows[rows.length-1]?.relation;
      resolve({rows,hasMore,nextToken:last?{type:last.type,id:direction==='out'?last.target_id:last.source_id}:null});
    };
    try{
      const index=direction==='out'?relations:relations.index('by_target_type');
      const range=direction==='out'
        ? IDBKeyRange.bound(token?[resourceId,token.type,token.id]:[resourceId],[resourceId+1],!!token,true)
        : IDBKeyRange.bound(token?[resourceId,token.type]:[resourceId],[resourceId+1],false,true);
      const request=index.openCursor(range);
      request.onsuccess=()=>{
        try{
          const cursor=request.result;
          if(!cursor)return;
          // Incoming duplicates share [target_id,type]; seek directly to the
          // last [source_id,type,target_id] primary key on subsequent pages.
          if(direction==='in'&&token&&cursor.value.type===token.type&&cursor.value.source_id<=token.id){
            if(cursor.value.source_id<token.id){
              cursor.continuePrimaryKey([resourceId,token.type],[token.id,token.type,resourceId]);
            }else cursor.continue();
            return;
          }
          if(rows.length===PAGE_SIZE){hasMore=true;return}
          const relation=cursor.value;
          const relatedId=direction==='out'?relation.target_id:relation.source_id;
          const position=rows.length;
          rows.push({relation,relatedId,entry:null});
          const entryRequest=entries.get(relatedId);
          entryRequest.onsuccess=()=>{rows[position].entry=entryRequest.result||null};
          cursor.continue();
        }catch(e){abort(e)}
      };
    }catch(e){abort(e)}
  });
}

function mount({volume,log=()=>{},restoreArchive=async()=>{throw Error("Restore requires a disconnected client")}}){
  const modeEl=$('fileSearchMode'),queryEl=$('fileSearchValue'),keyEl=$('fileMetaKey'),
    typeEl=$('fileMetaType'),valueEl=$('fileMetaValue'),resultsEl=$('fileResults'),
    detailEl=$('fileDetails'),labelEl=$('filePageInfo'),pageEl=$('filePageNumber'),
    volumeInfo=$('fileVolumeInfo'),selectionEl=$('fileSelectionId'),
    back=$('filePrev'),next=$('fileNext'),exportBtn=$('fileExport'),historyBack=$('fileHistoryBack'),
    databaseExport=$('fileDatabaseExport'),databasePick=$('fileDatabasePick'),
    databaseImport=$('fileDatabaseImport'),databaseConfirm=$('fileDatabaseConfirm'),
    databasePreview=$('fileDatabasePreview'),databaseStatus=$('fileDatabaseStatus');
  if(!modeEl||!resultsEl)return;
  let activeQuery={mode:'all'};
  let tokens=[null],pageIndex=0,requestVersion=0,detailVersion=0;
  let selectedId=null,busy=false,editBusy=false;
  const selectionHistory=[];
  let stagedDatabase=null,databaseBusy=false,importBusy=false;
  const editTools={
    selected:$('fileEditSelection'),fieldset:$('fileEditControls'),status:$('fileEditStatus'),
    metaKey:$('fileEditMetaKey'),metaType:$('fileEditMetaType'),metaValue:$('fileEditMetaValue'),
    relationType:$('fileEditRelationType'),relationTarget:$('fileEditRelationTarget'),
    subject:$('fileEditSubject')
  };
  function syncEditControls(){
    editTools.fieldset.disabled=selectedId===null||editBusy||databaseBusy;
    editTools.selected.textContent=selectedId===null?'No resource selected':'Editing resource #'+selectedId;
  }
  function editStatus(message){editTools.status.textContent=message}


  function status(text){volumeInfo.textContent=text}
  function markSelection(){
    for(const el of resultsEl.querySelectorAll('[data-resource-id]')){
      el.setAttribute('aria-current',String(Number(el.dataset.resourceId)===selectedId));
    }
  }
  function addDefinition(dl,label,value){
    const dt=document.createElement('dt'),dd=document.createElement('dd');
    dt.textContent=label;dd.textContent=String(value);dl.append(dt,dd);
  }
  function updateHistoryButton(){
    historyBack.disabled=selectionHistory.length===0;
    historyBack.title=selectionHistory.length
      ?'Return to resource #'+selectionHistory[selectionHistory.length-1]
      :'No previous resource';
  }
  function emptyDetail(message='Select a resource to inspect its metadata and relations.'){
    ++detailVersion;selectedId=null;selectionHistory.length=0;
    updateHistoryButton();exportBtn.disabled=true;
    selectionEl.textContent='No selection';detailEl.textContent=message;
    syncEditControls();markSelection();
  }
  function makeRelationSection(direction,resourceId,detailTicket){
    const section=document.createElement('section');
    section.className='file-relation-section';
    section.setAttribute('aria-label',direction==='out'?'Outgoing resource relations':'Incoming resource relations');
    const heading=document.createElement('h3');
    heading.textContent=direction==='out'?'OUTGOING RELATIONS':'INCOMING RELATIONS';
    const rowsEl=document.createElement('div');rowsEl.className='file-relation-list';
    const pager=document.createElement('div');pager.className='file-relation-pager';
    const previous=document.createElement('button');previous.type='button';previous.textContent='PREVIOUS';
    const label=document.createElement('span');label.className='small muted';label.textContent='Loading relations…';
    label.setAttribute('aria-live','polite');
    const nextPage=document.createElement('button');nextPage.type='button';nextPage.textContent='NEXT';
    previous.disabled=true;nextPage.disabled=true;
    pager.append(previous,label,nextPage);
    section.append(heading,rowsEl,pager);
    const state={tokens:[null],page:0,busy:false,serial:0};
    async function loadRelations(){
      const serial=++state.serial;
      state.busy=true;previous.disabled=true;nextPage.disabled=true;
      label.textContent='Loading relations…';
      try{
        const result=await queryRelationsPage(volume,resourceId,direction,state.tokens[state.page]);
        if(detailTicket!==detailVersion||serial!==state.serial)return;
        rowsEl.replaceChildren();
        if(result.rows.length===0){
          const none=document.createElement('p');none.className='small muted';
          none.textContent=state.page===0?'No '+(direction==='out'?'outgoing':'incoming')+' relations.':'No more relations.';
          rowsEl.append(none);
        }
        for(const row of result.rows){
          const item=document.createElement('button');
          item.type='button';item.className='file-relation-item';
          item.dataset.relatedId=String(row.relatedId);
          if(!row.entry)item.disabled=true;
          const name=document.createElement('span');name.className='file-relation-name';
          name.textContent='#'+row.relatedId+' · '+(row.entry?(row.entry.name??'(unnamed)'):'(missing resource)');
          const type=document.createElement('span');type.className='file-relation-type';
          type.textContent=(direction==='out'?'→ ':'← ')+row.relation.type;
          item.title=direction==='out'
            ?'Open target resource #'+row.relatedId
            :'Open source resource #'+row.relatedId;
          item.append(name,type);rowsEl.append(item);
        }
        label.textContent='Page '+(state.page+1)+' · '+result.rows.length+' shown'+(result.hasMore?' · more available':'');
        state.tokens[state.page+1]=result.hasMore?result.nextToken:null;
        state.tokens.length=state.page+2;
        previous.disabled=state.page===0;
        nextPage.disabled=!result.hasMore;
      }catch(e){
        if(detailTicket!==detailVersion||serial!==state.serial)return;
        rowsEl.replaceChildren();
        const failure=document.createElement('p');failure.className='small muted';
        failure.textContent='Could not load relations: '+e.message;
        rowsEl.append(failure);label.textContent='Relation query failed';
        previous.disabled=state.page===0;nextPage.disabled=true;
        log('FILE RELATIONS '+direction.toUpperCase()+' '+e.message);
      }finally{if(detailTicket===detailVersion&&serial===state.serial)state.busy=false}
    }
    previous.addEventListener('click',()=>{
      if(state.busy||state.page===0)return;
      state.page--;void loadRelations();
    });
    nextPage.addEventListener('click',()=>{
      if(state.busy||nextPage.disabled||state.tokens[state.page+1]==null)return;
      state.page++;void loadRelations();
    });
    rowsEl.addEventListener('click',event=>{
      const target=event.target.closest('button[data-related-id]');
      if(target&&!target.disabled&&rowsEl.contains(target)){
        void selectResource(Number(target.dataset.relatedId),'linked');
      }
    });
    void loadRelations();
    return section;
  }
  async function selectResource(id,navigation='direct'){
    if(!Number.isSafeInteger(id)||id<=0)return;
    if(navigation==='direct')selectionHistory.length=0;
    else if(navigation==='linked'&&selectedId!==null&&selectedId!==id){
      selectionHistory.push(selectedId);
      if(selectionHistory.length>100)selectionHistory.shift();
    }
    selectedId=id;exportBtn.disabled=true;selectionEl.textContent='#'+id;
    updateHistoryButton();syncEditControls();markSelection();detailEl.textContent='Loading resource…';
    const version=++detailVersion;
    try{
      const [entry,meta,subjects]=await Promise.all([volume.get(id),volume.listMetadata(id),volume.listSubjects(id)]);
      if(version!==detailVersion)return;
      if(!entry){emptyDetail('Resource no longer exists. Run the search again.');return}
      detailEl.replaceChildren();
      const header=document.createElement('div');header.className='file-detail-header';
      header.textContent=entry.name??'(unnamed resource)';detailEl.append(header);
      const dl=document.createElement('dl');
      addDefinition(dl,'Resource ID','#'+entry.id);
      addDefinition(dl,'Name',entry.name??'(unnamed)');
      addDefinition(dl,'Size',entry.size.toLocaleString()+' bytes');
      detailEl.append(dl);
      const heading=document.createElement('h3');heading.textContent='METADATA ('+meta.length+')';
      detailEl.append(heading);
      if(meta.length===0){
        const none=document.createElement('p');none.className='small muted';
        none.textContent='No metadata associated with this resource.';detailEl.append(none);
      }else{
        const table=document.createElement('table');table.className='file-meta-table';
        for(const item of meta){
          const tr=document.createElement('tr'),tdKey=document.createElement('td'),tdVal=document.createElement('td');
          tdKey.textContent=item.key;
          tdVal.textContent=typeof item.value==='string'?JSON.stringify(item.value):String(item.value);
          tdVal.title=typeof item.value;
          tr.append(tdKey,tdVal);table.append(tr);
        }
        detailEl.append(table);
      }
      const sh=document.createElement('h3');sh.textContent='SUBJECTS ('+subjects.length+')';detailEl.append(sh);
      const topics=document.createElement('p');topics.className='small';
      topics.textContent=subjects.length?subjects.join(' · '):'No subjects assigned.';detailEl.append(topics);
      detailEl.append(makeRelationSection('out',id,version));
      detailEl.append(makeRelationSection('in',id,version));
      exportBtn.disabled=false;
    }catch(e){
      if(version!==detailVersion)return;
      detailEl.textContent='Could not read resource metadata: '+e.message;
      exportBtn.disabled=true;
      log('FILE DETAILS '+e.message);
    }
  }
  function renderResults(rows){
    resultsEl.replaceChildren();
    if(rows.length===0){
      const empty=document.createElement('div');empty.className='file-empty';
      empty.textContent='No matching resources.';resultsEl.append(empty);emptyDetail('No resource selected.');return;
    }
    const fragment=document.createDocumentFragment();
    for(const row of rows){
      const btn=document.createElement('button');btn.type='button';
      btn.className='file-result';btn.dataset.resourceId=String(row.id);
      btn.setAttribute('aria-label','Select resource #'+row.id+' '+(row.name??'(unnamed)'));
      const name=document.createElement('span');name.className='file-result-name';
      name.textContent='#'+row.id+' · '+(row.name??'(unnamed)');
      const size=document.createElement('span');size.className='file-result-size';
      size.textContent=row.size.toLocaleString()+' B';
      btn.append(name,size);fragment.append(btn);
    }
    resultsEl.append(fragment);
    const desired=rows.some(e=>e.id===selectedId)?selectedId:rows[0].id;
    void selectResource(desired);
  }
  async function loadPage(){
    const ticket=++requestVersion;
    busy=true;back.disabled=true;next.disabled=true;
    labelEl.textContent='Searching…';status('Reading indexed resources…');
    try{
      if(!volume)throw Error('IndexedDB unavailable');
      const result=await queryPage(volume,activeQuery,tokens[pageIndex]);
      if(ticket!==requestVersion)return;
      renderResults(result.rows);
      pageEl.textContent='Page '+(pageIndex+1);
      labelEl.textContent=result.rows.length+' shown'+(result.hasMore?' · more available':'');
      back.disabled=pageIndex===0;
      next.disabled=!result.hasMore;
      // The continuation token is saved only after successful execution.
      tokens[pageIndex+1]=result.hasMore?result.nextToken:null;
      tokens.length=pageIndex+2;
      status('CePrUgna CRM RC1 · origin '+location.origin+' · '+(['combined','expression'].includes(activeQuery.mode)?'SEARCH '+result.driver+' · '+result.examined+' candidates':'indexed search')+(result.index?' · cache '+result.index.hits+' hits / '+result.index.misses+' misses':'')+' · page '+(pageIndex+1));
    }catch(e){
      if(ticket!==requestVersion)return;
      labelEl.textContent='Search failed';pageEl.textContent='Page '+(pageIndex+1);
      resultsEl.replaceChildren();emptyDetail('No resource selected.');
      status('FILE SEARCH ERROR: '+e.message);log('FILE SEARCH '+e.message);
    }finally{
      if(ticket===requestVersion){busy=false;back.disabled=pageIndex===0}
    }
  }
  function parseQuery(){
    const mode=modeEl.value;
    if(mode==='all')return{mode};
    if(mode==='id'){
      const text=queryEl.value.trim();
      if(!/^[1-9][0-9]*$/.test(text))throw Error('Enter a positive resource ID');
      const id=Number(text);
      if(!Number.isSafeInteger(id)||id>0xffffffff)throw Error('Resource ID exceeds U32');
      return{mode,id};
    }
    if(mode==='name'){
      const name=queryEl.value;
      if(!name)throw Error('Enter a name prefix (case-sensitive)');
      if(bytes(name)>160)throw Error('Name prefix exceeds 160 UTF-8 bytes');
      return{mode,name};
    }
    if(mode==='expression'){const expression=queryEl.value;root.CePrSearch.parseExpression(expression);return {mode,expression};}
    if(mode==='combined'){
      const filters={name:queryEl.value,subjects:$('fileSearchSubjects').value.split(';').map(s=>s.trim()).filter(Boolean)};
      const pkg=$('fileSearchPackage').value.trim();
      if(pkg){if(!/^[1-9][0-9]*$/.test(pkg))throw Error('Enter a positive package ID');filters.packageId=Number(pkg)}
      const key=keyEl.value.trim();
      if(key){let value=valueEl.value;
        if(typeEl.value==='number'){if(!value.trim())throw Error('Enter a numeric metadata value');value=Number(value)}
        filters.metadata=[{key,value}];
      }else if(valueEl.value!=='')throw Error('Enter a metadata key or clear the value');
      root.CePrSearch.normalize(filters);return {mode,filters};
    }
    if(mode==='metadata'){
      const key=keyEl.value.trim();
      if(!key||bytes(key)>96)throw Error('Metadata key must have 1–96 UTF-8 bytes');
      let value=valueEl.value;
      if(typeEl.value==='number'){
        if(!value.trim())throw Error('Enter a numeric metadata value');
        value=Number(value);
        if(!Number.isFinite(value))throw Error('Metadata value must be a finite number');
      }
      return{mode,key,value};
    }
    throw Error('Unknown search mode');
  }
  async function search(queryOverride=null){
    try{activeQuery=queryOverride??parseQuery()}
    catch(e){
      ++requestVersion;busy=false;back.disabled=true;next.disabled=true;
      resultsEl.replaceChildren();emptyDetail('No resource selected.');
      labelEl.textContent='Invalid search';status(e.message);return;
    }
    tokens=[null];pageIndex=0;
    await loadPage();
  }
  function switchFields(){
    const mode=modeEl.value;
    const textMode=mode==='id'||mode==='name'||mode==='combined'||mode==='expression';
    const metaMode=mode==='metadata'||mode==='combined';
    $('fileExpressionHelp').hidden=mode!=='expression';
    $('fileCombinedFields').hidden=mode!=='combined';
    for(const input of [$('fileSearchSubjects'),$('fileSearchPackage')])input.disabled=mode!=='combined';
    const searchButton=$('fileSearch');
    searchButton.textContent=mode==='all'?'REFRESH':'SEARCH';
    searchButton.title=mode==='all'?'Refresh the resource list':'Run the selected indexed query';
    queryEl.hidden=!textMode;queryEl.disabled=!textMode;
    queryEl.placeholder=mode==='expression'?'content:"perceptron" OR subject:"fpga"':mode==='id'?'Resource ID':mode==='combined'?'Name contains (optional)…':'Name starts with…';
    keyEl.hidden=!metaMode;keyEl.disabled=!metaMode;
    valueEl.hidden=!metaMode;valueEl.disabled=!metaMode;
    typeEl.hidden=!metaMode;typeEl.disabled=!metaMode;
  }
  modeEl.addEventListener('change',()=>{
    switchFields();
    if(modeEl.value==='all')void search();
    else{
      ++requestVersion;busy=false;tokens=[null];pageIndex=0;
      resultsEl.replaceChildren();emptyDetail('Enter the search criteria and press SEARCH.');
      labelEl.textContent='Enter search criteria';pageEl.textContent='Page 1';
      back.disabled=true;next.disabled=true;
      status(modeEl.value==='expression'?'Expression search: NOT, AND, OR; use parentheses.':modeEl.value==='combined'?'Combined search: all supplied filters must match.':'Search is restricted to IndexedDB indexes; no full catalog scan.');
    }
  });
  for(const input of [queryEl,keyEl,valueEl,$('fileSearchSubjects'),$('fileSearchPackage')]){
    input.addEventListener('keydown',event=>{
      if(event.key==='Enter'){
        event.preventDefault();event.stopPropagation();void search();
      }
    });
  }
  $('fileSearch').addEventListener('click',()=>void search());
  back.addEventListener('click',()=>{if(busy||pageIndex===0)return;pageIndex--;void loadPage()});
  next.addEventListener('click',()=>{if(busy||next.disabled||tokens[pageIndex+1]==null)return;pageIndex++;void loadPage()});
  historyBack.addEventListener('click',()=>{
    if(!selectionHistory.length)return;
    const previousId=selectionHistory.pop();
    void selectResource(previousId,'back');
  });
  resultsEl.addEventListener('click',event=>{
    const btn=event.target.closest('button[data-resource-id]');
    if(btn&&resultsEl.contains(btn))void selectResource(Number(btn.dataset.resourceId));
  });
  exportBtn.addEventListener('click',async()=>{
    try{
      if(!selectedId||!volume)throw Error('Select a resource first');
      const [entry,blob]=await Promise.all([volume.get(selectedId),volume.getBlob(selectedId)]);
      if(!entry||!blob)throw Error('Selected resource has no BLOB');
      const url=URL.createObjectURL(blob),a=document.createElement('a');
      a.href=url;a.download=entry.name||('resource_'+entry.id+'.bin');
      document.body.append(a);a.click();a.remove();setTimeout(()=>URL.revokeObjectURL(url),1000);
      log('FILE EXPORT BLOB id='+entry.id+' ('+entry.size+' B)');
    }catch(e){status('FILE EXPORT ERROR: '+e.message);log('FILE EXPORT '+e.message)}
  });
  // Whole-database backup/restore is independent of single-BLOB transfer.
  // Restore replaces all authoritative stores and invalidates derived indexes;
  // it never merges records or remaps resource IDs.
  function databaseMessage(message){databaseStatus.textContent=message}
  function databaseSync(){
    databaseExport.disabled=databaseBusy;
    databasePick.disabled=databaseBusy;
    databaseConfirm.disabled=databaseBusy||!stagedDatabase;
    databaseImport.disabled=databaseBusy||importBusy||editBusy||!stagedDatabase||!databaseConfirm.checked;
    $('fileImport').disabled=databaseBusy||importBusy;
    syncEditControls();
  }
  databaseExport.addEventListener('click',async()=>{
    if(databaseBusy)return;
    databaseBusy=true;databaseSync();databaseMessage('Reading a consistent FILE database snapshot…');
    try{
      if(!volume)throw Error('IndexedDB unavailable');
      const result=await root.CePrDatabaseBackup.exportDatabase(volume);
      const url=URL.createObjectURL(result.blob),a=document.createElement('a');
      a.href=url;
      a.download='CePrUgna_CRM_RC1_backup_'+new Date().toISOString().replace(/[:.]/g,'-')+'.cepr-db.json';
      document.body.append(a);a.click();a.remove();
      setTimeout(()=>URL.revokeObjectURL(url),5000);
      const msg='DATABASE EXPORTED: '+result.counts.entries+' entries, '+
        result.counts.blobs+' BLOBs, '+result.counts.metadata+' metadata rows, '+
        result.counts.relations+' relations, '+result.counts.subjects+' subjects ('+result.blob.size+' bytes).';
      databaseMessage(msg);log('FILE '+msg);
    }catch(e){databaseMessage('DATABASE EXPORT ERROR: '+e.message);log('FILE DATABASE EXPORT '+e.message)}
    finally{databaseBusy=false;databaseSync()}
  });
  databasePick.addEventListener('change',async event=>{
    const file=event.target.files?.[0];
    stagedDatabase=null;databaseConfirm.checked=false;databaseSync();
    if(!file)return;
    databaseBusy=true;databaseSync();databaseMessage('Verifying FILE database SHA-256 and resource references…');
    try{
      if(file.size>root.CePrDatabaseBackup.MAX_PACKAGE)throw Error('Backup exceeds the 96 MiB RC1 limit');
      const parsed=await root.CePrDatabaseBackup.parseDatabase(await file.text());
      stagedDatabase=parsed;
      const c=parsed.counts;
      databasePreview.textContent='VALID FILE DATABASE BACKUP · JSON v3'+
        '\nEntries: '+c.entries+' · BLOBs: '+c.blobs+' · metadata: '+c.metadata+
        ' · relations: '+c.relations+' · subjects: '+c.subjects+' · highest ID: '+c.highId+'\nBinary content: '+c.binaryBytes+' bytes'+
        '\nOriginal resource IDs will be preserved. The entire current database will be replaced.';
      databaseMessage('Validated. Export your current database first, then check the replacement acknowledgment.');
    }catch(e){
      databasePreview.textContent='Backup rejected. No database data was changed.';
      databaseMessage('DATABASE BACKUP ERROR: '+e.message);
      log('FILE DATABASE BACKUP '+e.message);
    }finally{databaseBusy=false;databaseSync();event.target.value=''}
  });
  databaseConfirm.addEventListener('change',databaseSync);
  databaseImport.addEventListener('click',async()=>{
    if(databaseBusy||editBusy||importBusy||!stagedDatabase||!databaseConfirm.checked)return;
    databaseBusy=true;databaseSync();
    const parsed=stagedDatabase;
    try{
      if(!volume)throw Error('IndexedDB unavailable');
      const current=await root.CePrDatabaseBackup.countCurrent(volume);
      const c=parsed.counts;
      const note='REPLACE THE ENTIRE CURRENT CePrUgna FILE DATABASE?\n\n'+
        'Current archive: '+current+' entries.\n'+
        'Backup: '+c.entries+' entries, '+c.blobs+' BLOBs, '+c.metadata+
        ' metadata rows, '+c.relations+' relations, '+c.subjects+' subjects.\n\n'+
        'ALL current entries, BLOBs, metadata, relations, subjects and allocator will be replaced.\n'+
        'This cannot be undone without a separate backup. Choose End session in Tools and close other CePrUgna tabs before proceeding.\n'+
        'The replacement uses ONE IndexedDB transaction; any failure aborts it.';
      if(!window.confirm(note))return;
      if(!databaseConfirm.checked||stagedDatabase!==parsed)return;
      databaseBusy=true;databaseSync();databaseMessage('Restoring the complete FILE database atomically…');
      await restoreArchive(()=>root.CePrDatabaseBackup.replaceDatabase(volume,parsed));
      emptyDetail();
      stagedDatabase=null;databaseConfirm.checked=false;
      databasePreview.textContent='Database restored. Select another backup to restore again.';
      modeEl.value='all';queryEl.value='';keyEl.value='';valueEl.value='';switchFields();
      await search({mode:'all'});
      databaseMessage('DATABASE RESTORED: '+c.entries+' entries, '+c.metadata+
        ' metadata rows, '+c.relations+' relations, '+c.subjects+' subjects. Resource IDs preserved.');
      log('FILE DATABASE RESTORED entries='+c.entries+' relations='+c.relations);
    }catch(e){
      databaseMessage('DATABASE RESTORE ERROR: '+e.message+'. If the transaction failed, the original archive remains intact.');
      log('FILE DATABASE RESTORE '+e.message);
    }finally{databaseBusy=false;databaseSync()}
  });
  // All modifications act only on the captured selection. An ongoing edit does
  // not silently switch targets if the user navigates elsewhere while it runs.
  function requireEditId(){
    if(!volume)throw Error('IndexedDB unavailable');
    if(!Number.isSafeInteger(selectedId)||selectedId<=0)throw Error('Select a resource first');
    return selectedId;
  }
  function parsedMeta(){
    const key=editTools.metaKey.value.trim();
    if(!key||bytes(key)>96)throw Error('Metadata key must have 1–96 UTF-8 bytes');
    const text=editTools.metaValue.value;
    if(editTools.metaType.value==='number'){
      if(!text.trim())throw Error('Enter a numeric metadata value');
      const value=Number(text);
      if(!Number.isFinite(value))throw Error('Metadata value must be a finite number');
      return {key,value};
    }
    if(bytes(text)>128)throw Error('Metadata value exceeds 128 UTF-8 bytes');
    return {key,value:text};
  }
  function parsedRelation(){
    const type=editTools.relationType.value.trim();
    if(!type||bytes(type)>128)throw Error('Relation type must have 1–128 UTF-8 bytes');
    const str=editTools.relationTarget.value.trim();
    if(!/^[1-9][0-9]*$/.test(str))throw Error('Target ID must be a positive integer');
    const targetId=Number(str);
    if(!Number.isSafeInteger(targetId)||targetId>0xffffffff)throw Error('Target ID is outside U32');
    return {type,targetId};
  }
  // Single primary-key lookup; avoid materializing every outgoing relation.
  async function outgoingExists(sourceId,type,targetId){
    const db=await volume.db();
    return new Promise((resolve,reject)=>{
      let tx;
      try{tx=db.transaction(['relations'],'readonly')}catch(e){reject(e);return}
      const req=tx.objectStore('relations').get([sourceId,type,targetId]);
      let found=false;
      req.onsuccess=()=>{found=Boolean(req.result)};
      tx.oncomplete=()=>resolve(found);
      tx.onabort=()=>reject(tx.error||Error('Relation lookup aborted'));
    });
  }
  async function editOperation(kind){
    if(editBusy||databaseBusy)return;
    let id;
    try{
      id=requireEditId();
      let args;
      if(kind==='resource-delete'){
        if(!window.confirm('Permanently delete resource #'+id+'?\n\nDeletion is refused if ANY incoming or outgoing relation exists.\nThe BLOB and metadata will be permanently removed.'))return;
      }else if(kind==='meta-save'||kind==='meta-remove'){
        args=kind==='meta-save'?parsedMeta():{key:editTools.metaKey.value.trim()};
        if(!args.key||args.key.length>128)throw Error('Metadata key must contain 1–128 characters');
        if(kind==='meta-remove'){
          if((await volume.getMetadata(id,args.key))===null)throw Error('Metadata key does not exist');
          if(selectedId!==id)return;
          if(!window.confirm('Remove metadata key "'+args.key+'" from resource #'+id+'?'))return;
        }
      }else if(kind==='subject-add'||kind==='subject-remove'){
        args={subject:editTools.subject.value};
        if(!args.subject.trim())throw Error('Enter a subject');
        if(kind==='subject-remove'&&selectedId===id){
          if(!window.confirm('Remove subject from resource #'+id+'?'))return;
        }
      }else{
        args=parsedRelation();
        if(kind==='relation-remove'){
          if(!(await outgoingExists(id,args.type,args.targetId)))throw Error('Outgoing relation does not exist');
          if(selectedId!==id)return;
          if(!window.confirm('Remove relation #'+id+' — '+args.type+' → #'+args.targetId+'?'))return;
        }
      }
      if(selectedId!==id)throw Error('Selection changed; retry the edit');
      editBusy=true;syncEditControls();editStatus('Updating resource #'+id+'…');
      if(kind==='meta-save')await volume.setMetadata(id,args.key,args.value);
      else if(kind==='meta-remove')await volume.deleteMetadata(id,args.key);
      else if(kind==='subject-add')await volume.addSubject(id,args.subject);
      else if(kind==='subject-remove')await volume.removeSubject(id,args.subject);
      else if(kind==='relation-add')await volume.addRelation(id,args.type,args.targetId);
      else if(kind==='relation-remove')await volume.removeRelation(id,args.type,args.targetId);
      else if(kind==='resource-delete')await volume.deleteEntry(id);
      else throw Error('Unknown edit operation');
      const action=({'meta-save':'METADATA SAVED','meta-remove':'METADATA REMOVED','subject-add':'SUBJECT ADDED','subject-remove':'SUBJECT REMOVED','relation-add':'RELATION ADDED','relation-remove':'RELATION REMOVED','resource-delete':'RESOURCE DELETED'})[kind];
      log('FILE '+action+' id='+id);
      if(kind==='resource-delete'){
        if(selectedId===id)emptyDetail('Resource #'+id+' was permanently deleted.');
        await loadPage();
        editStatus(action+' #'+id+'.');
      }else{
        if(selectedId===id)await selectResource(id,'refresh');
        editStatus(action+' for resource #'+id+'. Run the search again if the edit affects the current filter.');
      }
    }catch(e){
      editStatus((e.code==='HAS_RELATIONS'?'DELETE BLOCKED: ':'EDIT ERROR: ')+e.message);
      log('FILE EDIT '+e.message);
    }finally{editBusy=false;syncEditControls()}
  }
  $('fileMetaSave').addEventListener('click',()=>void editOperation('meta-save'));
  $('fileMetaDelete').addEventListener('click',()=>void editOperation('meta-remove'));
  $('fileSubjectAdd').addEventListener('click',()=>void editOperation('subject-add'));
  $('fileSubjectRemove').addEventListener('click',()=>void editOperation('subject-remove'));
  $('fileRelationAdd').addEventListener('click',()=>void editOperation('relation-add'));
  $('fileRelationRemove').addEventListener('click',()=>void editOperation('relation-remove'));
  $('fileResourceDelete').addEventListener('click',()=>void editOperation('resource-delete'));
  $('fileImport').addEventListener('change',async event=>{
    const file=event.target.files?.[0];if(!file||databaseBusy||importBusy)return;
    importBusy=true;databaseSync();
    try{
      if(!volume)throw Error('IndexedDB unavailable');
      const metadata=await root.CePrCatalogMetadata.importMetadata(file,{useReportedModified:$('catalogImportModified').checked});
      const entry=await volume.fileCommitCreate(file.name,file,metadata);
      modeEl.value='id';queryEl.value=String(entry.id);switchFields();
      await search({mode:'id',id:entry.id});
      log('FILE CRM IMPORT id='+entry.id+' '+file.name+' ('+entry.size+' B)');
    }catch(e){status('FILE IMPORT ERROR: '+e.message);log('FILE IMPORT '+e.message)}
    finally{importBusy=false;databaseSync();event.target.value=''}
  });
  syncEditControls();databaseSync();switchFields();void search();
  return Object.freeze({queryPage,search});
}

root.CePrResourceBrowser=Object.freeze({mount,queryPage,queryRelationsPage,PAGE_SIZE});
})(typeof globalThis!=='undefined'?globalThis:this);
