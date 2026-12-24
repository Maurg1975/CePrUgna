#!/usr/bin/env node
// JSON-lines adapter. Statuses come from actual endpoint_events.js; audio nodes are simulated.
'use strict';
const readline=require('readline'),{createHost}=require('./host_audio.js');
const h=createHost(process.argv[2]);
readline.createInterface({input:process.stdin}).on('line',async line=>{
 try{
  const q=JSON.parse(line);h.packets.length=0;h.errors.length=0;
  if(q.reset)h.service.reset();
  if(q.enabled===true)await h.service.enableAudio();
  if(q.enabled===false)h.context.state='suspended';
  for(const f of q.frames||[])h.handle({endpoint:f.endpoint,opcode:f.opcode,payload:Uint8Array.from(Buffer.from(f.payload,'hex'))});
  if(q.advance_ms!==undefined)h.advance(q.advance_ms);
  process.stdout.write(JSON.stringify({responses:h.drain(),errors:h.errors,snapshot:h.snapshot(),hashes:h.hashes})+'\n');
 }catch(e){process.stdout.write(JSON.stringify({error:e.stack})+'\n');}
});
