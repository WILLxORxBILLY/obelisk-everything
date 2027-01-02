"""Independent incidence, eigenspace and F-curve controls. No variation oracle."""
from collections import Counter, defaultdict
from functools import cache
from itertools import product, combinations
from fractions import Fraction
from math import comb

@cache
def shapes(n):
    if n==1:
        return ('t',)
    return tuple((u,v) for i in range(1,n//2+1)
                 for u in shapes(i) for v in shapes(n-i)
                 if i*2!=n or str(u)<=str(v))

def analyze(tree,d):
    # Distinct addresses retain vertices even when the subtrees coincide.
    nodes={}
    leaves=[]
    def build(t,x):
        if t=='t':
            leaves.append(x)
            return {x}
        a,b=t
        nodes[x]=build(a,x+'0')|build(b,x+'1')
        return nodes[x]
    build(tree,'')
    assert len(nodes)==d+1
    links={x: {x,x[:-1]} for x in nodes if x}
    raw=list(links)
    rows={}
    for mask in product((0,1),repeat=d):
        # 1 is vacuum here. On a trivalent vertex 0,1,3 vacua are legal.
        vac=frozenset(x for x,b in zip(raw,mask) if b)
        bad=Counter(v for x in vac for v in links[x])
        if 2 in bad.values():continue
        assert len(bad)%2==0
        grade=len(bad)//2
        assert (grade==1)==(len(vac)==1)
        rows[vac]=grade
    assert Counter(rows.values())==Counter({i:comb(d+1-i,i) for i in range((d+1)//2+1)})
    totals=Counter()
    for moving in raw:
        groups=defaultdict(list)
        for m,j in rows.items():
            groups[m-{moving}].append(j)
        grades={}
        for m,t in groups.items():
            if 1 in t:
                assert len(m)<=1
                grades[m]=tuple(sorted(t))
        assert grades.pop(frozenset())==(0,1)
        conormal=2
        first=-1
        for e in raw:
            if e==moving: continue
            adjacent=bool(links[e]&links[moving])
            t=grades.pop(frozenset({e}))
            assert t==((1,) if adjacent else (1,2))
            conormal+=int(adjacent)
            first+=int(t==(1,2))
        assert not grades and conormal+first-d==0
        totals[conormal-2]+=1
    # Independently reconstruct the left inverse over Z by incidence rows.
    allpairs=list(combinations(leaves,2))
    link={p:[int(set(p)<=nodes[x]) for x in nodes] for p in allpairs}
    # Select a pair by taking the smallest common cluster, with no parent rule.
    obs={min((x for x in nodes if set(p)<=nodes[x]),key=lambda x:len(nodes[x])):v
         for p,v in link.items()}
    assert set(obs)==set(nodes)
    for i,x in enumerate(nodes):
        diff=[a-b for a,b in zip(obs[x],obs[x[:-1]] if x else [0]*(d+1))]
        assert diff==[int(j==i) for j in range(d+1)]
    return totals

for n in range(6,11):
    totals=sum((analyze(t,n-3) for t in shapes(n-1)),Counter())
    print('F-curve tests n, edges by incident count:',n,sorted(totals.items()))

# Negative controls for the annulus argument. A pole has constant mean
# but fails the oscillation test. A slow radial escape has zero angular
# oscillation but is not holomorphic. Exact means at two radii.
R=Fraction(1,4)
for r in (R,R/8):
    pole=[R/(4*r),-R/(4*r)]
    radial=[R/(4*r)]*2
    assert sum(pole)==0 and radial[0]==radial[1]
    if r<R:assert pole[0]-pole[1]>1 and sum(radial)/2>1
# One incidence bit corrupts the determinant degree by a full unit.
for k in range(2,6):
    for near in product((0,1),repeat=k):
        canonical=2+sum(near)
        first=-1+sum(1-x for x in near)
        assert canonical+first==k+1
        assert all(canonical+first+(1-2*x)!=k+1 for x in near)
print('Pole, radial escape and altered conormal controls passed.')
