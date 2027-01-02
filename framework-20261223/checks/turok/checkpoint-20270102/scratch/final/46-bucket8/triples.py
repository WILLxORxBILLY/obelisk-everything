"""Real codes: case (ii) share of each triple of d4 blocks, mod 16; and cases (i), (iii) totals mod 16."""
import json, itertools
from validate8 import W_full
from bucket8 import c, f4
from bucket4 import f2
codes=[json.loads(l)['basis'] for l in open('fps.jsonl') if json.loads(l)['pattern']=='d4^4 d8^2 d10'][:10]
for B in codes:
    W=W_full(B); E=[g for g in W if g[1]<=1 and g[2]<=1]; sh=[]
    for tri in itertools.combinations(range(4),3):
        U=[g for g in E if all(g[3][j]==0 for j in range(4) if j not in tri)]
        sh.append(sum(c(g,h) for g in U for h in U if all(f2(g[3][j],h[3][j]) for j in tri))%16)
    print('case (ii) shares per triple mod 16:',sh)
