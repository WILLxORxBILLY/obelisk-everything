"""Enumerate full affine cubes once, at their least point, then count their parallel translates."""
from collections import Counter
from pathlib import Path
import json,itertools,sys
A=set(json.load(open('encoder/one.json'))['keys'])
H=Counter()
for x in sorted(A):
    B=sorted(z^x for z in A if z>x)
    for i,a in enumerate(B):
        C=[b for b in B[i+1:] if b^x^a in A and b^a>b and b^x^a>x]
        for j,b in enumerate(C):
            for c in C[j+1:]:
                if min(c^b,c^b^a)>c and min(x^c^b,x^c^b^a)>x and x^c^b in A and x^c^b^a in A:
                    H[a,b,c]+=1
hist=Counter()
for (a,b,c),k in H.items():
    if k<6:continue
    U=Counter(min(x,x^a,x^b,x^c,x^a^b,x^a^c,x^b^c,x^a^b^c) for x in A)
    assert list(U.values()).count(8)==k
    hist[k,list(U.values()).count(7)]+=1
print('full cubes',sum(H.values()),'directions',len(H),'six or more',sum(hist.values()))
print('max dense under cap',max(i+j for i,j in hist if i<=17))
assert not any(i<=17 and i+j>=21 for i,j in hist)
for (i,j),n in sorted(hist.items()):print(i,j,n)
