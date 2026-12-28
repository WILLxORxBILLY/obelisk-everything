"""B16 range: local tests for a collision between a list a of length n and a list b of
length m with equal power means 1..K-1 (K = n = p in the Beal setting).

Equal means 1..K-1  <=>  n * sum f(b_i) = m * sum f(a_i) for every polynomial f of degree < K
                    <=>  n * sum_i X^(b_i) - m * sum_i X^(a_i) is divisible by (X-1)^K.
Integer lists can be shifted and divided by a prime l as long as all entries of both lists
are congruent mod l, so a collision can be taken "primitive at l": not all entries congruent.
For a prime l this file decides by exact dynamic programming whether a primitive solution
exists modulo l^r, with f running over the binomials C(x,1..K-1) (they span the
integer-valued polynomials, so nothing is lost).  No solution mod l^r = no collision at all.
"""
import numpy as np, sys, time
from math import comb

def reach(n_max, l, r, K):
    """R[n][flag] = boolean array over (Z/l^r)^(K-1) of vectors sum_i (C(x_i,k))_k that a
    list of length n can reach; flag c < l: all entries congruent to c mod l; flag l: mixed."""
    M = l ** r
    # C(x,k) mod l^r depends on x modulo l^(r + v_l(k!)); take the largest need
    def vfact(k):
        v = 0; q = l
        while q <= k: v += k // q; q *= l
        return v
    e = r + max(vfact(k) for k in range(1, K))
    X = l ** e
    vecs = {}
    for x in range(X):
        v = tuple(comb(x, k) % M for k in range(1, K))
        vecs.setdefault((x % l, v), None)
    shape = (M,) * (K - 1)
    cur = [np.zeros(shape, dtype=bool) for _ in range(l + 1)]
    start = np.zeros(shape, dtype=bool); start[(0,) * (K - 1)] = True
    out = {0: None}
    for n in range(1, n_max + 1):
        new = [np.zeros(shape, dtype=bool) for _ in range(l + 1)]
        for (c, v) in vecs:
            if n == 1:
                new[c] |= np.roll(start, v, axis=tuple(range(K - 1)))
            else:
                new[c] |= np.roll(cur[c], v, axis=tuple(range(K - 1)))
                mixed_src = cur[l].copy()
                for c2 in range(l):
                    if c2 != c: mixed_src |= cur[c2]
                new[l] |= np.roll(mixed_src, v, axis=tuple(range(K - 1)))
        cur = new
        out[n] = [a.copy() for a in cur]
    return out, M

def compatible(RA, RB, n, m, l, M, K):
    """is there a primitive pair with n * vB = m * vA mod M ?"""
    idx = np.indices((M,) * (K - 1)).reshape(K - 1, -1)
    def image(arr, mult):
        img = np.zeros((M,) * (K - 1), dtype=bool)
        sel = arr.reshape(-1)
        if sel.any():
            pts = (idx[:, sel] * mult) % M
            img[tuple(pts)] = True
        return img
    for fa in range(l + 1):
        A = image(RA[fa], m)
        if not A.any(): continue
        for fb in range(l + 1):
            if fa == fb and fa < l: continue          # all entries of both lists congruent
            if (A & image(RB[fb], n)).any(): return True
    return False

if __name__ == "__main__":
    n = int(sys.argv[1]); mmax = int(sys.argv[2]); K = n
    tests = [tuple(int(v) for v in t.split(":")) for t in sys.argv[3:]] or [(2, 5), (3, 3), (5, 2)]
    res = {}
    for l, r in tests:
        t0 = time.time()
        R, M = reach(max(mmax, n), l, r, K)
        res[(l, r)] = {m: compatible(R[n], R[m], n, m, l, M, K) for m in range(1, mmax + 1)}
        print(f"prime {l}, modulus {l}^{r}: lengths m with NO primitive solution:",
              [m for m in range(1, mmax + 1) if not res[(l, r)][m]], f"[{time.time()-t0:.0f}s]", flush=True)
    blocked = [m for m in range(1, mmax + 1) if not all(res[t][m] for t in res)]
    print(f"n={n}: lengths m <= {mmax} with a proof of no collision by these tests:", blocked)
    print(f"        lengths not excluded:", [m for m in range(1, mmax + 1) if m not in blocked])
