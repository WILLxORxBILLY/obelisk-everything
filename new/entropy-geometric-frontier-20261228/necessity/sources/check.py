"""Archived three-coordinate score via literal sign enumeration and exact mixtures."""
from fractions import Fraction as Q
from itertools import product
import sys

if not __debug__:
    raise RuntimeError('Run with assertions')

n, K = 18, 12
B = Q(460)
zero = (0,)*n

def placements(k, cap):
    if not k:
        yield ()
    else:
        for x in range(1, min(k,cap)+1):
            for rest in placements(k-x, x):
                yield (x,)+rest

def rotate(m, i):
    return m[i:]+m[:i]

# First coordinate of the mean and sum of the three second moments.
# The other two means must vanish.
mean, moment = [], []
for k in range(K+1):
    samples = [(t*t,2*t,t) for s in product((-1,1),repeat=k) for t in [sum(s)]]
    v = [Q(sum(col),len(samples)) for col in zip(*samples)]
    assert v == [k,0,0]
    mean.append(v[0])
    moment.append(Q(sum(sum(a*a for a in s) for s in samples),len(samples)))

def cost(pairs, rho):
    assert sum(p for p,m in pairs)==1
    assert all(p>=0 and len(m)==n and sum(m) in (0,K) for p,m in pairs)
    mu = [sum(p*mean[m[j]] for p,m in pairs) for j in range(n)]
    total = sum(p*sum(moment[k] for k in m) for p,m in pairs)
    bayes = total-sum(u*u for u in mu)
    robust = total+K*K*Q(1,n)-2*sum(mu)*Q(K,n)
    place = 3*sum(p*sum(k*(K-k) for k in m) for p,m in pairs)
    uneven = sum((u-K*rho/n)**2 for u in mu)
    scale = (1-rho)*(468-(1+rho)*8)
    assert sum(mu)==rho*K
    assert robust<=B and B-bayes==place+uneven+scale
    assert robust-bayes==sum((Q(K,n)-u)**2 for u in mu)
    return bayes

print('Python',sys.version.split()[0], 'sign words', 2**(K+1)-1)
hist = [m+(0,)*(n-len(m)) for m in placements(K,K)]
assert len(hist)==77
print('Allocation shapes up to address permutation',len(hist))
for r in [Q(0),Q(4,147),Q(1,3),Q(1,2),Q(1)]:
    values=[]
    for m in hist:
        for s in [Q(0),Q(1,3),Q(1)]:
            p=[(1-r,zero),((1-s)*r,m)]+[(r*s/n,rotate(m,i)) for i in range(n)]
            values.append(cost(p,r))
    assert min(values)==(6-r)*K*r and max(values)==468*r-8*r*r
    print('Mass',r,'laws checked',len(values),'least',min(values),'greatest',max(values),'gap',B-max(values))
print('PASS')
