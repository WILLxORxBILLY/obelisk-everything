"""Extend the recurrence to include every dependent nonconstant binary sensor explicitly."""
import runpy
from collections import Counter
from itertools import product
d=runpy.run_path("protocol.py")
globals().update({k:v for k,v in d.items() if not k.startswith('_')})
D={(a,b,0):masks(a,b)for a in range(1,64)for b in range(64)if b<(a^b)}
# Hit against miss is b=0. Also include L against {H,M}, and H against {L,M}.
for (a,b,_),(l,h,m) in list(D.items()):
    if b:
        D[a,b,1]=(l,h|m,0)
        D[a,b,2]=(h,l|m,0)
assert len(D)==5922 and not solve(tuple(D.values()),2)
print('5922 normalized tests including all binary coarsenings, depth two excluded')
pairs=[(1<<i)|(1<<j)for i,j in product(range(28),repeat=2) if T[i] and not T[j]]
for r,V in enumerate(spaces()):
    if r<2:continue
    hist=Counter()
    for v in V:
        cuts=[D[a,b,c]for a in v for b in v for c in range(3) if (a,b,c) in D]
        if any(not any(child(c,m)for m in cuts)for c in pairs):hist[0]+=1;continue
        depth=solve(cuts,27)
        hist[depth or 0]+=1
        if depth==3:assert sorted(v)==[0,5,8,13,51,54,59,62]
    print('rank',r,sorted(hist.items()))
    assert hist==({0:651}if r==2 else {0:1387,3:1,4:3,6:4})
v=[0,13,19,30,39,42,52,57];cuts=[D[a,b,c]for a in v for b in v for c in range(3) if (a,b,c)in D]
assert all(any(child(c,m) for m in cuts)for c in pairs)
assert all(not child(74,m) for m in cuts)
print('all 96 opposite pairs separable, mixed set {1,3,6} fails')
for s in (1,3):
    for i in ([0] if s==1 else [1]):
        for j in invariant()[i]:
            for p in frames[j]:
                if move(i,p)==s:assert move(s,p)==s
print('0 to 1 and 1 to 3: entering actor stalls next state')
for r,vs in enumerate(spaces()):
    if r<2:continue
    count=0
    for v in vs:
        X=[{tuple(pair(a,p)for a in v)for p in f}for f in frames]
        count+=all(not (X[i]<=X[j]or X[j]<=X[i])for i in range(28)for j in range(28)if T[i] and not T[j])
    assert count=={2:0,3:64}[r]
    print('full signature recurrent tag banks rank',r,count)
