#!/usr/bin/env node
'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert'),crypto=require('crypto');
const [complete,reportPath,out]=process.argv.slice(2),base=path.resolve(complete,'06_WEB/CURRENT_BROWSER');
const V=require(path.join(base,'vector_core.js')),T=require(path.join(base,'terminal_core.js'));
const report=JSON.parse(fs.readFileSync(reportPath,'utf8')),results=[];
const hash=b=>crypto.createHash('sha256').update(b).digest('hex');
const coordinates=[[60000,1000],[62048,1000],[62048,1000],[62048,1000],[65535,0],[65535,0],[0,65535],[32768,32768],[32768,30720]];
for(const lane of ['uart','tcp']){
 const v=new V.VectorReceiver(),t=new T.TerminalModel();let firstScenes;
 for(const trace of report.traces.filter(x=>x.lane===lane)){
  const before=JSON.stringify(v.committed),scenes=[],interests=[];let vectorFrames=0,terminalFrames=0,text='';
  const p=new T.FrameParser(f=>{
   if(f.endpoint===0){assert.equal(f.opcode,16);assert.equal(f.payload.length,2);interests.push(f.payload[0]|f.payload[1]<<8);return;}
   if(f.endpoint===3){assert.equal(f.opcode,1);assert(t.handle(3,1,f.payload).accepted);text+=Buffer.from(f.payload).toString('utf8');terminalFrames++;return;}
   assert.equal(f.endpoint,5);assert.equal(trace.phase,'INPUTDEMO');vectorFrames++;
   const r=v.handle(f.endpoint,f.opcode,f.payload);assert(r.accepted,r.event);
   if(f.opcode===9){let reply;new V.FrameParser(x=>reply=x).push(r.response);assert.equal(reply.endpoint,5);assert.equal(reply.opcode,10);assert.equal(reply.payload.length,8);}
   if(f.opcode===12)scenes.push(JSON.parse(JSON.stringify(v.committed)));
  },e=>{throw Error('Framing: '+e);});
  const wire=Buffer.from(trace.wire,'hex');for(let i=0;i<wire.length;i+=7)p.push(wire.subarray(i,i+7));
  assert.equal(p.buf.length,0);assert.equal(v.semanticErrors,0);assert.equal(v.unsupported,0);assert.equal(t.semanticErrors,0);assert.equal(t.unsupported,0);assert.equal(v.state,'IDLE');
  assert(text.endsWith('> '));assert.equal(t.cursorCol,2);
  if(trace.phase==='INPUTDEMO'){
   assert.deepEqual(interests,[3,0]);assert.equal(scenes.length,9);
   for(let i=0;i<scenes.length;i++)assert.deepEqual(scenes[i],[{kind:'color',color:i<5?[0,255,255]:[255,64,160]},{kind:'move',x:32768,y:32768},{kind:'line',x:coordinates[i][0],y:coordinates[i][1]}]);
   assert.deepEqual(v.background,[0,0,0]);assert(text.includes('TEXT EVENTS 1\nOTHER EVENTS 2\nREJECTED INPUT 1\nINPUTDEMO OK\n'));
   if(firstScenes)assert.deepEqual(scenes,firstScenes);else firstScenes=scenes;
  }else{assert.equal(trace.phase,'ECHO');assert.equal(vectorFrames,0);assert.deepEqual(interests,[]);assert.equal(JSON.stringify(v.committed),before);assert(text.includes('INPUT ALIVE\n'));}
  results.push({lane,phase:trace.phase,vector_frames:vectorFrames,terminal_frames:terminalFrames,committed_scenes:scenes.length,scene_sha256:hash(JSON.stringify(v.committed)),result:'PASS'});
 }
}
assert.equal(results.length,8);
const receiver_sha256={};for(const n of ['vector_core.js','terminal_core.js'])receiver_sha256[n]=hash(fs.readFileSync(path.join(base,n)));
fs.writeFileSync(out,JSON.stringify({result:'PASS',scope:'Actual ISA frames through unchanged VectorReceiver and TerminalModel; scene coordinates/colors, repeated RUN, interest cleanup and prompt. No browser rendering.',receiver_sha256,results},null,2)+'\n');
console.log(JSON.stringify({result:'PASS',traces:results.length}));
