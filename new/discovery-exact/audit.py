"""Recheck joint budgets, all exit counts and the exact potential at each warm start."""
from physical import check,parse,D,save
from fractions import Fraction as Q
from collections import Counter
from pathlib import Path
import json,sys
name='plan'
check(name,True)
data,trees,labels=parse(name)
lines=(D/('final.cost')).read_text().splitlines()
gain,scale,cold=map(Q,lines[0].split())
bias={int(x):int(y)/scale for x,y in (l.split() for l in lines[1:])}
assert list(trees)==[0,*bias]
bias[0]=cold/(270*scale)-gain
transitions=json.loads((D/'matrix.json').read_text())
rows={};joint={}
for r,tree in trees.items():
    counts=Counter()
    def walk(u,t,b):
        assert t+b<=24+(r==0)
        if u is None:
            counts[b,t]+=1
        elif u[0]<0:walk(u[1],t+1,b)
        else:
            if u[1] is not None:walk(u[1],t,b+1)
            walk(u[2],t,b+1)
    walk(tree,0,0)
    assert sum(counts.values())==270 and sum(b*n for (b,t),n in counts.items())>=3105
    assert counts[19,5+(r==0)]>=1
    joint[r]=[[b,t,k] for (b,t),k in sorted(counts.items())]
for f,(r,_,_) in data.items():
    agg=Counter()
    for j,c in transitions[str(f)].items():agg[data[int(j)][0]]+=c
    v=[agg[k] for k in trees if k]
    assert sum(v)==270 and rows.setdefault(r,v)==v
    cost=sum(t*n for b,t,n in joint[r])
    assert cost+sum(bias[k]*n for k,n in agg.items())==270*(gain+bias[r])
out=dict(gain=str(gain),bias={k:str(bias[k]) for k in trees},joint=joint,counts=rows)
save('verified.json',out)
old=Q(json.loads(Path('../discovery-budget/evidence/verified6.json').read_text())['gain'])
print('mean',float(gain),'cold bias',float(bias[0]),'min',float(min(bias.values())),'max',float(max(bias.values())))
print('improvement',float(old-gain),'relative',float(1-gain/old))
print('uses beyond five in warm templates',sum(n for k in joint if k for b,t,n in joint[k] if t>5))
print('warm pooled max total',max(t+b for k in joint if k for b,t,n in joint[k]))
print('warm max readings and turns',max(b for k in joint if k for b,t,n in joint[k]),max(t for k in joint if k for b,t,n in joint[k]))
print('warm min and max read sum',min(sum(n*b for b,t,n in joint[k]) for k in joint if k),max(sum(n*b for b,t,n in joint[k]) for k in joint if k))
