#!/usr/bin/env node
'use strict';
// Regression suite for namespace diagnostics. No hardware interaction.
const assert=require('node:assert/strict');
const SDK=require('../02_TOOLCHAIN/CORE/cepr_sdk_core_v0.5.0_EVENTS_RC1.js');
const CePr=require('../02_TOOLCHAIN/CORE/cepr_lang_core_v0.17.7_STABLE.js')(SDK);
let pass=0;
function yes(label, fn){fn();pass++;console.log('PASS '+label)}
function reject(label, fn, rx){yes(label,()=>assert.throws(fn,rx))}
function packageOf(mod={}){return {
 format:'CePrUgnaLibrary',formatVersion:1,name:'ALPHA',version:'0.1.0',uses:[],
 functions:{PING:{name:'PING',ret:'VOID',args:[],symbol:'alpha_ping'}},source:'alpha_ping:\n    RET A2\n',...mod};}
const project='LIBRARY alpha\nVERSION 0 1 0\nPUBLIC ping alpha_ping VOID\n';
yes('SDK normalizes library and PUBLIC to uppercase',()=>{
 const p=SDK.parseLibraryProject(project);
 assert.equal(p.name,'ALPHA');assert.ok(p.publics.PING);
});
yes('CePr and SDK agree on public identifier syntax',()=>{
 for(const id of ['FOO','_BAR','FOO_123','A'.repeat(31)]){
  const p=SDK.parseLibraryProject(`LIBRARY ${id}\nPUBLIC PING alpha_ping VOID\n`);
  assert.equal(p.name,id);CePr.parseProject(`LIBRARY ${id}\nPUBLIC PING PING\n`);
 }
 for(const id of ['2BAD','A'.repeat(32),'BAD.NAME']){
  assert.throws(()=>SDK.parseLibraryProject(`LIBRARY ${id}\nPUBLIC PING alpha_ping VOID\n`));
  assert.throws(()=>CePr.parseProject(`LIBRARY ${id}\nPUBLIC PING PING\n`));
 }
});
reject('SDK rejects repeated LIBRARY (including spelling changes)',()=>SDK.parseLibraryProject(project+'LIBRARY BETA\n'),/duplicate LIBRARY/);
reject('SDK rejects identical PUBLIC operation',()=>SDK.parseLibraryProject(project+'PUBLIC PING alpha_ping VOID\n'),/duplicate PUBLIC PING/);
reject('SDK rejects case-insensitive PUBLIC collision',()=>SDK.parseLibraryProject(project+'PUBLIC PiNg other_symbol VOID\n'),/duplicate PUBLIC PING/);
reject('SDK rejects self-USE (as CePr does)',()=>SDK.parseLibraryProject(project+'USE ALPHA 0\n'),/cannot import itself/);
reject('SDK rejects duplicate USE',()=>SDK.parseLibraryProject(project+'USE OTHER 0\nUSE other 0\n'),/duplicate USE/);
reject('SDK rejects duplicate COMMAND',()=>SDK.parseLibraryProject(project+'COMMAND RUN ALPHA PING\nCOMMAND run ALPHA PING\n'),/duplicate command/);
reject('JSON library normalization catches case-colliding PUBLIC',()=>SDK.normalizePackage(packageOf({functions:{PING:{ret:'VOID',args:[],symbol:'alpha_ping'},ping:{ret:'VOID',args:[],symbol:'alpha_ping2'}}})),/duplicate PUBLIC PING/);
reject('JSON library normalization catches duplicate USE',()=>SDK.normalizePackage(packageOf({uses:[{name:'OTHER',major:0},{name:'other',major:0}]})),/duplicate USE OTHER/);
reject('JSON library normalization catches self-USE',()=>SDK.normalizePackage(packageOf({uses:[{name:'alpha',major:0}]})),/cannot import itself/);
yes('Mixed-case API exports remain accepted',()=>{
 const pkg=SDK.normalizePackage(packageOf({name:'aLpHa',functions:{pInG:{ret:'VOID',args:[],symbol:'alpha_ping'}}}));
 assert.equal(pkg.name,'ALPHA');assert.ok(pkg.functions.PING);
});
yes('Valid module output remains buildable',()=>{
 const src='alpha_ping:\n    RET A2\n';
 const p='LIBRARY ALPHA\nVERSION 0 1 0\nPUBLIC PING alpha_ping VOID\nCOMMAND RUN ALPHA PING\n';
 const res=SDK.buildModule(p,src,[]);
 assert.ok(res.bytes.length>0);assert.equal(res.resolved[0].name,'RUN');
});
yes('CePr retains intentional unambiguous short form',()=>{
 const p=CePr.parseProject('MODULE M\nCOMMAND RUN RUN\n');assert.equal(p.name,'M');
});
console.log(JSON.stringify({result:'PASS',cases:pass,scope:'SDK/CePr namespace guards; no hardware runtime'},null,2));
