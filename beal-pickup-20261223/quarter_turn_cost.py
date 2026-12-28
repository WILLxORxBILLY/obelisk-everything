"""B14's open premise, tested with a native principle.

B14: a binary reading with persistence (each symbol holds >= m readings, entered right after
the other symbol) and least predictive memory forces the quarter turn 0011 (m = 2).  The
record: "why choose minimum memory?" is not derived from the kernel.

Native replacement: cost = the least number of F18 turns that enact the map (word length in
transvections).  Question: among all deterministic F18 maps g (elements of Sp(2m,2)), linear
readings l and start points x, which reading sequences s_j = l(g^j x) with persistence 2
are reached at the least cost, and are they the quarter turn?
Exhaustive for Sp(4,2) (720 maps) and Sp(6,2) (1,451,520 maps).
"""
import sys, time
from collections import Counter, defaultdict

def setup(m, depth=99):
    N = 1 << (2 * m)
    def Bf(x, y):
        s = 0
        for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
        return s
    basis = [1 << i for i in range(2 * m)]
    def turn_images(a):                                  # T_a on the basis (a linear map = tuple of images)
        return tuple(b ^ (a if Bf(a, b) else 0) for b in basis)
    def apply(g, x):
        y = 0; i = 0
        while x:
            if x & 1: y ^= g[i]
            x >>= 1; i += 1
        return y
    def compose(g, h):                                   # g after h
        return tuple(apply(g, h[i]) for i in range(2 * m))
    gens = [turn_images(a) for a in range(1, N)]
    I = tuple(basis); dist = {I: 0}; frontier = [I]
    while frontier:
        nxt = []
        for g in frontier:
            if dist[g] >= depth: continue
            for t in gens:
                h = compose(t, g)
                if h not in dist: dist[h] = dist[g] + 1; nxt.append(h)
        frontier = nxt
    return N, Bf, apply, dist

def runs_ok(seq, k):
    """periodic binary sequence: both symbols, every cyclic run has length >= k."""
    if len(set(seq)) < 2: return False
    n = len(seq); start = next(i for i in range(n) if seq[i] != seq[i - 1])
    run = 1
    for j in range(1, n + 1):
        if seq[(start + j) % n] == seq[(start + j - 1) % n]: run += 1
        else:
            if run < k: return False
            run = 1
    return True

def canon(seq):
    n = len(seq); rots = [tuple(seq[i:] + seq[:i]) for i in range(n)]
    return "".join(map(str, min(rots)))

for spec in sys.argv[1:]:
    m, depth = (int(v) for v in spec.split(':')) if ':' in spec else (int(spec), 99)
    t0 = time.time()
    N, Bf, apply, dist = setup(m, depth)
    print(f"== Sp({2*m},2), maps of at most {depth} turns: {len(dist)} maps; least number of turns: {dict(sorted(Counter(dist.values()).items()))} [{time.time()-t0:.0f}s]")
    for k in (1, 2, 3):
        best = None; pats = defaultdict(set)
        for g, d in dist.items():
            if best is not None and d > best: continue
            for x in range(1, N):
                orbit = [x]; y = apply(g, x)
                while y != x: orbit.append(y); y = apply(g, y)
                for l in range(1, N):
                    seq = [Bf(l, z) for z in orbit]        # reading = comparison with a fixed profile
                    # reduce to the least period of the reading itself
                    P = len(seq)
                    per = next(p for p in range(1, P + 1) if P % p == 0 and seq[p:] + seq[:p] == seq)
                    seq = seq[:per]
                    if runs_ok(seq, k):
                        if best is None or d < best: best = d; pats = defaultdict(set)
                        if d == best: pats[canon(seq)].add(g)
        if best is None:
            print(f" persistence {k}: no F18 map reads it"); continue
        print(f" persistence {k}: least turns {best}; patterns at that cost: "
              + ", ".join(f"{p} (by {len(gs)} maps)" for p, gs in sorted(pats.items(), key=lambda t: (len(t[0]), t[0]))))
    print(f"   [{time.time()-t0:.0f}s]")
