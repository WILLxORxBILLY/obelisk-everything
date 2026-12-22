"""S8 (iii): largest diag(tau)-invariant subspace of ker K vs the stated counts and graph formulas (tracker #226)."""
import random
from fractions import Fraction as F
from lib import *
from s7 import lattice_K

def invariant_in_kernel_dim(Kc, tau):
    N = len(Kc); M = [list(r) for r in zip(*Kc)]
    rows = []; cur = [list(r) for r in M]
    for _ in range(N):
        rows += cur
        cur = [[cur[a][x] * tau[x] for x in range(N)] for a in range(len(cur))]
    return N - rank(rows)

def class_formula(Kc, cls):
    tot = 0
    for g in set(cls):
        Xg = [x for x in range(len(Kc)) if cls[x] == g]
        sub = [list(r) for r in zip(*[Kc[x] for x in Xg])]
        tot += len(Xg) - rank(sub)
    return tot

def uf_components(vertices, edges):
    par = {v: v for v in vertices}
    def f(a):
        while par[a] != a: a = par[a]
        return a
    for a, b in edges: par[f(a)] = f(b)
    comp = {}
    for v in vertices: comp.setdefault(f(v), []).append(v)
    return list(comp.values())

def shadow_graph_formula(n, P, cls):
    tot = 0
    for g in set(cls):
        E = [(j, i + 1) for (x, (i, j)) in enumerate(P) if cls[x] == g]
        V = sorted(set(v for e in E for v in e))
        tot += len(E) - len(V) + len(uf_components(V, E))
    return tot

def twopoints_graph_formula(n, P, cls):
    tot = 0
    for g in set(cls):
        Xg = [P[x] for x in range(len(P)) if cls[x] == g]
        V = sorted(set(v for (i, j) in Xg for v in (i, j)))
        E = [(i, j) for (i, j) in Xg]
        comps = uf_components(V, E)
        b = 0
        for C in comps:
            Cs = set(C)
            Ec = [(i, j) for (i, j) in E if i in Cs]
            if any(i == j for i, j in Ec): continue
            # bipartite?
            col = {C[0]: 0}; stack = [C[0]]; ok = True
            adj = {v: [] for v in C}
            for i, j in Ec: adj[i].append(j); adj[j].append(i)
            while stack:
                v = stack.pop()
                for u in adj[v]:
                    if u not in col: col[u] = 1 - col[v]; stack.append(u)
                    elif col[u] == col[v]: ok = False
            if ok: b += 1
        tot += len(Xg) - len(V) + b
    return tot

if __name__ == '__main__':
    rng = random.Random(8)
    mism = {'iii count': 0, 'shadow graph': 0, 'T1/2 graph': 0, 'T(w!=1/2) graph': 0}
    examples = {}
    trials = 0
    for n in range(2, 7):
        P = places(n); N = len(P)
        for trial in range(40):
            m = rng.randint(1, min(4, N))
            vals = [F(rng.randint(1, 50), rng.randint(1, 5)) for _ in range(m)]
            while len(set(vals)) < m: vals = [F(rng.randint(1, 50), rng.randint(1, 5)) for _ in range(m)]
            cls = [rng.randrange(m) for _ in range(N)]
            tau = [vals[c] for c in cls]
            trials += 1
            for kind, w, key in [('S', F(1, 2), 'shadow graph'), ('T', F(1, 2), 'T1/2 graph'), ('T', F(1, 3), 'T(w!=1/2) graph')]:
                Kc = lattice_K(n, kind, w)
                true = invariant_in_kernel_dim(Kc, tau)
                cf = class_formula(Kc, cls)
                if cf != true: mism['iii count'] += 1
                gf = shadow_graph_formula(n, P, cls) if kind == 'S' else twopoints_graph_formula(n, P, cls)
                if gf != true:
                    mism[key] += 1
                    examples.setdefault(key, (n, [(P[x], cls[x]) for x in range(N)], true, gf))
    print('S8 random pace classes, trials per reading:', trials, 'mismatches:', mism)
    # the smallest explicit counterexample to the Two points formula at w != 1/2: one class = a 4-cycle with 3 ascents
    n = 4; P = places(n)
    X = [(1, 0), (2, 1), (3, 2), (3, 0)]
    for w in [F(1, 2), F(1, 3), F(2, 3)]:
        Kc = [lattice_K(n, 'T', w)[P.index(x)] for x in X]
        sub = [list(r) for r in zip(*Kc)]
        print('S8 Two points w=%s, class X_g = %s: |X_g| - rank = %d; stated formula |X_g| - v_g + b_g = %d'
              % (w, X, len(X) - rank(sub), 4 - 4 + 1))
    X = [(2, 0), (2, 1), (3, 1), (3, 0)]
    for w in [F(1, 3)]:
        Kc = [lattice_K(n, 'T', w)[P.index(x)] for x in X]
        sub = [list(r) for r in zip(*Kc)]
        print('S8 Two points w=%s, class X_g = %s (balanced 4-cycle): |X_g| - rank = %d; formula = 1' % (w, X, len(X) - rank(sub)))
    for k, v in examples.items(): print('  first mismatch for', k, ': n=%d true=%d formula=%d' % (v[0], v[2], v[3]))
