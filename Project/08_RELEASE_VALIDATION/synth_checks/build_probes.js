#!/usr/bin/env node
'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert'),crypto=require('crypto');
const root=path.resolve(__dirname,'../..'),core=require(path.join(root,'02_TOOLCHAIN/editor_core.js'));
const out=path.resolve(process.argv[2]||path.join(root,'output/synth_checks/probes'));fs.mkdirSync(out,{recursive:true});
const read=p=>fs.readFileSync(path.join(root,p),'utf8'),sha=b=>crypto.createHash('sha256').update(b).digest('hex');
const base='09_LIBRARIES/SYNTH_v0.1.0_RC1/SYNTH',lib=core.compile(read(base+'.project'),read(base+'.cepr'));
assert.equal(Object.keys(lib.library.functions).length,25);assert.equal(lib.libraryJSON,read(base+'.cpl.json'));
assert(!/EVENT\s+AWAIT|ENDPOINT\s+(RECEIVE|QUERY)|STREAM\s+(SEND|RECEIVE)|LINK\s+(OPEN|CLOSE)/.test(read(base+'.cepr').replace(/;[^\n]*/g,'')));
const rows=[];
for(const [name,folder] of [['SYNPROBE','08_RELEASE_VALIDATION/synth_checks'],['SYNTHDEMO','06_EXAMPLES/SYNTH']]){
 const source=read(folder+'/'+name+'.cepr'),b=core.compile(read(folder+'/'+name+'.project'),source,[lib.library]);
 assert(b.fitsTarget);assert.deepEqual(b.warnings,[]);assert.deepEqual(b.abi,{major:0,minor:9,features:0x60f});
 assert.equal((source.replace(/;[^\n]*/g,'').match(/EVENT\s+AWAIT/g)||[]).length,1);
 fs.writeFileSync(path.join(out,name+'.bin'),Buffer.from(b.bytes));
 rows.push({name,bytes:b.bytes.length,sha256:sha(b.bytes),abi:b.abi,warnings:b.warnings,result:'PASS'});
}
assert.throws(()=>core.compile('MODULE MIXED\nVERSION 0 1 0\nUSE SYNTH 0\nCOMMAND RUN RUN\n','ARRAY B BYTE 1 0\nDEFINE RUN\nVAR ST U16 0\nSTREAM SEND B 0 ST\nSYNTH REQUEST ST\nRETURN\nEND\n',[lib.library]),/cannot require both raw STREAM/);
assert.throws(()=>core.compile(read('06_EXAMPLES/SYNTH/SYNTHDEMO.project'),read('06_EXAMPLES/SYNTH/SYNTHDEMO.cepr'),[]),/missing.*SYNTH/);
const result={result:'PASS',scope:'SYNTH export and compilation with unchanged canonical Language/SDK; no hardware',toolchain:core.versions,library_public_functions:25,probes:rows,checks:['CPL matches export','no hidden receive or LINK owner','one AWAIT per application','ABI 0.9 and fitsTarget without warnings','mixed STREAM rejected','missing SYNTH dependency rejected']};
fs.writeFileSync(path.join(out,'compiler_probes.json'),JSON.stringify(result,null,2)+'\n');console.log(JSON.stringify(result,null,2));
