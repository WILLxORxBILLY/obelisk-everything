"""The reading of two walks (x once on each side, no fixed turns), in normal form over the answers y1..yp (first walk) and z1..zq
(second walk): R = sum over (i, j) of [first failure of the y-walk at i][first failure of the z-walk at j] M[i][j], where
row i <= p, column j <= q: a constant; column q+1 (z never fails): constant + linear form in y_{>i}; row p+1: constant + linear in
z_{>j}; corner: constant. a_i = y_i + c_i, b_j = z_j + d_j."""
import random, sys, time, collections
import xag
def make(p, q, rng):
    N = p + q; c = [rng.randrange(2) for _ in range(p)]; d = [rng.randrange(2) for _ in range(q)]
    M = [[rng.randrange(2) for _ in range(q + 1)] for _ in range(p + 1)]
    Ly = [rng.getrandbits(p) & ~((1 << (i + 1)) - 1) for i in range(p)]      # row i (0-based): y_k with k > i
    Kz = [rng.getrandbits(q) & ~((1 << (j + 1)) - 1) for j in range(q)]
    tt = 0
    for r in range(1 << N):
        y = [(r >> k) & 1 for k in range(p)]; z = [(r >> (p + k)) & 1 for k in range(q)]
        i = next((k for k in range(p) if (y[k] ^ c[k]) == 0), p); j = next((k for k in range(q) if (z[k] ^ d[k]) == 0), q)
        v = M[i][j]
        if j == q and i < p: v ^= bin(sum(y[k] << k for k in range(p)) & Ly[i]).count("1") & 1
        if i == p and j < q: v ^= bin(sum(z[k] << k for k in range(q)) & Kz[j]).count("1") & 1
        tt |= v << r
    return tt
def degree(N, tt):
    a = [(tt >> r) & 1 for r in range(1 << N)]
    for i in range(N):
        for r in range(1 << N):
            if (r >> i) & 1: a[r] ^= a[r ^ (1 << i)]
    return max((bin(r).count("1") for r in range(1 << N) if a[r]), default=-1)
if __name__ == "__main__":
    rng = random.Random(int(sys.argv[1])); p, q, count = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
    res = collections.Counter()
    for _ in range(count):
        tt = make(p, q, rng); N = p + q; d = degree(N, tt); t = time.time()
        k = p + q; r = xag.synth(N, tt, k, budget=400000)
        if r in (None, "unknown"): k = "none at p+q" if r is None else "unknown at p+q"
        else:
            while k > max(d - 1, 0):
                r = xag.synth(N, tt, k - 1, budget=15000)
                if r in (None, "unknown"): break
                k -= 1
        res[(d, k)] += 1; print(f"degree {d}: least found {k} (p+q = {p+q}) {time.time()-t:.1f}s", flush=True)
    print("(degree, least found):", sorted(res.items()))
