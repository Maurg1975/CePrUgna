"""Independent adaptation of the CC BY 4.0 Vasa-derived four-voice score.
Only adjacent dotted-eighth/sixteenth patterns in violin II are simplified.
No legacy demo consulted. Preserve pitch/onset of first note, all other parts and timing.
"""
from pathlib import Path
import json,copy,collections,hashlib
from reconstruct import midi_write
R=Path(__file__).parent
s=json.loads((R/'four_voice_events_rc10.json').read_text()); out=copy.deepcopy(s)
assert hashlib.sha256((R/'IMSLP563034_Vasa_2018_original.pdf').read_bytes()).hexdigest()==s['source_sha256']
rows=s['parts']['voice1']; result=[]; changes=[]; i=0
while i<len(rows):
 a=rows[i]; b=rows[i+1] if i+1<len(rows) else None
 if b and a['source_part']==b['source_part']=='violin2' and a['midi'] is not None and b['midi'] is not None and a['duration']==18 and b['duration']==6 and a['start']+18==b['start'] and a['measure']==b['measure'] and a['start']%24==0:
  result.append({**a,'duration':24}); changes.append(dict(measure=a['measure'],start=a['start'],sustained_midi=a['midi'],omitted_midi=b['midi'],omitted_start=b['start'],omitted_duration=6));i+=2
 else: result.append(a.copy());i+=1
out['parts']['voice1']=result;out['tempo_bpm']=66;out['status']='RC11 independent accompaniment simplification, approved pilot pattern B; musical review pending'
assert len(changes)==179 and sum(c['measure']<=12 for c in changes)==25
for v,ns in out['parts'].items():
 assert all(n['start']==(ns[i-1]['start']+ns[i-1]['duration'] if i else 0) for i,n in enumerate(ns))
 assert sum(n['duration'] for n in ns)==5112
 if v!='voice1':assert ns==s['parts'][v]
# Compare simultaneous pitch classes during changed tails. This is diagnostic only:
# a second/tritone is not automatically a harmonic error in tonal counterpoint.
def timeline(part):
 t=[None]*5112
 for n in part:t[n['start']:n['start']+n['duration']]=[n['midi']]*n['duration']
 return t
others=[timeline(s['parts'][v]) for v in ('voice0','voice2','voice3')]
metrics=collections.Counter(); flagged=[]
for c in changes:
 new=old=0
 for t in range(c['omitted_start'],c['omitted_start']+6):
  for p in others:
   if p[t] is None:continue
   old+=int((c['omitted_midi']-p[t])%12 in (1,2,6,10,11));new+=int((c['sustained_midi']-p[t])%12 in (1,2,6,10,11))
 metrics['old_interval_ticks']+=old;metrics['new_interval_ticks']+=new
 if new>old:flagged.append(dict(**c,old_interval_ticks=old,new_interval_ticks=new))
report=dict(status='PASS',scope='Structural checks; interval screen is descriptive, not musicological approval',pairs_modified=len(changes),first_12_measures=sum(c['measure']<=12 for c in changes),notes_before=sum(n['midi'] is not None for ns in s['parts'].values() for n in ns),notes_after=sum(n['midi'] is not None for ns in out['parts'].values() for n in ns),duration_ticks=5112,unchanged_voices=['voice0','voice2','voice3'],interval_screen=dict(metrics),pairs_with_increased_interval_score=len(flagged),flagged=flagged,changes=changes)
(R/'four_voice_events.json').write_text(json.dumps(out,indent=2)+'\n');(R/'ARRANGEMENT_REPORT.json').write_text(json.dumps(report,indent=2)+'\n');midi_write(R/'bach_four_voices_draft.mid',out['parts'],66,5112)
print({k:v for k,v in report.items() if k not in ('changes','flagged')})
