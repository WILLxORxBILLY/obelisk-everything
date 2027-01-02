import random, time, sys
from pysat.solvers import Cadical153
import xag
m = 4; DIM = 2 * m
LO = int("01" * m, 2)
def B(u, v): return bin(u & (((v & LO) << 1) | ((v >> 1) & LO))).count("1") & 1
def T(s, t): return t ^ (s if B(s, t) else 0)
def shape(n, rng):            # random binary tree with n internal nodes: None = leaf, (s, t) = turned s t
    if n == 0: return None
    k = rng.randrange(n); return (shape(k, rng), shape(n - 1 - k, rng))
def leaves(tr): return 1 if tr is None else leaves(tr[0]) + leaves(tr[1])
def fill(tr, labs):
    if tr is None: return labs.pop()
    return (fill(tr[0], labs), fill(tr[1], labs))
def ev(tr, x):
    if tr == "x": return x
    if isinstance(tr, int): return tr
    return T(ev(tr[0], x), ev(tr[1], x))
def fixed(tr): return [] if tr == "x" else [tr] if isinstance(tr, int) else fixed(tr[0]) + fixed(tr[1])
def rank_basis(vs):
    basis = []
    for v in vs:
        r = v
        for b in basis: r = min(r, r ^ b)
        if r: basis.append(r)
    return basis
def make(T_total, u, rng):
    tp = rng.randrange(T_total + 1); P, Q = shape(tp, rng), shape(T_total - tp, rng)
    nl = leaves(P) + leaves(Q); labs = ["x"] * u + [rng.randrange(1, 1 << DIM) for _ in range(nl - u)]; rng.shuffle(labs)
    P, Q = fill(P, labs), fill(Q, labs)
    f = [B(ev(P, x), ev(Q, x)) for x in range(1 << DIM)]
    basis = rank_basis(fixed(P) + fixed(Q)); N = len(basis)
    y = [sum(B(b, x) << i for i, b in enumerate(basis)) for x in range(1 << DIM)]
    g = {}
    for x in range(1 << DIM):
        if y[x] in g: assert g[y[x]] == f[x], "the reading depends only on the answers (factor lemma)"
        g[y[x]] = f[x]
    assert len(g) == 1 << N
    return P, Q, N, sum(g[r] << r for r in range(1 << N))
def degree(N, tt):
    a = [(tt >> r) & 1 for r in range(1 << N)]
    for i in range(N):
        for r in range(1 << N):
            if (r >> i) & 1: a[r] ^= a[r ^ (1 << i)]
    return max((bin(r).count("1") for r in range(1 << N) if a[r]), default=-1)
if __name__ == "__main__":
    rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 276)
    stats = []
    for T_total, u, count in ((7, 2, 12), (8, 3, 8)):
        done = 0
        while done < count:
            P, Q, N, tt = make(T_total, u, rng)
            d = degree(N, tt)
            if N < 7 or d <= 1: continue
            t = time.time(); k = T_total
            c = xag.synth(N, tt, k)
            assert c is not None, f"NO CIRCUIT WITH {k} GATES: {P} {Q}"
            best = k
            while best > max(d - 1, 0):
                r = xag.synth(N, tt, best - 1, budget=3000)
                if r is None or r == "unknown": break
                best -= 1
            stats.append((T_total, u, N, d, best, round(time.time() - t, 1))); done += 1
            print(stats[-1], flush=True)
    import collections
    print("instances:", len(stats), "; least gates found minus turns:", collections.Counter(s[4] - s[0] for s in stats), "; least minus (degree - 1):", collections.Counter(s[4] - (s[3] - 1) for s in stats))
