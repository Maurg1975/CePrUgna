/* Local file exchange. The actual build still comes from the native DEV module. */
(()=>{
const panel=document.getElementById('devPanel'),slot=document.getElementById('pvDevPanel');
if(slot)slot.append(panel);
const get=k=>panel.querySelector('#'+k),input=get('devInput'),status=get('devStatus'),out=get('devOut');
async function importFiles(files){
  const messages=[];
  for(const file of files){
    try{
      const data=await BuildCore.readSource(file);
      const isLib=/\.cpl\.json$/i.test(file.name);
      if(isLib){
        const p=JSON.parse(data);
        CeprEditorCore.normalizeLibraries(Array.isArray(p)?p:[p]);
      }
      const type=isLib?DevTools.CPL:/\.(?:cepr|cepr-workspace\.json)$/i.test(file.name)?'text/x-cepr':'text/plain';
      const row=await fileVolume.fileCommitCreate(file.name,new Blob([data]),{'content.type':type,'content.charset':'utf-8',...CePrCatalogMetadata.generatedDates(catalogClockTrusted())});
      messages.push((isLib?'P › A':type==='text/x-cepr'?'C':/\.(?:project|sdk-project)$/i.test(file.name)?'P › P':'S')+'   #'+row.id+'   '+file.name);
    }catch(e){messages.push(file.name+'   '+e.message)}
    status.textContent=messages.join('\n');
  }
}
input.onchange=async()=>{const files=Array.from(input.files);input.value='';await importFiles(files)};
get('devExamples').onclick=async function(){
  this.disabled=true;
  const samples={
    'DOPPIO.cepr':'LIBRARY DOPPIO\nVERSION 1 0 0\nPUBLIC TWICE TWICE\nDEFINE TWICE U16 V U16\n    ADD V V\n    RETURN V\nEND\n',
    'PROVA.cepr':'DEFINE RUN\n    VAR N U16 0\n    DOPPIO TWICE N 21\n    CONSOLE PRINT N 10\n    CONSOLE NL\n    RETURN\nEND\n',
    'PROVA.project':'MODULE PROVA\nVERSION 1 0 0\nFORMAT CPM6\nUSE DOPPIO 1.0.0\nCOMMAND RUN RUN\n',
    'SALUTO.cepr':'MODULE SALUTO\nFORMAT CPM6\nCOMMAND RUN RUN\nDEFINE RUN\n    LINE "Hello from DEV!"\n    RETURN\nEND\n',
    'CLASSICO.cepr':'MODULE CLASSICO\nFORMAT CPM5\nCOMMAND RUN RUN\nDEFINE RUN\n    LINE "CPM5"\n    RETURN\nEND\n'
  };
  await importFiles(Object.entries(samples).map(([name,s])=>new File([s],name)));
};
get('devLibs').textContent=DevCatalog.packages.map(p=>p.name+' '+p.version).sort().join('  ·  ')+'  ·  SDK only: MATHX 1.1.0, TEXT 1.1.0';
buildService.onProducts=(p,row)=>{
  out.replaceChildren();
  const last=document.getElementById('loadLastBuild');
  last.textContent=p&&buildService.lastBuildId?'LOAD #'+row.id+' '+p.main.name:'LOAD LAST BUILD';
  if(!p)return;
  const msg=document.createElement('p');
  msg.textContent='Saved in archive: #'+row.id+'   '+p.main.name+'   ·   '+row.size+' B\n'
    +(p.workspace?'Workspace dependencies only.\n':'')+p.warnings.join('\n');
  const downloads=document.createElement('p');
  downloads.textContent='Download to device';
  out.append(msg,downloads);
  for(const f of p.files){
    const button=document.createElement('button');button.textContent='↓ '+f.name;
    button.onclick=()=>{
      const a=document.createElement('a');
      a.href=URL.createObjectURL(new Blob([f.data],{type:f.type}));
      a.download=f.name;a.click();setTimeout(()=>URL.revokeObjectURL(a.href),30000);
    };
    out.append(button);
  }
  panel.open=true;
};
})();
