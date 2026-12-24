#!/usr/bin/env node
'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert'),crypto=require('crypto');
const [complete,out]=process.argv.slice(2),base=path.resolve(complete,'06_WEB/CURRENT_BROWSER');
const P=require(path.join(base,'pointer_core.js')),G=require(path.join(base,'gamepad_core.js')),T=require(path.join(base,'terminal_core.js'));
const vectors=[];function add(name,wire){let fs=[];new T.FrameParser(f=>fs.push(f),e=>{throw Error(e)}).push(wire);assert.equal(fs.length,1);let f=fs[0];vectors.push({name,endpoint:f.endpoint,opcode:f.opcode,payload:Array.from(f.payload),wire:Buffer.from(wire).toString('hex')});}
add('pointer origin',P.moveAbs(0,0));add('pointer opposite corner',P.moveAbs(65535,65535));add('pointer middle',P.moveAbs(32768,32768));add('signed relative limits',P.moveRel(-32768,32767));add('all pointer buttons',P.buttons(65535));add('signed wheel limits',P.wheel(32767,-32768));add('zero motion',P.moveRel(0,0));add('release pointer',P.buttons(0));
add('generic maximum controller',G.state(0,[-32768,-1,0,1,32767,123,-456,32767],Array.from({length:32},(_,i)=>i===31?65535:i*100),0x80000001));
add('neutral retains generic shape',G.neutral());add('standard controller',G.state(1,[-32768,32767,0,-1],Array.from({length:17},(_,i)=>i===0?12345:0),0x10000));add('neutral retains standard shape',G.neutral());add('smaller shape',G.state(0,[1],[65535],0));add('empty controller shape',G.state(0,[],[],0));
const hashes={};for(const n of ['pointer_core.js','gamepad_core.js','terminal_core.js'])hashes[n]=crypto.createHash('sha256').update(fs.readFileSync(path.join(base,n))).digest('hex');
fs.writeFileSync(out,JSON.stringify({scope:'Frames produced by unchanged current browser PointerCore/GamepadCore codecs',hashes,vectors},null,2)+'\n');console.log('Host vectors:',vectors.length);
