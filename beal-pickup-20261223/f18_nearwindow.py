"""Section 51: spread sets of span m + 1 and m + 2 (the window case is section 50).
If the counts of an exact W lie in [k, k + m + j], then W = x^k V with V = V_k + N*H, deg H <= j - 1, V_k = A x^-k mod N.
V has at most m non-zero coefficients among its m + j + 1 positions iff j + 1 of them vanish.
 j = 1: V = V_k + h N.  h = 0 is the window case; h != 0 needs V_k[i] + h N[i] = 0 at two positions i < i' <= m (the top
        coefficient is h): the ratios V_k[i]/N[i] must be pairwise distinct (and V_k[i] != 0 where N[i] = 0).
 j = 2: V = V_k + (h0 + h1 x) N; h1 = 0 reduces to j = 1 for the same k; h1 != 0 needs three positions z in 0..m+1 with
        det[ V_k[z], N[z], N[z-1] ] = 0 (columns: V_k, N, xN restricted to the three positions).
Exact conclusions only from primes where no scaled node vanishes; equal mod a valid prime is required for equality.
Usage: f18_nearwindow.py j M"""
import sys, json, itertools
import numpy as np
PR = [9223372036854775783, 4611686018427387847, 2305843009213693921]
def inv(a, p): return pow(a % p, p - 2, p)
def setup(m, p):
    n = m + 1
    u = [2 ** (n - s) - 2 ** s + 1 for s in range(m + 1)]
    if any(x % p == 0 for x in u): return None
    L = [(inv(2 ** s, p) - (2 ** s - 1) * inv(2 ** n, p)) % p for s in range(m + 1)]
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
    N0i = inv(N[0], p); xinv = [(-c * N0i) % p for c in N[1:]]
    Vs = []; V = A[:]
    for k in range(m + 1):
        Vs.append(V[:]); V0 = V[0]; W = V[1:] + [0]; V = [(w + V0 * xi) % p for w, xi in zip(W, xinv)]
    return N, Vs
def j1_bad(m, p, N, Vs):
    bad = []
    for k in range(m):                                    # window [k, k+m+1] must stay inside 0..2m: k <= m-1
        V = Vs[k]; seen = {}
        for i in range(m + 1):
            if N[i] == 0:
                if V[i] == 0: bad.append((k, i, "zero"))
                continue
            r = V[i] * inv(N[i], p) % p
            if r in seen: bad.append((k, seen[r], i))
            seen[r] = i
    return bad
def j2_bad(m, p, N, Vs):
    bad = []
    Np = N + [0]; xN = [0] + N                             # positions 0..m+1
    for k in range(m - 1):                                # window [k, k+m+2] inside 0..2m: k <= m-2
        V = Vs[k] + [0]
        for z in itertools.combinations(range(m + 2), 3):
            a = [[V[i], Np[i], xN[i]] for i in z]
            d = (a[0][0] * (a[1][1] * a[2][2] - a[1][2] * a[2][1]) - a[0][1] * (a[1][0] * a[2][2] - a[1][2] * a[2][0])
                 + a[0][2] * (a[1][0] * a[2][1] - a[1][1] * a[2][0])) % p
            if d == 0: bad.append((k, z))
    return bad
if __name__ == "__main__":
    j, M = int(sys.argv[1]), int(sys.argv[2]); res = {}
    for m in range(2, M + 1):
        hits = None; valid = 0
        for p in PR:
            st = setup(m, p)
            if st is None: continue
            valid += 1
            b = set(map(str, (j1_bad if j == 1 else j2_bad)(m, p, *st)))
            hits = b if hits is None else hits & b
        assert valid >= 2
        res[m] = sorted(hits)
        if hits or m % 10 == 0 or m < 5: print(f"j={j} m={m}: candidate coincidences (equal mod every valid prime): {sorted(hits)[:4]}", flush=True)
    print(f"j={j}, m = 2..{M}: lengths with a coincidence: {[m for m, v in res.items() if v]}")
    json.dump({str(k): v for k, v in res.items()}, open(f"f18_nearwindow_j{j}.json", "w"))
