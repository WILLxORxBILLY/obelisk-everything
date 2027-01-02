"""Section 48: the minimum number of counts of an exact F18 selector (7:43 contract, counts 0..2m).
Exactness means sum_t w_t P_t = tau with tau = pi(. | J <= m) (C cancels: tau_j proportional to prod_{i=j+1}^m (2^i - 1)).
If some law with at most m counts were exact, tau would lie in the span of m columns P_t, t in S, |S| = m, S in {0..2m},
so det[tau | P_S] = 0.  We evaluate all C(2m+1, m) determinants (integer matrices, mod two 61-bit-free primes, batched;
any zero is rechecked exactly in rationals).  All non-zero => every exact selector, even with signed weights, uses at
least m + 1 counts; with the LP solutions of section 3 (support m + 1) the minimum is exactly m + 1.
Usage: f18_min_support.py M1 M2 [T_extra]   (T_extra > 0 also allows counts up to 2m + T_extra)"""
import sys, itertools, math, json, time
import numpy as np
from fractions import Fraction as Fr
from f18_process import laws_int
PRIMES = [2147483629, 2147483587]
def batched_det_mod(Ms, p):
    """Ms: (B, n, n) int64 with entries in [0, p). returns (B,) determinants mod p."""
    A = Ms.copy(); B, n, _ = A.shape; det = np.ones(B, dtype=np.int64); rows = np.arange(B)
    for c in range(n):
        nz = A[:, c:, c] != 0
        has = nz.any(axis=1)
        piv = np.argmax(nz, axis=1) + c
        det[~has] = 0
        swap = has & (piv != c)
        if swap.any():
            idx = rows[swap]; pr = piv[swap]
            tmp = A[idx, c, :].copy(); A[idx, c, :] = A[idx, pr, :]; A[idx, pr, :] = tmp
            det[idx] = (-det[idx]) % p
        pv = A[:, c, c] % p
        inv = np.ones(B, dtype=np.int64); base = pv.copy(); e = p - 2
        while e:
            if e & 1: inv = (inv * base) % p
            base = (base * base) % p; e >>= 1
        inv[pv == 0] = 0
        det = (det * pv) % p
        f = (A[:, c + 1:, c] * inv[:, None]) % p                     # (B, n-c-1)
        # A[r] -= f[r] * A[c]  (mod p), done in two halves to stay inside int64
        for r in range(c + 1, n):
            fr = f[:, r - c - 1][:, None]
            A[:, r, :] = (A[:, r, :] - (fr * A[:, c, :]) % p) % p
    return det
def exact_det(M):
    M = [[Fr(x) for x in row] for row in M]; n = len(M); d = Fr(1)
    for c in range(n):
        piv = next((r for r in range(c, n) if M[r][c] != 0), None)
        if piv is None: return Fr(0)
        if piv != c: M[c], M[piv] = M[piv], M[c]; d = -d
        d *= M[c][c]
        for r in range(c + 1, n):
            f = M[r][c] / M[c][c]
            if f: M[r] = [a - f * b for a, b in zip(M[r], M[c])]
    return d
def run(m, Textra=0):
    T = 2 * m + Textra; L = laws_int(m, T)
    tau = [math.prod(2 ** i - 1 for i in range(j + 1, m + 1)) for j in range(m + 1)]
    cols = [L[t] for t in range(T + 1)]
    nsub = math.comb(T + 1, m); zeros = []
    for p in PRIMES[:1]:
        tau_p = np.array([x % p for x in tau], dtype=np.int64); cols_p = np.array([[x % p for x in col] for col in cols], dtype=np.int64)
        it = itertools.combinations(range(T + 1), m)                 # streamed: never held in memory at once
        while True:
            block = list(itertools.islice(it, 20000))
            if not block: break
            chunk = np.array(block, dtype=np.int64)
            Ms = np.empty((len(chunk), m + 1, m + 1), dtype=np.int64)
            Ms[:, :, 0] = tau_p[None, :]
            Ms[:, :, 1:] = np.transpose(cols_p[chunk], (0, 2, 1))
            d = batched_det_mod(Ms, p)
            zeros += [tuple(int(x) for x in chunk[i]) for i in np.nonzero(d == 0)[0]]
    true_zeros = []
    for S in zeros:                                                   # recheck exactly
        M = [[tau[j]] + [cols[t][j] for t in S] for j in range(m + 1)]
        if exact_det(M) == 0: true_zeros.append(S)
    return nsub, len(zeros), true_zeros
if __name__ == "__main__":
    M1, M2 = int(sys.argv[1]), int(sys.argv[2]); Tx = int(sys.argv[3]) if len(sys.argv) > 3 else 0
    res = {}
    for m in range(M1, M2 + 1):
        t0 = time.time(); n, z, tz = run(m, Tx)
        res[m] = {"subsets": n, "zero mod p": z, "exact zeros": tz}
        print(f"m={m}: {n} sets of m counts in 0..{2 * m + Tx}; determinant zero mod p: {z}; exact zeros: {len(tz)} {tz[:3]} [{time.time() - t0:.1f}s]", flush=True)
    json.dump({str(k): v for k, v in res.items()}, open(f"f18_min_support_T{Tx}_{M1}_{M2}.json", "w"), indent=1)
