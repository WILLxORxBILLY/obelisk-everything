"""Whole-table and parity controls for Report 05."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import comb
from pathlib import Path
import json
D=json.loads(Path('evidence/triangles.json').read_text())['faces']
triples=list(combinations(range(5),3))
def mono(x,t):
    a,b,c=(x[i] for i in t)
    assert 4*int(a==b==c)==1+a*b+a*c+b*c
    return a if a==b==c else 0
def row(face):return tuple(1 if i in face else -1 for i in range(5))
def nmono(x):return sum(bool(mono(x,t)) for t in triples)
assert Counter(nmono(x) for x in product((-1,1),repeat=5))=={1:20,4:10,10:2}
for design in D:
    rows=list(map(row,design))
    assert all(nmono(x)==1 for x in rows)
    for i in range(5):
        assert sum(x[i]*y[i] for x,y in product(rows,repeat=2))==0
    for t in triples:
        pairs=Counter((mono(x,t),mono(y,t)) for x,y in product(rows,repeat=2))
        assert pairs[1,1]+pairs[-1,-1]==1
        assert pairs[1,-1]+pairs[-1,1]==0
# Count by the first k signs. Exchangeability extends the check to any k positions.
for n in range(10,15):
    blocks=list(product((-1,1),repeat=n))
    plus=[w for w in blocks if w.count(-1)%2==0]
    minus=[w for w in blocks if w.count(-1)%2==1]
    assert set(plus).isdisjoint(minus) and len(plus)==len(minus)==2**(n-1)
    for k in range(n):
        p,q=[Counter(w[:k] for w in b) for b in (plus,minus)]
        assert p==q and len(p)==2**k and set(p.values())=={2**(n-k-1)}
# Check empirical variance formulas separately on one concrete iid design.
for n in range(2,31):
    for p in (F(1,10),F(1,2)):
        var=sum(comb(n,j)*p**j*(1-p)**(n-j)*(F(j,n)-p)**2 for j in range(n+1))
        assert var==p*(1-p)/n
assert (F(686,25)-14)**2>180
print('32 rows, monochromatic multiplicities 1:20 4:10 10:2')
print('12 designs x 10 triples x 100 table pairs. Equal monochrome 1/100, opposite 0.')
print('N=10..14 all proper prefix sign counts identical under the two parities. Full TV 1.')
print('N=2..30 binomial variances exact. Constant 686 verified by squaring.')
