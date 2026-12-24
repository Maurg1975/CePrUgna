const fs=require('fs'),sdk=require('../toolchain/CORE/cepr_sdk_core_v0.5.0_EVENTS_RC1.js');
const a=sdk.assemble(fs.readFileSync(process.argv[2],'utf8'));
console.log(JSON.stringify(a.symbols));
