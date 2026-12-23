"""B05/B06 pick-up: the enacted random F18 process, replayed from the definitions.

Space V = GF(2)^(2m) with the F8 comparison B (m positive anchor pairs, silent across pairs).
Turn T_v(x) = x + B(v,x) v.  R = the retained half (one profile from each pair).
W_0 = R, W_{t+1} = T_v(W_t) with v uniform on all of V.  J_t = dim(W_t ∩ R).
Exact arithmetic throughout (fractions.Fraction); pi is bracketed by exact rationals.
"""
from fractions import Fraction as Fr
from itertools import combinations
import sys, time

# ---------- 1. brute force of the true process on subspaces ----------
def Bform(x, y, m):
    s = 0
    for i in range(m):
        s ^= ((x >> (2*i)) & 1) & ((y >> (2*i+1)) & 1)
        s ^= ((x >> (2*i+1)) & 1) & ((y >> (2*i)) & 1)
    return s

def span(vs):
    S = {0}
    for v in vs:
        S |= {s ^ v for s in S}
    return frozenset(S)

def brute(m):
    N = 1 << (2*m)
    R = span([1 << (2*i) for i in range(m)])
    turn = lambda v, W: frozenset(x ^ (v if Bform(v, x, m) else 0) for x in W)
    seen = {R}; frontier = [R]
    while frontier:
        nxt = []
        for W in frontier:
            for v in range(N):
                W2 = turn(v, W)
                if W2 not in seen:
                    seen.add(W2); nxt.append(W2)
        frontier = nxt
    dim = lambda S: len(S).bit_length() - 1
    ok = True
    for W in seen:
        j = dim(W & R)
        cnt = {-1: 0, 0: 0, 1: 0}
        for v in range(N):
            cnt[dim(turn(v, W) & R) - j] += 1
        exp = {-1: Fr(1) - Fr(1, 2**j), 0: (Fr(1, 2**j) + Fr(1, 2**m)) / 2, 1: (Fr(1, 2**j) - Fr(1, 2**m)) / 2}
        ok &= all(Fr(cnt[d], N) == exp[d] for d in cnt)
    # B06: a fixed forced question r in R: survival exactly 1/2, return law F_n
    r = 1
    okS = all(sum(1 for v in range(N) if r in turn(v, W)) * 2 == N for W in seen if r in W)
    dist = {R: Fr(1)}; okF = True
    for n in range(0, 9):
        Fn = sum(pr for W, pr in dist.items() if r in W)
        okF &= Fn == Fr(1, 2**m + 1) + Fr(2**m, 2**m + 1) * Fr(2**m - 1, 2**(m+1))**n
        new = {}
        for W, pr in dist.items():
            for v in range(N):
                W2 = turn(v, W); new[W2] = new.get(W2, 0) + pr / N
        dist = new
    print(f" m={m}: {len(seen)} reachable subspaces; turn probabilities match on every one: {ok}; "
          f"survival exactly 1/2: {okS}; return law F_n (n=0..8): {okF}")

# ---------- 2. the birth/death chain on J ----------
def step(P, m):
    Q = [Fr(0)] * (m + 1)
    for j, x in enumerate(P):
        if not x: continue
        dn = 1 - Fr(1, 2**j); st = (Fr(1, 2**j) + Fr(1, 2**m)) / 2; up = (Fr(1, 2**j) - Fr(1, 2**m)) / 2
        if j > 0: Q[j-1] += x * dn
        Q[j] += x * st
        if j < m: Q[j+1] += x * up
    return Q

def laws(m, T):
    P = [Fr(0)] * m + [Fr(1)]
    out = [P]
    for _ in range(T):
        P = step(P, m); out.append(P)
    return out

def poly_Fm(m):
    c = [Fr(1)]
    for r in range(1, m + 1):
        n = [Fr(0)] * (len(c) + 1)
        for i, x in enumerate(c):
            n[i] += x * Fr(2**r, 2**r + 1); n[i+1] += x * Fr(1, 2**r + 1)
        c = n
    return c

KB = 5000          # fixed-point bits
NB = 5200          # factors of the infinite product that are multiplied in
def pi_bounds(jmax):
    """exact rational brackets lo_j <= pi_j <= hi_j, width about 2^-(KB-14)."""
    q = 1 << KB
    for r in range(1, NB + 1):
        q += q >> r                      # floor each step: error < 1 unit per step
    Qlo, Qhi = Fr(q, 1 << KB), Fr(q + NB + 1, 1 << KB) * (1 + Fr(1, 2**(NB-1)))
    Clo, Chi = 1 / Qhi, 1 / Qlo
    lo, hi, d = [], [], 1
    for j in range(jmax + 1):
        if j: d *= 2**j - 1
        lo.append(Clo / d); hi.append(Chi / d)
    return lo, hi

