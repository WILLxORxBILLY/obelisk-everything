#!/usr/bin/env python3
import json,math,hashlib
from pathlib import Path
p=Path(__file__).resolve().parent
source=p.parent/'bottom'/'MAP.json'; raw=source.read_bytes(); j=json.loads(raw)
bands={'lower':(0,1/3),'middle':(1/3,2/3),'upper':(2/3,1)}
sectors=['global','output','local','input']; out=[]
for m in j['moments']:
 grid={b:{s:0.0 for s in sectors} for b in bands}
 winners={}
 for b,(lo,hi) in bands.items():
  for n,s in enumerate(sectors):
   ps=[c for c in m['placements'] if lo<=c['h']<hi and int(((c['theta_deg']+45)%360)//90)==n]
   if not ps: continue
   c=max(ps,key=lambda x:1-x['h']+x['d']); R=1-c['h']+c['d']; start=max(lo,1-R)
   if start<hi: grid[b][s]=math.pi/4*(R*R*(hi-start)-((1-start)**3-(1-hi)**3)/3)
   winners[b+'/'+s]=c['cell_id']
 bs={b:sum(grid[b].values()) for b in bands}; ss={s:sum(grid[b][s] for b in bands) for s in sectors}; total=sum(bs.values())
 prev=out[-1] if out else None
 def direction(x):return 'up' if x>1e-10 else 'down' if x< -1e-10 else 'same'
 item={'id':m['id'],'gap':total,'band_gaps':bs,'sector_gaps':ss,'controlling_cells':winners,'count':len(m['placements']),'delta':None if prev is None else total-prev['gap'],'band_delta':None if prev is None else {b:bs[b]-prev['band_gaps'][b] for b in bands},'sector_delta':None if prev is None else {s:ss[s]-prev['sector_gaps'][s] for s in sectors},'direction':'baseline' if prev is None else direction(total-prev['gap'])}
 out.append(item)
res={'source':'../bottom/MAP.json','source_sha256':hashlib.sha256(raw).hexdigest(),'drawing':'Same explicitly non-adopted sector-column diagnostic as top/MAP.json; same bands and nearest-cardinal sector tie convention; not tent. Applied to bottom original coordinates, not a matched map.','moments':out}
(p/'BOTTOM-SECTOR-COMPARISON.json').write_text(json.dumps(res,indent=2)+'\n')
for x in out:
 print(x['id'],f"{x['gap']:.6f}",x['direction'],'' if x['delta'] is None else f"{x['delta']:+.6f}",'bands',None if x['band_delta'] is None else {k:round(v,6) for k,v in x['band_delta'].items()},'sectors',None if x['sector_delta'] is None else {k:round(v,6) for k,v in x['sector_delta'].items()})
print('source sha256',res['source_sha256'])
