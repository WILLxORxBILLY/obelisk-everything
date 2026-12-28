"""Two shortest-period controls. All command positions and low-byte targets unchanged except the specified flat relabeling and induced transport."""
from pathlib import Path
from collections import Counter
from fractions import Fraction as Q
import sys
if not __debug__:
    raise RuntimeError('Assertions required')
print('Python',sys.version.split()[0])
f=list(map(int,Path(__file__).with_name('flat.txt').read_text().split()))
assert len(f)==2048
tags=[t//8 for t in range(2048)]
tags[563],tags[571]=tags[571],tags[563]

for u,v,dev in [(24,123,1619),(270,208,1021)]:
    offset=[0]*286
    rows=[]
    for t,i in enumerate(f+[{u:v,v:u}.get(r,r) for r in f]):
        j=286+t%8
        k=t%2048
        rows.append((i,j,(256 if t==0 else 0)^offset[i]^tags[k]))
        offset[i]^=tags[k]^tags[k-8]
    assert not any(offset)
    # 0 and 3 lie on the different original half-word cycles, not
    # necessarily in different colors. Find representatives independently.
    P=list(range(294))
    for i,j,d in rows:
        P[i],P[j]=P[j],P[i]
    visited=set()
    reps=[]
    for a in range(294):
        if a in visited:
            continue
        reps.append(a)
        j=a
        while j not in visited:
            visited.add(j)
            j=P[j]
        assert j==a and len(visited)==147*len(reps)
    assert len(reps)==2
    for a in reps:
        position,rank=a,0
        flat=[0]*286
        curved=Counter()
        for n in range(294):
            if n==147:
                assert (position,rank)==(a,256)
            for i,j,d in rows:
                if position<286:
                    flat[position]+=1
                else:
                    curved[position,rank]+=1
                if position==i:
                    position,rank=j,rank^d
                elif position==j:
                    position,rank=i,rank^d
        assert (position,rank)==(a,0)
        assert len(curved)==4096 and set(curved.values())=={8}
        assert all(flat[i]==4096 for i in range(286) if i not in (u,v))
        assert sorted((flat[u],flat[v]))==[4096-2*dev,4096+2*dev]
        total=sum(flat)+sum(curved.values())
        depth=Q(sum(flat[:269])-sum(flat[269:]),total)
        U=Q(sum(curved.values()),total)
        assert U==Q(4,147)
        assert (depth==Q(6,7))==((u<269)==(v<269))
        assert (64*U==3*(U+depth**2)**2)==((u<269)==(v<269))
        print("Conjugate",u,v,"start",a,"named visits",flat[u],flat[v],
              "flat/word",Q(flat[u],8),Q(flat[v],8),"d",depth,"U",U)
print("PASS")