def laws_int(m, T):
    """exact integer laws: P_t[j] = out[t][j] / 2^((m+1) t)."""
    P = [0] * m + [1]; out = [P]
    for _ in range(T):
        Q = [0] * (m + 1)
        for j, x in enumerate(P):
            if not x: continue
            if j > 0: Q[j-1] += x * ((2**j - 1) << (m + 1 - j))
            Q[j] += x * (2**(m-j) + 1)
            if j < m: Q[j+1] += x * (2**(m-j) - 1)
        P = Q; out.append(P)
    return out

def tv_fix(Pint, shift, pif, tailf, m):
    """dTV in units of 2^-KB (error below m+2 units). Pint/2^shift is the law."""
    s = tailf
    for j in range(m + 1):
        pj = (Pint[j] << KB) >> shift if shift <= KB else Pint[j] >> (shift - KB)
        if pif[j] > pj: s += pif[j] - pj
    return s

def tv(P, pim, m):
    return sum(max(pim[j] - P[j], 0) for j in range(m + 1)) + (1 - sum(pim[:m+1]))

if __name__ == "__main__":
    print("== 1. true process on subspaces, every reachable subspace and every actor")
    for m in (1, 2, 3):
        brute(m)

    print("== 2. chain facts (exact)")
    lo, hi = pi_bounds(140); pim = [(a + b) / 2 for a, b in zip(lo, hi)]
    print("  C =", float(hi[0]), " bracket width < 2^-%d" % (NB - 2))
    ok_stat = ok_sign = True
    for m in range(1, 13):
        st = poly_Fm(m); ok_stat &= step(st, m) == st
        L = laws(m, 12)
        ok_sign &= all(sum(x * (-2)**j for j, x in enumerate(L[t])) == (-2)**m * (Fr(-1, 2) + Fr(3, 2**(m+1)))**t
                       for t in range(13))
    print("  stationary law = coefficients of prod (2^r+z)/(2^r+1), m=1..12:", ok_stat)
    print("  E[(-2)^J_t] = (-2)^m (-1/2 + 3/2^(m+1))^t, m=1..12, t=0..12:", ok_sign)
    okmax = True
    for m in range(1, 41):
        st = poly_Fm(m)
        d = tv(st, pim, m)
        a = 1; prodm = Fr(1)
        for r in range(1, m + 1): prodm *= Fr(2**r, 2**r + 1)
        series = sum(pim[j] * Fr(1, 2**(m*j)) for j in range(1, 141))
        okmax &= abs(d - (prodm - pim[0])) < Fr(1, 2**3000) and abs(d - series) < Fr(1, 2**3000)
    print("  dTV(stationary, pi) = prod_{r<=m} 2^r/(2^r+1) - C = sum_j pi_j 2^(-mj), m=1..40:", okmax)

    print("== 3. best single stopping count (record: 2m-1 for m<=8, 2m for 9<=m<=64)")
    MMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 100
    pif = [int(x * (1 << KB)) for x in pim]
    res = {}; t0 = time.time()
    for m in range(1, MMAX + 1):
        tailf = (1 << KB) - sum(pif[:m+1])
        T = 6 * m + 40
        L = laws_int(m, T)
        ds = [tv_fix(L[t], (m + 1) * t, pif, tailf, m) for t in range(T + 1)]
        best = min(range(T + 1), key=lambda t: ds[t])
        second = min(d for t, d in enumerate(ds) if t != best)
        assert second - ds[best] > (1 << (KB - 1500)), (m, "margin too small")
        stat = int(tv(poly_Fm(m), pim, m) * (1 << KB))
        # beyond the window: |P_t - stationary|_1 <= (window gap) shrinking; check the last
        # window values already sit above the best by a margin that the tail cannot undo
        assert min(ds[T-20:]) - ds[best] > (1 << (KB - 1500))
        res[m] = (best, ds[best] / stat, ds[best] * 2**m / (1 << KB))
    runs = []
    for m in range(1, MMAX + 1):
        off = res[m][0] - 2 * m
        if runs and runs[-1][0] == off: runs[-1][2] = m
        else: runs.append([off, m, m])
    print("  best t minus 2m, by range of m:", [(f"t=2m{o:+d}" if o else "t=2m", f"m={a}..{b}") for o, a, b in runs])
    print("  best error * 2^m at m=1..10:", [round(res[m][2], 6) for m in range(1, 11)])
    print("  best / stationary distance at m=16,32,64,%d:" % MMAX, [round(res[m][1], 6) for m in (16, 32, 64, MMAX)],
          " (record: ratio -> 2/3)")
    print("  time %.0fs" % (time.time() - t0))

    print("== 4. three lengths 2m-2, 2m-1, 2m with weights 1/6, 1/2, 1/3")
    for m in (6, 10, 14, 18, 22, 26, 30):
        L = laws(m, 2 * m)
        mix = [L[2*m-2][j] / 6 + L[2*m-1][j] / 2 + L[2*m][j] / 3 for j in range(m + 1)]
        print(f"  m={m}: dTV * 4^m = {float(tv(mix, pim, m) * 4**m):.6f}   (single best * 2^m = "
              f"{float(min(tv(P, pim, m) for P in L) * 2**m):.6f})")
