"""Reconstruct all eight parts from Vasa's CC BY 4.0 PDF extraction.
Rhythm templates are based on the printed notation and validated against shared
horizontal onset positions across staves. 24 ticks = quarter in 3/4 = dotted
quarter in violin1's 9/8. This checkpoint is not a full editorial review."""
import json, pathlib, collections, struct, hashlib
ROOT=pathlib.Path(__file__).parent
TEMPLATES={
 'R':[72],'h.':[72],'nnn':[24,24,24],'rnn':[24]*3,'nrr':[24]*3,
 'n.nn.nn.n':[18,6]*3,'rn.nn.n':[24,18,6,18,6],
 'nesnn.n':[24,12,6,6,18,6],'nnnnnn':[12]*6,
 'nn.nn.n':[24,18,6,18,6],'n.nn.nn':[18,6,18,6,24],
 'n.nnn.n':[18,6,24,18,6], 'hn':[48,24],'nh':[24,48],
 'nnr':[24]*3,'hr':[48,24], 'n.nnn':[36,6,6,24],
 'nnnh':[24,12,12,24], 'nnh':[12,12,48],
}
# Exceptions for vocal/continuo patterns with variable subdivision.
EX={('soprano',16):[24//2,6,6,24,24],('soprano',31):[12,6,6,24,24],
 ('soprano',59):[12,6,6,48],('continuo',41):[24,12,12,12,12],('bass',41):[24,12,12,12,12]}
# The first note in the soprano's five-note pattern begins on beat one,
# and the second begins on the eighth-note subdivision.
def sig(es):
 return ''.join({'filled':'n','open':'h'}.get(e.get('head'),{'quarter_rest':'r','eighth_rest':'e','sixteenth_rest':'s','measure_rest':'R','dot':'.'}.get(e['kind'],'?')) for e in es)
def durations(part,m,s):
 if part=='violin1':
  return {'ennnnnnnn':[8]*9,'nnnnnnnnn':[8]*9,'nrr':[24]*3,'R':[72],'nnnneer.':[8]*6+[24],'h.':[72]}[s]
 if (part,m) in EX:return EX[part,m]
 if s=='nnnn':return [24,12,12,24]
 if s=='nnnnn':return [12,12,12,12,24]
 return TEMPLATES[s]

def vlq(n):
 b=[n&127]; n>>=7
 while n:b.insert(0,(n&127)|128);n>>=7
 return bytes(b)
def chunk(data):return b'MTrk'+struct.pack('>I',len(data))+data

def midi_write(path,parts,tempo,end):
 us=round(60_000_000/tempo)
 chunks=[chunk(b'\x00\xff\x51\x03'+us.to_bytes(3,'big')+b'\x00\xff\x58\x04\x03\x02\x18\x08\x00\xff\x2f\x00')]
 for ch,(name,rows) in enumerate(parts.items()):
  name=name.encode();raw=b'\x00\xff\x03'+vlq(len(name))+name; ev=[]
  for n in rows:
   if n['midi'] is not None:
    ev.extend([(n['start'],1,bytes([0x90|ch,n['midi'],70])),(n['start']+n['duration'],0,bytes([0x80|ch,n['midi'],0]))])
  last=0
  for t,_,msg in sorted(ev):raw+=vlq(t-last)+msg;last=t
  raw+=vlq(end-last)+b'\xff\x2f\x00';chunks.append(chunk(raw))
 path.write_bytes(b'MThd'+struct.pack('>IHHH',6,1,len(chunks),24)+b''.join(chunks))

def main():
 data=json.loads((ROOT/'score_candidates.json').read_text()); parts=collections.defaultdict(list); conflicts=[]; checks=0; aligned=0
 for m in data['measures']:
  measure=m['measure']; onsets=[]
  for p,es in m['parts'].items():
   s=sig(es); ds=durations(p,measure,s); events=[e for e in es if e['kind']!='dot']; assert len(ds)==len(events),(measure,p,s,ds); assert sum(ds)==72,(measure,p,s,ds)
   t=0
   for e,d in zip(events,ds):
    n=e.get('midi_candidate'); assert n is None or 0<=n<=127
    parts[p].append(dict(measure=measure,start=(measure-1)*72+t,duration=d,midi=n,x=e['x'],kind=e['kind']))
    if e['kind']!='measure_rest':onsets.append((e['x'],t,p))
    t+=d
   checks+=1
  # Engraver aligns simultaneous onsets: only test closely matching x positions.
  for i,(x,t,p) in enumerate(onsets):
   for x2,t2,p2 in onsets[i+1:]:
    if p!=p2 and abs(x-x2)<0.35:
     aligned+=1
     if t!=t2:conflicts.append([measure,p,t,p2,t2,round(x,3)])
 end=72*len(data['measures']); tempo=72
 print('checks',checks,'aligned',aligned,'conflicts',len(conflicts));print(*conflicts[:150],sep='\n')
 (ROOT/'rhythm_report.json').write_text(json.dumps(dict(measures=len(data['measures']),measure_part_sums=checks,aligned_pairs=aligned,conflicts=conflicts,source_sha256=data['source_sha256']),indent=2))
 (ROOT/'full_score_events.json').write_text(json.dumps(dict(tempo_bpm=tempo,ticks_per_quarter=24,duration_ticks=end,source_sha256=data['source_sha256'],status='rhythm reconstruction; editorial review pending',parts=parts),indent=2))
 if conflicts:raise SystemExit('Resolve onset conflicts before generating reduction')
 # Four-voice selection: choir replaces strings on the two chorale-only passages;
 # otherwise soprano takes the viola channel when present. Continuo remains bass.
 reduction={f'voice{i}':[] for i in range(4)}
 for m in range(1,len(data['measures'])+1):
  active=any(n['measure']==m and n['midi'] is not None for n in parts['soprano'])
  sources=['soprano','alto','tenor','continuo'] if m in (9,10,11,24,25,26,46) else ['violin1','violin2','soprano' if active else 'viola','continuo']
  for i,p in enumerate(sources):
   reduction[f'voice{i}'].extend({**n,'source_part':p} for n in parts[p] if n['measure']==m)
 # Merge only explicitly reviewed ties (continuo pedal across bars 60–64 is verified visually).
 for name,rows in reduction.items():
  for n in rows:assert n['start']>=0
  assert sum(n['duration'] for n in rows)==end
 # continuo has a tied dotted half pedal from measures 60 to 63 (ends at bar 64 onset if same pitch).
 v=reduction['voice3']; idx=next(i for i,n in enumerate(v) if n['measure']==60)
 assert all(n['midi']==43 and n['duration']==72 for n in v[idx:idx+4]);v[idx]['duration']=288;del v[idx+1:idx+4]
 (ROOT/'four_voice_events.json').write_text(json.dumps(dict(tempo_bpm=tempo,ticks_per_quarter=24,duration_ticks=end,source_sha256=data['source_sha256'],status='draft reduction; ties/accidentals review pending',parts=reduction),indent=2))
 midi_write(ROOT/'bach_full_8_parts_draft.mid',parts,tempo,end)
 midi_write(ROOT/'bach_four_voices_draft.mid',reduction,tempo,end)
 print('PASS reduction, ticks',end)
if __name__=='__main__':main()
