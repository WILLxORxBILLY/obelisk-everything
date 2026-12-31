"""Verify every labelled pair probability from integer histograms. No generator imports."""
from math import prod
import csv
from itertools import permutations,combinations
from fractions import Fraction as F
from collections import Counter
from functools import lru_cache
if not __debug__:raise SystemExit(2)
edges=list(combinations(range(6),2))
pairs=[(i,j) for i in edges for j in edges]
@lru_cache(None)
def orbit(all_six):
    perm=(list(permutations(range(6))) if all_six else [(0,)+p for p in permutations(range(1,6))])
    return [{e:tuple(sorted([p[e[0]],p[e[1]]])) for e in edges} for p in perm]
def bell(n,r):
    return [(n+i)//r for i in range(r)]
def normalize(hist,all_six):
    count=Counter()
    for tr in orbit(all_six):
        for i,n in hist.items():
            for j,m in hist.items():count[tr[i],tr[j]]+=n*(m-(i==j))
    return count
def verify(k,bias,patterns,detect,full=False):
    raw=Counter()
    assert sum(w for w,h in patterns)==1
    tri=0
    for w,h in patterns:
        assert w>=0 and sum(h.values())==k and min(h.values())>=0
        if not set.intersection(*[set(x) for x in h]):
            assert len(h)==3
            tri+=6*prod(h.values())*w
        for ij,n in normalize(h,full).items():raw[ij]+=w*n
    assert tri==detect*k*(k-1)*(k-2)
    for i,j in pairs:
        want=sum((1-bias)/6+int(v==0)*bias for v in set(i)&set(j))
        assert raw[i,j]*25==want*k*(k-1)*len(orbit(full))
rows=list(csv.DictReader(open('construction.csv')))
assert len(rows)==55
for row in rows:
    k,j=int(row['k']),int(row['leaf_count'])
    bias=F(row['lambda'])
    weights=[F(row[key]) for key in ['triangle','lower','upper','central','point']]
    tri={(0,1):(k-j)//2,(0,2):(k-j+1)//2,(1,2):j}
    def leaf(n):return {(0,1):n,**dict(zip([(1,a) for a in range(2,6)],bell(k-n,4)))}
    star=dict(zip(edges[:5],bell(k,5)))
    patterns=list(zip(weights,[tri,leaf(k//5-5),leaf(-(-k//5)),star,{(0,1):k}]))
    verify(k,bias,patterns,F(row['first_three']))
    # Rational bracket on q and C via bisection.
    b=5*(1-bias)/6
    a,c=F(28,100),F(32,100)
    def h(t):return F(3,10)-t+F(3,2)*t*t
    def qsign(t):return t*t-b*h(t)
    assert qsign(a)<0<qsign(c)
    for _ in range(128):
        m=(a+c)/2
        if qsign(m)>0:c=m
        else:a=m
    assert (j-25)/F(k)<a<c<(j-24)/F(k)
    assert F(4,5)/h(c)-F(1320,k)<=weights[0]*k<F(4,5)/h(a)
    assert F(row['first_three'])*(k-1)*(k-2)<k*F(4,5)/h(a)*F(3,2)*a*(1-a)**2
print('PASS 55 independent integer pattern audits, 225 ordered edge pairs each, exact bias bounds.')
for k in [6,15,30,45,60,90,150]:
    tri={e:k//3 for e in [(0,1),(0,2),(1,2)]}
    pats=[(F(6,k),tri)]
    if k>6:pats.append((1-F(6,k),{e:k//5 for e in edges[:5]}))
    verify(k,F(0),pats,F(4*k,3*(k-1)*(k-2)),True)
print('PASS 7 uniform clock constructions, full 720 relabelings and exact equality in both bounds.')
# Independently recover the target moments from the four bounded selectors.
for counts,masses,bias in [
    ([0,1,3],[3,3,64],F(41,140)),([0,1,4],[30,67,512],F(50,203)),
    ([0,2,3],[3,24,64],F(4,13)),([0,2,4],[15,268,256],F(635,2156))]:
    S=lambda t:sum(w*t**n for n,w in zip(counts,masses))/sum(masses)
    assert S(F(3,8))==F(3,28) and S(-F(1,8))==F(1,28) and S(F(5,8))==bias
    assert str(bias) in {r['lambda'] for r in rows}
print('PASS four exact December cap selectors.')
