#!/usr/bin/env node
'use strict';
// DOM simulation only. This is not a rendering test or a real browser/clipboard/download test.
const fs=require('fs'),path=require('path'),assert=require('assert');
const {JSDOM,VirtualConsole}=require('jsdom');
const root=path.resolve(__dirname,'..'),core=require('../02_TOOLCHAIN/editor_core.js');
const pause=()=>new Promise(r=>setTimeout(r,15));
async function open(storage=new Map(),blockedStorage=false){
  const errors=[],downloads=[],blobs=new Map();let serial=0,answer=true,clipboard='';
  const vc=new VirtualConsole();vc.on('jsdomError',e=>errors.push(e.message));
  const dom=await JSDOM.fromFile(path.join(root,'02_TOOLCHAIN','START_EDITOR.html'),{
    runScripts:'dangerously',resources:'usable',pretendToBeVisual:true,virtualConsole:vc,
    beforeParse(w){
      w.Blob=Blob;w.File=File;
      w.URL.createObjectURL=b=>{const id='blob:test-'+(++serial);blobs.set(id,b);return id;};
      w.URL.revokeObjectURL=id=>blobs.delete(id);
      w.confirm=()=>answer;
      Object.defineProperty(w,'localStorage',{get(){if(blockedStorage)throw new Error('Storage blocked');return {
        getItem:k=>storage.get(k)||null,setItem:(k,v)=>storage.set(k,String(v)),removeItem:k=>storage.delete(k)};}});
      Object.defineProperty(w.navigator,'clipboard',{configurable:true,value:{writeText:async text=>{clipboard=text;}}});
      w.document.addEventListener('click',e=>{if(e.target.tagName==='A'&&e.target.hasAttribute('download')){
        e.preventDefault();downloads.push({name:e.target.download,blob:blobs.get(e.target.href)});}});
    }
  });
  if(dom.window.document.readyState!=='complete')await new Promise((resolve,reject)=>{
    const t=setTimeout(()=>reject(new Error('DOM load timeout')),8000);
    dom.window.addEventListener('load',()=>{clearTimeout(t);resolve();},{once:true});
  });
  const w=dom.window,$=id=>w.document.getElementById(id);
  const input=(id,value)=>{$(id).value=value;$(id).dispatchEvent(new w.Event('input',{bubbles:true}));};
  const files=async(id,entries)=>{
    Object.defineProperty($(id),'files',{configurable:true,value:entries.map(([name,body])=>new File([body],name,{type:'text/plain'}))});
    $(id).dispatchEvent(new w.Event('change',{bubbles:true}));await pause();
  };
  return {dom,w,$,input,files,errors,downloads,storage,answer:v=>answer=v,clipboard:()=>clipboard};
}
(async()=>{
  const a=await open();const {$,w}=a;
  assert.equal($('source').value,w.CEPR_EXAMPLES.find(e=>e.id==='HELLO').source);
  assert($('downloadPaste').disabled);
  for(const e of w.CEPR_EXAMPLES){
    $('example').value=e.id;assert.equal($('example').value,e.id,'Example must be selectable: '+e.id);$('loadExample').click();$('compile').click();
    const expected=core.compile(e.project,e.source,JSON.parse(JSON.stringify(e.libraries)));
    assert.equal($('output').value,expected.paste||expected.libraryJSON,e.id+': '+$('diagnostics').textContent+' / '+$('message').textContent);
    assert.equal($('downloadPaste').disabled,expected.kind==='LIBRARY');
    assert.equal($('downloadLibrary').disabled,expected.kind!=='LIBRARY');
    $(expected.kind==='LIBRARY'?'downloadLibrary':'downloadBin').click();
    const downloaded=a.downloads.at(-1);
    assert(downloaded.blob);
    assert(Buffer.from(await downloaded.blob.arrayBuffer()).equals(Buffer.from(expected.bytes||expected.libraryJSON)),e.id);
    $('downloadAsm').click();assert.equal(await a.downloads.at(-1).blob.text(),expected.assembly);
  }
  $('example').value='HELLO';$('loadExample').click();$('compile').click();
  const initial=$('source').value;
  a.input('source',initial+'\n; changed');assert($('downloadPaste').disabled);assert.equal($('output').value,'');
  a.answer(false);$('example').value='HELLOEP';$('loadExample').click();assert.equal($('source').value,initial+'\n; changed');
  a.answer(true);
  a.input('source','DEFINE RUN\nBADOP\nRETURN\nEND\n');$('compile').click();
  assert.equal($('resultKind').textContent,'Errore');assert($('downloadAsm').disabled);assert.equal($('output').value,'');
  $('example').value='USEDOUBLE';$('loadExample').click();$('compile').click();
  assert(!$('downloadPaste').disabled);
  const validOutput=$('output').value;
  await a.files('libraryFiles',[['bad.json','{invalid']]);
  assert.match($('message').textContent,/Importazione annullata/);assert.equal($('output').value,validOutput);
  $('libraries').querySelector('button').click();assert($('downloadPaste').disabled);$('compile').click();
  assert.match($('diagnostics').textContent,/missing/);
  const lib=w.CEPR_EXAMPLES.find(e=>e.id==='USEDOUBLE').libraries[0];
  await a.files('libraryFiles',[['DOUBLELIB.cpl.json',JSON.stringify(lib)]]);$('compile').click();
  assert.equal($('output').value,validOutput);
  await a.files('libraryFiles',[['duplicate.cpl.json',JSON.stringify(lib)]]);
  assert.match($('message').textContent,/duplicata/);assert.equal($('libraries').children.length,1);
  $('copyPaste').click();await pause();assert.equal(a.clipboard(),validOutput);
  Object.defineProperty(w.navigator,'clipboard',{value:undefined});w.document.execCommand=()=>false;
  $('copyPaste').click();await pause();assert.match($('message').textContent,/selezionato/);
  $('saveWorkspace').click();const work=await a.downloads.at(-1).blob.text();
  assert.equal(JSON.parse(work).libraries.length,1);
  a.input('project','MODULE BROKEN');
  await a.files('workspaceFile',[['wrong.json','{"format":"wrong"}']]);assert.equal($('project').value,'MODULE BROKEN');
  await a.files('workspaceFile',[['work.cepr-workspace.json',work]]);
  assert.equal($('project').value,JSON.parse(work).project);assert.equal($('source').value,JSON.parse(work).source);
  assert($('downloadPaste').disabled);$('compile').click();assert.equal($('output').value,validOutput);
  await a.files('sourceFile',[['hello.cepr',initial]]);assert.equal($('source').value,initial);assert($('downloadPaste').disabled);
  const project=w.CEPR_EXAMPLES.find(e=>e.id==='HELLO').project;
  await a.files('projectFile',[['hello.project',project]]);$('compile').click();assert.match($('resultSummary').textContent,/HELLO/);
  $('saveSource').click();assert.equal(await a.downloads.at(-1).blob.text(),initial);
  $('saveProject').click();assert.equal(await a.downloads.at(-1).blob.text(),project);
  a.input('source',initial+'\n; saved draft');
  await new Promise(r=>setTimeout(r,300));
  const b=await open(a.storage);assert.equal(b.$('restoreBar').hidden,false);b.$('restoreDraft').click();
  assert.match(b.$('source').value,/saved draft/);assert(b.$('downloadPaste').disabled);
  const c=await open(new Map(),true);c.input('source',initial+'\n; no storage');
  await new Promise(r=>setTimeout(r,300));assert.match(c.$('draftStatus').textContent,/non disponibile/);
  c.$('compile').click();assert(!c.$('downloadPaste').disabled);
  for(const x of [a,b,c]){assert.deepEqual(x.errors,[]);x.dom.window.close();}
  console.log(JSON.stringify({result:'PASS',scope:'jsdom simulation, not a real browser',examples_compiled_in_dom:w.CEPR_EXAMPLES.length,
    output_payloads_compared:w.CEPR_EXAMPLES.length,checks:['stale output invalidation','compile error disables exports','cancel overwrite',
      'atomic invalid import','library removal, missing dependency, reimport and duplicate rejection',
      'clipboard success and manual fallback','workspace roundtrip','individual source and project import/export',
      'draft restore','storage unavailable fallback'],visual_rendering:'NOT RUN',native_downloads_clipboard_and_file_dialogs:'NOT RUN'},null,2));
})().catch(e=>{console.error(e.stack);process.exit(1);});
