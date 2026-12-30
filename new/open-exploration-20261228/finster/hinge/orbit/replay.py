"""Second reader using native binary rows and the graph on bad nonedges."""
from fractions import Fraction as Q
from itertools import combinations
from pathlib import Path
from collections import Counter
import json
if not __debug__:raise SystemExit("enable assertions")
U=json.loads(Path('../../cross/wide/modes.json').read_text())['signs']
keys=[sum((s<0)<<k for k,s in enumerate(u)) for u in U]
assert len(set(keys))==16
non=[(a,b) for a,b in combinations(sorted(keys),2) if (a^b).bit_count()==4]
nei={a:{b for b in keys if (a^b).bit_count()==4} for a in keys}
assert len(non)==40
for a in keys:
    for b in nei[a]:assert not nei[a]&nei[b]
    for b in set(keys)-nei[a]-{a}:assert len(nei[a]&nei[b])==2
# Every bad edge must meet a high vertex. Enumerate up to three high
# vertices (degree >= 4). Four would require >=12 edges by triangle freeness.
counts=Counter()
for k in range(4):
    for h in combinations(keys,k):
        choices=[e for e in non if any(i in h for i in e)]
        for j in range(4*k-(0 if k<2 else k-1),min(10,len(choices))+1):
            for bad in combinations(choices,j):
                d=Counter(i for e in bad for i in e)
                if any(d[i]<4 for i in h) or any(d[i]>1 for i in d if i not in h):continue
                if any(d[i]==1 and d[r]!=5 for e in bad for i,r in (e,e[::-1])):continue
                buckets={((i^r),i & (31^(i^r))) for i,r in bad}
                if len(buckets)!=j:continue
                assert len(h)<=2 and (len(h)<2 or h[1] in nei[h[0]])
                assert set(bad)==set(choices)
                counts[k]+=1
assert counts=={0:1,1:16,2:40}
print("possible exceptional sets by hub count",sorted(counts.items()))
# Recover the two affine identities of inverse cost from rational probes
# in the span 1, y, t, yt (four coefficients).
for n in (10,16):
    for y in (0,1):
        for t in (0,1):
            U=n*(Q(5,2)+2*y if n==16 else 2+Q(7,5)*y)
            H=n*t
            r=1+Q(7,200)*(U-2*n+H)
            num=H*r/4-Q(7,800)*(n-H)**2
            assert 16*(r-Q(47,50)*num)==(Q(32,625)*(1058+350*y-(2645+1316*y)*t) if n==16 else Q(1,125)*(3645+980*y-(7290+2303*y)*t))
# Hinge obstruction, from two masses and the antipodal distance counts.
a,b=(1+Q(3,2)*Q(160003+u*800,159997)**2 for u in (1,-1))
A=2*a*b/(a+b)
x,y=Q(4,5)-2/a,Q(4,5)-2/b
gain=Q(7,50)*(A-1)**2+A/4-Q(47,50)
margin=Q(7,100)*(x*x+y*y)-(x-y)**2/10
assert Q(40,10**6)<gain<Q(41,10**6) and -Q(61,10**7)<margin<-Q(59,10**7)
for tag,v in (('price gain',gain),('tube margin',margin)):
    assert tag+' '+str(v)+'\n' in Path('check.log').read_text()
s=Q(225,172)
assert 4+Q(43,100)*s*s-Q(9,8)*s>2+Q(50,43)+Q(2,25)
assert Q(43,100)*Q(4,3)-Q(1,2)>Q(7,100)
print("two thresholds, exact boost countertest and conditional split reserves passed")
