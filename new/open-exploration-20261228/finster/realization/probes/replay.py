"""Independent reconstruction from profile coordinates, including the lower proof."""
from fractions import Fraction as Q
from itertools import combinations,product
from math import comb
import csv
if not __debug__:raise RuntimeError('assertions required')
V=[0,1,2,7,11,15]
def idx(s):
    i,j=map(int,s)
    assert 0<=i<j<=5
    return V[i]^V[j]
def decode(s):return {idx(u) for u in s.split()}
def a(x,y):return ((x&(((y&5)<<1)+((y&10)>>1))).bit_count()&1)
E=range(1,16)
P=[(x,y) for x,y in combinations(E,2) if not a(x,y)]
assert len(P)==45
panel={tuple(sorted((idx(r['left']),idx(r['right'])))) for r in csv.DictReader(open('panel.csv'))}
assert panel<=set(P) and len(panel)==11
rows=list(csv.DictReader(open('graphs.csv')))
hi={tuple(sorted(decode(r['high']))):r for r in rows}
assert len(rows)==len(hi)==168
rel=[]; keys=[]
for g in combinations(E,5):
    u=[sum(a(x,y) for y in g) for x in E]
    # 10 times the weights via A/4 - J/8
    w=[i-2 for i in u]
    if min(w)<0:continue
    assert g in hi and set(w)=={0,2}
    r=hi[g]
    W=decode(r['support'])
    assert [2*(x in W) for x in E]==w
    d=Q(2*sum(x in W and y in W for x,y in P),25)
    assert d==Q(r['disjoint']) and r['type']=={0:'star',Q(2,5):'pentagon',Q(8,25):'double'}[d]
    z=[(x in g)-(x in W) for x in E]
    h=sum(x in g and y in g for x,y in panel)
    dual=sum(c*z[idx(x)-1] for x,c in zip(('01','12','15','45'),(1,-2,2,-2)))
    assert (int(r['dual']),int(r['hits']))==(dual,h) and dual+7*h>=(d>0)
    assert not any(sum(z[(v^j)-1] for j in V if j!=v) for v in V)
    if d:
        rel.append(tuple(z))
        keys.append(sum(1<<k for k,(x,y) in enumerate(P) if x in g and y in g))
assert len(rel)==162
print('Profile inverse, 168 lawful rows and dual certificate passed')
# Force the last commuting actor pair. Reverse test order relative to the generator.
opps=set();triples=set();D={v:i for i,v in enumerate(rel)}
for i,z in enumerate(rel):
    opps.add(keys[i]|keys[D[tuple(-x for x in z)]])
    for j in range(i):
        h=tuple(-x-y for x,y in zip(z,rel[j]))
        if h in D:triples.add(keys[i]|keys[j]|keys[D[h]])
assert len(opps)==81 and len(triples)==420
opps=sorted(opps,reverse=True)
H=[sum(1<<i for i,x in enumerate(opps) if x>>k&1) for k in range(45)]
assert all(v.bit_count()==16 for v in H)
ALL=(1<<45)-1
def test(selected,covered,still,n):
    if n==0:
        if not covered:
            assert any(not u&selected for u in triples)
            return 1
        return 0
    if covered.bit_count()>16*n:return 0
    remaining=covered
    nextset=still;best=46
    while remaining:
        j=remaining.bit_length()-1
        x=opps[j]&still
        if not x:return 0
        if x.bit_count()<best:best=x.bit_count();nextset=x
        remaining ^= (1<<j)
    result=0
    while nextset:
        j=nextset.bit_length()-1
        b=1<<j
        nextset^=b;still^=b
        result+=test(selected|b,covered&~H[j],still,n-1)
    return result
assert test(1<<44,((1<<81)-1)^H[44],ALL^(1<<44),9)==27952
print('Last-pair reduction, 27952 size-ten candidates, every one obstructed')
for s in csv.DictReader(open('radial.csv')):
    l=int(s['ell']);d=Q(s['d'])
    v=[]
    for p in (0,1):
        ids=range(p,2*l+1,2)
        v.append(Q(47,50)+Q(4,5*2**(4*l-2))*sum(comb(2*l,i)*comb(2*l,j)*max(0,(2*l-i-j)*d-(i-l)*(j-l)*d*d) for i,j in product(ids,repeat=2)))
    assert [*v,v[0]-v[1]]==[Q(s[t]) for t in ('even','odd','gap')]
print('Independent hinge sum passed')
