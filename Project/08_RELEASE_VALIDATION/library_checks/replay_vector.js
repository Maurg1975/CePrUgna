#!/usr/bin/env node
'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert');
const [complete,reportPath,out]=process.argv.slice(2);
const V=require(path.resolve(complete,'06_WEB/CURRENT_BROWSER/vector_core.js'));
const report=JSON.parse(fs.readFileSync(reportPath,'utf8')),results=[];
for(const lane of ['uart','tcp']){
 const v=new V.VectorReceiver({});let demoSnapshot;
 for(const trace of report.traces.filter(x=>x.lane===lane)){
  const before=JSON.stringify([v.background,v.committed]);let count=0;
  const parser=new V.FrameParser(f=>{
   assert.notEqual(f.endpoint,0,'No session traffic expected');
   if(f.endpoint!==5)return;
   count++;const r=v.handle(f.endpoint,f.opcode,f.payload);assert(r.accepted,r.event);
  },e=>{throw Error(e);});
  const bytes=Buffer.from(trace.wire,'hex');
  for(let i=0;i<bytes.length;i+=7)parser.push(bytes.subarray(i,i+7));
  assert.equal(parser.buf.length,0);assert.equal(v.state,'IDLE');
  assert.equal(v.semanticErrors,0);assert.equal(v.unsupported,0);
  const after=JSON.stringify([v.background,v.committed]);
  if(trace.phase==='ECHO')assert.equal(after,before,'Scene must survive return to terminal');
  if(trace.phase==='VECDEMO'){
   assert.equal(v.committed.filter(x=>x.kind==='line').length,10);
   if(demoSnapshot)assert.equal(after,demoSnapshot);else demoSnapshot=after;
  }
  results.push({lane,phase:trace.phase,vector_frames:count,result:'PASS'});
 }
}
const result={result:'PASS',scope:'Actual ISA-generated frames replayed through the unchanged current VectorReceiver; no UI rendering',results};
fs.writeFileSync(out,JSON.stringify(result,null,2)+'\n');console.log(JSON.stringify({result:'PASS',traces:results.length},null,2));
