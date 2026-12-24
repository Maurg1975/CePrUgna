(function(root,factory){
  const api=factory();
  if(typeof module==='object'&&module.exports) module.exports=api;
  else root.TerminalCore=api;
})(typeof globalThis!=='undefined'?globalThis:this,function(){
  'use strict';
  const EP_SYSTEM=0x00, EP_TERMINAL=0x03;
  const DEFAULT_FG=7, DEFAULT_BG=0;
  const COLS=80, ROWS=30;
  const GLYPH_FORMAT=Object.freeze({width:8,height:8}); // Backward-compatible bank 1
  const CHARSETS=Object.freeze({1:Object.freeze({id:1,width:8,height:8,codes:256,format:1}),
                                 2:Object.freeze({id:2,width:8,height:16,codes:256,format:1})});
  const PALETTE=[
    '#000000','#aa0000','#00aa00','#aa5500','#0000aa','#aa00aa','#00aaaa','#aaaaaa',
    '#555555','#ff5555','#55ff55','#ffff55','#5555ff','#ff55ff','#55ffff','#ffffff'
  ];
  function u16le(a,o){return a[o]|(a[o+1]<<8)}
  function put16(a,v){a.push(v&255,(v>>>8)&255)}
  function sum16(bytes){let s=0;for(const b of bytes)s=(s+b)&0xffff;return s}
  function buildFrame(ep,op,payload){
    payload=payload instanceof Uint8Array?payload:Uint8Array.from(payload||[]);
    if(payload.length>255) throw new Error('payload >255');
    const n=payload.length, h=Uint8Array.from([0xCE,0x50,0x01,ep&255,op&255,0,n,(~n)&255]);
    const body=new Uint8Array(8+n+2); body.set(h); body.set(payload,8);
    let s=0; for(let i=2;i<8+n;i++)s=(s+body[i])&0xffff;
    body[8+n]=s&255; body[9+n]=(s>>>8)&255; return body;
  }
  class FrameParser{
    constructor(onFrame,onReject){this.onFrame=onFrame;this.onReject=onReject||(()=>{});this.buf=[]}
    push(bytes){for(const b of bytes)this.buf.push(b);this.drain()}
    drain(){
      while(true){
        while(this.buf.length&&this.buf[0]!==0xCE)this.buf.shift();
        if(this.buf.length<2)return;
        if(this.buf[1]!==0x50){this.onReject('sync');this.buf.shift();continue}
        if(this.buf.length<8)return;
        if(this.buf[2]!==1||this.buf[5]!==0){this.onReject('header');this.buf.shift();continue}
        const n=this.buf[6]; if((n^this.buf[7])!==255){this.onReject('length');this.buf.shift();continue}
        const total=10+n; if(this.buf.length<total)return;
        const f=Uint8Array.from(this.buf.slice(0,total));
        let s=0;for(let i=2;i<8+n;i++)s=(s+f[i])&0xffff;
        const wire=f[8+n]|(f[9+n]<<8);
        if(s!==wire){this.onReject('checksum');this.buf.shift();continue}
        this.buf.splice(0,total);
        this.onFrame({endpoint:f[3],opcode:f[4],payload:f.slice(8,8+n),raw:f});
      }
    }
  }
  class TerminalModel{
    constructor(cols=COLS,rows=ROWS){
      this.cols=cols;this.rows=rows;this.colorModel=1;this.colorCount=16;this.paletteId=1;
      this.activeCharset=1;this.cursorRow=0;this.cursorCol=0;this.cursorVisible=true;
      this.currentFg=DEFAULT_FG;this.currentBg=DEFAULT_BG;this.semanticErrors=0;this.unsupported=0;
      this.glyphFormat=GLYPH_FORMAT;
      this.charsets=CHARSETS;
      this.glyphBanks={1:Array.from({length:256},()=>new Uint8Array(8)),
                       2:Array.from({length:256},()=>new Uint8Array(16))};
      this.glyphs=this.glyphBanks[1]; // public legacy alias
      this.cells=[];this.resetCells();
    }
    resetCells(){this.cells=Array.from({length:this.rows*this.cols},()=>({kind:'blank',value:32,fg:DEFAULT_FG,bg:DEFAULT_BG}))}
    idx(r,c){return r*this.cols+c}
    blankCell(){return {kind:'blank',value:32,fg:this.currentFg,bg:this.currentBg}}
    capabilitiesPayload(){
      const a=[];put16(a,this.cols);put16(a,this.rows);a.push(1);put16(a,16);put16(a,1);put16(a,this.activeCharset);a.push(2);
      for(const id of [1,2]){const g=CHARSETS[id];put16(a,g.id);a.push(g.width,g.height);put16(a,g.codes);a.push(g.format)}
      return Uint8Array.from(a);
    }
    capabilitiesFrame(){return buildFrame(EP_TERMINAL,0x0B,this.capabilitiesPayload())}
    reject(){this.semanticErrors++;return {accepted:false}}
    clampCursor(){this.cursorRow=Math.max(0,Math.min(this.rows-1,this.cursorRow));this.cursorCol=Math.max(0,Math.min(this.cols-1,this.cursorCol))}
    scroll(){
      for(let r=1;r<this.rows;r++)for(let c=0;c<this.cols;c++)this.cells[this.idx(r-1,c)]={...this.cells[this.idx(r,c)]};
      for(let c=0;c<this.cols;c++)this.cells[this.idx(this.rows-1,c)]=this.blankCell();
      this.cursorRow=this.rows-1;
    }
    newline(){this.cursorCol=0;this.cursorRow++;if(this.cursorRow>=this.rows)this.scroll()}
    advance(){this.cursorCol++;if(this.cursorCol>=this.cols)this.newline()}
    writeCell(kind,value){this.cells[this.idx(this.cursorRow,this.cursorCol)]={kind,value,fg:this.currentFg,bg:this.currentBg,charset:kind==='native'?this.activeCharset:null};this.advance()}
    handle(ep,op,p){
      if(ep===EP_SYSTEM){
        if(op===1&&p.length===0)return {accepted:true,response:buildFrame(0,2),close:true};
        this.unsupported++;return {accepted:false};
      }
      if(ep!==EP_TERMINAL){this.unsupported++;return {accepted:false}}
      if(op===0x0A){if(p.length)return this.reject();return {accepted:true,response:this.capabilitiesFrame()}}
      if(op===0x01){
        let s;try{s=new TextDecoder('utf-8',{fatal:true}).decode(p)}catch{return this.reject()}
        const cps=Array.from(s);
        for(const ch of cps){const cp=ch.codePointAt(0);if(cp===10)continue;if(cp<32||(cp>=0x7f&&cp<=0x9f))return this.reject()}
        for(const ch of cps){if(ch==='\n')this.newline();else this.writeCell('utf8',ch)}
        return {accepted:true};
      }
      if(op===0x02){if(p.length!==4)return this.reject();this.cursorRow=Math.min(u16le(p,0),this.rows-1);this.cursorCol=Math.min(u16le(p,2),this.cols-1);return {accepted:true}}
      if(op>=0x03&&op<=0x06){if(p.length!==2)return this.reject();const n=u16le(p,0);if(op===3)this.cursorRow=Math.max(0,this.cursorRow-n);if(op===4)this.cursorRow=Math.min(this.rows-1,this.cursorRow+n);if(op===5)this.cursorCol=Math.max(0,this.cursorCol-n);if(op===6)this.cursorCol=Math.min(this.cols-1,this.cursorCol+n);return {accepted:true}}
      if(op===0x07){if(p.length!==1||(p[0]!==0&&p[0]!==1))return this.reject();this.cursorVisible=!!p[0];return {accepted:true}}
      if(op===0x08){if(p.length)return this.reject();for(let i=0;i<this.cells.length;i++)this.cells[i]=this.blankCell();return {accepted:true}}
      if(op===0x09){if(p.length)return this.reject();for(let c=0;c<this.cols;c++)this.cells[this.idx(this.cursorRow,c)]=this.blankCell();return {accepted:true}}
      if(op===0x0B){this.unsupported++;return {accepted:false}}
      if(op===0x0C){if(p.length!==4)return this.reject();let fg=u16le(p,0),bg=u16le(p,2);if(fg===0xffff)fg=DEFAULT_FG;if(bg===0xffff)bg=DEFAULT_BG;if(fg>=16||bg>=16)return this.reject();this.currentFg=fg;this.currentBg=bg;return {accepted:true}}
      if(op===0x0D){if(p.length!==2||!CHARSETS[u16le(p,0)])return this.reject();this.activeCharset=u16le(p,0);return {accepted:true}}
      if(op===0x0E){for(const b of p)this.writeCell('native',b);return {accepted:true}}
      if(op===0x0F){
        if(p.length<4)return this.reject();
        const id=u16le(p,0),format=CHARSETS[id];
        if(!format)return this.reject();
        const start=p[2],count=p[3],bytesPerGlyph=format.height;
        if(!count||start+count>format.codes||p.length!==4+count*bytesPerGlyph)return this.reject();
        // Full validation before commit. The two format-specific banks are
        // independent; no implicit upsampling/downsampling of any glyph.
        const staged=[];
        for(let g=0;g<count;g++)staged.push(Uint8Array.from(p.slice(4+g*bytesPerGlyph,4+(g+1)*bytesPerGlyph)));
        for(let g=0;g<count;g++)this.glyphBanks[id][start+g]=staged[g];
        return {accepted:true};
      }
      this.unsupported++;return {accepted:false};
    }
  }
  return {EP_SYSTEM,EP_TERMINAL,COLS,ROWS,GLYPH_FORMAT,CHARSETS,PALETTE,buildFrame,FrameParser,TerminalModel,u16le,sum16};
});
