"""(1) For all 16 possible F and every passing coset that splits exactly d4 blocks 0, 1, 2: T = 8 mod 16 exactly when both
d8 parts are of kind E0.  (2) Real codes: the number of the code's cosets (d10 of kind E) with both d8 parts E0 that split
exactly three d4 blocks is even."""
import itertools, collections, json
from bucket8 import FS, adm, add, c
from validate8 import W_full
parts=lambda q:tuple(((q>>(2*j))&3) if j<3 else 0 for j in range(4))
ok=True; n=0
for F in FS:
    rep=lambda x:min(add(g,x) for g in F)
    for q in range(1,64):
        if not all(parts(q)[j] for j in range(3)): continue
        seen=set()
        for e10,ka,kb,s in itertools.product((0,1),(0,1),(0,1),range(64)):
            x=(e10,ka,kb,parts(q),s)
            if not all(adm(add(g,x)) for g in F): continue
            r=rep(x)
            if r in seen: continue
            seen.add(r); n+=1
            T8=sum(c(g,g) for g in (add(h,r) for h in F))%16==8
            if T8!=(r[1]==0 and r[2]==0): ok=False
print('three-split cosets over all F: %d; T = 8 mod 16 exactly when both d8 parts are E0: %s'%(n,ok))
codes=[json.loads(l)['basis'] for l in open('fps.jsonl') if json.loads(l)['pattern']=='d4^4 d8^2 d10'][:20]
counts=[]
for B in codes:
    W=W_full(B)
    # classes -> cosets of F: count classes, then divide by |F|
    F=[g for g in W if g[1]<=1 and g[2]<=1 and g[3]==(0,0,0,0)]
    m=sum(1 for g in W if g[1]==0 and g[2]==0 and sum(1 for p in g[3] if p)==3)
    counts.append(m//len(F))
print('real codes: such cosets per code: %s; all even: %s'%(counts,all(x%2==0 for x in counts)))
