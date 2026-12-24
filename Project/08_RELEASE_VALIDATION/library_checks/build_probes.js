#!/usr/bin/env node
'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert');
const root=path.resolve(__dirname,'../..'),core=require(path.join(root,'02_TOOLCHAIN/editor_core.js'));
const out=path.resolve(process.argv[2]||path.join(root,'output/library_checks'));fs.mkdirSync(out,{recursive:true});
const read=p=>fs.readFileSync(p,'utf8');
const lib=core.compile(read(path.join(root,'09_LIBRARIES/VECTOR_v0.1.0_RC1/VECTOR.project')),read(path.join(root,'09_LIBRARIES/VECTOR_v0.1.0_RC1/VECTOR.cepr')));
assert.equal(lib.libraryJSON,read(path.join(root,'09_LIBRARIES/VECTOR_v0.1.0_RC1/VECTOR.cpl.json')));
const results=[];
for(const [name,folder] of [['STORETST',__dirname],['VECPROBE',__dirname],['VECDEMO',path.join(root,'06_EXAMPLES/VECTOR')]]){
 const b=core.compile(read(path.join(folder,name+'.project')),read(path.join(folder,name+'.cepr')),[lib.library]);
 fs.writeFileSync(path.join(out,name+'.bin'),Buffer.from(b.bytes));
 assert(b.fitsTarget);
 // 0x010203 is RGB data, not a pointer; preserve the SDK's advisory diagnostic.
 if(name==='VECPROBE'){assert.equal(b.warnings.length,1);assert.equal(b.warnings[0].code,'PIC_NUMERIC_ADDRESS_SUSPECT');}
 else assert.deepEqual(b.warnings,[]);
 if(name!=='STORETST')assert.deepEqual(b.abi,{major:0,minor:8,features:0x20f});
 results.push({name,bytes:b.bytes.length,abi:b.abi,warnings:b.warnings,result:'PASS'});
}
const p='MODULE MIXED\nVERSION 0 1 0\nUSE VECTOR 0\nCOMMAND RUN RUN\n';
assert.throws(()=>core.compile(p,'ARRAY TX BYTE 1 0\nDEFINE RUN\nVAR ST U16 0\nSTREAM SEND TX 0 ST\nVECTOR BEGIN ST\nRETURN\nEND\n',[lib.library]),/cannot require both raw STREAM/);
const oldLanguage=require(path.join(root,'08_RELEASE_VALIDATION/fixtures/legacy_compilers/cepr_lang_core_v0.17.0_EVENTS_RC1.js'))(require(path.join(root,'02_TOOLCHAIN/CORE/cepr_sdk_core_v0.5.0_EVENTS_RC1.js')));
assert.throws(()=>oldLanguage.compile(read(path.join(__dirname,'STORETST.project')),read(path.join(__dirname,'STORETST.cepr'))),/is not U16\/BYTE/);
const report={result:'PASS',checks:['ABI 0.8 inherited solely through VECTOR library','mixed STREAM and VECTOR rejected by SDK','old typed STORE compilation defect reproduced','same serialized VECTOR package as editor export'],probes:results};
fs.writeFileSync(path.join(out,'compiler_probes.json'),JSON.stringify(report,null,2)+'\n');console.log(JSON.stringify(report,null,2));
