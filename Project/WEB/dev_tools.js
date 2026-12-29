/* DEV 0.8.0. All inputs are immutable FILE resources or built-in packages. */
(function(){
'use strict';
const CPL='application/x-cepr-cpl', TEXT='text/plain', CPM6='application/x-cepr-cpm6';
const names=['CePr','SDK','ASM','OS','ROM','Suite'];
const key=p=>p.name+'@'+p.version;
function build(core,sdk,{source,project='',libraries=[],mode=0,product=0,catalog=true,stem='IMAGE'}){
  if(!names[mode])throw Error('Unknown build mode');
  let workspace=false;
  if((mode===0||mode===5)&&source.trimStart().startsWith('{')){
    const w=JSON.parse(source);
    if(w.format!=='CeprWorkspace'||w.version!==1||typeof w.source!=='string'||typeof w.project!=='string'||!Array.isArray(w.libraries??[]))
      throw Error('Expected CeprWorkspace v1');
    if(project||libraries.length)throw Error('Workspace contains its inputs. Reset options with P, X.');
    project=w.project;source=w.source;libraries=w.libraries||[];catalog=false;workspace=true;
  }
  const supplied=core.normalizeLibraries(libraries),assigned=new Set(supplied.map(p=>p.name));
  const packages=catalog?[...supplied,...DevCatalog.packages.filter(p=>!assigned.has(p.name))]:supplied;
  if(mode===1&&catalog){
    for(const pkg of [sdk.BUNDLED_MATHX,sdk.BUNDLED_TEXT])if(!assigned.has(pkg.name))packages.push(pkg);
  }
  let r;
  if(mode===0||mode===5){
    try{r=core.compile(project,source,packages)}
    catch(e){
      if(/MODULE or LIBRARY name is required/.test(e.message))throw Error('Select .project with P > P, or declare MODULE / LIBRARY in the source.');
      throw e;
    }
    if(mode===5){
      // FILES with linked EDITOR builds as plain CePr. Only older FILES needs APP2.
      const linkedEditor=r.name==='FILES'&&r.project.uses.some(u=>u.name==='EDITOR');
      const patches=linkedEditor?[]:DevCatalog.patch[r.name];
      if(r.kind!=='MODULE'||r.format!==6||!Array.isArray(patches))throw Error('Suite mode requires EDITOR, FILES or MUSICDEMO CPM6. Select CePr for standard builds.');
      for(const [a,b] of patches){
        if(r.assembly.split(a).length!==2||(r.name==='MUSICDEMO'&&!r.assembly.includes(a+'\n')))throw Error('Incompatible '+r.name+' assembly for suite patch');
        r.assembly=r.assembly.replace(a,()=>b);
      }
      if(patches.length)r.bytes=sdk.assemble(r.assembly).bytes;
    }
  }else if(mode===1){
    if(!project)throw Error('SDK needs .sdk-project (P > P) plus local assembly source.');
    const model=sdk.parseLibraryProject(project);
    if(model.commands.length){
      const b=sdk.buildModule(project,source,packages);
      r={...b,kind:'MODULE',name:model.name,assembly:b.asm,sdkProject:project};
    }else{
      const library=sdk.makeLibraryPackage(project,source);
      sdk.normalizePackage(library);
      r={kind:'LIBRARY',name:model.name,library,libraryJSON:JSON.stringify(library,null,2)+'\n',assembly:source,sdkProject:project};
    }
  }else{
    if(project||libraries.length)throw Error('Assembly image takes only source. Remove project and libraries.');
    const a=mode===2?sdk.assemble(source):DevISA.assemble(source,mode===3?0x10000:0);
    r={kind:'IMAGE',name:stem.replace(/[^A-Za-z0-9_-]/g,'_').slice(0,68)||'IMAGE',bytes:a.bytes,symbols:a.symbols};
  }
  const files=[];
  function add(k,suffix,data,type=TEXT){
    if(data!=null)files.push({k,name:r.name+suffix,data,type});
  }
  if(r.kind==='LIBRARY')add(7,'.cpl.json',r.libraryJSON,CPL);
  else{
    if(!r.bytes?.length||r.bytes.length>8388608)throw Error('Image size outside 1..8388608 bytes');
    if(r.kind==='IMAGE')add(8,'.bin',r.bytes,'application/octet-stream');
    else{
      if(![5,6].includes(r.format))throw Error('Unsupported module format');
      add(r.format,'.bin',Uint8Array.from(r.bytes),r.format===6?CPM6:'application/x-cepr-cpm5');
      if(r.format===6)add(13,'_LOAD_INSTRUCTIONS.txt','CPM6: upload '+r.name+'.bin using Browser Client v0.7.0 LOAD MODULE FILE (.bin) with LINK DATA.\n');
      else add(11,'_PASTE.txt',r.paste);
    }
  }
  add(9,'.asm',r.assembly);
  add(10,'.sdk-project',r.sdkProject);
  if(r.symbols)add(12,'.sym',Object.keys(r.symbols).sort().map(k=>k+' = 0x'+(r.symbols[k]>>>0).toString(16).toUpperCase().padStart(8,'0')).join('\n')+'\n');
  const main=product===0?files[0]:files.find(f=>f.k===8+product);
  if(!main)throw Error('Output not available for this build. Choose Auto via P > O.');
  const warnings=(r.warnings||[]).map(w=>w.message||String(w));
  if(r.format===5&&r.bytes.length+23455>0xf000)warnings.push('CPM5 exceeds legacy target memory.');
  let diag=({5:'CPM5',6:'CPM6',7:'Library',8:'Image',9:'ASM',10:'SDK',11:'Paste',12:'Symbols'})[main.k]+' '+main.name;
  if(warnings.length)diag+=' / '+warnings.length+' warning(s) - see client';
  return {files,main,diag,warnings,name:r.name,mode:names[mode],catalog,workspace,explicit:supplied.map(key)};
}
globalThis.DevTools={CPL,CPM6,build,names};
})();
