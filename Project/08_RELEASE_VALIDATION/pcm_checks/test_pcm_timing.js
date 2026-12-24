#!/usr/bin/env node
'use strict';
// Actual PCM kernel and receiver; clock, MessagePort and transport are simulated.
const assert=require('assert'),fs=require('fs'),path=require('path');
const {createHost}=require('./host_audio.js');
const capture=require('./capture_20261029.json');
const checks=[];
async function setup(window){const h=createHost();await h.service.enableAudio();h.handleWire(h.A.configure(8000,window));h.drain();return h;}
function send(h,seq){h.handleWire(h.A.pcm(seq,Buffer.from(capture.blocks[seq].hex,'hex')));}
const gaps=h=>h.pcmEvents.filter(e=>e.type==='underrun').map(e=>e.gapMs);
async function boundedTransport(window,lane){
 const h=await setup(window);let sent=0,finished=0,nextWire=0;const pending=[];
 for(;sent<window/240;sent++)send(h,sent);
 h.handleWire(h.A.empty(7));
 const wireMs=lane==='uart'?252*10/115200*1000:1;
 const stalls=[[150,544],[1050,1252]];
 for(let ms=1;ms<10000;ms++){
  h.advance(1);
  for(const hex of h.drain()){
   const b=Buffer.from(hex,'hex');if(b[4]!==6)continue;
   assert.equal(h.A.decodeCredit(b.subarray(8,-2)),240);finished++;
   if(sent<60){nextWire=Math.max(ms+7,nextWire)+wireMs;pending.push({at:nextWire,seq:sent++});}
  }
  if(!stalls.some(([a,b])=>ms>=a&&ms<b))while(pending.length&&pending[0].at<=ms)send(h,pending.shift().seq);
  if(finished===60)break;
 }
 assert.equal(sent,60);assert.equal(finished,60);assert.equal(h.service.credit,window);
 assert.deepEqual(h.errors,[]);assert.equal(h.pcmNodes.length,1);assert.equal(h.service.pcmNode.engine.count,0);
 assert.equal(h.service.pcmNode.engine.consumed,14400);
 const before={...h.service.pcmStats},duration=Math.round(h.context.currentTime*1000)-25,recorded=gaps(h);
 h.handleWire(h.A.empty(8));assert.deepEqual(h.pcmEvents.at(-1),{type:'summary',...before});
 return {lane,window,underruns:before.underruns,gaps_ms:recorded,duration_ms:duration};
}
(async()=>{
 const h=await setup(960);for(let i=0;i<4;i++)send(h,i);h.handleWire(h.A.empty(7));
 h.advance(130);h.drain();send(h,4);h.advance(45);h.drain();
 assert.equal(h.pcmNodes.length,1);assert.equal(h.service.pcmNode.engine.consumed,1200);
 assert.equal(h.service.pcmStats.underruns,0);assert.equal(h.service.credit,960);
 checks.push({test:'Refill with 15 ms still queued: one continuous processor, no added lead-in between packets',result:'PASS'});
 h.advance(55);send(h,5);h.advance(1);assert.equal(h.service.pcmStats.underruns,1);
 assert.equal(gaps(h)[0],55);h.handleWire(h.A.empty(8));assert.equal(h.pcmEvents.at(-1).underruns,1);
 h.handleWire(h.A.configure(8000,960));assert.equal(h.service.pcmStats.underruns,0);
 checks.push({test:'True empty queue reports 55 ms at resume; STOP summarizes, CONFIG clears, EOF alone is not an underrun',result:'PASS'});
 const replay=await setup(960);let started=false;
 for(const row of capture.blocks){
  if(!started&&row.at_ms>capture.start_ms){replay.advance(capture.start_ms-replay.context.currentTime*1000);replay.handleWire(replay.A.empty(7));started=true;}
  replay.advance(Math.max(0,row.at_ms-replay.context.currentTime*1000));send(replay,row.seq);
 }
 replay.advance(200);assert(started);assert.deepEqual(replay.errors,[]);
 assert(replay.service.pcmStats.underruns>0);assert.equal(replay.service.pcmStats.bytes,14400);
 checks.push({test:'Original 60 receipt times with the old 120 ms window still exhaust the queue',result:'PASS',estimated_underruns:replay.service.pcmStats.underruns,estimated_gaps_ms:gaps(replay),limitation:'Receipt timestamps approximate scheduling; this is not measured audio output'});
 for(const lane of ['uart','tcp']){
  const old=await boundedTransport(960,lane),fixed=await boundedTransport(3840,lane);
  assert(old.underruns>0);assert.equal(fixed.underruns,0);assert.deepEqual(fixed.gaps_ms,[]);assert.equal(fixed.duration_ms,1800);
  checks.push({test:'Closed-loop credit flow with 394/202 ms receipt stalls',result:'PASS',old_window:old,current_window:fixed});
 }
 const report={result:'PASS',scope:'Real worklet kernel and receiver; simulated clock/ports and bounded transport delays. No native browser, sustained throughput or hardware test.',checks};
 fs.writeFileSync(process.argv[2]||path.join(__dirname,'pcm_timing.json'),JSON.stringify(report,null,2)+'\n');console.log(JSON.stringify(report,null,2));
})().catch(e=>{console.error(e);process.exitCode=1;});
