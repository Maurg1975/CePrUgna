#!/usr/bin/env node
'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert'),crypto=require('crypto');
const root=path.resolve(__dirname,'../..'),core=require(path.join(root,'02_TOOLCHAIN/editor_core.js'));
const out=path.resolve(process.argv[2]||path.join(root,'output/terminal_checks/probes'));
fs.mkdirSync(out,{recursive:true});
const read=p=>fs.readFileSync(path.join(root,p),'utf8'),sha=b=>crypto.createHash('sha256').update(b).digest('hex');
const base='09_LIBRARIES/TERMINAL_v0.1.0_RC1/TERMINAL';
const lib=core.compile(read(base+'.project'),read(base+'.cepr'));
assert.equal(lib.libraryJSON,read(base+'.cpl.json'));
const results=[];
for(const [name,folder,libraries] of [['TERMPROBE','08_RELEASE_VALIDATION/terminal_checks',[lib.library]],['TERMDEMO','06_EXAMPLES/TERMINAL',[lib.library]],['TEXTADDR','08_RELEASE_VALIDATION/terminal_checks',[]]]){
 const b=core.compile(read(folder+'/'+name+'.project'),read(folder+'/'+name+'.cepr'),libraries);
 assert(b.fitsTarget);assert.deepEqual(b.warnings,[]);
 if(name!=='TEXTADDR')assert.deepEqual(b.abi,{major:0,minor:8,features:0x20f});
 fs.writeFileSync(path.join(out,name+'.bin'),Buffer.from(b.bytes));
 results.push({name,bytes:b.bytes.length,abi:b.abi,warnings:b.warnings,sha256:sha(b.bytes),result:'PASS'});
}
const SDK=require(path.join(root,'02_TOOLCHAIN/CORE/cepr_sdk_core_v0.5.0_EVENTS_RC1.js'));
const previous=require(path.join(root,'08_RELEASE_VALIDATION/fixtures/legacy_compilers/cepr_lang_core_v0.17.1_LIBRARIES_RC1.js'))(SDK);
const before=previous.compile(read('08_RELEASE_VALIDATION/terminal_checks/TEXTADDR.project'),read('08_RELEASE_VALIDATION/terminal_checks/TEXTADDR.cepr'),[]);
const old=SDK.buildModule(before.sdkProject,before.assemblySource,[]);
fs.writeFileSync(path.join(out,'TEXTADDR_BEFORE.bin'),Buffer.from(old.bytes));
const project='MODULE MIXED\nVERSION 0 1 0\nUSE TERMINAL 0\nCOMMAND RUN RUN\n';
assert.throws(()=>core.compile(project,'ARRAY TX BYTE 1 0\nDEFINE RUN\nVAR ST U16 0\nSTREAM SEND TX 0 ST\nTERMINAL QUERY ST\nRETURN\nEND\n',[lib.library]),/cannot require both raw STREAM/);
const report={result:'PASS',checks:['ABI inherited through TERMINAL','mixed raw STREAM rejected','CPL matches editor export','probes fit target without warnings','baseline TEXTADDR compiled for failure reproduction'],baseline_textaddr_sha256:sha(old.bytes),probes:results};
fs.writeFileSync(path.join(out,'compiler_probes.json'),JSON.stringify(report,null,2)+'\n');console.log(JSON.stringify(report,null,2));
