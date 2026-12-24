#!/usr/bin/env node
'use strict';
const assert=require('assert'),fs=require('fs'),path=require('path'),{createHost}=require('./host_audio.js');
const h=createHost(process.argv[2]),Y=h.Y,checks=[],handle=b=>h.handleWire(b);
const decode=hex=>{const b=Buffer.from(hex,'hex');return {ep:b[3],op:b[4],p:[...b.subarray(8,-2)]};};
const statuses=()=>h.drain().map(decode).filter(f=>f.ep===7&&f.op===54).map(f=>f.p);
const expect=(frame,events)=>{handle(frame);assert.deepEqual(statuses(),events);};
const reject=(frame,code)=>{handle(frame);const s=statuses();assert.equal(s.length,1);assert.equal(s[0][1],0);assert.equal(s[0][2],code);};
const config=(voice=0,source=4,a=80,d=120,s=160,r=250,pan=0)=>Y.configVoice(voice,source,a,d,s,r,pan);
(async()=>{
 handle(Y.buildFrame(7,48));const cap=decode(h.drain()[0]);assert.equal(cap.op,49);assert.equal(cap.p.length,20);assert.equal(Y.decodeSynthCapabilities(cap.p).features,31);
 reject(config(),2);reject(Y.noteOn(0,440000),6);assert.equal(h.service.configs.size,0);
 checks.push('CAP without enabled audio; CONFIG/NOTEON rejected while suspended');
 await h.service.enableAudio();
 for(const [frame,code] of [[config(8),1],[config(0,0),2],[config(0,6),2],[config(0,4,10001),3],[config(0,4,0,10001),3],[config(0,4,0,0,1,10001),3],[config(0,4,0,0,1,0,-128),4],[Y.buildFrame(7,50,[0]),8],[Y.noteOn(0,440000),6],[Y.noteOff(0),9],[Y.noteOff(8),1],[Y.buildFrame(7,52,[]),8],[Y.pitchBend(0,0,0),9],[Y.buildFrame(7,53,[0]),8]])reject(frame,code);
 checks.push('CONFIG, NOTEON, NOTEOFF, BEND validation and peer errors');
 for(let source=1;source<=4;source++){
  expect(config(0,source,80,120,160,250,-127),[[0,1,0,0]]);
  reject(Y.noteOn(0,0),7);reject(Y.noteOn(0,20000001),7);
  const t=h.context.currentTime;expect(Y.noteOn(0,440000,224),[[0,2,0,0]]);
  const rec=h.service.synths.get(0),v=h.snapshot().synth[0],peak=224/255*.18;
  assert.equal(v.wave,['','square','triangle','sawtooth','sine'][source]);assert.equal(v.freq,440);assert.equal(v.pan,-1);
  assert.deepEqual(v.gainEvents,[['set',0,t],['ramp',peak,t+.08],['ramp',peak*160/255,t+.2]]);
  reject(config(),5);reject(Y.noteOn(0,880000),5);assert.equal(h.service.synths.get(0),rec);
  h.advance(199);assert.deepEqual(statuses(),[]);h.advance(2);assert.deepEqual(statuses(),[[0,3,0,0]]);
  expect(Y.noteOff(0),[[0,5,0,0]]);reject(Y.noteOff(0),10);reject(Y.pitchBend(0,1,0),10);
  const end=h.context.currentTime+.25;assert.equal(rec.src.endAt,end);assert.deepEqual(rec.gain.gain.events.slice(-2),[['hold',h.context.currentTime],['ramp',0,end]]);
  h.advance(249);assert.deepEqual(statuses(),[]);h.advance(2);assert.deepEqual(statuses(),[[0,6,0,0]]);assert.equal(h.service.synths.size,0);assert(h.service.configs.has(0));
 }
 checks.push('four oscillators; exact ADSR targets/times, pan, busy preservation, sustain and release; configuration persists');
 expect(config(0,4,1000,1000,255,200,127),[[0,1,0,0]]);expect(Y.noteOn(0,440000),[[0,2,0,0]]);
 const rec=h.service.synths.get(0),t=h.context.currentTime,sustainCallback=h.timers.get(rec.timer).fn;
 assert.equal(rec.pan.pan.value,1);reject(Y.pitchBend(0,2401,0),12);reject(Y.pitchBend(0,0,5001),12);
 expect(Y.pitchBend(0,-700,350),[]);assert.deepEqual(rec.src.detune.events,[['hold',t],['ramp',-700,t+.35]]);
 h.advance(100);expect(Y.pitchBend(0,700,500),[]);h.advance(251);assert.deepEqual(statuses(),[]);h.advance(250);assert.deepEqual(statuses(),[[0,4,0,0]]);
 expect(Y.pitchBend(0,-2400,5000),[]);const bendCallback=h.timers.get(rec.bendTimer).fn;
 expect(Y.noteOff(0),[[0,5,0,0]]);sustainCallback();bendCallback();assert.deepEqual(statuses(),[]);
 h.advance(201);assert.deepEqual(statuses(),[[0,6,0,0]]);h.advance(6000);assert.deepEqual(statuses(),[]);
 checks.push('negative/positive bend, ramp replacement, release cancels pending sustain/bend');
 expect(config(0,5,5,50,70,100),[[0,1,0,0]]);reject(Y.noteOn(0,440000),7);
 expect(Y.noteOn(0,0,128),[[0,2,0,0]]);let v=h.snapshot().synth[0];assert(v.loop);assert.equal(v.bufferDuration,2);assert.equal(v.source,5);reject(Y.pitchBend(0,0,0),11);
 h.advance(56);assert.deepEqual(statuses(),[[0,3,0,0]]);expect(Y.noteOff(0),[[0,5,0,0]]);h.advance(101);assert.deepEqual(statuses(),[[0,6,0,0]]);
 checks.push('looped white noise requires frequency zero; envelope works; bend rejected');
 handle(h.A.configure(8000,960));h.drain();handle(h.S.playVoice(0,4,440000,32,0));h.drain();const pcm={...h.snapshot().pcm},sound=h.service.voices.get(0);
 for(let i=0;i<8;i++){expect(config(i),[[i,1,0,0]]);expect(Y.noteOn(i,440000),[[i,2,0,0]]);}
 const queued=h.packets;handle(Y.pitchBend(0,10,10));const staleBend=h.timers.get(h.service.synths.get(0).bendTimer).fn;
 handle(Y.noteOff(1));const staleEnd=h.service.synths.get(1).src.onended,pending=h.packets.at(-1);
 expect(Y.resetSynth(),Array.from({length:8},(_,i)=>[i,7,0,0]));assert(!pending.valid());assert.equal(h.service.synths.size,0);assert.equal(h.service.configs.size,0);
 assert.deepEqual(h.snapshot().pcm,pcm);assert.equal(h.service.voices.get(0),sound);
 expect(config(),[[0,1,0,0]]);expect(Y.noteOn(0,440000),[[0,2,0,0]]);staleBend();staleEnd();assert.deepEqual(statuses(),[]);assert.equal(h.service.synths.size,1);
 checks.push('RESET_SYNTH silences 8 voices, clears configs, invalidates queued/stale replies, preserves SOUND and PCM');
 handle(Y.noteOff(0));const late=h.service.synths.get(0).src.onended,last=h.packets.at(-1);h.service.reset();assert(!last.valid());late();assert.deepEqual(statuses(),[]);
 assert.equal(h.service.synths.size,0);assert.equal(h.service.voices.size,0);assert.equal(h.service.configs.size,0);assert.equal(h.service.cfg,null);assert.deepEqual(h.errors,[]);
 checks.push('session reset silences every audio family and rejects old callbacks');
 const report={result:'PASS',scope:'Unchanged integrated receiver; deterministic Web Audio API substitute, automation assertions, no rendered/audible audio or physical timing',hashes:h.hashes,checks};
 const out=path.resolve(process.argv[3]);fs.mkdirSync(path.dirname(out),{recursive:true});fs.writeFileSync(out,JSON.stringify(report,null,2)+'\n');console.log(JSON.stringify(report,null,2));
})().catch(e=>{console.error(e.stack);process.exitCode=1;});
