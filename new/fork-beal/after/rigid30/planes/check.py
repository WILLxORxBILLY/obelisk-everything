"""Replay for coincident full planes, the divided power and the triple support census."""
import sys
from pathlib import Path
from itertools import combinations, combinations_with_replacement, product
from collections import Counter
from math import comb
sys.path.insert(0, str(Path('../../closure21').resolve()))
from native import array, run, save

# Classify unordered triples up to choices of actual planes (no orbit reduction).
P = sorted({tuple(sorted((i,j,i^j))) for i,j in combinations(range(1,16),2)})
assert len(P) == 35
census = Counter()
for A,B,C in combinations_with_replacement(P,3):
    k = len({A,B,C})
    r = len({x^y^z for x,y,z in product((0,)+A,(0,)+B,(0,)+C)}).bit_length()-1
    size = len({x^y^z for x,y,z in product(A,B,C)})
    census[k,r,size] += 1
assert set(census) == {(1,2,4),(2,3,8),(2,4,12),(3,3,8),(3,4,15),(3,4,16)}
print('plane triples (distinct, dimension, sum size)',sorted(census.items()))
for n in range(6):
    support = {0}
    for _ in range(n):
        support = {s^a for s in support for a in (1,2,3)}
    for h in range(4):
        w = n + int(h != 0)
        assert (h in support) == (w != 1)
        if w == 1 or w%2 == 0:
            assert not comb(w,3)%2
# Binary alternating matrices on six positions. Compare matching parity against
# colour allocation by assigning one colour per star in the upper triangle.
vertices = tuple(range(6))
edges = list(combinations(vertices,2))
def matchings(xs):
    if not xs:
        yield ()
    else:
        for j in range(1,len(xs)):
            for tail in matchings(xs[1:j]+xs[j+1:]):
                yield ((xs[0],xs[j]),)+tail
pm = [sum(1<<edges.index(e) for e in m) for m in matchings(vertices)]
assert len(pm) == 15
def pfaffian(A):
    return sum(A&e == e for e in pm)%2
def rank(rows):
    b={}
    for x in rows:
        while x and x.bit_length() in b:
            x ^= b[x.bit_length()]
        if x:b[x.bit_length()] = x
    return len(b)
def wedge(A):
    return sum((((A[a]>>b)^(A[b]>>a))&1)<<i for i,(a,b) in enumerate(edges))
def star_products(rows):
    return sum(rank([1<<i for i in inds]+[rows[i] for i in inds]) == 6
               for inds in combinations(range(5),3))%2
# A fixed dense congruence makes the star factors overlap in every coordinate chart.
basis = [63^(1<<i) for i in range(6)]
assert rank(basis)==6
nonzero=0
for m in range(1<<len(edges)):
    rows=[0]*6
    for i,(a,b) in enumerate(edges):
        if m>>i&1: rows[a] ^= 1<<b
    assert wedge(rows)==m
    pf=pfaffian(m)
    assert pf == star_products(rows)
    transformed=[0]*6
    for i,(a,b) in enumerate(edges):
        if m>>i&1:
            for j,v in enumerate(basis):
                if basis[a]>>j&1: transformed[j]^=basis[b]
    assert pf == pfaffian(wedge(transformed))
    nonzero += pf
print('alternating six by six',1<<len(edges),'nonzero Pfaffian',nonzero)
# Native membership test with h=0 throughout. Pair value three is the triple fibre.
L=(0,1,2,3,3,3)
rows=list(product(L,repeat=3))
w=[x.count(3) for x in rows]
counts=Counter(w)
body=['model Weight { case 216 }', 'read unit = '+array([1]*216)]
for i, col in enumerate(zip(*rows)):
    for j in range(2):
        body.append(f'read x{i}_{j} = '+array([x>>j&1 for x in col]))
    body.append(f'read b{i} = change(x{i}_0,x{i}_1)')
body+=['read H = other(b0,other(b1,b2))',
       'read cubic = change(change(b0,b1),b2)',
       'read attained = other(unit,other(H,cubic))',
       'read oddPresentation = other(unit,H)',
       'prove force(oddPresentation,1,H,0)',
       'prove force(attained,0,H,1)',
       'prove force(attained,1,H,"free")',
       'prove force(cubic,1,H,1)',
       'refute covers(attained,H)']
values,receipt=run(Path(sys.argv[1]),'Weight','\n'.join(body)+'\n')
assert values['H']==[k%2 for k in w]
assert values['attained']==[int(k!=1) for k in w]
assert values['cubic']==[int(k==3) for k in w]
assert sum(values['cubic'])%2
assert values['oddPresentation']==[int(k%2==0) for k in w]
print('labels',len(rows),'weight counts',sorted(counts.items()),'odd with attainment',counts[3])
save('cases.json',dict(planes=P,triples=sorted(census.items()),pfCount=nonzero,
                       labels=L,weight=w,native=receipt))
