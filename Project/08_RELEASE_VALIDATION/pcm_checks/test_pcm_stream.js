#!/usr/bin/env node
'use strict';
const assert=require('assert'),fs=require('fs'),path=require('path');
const {PCMEngine}=require('../../06_WEB/CURRENT_BROWSER/pcm_worklet.js');
const capture=require('./capture_20261029.json');
const samples=Uint8Array.from(Buffer.concat(capture.blocks.map(b=>Buffer.from(b.hex,'hex'))));
const checks=[];
function render(rate,outputRate,chunks,quantum=128){
 const engine=new PCMEngine(rate,4096,outputRate);let pos=0,chunk=0,totalCredit=0,creditFrames=[],messages=[];
 const lead=Math.round(outputRate*.025),expectedFrames=Math.ceil(samples.length*outputRate/rate),out=[];
 engine.start();
 while(out.length<lead+expectedFrames+quantum){
  while(pos<samples.length){
   const n=Math.min(chunks[chunk%chunks.length],samples.length-pos);
   if(n>engine.capacity-engine.count)break;
   engine.push(samples.subarray(pos,pos+n));pos+=n;chunk++;
  }
  const block=new Float32Array(quantum);engine.render(block,m=>{messages.push(m);for(const n of m.credits){totalCredit+=n;creditFrames.push(out.length+quantum);}});out.push(...block);
 }
 assert.equal(totalCredit,samples.length);assert.equal(engine.consumed,samples.length);assert.equal(engine.count,0);
 assert(messages.every(m=>m.gapFrames===0));assert(creditFrames.at(-1)>=lead+expectedFrames);
 assert(out.slice(0,lead).every(x=>x===0));assert(out.slice(lead+expectedFrames).every(x=>x===0));
 return Float32Array.from(out.slice(lead,lead+expectedFrames));
}
for(const outputRate of [44100,48000,96000]){
 const a=render(8000,outputRate,[240]);const b=render(8000,outputRate,[1,37,239,16,120],127);
 assert.deepEqual(a,b);
 let maxError=0;
 for(let i=0;i<a.length;i++){
  const pos=i*8000/outputRate,j=Math.floor(pos),f=pos-j;
  const expected=Math.fround((samples[j]+(samples[Math.min(j+1,samples.length-1)]-samples[j])*f-128)/128);
  maxError=Math.max(maxError,Math.abs(a[i]-expected));
 }
 assert(maxError<1e-7);
 checks.push({test:'Continuous sample interpolation independent of packet/render boundaries',rate:8000,outputRate,samples:a.length,maxError,result:'PASS'});
}
for(const rate of [8000,11025,22050,44100,48000]){
 const out=render(rate,48000,[240]);assert.equal(out.length,Math.ceil(samples.length*48000/rate));
}
checks.push({test:'Five input rates, exact total duration within one output sample, complete credits only after consumption',result:'PASS'});
{
 const e=new PCMEngine(8000,3,48000);let messages=[];e.push(Uint8Array.of(0,128,255));
 assert.throws(()=>e.push(Uint8Array.of(128)),/credit/);assert.throws(()=>e.push([]),/size/);
 const before=new Float32Array(128);e.render(before,m=>messages.push(m));assert(before.every(x=>x===0));assert.equal(e.count,3);assert.equal(messages.length,0);
 e.start();e.render(new Float32Array(1217),m=>messages.push(m));assert.equal(e.consumed,2);assert.equal(messages.length,0);
 e.render(new Float32Array(1),m=>messages.push(m));assert.equal(messages[0].credits[0],3);
 e.render(new Float32Array(480),m=>messages.push(m));assert.equal(messages.length,1);
 e.push(Uint8Array.of(128));e.render(new Float32Array(6),m=>messages.push(m));assert.equal(messages[1].gapFrames,480);
 e.stop();assert.throws(()=>e.push(Uint8Array.of(128)),/credit/);const stopped=new Float32Array(128);stopped.fill(1);e.render(stopped);assert(stopped.every(x=>x===0));
 checks.push({test:'Prebuffer, bounded capacity, last-byte interval, starvation on resume only and stop silence',result:'PASS'});
}
{
 // Long refill sequence wraps both bounded rings many times without growing.
 const e=new PCMEngine(48000,4096,48000);e.start();let accepted=0,credits=0;
 for(let k=0;k<10000;k++){
  if(e.capacity-e.count>=240){e.push(new Uint8Array(240).fill(128));accepted+=240;}
  e.render(new Float32Array(128),m=>credits+=m.credits.reduce((a,b)=>a+b,0));
 }
 e.render(new Float32Array(8192),m=>credits+=m.credits.reduce((a,b)=>a+b,0));assert.equal(credits,accepted);assert.equal(e.count,0);assert.equal(e.blocks,0);
 checks.push({test:'Bounded sample and block rings: repeated wrap, no lost or duplicate credits',accepted,result:'PASS'});
}
const report={result:'PASS',scope:'Actual production PCM kernel rendered numerically in Node; no native AudioWorklet scheduling, device audio or listening test.',checks};
fs.writeFileSync(process.argv[2],JSON.stringify(report,null,2)+'\n');console.log(JSON.stringify(report,null,2));
