"""Compute a rational basis for every contiguous omission at nine.
Check each basis vector against every retained matrix, through degree three."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement, product
from math import comb
from test_radial import generate, jets


def subtract(v, a, u):
    for k, x in u.items():
        v[k] = v.get(k, 0) - a*x
        if not v[k]:
            del v[k]


def basis(T, A, left, right, n):
    kept = [i for i in range(len(A)) if not left <= i <= right]
    free = set()
    x = {}
    for k in sorted(range(len(T)), key=lambda i: sum(T[i])):
        m = T[k]
        row = next((A[i][k] for i in kept if A[i][k].get(k)), None)
        if row is None:
            free.add(k)
            x[k] = {k: Q(1)}
        else:
            v = {}
            for j, a in row.items():
                if k != j and a:
                    subtract(v, Q(a, row[k]), x[j])
            x[k] = v
    assert free == {k for k,m in enumerate(T) if not any(m[:left]+m[right:])}
    assert len(free) == comb(n+right-left, n)
    for i in kept:
        for row in A[i]:
            v = {}
            for j, a in row.items():
                subtract(v, a, x[j])
            assert not v
    return len(free)


if __name__ == '__main__':
    d, n = 6, 3
    T = list(jets(d, n))
    cases = vectors = 0
    for bits in product(range(2), repeat=d):
        if any(x*y for x,y in zip(bits,bits[1:])):
            continue
        A,_ = generate(bits, n)
        for i,j in combinations_with_replacement(range(d+1), 2):
            vectors += basis(T,A,i,j,n)
            cases += 1
    assert cases == 588
    print('Contiguous omissions at nine, degree three.', cases, 'systems and', vectors,
          'exact nullspace basis vectors. Dimensions', [comb(n+r-1,n) for r in range(1,d+2)])
