"""Verify the stronger squared score and the earlier identities."""
from itertools import permutations, product
from fractions import Fraction as F
from collections import Counter
from math import log
import json
def check(n,weights):
    P=list(permutations(range(n)))
    idx=range(n)
    law={p:F(w,sum(weights)) for p,w in zip(P,weights) if w}
    m=[[sum(v for p,v in law.items() if p[i]==j) for j in idx] for i in idx]
    measured=Counter()
    reveal=0.
    for order in P:
        for p,prob in law.items():
            used=set()
            for t,i in enumerate(order):
                M=1-sum(m[i][j] for j in used)
                reveal+=float(prob)*log(M/m[i][p[i]])/len(P)
                for r in order[:t]:
                    for k in idx:
                        if k!=p[r]:
                            # Conditional expectation tower. Replace u by actual indicator.
                            measured[i,r,k,p[r]]+=6*prob*(M*(p[i]==k)-m[i][k]*(k not in used))/len(P)
                used.add(p[i])
    H=-sum(float(x)*log(x) for x in law.values())
    for i,r in permutations(idx,2):
        for k,j in permutations(idx,2):
            q=sum(v for p,v in law.items() if p[i]==k and p[r]==j)
            e=(1-m[i][j])*q-m[i][k]*m[r][j]
            f=(1-m[r][k])*q-m[i][k]*m[r][j]
            assert measured[i,r,k,j]==e
            assert measured[r,i,j,k]==f
            assert (1-m[r][k])*e-(1-m[i][j])*f==m[i][k]*m[r][j]*(m[r][k]-m[i][j])
    def b(row):
        return max(min(x,y)*min(y,z)**2*x*x*(1-x)**2*(x-y)**2 for x,y,z in permutations(row,3))
    penalty=sum(b(row) for row in m)/2160
    assert reveal-H+1e-12>=penalty
    return penalty,round(reveal-H,10)
laws=[w for w in product(range(3),repeat=6) if sum(w)]
r=[check(3,w) for w in laws]
for i in range(10):
    r.append(check(4,[(j*j+3*j+i*j+17)%(7+i) for j in range(24)]))
pen,gap=check(3,[6,3,2,1,4,5])
for i in (1,10,100,280):
    check(3,[10**i,1,1,0,0,1])
print(json.dumps(dict(three=len(laws),four=10,directed_tests=len(laws)*36+10*144,
                      positive=sum(p>0 for p,g in r),sample=[str(pen),gap]),indent=2))
