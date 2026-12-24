'use strict';const assert=require('node:assert/strict');require('../browser/guided_core.js');const {Gate}=CePrGuided;
const feed=(g,s)=>{for(const b of Buffer.from(s))g.observe([b]);};
(async()=>{
 let g=new Gate('boot');feed(g,'> \r\nCePrUgna OS 0.16.0 DYNREG RC1\r\nType HELP.\r\n> ');await g.promise;
 g=new Gate('boot');feed(g,'noise\n> ');assert(!g.done);g.cancel();await assert.rejects(g.promise,/Session changed/);
 g=new Gate('shell');g.frame({endpoint:2,opcode:1,payload:Buffer.from('> ')});assert(!g.done);g.frame({endpoint:3,opcode:1,payload:Buffer.from('> ')});await g.promise;
 g=new Gate('load',{name:'HELLO'});feed(g,'SEND DATA\nLOADED HELLO\n+ HELLO RUN\n> ');await g.promise;
 for(const text of ['SEND DATA\n> ','LOADED OTHER\n> ','NOT LOADED\n','ERR INVALID\n','prefix LOADED HELLO\n> ']){g=new Gate('load',{name:'HELLO'});feed(g,text);await assert.rejects(g.promise);}
 g=new Gate('load',{name:'HELLO'});feed(g,'LOADED HELLO\n');assert(!g.done);g.cancel();await assert.rejects(g.promise);
 g=new Gate('shell',{timeout:5});await assert.rejects(g.promise,/Timed out/);
 console.log('PASS guided boot, fresh LINK prompt, exact LOAD confirmation, wrong module, refusal, cancellation, timeout, split frames');
})().catch(e=>{console.error(e);process.exitCode=1;});
