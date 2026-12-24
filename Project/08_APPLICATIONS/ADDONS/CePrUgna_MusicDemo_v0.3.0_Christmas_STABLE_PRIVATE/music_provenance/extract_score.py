"""Extract pitch candidates from the CC BY 4.0 Vasa PDF, not the legacy demo.
Coordinate rules are specific to IMSLP 563034. No OCR. Not a complete score parser.
"""
import fitz, json, hashlib, sys, pathlib, collections
PARTS=['violin1','violin2','viola','soprano','alto','tenor','bass','continuo']
# clef glyph origin is on its reference line: G4, C4 or F3.
REF=[32,32,28,28,28,28,24,24] # C0 = diatonic index 0; F3 = 24
CENTER_OFFSET=[-4.3937,-4.3937,0,-8.7874,0,4.3937,4.3937,4.3937]
HEADS={0xe12d:'filled',0xe12c:'open'}
ACC={0xe10e:1,0xe113:0,0xe114:-1}
RESTS={0xe100:'measure_rest',0xe107:'quarter_rest',0xe109:'eighth_rest',0xe10a:'sixteenth_rest'}
STEP=2.19685

def extract(path):
 doc=fitz.open(path); result=[]; num=0
 for pi in range(2,12):
  p=doc[pi]; chars=[(ord(c['c']),*c['origin']) for b in p.get_text('rawdict')['blocks'] for l in b.get('lines',[]) for s in l['spans'] if s['font']=='MScoreRegular' for c in s['chars']]
  clefs=sorted([(x,y) for g,x,y in chars if g in (0xe19a,0xe19c,0xe19e)],key=lambda a:a[1]); assert len(clefs)==8
  cy=[y for x,y in clefs]; centers=[y+off for y,off in zip(cy,CENTER_OFFSET)]
  top=cy[0]-3*2*STEP
  bars=sorted({round(d['rect'].x0,3) for d in p.get_drawings() if abs(d['rect'].height-8*STEP)<.2 and d['rect'].width<.1 and abs(d['width']-.703)<.02 and abs(d['rect'].y0-top)<.2})
  # Final thin line precedes thick closing line; first bar starts after clef/time signature.
  left=clefs[0][0]+(32 if pi==2 else 18)
  for right in bars:
   num+=1; row={'measure':num,'pdf_page':pi+1,'parts':{}}
   for j,name in enumerate(PARTS):
    cs=sorted([(g,x,y) for g,x,y in chars if left<x<right and min(range(8),key=lambda k:abs(y-centers[k]))==j],key=lambda t:t[1]); events=[]; state={}; pending={}
    for g,x,y in cs:
     diat=REF[j]+round((cy[j]-y)/STEP)
     if g in ACC:
      pending[diat]=(ACC[g],x); continue
     if g in HEADS:
      err=abs((cy[j]-y)/STEP-round((cy[j]-y)/STEP)); assert err<.08,(pi,j,x,y,err)
      if diat in pending and x-pending[diat][1]<18: state[diat]=pending.pop(diat)[0]
      octv,degree=divmod(diat,7); accidental=state.get(diat,1 if degree==3 else 0)
      midi=12*(octv+1)+[0,2,4,5,7,9,11][degree]+accidental
      events.append({'kind':'note','midi_candidate':midi,'head':HEADS[g],'x':round(x,3),'y':round(y,3),'explicit_or_carried_alteration':diat in state})
     elif g in RESTS: events.append({'kind':RESTS[g],'x':round(x,3),'y':round(y,3)})
     elif g==0xe127: events.append({'kind':'dot','x':round(x,3),'y':round(y,3)})
    row['parts'][name]=events
   result.append(row); left=right
 return {'source_sha256':hashlib.sha256(path.read_bytes()).hexdigest(),'source':'IMSLP 563034, V. Vasa 2018, CC BY 4.0','status':'pitch candidates; duration, accidental and tie review required','measures':result}
if __name__=='__main__':
 p=pathlib.Path(sys.argv[1]); out=extract(p); pathlib.Path(sys.argv[2]).write_text(json.dumps(out,indent=2)); print(len(out['measures']),'measures'); print({n:sum(e['kind']=='note' for m in out['measures'] for e in m['parts'][n]) for n in PARTS})
