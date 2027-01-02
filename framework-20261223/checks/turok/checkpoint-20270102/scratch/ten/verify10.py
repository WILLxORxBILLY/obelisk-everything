"""Recompute the 10 numbers of each walker's last code from its basis (blocks rechecked), and compare with the log.
Also: which of the 10 cells agree for the new pair and for the closest cross pair."""
import json, glob
from steer10 import look, V, RNG, P1, P2, TEN
ok=0; n=0
for fn in sorted(glob.glob('walk10_*.jsonl')):
    last=json.loads(open(fn).read().strip().split('\n')[-1]); r=look(last['basis']); n+=1; ok+=(r is not None and r[1]==last['ten'])
print('walker final codes recomputed, 10 numbers equal to the log: %d of %d'%(ok,n))
rows=[json.loads(l) for l in open('fps.jsonl')]; E=json.load(open('exact.json'))
a=[E[0].get(c,0) for c in TEN]; b=next([e.get(c,0) for c in TEN] for e,r in zip(E,rows) if r['pattern']==P2 and r['A8']==886 and r['t']==63120)
print('new pair, cells equal: %s'%[int(x==y) for x,y in zip(a,b)])
pts={P1:[tuple(v) for v in V[P1]],P2:[tuple(v) for v in V[P2]]}
for fn in sorted(glob.glob('walk10_*.jsonl')):
    for l in open(fn): r=json.loads(l); pts[r['pattern']].append(tuple(r['ten']))
d,x,y=min((sum(abs(p-q)/r for p,q,r in zip(x,y,RNG)),x,y) for x in set(pts[P1]) for y in set(pts[P2]))
print('closest cross pair (distance %.4f), cells equal: %s'%(d,[int(p==q) for p,q in zip(x,y)]))
print('closest cross pair, A8-type check: scaled gap per cell: %s'%['%.4f'%(abs(p-q)/r) for p,q,r in zip(x,y,RNG)])
