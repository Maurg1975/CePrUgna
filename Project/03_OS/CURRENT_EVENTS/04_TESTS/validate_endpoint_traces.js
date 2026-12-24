/* Replay actual ISA-generated wire traces through the unchanged endpoint cores.
   This is software integration evidence, not a browser or OEC certification. */
'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert'),crypto=require('crypto');
const T=require('./fixtures/terminal_core.js'),V=require('./fixtures/vector_core.js'),R=require('./fixtures/raster_core.js');
const traces=JSON.parse(fs.readFileSync(path.join(__dirname,'results/endpoint_traces.json'),'utf8'));
const hash=x=>crypto.createHash('sha256').update(typeof x==='string'?x:JSON.stringify(x)).digest('hex');
let checks=0;const results=[];
for(const lane of ['uart','tcp']){
  const terminal=new T.TerminalModel(),vector=new V.VectorReceiver({});
  // Renderer records every validated raster operation as its independent state.
  // The endpoint core performs the real geometry/format validation first.
  let rasterOps=[];
  const raster=new R.RasterReceiver(640,480,7,{
    reset(){rasterOps=[]},clear(c){rasterOps=[['clear',c]]},
    plot(...x){rasterOps.push(['plot',...x])},span(...x){rasterOps.push(['span',...x])},
    pixelList(...x){rasterOps.push(['pixelList',...x])},blit(...x){rasterOps.push(['blit',...x.map(y=>y instanceof Uint8Array?Array.from(y):y)])}
  });
  const snapshots=()=>[hash(terminal.cells),hash([vector.state,vector.committed,vector.pending,vector.background]),hash(rasterOps)];
  for(const trace of traces.filter(x=>x.lane===lane)){
    const before=snapshots(),received=[];
    const p=new T.FrameParser(f=>received.push(f),()=>{throw Error('rejected framing')});
    const bytes=Buffer.from(trace.wire,'hex');
    // Exercise arbitrary byte segmentation, with a clean parser per session.
    for(let i=0;i<bytes.length;i+=7)p.push(bytes.subarray(i,i+7));
    assert.equal(p.buf.length,0);
    for(const f of received){
      if(f.endpoint===0){assert.equal(f.opcode,1);assert.equal(f.payload.length,0);continue}
      const model={3:terminal,5:vector,6:raster}[f.endpoint];assert(model,'Unknown endpoint');
      const result=model.handle(f.endpoint,f.opcode,f.payload);assert(result.accepted,JSON.stringify({phase:trace.phase,f,result}));
    }
    const after=snapshots();
    const changed=trace.phase==='VECTORLAB'?1:trace.phase==='RASTERLAB'?2:0;
    for(let i=0;i<3;i++)if(i!==changed){assert.equal(after[i],before[i],trace.phase+' altered another service');checks++}
    if(trace.phase==='VECTORLAB'){assert(vector.committed.length>0);checks++}
    if(trace.phase==='RASTERLAB'){assert(rasterOps.length>1);checks++}
    results.push({lane,phase:trace.phase,result:'PASS',frame_count:received.length});
  }
  assert.equal(terminal.semanticErrors,0);assert.equal(vector.semanticErrors,0);assert.equal(raster.semanticErrors,0);
}
const result={scope:'actual OS/module traces through upstream endpoint cores',checks,results,
  limits:['No browser UI or physical transport','Independent core instances; not full OEC receiver certification']};
fs.writeFileSync(path.join(__dirname,'results/endpoint_replay.json'),JSON.stringify(result,null,2)+'\n');
console.log(`PASS ${checks} endpoint isolation/persistence checks; ${results.length} trace segments`);
