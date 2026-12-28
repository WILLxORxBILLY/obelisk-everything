"""Finite checks made independently of the Lean implementation."""
from itertools import combinations, permutations, product
from collections import Counter
from math import factorial
if not __debug__:
    raise RuntimeError("Keep assertions enabled")


def horizon(T, s):
    # Refine observational equivalence until it stops changing.
    w = [int(i in s) for i in range(len(T))]
    size = len(set(w))
    t = 1
    while size < len(T):
        w = [2*w[j] + int(i in s) for i, j in enumerate(T)]
        if len(set(w)) == size:
            return None
        size = len(set(w))
        t += 1
    return t


def universal(T, probes):
    worst = 0
    for s in probes:
        d = horizon(T, s)
        if d is None:
            return None
        worst = max(d, worst)
    return worst


def cycles(T):
    unseen = set(range(len(T)))
    sizes = []
    while unseen:
        a = x = min(unseen)
        n = 0
        while x in unseen:
            n += 1
            unseen.remove(x)
            x = T[x]
        if x != a:
            return None
        sizes.append(n)
    return tuple(sorted(sizes))


def check_balanced(n):
    probes = [set(s) for s in combinations(range(n), n//2)]
    maps = permutations(range(n)) if n == 8 else product(range(n), repeat=n)
    tally = Counter()
    for T in maps:
        h = universal(T, probes)
        assert h == (n-2 if cycles(T) == (1, n-1) else None)
        tally[h] += 1
    assert tally[n-2] == n*factorial(n-2)
    print(n, 'states,', sum(tally.values()), 'permutations' if n == 8 else 'maps',
          'tested,', tally[n-2], 'pass, worst readings', n-2)


def parity(x):
    return bin(x).count('1') % 2


def B(x, q):
    return parity(x & q) ^ (parity(x) & parity(q))


def check_linear(d):
    V = range(1 << d)
    basis = tuple(1 << i for i in range(d))
    probes = [{x for x in V if B(x,q)} for q in V[1:]]
    assert len(set(map(frozenset,probes))) == len(V)-1
    assert all(len(p)*2 == len(V) for p in probes)
    keep = count = 0
    passing = Counter()
    for a in product(V, repeat=d):
        T = [0]
        for v in a:
            T += [x ^ v for x in T]
        assert all(T[x] == v for x, v in zip(basis, a))
        count += 1
        if not all(B(x,y) == B(T[x],T[y]) for x in basis for y in basis):
            continue
        keep += 1
        if universal(T, probes) == d:
            passing[cycles(T)] += 1
    print(d,'bits,',count,'linear maps,',keep,'preserve B, pass by orbit lengths',dict(passing))
    assert passing == ({(1,3):2} if d == 2 else {(1,5,5,5):144})
    if d == 4:
        R = [(2*x+parity(x))%16 for x in V]
        assert all(B(x,y) == B(R[x],R[y]) for x in V for y in V)
        assert all(horizon(R,s) == 4 for s in probes)
        assert horizon(R,{1,3,6,12,8,2,4,5}) is None
        print('Rotation', R, 'linear probe horizons', [horizon(R,s) for s in probes])


if __name__ == '__main__':
    for n in (4,6,8):
        check_balanced(n)
    for d in (2,4):
        check_linear(d)
