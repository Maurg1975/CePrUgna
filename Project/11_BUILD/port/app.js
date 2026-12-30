async function portableStart(){
 const id=n=>document.getElementById(n),text=(n,s)=>{if(id(n).textContent!==s)id(n).textContent=s};
 const host=id('displayHost'),sink=id('keySink'),marker=document.createComment('client display');
 host.before(marker);
 let emptyEditor=false,app='',entry='',busy=false,loaded=null,started=false,typing=false,view='',last='',moved=false,modules=new Set();
 const compact=()=>document.body.classList.contains('pvCompact');
 const active=()=>!!serial?.ready()&&linkInputReady()&&loaded===serial;
 const message=s=>text('pvWarning',s);
 function attach(yes){
   if(moved===yes)return;
   if(yes){id('pvMount').append(host,sink)}
   else{marker.after(host);document.querySelector('main').append(sink)}
   moved=yes;
 }

 const drawer=id('drawer'),devPanel=id('devPanel');
 const titles={connection:'Connection',modules:'All modules',archive:'Archive and backup',tools:'Tools',examples:'Examples and source files',settings:'Display and audio',tech:'Advanced tools',help:'Quick guide',legal:'Credits and licenses'};
 const move=(slot,...els)=>{for(const el of els)if(el&&el.parentElement!==id(slot))id(slot).append(el)};
 move('backupSlot',id('fileDatabaseTools'));
 id('fileDatabaseTools').open=true;
 move('resourcesSlot',id('filePanel'));
 id('filePanel').open=false;
 text('fileDatabaseExport','Export backup');
 text('fileDatabaseImport','Restore and replace');
 text('requestStorage','Request persistent storage');
 id('fileDatabasePick').parentElement.firstChild.nodeValue='Choose a backup';
 id('fileDatabaseConfirm').nextSibling.nodeValue=' I understand that restoring this backup will replace the entire archive.';
 id('fileDatabaseTools').querySelector('summary').textContent='Backup and restore';
 id('filePanel').querySelector('summary').textContent='Advanced resource management';
 text('fileDatabasePreview','Select a backup to verify its contents.');
 text('fileDatabaseStatus','Before restoring, export a backup, choose End session in Tools and close other CePrUgna tabs.');
 move('touchSlot',id('touchKeyboard'));
 move('settings',id('view'),document.querySelector('.settingsfold'),id('enableAudio'),id('audioState'),id('touchFit').closest('.row'));
 document.querySelector('.quickbar .small').textContent='Modules';
 id('view').setAttribute('aria-label','Display');
 move('tech',document.querySelector('.quickbar'),id('bundledModule').closest('.row'),id('advancedLabs'),document.querySelector('.toolsfold'),id('advancedKeyboard'),id('advancedDiagnostics'),document.querySelector('body>details'));
 function devSlot(){
   const shown=started&&app==='DEV'&&!atPrompt();
   id('pvDevPanel').hidden=!shown;
   move((shown&&!(drawer.open&&!id('examples').hidden))?'pvDevPanel':'devSlot',devPanel);
 }
 devPanel.open=false;
 function controls(){
   const locked=busy||started&&!atPrompt();
   id('homeButton').disabled=locked;
   for(const b of document.querySelectorAll('[data-panel="modules"],#pvSearch,#helloDemo'))b.disabled=locked;
   id('powerOff').hidden=!serial?.ready();
 }
 function show(panel){
   if(busy)return;
   for(const k of Object.keys(titles))id(k).hidden=k!==panel;
   text('drawerTitle',titles[panel]);
   if(!drawer.open)drawer.showModal();
   drawer.scrollTop=0;controls();
   if(panel==='connection'){
     connectionControls();
     id('rawConsole').scrollTop=id('rawConsole').scrollHeight;
   }
   if(panel==='modules'){id('findModule').value='';filter();if(!matchMedia('(pointer:coarse)').matches)id('findModule').focus()}
   if(panel==='examples'){devSlot();devPanel.open=true}
   if(panel==='archive'&&id('fileSearchMode').value==='all')id('fileSearch').click();
 }
 id('pvArchive').onclick=()=>show('archive');
 for(const b of document.querySelectorAll('[data-panel]'))b.onclick=()=>show(b.dataset.panel);
 id('closeDrawer').onclick=()=>drawer.close();
 drawer.onclose=()=>devSlot();
 id('fullView').onclick=()=>toggleFullscreen();
 id('homeButton').onclick=()=>{if(atPrompt())standby()};
 // Keep the existing transport, file picker and RAW monitor as the owners
 // of their state. The portable client exposes them in one connection panel.
 const transport=id('transport'),hardware=()=>transport.value!=='virtual';
 move('connectionSelect',transport);
 move('sessionActions',id('connect'),id('disconnect'));
 move('images',id('bootOS'),id('osFile'));
 move('uploadStatus',id('bootStatus'));
 move('boardLog',id('rawConsole'));
 move('boardLinks',id('enter'),id('close'),id('hardwareBreak'));
 for(const k of ['bootStatus','hardwareBreak'])id(k).style.removeProperty('display');
 text('bootStatus','');
 text('bootOS','Load .bin file');
 text('connect','Connect');
 text('disconnect','Disconnect');
 text('enter','Open terminal');
 text('close','Close LINK');
 text('hardwareBreak','Recover (BREAK)');
 const connectionError=e=>text('connectionError',e.message||String(e));
 function connectionControls(){
   const value=transport.value,board=hardware(),online=!!serial?.ready();
   const label=board?value.toUpperCase():'Virtual';
   const noSerial=value==='uart'&&!navigator.serial;
   text('pvBackend',label);
   text('pvTarget',board?'TANG NANO 20K · '+label:'VIRTUAL COMPUTER');
   text('connectionHint',value==='virtual'?'Run the R4A32 and the included OS in this browser.':
     noSerial?'Web Serial is unavailable. Use desktop Chrome or Edge with a local file, localhost or HTTPS.':
     'Connect the Tang Nano 20K by USB. Choose its serial port at 115200 baud.');
   text('bootHelp','Press S2 and wait for READY before uploading. Loading an image replaces the application in RAM.');
   text('connectionStatus',connecting?'Connecting…':disconnecting?'Disconnecting…':
     online?label+' connected · '+(mode==='link'?'LINK':'RAW')+' · Disconnect to switch.':
     serial?.port?'Connection lost. Disconnect and try again.':'');
   text('pvStartLabel',board&&!linkInputReady()?'Board connection':'Start terminal');
   id('startVirtual').hidden=board||online;
   id('connect').hidden=!board||online;
   if(noSerial)id('connect').disabled=true;
   id('disconnect').hidden=!serial?.port;
   id('board').hidden=!board||!online;
   id('bootIncluded').disabled=id('bootOS').disabled;
   id('loader').hidden=id('boardMonitor').hidden=id('enter').hidden=mode==='link';
   id('close').hidden=mode!=='link';
   id('powerOff').disabled=uploadBusy||breakBusy;
   if(uploadBusy)text('connectionError','');
   if(!online||uploader){loaded=null;modules.clear()}
 }
 document.addEventListener('cepr-controls',connectionControls);
 transport.addEventListener('change',()=>{
   text('connectionError','');text('bootStatus','');message('');
 });
 id('startVirtual').onclick=()=>{drawer.close();launch('')};
 id('connect').onclick=async()=>{
   text('connectionError','');text('bootStatus','');
   try{await connect()}catch(e){connectionError(e)}
 };
 id('bootIncluded').onclick=async()=>{
   if(!confirm('Load and run the included OS on the board? This replaces the application in RAM.'))return;
   const name='CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.bin';
   try{await bootstrapOS(new File([PV.bytes('virtual_images/'+name)],name))}
   catch(e){connectionError(e)}
 };
 id('enter').onclick=async()=>{
   text('connectionError','');
   try{
     await enterLink('terminal');
     await waitFor(()=>!entryBlocksInput()||!serial?.ready(),8500);
     if(!linkInputReady()||sessionOwner!=='shell')throw Error('No LINK shell. Check the board output and reconnect if needed.');
     drawer.close();await launch('');
   }catch(e){connectionError(entryBlocksInput()?'No LINK response. Check the OS prompt and use Recover (BREAK) or reconnect.':e)}
 };
 id('close').onclick=()=>closeLink().catch(connectionError);
 id('hardwareBreak').onclick=()=>{
   if(confirm('Interrupt the running program and recover the raw console?'))sendHardwareBreak().catch(connectionError);
 };
 updateControls();
 id('disconnect').onclick=id('powerOff').onclick=async()=>{
   if(serial?.ready()&&!confirm(hardware()?'Disconnect from the board? Unsaved edits may be lost.':'End the virtual session? You will lose unsaved changes.'))return;
   if(id('connection').hidden)drawer.close();
   setBusy(true);
   try{await releaseCom();message('')}catch(e){message(e.message)}
   finally{loaded=null;modules.clear();standby();setBusy(false)}
 };
 const names={HELLO:'Hello, world!',DEV:'Development',EDITOR:'Editor · Open document',FILES:'Files',CHESSGAME:'Chess',DAMAGAME:'Italian checkers',FOURGAME:'Four in a row',TRISGAME:'Tic-tac-toe',SUDOKUGAME:'Sudoku',NAVALGAME:'Naval battle',BRAZILGAME:'Brazilian checkers',CHECKERSGAME:'English checkers',RUSSIANGAME:'Russian checkers',INTERNATIONALGAME:'International draughts',REVERSIGAME:'Reversi',NOTE:'Notes',MUSICDEMO:'A breathing star',PICKER:'Resource picker',SEARCHCLI:'Search',SAVEDEMO:'Save resource',PACKAGE:'Packages',RSDEMO:'Resources'};
 const action={EDITOR:'BROWSE',NOTE:'EDIT',PICKER:'SELECT',RSDEMO:'BROWSE'};
 function filter(){
   const term=id('findModule').value.trim().toLowerCase(),list=id('catalog');
   list.replaceChildren();
   for(const m of [...CePrBundledModules].sort((a,b)=>(a.name==='HELLO'?-1:b.name==='HELLO'?1:0))){
     const label=names[m.name]||m.label;
     if(![m.name,m.label,label,m.category].join(' ').toLowerCase().includes(term))continue;
     const b=document.createElement('button'),code=document.createElement('small');
     code.textContent=m.name;b.append(label,code);
     b.onclick=()=>{drawer.close();launch(m.name+' '+(action[m.name]||'RUN'))};
     list.append(b);
   }
   if(!list.childElementCount)list.textContent='No modules found.';
 }
 id('findModule').oninput=filter;
 id('quickSend').onclick=()=>perform(async()=>{await sendCommandLine(id('quickText').value);id('quickText').value=''});
 id('quickText').onkeydown=e=>{if(e.key==='Enter'){e.preventDefault();id('quickSend').click()}};
 if(/^https?:$/.test(location.protocol)&&/\/(index\.html)?$/.test(location.pathname)){
   const link=document.createElement('link');link.rel='manifest';link.href='./manifest.webmanifest';document.head.append(link);
   const report=s=>{text('webInstall',s);id('webInstall').hidden=false};
   if('serviceWorker' in navigator)navigator.serviceWorker.register('./sw.js').then(()=>navigator.serviceWorker.ready).then(()=>report('Available offline.')).catch(()=>report('Offline caching is unavailable.'));
   window.addEventListener('beforeinstallprompt',e=>{e.preventDefault();id('install').hidden=false;id('install').onclick=async()=>{await e.prompt();id('install').hidden=true}});
 }
 function storeNote(){
   text('pvStore',PV.temporary?'Memory only · Export a backup before closing':'Local archive');
   id('pvLight').style.background=PV.temporary?'#ffd080':'#66eed4';
 }
 storeNote();
 if(PV.temporary){
   id('requestStorage').hidden=true;
   text('storageStatus','Temporary storage. Export a backup before closing.');
 }else{
   const s=document.createElement('script');
   s.textContent={{STORAGE}};
   document.body.append(s);
 }
 const setBusy=v=>{
   busy=v;
   for(const k of ['pvStart','pvArchive','pvConnection'])id(k).disabled=v;
   for(const b of document.querySelectorAll('[data-cmd]'))b.disabled=v;
   id('pvProgress').hidden=!v;controls();
 };
 function standby(){
   started=false;attach(false);selectField(false);
   id('pvWelcome').hidden=false;id('pvRunning').hidden=true;id('pvSplash').hidden=false;
   text('pvState','READY');text('pvInfo','');
   id('runningBar').hidden=id('fullView').hidden=true;
   id('pvGrid').classList.remove('live');devSlot();controls();
 }
 const waitFor=async(f,ms)=>{const end=Date.now()+ms;while(!f()){if(Date.now()>end)throw Error('The terminal did not respond. Choose End session in Tools to restart.');await sleep(75)}};
 function atPrompt(){const t=screenText();return active()&&sessionOwner==='shell'&&!t.includes('RESOURCESELECT  /  SEARCH QUERY')&&!t.includes('RESOURCESELECT  /  OPEN BY ID')&&!/^CePrUgna EDITOR|^  CePrUgna  \/  (?:FILES|RESOURCE SAVE|SAVE AS NEW RESOURCE)/m.test(t)&&t.trimEnd().split('\n').at(-1).trim()==='>'}
 async function startDemo(cmd){
   if(busy)return;
   setBusy(true);message('');
   try{
    if(!(await fileVolume.list()).length){
    let sourceId;
    for(let i=1;i<=15;i++){
     const code=i===14,name=i>=14?'Notes':('Card '+String(i).padStart(2,'0'));
     const topic=code?'CePr':(i%2?'Rome':'Geography');
     const desc=code?'Sample program':(i===15?'A walk through Rome':'Sample document '+i);
     const data=code?'MODULE CIAO\nFORMAT CPM6\nVERSION 0 1 0\nCOMMAND RUN RUN\nDEFINE RUN\n    LINE "Hello"\n    RETURN\nEND\n':desc+' - '+topic;
     const row=await fileVolume.create({name,data:new Blob([data]),metadata:{'content.type':code?'text/x-cepr':'text/plain','content.charset':'utf-8','resource.description':desc,'content.created':'2026-12-01','content.modified':'2026-12-20','resource.kind':'document'}});
     await fileVolume.addSubject(row.id,topic);
     if(i===1){
       const revision=await fileVolume.publishDerived({parentId:row.id,type:'revision_of',name,data:new Blob(['Second version of Card 01']),metadata:{'resource.description':'Second version','content.modified':'2026-12-23'}});
       await fileVolume.addSubject(revision.id,topic);
     }
     if(i===14)sourceId=row.id;
     if(i===15){
       for(const t of ['art','downtown','routes','maps','history','travel','architecture','theater','music','museums','walks','transport','squares','fountains','parks','gardens','bridges','photos'])await fileVolume.addSubject(row.id,t);
       await fileVolume.addRelation(row.id,'references',sourceId);
       await fileVolume.addRelation(sourceId,'describes',row.id);
       await fileVolume.setMetadata(row.id,'tour.stops',12);
     }
    }
    }
   }catch(e){message(e.message||String(e));return}
   finally{setBusy(false)}
   await launch(cmd);
 }
 id('helloDemo').onclick=()=>{drawer.close();launch('HELLO RUN')};
 id('pvStart').onclick=()=>launch('');
 id('pvSeedAgain').onclick=id('pvSearch').onclick=()=>{drawer.close();startDemo('EDITOR BROWSE')};
 async function launch(cmd){
   const mod=cmd.split(' ')[0];
   if(busy||typing||devShellGate||autoLoadGate.pending||uploadBusy)return;
   if(started&&!atPrompt())return;
   if(hardware()&&(!serial?.ready()||!linkInputReady())){show('connection');return}
   app=mod;entry=cmd;emptyEditor=false;
   text('pvInfo',cmd?'Opening '+cmd+'…':'Starting terminal…');
   last='';setBusy(true);message('');
   id('pvWelcome').hidden=false;id('pvRunning').hidden=true;
   const progress=id('pvProgress');progress.value=2;
   let ticker;
   try{
     if(!serial?.ready()){
       text('pvInfo','Starting the processor and operating system…');
       id('terminalProfile').dispatchEvent(new Event('change'));
       await id('guidedStart').onclick();
       if(!linkInputReady())throw Error(id('guidedStatus').textContent);
     }
     if(sessionOwner!=='shell'||!linkInputReady())throw Error('Return to the shell or choose End session in Tools.');
     if(!active())modules.clear();loaded=serial;
     if(mod&&!modules.has(mod)){
       await waitFor(()=>screenText().trimEnd().split('\n').at(-1).trim()==='>',5000);
       id('bundledModule').value=mod;
       id('bundledModule').dispatchEvent(new Event('change'));
       text('pvInfo','Loading '+mod+'…');progress.value=10;
       ticker=setInterval(()=>{
         const m=/DATA (\d+)\/(\d+)/.exec(id('transfer').textContent);
         if(m)progress.value=10+80*Number(m[1])/Number(m[2]);
       },125);
       await id('loadBundledModule').onclick();
       if(!id('bundledStatus').textContent.startsWith('LOADED '+mod+' '))throw Error(id('bundledStatus').textContent);
       clearInterval(ticker);loaded=serial;modules.add(mod);
     }
     progress.value=95;
     await waitFor(atPrompt,4500);
     chooseView('terminal');
     if(cmd)await sendText(cmd+'\n');
     if(['EDITOR','DEV','FILES'].includes(mod))await waitFor(()=>/Navigation ready|No matches    R Search|OPEN BY ID|F2 Save|Choice:|FILES: requires|terminal unavailable|Resource selection failed/.test(screenText()),20000);
     else if(cmd)await sleep(180);
     started=true;view='';last='';
     id('pvWelcome').hidden=true;id('pvRunning').hidden=false;id('pvSplash').hidden=true;
     id('runningBar').hidden=id('fullView').hidden=false;
     text('pvInfo','');id('pvGrid').classList.add('live');
     attach(true);window.dispatchEvent(new Event('resize'));focusKeyboard();window.scrollTo(0,0);
   }catch(e){standby();message(e.message||String(e))}
   finally{clearInterval(ticker);setBusy(false);refresh()}
 };
 const shellField=id('pvShell');
 async function sendCommandLine(t){
   const send=()=>sendText(t+'\n');
   const name=/^UNLOAD +([A-Z_][A-Z_0-9]{0,30})$/.exec(t.trim().toUpperCase())?.[1];
   if(!name||!modules.has(name)||!atPrompt())return send();
   // Only a confirmed manual UNLOAD invalidates the launcher's resident module list.
   const reply=await devShellReply(send);
   if(reply.includes('UNLOADED '+name))modules.delete(name);
 }
 async function submitCommand(t){
   if(!atPrompt()||uploadBusy||autoLoadGate.pending||devShellGate)throw Error('Wait for the shell prompt.');
   if(!t||/[\x00-\x1f\x7f]/.test(t)||new TextEncoder().encode(t).length>79)throw Error('Enter a command between 1 and 79 bytes long.');
   app=t.split(' ')[0].toUpperCase();entry=t.toUpperCase();await sendCommandLine(t);shellField.value='';
 }
 id('pvExecute').onclick=()=>perform(()=>submitCommand(shellField.value.trim()));
 let shownResult=null;
 function displayResult(lines,job){
   shownResult=job;
   const conflict=!!job?.parsed,run=job?.commands?.includes(job.name+' RUN');
   id('devResident').hidden=!conflict&&!run;
   id('devKeep').hidden=id('devReplace').hidden=!conflict;
   id('devRun').hidden=!run;
   if(run)text('devRun','Run '+job.name);
   if(!job){text('pvResult',shellResult(lines));return}
   if(conflict){
     text('pvResult','#'+job.id+' was not loaded. '+job.name+' is already resident. Keep it to see its commands, or UNLOAD '+job.name+' and retry #'+job.id+'.');
     text('devReplace','Replace with #'+job.id);
   }else{
     text('pvResult',(job.id?'Loaded #'+job.id:'Resident')+' · '+job.name+' · '+(job.commands.join(' / ')||'Use HELP for commands.'));
   }
 }
 function residentAction(action){
   return perform(async()=>{
     const job=shownResult;
     if(!job||job!==devResult||job.epoch!==wireEpoch||!atPrompt()||devShellGate||uploadBusy||autoLoadGate.pending)throw Error('Wait for the current Shell result.');
     if(action==='run'&&job.commands?.includes(job.name+' RUN'))return submitCommand(job.name+' RUN');
     if(!job.parsed)return;
     if(action==='keep')return useResident(job);
     if(action!=='replace'||!confirm('UNLOAD '+job.name+' and load archive #'+job.id+'? Unsaved module state will be lost. If loading fails, the old module will no longer be resident.'))return;
     try{await replaceResident(job)}
     catch(e){
       if(devResult!==job)modules.delete(job.name);
       throw e;
     }
   });
 }
 id('devKeep').onclick=()=>residentAction('keep');
 id('devReplace').onclick=()=>residentAction('replace');
 id('devRun').onclick=()=>residentAction('run');
 shellField.onkeydown=e=>{if(e.key==='Enter'){e.preventDefault();id('pvExecute').click()}};
 // Only describe the highlighted module. RESOURCESELECT and BUILD authorize the ID.
 async function moduleHint(screen,resource){
   try{
     const [type,source]=await Promise.all(['content.type','build.source_id'].map(k=>fileVolume.getMetadata(resource,k)));
     if(screen!==last||!/^application\/x-cepr-cpm[56]$/.test(type))return;
     const origin=/^[1-9]\d*$/.test(source)?' from source #'+source:'';
     text('riTitle','Archived modules');
     text('pvHint','CPM'+type.slice(-1)+' #'+resource+origin+'. Enter loads this module and returns to the Shell. I shows details. Esc cancels.');
   }catch{/* The shared selector handles missing resources. */}
 }
 function shellResult(lines){
   const command=lines.findLastIndex(l=>l.startsWith('> ')&&l.trim()!=='>');
   if(command>=0&&/^> LOAD \d+ /.test(lines[command])){
     const reply=lines.slice(command+1);
     const error=reply.find(l=>l.startsWith('ERR '));
     if(error||reply.includes('NOT LOADED')){
       const name=error?.match(/^ERR NAME EXISTS: (\w+)$/)?.[1];
       if(name)return name+' is already loaded. The resident copy is unchanged. To replace it, enter UNLOAD '+name+' and load again.';
       return error||'Module not loaded.';
     }
     const loaded=reply.find(l=>l.startsWith('LOADED '));
     if(loaded){
       const commands=reply.filter(l=>l.startsWith('+ ')).map(l=>l.slice(2));
       return loaded+(commands.length?' · '+commands.join(' / '):'');
     }
   }
   return lines.slice(command+1).filter(l=>/^(?:EDITOR: |DEV: |FILES: |EDITOR ERROR)/.test(l)).at(-1)||'Choose an application.';
 }
 // The native menu supplies the available products and their numeric shortcuts.
 function showDevChoices(lines,mode){
   const choices=new Map();
   for(const line of lines.slice(5,15)){
     const row=line.match(/^  [ >] ([1-6]) (\w+) - /);
     if(row)choices.set(row[1],row[2]);
   }
   const current=lines[3].trim().split(/\s+/)[mode?0:2];
   for(const b of id('devPick').children){
     const key=b.dataset.action,label=choices.get(key);
     b.hidden=!label;
     b.setAttribute('aria-pressed',String(label===current));
     if(label)b.textContent=key+' · '+label;
   }
 }
 function showLinks(lines){
   const rows=lines.slice(5,14),buttons=id('devLinks').children;
   for(const button of buttons){
     const key=button.dataset.action.toUpperCase();
     const row=rows.find(line=>line[4]===key);
     button.hidden=!row;
     if(row&&/^[1-6]$/.test(key)){
       const ref=row.match(/#([1-9]\d*)\s*$/);
       button.hidden=!ref;
       if(ref)button.textContent=key+' · Unlink #'+ref[1];
     }
   }
 }
 // Only documents accept line breaks. Keep the existing single-line input for forms.
 const lineField=id('pvText'),draft=id('editorField').content.firstElementChild;
 let field=lineField,discardPending=false;
 function draftStatus(warn=false){
   discardPending=warn;
   text('draftStatus',!draft.value?'':warn?
     'Press Esc again to discard the pending text. Insert keeps it. F2 saves it.':
     'Pending text. Insert adds it to the document. F2 inserts and saves.');
 }
 draft.addEventListener('input',()=>draftStatus());
 function selectField(edit){
   const next=edit?draft:lineField;
   if(field===next)return;
   field.replaceWith(next);
   field=next;
   lineField.value=draft.value='';
   draftStatus();
 }
 function refresh(){
   if(!started||busy||!compact())return;
   if(!active()){standby();if(hardware()&&!serial?.ready())message('Board disconnected. Open Connection to reconnect.');return}
   const scr=screenText();
   if(last===scr&&view!==''&&shownResult===devResult)return;
   last=scr;
   const lines=scr.split('\n'),first=(lines[0]||'').trim(),second=(lines[1]||'').trim();
   const isDoc=first.startsWith('CePrUgna EDITOR'),list=!isDoc&&second.startsWith('RESOURCESELECT  /  Page'),menu=!isDoc&&second.endsWith('RESOURCESELECT search setup'),
     byId=!isDoc&&second.endsWith('RESOURCESELECT  /  OPEN BY ID'),query=byId||!isDoc&&second.endsWith('RESOURCESELECT  /  SEARCH QUERY'),card=first.startsWith('RESOURCEINFO  /  RESOURCE'),
     relations=first.startsWith('RESOURCEINFO  /  RELATIONS'),props=first.endsWith('/  PROPERTIES'),
     detail=first.startsWith('RESOURCEINFO  /  ')&&!card,prompt=atPrompt();
   const dev=!isDoc&&second.startsWith('CePrUgna  /  DEV '),manage=card&&app==='FILES'&&!first.includes('Read only'),browse=list&&app==='FILES',hasRows=list&&/^  > +[0-9]/m.test(scr);
   const edit=isDoc,form=!edit&&/^CePrUgna  \/  FILES  \/  /.test(second),
     save=!edit&&/^CePrUgna  \/  (RESOURCE SAVE|SAVE AS NEW RESOURCE)$/.test(second),
     confirm=!edit&&!form&&!save&&!list&&!card&&!detail&&/^\s*\[\?\]  CONFIRM\s*$/m.test(scr),
     input=query||form||edit||save,foot=scr.trimEnd().split('\n').at(-1)||'';
   const label=save?(lines[13]?.startsWith('  >')?'Name':lines[9]?.startsWith('  >')?'Subjects':'Description'):form?(lines[8]?.trim().startsWith('>')?lines[7]?.trim():lines[4]?.trim()):query?(lines[11]?.trim().startsWith('>')?'Metadata value':lines[4]?.trim()):'Text';
   view=prompt?'Shell':dev?'Development':byId?'Open by ID':list?'Resources':menu?'Search criteria':query?'Search':card?'Resource details':props?'Properties':relations?'Relations':edit?'Editor':save?'Save resource':form?({'Rename':'Rename','New text resource':'New resource','Add subject':'New subject','Set metadata':'Metadata','Add outgoing relation':'Outgoing relation','Add incoming relation':'Incoming relation'}[second.split('  /  ').at(-1)]||'Edit'):confirm?'Confirm':first.endsWith('METADATA')?'Metadata':first.endsWith('SUBJECTS')?'Subjects':'Details';
   selectField(edit);
   if(!input)field.value='';
   text('pvState',prompt?'SHELL':edit?'EDITOR':app||'SHELL');
   text('pvMode',prompt?'CePrUgna':edit?'EDITOR':app||'SHELL');
   const setup=dev&&/^  [ >] P Select project /.test(lines[5]);
   const mode=dev&&lines[15]?.includes('Choose build mode:');
   const output=dev&&lines[15]?.includes('Save in archive:');
   const links=dev&&lines[15]?.includes('Linked libraries:');
   const picking=mode||output;
   id('devLinks').hidden=!links;
   if(links)showLinks(lines);
   id('devResume').hidden=!dev||!lines[16]?.includes('F4 Resume  Source ');
   id('devOps').hidden=!dev||setup||picking||links;
   id('devSetup').hidden=!setup;
   id('devPick').hidden=!picking;
   if(picking)showDevChoices(lines,mode);
   text('riTitle',links?'Unlink a library':mode?'Build mode':output?'Save in archive':setup?'Project options':view);
   id('pvKeys').hidden=prompt;
   id('pvCommands').hidden=!prompt;
   controls();devSlot();
   const other=!prompt&&!['DEV','FILES','EDITOR'].includes(app);
   id('otherKeys').hidden=!other;
   if(other){
     id('pvKeys').hidden=id('rsInput').hidden=true;
     text('moduleTitle',names[app]||app||'Terminal');
     text('pvHint','Follow the instructions in the terminal.');return;
   }
   if(list)emptyEditor=entry==='EDITOR BROWSE'&&!hasRows&&scr.includes('Filter    All');
   id('pvSeedAgain').hidden=!prompt||!emptyEditor;
   if(prompt)displayResult(lines,devResult?.epoch===wireEpoch?devResult:null);
   else shownResult=null;
   if(dev&&!setup&&!picking&&!links){
     const current=scr.match(/^[ ]*L Load #(\d+) from source #/m);
     text('devLoad',current?'L · Load #'+current[1]:'L · Choose module');
   }
   id('rsInput').hidden=!input;
   if(input)text('pvLabel',label||'Text');
   const writable=app==='FILES'&&detail&&!props&&foot.includes('A ');
   id('fileOps').hidden=!(manage||writable||confirm||form||save||edit);
   id('fEdit').hidden=!(manage&&foot.includes('E Editor'));
   id('fRename').hidden=!manage;
   id('fAdd').hidden=!writable;
   text('fAdd',foot.includes('A Set')?'A · Set':'A · Add');
   id('fRemove').hidden=!(manage||writable&&/^  > /m.test(scr));
   text('fRemove',card?'D · Delete resource':relations?'D · Remove link':'D · Remove entry');
   id('fLeft').hidden=id('fRight').hidden=!confirm;
   text('fRight','Select '+(scr.includes(' Delete ')?'Delete':'Remove')+' →');
   id('fAs').hidden=!edit;
   id('fSave').hidden=!(edit||save||form);
   text('fSave',form?'F2 · Confirm':'F2 · Save');
   const pg=lines[17]||'';
   id('riPrev').hidden=!(list&&pg.includes('PgUp')||detail&&!props&&!/  Page 1(?: |$)/.test(lines[2]||''));
   id('riNext').hidden=!(list&&pg.includes('PgDn')||detail&&!props&&lines[2]?.includes('More >'));
   id('riHome').hidden=id('riEnd').hidden=!(dev||list||menu||card||detail||input);
   id('riDir').hidden=!(relations||confirm||save||form||query&&scr.includes('Metadata key'));
   text('riDir',relations?'Tab · Direction':confirm?'Tab · Choose':'Tab · Next field');
   id('riInfo').hidden=!hasRows;
   id('riActions').hidden=!list;
   id('rsNew').hidden=!browse;
   id('rsID').hidden=!hasRows;
   text('pvHint',prompt?'':links?'Unlink one library by ID. The file stays in the archive. Esc cancels.':picking?'Tap a choice or type its number and press Enter. Esc keeps the current setting.':setup?'Tab lists linked libraries. U undoes the last link. X resets options and clears resume. Esc returns to DEV.':dev?'Tap once, or type a letter and press Enter. Tab lists all sources. A opens saved modules.':byId?'Enter a positive numeric ID and press Enter. Esc cancels.':list?(browse?'Enter or I opens details. N creates a document. Esc closes FILES.':!hasRows?'No results. R changes the search. Esc goes back.':app==='DEV'?'Enter confirms the DEV action on this resource. I opens details. Esc cancels.':'Enter opens the document. I shows details. Esc closes the list.'):menu?'Use the arrow keys to choose a search field and press Enter.':query?'Type and press Enter. Leave the field blank to see all names.':card?'Use ↑ and ↓ to choose a section and press Enter. Esc returns to the list.':detail?'Enter shows details. Esc returns to the resource.':edit?(scr.includes('UNSAVED - Press ESC')?'Press Esc again to discard your changes.':'F2 saves. Esc returns '+(app==='FILES'?'to the resource.':entry==='EDITOR BROWSE'?'to the list.':entry==='DEV RUN'?'to the DEV menu.':'to the shell.')):save||form?'Insert adds the text. Enter continues or confirms. Esc cancels.':confirm?'Choose with Tab or ← →. Enter confirms the highlighted option. Esc cancels.':'Press Enter or Esc to go back.');
   if(list&&app==='DEV'){
     const selected=scr.match(/^  > +(\d+) +/m);
     if(selected)moduleHint(scr,Number(selected[1]));
   }
 }
 async function perform(fn){
   if(typing||busy)return;
   typing=true;message('');
   const keys=id('pvKeys').querySelectorAll('button');
   for(const button of keys)button.disabled=true;
   try{
     if(!active())throw Error('Session unavailable.');
     await fn();await sleep(105);refresh();
   }catch(e){message(e.message||String(e))}
   finally{typing=false;for(const button of keys)button.disabled=false}
 }
 async function transfer(k){
   if(!id('rsInput').hidden){
     const input=field,t=input.value,edit=input===draft;
     if(k===41){
       if(edit&&t&&!discardPending){draftStatus(true);return}
       input.value='';
       draftStatus();
       await sendKeyTap(k);
       return;
     }
     if(k===42&&t){
       input.value=Array.from(t).slice(0,-1).join('');
       if(edit)draftStatus();
       return;
     }
     if(t){
       const size=encoder.encode(t).length;
       if(edit){
         draftStatus();
         if(/[\u0000-\u0008\u000B-\u001F\u007F-\u009F]/.test(t))throw Error('Remove unsupported control characters before inserting.');
         // Bound each paste before queuing any of its UTF-8 frames.
         if(size>64*1024)throw Error('Insert up to 64 KiB at a time. Your text is still in the field.');
       }else if(/[\u0000-\u001F\u007F]/.test(t)||size>160)throw Error('Enter a single line of up to 160 bytes.');
       // Textarea values use LF. sendText splits UTF-8 only between complete characters.
       input.readOnly=true;
       try{await sendText(t)}finally{input.readOnly=false}
       if(t===input.value)input.value='';
       if(edit)draftStatus();
     }
   }
   if(k)await sendKeyTap(k);
 }
 id('rsSend').onclick=()=>perform(()=>transfer(0));
 // With a pending draft, the terminal and the touch controls must use the same exit/save path.
 window.addEventListener('keydown',e=>{
   if(e.isComposing||drawer.open||!started||!compact())return;
   const pending=field===draft&&draft.value.length>0;
   if(e.target!==field&&!(pending&&(e.target===keySink||id('pvKeys').contains(e.target))))return;
   let k=0;
   if(e.key==='Escape'||(pending&&e.key==='F9'))k=41;
   else if(e.key==='Enter'&&e.target===field)k=40;
   else if(field===draft&&(e.key==='F2'||(e.ctrlKey&&e.code==='KeyS')))k=59;
   else if(field===draft&&e.key==='F3')k=60;
   if(!k)return;
   e.preventDefault();e.stopPropagation();
   if(e.repeat)return;
   if(e.target===keySink)releaseKeyboard();
   perform(()=>transfer(k));
 },true);
 for(const b of document.querySelectorAll('[data-k]'))b.onclick=()=>perform(()=>transfer(Number(b.dataset.k)));
 for(const b of document.querySelectorAll('[data-action]')){
   // ACTIONMENU accepts the shortcut plus LF as one event. Never send a
   // separate Enter that could reach the next screen or the editor.
   const shortcut=b.dataset.action+(b.closest('#devOps,#devSetup,#devPick,#devLinks')?'\n':'');
   b.onclick=()=>perform(()=>sendText(shortcut));
 }
 for(const b of document.querySelectorAll('[data-cmd]'))b.onclick=()=>launch(b.dataset.cmd);
 setInterval(refresh,180);
 standby();setBusy(false);
}
