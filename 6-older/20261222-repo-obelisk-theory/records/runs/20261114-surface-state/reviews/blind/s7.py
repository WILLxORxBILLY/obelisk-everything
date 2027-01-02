"""S7: the diagonal lemma, matroid components of the lattice readings, closed summaries (tracker #226)."""
import random, itertools
from fractions import Fraction as F
import numpy as np
from lib import *

def components(Kcols):
    """Kcols: list of landing vectors k_x (each a list). Components from circuits (brute force on
    small sets) -- the definition in STATEMENTS.md, computed literally."""
    N = len(Kcols)
    M = [list(r) for r in zip(*Kcols)]  # m x N
    def dep(S):
        if not S: return False
        sub = [[M[a][x] for x in S] for a in range(len(M))]
        return rank(sub) < len(S)
    circuits = []
    for size in range(1, N + 1):
        for S in itertools.combinations(range(N), size):
            if any(set(c) <= set(S) for c in circuits):
                continue
            if dep(list(S)):
                # minimal: every proper subset independent (true since no smaller circuit inside)
                circuits.append(S)
    # union-find
    par = list(range(N))
    def f(a):
        while par[a] != a:
            par[a] = par[par[a]]; a = par[a]
        return a
    for c in circuits:
        for a in c[1:]:
            par[f(a)] = f(c[0])
    comps = {}
    for x in range(N): comps.setdefault(f(x), []).append(x)
    return list(comps.values()), circuits

def components_fast(Kcols):
    """Components via fundamental circuits w.r.t. one basis (standard; cross-checked against brute force)."""
    N = len(Kcols)
    M = [list(r) for r in zip(*Kcols)]
    ker = nullspace(M) if M else []
    par = list(range(N))
    def f(a):
        while par[a] != a:
            par[a] = par[par[a]]; a = par[a]
        return a
    for v in ker:
        s = [x for x in range(N) if v[x] != 0]
        for a in s[1:]: par[f(a)] = f(s[0])
    comps = {}
    for x in range(N): comps.setdefault(f(x), []).append(x)
    return list(comps.values()), ker

def diag_preserving_space(Kcols):
    N = len(Kcols); M = [list(r) for r in zip(*Kcols)]
    ker = nullspace(M)
    # unknown d (N); equations: M diag(d) v = 0 for each v in ker -> sum_x M[a][x] v[x] d[x] = 0
    E = [[M[a][x] * v[x] for x in range(N)] for v in ker for a in range(len(M))]
    E = [r for r in E if any(c != 0 for c in r)]
    return nullspace(E) if E else [[F(int(i == j)) for i in range(N)] for j in range(N)]

def lemma_test(trials=300, seed=2):
    rng = random.Random(seed); bad = 0; brute_mismatch = 0
    for t in range(trials):
        m = rng.randint(1, 4); N = rng.randint(2, 7)
        Kc = [[F(rng.choice([0, 0, 1, -1, 2, 3])) for _ in range(m)] for _ in range(N)]
        comps, _ = components(Kc)
        cf, _ = components_fast(Kc)
        if sorted(map(sorted, comps)) != sorted(map(sorted, cf)):
            brute_mismatch += 1
        D = diag_preserving_space(Kc)
        C = [[F(int(x in c)) for x in range(N)] for c in comps]
        if not same_space(D, C):
            bad += 1
            print('LEMMA FAILS', Kc)
    return bad, brute_mismatch

def lattice_K(n, kind, w=F(1, 2)):
    cols = []
    for (i, j) in places(n):
        if kind == 'T':
            v = [F(0)] * n
            if i == j: v[i] = F(1)
            else: v[i] += w; v[j] += 1 - w
        else:
            v = [F(1) if j <= k <= i else F(0) for k in range(n)]
        cols.append(v)
    return cols

def rich(comp, circuits):
    return len(comp) >= 2 and not any(set(c) == set(comp) for c in circuits)

if __name__ == '__main__':
    bad, mm = lemma_test()
    print('S7 lemma on 300 random integer K: failures', bad, '; brute vs fast component mismatches', mm)
    for n in range(2, 7):
        for kind, w in [('T', F(1, 2)), ('T', F(1, 3)), ('T', F(4, 5)), ('S', None)]:
            Kc = lattice_K(n, kind, w if w else F(1, 2))
            if n <= 4:
                comps, circ = components(Kc)
                desc = [(len(c), 'rich' if rich(c, circ) else ('single circuit' if len(c) >= 2 else 'singleton')) for c in comps]
            else:
                comps, ker = components_fast(Kc)
                desc = [(len(c), 'corank %d' % (len(ker))) for c in comps]
            print('S7 lattice n=%d %s w=%s components:' % (n, kind, w), desc)
