#!/usr/bin/env node
'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert'),crypto=require('crypto');
const root=path.resolve(__dirname,'../..'),core=require(path.join(root,'02_TOOLCHAIN/editor_core.js'));
const out=path.resolve(process.argv[2]||path.join(root,'output/pcm_checks/probes'));fs.mkdirSync(out,{recursive:true});
const read=p=>fs.readFileSync(path.join(root,p),'utf8'),sha=b=>crypto.createHash('sha256').update(b).digest('hex');
const base='09_LIBRARIES/PCM_v0.1.0_RC1/PCM',lib=core.compile(read(base+'.project'),read(base+'.cepr'));
assert.equal(Object.keys(lib.library.functions).length,30);assert.equal(lib.libraryJSON,read(base+'.cpl.json'));
assert(!/EVENT\s+AWAIT|ENDPOINT\s+(RECEIVE|QUERY)|STREAM\s+(SEND|RECEIVE)|LINK\s+(OPEN|CLOSE)/.test(read(base+'.cepr').replace(/;[^\n]*/g,'')));
const rows=[];
for(const [name,folder] of [['PCMPROBE','08_RELEASE_VALIDATION/pcm_checks'],['PCMDEMO','06_EXAMPLES/PCM']]){
 const source=read(folder+'/'+name+'.cepr'),b=core.compile(read(folder+'/'+name+'.project'),source,[lib.library]);
 assert(b.fitsTarget);assert.deepEqual(b.warnings,[]);assert.deepEqual(b.abi,{major:0,minor:9,features:0x60f});
 assert.equal((source.replace(/;[^\n]*/g,'').match(/EVENT\s+AWAIT/g)||[]).length,1);
 fs.writeFileSync(path.join(out,name+'.bin'),Buffer.from(b.bytes));
 if(name==='PCMPROBE'){
  const sdk=require(path.join(root,'02_TOOLCHAIN/CORE/cepr_sdk_core_v0.5.0_EVENTS_RC1.js'));
  const assembled=sdk.assemble(b.assembly);assert(Buffer.from(assembled.bytes).equals(Buffer.from(b.bytes)));
  const entry=Object.entries(assembled.symbols).find(([k])=>k.toLowerCase().endsWith('cepl_pcm_data_next_seq'));
  assert(entry,'sequence symbol required for the documented white-box wrap test');
  fs.writeFileSync(path.join(out,'probe_symbols.json'),JSON.stringify({sequence_symbol:entry[0],sequence_offset:entry[1]},null,2)+'\n');
 }
 rows.push({name,bytes:b.bytes.length,sha256:sha(b.bytes),abi:b.abi,warnings:b.warnings,result:'PASS'});
}
for(const [name,libname] of [['SOUNDDEMO','SOUND'],['SYNTHDEMO','SYNTH']]){
 const base='09_LIBRARIES/'+libname+'_v0.1.0_RC1/READY/'+name;
 fs.copyFileSync(path.join(root,base+'.bin'),path.join(out,name+'.bin'));
}
assert.throws(()=>core.compile('MODULE MIXED\nVERSION 0 1 0\nUSE PCM 0\nCOMMAND RUN RUN\n','ARRAY B BYTE 1 0\nDEFINE RUN\nVAR ST U16 0\nSTREAM SEND B 0 ST\nPCM REQUEST ST\nRETURN\nEND\n',[lib.library]),/cannot require both raw STREAM/);
assert.throws(()=>core.compile(read('06_EXAMPLES/PCM/PCMDEMO.project'),read('06_EXAMPLES/PCM/PCMDEMO.cepr'),[]),/missing.*PCM/);
const result={result:'PASS',scope:'PCM export and compilation with unchanged canonical Language/SDK; no hardware',toolchain:core.versions,library_public_functions:30,probes:rows,checks:['CPL matches export','no hidden receive or LINK owner','one AWAIT per application','ABI 0.9 and fitsTarget without warnings','mixed STREAM rejected','missing PCM dependency rejected']};
fs.writeFileSync(path.join(out,'compiler_probes.json'),JSON.stringify(result,null,2)+'\n');console.log(JSON.stringify(result,null,2));
