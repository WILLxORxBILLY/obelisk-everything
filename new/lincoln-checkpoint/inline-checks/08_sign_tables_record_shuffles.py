# All 64 sign tables on four open ways: the 8 shuffles keeping the record's pairing move a ring of three to all 4; signatures.
import itertools, numpy as np
pairs=list(itertools.combinations(range(4),2)); tri=list(itertools.combinations(range(4),3))
keep=[p for p in itertools.permutations(range(4)) if {frozenset({p[0],p[1]}),frozenset({p[2],p[3]})}=={frozenset({0,1}),frozenset({2,3})}]
orb={frozenset(p[i] for i in tri[0]) for p in keep}; print('perms keeping the record pairing {01|23}:',len(keep),'; orbit of a ring of three under them:',len(orb),'of 4')
from collections import Counter; c=Counter()
for s in itertools.product([1,-1],repeat=6):
    M=np.zeros((4,4))
    for (i,j),v in zip(pairs,s): M[i,j]=M[j,i]=v
    ev=np.linalg.eigvalsh(M); pos=(ev>1e-9).sum(); neg=(ev<-1e-9).sum()
    alike=len({M[a,b]*M[b,c_]*M[a,c_] for a,b,c_ in tri})==1
    odd=None
    if alike:
        w,V=np.linalg.eigh(M); k=np.argmin(w) if pos==3 else np.argmax(w); odd=tuple(np.round(np.abs(V[:,k])*2,3))
    c[(alike,pos,neg,odd)]+=1
for k,v in sorted(c.items(),key=str): print(k,v)
# OUTPUT (as printed):
# perms keeping the record pairing {01|23}: 8 ; orbit of a ring of three under them: 4 of 4
# (False, 2, 2, None) 48
# (True, 1, 3, (1.0, 1.0, 1.0, 1.0)) 8
# (True, 3, 1, (1.0, 1.0, 1.0, 1.0)) 8
# NOTE: Finster showed the 8 shuffles include the exchange of thing and record; without it only 4 remain and 2+2 tables pass.
