#!/usr/bin/env node
'use strict';
const fs=require('fs'),path=require('path');
const SDK=require('./cepr_sdk_core_v0.5.0_EVENTS_RC1.js');
const L=require('./cepr_lang_core_v0.17.7_STABLE.js')(SDK);
const args=process.argv.slice(2),standalone=/\.cepr$/i.test(args[0]||'');
const [project,source,output,libraries]=standalone?['',args[0],args[1],args.slice(2)]:[args[0],args[1],args[2],args.slice(3)];
if(!source||!output||(!standalone&&!project)){console.error('Usage: node compile_module.js [project.txt] source.cepr output_stem [library.cpl.json ...]');process.exit(2)}
const packages=libraries.map(f=>JSON.parse(fs.readFileSync(f,'utf8')));
const c=L.compile(project?fs.readFileSync(project,'utf8'):'',fs.readFileSync(source,'utf8'),packages);
const b=SDK.buildModule(c.sdkProject,c.assemblySource,packages);
fs.mkdirSync(path.dirname(path.resolve(output)),{recursive:true});
fs.writeFileSync(output+'.bin',Buffer.from(b.bytes));
fs.writeFileSync(output+'.asm',b.asm);
if(b.format===6)fs.writeFileSync(output+'_LOAD_INSTRUCTIONS.txt','CPM6: upload '+path.basename(output)+'.bin using Browser Client v0.7.0 LOAD MODULE FILE (.bin) via LINK DATA.\n');
else fs.writeFileSync(output+'_PASTE.txt',b.paste);
console.log(JSON.stringify({bytes:b.bytes.length,load:b.load,abi:b.requiredAbi,warnings:b.warnings},null,2));
