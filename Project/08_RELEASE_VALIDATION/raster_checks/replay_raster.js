#!/usr/bin/env node
'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert'),crypto=require('crypto');
const [complete,reportPath,out]=process.argv.slice(2);
const corePath=path.resolve(complete,'06_WEB/CURRENT_BROWSER/raster_core.js'),R=require(corePath);
const report=JSON.parse(fs.readFileSync(reportPath,'utf8')),results=[];
function surface(width,height,mask){
  const state={background:[0,0,0],pixels:new Map()};
  const plot=(x,y,color)=>{assert(x>=0&&x<width&&y>=0&&y<height);state.pixels.set(y*width+x,Array.from(color));};
  const renderer={
    clear(color){state.background=Array.from(color);state.pixels.clear();},plot,
    span(x,y,n,color){for(let i=0;i<n;i++)plot(x+i,y,color);},
    pixelList(points,color){for(const [x,y] of points)plot(x,y,color);},
    blit(x,y,w,h,f,data){const bpp=R.bpp(f);for(let i=0;i<w*h;i++){
      const at=i*bpp,color=f===1?R.decode332(data[at]):f===2?R.decode565(data[at],data[at+1]):data.slice(at,at+3);
      plot(x+i%w,y+Math.floor(i/w),color);
    }}
  };
  const receiver=new R.RasterReceiver(width,height,mask,renderer);
  return {state,receiver,pixel:(x,y)=>state.pixels.get(y*width+x)||state.background,
    snapshot:()=>JSON.stringify([state.background,Array.from(state.pixels).sort((a,b)=>a[0]-b[0])])};
}
for(const lane of ['uart','tcp']){
  let current=surface(640,480,7),demoSnapshot;
  for(const trace of report.traces.filter(t=>t.lane===lane)){
    if(trace.phase==='HUGE')current=surface(trace.width,trace.height,trace.format_mask);
    const before=current.snapshot();let count=0;
    const parser=new R.FrameParser(frame=>{
      assert.notEqual(frame.endpoint,0,'Ordinary module return must retain LINK');
      if(frame.endpoint!==6)return;
      count++;const accepted=current.receiver.handle(frame.endpoint,frame.opcode,frame.payload);
      assert(accepted.accepted,accepted.event);
    },e=>{throw Error(e);});
    const bytes=Buffer.from(trace.wire,'hex');
    for(let i=0;i<bytes.length;i+=7)parser.push(bytes.subarray(i,i+7));
    assert.equal(parser.buf.length,0);assert.equal(current.receiver.semanticErrors,0);assert.equal(current.receiver.unsupported,0);
    const after=current.snapshot(),pixel=current.pixel;
    if(trace.phase==='DRAW'){
      assert.equal(count,7);
      assert.deepEqual(pixel(639,479),[0x12,0x34,0x56]);
      assert.deepEqual(pixel(400,400),[0x20,0x30,0x40]);
      assert.deepEqual(pixel(0,479),[0xAA,0x55,0xCC]);
      assert.deepEqual(pixel(639,0),[0xAA,0x55,0xCC]);
      assert.deepEqual(pixel(630,0),[255,255,255]);
      assert.deepEqual(pixel(10,10),[255,0,0]);assert.deepEqual(pixel(11,10),[0,0,255]);
      assert.deepEqual(pixel(10,12),[255,0,0]);assert.deepEqual(pixel(11,12),[0,255,0]);
      assert.deepEqual(pixel(10,14),[1,2,3]);assert.deepEqual(pixel(11,14),[254,253,252]);
    }
    if(trace.phase==='MAX'){
      assert.equal(count,4);
      assert.deepEqual(pixel(61,3),[0x10,0xAA,0x20]);
      assert.deepEqual(pixel(245,5),[73,182,85]);
      assert.deepEqual(pixel(122,7),[82,170,173]);
      assert.deepEqual(pixel(81,9),[85,85,85]);
    }
    if(['REJECTED','ECHO'].includes(trace.phase)){assert.equal(count,0);assert.equal(after,before,'Raster survives rejections and terminal commands');}
    if(trace.phase==='RASDEMO'){
      assert.equal(count,7);assert.equal(current.state.pixels.size,461);
      assert.deepEqual(pixel(320,240),[255,255,255]);
      assert.deepEqual(pixel(80,70),[255,64,64]);assert.deepEqual(pixel(319,70),[255,64,64]);
      assert.deepEqual(pixel(100,120),[255,224,0]);assert.deepEqual(pixel(161,181),[255,224,0]);
      assert.deepEqual(pixel(220,120),[0,255,255]);assert.deepEqual(pixel(220,181),[0,255,255]);
      assert.deepEqual(pixel(300,120),[255,0,0]);assert.deepEqual(pixel(302,120),[0,0,255]);
      assert.deepEqual(pixel(300,122),[0,0,255]);assert.deepEqual(pixel(500,300),[0,0,0]);
      if(demoSnapshot)assert.equal(after,demoSnapshot);else demoSnapshot=after;
    }
    if(trace.phase==='HUGE'){
      assert.equal(count,4);assert.equal(current.state.pixels.size,1);
      assert.deepEqual(pixel(65534,65534),[0xAA,0x55,0xCC]);
    }
    results.push({lane,phase:trace.phase,raster_frames:count,
      surface_sha256:crypto.createHash('sha256').update(after).digest('hex'),result:'PASS'});
  }
}
const result={result:'PASS',scope:'Actual ISA frames replayed through unchanged RasterReceiver with a sparse pixel renderer; exact pixels, no browser UI',
  receiver_sha256:crypto.createHash('sha256').update(fs.readFileSync(corePath)).digest('hex'),results};
fs.writeFileSync(out,JSON.stringify(result,null,2)+'\n');
console.log(JSON.stringify({result:'PASS',traces:results.length},null,2));
