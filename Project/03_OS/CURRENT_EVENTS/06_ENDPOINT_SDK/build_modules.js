#!/usr/bin/env node
'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto');
const SDK=require('./cepr_sdk_core_v0.5.0_EVENTS_RC1.js');
const L=require('./cepr_lang_core_v0.17.3_STABLE.js')(SDK);
const folder=path.resolve(__dirname,'../07_MANAGED_MODULES'),check=process.argv.includes('--check');
const report=[];
for(const file of fs.readdirSync(folder).filter(f=>f.endsWith('.cepr')).sort()){
  const base=file.slice(0,-5),source=fs.readFileSync(path.join(folder,file),'utf8'),project=fs.readFileSync(path.join(folder,base+'.project'),'utf8');
  const c=L.compile(project,source,[]),b=SDK.buildModule(c.sdkProject,c.assemblySource,[]);
  if(b.requiredAbi.minor!==(source.includes('EVENT AWAIT')?9:8)||b.requiredAbi.features!==(source.includes('EVENT AWAIT')?0x60f:0x20f))throw Error(base+': incorrect ABI requirements');
  if(b.picAudit.warnings.length)throw Error(base+': PIC audit warnings '+JSON.stringify(b.picAudit));
  const outputs={'.bin':Buffer.from(b.bytes),'.asm':b.asm,'.sdk-project':c.sdkProject,'_PASTE.txt':b.paste};
  for(const [ext,body] of Object.entries(outputs)){
    const filename=path.join(folder,base+ext),buf=Buffer.from(body);
    if(check){if(!fs.readFileSync(filename).equals(buf))throw Error('Build mismatch: '+filename)}else fs.writeFileSync(filename,buf);
  }
  report.push({module:base,bytes:b.bytes.length,sum16:'0x'+b.sum.toString(16).toUpperCase().padStart(4,'0'),sha256:crypto.createHash('sha256').update(b.bytes).digest('hex'),abi:b.requiredAbi});
}
const json=JSON.stringify(report,null,2)+'\n',target=path.join(folder,'BUILD_REPORT.json');
if(check){if(fs.readFileSync(target,'utf8')!==json)throw Error('Build report mismatch')}else fs.writeFileSync(target,json);
console.log(json);
