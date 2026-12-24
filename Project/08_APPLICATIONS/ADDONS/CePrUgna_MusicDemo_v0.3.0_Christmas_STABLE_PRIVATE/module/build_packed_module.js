#!/usr/bin/env node
'use strict';
/* Deterministic build. Uses the bundled, unchanged CePrUgna compiler + SDK.
 * Only zero-initialized SCORE, META and four-slot WAVE array initializers are substituted
 * by bytes generated from the CC BY 4.0 Vasa score.
 * No compiler or OS sources are modified.
 */
const fs=require('fs'),path=require('path'),crypto=require('crypto');
const mod=__dirname,root=path.join(mod,'..'),tools=path.join(root,'tools','compiler');
const sdk=require(path.join(tools,'CORE','cepr_sdk_core_v0.5.0_EVENTS_RC1.js'));
const lang=require(path.join(tools,'CORE','cepr_lang_core_v0.17.7_STABLE.js'))(sdk);
const project=fs.readFileSync(path.join(mod,'MUSICDEMO.project'),'utf8');
const source=fs.readFileSync(path.join(mod,'MUSICDEMO.cepr'),'utf8');
const timer=JSON.parse(fs.readFileSync(path.join(tools,'TIMER.cpl.json'),'utf8'));
// Input slots are independently editable signed8 256-sample binary tables.
const waveBytes=Buffer.concat(Array.from({length:4},(_,i)=>fs.readFileSync(path.join(mod,`program_wave_voice${i}_s8.bin`))));
if(waveBytes.length!==1024)throw Error('each voice waveform must have exactly 256 signed8 samples');
fs.writeFileSync(path.join(mod,'program_waves_s8.bin'),waveBytes);
const build=lang.compile(project,source,[timer]);
let asm=build.assemblySource;
for(const [name,fn] of [['score','score_packed_notes.bin'],['meta','score_packed_meta.bin'],['wave','program_waves_s8.bin']]){
 const bytes=fs.readFileSync(path.join(mod,fn));
 const label='cepl_musicdemo_array_'+name;
 const re=new RegExp('^'+label+': \\.byte [0-9,]+$', 'm');
 if(!re.test(asm))throw new Error('array initializer not found '+label);
 let replaced='';for(let i=0;i<bytes.length;i+=64){
  if(replaced)replaced+='\n';
  replaced+=(i===0?label+': ':'    ')+'.byte '+[...bytes.subarray(i,i+64)].join(',');
 }
 asm=asm.replace(re,replaced);
}
const r=sdk.buildModule(build.sdkProject,asm,[timer]);
if(r.format!==6||r.bytes.length>8*1024*1024)throw new Error('CPM6 size invalid');
fs.writeFileSync(path.join(mod,'MUSICDEMO.bin'),Buffer.from(r.bytes));
fs.writeFileSync(path.join(mod,'MUSICDEMO.asm'),r.asm);
fs.writeFileSync(path.join(mod,'MUSICDEMO.sdk-project'),build.sdkProject);
const out={format:r.format,size:r.bytes.length,warnings:r.warnings.length,sha256:crypto.createHash('sha256').update(Buffer.from(r.bytes)).digest('hex'),fitsTarget:r.bytes.length<=8*1024*1024};
console.log(JSON.stringify(out,null,2));
