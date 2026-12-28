"""Run with Python 3.11+. Exact integers and rational probabilities throughout."""
from ast import literal_eval
from collections import Counter
from fractions import Fraction as Q
from itertools import product, combinations
from math import gcd, isqrt
from pathlib import Path
import json
import sys

here = Path(__file__).resolve().parent
archive = here.parents[2] / '3-studies/gravity-and-charge/earlier/gravity-complexity'
print(sys.version.split()[0])
# Read data, never execute historical code. Independent exhaustive incidence test.
e = json.loads((archive/'example.json').read_text())
pk = e['packets']
hist = [s for k in range(9) for s in combinations(pk, k)
        if Counter(hit for i in s for hit in pk[i]['hits']) == Counter(e['counters'])]
assert {frozenset(s) for s in hist} == {frozenset(e['baseline']), frozenset(('b0','b1','b2','x0'))}
print('Archived example histories', hist)
# Same histories, either derivative. Means match even for the reversed wire.
for s in hist:
    c = int('c0' in s)
    assert 12*Q(sum(pk[i]['early'] for i in s),6)**2 == Q(16,3)*c
    assert ((c & 0) ^ (c & 1)) == c
    assert (((1-c) & 0) ^ ((1-c) & 1)) != c
print('Reversed wire: scalar passes, 2/2 local identities fail')
# q=1. Indexed candidate triples, admissible explicitly in Cover.lean. Enumerate
# counter histories by choosing z,b,c and then satisfying each E degree.
histories = []
for bits in product(range(2), repeat=7):
    z, b, c = bits[:3], bits[3:6], bits[6]
    if not all(z[i]+b[i] == b[i]+z[(i+1)%3] == b[i]+c == 1 for i in range(3)):
        continue
    # Every indexed x hits E0. Its required degree is 0 or 1, so these
    # are *all* subsets that can meet that counter.
    for sub in combinations(range(286), 1-z[0]):
        if all(z[i]+len(sub) == 1 for i in range(3)):
            histories.append((bits,sub))
assert len(histories) == 287
rows, contexts = [], []
for bits,sub in histories:
    c = bits[-1]
    for tag in product(range(2), repeat=3):
        if any(bit & (1-c) for bit in tag):
            continue
        x = int(any(j >= 269 for j in sub))
        contexts.append((sub, tag, c, x))
assert len(set(contexts)) == len(contexts) == 294
for i, (_, _, c, x) in enumerate(contexts):
    for h in range(2):
        rows.append((i,h,c,x,0,1))
source = (here.parent/'native/Crossing294.obl').read_text().splitlines()
fields = [literal_eval(line.split(' = ')[1]) for line in source[2:8]]
assert rows == list(zip(*fields, strict=True))
answers = [(x,x^c) for _,_,c,x in contexts]
assert Counter(answers) == {(0,0):269,(1,1):17,(0,1):8}
d = Q(sum(1-2*(x^(c & h)) for _,h,c,x,_,_ in rows),len(rows))
U = Q(sum(a!=b for a,b in answers),len(answers))
t = d**2 + U
assert (d,U,t) == (Q(6,7),Q(4,147),Q(16,21))
assert Q(16,3)*U == (t/2)**2
print('Counter histories',len(histories),'tagged',len(contexts),'native rows matched',len(rows))
print('d,U,t,return,E[curvature]', *map(str,(d,U,t,t/2,Q(16,3)*U)))
# Check each primitive slope against a separately computed LCM of
# probability denominators. z is stored as its coefficient of sqrt(3).
def parameters(a,b):
    D = a*a + 3*b*b
    x,z = Q(a*a-3*b*b,D), -Q(2*a*b,D)
    seed = ((1+2*x)/3,(1-x)/3-z,(1-x)/3+z)
    assert sum(seed) == sum(u*u for u in seed) == 1
    dep,X,Z = -4*z,-4*z,4*(x-1)/3
    T = X*X+3*Z*Z
    U = T-dep*dep
    assert 64*U == 3*T*T and 0 < dep*dep <= T <= 1
    prod = ((dep+2*X)/3,(dep-X)/3-Z,(dep-X)/3+Z)
    assert all(v.denominator%2 and v.numerator%2 == 0 for v in prod)
    if (a,b)==(9,1):
        print('Rim seed and signed output',list(map(str,seed)),list(map(str,prod)))
    P = [(1-U+dep)/2,(1-U-dep)/2,U]
    assert sum(P)==1 and (min(P)>=0) == (T+U-U*U <= 1)
    if min(P) < 0:
        return None
    E = D//(4 if D%2==0 else 1)
    L = E**2//gcd(a,3)
    M = 2*L
    from math import lcm
    assert lcm(*(p.denominator for p in P)) == M
    assert U.denominator == L and (U*M)%8==0
    return M
values = [(parameters(a,b),a,b) for a in range(1,401) for b in range(1,a+1)
          if a*a >= 61*b*b and gcd(a,b)==1]
excluded = [(a,b) for m,a,b in values if m is None]
print('Geometrically capped but no fair pivot mixture',len(excluded), 'first:',excluded[0])
values = [(m,a,b) for m,a,b in values if m is not None]
assert min(values) == (294,9,1)
print('Primitive directions checked up to a=400',len(values),'least triples',sorted(values)[:4])
# Independent search. No divisibility/slope assumption in this loop.
hits = []
for M in range(1,4097):
    for f in range(1,1+3*M//64):
        p = isqrt(64*f*M**3//3)
        if 3*p*p != 64*f*M**3 or p < f*M:
            continue
        A = isqrt(p-f*M)
        if A*A != p-f*M or (M-f-A)%2 or A>M-f:
            continue
        hits.append((M,A,f))
assert all(f%8 == 0 for M,A,f in hits)
assert hits[0]==(294,252,8)
assert {m for m,_,_ in hits} == {m for k,_,_ in values for m in range(k,4097,k)}
print('All counts through 4096:', hits)
