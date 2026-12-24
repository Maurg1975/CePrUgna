#!/usr/bin/env node
// JSON-lines test adapter around the unchanged, integrated client receiver.
'use strict';
const path=require('path'),crypto=require('crypto'),fs=require('fs'),readline=require('readline');
const root=path.resolve(process.argv[2],'06_WEB/CURRENT_BROWSER'),load=n=>require(path.join(root,n));
const Data=load('data_core.js'),Endpoint=load('endpoint_events.js');
let responses=[],completed=[],errors=[];
const service=new Endpoint.Services({Data,Audio:load('audio_core.js'),Sound:load('sound_core.js'),Synth:load('synth_core.js'),
 send:(b,valid)=>{if(valid())responses.push(Buffer.from(b).toString('hex'));},
 onError:e=>errors.push(e.message),onData:r=>completed.push({id:r.id,total:r.total,crc:r.crc,chunks:r.chunks,sha256:crypto.createHash('sha256').update(r.data).digest('hex'),data:Buffer.from(r.data).toString('hex')})});
readline.createInterface({input:process.stdin}).on('line',line=>{
 try{
  const req=JSON.parse(line);responses=[];completed=[];errors=[];
  if(req.reset)service.reset();
  for(const f of req.frames||[])service.handle({endpoint:f.endpoint,opcode:f.opcode,payload:Uint8Array.from(Buffer.from(f.payload,'hex'))});
  const hashes={};for(const n of ['data_core.js','endpoint_events.js'])hashes[n]=crypto.createHash('sha256').update(fs.readFileSync(path.join(root,n))).digest('hex');
  process.stdout.write(JSON.stringify({responses,completed,errors,active:Array.from(service.receiver.transfers.keys()),hashes})+'\n');
 }catch(e){process.stdout.write(JSON.stringify({error:e.stack})+'\n');}
});
