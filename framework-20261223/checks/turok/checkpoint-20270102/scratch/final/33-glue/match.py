"""Read glue.jsonl: for each pattern, the distinct fingerprints (pairs of weight-4 and weight-8 words) found; matches across the
two patterns; for each match, compare pairs of nonzero words up to weight 12 and the signed three-word counts, exactly."""
import json, collections, numpy as np, sympy as sp
from build48 import pc
import allcodes_lib as al
rows=[json.loads(l) for l in open('glue.jsonl')]
done={p:sum(1 for r in rows if r['pattern']==p) for p in ('d4^4 d8^2 d10','d6^4 e7^2')}
ok=[r for r in rows if r['basis']]
fps={p:{} for p in done}
for r in ok:
    key=tuple(sorted(r['fp'].items())); fps[r['pattern']].setdefault(key,r)
for p in done:
    a8=collections.Counter(r['fp'].get('8,8,8',0) for r in ok if r['pattern']==p)
    print('%-15s attempts %d, codes built %d, distinct fingerprints %d; weight-8 counts: %s'%(p,done[p],sum(1 for r in ok if r['pattern']==p),len(fps[p]),sorted(a8.items())))
A8common=sorted({r['fp'].get('8,8,8',0) for r in ok if r['pattern']=='d4^4 d8^2 d10'}&{r['fp'].get('8,8,8',0) for r in ok if r['pattern']=='d6^4 e7^2'})
print('weight-8 counts found for both patterns: %s'%A8common)
common=set(fps['d4^4 d8^2 d10'])&set(fps['d6^4 e7^2'])
print('fingerprints (all pairs of weight-4 and weight-8 words) found for both patterns: %d'%len(common))
def details(B):
    D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    w=pc(D); wd=np.bincount(w,minlength=49); L=D[(w>0)&(w<=12)]; lw=pc(L).astype(np.int64); H=np.zeros(49**3,np.int64)
    for s in range(0,len(L),2000):
        X=L[s:s+2000]; H+=np.bincount(((lw[s:s+2000,None]*49+lw[None])*49+pc(X[:,None]&L[None]).astype(np.int64)).ravel(),minlength=len(H))
    W4=[int(x) for x in D[w==4]]; ws=[frozenset(i for i in range(48) if x>>i&1) for x in W4]; A4,P2,cl=al.data(ws)
    return wd,H,al.S(cl),cl
for key in sorted(common)[:3]:
    ra,rb=fps['d4^4 d8^2 d10'][key],fps['d6^4 e7^2'][key]; da,db=details(ra['basis']),details(rb['basis'])
    print('match (seeds %d and %d): same weight counts %s; pairs up to weight 12, kinds that differ: %d; signed three-word counts equal: %s; same three-word data: %s'%(
        ra['seed'],rb['seed'],(da[0]==db[0]).all(),int((da[1]!=db[1]).sum()),sp.simplify(da[2]-db[2])==0,da[3]==db[3]))
