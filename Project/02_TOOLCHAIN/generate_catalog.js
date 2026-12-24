#!/usr/bin/env node
'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto');
const root=path.resolve(__dirname,'..'),core=require('./editor_core.js');
const read=p=>fs.readFileSync(path.join(root,p),'utf8');
const library=core.compile(read('06_EXAMPLES/LIBRARY/DOUBLE.project'),read('06_EXAMPLES/LIBRARY/DOUBLE.cepr'));
fs.writeFileSync(path.join(root,'06_EXAMPLES/LIBRARY/DOUBLELIB.cpl.json'),library.libraryJSON);
const vectorBase='09_LIBRARIES/VECTOR_v0.1.0_RC1/VECTOR';
const vector=core.compile(read(vectorBase+'.project'),read(vectorBase+'.cepr'));
fs.writeFileSync(path.join(root,vectorBase+'.cpl.json'),vector.libraryJSON);
fs.writeFileSync(path.join(root,vectorBase+'.asm'),vector.assembly);
fs.writeFileSync(path.join(root,vectorBase+'.sdk-project'),vector.sdkProject);
const rasterBase='09_LIBRARIES/RASTER_v0.1.0_RC1/RASTER';
const raster=core.compile(read(rasterBase+'.project'),read(rasterBase+'.cepr'));
fs.writeFileSync(path.join(root,rasterBase+'.cpl.json'),raster.libraryJSON);
fs.writeFileSync(path.join(root,rasterBase+'.asm'),raster.assembly);
fs.writeFileSync(path.join(root,rasterBase+'.sdk-project'),raster.sdkProject);
const terminalBase='09_LIBRARIES/TERMINAL_v0.1.0_RC1/TERMINAL';
const terminal=core.compile(read(terminalBase+'.project'),read(terminalBase+'.cepr'));
fs.writeFileSync(path.join(root,terminalBase+'.cpl.json'),terminal.libraryJSON);
fs.writeFileSync(path.join(root,terminalBase+'.asm'),terminal.assembly);
fs.writeFileSync(path.join(root,terminalBase+'.sdk-project'),terminal.sdkProject);
const inputBase='09_LIBRARIES/INPUT_v0.1.0_RC1/INPUT';
const input=core.compile(read(inputBase+'.project'),read(inputBase+'.cepr'));
fs.writeFileSync(path.join(root,inputBase+'.cpl.json'),input.libraryJSON);
fs.writeFileSync(path.join(root,inputBase+'.asm'),input.assembly);
fs.writeFileSync(path.join(root,inputBase+'.sdk-project'),input.sdkProject);
const dataBase='09_LIBRARIES/DATATX_v0.1.0_RC1/DATATX';
const data=core.compile(read(dataBase+'.project'),read(dataBase+'.cepr'));
fs.writeFileSync(path.join(root,dataBase+'.cpl.json'),data.libraryJSON);
fs.writeFileSync(path.join(root,dataBase+'.asm'),data.assembly);
fs.writeFileSync(path.join(root,dataBase+'.sdk-project'),data.sdkProject);
const soundBase='09_LIBRARIES/SOUND_v0.1.0_RC1/SOUND';
const sound=core.compile(read(soundBase+'.project'),read(soundBase+'.cepr'));
fs.writeFileSync(path.join(root,soundBase+'.cpl.json'),sound.libraryJSON);
fs.writeFileSync(path.join(root,soundBase+'.asm'),sound.assembly);
fs.writeFileSync(path.join(root,soundBase+'.sdk-project'),sound.sdkProject);
const synthBase='09_LIBRARIES/SYNTH_v0.1.0_RC1/SYNTH';
const synth=core.compile(read(synthBase+'.project'),read(synthBase+'.cepr'));
fs.writeFileSync(path.join(root,synthBase+'.cpl.json'),synth.libraryJSON);
fs.writeFileSync(path.join(root,synthBase+'.asm'),synth.assembly);
fs.writeFileSync(path.join(root,synthBase+'.sdk-project'),synth.sdkProject);
const pcmBase='09_LIBRARIES/PCM_v0.1.0_RC1/PCM';
const pcm=core.compile(read(pcmBase+'.project'),read(pcmBase+'.cepr'));
fs.writeFileSync(path.join(root,pcmBase+'.cpl.json'),pcm.libraryJSON);
fs.writeFileSync(path.join(root,pcmBase+'.asm'),pcm.assembly);
fs.writeFileSync(path.join(root,pcmBase+'.sdk-project'),pcm.sdkProject);
const examples=[],expected=[];
const notes={
  PCM:'LIBRARY · PCM U8 mono su AUDIO 7: configurazione, crediti e invio campioni, senza ricezione nascosta. Esporta PCM.cpl.json.',
  PCMDEMO:'PCM · Client 0.6.3 STABLE incluso; prebuffer 480 ms. Premi ABILITA AUDIO nel client e usa PCMDEMO RUN in LINKTERM: tre toni campionati, attesa di fine e stesso prompt. Esc interrompe.',
  SYNTH:'LIBRARY · SYNTH su AUDIO 7: ADSR, stereo, note, bend e stato osservato; nessuna ricezione nascosta. Esporta SYNTH.cpl.json.',
  SYNTHDEMO:'SYNTH · Premi ABILITA AUDIO nel client, poi SYNTHDEMO RUN in LINKTERM: accordo stereo, bend, rilascio e rumore. HOLD: seno 440 Hz, velocity 224; Esc termina.',
  SOUND:'LIBRARY · Oscillatori SOUND su AUDIO 7: capacità, PLAY/STOP e stato osservato. Nessuna ricezione nascosta. Esporta SOUND.cpl.json.',
  SOUNDDEMO:'SOUND · Libreria già inclusa. Premi ABILITA AUDIO nel client, poi SOUNDDEMO RUN in LINKTERM: quattro toni e stesso prompt. SOUNDDEMO HOLD usa volume 192 e suona fino a Esc.',
  DATATX:'LIBRARY · Trasmissione DATA Tang → browser, CRC32 e ripresa da offset; il programma conserva un solo EVENT AWAIT. Esporta DATATX.cpl.json.',
  DATADEMO:'DATA · Libreria DATATX già inclusa. DATADEMO RUN in LINKTERM invia 1024 byte; premi Scarica DATA nel client. Esc annulla; il prompt torna nella stessa sessione.',
  INPUT:'LIBRARY · Tastiera, testo UTF-8, puntatore e gamepad: interpreta gli eventi ricevuti dal programma e mantiene lo stato. Esporta INPUT.cpl.json.',
  INPUTDEMO:'INPUT · Librerie INPUT e VECTOR già incluse. INPUTDEMO RUN in LINKTERM: muovi la linea con frecce, mouse o gamepad; spazio/pulsante primario cambia colore. Esc termina; View → TERMINAL mostra il prompt.',
  TERMINAL:'LIBRARY · API TERMINAL 0.1.0: capabilities, cursore, colori, UTF-8, caratteri nativi e glifi tramite l’OS. Esporta TERMINAL.cpl.json.',
  TERMDEMO:'TERMINAL · Libreria già inclusa. Carica il PASTE e usa TERMDEMO RUN da LINKTERM, vista TERMINAL. Cancella lo schermo, riproduce TERMLAB e torna al prompt nella stessa sessione.',
  HELLO:'CONSOLE · Mostra un saluto e tre numeri. Esegui HELLO RUN nel client.',
  HELLOEP:'ENDPOINT · Scrive Ciao! su TERMINAL. Richiede LINKTERM; nessun cambio di sessione.',
  DOUBLE:'LIBRARY · Esporta DOUBLELIB.cpl.json, poi importala in un progetto con USE DOUBLELIB 1.',
  USEDOUBLE:'USE · Importa la libreria di esempio e stampa 42. La libreria è già caricata da questo esempio.',
  RASTER:'LIBRARY · API RASTER 0.1.0: capabilities, pixel, span, liste e BLIT tramite l’OS. Esporta RASTER.cpl.json.',
  RASDEMO:'RASTER · Libreria già inclusa. Carica il PASTE, esegui RASDEMO RUN da LINKTERM e scegli View → RASTER. Stessa immagine di RASTERLAB.',
  VECTOR:'LIBRARY · API VECTOR 0.1.0: colori RGB, coordinate U16 e scene tramite l’OS. Esporta VECTOR.cpl.json.',
  VECDEMO:'VECTOR · Libreria già inclusa. Carica il PASTE, esegui VECDEMO RUN da LINKTERM e scegli View → VECTOR. Stessa scena di VECTORLAB.',
};
const entries=[];
for(const folder of ['START','LIBRARY','LABS','STREAM','VECTOR','RASTER','TERMINAL','INPUT','DATA','SOUND','SYNTH','PCM']){
  const dir=folder==='LABS'?'03_OS/CURRENT_EVENTS/07_MANAGED_MODULES':'06_EXAMPLES/'+folder;
  for(const file of fs.readdirSync(path.join(root,dir)).filter(n=>n.endsWith('.cepr')).sort())
    entries.push({folder,stem:file.slice(0,-5),base:dir+'/'+file.slice(0,-5)});
}
entries.push({folder:'LIBRARY',stem:'VECTOR',base:vectorBase});
entries.push({folder:'LIBRARY',stem:'RASTER',base:rasterBase});
entries.push({folder:'LIBRARY',stem:'TERMINAL',base:terminalBase});
entries.push({folder:'LIBRARY',stem:'INPUT',base:inputBase});
entries.push({folder:'LIBRARY',stem:'DATATX',base:dataBase});
entries.push({folder:'LIBRARY',stem:'SOUND',base:soundBase});
entries.push({folder:'LIBRARY',stem:'SYNTH',base:synthBase});
entries.push({folder:'LIBRARY',stem:'PCM',base:pcmBase});
for(const {folder,stem,base} of entries){
    const source=read(base+'.cepr'),project=read(base+'.project'),libraries=stem==='USEDOUBLE'?[library.library]:stem==='VECDEMO'?[vector.library]:stem==='RASDEMO'?[raster.library]:stem==='TERMDEMO'?[terminal.library]:stem==='INPUTDEMO'?[input.library,vector.library]:stem==='DATADEMO'?[data.library]:stem==='SOUNDDEMO'?[sound.library]:stem==='SYNTHDEMO'?[synth.library]:stem==='PCMDEMO'?[pcm.library]:[];
    const result=core.compile(project,source,libraries);
    const moduleName=result.name;
    let note=notes[stem]||'LAB originale della Complete 1.9.0. Carica il PASTE nel client e usa '+moduleName+' RUN.';
    if(['AUDIOLAB','SOUNDLAB','SYNTHLAB'].includes(moduleName))note+=' Prima del RUN, premi ABILITA AUDIO nel client.';
    if(['POINTERLAB','GAMEPADLAB'].includes(moduleName))note+=' Esc termina il LAB; View → TERMINAL mostra il prompt.';
    if(folder==='STREAM')note='Diagnostico RAW: invia sette byte e attende quattro byte. Dopo RUN scrivi abc nel campo RAW del client e premi SEND; al ritorno riprende LINKTERM.';
    examples.push({id:stem,label:moduleName+(folder==='LABS'?' · LAB':folder==='LIBRARY'?' · libreria':''),group:folder,project,source,libraries,note,sourcePath:base+'.cepr',projectPath:base+'.project'});
    expected.push({id:stem,kind:result.kind,name:result.name,bytes:result.bytes?.length,
      sha256:crypto.createHash('sha256').update(result.bytes||result.libraryJSON).digest('hex'),abi:result.abi});
    if(['VECDEMO','RASDEMO','TERMDEMO','INPUTDEMO','DATADEMO','SOUNDDEMO','SYNTHDEMO','PCMDEMO'].includes(stem)){
      const ready=path.join(root,'09_LIBRARIES/'+({VECDEMO:'VECTOR',RASDEMO:'RASTER',TERMDEMO:'TERMINAL',INPUTDEMO:'INPUT',DATADEMO:'DATATX',SOUNDDEMO:'SOUND',SYNTHDEMO:'SYNTH',PCMDEMO:'PCM'}[stem])+'_v0.1.0_RC1/READY');fs.mkdirSync(ready,{recursive:true});
      fs.writeFileSync(path.join(ready,stem+'.bin'),Buffer.from(result.bytes));
      fs.writeFileSync(path.join(ready,stem+'_PASTE.txt'),result.paste);
      fs.writeFileSync(path.join(ready,stem+'.asm'),result.assembly);
      fs.writeFileSync(path.join(ready,stem+'.sdk-project'),result.sdkProject);
      fs.writeFileSync(path.join(ready,stem+'.cepr-workspace.json'),JSON.stringify({format:'CeprWorkspace',version:1,project,source,libraries,toolchain:core.versions},null,2)+'\n');
    }
}
// Data is generated from the files above, never fetched: opening file:// works offline.
fs.writeFileSync(path.join(__dirname,'examples_catalog.js'),'globalThis.CEPR_EXAMPLES = '+JSON.stringify(examples,null,2)+';\n');
fs.writeFileSync(path.join(root,'06_EXAMPLES/EXPECTED_BUILDS.json'),JSON.stringify(expected,null,2)+'\n');
fs.writeFileSync(path.join(root,'11_GUIDE/OPERATIONS.json'),JSON.stringify(core.operations,null,2)+'\n');
console.log('Generated '+examples.length+' compilable examples and the compiler operation index.');
