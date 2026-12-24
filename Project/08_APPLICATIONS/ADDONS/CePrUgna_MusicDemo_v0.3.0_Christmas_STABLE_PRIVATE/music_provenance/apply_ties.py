"""RC8: join adjacent same-pitch notes with matching value-tie curves in CC BY score.
The 63->64 continuo tie is split across pages 11/12 and was visually checked.
Conservative geometry heuristic; not a certified musicological reading. Preserve raw extraction.
"""
import fitz,json,math,hashlib
from pathlib import Path
from reconstruct import midi_write
R=Path(__file__).parent
p=fitz.open(R/'IMSLP563034_Vasa_2018_original.pdf');s=json.loads((R/'full_score_events.json').read_text());m=json.loads((R/'score_candidates.json').read_text())['measures']; pages={q['measure']:q['pdf_page'] for q in m}; ys={(q['measure'],part,n['x']):n['y'] for q in m for part,ns in q['parts'].items() for n in ns if n['kind']=='note'}
assert hashlib.sha256((R/'IMSLP563034_Vasa_2018_original.pdf').read_bytes()).hexdigest()==s['source_sha256']
ties=set(); report=[]; curves=0
for i in range(2,12):
 notes=[(part,j,n,ys[n['measure'],part,n['x']]) for part,ns in s['parts'].items() for j,n in enumerate(ns) if n['midi'] is not None and pages[n['measure']]==i+1]
 for d in p[i].get_drawings():
  if d['type']!='fs' or len(d['items'])!=2 or d['items'][0][0]!='c':continue
  curves+=1; a,b=d['items'][0][1],d['items'][0][-1]
  if a.x>b.x:a,b=b,a
  def near(pt):return min(notes,key=lambda q:math.hypot(q[2]['x']+2.5-pt.x,q[3]-pt.y))
  x,y=near(a),near(b)
  if x[0]==y[0] and x[1]+1==y[1] and x[2]['midi']==y[2]['midi'] and abs(a.x-x[2]['x']-2.5)<5 and abs(b.x-y[2]['x']-2.5)<5 and abs(a.y-x[3])<7 and abs(b.y-y[3])<7:
   assert x[2]['start']+x[2]['duration']==y[2]['start']; ties.add((x[0],x[2]['start'],y[2]['start'])); report.append(dict(page=i+1,part=x[0],from_tick=x[2]['start'],to_tick=y[2]['start'],midi=x[2]['midi'],method='adjacent same-pitch curve'))
# Paired continuation curves verified visually on the last and first staves of pp.11,12.
part='continuo'; a,b=4464,4536
ns=s['parts'][part];x=next(n for n in ns if n['start']==a);y=next(n for n in ns if n['start']==b);assert x['midi']==y['midi']==43 and x['start']+x['duration']==y['start'];ties.add((part,a,b));report.append(dict(page='11–12',part=part,from_tick=a,to_tick=b,midi=43,method='visual page-break continuation'))
assert len(ties)==13
# Rebuild the same selection from raw notes, avoiding previous partial merge.
reduction={f'voice{i}':[] for i in range(4)}
for measure in range(1,72):
 active=any(n['measure']==measure and n['midi'] is not None for n in s['parts']['soprano'])
 sources=['soprano','alto','tenor','continuo'] if measure in (9,10,11,24,25,26,46) else ['violin1','violin2','soprano' if active else 'viola','continuo']
 for i,part in enumerate(sources):reduction[f'voice{i}'].extend({**n,'source_part':part} for n in s['parts'][part] if n['measure']==measure)
used=[]
for voice,rows in reduction.items():
 out=[];previous=None
 for n in rows:
  part=n['source_part'];key=(part,previous['start'],n['start']) if previous is not None and previous['source_part']==part else None
  if key in ties:
   assert out[-1]['start']+out[-1]['duration']==n['start'] and out[-1]['midi']==n['midi'];out[-1]['duration']+=n['duration'];used.append(dict(voice=voice,part=part,from_tick=key[1],to_tick=key[2]))
  else:out.append(n.copy())
  previous=n
 reduction[voice]=out
 for i,n in enumerate(out):assert n['start']==(out[i-1]['start']+out[i-1]['duration'] if i else 0)
 assert sum(n['duration'] for n in out)==s['duration_ticks']
result={**s,'status':'RC8 four-voice adaptation; geometric tie candidates joined, page-break pedal visually checked; editorial review pending','parts':reduction}
(R/'four_voice_events.json').write_text(json.dumps(result,indent=2));midi_write(R/'bach_four_voices_draft.mid',reduction,s['tempo_bpm'],s['duration_ticks'])
(R/'TIE_AUDIT.json').write_text(json.dumps(dict(curves=curves,source_tie_candidates=report,used_in_reduction=used,notes=sum(n['midi'] is not None for ns in reduction.values() for n in ns),longest_ticks=max(n['duration'] for ns in reduction.values() for n in ns if n['midi'] is not None),scope='geometric candidate classification and visual check of pedal page break; not exhaustive editorial certification'),indent=2));print('curves',curves,'ties',len(ties),'used',len(used),'notes',sum(n['midi'] is not None for ns in reduction.values() for n in ns))
