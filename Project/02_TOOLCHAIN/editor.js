'use strict';
(() => {
  const $ = id => document.getElementById(id);
  const core = globalThis.CeprEditorCore, examples = globalThis.CEPR_EXAMPLES;
  if (!core || !examples) {
    $('message').textContent = 'File dell’editor mancanti. Estrai l’intera ZIP e riapri START_EDITOR.html.';
    $('message').className = 'error'; $('compile').disabled = true; return;
  }
  const state = {libraries:[], result:null, dirty:false, revision:0, pendingDraft:null};
  const key = 'ceprugna.editor.v1.workspace';
  const outputs = ['copyPaste','downloadPaste','downloadBin','downloadAsm','downloadSdk','downloadLibrary'];
  let draftTimer;
  function message(text, kind='') { $('message').textContent=text; $('message').className=kind; }
  function workspace() {
    return {format:'CeprWorkspace', version:1, project:$('project').value, source:$('source').value,
      libraries:state.libraries, toolchain:core.versions};
  }
  function validateWorkspace(v) {
    if (!v || v.format!=='CeprWorkspace' || v.version!==1 || typeof v.project!=='string' || typeof v.source!=='string')
      throw new Error('Il file non è un lavoro CePr versione 1.');
    return {...v,libraries:core.normalizeLibraries(v.libraries || [])};
  }
  function draft() {
    if(state.pendingDraft) {
      $('draftStatus').textContent='Bozza precedente disponibile: scegli Ripristina o Scarta.'; return;
    }
    try {localStorage.setItem(key,JSON.stringify(workspace()));
      $('draftStatus').textContent='Bozza locale aggiornata · Salva lavoro per conservarla in un file.';
    } catch { $('draftStatus').textContent='Bozza locale non disponibile · Usa Salva lavoro.'; }
  }
  function invalidate(text='Modifiche da compilare.') {
    state.result=null; state.revision++;
    outputs.forEach(id=>$(id).disabled=true);
    $('output').value=''; $('diagnostics').textContent='';
    $('resultKind').textContent='Da compilare'; $('resultSummary').textContent=text;
  }
  function changed() {
    state.dirty=true; invalidate(); updateSourceInfo();
    message('Sorgente, progetto o librerie modificati: compila per aggiornare il risultato.');
    clearTimeout(draftTimer);draftTimer=setTimeout(draft,250);
  }
  function updateSourceInfo() {
    $('sourceInfo').textContent=$('source').value.split('\n').length+' righe · .cepr';
  }
  function renderLibraries() {
    $('libraries').replaceChildren();
    if(!state.libraries.length) {
      const item=document.createElement('li');item.textContent='Nessuna libreria importata';$('libraries').append(item);
    }
    state.libraries.forEach((lib,i)=>{
      const item=document.createElement('li'),label=document.createElement('span'),button=document.createElement('button');
      label.textContent=lib.name+' '+lib.version;button.textContent='×';
      button.setAttribute('aria-label','Rimuovi '+lib.name+' '+lib.version);
      button.addEventListener('click',()=>{state.libraries.splice(i,1);renderLibraries();changed();});
      item.append(label,button);$('libraries').append(item);
    });
  }
  function mayReplace() {return !state.dirty || confirm('Sostituire il contenuto modificato? Usa Salva lavoro se vuoi conservarlo.');}
  function applyWorkspace(v,note='',dirty=true) {
    $('project').value=v.project; $('source').value=v.source;
    state.libraries=v.libraries;state.dirty=dirty;
    invalidate();renderLibraries();updateSourceInfo();$('exampleNote').textContent=note;
    if(dirty) draft();
  }
  function name() {
    // Prefer the self-describing CePr module; fall back to legacy project metadata.
    for(const line of $('source').value.split(/\r?\n/)){
      const m=line.match(/^\s*(?:MODULE|LIBRARY)\s+([A-Za-z_][A-Za-z_0-9]*)\s*(?:;.*)?$/i);
      if(m)return m[1].toUpperCase();
    }
    try{return core.parseProject($('project').value).name;}catch{return 'PROGRAMMA';}
  }
  function download(filename,body,type='text/plain;charset=utf-8') {
    const url=URL.createObjectURL(new Blob([body],{type})),a=document.createElement('a');
    a.href=url;a.download=filename;a.hidden=true;document.body.append(a);a.click();a.remove();
    setTimeout(()=>URL.revokeObjectURL(url),1000);
  }
  function compile() {
    invalidate('Compilazione in corso…');
    try {
      const r=core.compile($('project').value,$('source').value,state.libraries);
      state.result=r;
      $('downloadAsm').disabled=false;$('downloadSdk').disabled=false;
      $('resultKind').textContent=r.kind==='LIBRARY'?'Libreria compilata':'Modulo compilato';
      if(r.kind==='LIBRARY') {
        $('output').value=r.libraryJSON;$('downloadLibrary').disabled=false;
        $('resultSummary').textContent=r.name+' · Libreria .cpl.json pronta. Importala nei progetti che la dichiarano con USE.';
      } else {
        ['copyPaste','downloadPaste','downloadBin'].forEach(id=>$(id).disabled=false);
        if(r.format===6){$('copyPaste').disabled=true;$('downloadPaste').disabled=true;}
        $('output').value=r.format===6?'CPM6: scarica il file .bin e usa LOAD MODULE FILE del Browser Client 0.7.0.':r.paste;
        const mode=(r.abi.features&0x600)?'Richiede LINKTERM':(r.abi.features&0x10)?'Flusso RAW esplicito':'CONSOLE gestita dall’OS';
        $('resultSummary').textContent=r.name+' · '+r.bytes.length+' byte · SUM16 0x'+r.sum16.toString(16).toUpperCase().padStart(4,'0')+
          ' · ABI '+r.abi.major+'.'+r.abi.minor+'\n'+mode+' · Comandi: '+r.commands.join(', ');
        if(!r.fitsTarget)$('resultSummary').textContent+='\nATTENZIONE: il modulo supera il limite di memoria previsto per questo formato.';
        if(r.format===6)$('resultSummary').textContent+='\nFormato CPM6, ISA 3.0. Invia il .bin con LINK DATA; non usare PASTE raw.';
      }
      $('diagnostics').textContent=r.warnings.map(w=>w.message||String(w)).join('\n');
      message(r.kind==='LIBRARY'?'Libreria pronta per l’esportazione.':(r.format===6?'Compilazione CPM6 completata. Scarica il .bin e usa LOAD MODULE FILE nel Browser Client.':'Compilazione completata. Scarica il PASTE e caricalo nel client.'),r.fitsTarget===false?'error':'success');
    } catch(e) {
      state.result=null;$('resultKind').textContent='Errore';
      $('resultSummary').textContent='Compilazione non riuscita. Nessun output esportabile.';
      const problem=core.explainError(e,$('project').value,$('source').value);
      $('diagnostics').textContent=problem;message(problem,'error');
    }
  }
  for(const id of ['source','project']) {
    $(id).addEventListener('input',changed);
    $(id).addEventListener('keydown',event=>{
      if(event.key==='Tab'&&!event.shiftKey){event.preventDefault();const el=event.target;
        el.setRangeText('    ',el.selectionStart,el.selectionEnd,'end');changed();}
      if(event.key==='Escape')event.target.blur();
    });
  }
  document.addEventListener('keydown',e=>{if((e.ctrlKey||e.metaKey)&&e.key==='Enter'){e.preventDefault();compile();}});
  window.addEventListener('beforeunload',e=>{if(state.dirty){e.preventDefault();e.returnValue='';}});
  $('compile').addEventListener('click',compile);
  const groups={START:'Primi passi',LIBRARY:'Librerie CePr',VECTOR:'Grafica con la libreria VECTOR',RASTER:'Grafica con la libreria RASTER',TERMINAL:'Testo con la libreria TERMINAL',INPUT:'Interazione con la libreria INPUT',DATA:'Oggetti binari con DATATX',SOUND:'Toni con la libreria SOUND',SYNTH:'Sintesi con la libreria SYNTH',PCM:'Campioni con la libreria PCM',LABS:'LAB della Complete 1.9.0',STREAM:'Diagnostica RAW'};
  for(const [id,label] of Object.entries(groups)) {
    const group=document.createElement('optgroup');group.label=label;
    for(const e of examples.filter(e=>e.group===id)) {
      const option=document.createElement('option');option.value=e.id;option.textContent=e.label;group.append(option);
    }
    $('example').append(group);
  }
  $('loadExample').addEventListener('click',()=>{
    if(!mayReplace())return;
    const e=examples.find(e=>e.id===$('example').value);
    applyWorkspace(validateWorkspace({format:'CeprWorkspace',version:1,...e}),e.note);
    message('Esempio '+e.label+' caricato. Premi Compila.');
  });
  for(const [button,input] of [['openSource','sourceFile'],['openProject','projectFile'],['addLibraries','libraryFiles'],['openWorkspace','workspaceFile']])
    $(button).addEventListener('click',()=>{$(input).value='';$(input).click();});
  for(const [input,target] of [['sourceFile','source'],['projectFile','project']]) {
    $(input).addEventListener('change',async()=>{
      const file=$(input).files[0];if(!file)return;
      try {const content=await file.text();if(!mayReplace())return;
        $(target).value=content;
        let oldProjectDetached=false;
        if(target==='source'){
          const newDecl=content.match(/^\s*(?:MODULE|LIBRARY)\s+([A-Z_][A-Z0-9_]*)/im);
          const previousDecl=$('project').value.match(/^\s*(?:MODULE|LIBRARY)\s+([A-Z_][A-Z0-9_]*)/im);
          if(newDecl&&previousDecl&&newDecl[1].toUpperCase()!==previousDecl[1].toUpperCase()){
            // Avoid silently pairing an imported standalone program with a stale example project.
            $('project').value='';oldProjectDetached=true;
          }
        }
        $('exampleNote').textContent='';changed();message('Aperto '+file.name+'.'+(oldProjectDetached?' Progetto precedente scollegato.':''));
      } catch(e){message('Apertura non riuscita: '+e.message,'error');}
    });
  }
  $('libraryFiles').addEventListener('change',async()=>{
    try {
      const added=await Promise.all(Array.from($('libraryFiles').files).map(async f=>JSON.parse(await f.text())));
      const next=core.normalizeLibraries([...state.libraries,...added]);
      state.libraries=next;renderLibraries();changed();message('Librerie importate. Le direttive USE scelgono quali collegare.');
    } catch(e){message('Importazione annullata: '+e.message,'error');}
  });
  $('workspaceFile').addEventListener('change',async()=>{
    const file=$('workspaceFile').files[0];if(!file)return;
    try {const v=validateWorkspace(JSON.parse(await file.text()));if(!mayReplace())return;
      applyWorkspace(v,'',false);draft();message('Lavoro aperto: '+file.name+'.');
    } catch(e){message('Lavoro non aperto: '+e.message,'error');}
  });
  $('saveWorkspace').addEventListener('click',()=>{
    download(name()+'.cepr-workspace.json',JSON.stringify(workspace(),null,2)+'\n','application/json');
    state.dirty=false;draft();message('File di lavoro preparato. Contiene sorgente, progetto e librerie.');
  });
  $('saveProject').addEventListener('click',()=>download(name()+'.project',$('project').value));
  $('saveSource').addEventListener('click',()=>download(name()+'.cepr',$('source').value));
  const downloads={
    downloadPaste:r=>[r.name+'_PASTE.txt',r.paste],downloadBin:r=>[r.name+'.bin',r.bytes,'application/octet-stream'],
    downloadAsm:r=>[r.name+'.asm',r.assembly],downloadSdk:r=>[r.name+'.sdk-project',r.sdkProject],
    downloadLibrary:r=>[r.name+'.cpl.json',r.libraryJSON,'application/json'],
  };
  for(const [id,args] of Object.entries(downloads))$(id).addEventListener('click',()=>{if(state.result)download(...args(state.result));});
  $('copyPaste').addEventListener('click',async()=>{
    const r=state.result;if(!r?.paste)return;
    try {await navigator.clipboard.writeText(r.paste);message('PASTE copiato.','success');}
    catch {
      if(state.result!==r)return;
      $('output').focus();$('output').select();
      try {if(!document.execCommand('copy'))throw Error('clipboard');message('PASTE copiato.','success');}
      catch {message('PASTE selezionato: premi Ctrl/Cmd+C oppure usa Scarica PASTE.');}
    }
  });
  $('restoreDraft').addEventListener('click',()=>{
    if(!state.pendingDraft||!mayReplace())return;
    const v=state.pendingDraft;state.pendingDraft=null;$('restoreBar').hidden=true;
    applyWorkspace(v,'',true);message('Bozza ripristinata. Compila per generare nuovi output.');
  });
  $('discardDraft').addEventListener('click',()=>{
    state.pendingDraft=null;$('restoreBar').hidden=true;
    try{localStorage.removeItem(key);}catch{}
    $('draftStatus').textContent='Usa Salva lavoro per conservare il progetto.';
  });
  const initial=examples.find(e=>e.id==='HELLO');
  applyWorkspace(validateWorkspace({format:'CeprWorkspace',version:1,...initial}),initial.note,false);
  try {const raw=localStorage.getItem(key);if(raw){state.pendingDraft=validateWorkspace(JSON.parse(raw));$('restoreBar').hidden=false;}}
  catch {$('draftStatus').textContent='Bozza locale non disponibile · Usa Salva lavoro.';}
})();
