"""Real codes: L' = classes with d10 of kind E and both d8 parts E0.  |L'|, |Z| (d4 parts all zero), |Z_m| (d4 parts zero
except block m), |S3| (exactly three d4 blocks split) and its value mod 4; and the formula |S3| = -C (mod 4)."""
import json
from validate8 import W_full
codes=[json.loads(l)['basis'] for l in open('fps.jsonl') if json.loads(l)['pattern']=='d4^4 d8^2 d10'][:20]
for B in codes:
    W=W_full(B); L=[g for g in W if g[1]==0 and g[2]==0]
    Z=[g for g in L if g[3]==(0,0,0,0)]
    Zm=[len([g for g in L if all(g[3][j]==0 for j in range(4) if j!=m)]) for m in range(4)]
    S3=sum(1 for g in L if sum(1 for p in g[3] if p)==3); C=sum(Zm)
    print('|L\'| %3d  |Z| %d  |Z_m| %s  |S3| %3d (mod 4: %d)  -C mod 4: %d'%(len(L),len(Z),Zm,S3,S3%4,(-C)%4))
