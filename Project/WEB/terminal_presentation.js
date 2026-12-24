/* CePrUgna TERMINAL presentation geometry v0.1.
   The cell owns layout; the glyph owns its native bitmap resolution.
   No implicit stretching or link-layer assumptions. */
(function(root,factory){
  const api=factory();
  if(typeof module==='object'&&module.exports)module.exports=api;
  else root.TerminalPresentation=api;
})(typeof globalThis!=='undefined'?globalThis:this,function(){
  'use strict';
  const DEFAULT_PROFILE=Object.freeze({cellWidth:8,cellHeight:16,textPixels:14,glyphAlignX:'center',glyphAlignY:'center'});
  function positiveInteger(v,name){
    if(!Number.isSafeInteger(v)||v<=0)throw Error(name+' must be a positive integer');
    return v;
  }
  function geometry(cols,rows,profile=DEFAULT_PROFILE){
    positiveInteger(cols,'cols');positiveInteger(rows,'rows');
    const cellWidth=positiveInteger(profile.cellWidth,'cellWidth');
    const cellHeight=positiveInteger(profile.cellHeight,'cellHeight');
    return {cellWidth,cellHeight,width:cols*cellWidth,height:rows*cellHeight};
  }
  function offset(extra,alignment){
    if(alignment==='start')return 0;
    if(alignment==='end')return extra;
    if(alignment==='center')return Math.floor(extra/2);
    throw Error('unsupported glyph alignment: '+alignment);
  }
  function position(cellX,cellY,profile,glyphWidth,glyphHeight){
    const cw=positiveInteger(profile.cellWidth,'cellWidth'),ch=positiveInteger(profile.cellHeight,'cellHeight');
    positiveInteger(glyphWidth,'glyphWidth');positiveInteger(glyphHeight,'glyphHeight');
    // Integer-only placement. A larger glyph is centered and clipped to
    // the cell instead of distorting or overlapping adjacent cells.
    return {x:cellX+offset(cw-glyphWidth,profile.glyphAlignX),
            y:cellY+offset(ch-glyphHeight,profile.glyphAlignY)};
  }
  function drawMonoBitmap(ctx,bytes,cellX,cellY,profile,format){
    const gw=positiveInteger(format.width,'glyphWidth'),gh=positiveInteger(format.height,'glyphHeight');
    const rowBytes=Math.ceil(gw/8);
    if(!bytes||bytes.length!==rowBytes*gh)throw Error('invalid glyph byte length');
    const {x,y}=position(cellX,cellY,profile,gw,gh);
    const xEnd=cellX+profile.cellWidth,yEnd=cellY+profile.cellHeight;
    let count=0;
    for(let gy=0;gy<gh;gy++){
      const py=y+gy;
      if(py<cellY||py>=yEnd)continue;
      for(let gx=0;gx<gw;gx++){
        const px=x+gx;
        if(px<cellX||px>=xEnd)continue;
        const row=gy*rowBytes;
        if(bytes[row+(gx>>3)]&(0x80>>(gx&7))){ctx.fillRect(px,py,1,1);count++}
      }
    }
    return count;
  }
  return {DEFAULT_PROFILE,geometry,position,drawMonoBitmap};
});
