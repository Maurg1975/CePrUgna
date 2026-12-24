#!/usr/bin/env node
'use strict';
const assert=require('assert'),fs=require('fs'),path=require('path'),{createHost}=require('./host_audio.js');
const h=createHost(process.argv[2]),S=h.S,A=h.A,Y=h.Y,checks=[];
const decode=hex=>{const b=Buffer.from(hex,'hex');return {ep:b[3],op:b[4],payload:Array.from(b.subarray(8,-2))};};
const statuses=()=>h.drain().map(decode).filter(f=>f.ep===7&&f.op===35).map(f=>f.payload);
const handle=b=>h.handleWire(b);
(async()=>{
 handle(S.buildFrame(7,32));const cap=decode(h.drain()[0]);assert.equal(cap.op,33);assert.equal(cap.payload.length,16);assert.equal(S.decodeSoundCapabilities(cap.payload).maxVoices,8);
 handle(S.playVoice(0,4,440000,64,400));assert.deepEqual(statuses(),[[0,0,2,0]]);assert.equal(h.service.voices.size,0);checks.push('capabilities independent from user audio enable; suspended audio rejected');
 await h.service.enableAudio();
 for(const [frame,code] of [[S.playVoice(8,1,440000),1],[S.playVoice(0,5,440000),2],[S.playVoice(0,1,19999),3],[S.playVoice(0,1,20000001),3],[S.playVoice(0,1,440000,64,60001),4],[S.buildFrame(7,34,[0]),5]]){
  handle(frame);assert.equal(statuses()[0][2],code);assert.equal(h.service.voices.size,0);
 }
 checks.push('real receiver rejection codes 1..5');
 for(const wave of [1,2,3,4]){
  handle(S.playVoice(0,wave,440000,255,400));assert.deepEqual(statuses(),[[0,1,0,0]]);
  const v=h.snapshot().voices[0];assert.equal(v.wave,['','square','triangle','sawtooth','sine'][wave]);assert.equal(v.freq,440);assert.equal(v.gain,.2);
  h.advance(399);assert.equal(statuses().length,0);h.advance(2);assert.deepEqual(statuses(),[[0,2,0,0]]);
 }
 checks.push('four wave mappings, mHz conversion, gain and finite completion');
 handle(S.playVoice(0,4,440000,64,0));statuses();const old=h.service.voices.get(0),late=old.src.savedEnd;
 h.advance(120000);assert.equal(h.service.voices.size,1);assert.deepEqual(statuses(),[]);
 handle(S.playVoice(0,1,880000,64,0));assert.deepEqual(statuses(),[[0,3,0,0],[0,1,0,0]]);const replacement=h.service.voices.get(0);
 late();assert.equal(h.service.voices.get(0),replacement);assert.deepEqual(statuses(),[]);
 handle(S.playVoice(0,9,1));assert.deepEqual(statuses(),[[0,0,2,0]]);assert.equal(h.service.voices.get(0),replacement);
 handle(S.stopVoice(0));assert.deepEqual(statuses(),[[0,3,0,0]]);handle(S.stopVoice(0));assert.deepEqual(statuses(),[[0,3,0,0]]);
 checks.push('indefinite voice, replacement STOPPED then STARTED, stale callback and rejected replacement preservation, inactive STOP');
 handle(A.configure(8000,960));h.drain();handle(Y.configVoice(0,4,10,20,100,30,0));h.drain();handle(Y.noteOn(0,440000));h.drain();
 const pcm={...h.snapshot().pcm},synth=h.service.synths.get(0);
 for(let i=0;i<8;i++)handle(S.playVoice(i,4,440000+i*1000,32,0));assert.equal(statuses().length,8);
 handle(S.stopAll());assert.deepEqual(statuses(),Array.from({length:8},(_,i)=>[i,3,0,0]));assert.equal(h.service.voices.size,0);
 assert.deepEqual(h.snapshot().pcm,pcm);assert.equal(h.service.synths.get(0),synth);
 checks.push('8 voices and STOP_ALL affect only SOUND; PCM configuration/credit and SYNTH preserved');
 handle(S.playVoice(0,4,440000));const beforeReset=h.packets.at(-1),stale=h.service.voices.get(0).src.savedEnd;
 h.service.reset();assert(!beforeReset.valid());stale();assert.deepEqual(statuses(),[]);assert.equal(h.service.voices.size,0);assert.equal(h.service.synths.size,0);
 checks.push('session reset silences voices and invalidates queued statuses/stale callbacks');assert.deepEqual(h.errors,[]);
 const report={result:'PASS',scope:'Actual browser receiver with deterministic Web Audio API substitute; no rendered audio, audibility or physical timing',hashes:h.hashes,checks};
 const out=path.resolve(process.argv[3]);fs.mkdirSync(path.dirname(out),{recursive:true});fs.writeFileSync(out,JSON.stringify(report,null,2)+'\n');console.log(JSON.stringify(report,null,2));
})().catch(e=>{console.error(e.stack);process.exitCode=1;});
