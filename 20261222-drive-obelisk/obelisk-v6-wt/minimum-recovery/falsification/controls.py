"""Independent exact checks of selected objections. Python standard library only."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb

def code(n, k):
    # The full binary separation matrix, including both orders and the diagonal.
    parts = set()
    for loc in combinations(range(n), k):
        r = set(loc)
        parts.add(tuple((i in r) != (j in r) for i in range(n) for j in range(n)))
    m = len(parts)
    assert m == comb(n, k) // (2 if n == 2*k else 1)
    return m,(m-1).bit_length()

print('Finite record counterexample. Entries are (records, minimum bits).')
fail = []
for n in range(2, 15, 2):
    balanced,adjacent = code(n,n//2),code(n,n//2-1)
    print(n,balanced,adjacent)
    if balanced[1] < adjacent[1]:
        fail.append(n)
assert fail[0] == 10
assert code(10,5) == (126,7) and code(10,4) == (210,8)

def signed(xs): return tuple(Q(i,3) for i in xs)
s,n = signed((2,1,-2)), signed((1,2,2))
def det(v,w):
    t = sum(a*b for a,b in zip(v,w))
    q = lambda x:x[0]*x[1]*x[2]
    return (1+t)/2 + (1-t*t)*q(v)*q(w)/4
pairs = [(1-a*b)/2 for a,b in zip(s,n)]
print('Conditional mismatches',pairs,'pooled',sum(pairs)/3,'direct',det(s,n))
assert sum(pairs)/3==Q(1,2) and det(s,n)==Q(721,1458)
assert det(s,n)+det(s,tuple(-a for a in n))==1

# Two identical unitary channels, two different exact incidences.
for W in ((1,1j),(-1,-1j)):
    a,b=W
    assert a*b==1j
    print('diagonal', W, 'det(I-W) norm squared',((1-a)*(1-b)*((1-a)*(1-b)).conjugate()).real)
