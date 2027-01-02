"""All codes seen (120 sampled + every code kept by the walkers): closest cross pair in the 10 numbers, and exact matches."""
import json, glob
from steer10 import V, RNG, P1, P2
pts={P1:[tuple(v) for v in V[P1]],P2:[tuple(v) for v in V[P2]]}
for fn in sorted(glob.glob('walk10_*.jsonl')):
    for l in open(fn): r=json.loads(l); pts[r['pattern']].append(tuple(r['ten']))
A=set(pts[P1]); B=set(pts[P2])
best=min((sum(abs(a-b)/r for a,b,r in zip(x,y,RNG)),x,y) for x in A for y in B)
print('distinct 10-vectors: %d and %d; exact matches across the patterns: %d'%(len(A),len(B),len(A&B)))
print('closest cross pair: scaled distance %.4f; cells that differ %d of 10'%(best[0],sum(a!=b for a,b in zip(best[1],best[2]))))
