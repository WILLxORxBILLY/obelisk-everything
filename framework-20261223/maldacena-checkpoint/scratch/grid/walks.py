import random, sys, time, collections
import xag
m = 7; DIM = 2 * m; LO = int("01" * m, 2)
def B(u, v): return bin(u & (((v & LO) << 1) | ((v >> 1) & LO))).count("1") & 1
def T(s, t): return t ^ (s if B(s, t) else 0)
def walk(steps, x):
    node = x
    for kind, s in steps: node = T(s, node) if kind == "fix" else T(node, s)
    return node
def basis_of(vs):
    bs = []
    for v in vs:
        r = v
        for b in bs: r = min(r, r ^ b)
        if r: bs.append(r)
    return bs
def degree(N, tt):
    a = [(tt >> r) & 1 for r in range(1 << N)]
    for i in range(N):
        for r in range(1 << N):
            if (r >> i) & 1: a[r] ^= a[r ^ (1 << i)]
    return max((bin(r).count("1") for r in range(1 << N) if a[r]), default=-1)
def make(p, q, fP, fQ, rng):
    while True:
        P = [("paid", rng.randrange(1, 1 << DIM)) for _ in range(p)] + [("fix", rng.randrange(1, 1 << DIM)) for _ in range(fP)]
        Q = [("paid", rng.randrange(1, 1 << DIM)) for _ in range(q)] + [("fix", rng.randrange(1, 1 << DIM)) for _ in range(fQ)]
        rng.shuffle(P); rng.shuffle(Q)
        fx = [s for _, s in P + Q]; bas = basis_of(fx); N = len(bas)
        if N != len(fx): continue
        g = {}
        for x in range(1 << DIM):
            y = sum(B(b, x) << i for i, b in enumerate(bas)); v = B(walk(P, x), walk(Q, x))
            assert g.setdefault(y, v) == v
        return P, Q, N, sum(g[r] << r for r in range(1 << N))
if __name__ == "__main__":
    rng = random.Random(int(sys.argv[1])); p, q, fP, fQ, count = map(int, sys.argv[2:7]); turns = p + q + fP + fQ
    res = collections.Counter()
    for _ in range(count):
        P, Q, N, tt = make(p, q, fP, fQ, rng); d = degree(N, tt); t = time.time()
        k = turns; r = xag.synth(N, tt, k, budget=400000)
        if r in (None, "unknown"): k = "NONE" if r is None else "unknown"
        else:
            while k > max(d - 1, 0):
                r = xag.synth(N, tt, k - 1, budget=15000)
                if r in (None, "unknown"): break
                k -= 1
        res[(d, k)] += 1; print(f"answers {N}, turns {turns}, degree {d}: least found {k}  {time.time()-t:.1f}s", flush=True)
    print("(degree, least found):", sorted(res.items(), key=str))
