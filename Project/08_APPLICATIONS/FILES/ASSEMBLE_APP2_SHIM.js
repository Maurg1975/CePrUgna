'use strict';
const fs=require('fs');const path=require('path');
const SDK=require(process.env.CEPR_SUITE+'/02_TOOLCHAIN/CORE/cepr_sdk_core_v0.5.0_EVENTS_RC1.js');
const asm=fs.readFileSync(path.join(__dirname,'FILES.asm'),'utf8');
const compiled=SDK.assemble(asm);
fs.writeFileSync(path.join(__dirname,'FILES.bin'),Buffer.from(compiled.bytes));
console.log('APP2 FILES.bin assembled',compiled.bytes.length, 'symbols',Object.keys(compiled.symbols).length);
