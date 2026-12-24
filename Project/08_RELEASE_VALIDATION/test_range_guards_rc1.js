#!/usr/bin/env node
'use strict';
const assert=require('node:assert/strict');
const path=require('node:path');
const sdk=require(path.resolve(process.argv[2]||path.join(__dirname,'../02_TOOLCHAIN/CORE/cepr_sdk_core_v0.5.0_EVENTS_RC1.js')));
const assemble=s=>sdk.assemble(s).bytes;
let good=0,bad=0;
function pass(src,expected){let got=Array.from(assemble(src));assert.deepEqual(got,expected,src);good++;}
function reject(src,rx){assert.throws(()=>assemble(src),e=>rx.test(e.message)&&/line \d+:/.test(e.message),src);bad++;}
// Data directives: the physical encoding remains little-endian/two's complement.
pass('.byte 0,127,128,255,-1,-128',[0,127,128,255,255,128]);
pass('.word 0,32767,32768,65535,-1,-32768',[0,0,255,127,0,128,255,255,255,255,0,128]);
pass('.equ CONST,0xFFFF\n.word CONST',[255,255]);
pass('start: .byte 0\n.word end-start\nend: .byte 0',[0,3,0,0]);
// Explicit immediate and signed displacement encodings; last 2 bytes are the operands.
pass('ADD A0,#32767',[0xFC,0xff,0x7f]);
pass('ADD A0,#-32768',[0xFC,0,0x80]);
pass('ADD R0,#65535',[0x51,255,255]);
pass('MOV R0,#-1',[0x52,255,255]);
pass('MOV A0,#0xFFFFFFFF',[0xF8,255,255,255,255]);
pass('MOV A0,#-1',[0xF8,255,255,255,255]);
pass('MOV R0,[A1+32767]',[0xA1,0xFF,0x7F]);
pass('MOV R0,[A1-32768]',[0xA1,0x00,0x80]);
pass('MOV [A1+32767],R0',[0xB4,0xFF,0x7F]);
pass('MOV [A1-32768],R0',[0xB4,0x00,0x80]);
pass('target: .byte 0\nJMP target',[0,0xF1,255,255]);
// Out-of-range values previously suffered silent truncation.
for(const s of ['.byte 256','.byte -129','.byte 0x100','.byte 0x100000000','.byte 9007199254740993']) reject(s,/\.byte|exact JavaScript range/);
for(const s of ['.word 65536','.word -32769','.word 0x12345','.equ FAR,0x10000\n.word FAR','.word 9007199254740993']) reject(s,/\.word|exact JavaScript range/);
for(const s of ['ADD A0,#32768','ADD A0,#-32769','ADD A0,#65535', 'MOV R0,[A1+32768]','MOV R0,[A1-32769]','MOV [A1+65535],R0','MOV [A1-32769],R0','ADD R0,#65536','MOV R0,#65536','MOV A0,#0x100000000','MOV A0,#-2147483649']) reject(s,/range/);
reject('start: .byte 1\n.org 70000\n.word start-70000',/\.word/);
reject('JMP far\n.org 32771\nfar: .byte 0',/relative target out of range/);
reject('.org 0x100000000\n.byte 1',/\.org/);
reject('module_base: .word module_end-module_base\n.org 65536\nmodule_end: .byte 0',/\.word/);
reject('start: .byte end-start\n.org 300\nend: .byte 0',/\.byte/);
reject('.equ K,0x20000000000001\n.word K',/exact JavaScript range/);
// Every 16-bit bit pattern of the directive and sign-extended negatives are preserved.
for(const n of [0,1,15,255,256,4095,32767,32768,65534,65535,-1,-2,-32768]){
 const b=Array.from(assemble(`.word ${n}`));assert.deepEqual(b,[n&255,(n>>>8)&255]);good++;
}
for(const n of [0,1,127,128,254,255,-1,-2,-128]){const b=Array.from(assemble(`.byte ${n}`));assert.deepEqual(b,[n&255]);good++;}
console.log(JSON.stringify({result:'PASS',valid_cases:good,rejected_cases:bad,total:good+bad,scope:'SDK assembler range guards; no OS/FPGA code changed'},null,2));
