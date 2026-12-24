'use strict';
const fs=require('fs'),path=require('path'),w=path.resolve(__dirname,'../WEB')+'/',c=require(w+'cepr_editor_core.js'),sdk=require(w+'CORE/cepr_sdk_core_v0.5.0_EVENTS_RC1.js');
for(let x of ['dev_catalog','dev_tools','dev_isa'])require(w+x+'.js');
const base=path.resolve(process.argv[2]||path.resolve(__dirname,'..')),cli=require(base+'/02_TOOLCHAIN/editor_core.js');
const txt=p=>fs.readFileSync(p,'utf8');
const lib=base+'/06_EXAMPLES/LIBRARY/DOUBLE';
const twice=DevTools.build(c,sdk,{project:txt(lib+'.project'),source:txt(lib+'.cepr')});
const cases=['06_EXAMPLES','08_APPLICATIONS','09_LIBRARIES'].flatMap(folder=>fs.readdirSync(base+'/'+folder,{recursive:true}).filter(x=>x.endsWith('.project')).map(x=>folder+'/'+x.replaceAll('\\','/')));
let errors=0,passed=0;
for(const f of cases){
 const stem=base+'/'+f.slice(0,-8);
 try{
 const project=txt(stem+'.project'),source=txt((fs.existsSync(stem+'.cepr')?stem:stem.replace(/_LIB$/,''))+'.cepr');
 const libraries=f.endsWith('/USEDOUBLE.project')?[JSON.parse(twice.main.data)]:[];
 const b=DevTools.build(c,sdk,{project,source,libraries});
 const ref=cli.compile(project,source,[...DevCatalog.packages,...libraries]);
 const expected=[ref.libraryJSON??ref.bytes,ref.assembly,ref.sdkProject,ref.paste];
 const actual=[b.main.data,...[9,10,11].map(k=>b.files.find(o=>o.k===k)?.data)];
 for(let i=0;i<4;i++)if(!Buffer.from(expected[i]??'').equals(Buffer.from(actual[i]??'')))throw Error('Different product '+i);
 console.log('PASS',f,b.main.name);passed++;
 }catch(e){console.log('FAIL',f,e.message);errors++}
}
console.log({errors,passed});if(errors)process.exitCode=1;
