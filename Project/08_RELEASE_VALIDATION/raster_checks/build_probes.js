#!/usr/bin/env node
'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert'),crypto=require('crypto');
const root=path.resolve(__dirname,'../..'),core=require(path.join(root,'02_TOOLCHAIN/editor_core.js'));
const out=path.resolve(process.argv[2]||path.join(root,'output/raster_checks/probes'));
fs.mkdirSync(out,{recursive:true});
const read=p=>fs.readFileSync(path.join(root,p),'utf8');
const base='09_LIBRARIES/RASTER_v0.1.0_RC1/RASTER';
const lib=core.compile(read(base+'.project'),read(base+'.cepr'));
assert.equal(lib.libraryJSON,read(base+'.cpl.json'));
const results=[];
for(const [name,folder] of [['RASPROBE','08_RELEASE_VALIDATION/raster_checks'],['RASDEMO','06_EXAMPLES/RASTER']]){
  const b=core.compile(read(folder+'/'+name+'.project'),read(folder+'/'+name+'.cepr'),[lib.library]);
  assert(b.fitsTarget);assert.deepEqual(b.warnings,[]);
  assert.deepEqual(b.abi,{major:0,minor:8,features:0x20f});
  fs.writeFileSync(path.join(out,name+'.bin'),Buffer.from(b.bytes));
  results.push({name,bytes:b.bytes.length,abi:b.abi,warnings:b.warnings,
    sha256:crypto.createHash('sha256').update(b.bytes).digest('hex'),result:'PASS'});
}
const project='MODULE MIXED\nVERSION 0 1 0\nUSE RASTER 0\nCOMMAND RUN RUN\n';
assert.throws(()=>core.compile(project,'ARRAY TX BYTE 1 0\nDEFINE RUN\nVAR ST U16 0\nSTREAM SEND TX 0 ST\nRASTER QUERY ST\nRETURN\nEND\n',[lib.library]),/cannot require both raw STREAM/);
const report={result:'PASS',checks:['ABI 0.8 inherited solely through RASTER library','mixed STREAM and RASTER rejected','library matches packaged editor export','all probes fit target without warnings'],probes:results};
fs.writeFileSync(path.join(out,'compiler_probes.json'),JSON.stringify(report,null,2)+'\n');
console.log(JSON.stringify(report,null,2));
