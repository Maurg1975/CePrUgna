#!/usr/bin/env node
'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert'),crypto=require('crypto');
const root=path.resolve(__dirname,'../..'),core=require(path.join(root,'02_TOOLCHAIN/editor_core.js'));
const out=path.resolve(process.argv[2]||path.join(root,'output/data_checks/probes'));fs.mkdirSync(out,{recursive:true});
const read=p=>fs.readFileSync(path.join(root,p),'utf8'),sha=b=>crypto.createHash('sha256').update(b).digest('hex');
const base='09_LIBRARIES/DATATX_v0.1.0_RC1/DATATX',lib=core.compile(read(base+'.project'),read(base+'.cepr'));
assert.equal(Object.keys(lib.library.functions).length,16);
assert.equal(lib.libraryJSON,read(base+'.cpl.json'));
const rows=[];
for(const [name,folder] of [['DATPROBE','08_RELEASE_VALIDATION/data_checks'],['DATADEMO','06_EXAMPLES/DATA']]){
 const b=core.compile(read(folder+'/'+name+'.project'),read(folder+'/'+name+'.cepr'),[lib.library]);
 assert(b.fitsTarget);assert.deepEqual(b.warnings,[]);assert.deepEqual(b.abi,{major:0,minor:9,features:0x60f});
 fs.writeFileSync(path.join(out,name+'.bin'),Buffer.from(b.bytes));
 rows.push({name,bytes:b.bytes.length,sha256:sha(b.bytes),abi:b.abi,warnings:b.warnings,result:'PASS'});
}
assert.throws(()=>core.compile('MODULE MIXED\nVERSION 0 1 0\nUSE DATATX 0\nCOMMAND RUN RUN\n','ARRAY B BYTE 1 0\nDEFINE RUN\nVAR ST U16 0\nSTREAM SEND B 0 ST\nDATATX BEGIN ST 1 0 0\nRETURN\nEND\n',[lib.library]),/cannot require both raw STREAM/);
assert.throws(()=>core.compile(read('06_EXAMPLES/DATA/DATADEMO.project'),read('06_EXAMPLES/DATA/DATADEMO.cepr'),[]),/missing.*DATATX/);
assert(!/EVENT\s+AWAIT|STREAM\s+(SEND|RECEIVE)|LINK\s+(OPEN|CLOSE)/.test(read(base+'.cepr').replace(/;[^\n]*/g,'')));
const result={result:'PASS',scope:'DATATX export and module compilation with unchanged Language/SDK; no hardware',toolchain:core.versions,library_public_functions:16,probes:rows,checks:['ABI 0.9 inherited','mixed STREAM rejected','missing DATATX dependency rejected','CPL matches canonical export','both probes fit without warnings','library contains no receive or LINK ownership']};
fs.writeFileSync(path.join(out,'compiler_probes.json'),JSON.stringify(result,null,2)+'\n');console.log(JSON.stringify(result,null,2));
