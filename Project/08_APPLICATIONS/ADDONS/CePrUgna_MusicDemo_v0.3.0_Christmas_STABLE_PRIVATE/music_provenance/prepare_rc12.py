from pathlib import Path
import json,struct,math,re,hashlib
R=Path(__file__).parent
profile=json.loads((R/'PROFILE.json').read_text())
s=json.loads((R/'four_voice_events.json').read_text()); assert hashlib.sha256((R/'IMSLP563034_Vasa_2018_original.pdf').read_bytes()).hexdigest()==s['source_sha256']
s['tempo_bpm']=profile['tempo_bpm']
ms=lambda t:round(t*60000/s['tempo_bpm']/s['ticks_per_quarter'])
notes=sorted([dict(onset=ms(n['start']),duration=ms(n['start']+n['duration'])-ms(n['start']),freq_mhz=round(440000*2**((n['midi']-69)/12)),voice=i) for i,rows in enumerate(s['parts'].values()) for n in rows if n['midi'] is not None],key=lambda n:(n['onset'],n['voice']))
prev=-1;skew=0
for n in notes:
 t=max(n['onset'],prev+1);skew=max(skew,t-n['onset']);n['onset']=t;prev=t
 assert 20<=n['duration']<=15000 and 20000<=n['freq_mhz']<=20000000
batches=[];i=0
while i<len(notes):
 start=i;first=notes[i]['onset'];i+=1
 while i<len(notes) and i-start<7 and notes[i]['onset']-first<=720:i+=1
 batches.append(dict(dispatch_slot=first//360+(3 if batches else 0),notes=notes[start:i]))
assert len(batches)<=252 and len(notes)<=2048
payload=bytearray();meta=bytearray();accepted=0
for j,b in enumerate(batches):
 off=len(payload);ns=b['notes'];accepted+=len(ns)
 for n in ns:payload+=struct.pack('<IIHBB',n['onset'],n['freq_mhz'],n['duration'],88,n['voice'])
 meta+=struct.pack('<HBHH',off,len(ns),batches[j+1]['dispatch_slot'] if j+1<len(batches) else 65535,accepted)
end=max(n['onset']+n['duration'] for n in notes);threshold=math.ceil((end+1800+500)/360)
M=R/'module';(M/'score_packed_notes.bin').write_bytes(payload);(M/'score_packed_meta.bin').write_bytes(meta)
for i in range(4):(M/f'program_wave_voice{i}_s8.bin').write_bytes((R/'generated'/f'program_wave_voice{i}_s8.bin').read_bytes())
p=M/'MUSICDEMO.cepr';src=(M/'MUSICDEMO.template.cepr').read_text();src=src.replace('ARRAY SCORE BYTE 16644 0',f'ARRAY SCORE BYTE {len(payload)} 0').replace('ARRAY META BYTE 1561 0',f'ARRAY META BYTE {len(meta)} 0').replace('VAR TOTAL_BATCH U16 223',f'VAR TOTAL_BATCH U16 {len(batches)}').replace('VAR EXPECTED U16 1387',f'VAR EXPECTED U16 {len(notes)}').replace('IF EQ NEXT_BATCH 223','IF EQ NEXT_BATCH TOTAL_BATCH').replace('IF LT 606 TIMER_TICKS',f'IF LT {threshold} TIMER_TICKS').replace('MUSICDEMO RC13 - AUTO DISPLAY / MULTIVOICE WAVE / FULL SCORE','MUSICDEMO 0.3.0 BACH RC12 - SOLEMN 62 BPM')
src=src.replace('IF LT 500 PROGRESS_X',f'IF LT {threshold} PROGRESS_X').replace('SET PROGRESS_X 500',f'SET PROGRESS_X {threshold}').replace('MUL PROGRESS_X 120',f'MUL PROGRESS_X {60000//threshold}')
src=src.replace(f'MUL PROGRESS_X {60000//threshold}',f'IF EQ PROGRESS_X {threshold}\n        SET PROGRESS_X 60000\n    ELSE\n        MUL PROGRESS_X {60000//threshold}\n    END')
for i in range(4):
 for key,old in [('VOLUME',255),('ATTACK',5),('RELEASE',5)]:
  kind='BYTE' if key=='VOLUME' else 'U16'
  src=src.replace(f'VAR V{i}_{key} {kind} {old}',f'VAR V{i}_{key} {kind} {profile[key.lower()][i]}')
assert 'AmigaBASIC' not in src and 'IF EQ NEXT_BATCH TOTAL_BATCH' in src
p.write_text(src)
result=dict(notes=len(notes),batches=len(batches),note_bytes=len(payload),meta_bytes=len(meta),max_skew_ms=skew,long_notes=sum(n['duration']>2000 for n in notes),max_duration_ms=max(n['duration'] for n in notes),end_ms=end,timer_threshold=threshold,stop_tick=threshold+1)
(R/'PACK_REPORT.json').write_text(json.dumps(result,indent=2)+'\n');print(result)
