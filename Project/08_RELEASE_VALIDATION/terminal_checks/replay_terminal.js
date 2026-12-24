#!/usr/bin/env node
'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert'),crypto=require('crypto');
const [complete,reportPath,out]=process.argv.slice(2);
const corePath=path.resolve(complete,'06_WEB/CURRENT_BROWSER/terminal_core.js'),T=require(corePath);
const report=JSON.parse(fs.readFileSync(reportPath,'utf8')),results=[];
const hash=b=>crypto.createHash('sha256').update(b).digest('hex');
function wordAt(m,row,col,text){for(const ch of text)assert.deepEqual(m.cells[m.idx(row,col++)],{kind:'utf8',value:ch,fg:14,bg:0});}
function scene(m){wordAt(m,5,10,'CePrUgna LINK TERMINAL');wordAt(m,7,37,'CURSOR MOVES!');wordAt(m,9,37,'1980s MODE');
  for(let col=10;col<13;col++)assert.deepEqual(m.cells[m.idx(12,col)],{kind:'native',value:64,fg:14,bg:0});
  assert.deepEqual(Array.from(m.glyphs[64]),[24,60,126,219,219,126,60,24]);}
for(const lane of ['uart','tcp']){
 const m=new T.TerminalModel();let demoSnapshot;
 for(const trace of report.traces.filter(t=>t.lane===lane)){
  let count=0;const glyphsBefore=JSON.stringify(m.glyphs);
  const parser=new T.FrameParser(f=>{
   assert.equal(f.endpoint,3,'No SYSTEM or other endpoint on ordinary return');
   const before=[m.cursorRow,m.cursorCol,m.currentFg,m.currentBg,m.activeCharset];
   const r=m.handle(f.endpoint,f.opcode,f.payload);assert(r.accepted,'Receiver rejected opcode '+f.opcode);count++;
   if(f.opcode===10){assert(Buffer.from(r.response).equals(Buffer.from(m.capabilitiesFrame())));}
   if(f.opcode===9){assert.deepEqual([m.cursorRow,m.cursorCol,m.currentFg,m.currentBg,m.activeCharset],before);assert(m.cells.slice(m.cursorRow*m.cols,(m.cursorRow+1)*m.cols).every(c=>c.kind==='blank'));}
   if(f.opcode===8){assert.deepEqual([m.cursorRow,m.cursorCol,m.currentFg,m.currentBg,m.activeCharset],before);assert(m.cells.every(c=>c.kind==='blank'));}
   if(trace.phase==='GOOD'&&f.opcode===1&&Buffer.from(f.payload).equals(Buffer.from('Aé€😀'))){
    assert.equal(m.cursorCol,9);assert.equal(m.cursorRow,5);
    assert.deepEqual(m.cells.slice(m.idx(5,5),m.idx(5,9)).map(c=>c.value),['A','é','€','😀']);
   }
   if(trace.phase==='GOOD'&&f.opcode===14&&f.payload.length===4){assert.deepEqual(m.cells.filter(c=>c.kind==='native').map(c=>c.value),[0,127,128,255]);}
   if(['BAD','ECHO'].includes(trace.phase))assert.equal(f.opcode,1);
  },e=>{throw Error('Framing '+e);});
  const wire=Buffer.from(trace.wire,'hex');for(let i=0;i<wire.length;i+=7)parser.push(wire.subarray(i,i+7));
  assert.equal(parser.buf.length,0);assert.equal(m.semanticErrors,0);assert.equal(m.unsupported,0);
  if(trace.phase==='GOOD')assert.deepEqual(Array.from(m.glyphs[255]),Array(8).fill(255));
  if(trace.phase==='MAX')for(let i=0;i<31;i++)assert.deepEqual(Array.from(m.glyphs[i]),Array(8).fill(255));
  if(['BAD','ECHO'].includes(trace.phase))assert.equal(JSON.stringify(m.glyphs),glyphsBefore);
  if(trace.phase==='TERMDEMO'){
   scene(m);assert.equal(m.currentFg,7);assert.equal(m.currentBg,0);assert.equal(m.activeCharset,1);assert(m.cursorVisible);
   assert.equal(m.cursorRow,16);assert.equal(m.cursorCol,2);
   assert.equal(m.cells.slice(m.idx(15,0),m.idx(15,11)).map(c=>c.value).join(''),'TERMDEMO OK');
   assert.equal(m.cells.slice(m.idx(16,0),m.idx(16,2)).map(c=>c.value).join(''),'> ');
   const snapshot=JSON.stringify(m.cells);if(demoSnapshot)assert.equal(snapshot,demoSnapshot);else demoSnapshot=snapshot;
  }
  if(trace.phase==='ECHO'){scene(m);assert.equal(m.cursorRow,18);assert.equal(m.cursorCol,2);}
  results.push({lane,phase:trace.phase,terminal_frames:count,cells_sha256:hash(JSON.stringify(m.cells)),result:'PASS'});
 }
}
fs.writeFileSync(out,JSON.stringify({result:'PASS',scope:'Actual ISA frames through unchanged TerminalModel: cells, cursor, colors, glyphs, repeated demo and prompt; no browser rendering',receiver_sha256:hash(fs.readFileSync(corePath)),results},null,2)+'\n');
console.log(JSON.stringify({result:'PASS',traces:results.length}));
