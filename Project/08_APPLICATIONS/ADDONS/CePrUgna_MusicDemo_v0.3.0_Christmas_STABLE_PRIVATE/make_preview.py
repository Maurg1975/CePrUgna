import json,sys,pathlib
from PIL import Image,ImageDraw
R=pathlib.Path(__file__).parent
if not (R/'VECTOR_FRAMES.json').is_file():
 raise SystemExit('Frame dump omitted from Unified CLEAN. Use standalone Christmas STABLE or run node test_virtual.js in a disposable copy. The MP3 is available in the standalone package.')
out=pathlib.Path(sys.argv[1]);out.mkdir(exist_ok=True,parents=True)
frames=json.loads((R/'VECTOR_FRAMES.json').read_text());bg=(4,12,25)
def render(f):
 im=Image.new('RGB',(640,480),bg);d=ImageDraw.Draw(im);p=None;c=(255,255,255)
 for o in f['items']:
  if o['kind']=='color':c=tuple(o['color']);continue
  q=((o['x']*639+32767)//65535,(o['y']*479+32767)//65535)
  if o['kind']=='line':d.line([p,q],fill=c,width=1)
  p=q
 return im
render(frames[24]).save(out/'FOTOGRAMMA.png')
ims=[render(f) for f in frames[:72]]
ims[0].save(out/'MOVIMENTO.gif',save_all=True,append_images=ims[1:],duration=240,loop=0,disposal=2,optimize=True)
# Full exact captured geometry, no synthetic interpolation; replay when music is paused as well.
arr=[[[0,*o['color']] if o['kind']=='color' else [1 if o['kind']=='move' else 2,o['x'],o['y']] for o in f['items']] for f in frames]
html='''<!doctype html><html lang="it"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Stella di Natale RC9</title><style>body{background:#040c19;color:#dce1e8;font:16px system-ui;text-align:center;margin:0}main{max-width:780px;margin:auto;padding:16px}canvas{width:100%;height:auto;max-width:640px;border:1px solid #25384c;image-rendering:pixelated}audio{width:min(100%,640px);margin-top:12px}p{font-size:13px;color:#aab8ca}button{padding:9px 16px;color:white;background:#24354a;border:1px solid #617088;border-radius:4px}a{color:#e2c498}</style></head><body><main><h1>Stella di Natale</h1><canvas id="scene" width="640" height="480"></canvas><br><audio id="song" controls preload="metadata" src="CePrUgna_Christmas_62BPM.mp3"></audio><p><button id="play">Riproduci con musica</button> <button id="motion">Solo animazione</button></p><p id="status">Anteprima in movimento</p><p>J. S. Bach · Jesus bleibet meine Freude · 62 BPM<br>Christmas Vector RC9 — fotogrammi catturati dalla CPU virtuale; sincronizzazione indicativa.</p><p><a href="MOVIMENTO.gif">Apri anche il GIF animato</a> · <a href="ATTRIBUZIONE.txt">Attribuzione CC BY 4.0</a></p></main><script>const frames=FRAMES;const times=TIMES;const cv=document.getElementById('scene'),ctx=cv.getContext('2d',{alpha:false}),audio=document.getElementById('song'),status=document.getElementById('status');let last=-1,epoch=performance.now(),sync=false;function draw(n){const im=ctx.createImageData(640,480),d=im.data;for(let i=0;i<d.length;i+=4){d[i]=4;d[i+1]=12;d[i+2]=25;d[i+3]=255}let col=[255,255,255],p=null;for(const op of frames[n]){if(op[0]===0){col=op.slice(1);continue}let x=Math.floor((op[1]*639+32767)/65535),y=Math.floor((op[2]*479+32767)/65535);if(op[0]===1){p=[x,y];continue}let [a,b]=p,dx=Math.abs(x-a),dy=-Math.abs(y-b),sx=a<x?1:-1,sy=b<y?1:-1,e=dx+dy;while(true){let k=(b*640+a)*4;d[k]=col[0];d[k+1]=col[1];d[k+2]=col[2];if(a===x&&b===y)break;let t=2*e;if(t>=dy){e+=dy;a+=sx}if(t<=dx){e+=dx;b+=sy}}p=[x,y]}ctx.putImageData(im,0,0);cv.dataset.frame=n;status.textContent=(sync?'Musica e animazione':'Anteprima in movimento')+' — fotogramma '+(n+1)+' / '+frames.length}function update(){const t=sync?audio.currentTime*1000+times[0]:((performance.now()-epoch)%(times[times.length-1]))+times[0];let n=0;while(n+1<times.length&&times[n+1]<=t)n++;if(n!==last){draw(n);last=n}requestAnimationFrame(update)}audio.addEventListener('play',()=>{sync=true});document.getElementById('play').onclick=()=>{audio.play().catch(e=>{status.textContent='Audio non avviato: '+e.message})};document.getElementById('motion').onclick=()=>{audio.pause();sync=false;epoch=performance.now();last=-1};draw(0);update();</script></body></html>'''
html=html.replace('FRAMES',json.dumps(arr,separators=(',',':'))).replace('TIMES',json.dumps([f['now'] for f in frames]))
(out/'ANTEPRIMA.html').write_text(html)
print(len(frames),len(set(im.tobytes() for im in ims)))
