#!/usr/bin/env node
'use strict';
const fs=require('fs'), path=require('path'), core=require('./editor_core_0176.js');
const args=process.argv.slice(2);
const standalone=/\.cepr$/i.test(args[0]||'');
const [project,source,output,libraries]=standalone?['',args[0],args[1],args.slice(2)]:[args[0],args[1],args[2],args.slice(3)];
if(!source||!output||(!standalone&&!project)){
  console.error('Usage: node compile_cepr.js [program.project] program.cepr output/stem [library.cpl.json ...]');
  process.exit(2);
}
try {
  const r=core.compile(project?fs.readFileSync(project,'utf8'):'',fs.readFileSync(source,'utf8'),
    libraries.map(p=>JSON.parse(fs.readFileSync(p,'utf8'))));
  fs.mkdirSync(path.dirname(path.resolve(output)),{recursive:true});
  fs.writeFileSync(output+'.asm',r.assembly);
  fs.writeFileSync(output+'.sdk-project',r.sdkProject);
  if(r.kind==='LIBRARY')fs.writeFileSync(output+'.cpl.json',r.libraryJSON);
  else {
    fs.writeFileSync(output+'.bin',Buffer.from(r.bytes));
    if(r.format===6)fs.writeFileSync(output+'_LOAD_INSTRUCTIONS.txt','CPM6: upload '+path.basename(output)+'.bin using Browser Client v0.7.0 LOAD MODULE FILE (.bin) with LINK DATA.\n');
    else fs.writeFileSync(output+'_PASTE.txt',r.paste);
  }
  console.log(JSON.stringify({kind:r.kind,name:r.name,bytes:r.bytes?.length,abi:r.abi,
    fitsTarget:r.fitsTarget,warnings:r.warnings,commands:r.commands},null,2));
} catch(e) {console.error(e.message);process.exit(1);}
