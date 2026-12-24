/* CePrUgna OEC reference receiver v0.1.0 RC3, browser + Node.
   Three independent endpoint states. LOCAL VIEW IS NEVER A WIRE ENDPOINT.
   Protocol/model cores: unmodified from CePrUgna Complete Suite v1.8.2 STABLE.
*/
(function(root,factory){
  const api=factory(
    typeof module==='object'&&module.exports?require('./assets/terminal_core.js'):root.TerminalCore,
    typeof module==='object'&&module.exports?require('./assets/vector_core.js'):root.VectorCore,
    typeof module==='object'&&module.exports?require('./assets/raster_core.js'):root.RasterCore);
  if(typeof module==='object'&&module.exports)module.exports=api;else root.OECReceiver=api;
})(typeof globalThis!=='undefined'?globalThis:this,function(T,V,R){'use strict';
  function rgbCopy(c){return c.slice()}
  class RasterSurface {
    constructor(width,height){this.width=width;this.height=height;this.image=new Uint8ClampedArray(width*height*4);this.reset()}
    reset(){this.image.fill(0);for(let i=3;i<this.image.length;i+=4)this.image[i]=255}
    set(x,y,c){const i=(y*this.width+x)*4;this.image[i]=c[0];this.image[i+1]=c[1];this.image[i+2]=c[2];this.image[i+3]=255}
    clear(c){for(let i=0;i<this.image.length;i+=4){this.image[i]=c[0];this.image[i+1]=c[1];this.image[i+2]=c[2];this.image[i+3]=255}}
    plot(x,y,c){this.set(x,y,c)}
    span(x,y,n,c){for(let i=0;i<n;i++)this.set(x+i,y,c)}
    pixelList(points,c){for(const [x,y] of points)this.set(x,y,c)}
    blit(x,y,w,h,format,payload){let j=0;for(let yy=0;yy<h;yy++)for(let xx=0;xx<w;xx++){
      let c;if(format===1)c=R.decode332(payload[j++]);else if(format===2)c=R.decode565(payload[j++],payload[j++]);else c=[payload[j++],payload[j++],payload[j++]];
      this.set(x+xx,y+yy,c)
    }}
    get(x,y){const i=(y*this.width+x)*4;return Array.from(this.image.slice(i,i+3))}
  }
  class VectorSurface {
    constructor(){this.reset([0,0,0])}
    reset(bg){this.background=rgbCopy(bg);this.scene=[];this.commits=0}
    clear(bg){this.background=rgbCopy(bg);this.scene=[];this.commits++}
    present(scene,bg){this.background=rgbCopy(bg);this.scene=scene.map(i=>i.kind==='color'?{kind:'color',color:i.color.slice()}:{kind:i.kind,x:i.x,y:i.y});this.commits++}
  }
  class LocalPresentation {
    constructor(onChange){this.view='terminal';this.width=640;this.height=480;this.focused=false;this.onChange=onChange||(()=>{})}
    select(view){if(!['terminal','vector','raster'].includes(view))throw Error('unknown local view');this.view=view;this.onChange('view')}
    resize(w,h){if(!Number.isInteger(w)||!Number.isInteger(h)||w<1||h<1)throw Error('bad view size');this.width=w;this.height=h;this.onChange('resize')}
    focus(value){this.focused=!!value;this.onChange('focus')}
  }
  class Receiver {
    constructor(opts={}){
      this.config={cols:opts.cols??T.COLS,rows:opts.rows??T.ROWS,rasterWidth:opts.rasterWidth??640,rasterHeight:opts.rasterHeight??480,rasterFormats:opts.rasterFormats??7,vectorOptions:opts.vectorOptions??{maxItems:2048,aspectX:4,aspectY:3,flags:3}};
      this.onFrame=opts.onFrame||(()=>{});this.onResponse=opts.onResponse||(()=>{});this.onUpdate=opts.onUpdate||(()=>{});this.onSession=opts.onSession||(()=>{});
      this.presentation=new LocalPresentation(()=>this.onUpdate('local-view'));
      // A logical output device owns its endpoint states independently of LINK.
      this.rasterSurface=new RasterSurface(this.config.rasterWidth,this.config.rasterHeight);
      this.vectorSurface=new VectorSurface();
      this.terminal=new T.TerminalModel(this.config.cols,this.config.rows);
      this.vector=new V.VectorReceiver(this.config.vectorOptions,this.vectorSurface);
      this.raster=new R.RasterReceiver(this.config.rasterWidth,this.config.rasterHeight,this.config.rasterFormats,this.rasterSurface);
      this.generation=0;this.session=null;this.openSession();
    }
    // RASTER profile configuration is deliberately a LOCAL operation. The host
    // client permits it only while disconnected, never mid-LINK. Changing a
    // profile reallocates RASTER only, without touching TERMINAL or VECTOR.
    configureRaster(width,height){
      if(!Number.isInteger(width)||!Number.isInteger(height)||width<1||height<1||
         width>3840||height>2160||width*height>3840*2160)
        throw Error('unsupported raster geometry');
      const surface=new RasterSurface(width,height);
      const raster=new R.RasterReceiver(width,height,this.config.rasterFormats,surface);
      this.config.rasterWidth=width;this.config.rasterHeight=height;
      this.rasterSurface=surface;this.raster=raster;
      this.onUpdate('raster-profile');
    }
    // VECTOR geometry is a presentation choice; its wire CAPABILITIES stay
    // exactly four u16 fields: maxItems, aspectX, aspectY, flags.  No pixel
    // dimensions and no new opcodes.  Keep the committed normalized scene:
    // it can be rerendered at a new native pixel size without resending LINK.
    configureVector(aspectX,aspectY){
      if(!Number.isInteger(aspectX)||!Number.isInteger(aspectY)||
         aspectX<1||aspectY<1||aspectX>65535||aspectY>65535)
        throw Error('invalid vector aspect');
      this.config.vectorOptions={...this.config.vectorOptions,aspectX,aspectY};
      this.vector.aspectX=aspectX;this.vector.aspectY=aspectY;
      this.onUpdate('vector-profile');
    }
    openSession(){
      if(this.session?.open)throw Error('already open');
      this.generation++;
      // Reset transport/parser ONLY. Never recreate TERMINAL/VECTOR/RASTER here.
      this.session={open:true,received:0,rejected:0,responses:0,unknown:0,closeAck:null};
      this.parser=new T.FrameParser(f=>this.dispatch(f),reason=>{this.session.rejected++;this.onFrame({type:'framing-reject',reason})});
      this.onSession({type:'open',generation:this.generation});this.onUpdate('session-open');
    }
    abortSession(){if(!this.session.open)return;this.session.open=false;this.parser.buf=[];this.onSession({type:'abort',generation:this.generation});this.onUpdate('session-abort')}
    receive(bytes){if(!this.session.open)return 0;const a=bytes instanceof Uint8Array?bytes:Uint8Array.from(bytes);this.parser.push(a);return a.length}
    dispatch(f){
      if(!this.session.open)return;
      let result=null;const {endpoint:e,opcode:o,payload:p}=f;
      this.session.received++;
      if(e===T.EP_SYSTEM){
        if(o===1&&p.length===0){result={accepted:true,response:T.buildFrame(0,2),close:true}}
        else if(o===3){result={accepted:true,ignoredDiagnostic:true}} // anti-recursion
        else result={accepted:false,ignoredSystem:true};
      }else if(e===T.EP_TERMINAL)result=this.terminal.handle(e,o,p);
      else if(e===V.EP_VECTOR)result=this.vector.handle(e,o,p);
      else if(e===R.EP_RASTER)result=this.raster.handle(e,o,p);
      else {this.session.unknown++;result={accepted:false,unsupportedEndpoint:true}}
      const frame={type:'frame',endpoint:e,opcode:o,accepted:!!result.accepted,close:!!result.close,unsupportedEndpoint:!!result.unsupportedEndpoint,hasResponse:!!result.response};
      this.onFrame(frame);
      let responseDone;
      if(result.response){this.session.responses++;responseDone=this.onResponse(result.response)}
      // On an async backend, session CLOSE is logically fenced now; the host must
      // not relinquish transport ownership until the CLOSE_ACK write resolves.
      if(result.close){
        this.session.closeAck=Array.from(result.response);this.session.open=false;this.parser.buf=[];
        if(responseDone&&typeof responseDone.then==='function'){
          responseDone.then(()=>this.onSession({type:'close',generation:this.generation}),e=>this.onSession({type:'close-ack-failed',generation:this.generation,error:String(e)}));
        }else this.onSession({type:'close',generation:this.generation});
      }
      this.onUpdate(result.close?'session-close':e===3?'terminal':e===5?'vector':e===6?'raster':'system');
    }
    snapshot(){
      return {
        T:{cells:this.terminal.cells.map(c=>({...c})),cursor:[this.terminal.cursorRow,this.terminal.cursorCol],visible:this.terminal.cursorVisible,fg:this.terminal.currentFg,bg:this.terminal.currentBg,charset:this.terminal.activeCharset,glyphs:this.terminal.glyphs.map(g=>Array.from(g)),glyphBanks:Object.fromEntries(Object.entries(this.terminal.glyphBanks).map(([id,bank])=>[id,bank.map(g=>Array.from(g))]))},
        V:{state:this.vector.state,pending:JSON.parse(JSON.stringify(this.vector.pending)),committed:JSON.parse(JSON.stringify(this.vector.committed)),scene:JSON.parse(JSON.stringify(this.vectorSurface.scene)),background:this.vectorSurface.background.slice(),commits:this.vectorSurface.commits},
        R:{width:this.raster.width,height:this.raster.height,image:Array.from(this.rasterSurface.image)},
      }
    }
  }
  return{Receiver,LocalPresentation,RasterSurface,VectorSurface,T,V,R};
});
