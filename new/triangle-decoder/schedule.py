"""Derive actual issued schedules and their costs. Recheck all four generic matrices."""
from fractions import Fraction as F
from collections import Counter
from itertools import product
import sys
sys.path.insert(0,'../oriented-contact')
from audit import coefficients

def schedule(kind,r):
    if r[0]==r[1]:
        return 'xXyYXx',(0,1)
    if kind=='T':
        return 'xXyzZxXYzZ',(0,1,2)
    if r[1]==r[2]:
        return 'xXyYzZYy',(1,2)
    return 'xXyYzZyYZzyYxX',(0,2)

def law(kind):
    records=Counter()
    for r in product(range(2),repeat=3):
        word,mask=schedule(kind,r)
        n=len(set(word.lower()))
        records[word,mask,r[:n]]+=F(1,8)
    weights=Counter()
    for (word,mask,r),mass in records.items():
        assert mass==F(1,2**len(r))
        assert coefficients(word,r,mask)==0
        if kind=='T' and len(mask)==3:
            assert coefficients(word,r,(0,2))!=0
            assert coefficients(word[:-1],r,mask)!=0
        weights[len(word)]+=mass
    print(kind,len(records),'symbolic schedules',weights)
    return weights

def cost(*laws):
    q=Counter({0:F(1)})
    for L in laws:
        p=Counter()
        for a,b in product(q,L):p[a+b]+=q[a]*L[b]
        q=p
    assert sum(q.values())==1
    return q
def adaptive(p):
    q=Counter({18:F(1,8)})
    for j in range(3):
        for k,mass in cost(*([p]*(2-j))).items():
            q[6*j+10+k]+=F(1,2**(j+1))*mass
    return q

def summary(q):return max(q),sum(x*y for x,y in q.items()),q[max(q)]
if __name__=='__main__':
    p=law('P');t=law('T')
    prev=cost(p,p,p)
    actual=adaptive(p)
    print('worst, mean, worst mass',summary(prev),summary(actual))
    assert summary(actual)==(38,F(197,8),F(1,32))
    assert summary(prev)==(42,F(51,2),F(1,64))
    for k in sorted(set(prev)|set(actual)):
        print(k,prev[k],actual[k])
    for cap in [37,38]:
        print('min promised fraction at',cap,min((F(3,4)**i*F(7,8)**j,i,j)
              for i in range(4) for j in range(4) if 14*i+10*j<=cap))
