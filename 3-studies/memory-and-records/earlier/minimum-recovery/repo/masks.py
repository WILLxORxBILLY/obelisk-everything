"""Enumerate projections of the six rows checked in Locked.lean."""
import csv, itertools as it, json, re
from pathlib import Path
here=Path(__file__).resolve().parent
lean=(here/'Locked.lean').read_text().split('theorem rows :')[1].split(':= by')[0]
rows=[tuple(x=='True' for x in re.findall('True|False',line)) for line in lean.splitlines() if 'row ' in line]
assert len(set(rows))==6 and all(len(x)==6 for x in rows)
letters='AIGECK'
ts=['ObeliskV6.Bridges.FormBoundary.'+k+'_iff' for k in ('pointA','interior','interface','exterior','inCone','isCell')]
with (here/'dependencies.tsv').open() as f:
    deps={a:{a}|(set(b.split(','))-{''}) for a,*_,b in list(csv.reader(f,delimiter='\t'))[1:]}
out=[]
for n in range(7):
    for pick in it.combinations(range(6),n):
        if len(set(tuple(row[i] for i in pick) for row in rows))!=6: continue
        selected=[ts[i] for i in pick]
        full=set.union(*(deps[k] for k in selected))
        out.append(dict(mask=''.join(letters[i] for i in pick),size=n,total=len(full),
                        chosen=selected,helpers=sorted(full-set(selected))))
        print(out[-1]['mask'],n,len(full),len(full)-n)
assert {b['mask'] for b in out if b['size']==4}=={'AECK','IECK'}
assert min(b['total'] for b in out)==19
(here/'masks.json').write_text(json.dumps(out,indent=1)+'\n')
best=out[0]
b=set(best['chosen']+best['helpers'])
algebra=set.union(*(deps['ObeliskV6.Forms.BinaryForm.'+k] for k in ('posDef_iff','psd_iff')))
all_six=set.union(*(deps[k] for k in ts))
print('Extra for exact statements:',sorted(algebra-b))
print('Rebuilt proof graph:',len(algebra|b),'existing theorems + 2 rebuilt')
print('Bypassed names:',sorted(all_six-(algebra|b)))
assert (algebra|b)<=all_six and len(algebra|b)==21
starts=[]
for n in range(7):
    for pick in it.combinations(range(6),n):
        closure=set().union(*(deps[ts[i]] for i in pick))
        available={letters[i] for i,t in enumerate(ts) if t in closure}
        if any(set(r['mask'])<=available for r in out):
            starts.append((n,len(closure),''.join(letters[i] for i in pick)))
assert min(starts)==(3,19,'ACK')
print('Smallest entry lists when reachable answers also count:',sorted(s for s in starts if s[0]==3))
