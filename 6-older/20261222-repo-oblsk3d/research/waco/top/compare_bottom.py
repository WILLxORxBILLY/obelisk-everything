#!/usr/bin/env python3
"""Apply top's explicit sector-shadow probe to bottom's existing coordinate map."""
import json,math
from pathlib import Path
p=Path(__file__).resolve().parent
b=json.loads((p.parent/'bottom'/'MAP.json').read_text()); t=json.loads((p/'MAP.json').read_text())
def vol(cells,lo=0.,hi=1.):
    width=math.pi/6; angles={0.,2*math.pi}
    for c in cells:
        a=math.radians(c['theta_degrees']); angles|={(a-width)%(2*math.pi),(a+width)%(2*math.pi)}
    angles=sorted(angles); heights=sorted({lo,hi}|{c['h'] for c in cells if lo<c['h']<hi}); v=0.
    for a,z in zip(angles,angles[1:]):
        mid=(a+z)/2
        for l,u in zip(heights,heights[1:]):
            d=max((c['d'] for c in cells if c['h']>=(l+u)/2 and abs((mid-math.radians(c['theta_degrees'])+math.pi)%(2*math.pi)-math.pi)<=width),default=0.)
            v+=(z-a)*(d*((u-l)-(u*u-l*l)/2)+d*d*(u-l)/2)
    return v
prev=None
for i,row in enumerate(b['moments']):
    cells=[c for c in row['cells'] if c.get('h') is not None]; statuses={}
    for c in row['cells']: statuses[c['status']]=statuses.get(c['status'],0)+1
    bands=[vol(cells,0,.33),vol(cells,.33,.66),vol(cells,.66,1.)]; g=sum(bands)
    direction='baseline' if prev is None else ('up' if g>prev+1e-10 else 'down' if g<prev-1e-10 else 'same')
    print(row['id'], ' '.join(f'{x:.6f}' for x in bands),f'{g:.6f}',direction,'top',t['moments'][i]['conditional_gap']['direction'],'states',statuses)
    prev=g
    for key in ('C01','C03','C05','C06','C10','C13','C14','C20','C21'):
        v=next((c for c in row['cells'] if c['cell_id']==key),None)
        if v: print(' ',key,v['status'],tuple(v.get(k) for k in ('h','theta_degrees','d')))
