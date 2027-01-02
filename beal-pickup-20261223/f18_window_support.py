"""Section 50: the window case of the m + 1 conjecture, for every m up to M.
Exact selectors are exactly the polynomials W = A/A(1) (mod N), N = prod_s (x - L_s) (section 50).  If the counts of W lie in
a window [k, k + m] of m + 1 consecutive counts, then W = x^k V with deg V <= m, so V = V_k := A x^(-k) mod N (unique; x is
invertible mod N because 0 is not a node).  So: no exact selector with at most m counts inside any window of m + 1
consecutive counts (0 <= k <= m, i.e. counts up to 2m) iff every V_k, k = 0..m, has all m + 1 coefficients non-zero.
Computed mod two primes; a coefficient is reported zero only if zero mod both (then it would be rechecked exactly).
Usage: f18_window_support.py M"""
import sys, json
PR = [9223372036854775783, 4611686018427387847, 2305843009213693921]   # primes below 2^63, 2^62, 2^61 (checked by sympy.isprime); not Mersenne
def inv(a, p): return pow(a % p, p - 2, p)
def run(m, p):
    n = m + 1
    L = [(inv(2 ** s, p) - (2 ** s - 1) * inv(2 ** n, p)) % p for s in range(m + 1)]
    u = [2 ** (n - s) - 2 ** s + 1 for s in range(m + 1)]
    if any(x % p == 0 for x in u): return None            # N(0) = 0 mod p: this prime is not valid for this m
    def mul(a, b):
        out = [0] * (len(a) + len(b) - 1)
        for i, x in enumerate(a):
            if x:
                for j, y in enumerate(b): out[i + j] = (out[i + j] + x * y) % p
        return out
    A = [0] * (m + 1); pp = [1]
    for i in range(m + 1):
        c2 = pow(2, i * (i + 3) // 2, p)
        for k, c in enumerate(pp): A[k] = (A[k] + c2 * c) % p
        pp = mul(pp, [(-L[m - i]) % p, 1])
    N = [1]
    for s in range(m + 1): N = mul(N, [(-L[s]) % p, 1])
    N0i = inv(N[0], p); xinv = [(-c * N0i) % p for c in N[1:]]   # x^{-1} mod N, degree m
    V = A[:]; zeros = []
    for k in range(m + 1):
        zeros += [(k, i) for i, c in enumerate(V) if c == 0]
        # V <- V * x^{-1} mod N  (degree stays <= m): V*x^{-1} = (V - V(0)... ) use: V x^{-1} = (V - V0)/x + V0 x^{-1}
        V0 = V[0]; W = V[1:] + [0]
        V = [(w + V0 * xi) % p for w, xi in zip(W, xinv)]
    return zeros
if __name__ == "__main__":
    M = int(sys.argv[1]); out = {}
    for m in range(2, M + 1):
        runs = [r for r in (run(m, p) for p in PR) if r is not None]
        assert len(runs) >= 2, f"fewer than two valid primes at m = {m}"
        z = set(runs[0])
        for r in runs[1:]: z &= set(r)          # a coefficient non-zero mod any valid prime is non-zero
        out[m] = sorted(z)
        if z or m % 25 == 0 or m < 6: print(f"m={m}: coefficients of V_0..V_m zero mod both primes: {sorted(z)[:6]}", flush=True)
    bad = {m: v for m, v in out.items() if v}
    print(f"m = 2..{M}: windows where full support fails: {bad}")
    json.dump({str(k): v for k, v in out.items()}, open("f18_window_support.json", "w"))
