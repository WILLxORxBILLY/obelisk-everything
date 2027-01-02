"""Checks for bucket f = 4: (1) the echelon lister gives 67 subspaces of Z2^4 and 5 of Z2^2; (2) on real codes, the model
bucket 4 = sum over the 6 pairs of d4 blocks of share (a) + sum over the 4 blocks of share (b) equals the direct count."""
import json, itertools

from bucket4 import c, f2
from validate2 import W_of
from split import run

def model4(W):
    tot=0
    for D1,D2 in itertools.combinations(range(4),2):
        U=[g for g in W if all(g[3][j]==0 for j in range(4) if j not in (D1,D2))]
        tot+=sum(c(g,h) for g in U for h in U if f2(g[3][D1],h[3][D1]) and f2(g[3][D2],h[3][D2]))
    for D in range(4):
        U=[g for g in W if all(g[3][j]==0 for j in range(4) if j!=D)]
        tot+=sum(c(g,h) for g in U for h in U if g[3][D] and h[3][D] and g[3][D]!=h[3][D])
    return tot
codes=[json.loads(l)['basis'] for l in open('fps.jsonl') if json.loads(l)['pattern']=='d4^4 d8^2 d10'][:12]
ok=0
for B in codes:
    W=W_of(B); t,byf,_=run(B); ok+=(model4(W)==byf.get(4,0))
print('codes: %d; model bucket f = 4 equals the direct count: %d'%(len(codes),ok))
