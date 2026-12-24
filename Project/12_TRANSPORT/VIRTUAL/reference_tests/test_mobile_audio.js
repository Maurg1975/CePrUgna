'use strict';
const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const Audio=require('../browser/audio_core'),Sound=require('../browser/sound_core'),Synth=require('../browser/synth_core'),Data=require('../browser/data_core'),E=require('../browser/endpoint_events');
require('../browser/music_scheduler_ext').install(E,Audio);require('../browser/music_rolling_ext').install(E,Audio);
const source=fs.readFileSync('browser/event_ui.js','utf8');
const block=source.slice(source.indexOf('// A touch gesture'),source.indexOf("$('runEventLab').onclick"));
const handlers={},buttons={enableAudio:{hidden:false},audioState:{}},listeners={},frames=[];let authorized=false,calls=0;
const ctx={state:'suspended',addEventListener(t,fn){listeners[t]=fn;},resume(){calls++;if(!authorized)return new Promise(()=>{});this.state='running';listeners.statechange?.();return Promise.resolve();}};
const services=new E.Services({Audio,Sound,Synth,Data,createAudioContext:()=>ctx,send:b=>frames.push(b)});
const sandbox={eventServices:services,$:id=>buttons[id],document:{addEventListener(t,fn){handlers[t]=fn;}},setTimeout,clearTimeout,log:()=>{}};
vm.createContext(sandbox);vm.runInContext(block,sandbox);
const event=(type,pointerType,target={})=>handlers[type]({type,pointerType,isTrusted:true,target});
function hello(expected){services.handle({endpoint:7,opcode:0x40,payload:Uint8Array.of(2)});const f=frames.at(-1);assert.equal(f[10],253);assert.equal(f[11],expected);}
(async()=>{
assert.equal(buttons.enableAudio.hidden,false);hello(2);
event('pointerdown','touch');assert.equal(calls,0); // touch must not resume yet
// Simulate older failed/pending resume on mouse, followed by real touch.
event('pointerdown','mouse');assert.equal(calls,1);hello(2);
authorized=true;event('pointerup','touch');assert.equal(calls,2);await new Promise(setImmediate);hello(0);assert.equal(buttons.enableAudio.hidden,true);assert.match(buttons.audioState.textContent,/SOUND\/SYNTH active/); // no worklet on HTTP
ctx.state='suspended';listeners.statechange();assert.equal(buttons.enableAudio.hidden,false);hello(2);
buttons.enableAudio.onclick();await new Promise(setImmediate);hello(0);assert.equal(calls,3);
ctx.state='suspended';listeners.statechange();event('pointerdown','mouse');await new Promise(setImmediate);hello(0);assert.equal(calls,4);
console.log('PASS: MUSIC HELLO 2 when inactive, touch release, pending resume recovery, HTTP no worklet, explicit retry, state change, mouse activation; HELLO 0 when running.');
})().catch(e=>{console.error(e);process.exitCode=1;});
