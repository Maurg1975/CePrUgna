/* Shared browser/Node worker entry. No network or guest command simulation. */
'use strict';
let send,listen;
if(typeof importScripts==='function'){importScripts('virtual_cpu.js','virtual_debug.js');send=(m,t)=>postMessage(m,t);listen=f=>{onmessage=e=>f(e.data);};}
else{const {parentPort}=require('node:worker_threads');require('./virtual_cpu.js');require('./virtual_debug.js');send=(m,t)=>parentPort.postMessage(m,t);listen=f=>parentPort.on('message',f);}
let vm,debug,timer=null,started=false,inflight=0;
function flush(){if(vm.mem.tx.length){const b=vm.mem.drain();inflight+=b.length;send({type:'bytes',bytes:b},[b.buffer]);}}
function tick(){timer=null;if(!started)return;try{if(inflight<262144)debug.run(vm.mem.pending>512?240000:30000);flush();timer=setTimeout(tick,debug.paused||(!vm.mem.pending&&vm.cpu.pc===0x102a3)?4:0);}catch(e){started=false;send({type:'fatal',error:String(e.message||e)});}}
listen(m=>{try{switch(m.type){case 'init':if(vm)throw Error('already initialized');vm=new VirtualCPU.Machine(m.fw,m.os);debug=new VirtualDebugger(vm);started=true;send({type:'ready'});tick();break;case 'write':if(!started)throw Error('not running');vm.mem.enqueue(m.bytes);send({type:'reply',id:m.id,value:m.bytes.length});break;case 'ack':inflight=Math.max(0,inflight-m.count);break;case 'debug':if(!vm)throw Error('not initialized');{const value=debug.command(m.command);flush();send({type:'reply',id:m.id,value});}break;default:throw Error('unknown worker message');}}catch(e){send({type:m.id===undefined?'fatal':'reply',id:m.id,error:String(e.message||e)});}});
