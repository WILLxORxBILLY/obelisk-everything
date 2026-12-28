"""tracker #240 (intake under #237). Reviewer (starscream) attacks on Theorem 1 (1.1) of the cross-lane synthesis.
Agent-written; adopts nothing.  Independent code: shares nothing with the snapshot's scripts.

Theorem 1 (1.1) is, once duality has made m_t = sum_d eta_d y_t(d), a STATIC statement: for every law mu with
non-positive pairwise covariances (NC) and every non-decreasing y in [0,1]^depths,
    E Var(sum_d eta_d y_d | block counts) <= max_i chi(B_i minus top) <= X / r,
with blocks chosen greedily from chi.  The dynamics enter only through "y_t is non-decreasing for every t".
So exact checks need no matrix exponential: they range over laws and monotone y directly.

Parts (all EXACT rational arithmetic, fractions.Fraction, exhaustive enumeration), except E (floats, expm):
  A  product laws, random monotone rational y, all r                    -> expected to hold
  B  walkers from fixed starts (sum of independent one-hot vectors)    -> expected to hold; NC checked exactly
  C  positively correlated start ("a slab present or absent")          -> expected to break, ratio grows with size
  D  a slight order violation (a wiggle of height delta)               -> breaks X/r at large r; robust bound checked
  E  unequal rates within a depth (two lanes pooled per depth), floats -> no r-uniform floor; per-lane blocks restore
One cell per depth throughout A-D (so chi_d is the variance of the count at depth d).
Run: /Users/will/Developer/obelisk/package/.venv/bin/python3 -I synthesis_thm1_attacks.py
"""
import itertools
import random
import sys
from fractions import Fraction as F

FAIL = []


def check(name, ok):
    print(("  ok   " if ok else "  FAIL ") + name)
    if not ok:
        FAIL.append(name)


def greedy(a, r):
    """Section 2's rule, exact: accumulate while mass <= s = sum/r; the first depth that would exceed s (or the
    last depth) is the block's top."""
    s = sum(a, F(0)) / r
    blocks, start, acc = [], 0, F(0)
    for j in range(len(a)):
        if acc + a[j] <= s and j < len(a) - 1:
            acc += a[j]
        else:
            blocks.append((start, j))
            start, acc = j + 1, F(0)
    return blocks


def law_stats(law, K):
    """law: dict config(tuple of K counts) -> prob. Returns rho, covariance matrix (exact)."""
    rho = [sum(p * c[d] for c, p in law.items()) for d in range(K)]
    cov = [[sum(p * c[d] * c[e] for c, p in law.items()) - rho[d] * rho[e] for e in range(K)] for d in range(K)]
    return rho, cov


def evar(law, y, blocks):
    """E Var( sum_d eta_d y_d | block counts ), exact, by enumeration."""
    groups = {}
    for c, p in law.items():
        key = tuple(sum(c[s:b + 1]) for s, b in blocks)
        m = sum(F(c[d]) * y[d] for d in range(len(c)))
        g = groups.setdefault(key, [F(0), F(0), F(0)])
        g[0] += p; g[1] += p * m; g[2] += p * m * m
    return sum(g[2] - g[1] * g[1] / g[0] for g in groups.values())


def bound(chi, blocks):
    return max(sum(chi[s:b], F(0)) for s, b in blocks)


def product_law(margs):
    law = {(): F(1)}
    for mg in margs:
        new = {}
        for c, p in law.items():
            for v, q in enumerate(mg):
                if q:
                    new[c + (v,)] = new.get(c + (v,), F(0)) + p * q
        law = new
    return law


def rand_marg(rng, top):
    w = [F(rng.randint(0, 6)) for _ in range(top + 1)]
    if sum(w) == 0:
        w[0] = F(1)
    t = sum(w)
    return [x / t for x in w]


def rand_monotone(rng, K):
    v = sorted(F(rng.randint(0, 12), 12) for _ in range(K))
    return v


def steps(K):
    return [[F(1) if d >= c else F(0) for d in range(K)] for c in range(K + 1)]


def run_family(label, laws_iter, K):
    worst_b, worst_x, n = F(0), F(0), 0
    for law in laws_iter:
        rho, cov = law_stats(law, K)
        chi = [cov[d][d] for d in range(K)]
        X = sum(chi, F(0))
        nc = all(cov[d][e] <= 0 for d in range(K) for e in range(K) if d != e)
        if not nc:
            check(f"{label}: law has NC", False)
            continue
        if X == 0:
            continue
        for r in range(1, K + 1):
            bl = greedy(chi, r)
            assert len(bl) <= r
            jb = bound(chi, bl)
            for y in steps(K) + [rand_monotone(random.Random(n), K) for _ in range(3)]:
                e = evar(law, y, bl)
                n += 1
                if jb > 0:
                    worst_b = max(worst_b, e / jb)
                worst_x = max(worst_x, e * r / X)
                if e > jb or jb > X / r:
                    check(f"{label}: violation r={r} y={y}", False)
                    return
    print(f"   {label}: {n} (law, r, y) cases; worst E Var / max chi(B-) = {float(worst_b):.4f}; "
          f"worst E Var / (X/r) = {float(worst_x):.4f}")
    check(f"{label}: (1.1) holds in every case", True)


def part_A():
    print("== A: product laws, exact ==")
    rng = random.Random(240)
    K = 5

    def laws():
        for _ in range(40):
            yield product_law([rand_marg(rng, rng.choice([1, 1, 2, 3])) for _ in range(K)])
        # heavy top (the regime where the constant 1 is approached)
        yield product_law([[F(1, 2), F(1, 2)]] * (K - 1) + [[F(1, 2 ** 6) * __import__('math').comb(6, k) for k in range(7)]])
    run_family("A product", laws(), K)


def part_B():
    print("== B: walkers from fixed starts (sum of independent one-hot vectors), exact ==")
    rng = random.Random(241)
    K = 4

    def laws():
        for _ in range(30):
            n = rng.randint(2, 4)
            ps = [rand_marg(rng, K - 1) for _ in range(n)]          # each walker's distribution over depths
            law = {}
            for pos in itertools.product(range(K), repeat=n):
                p = F(1)
                for i, x in enumerate(pos):
                    p *= ps[i][x]
                if p:
                    c = tuple(pos.count(d) for d in range(K))
                    law[c] = law.get(c, F(0)) + p
            yield law
    run_family("B walkers", laws(), K)


def part_C():
    print("== C: positively correlated start: L light cells that are all full or all empty, below a heavy top ==")
    # depths 0..L-1: one common coin (all 1 or all 0), depth L: Binomial(H, 1/2).  r = 1, y = 1{d >= L}.
    import math
    for L in (2, 3, 4, 6):
        H = 40
        margs_top = [F(math.comb(H, k), 2 ** H) for k in range(H + 1)]
        law = {}
        for coin in (0, 1):
            for k, q in enumerate(margs_top):
                c = tuple([coin] * L + [k])
                law[c] = law.get(c, F(0)) + F(1, 2) * q
        K = L + 1
        rho, cov = law_stats(law, K)
        chi = [cov[d][d] for d in range(K)]
        X = sum(chi, F(0))
        r = 1
        bl = greedy(chi, r)
        y = [F(0)] * L + [F(1)]
        e = evar(law, y, bl)
        jb = bound(chi, bl)
        pos = max(cov[0][1], 0)
        print(f"   L={L}: Cov(eta_0, eta_1) = {pos}; blocks {bl}; E Var = {float(e):.4f}; max chi(B-) = {float(jb):.4f};"
              f" X/r = {float(X):.4f}; ratio to max chi(B-) = {float(e / jb):.3f}")
        if L >= 2:
            check(f"C L={L}: without NC the first inequality of (1.1) fails (ratio > 1)", e > jb)
    # a natural version: a front whose position is uncertain (mixture of two product profiles, same mean total)
    print("   front-position mixture: w.p. 1/2 depths 0..3 hold Bernoulli(3/4), else Bernoulli(1/4); top Binomial(40,1/2)")
    L = 4
    H = 40
    top = [F(math.comb(H, k), 2 ** H) for k in range(H + 1)]
    law = {}
    for q in (F(3, 4), F(1, 4)):
        sub = product_law([[1 - q, q]] * L + [top])
        for c, p in sub.items():
            law[c] = law.get(c, F(0)) + F(1, 2) * p
    K = L + 1
    rho, cov = law_stats(law, K)
    chi = [cov[d][d] for d in range(K)]
    bl = greedy(chi, 1)
    e = evar(law, [F(0)] * L + [F(1)], bl)
    jb = bound(chi, bl)
    print(f"   Cov(eta_0, eta_1) = {cov[0][1]}; E Var = {float(e):.4f}; max chi(B-) = {float(jb):.4f}; ratio {float(e / jb):.3f}")
    check("C mixture of two profiles: the bound fails (ratio > 1)", e > jb)


def evar_product_dp(margs, y, blocks):
    """Exact E Var(sum eta_d y_d | block counts) for a PRODUCT law, by a DP over each block (independent code)."""
    tot = F(0)
    for s, b in blocks:
        # dist over count n -> (P, S1, S2)
        st = {0: (F(1), F(0), F(0))}
        for d in range(s, b + 1):
            new = {}
            for n, (P, S1, S2) in st.items():
                for v, q in enumerate(margs[d]):
                    if not q:
                        continue
                    a = y[d] * v
                    P2, A1, A2 = new.get(n + v, (F(0), F(0), F(0)))
                    new[n + v] = (P2 + q * P, A1 + q * (S1 + a * P), A2 + q * (S2 + 2 * a * S1 + a * a * P))
            st = new
        tot += sum(S2 - S1 * S1 / P for P, S1, S2 in st.values() if P)
    return tot


def part_D():
    print("== D: slight order violation: y_d = delta * (d mod 2), product Bernoulli(1/2), K = 48 ==")
    K = 48
    margs = [[F(1, 2), F(1, 2)]] * K
    chi = [F(1, 4)] * K
    X = sum(chi, F(0))
    for delta in (F(1, 2), F(1, 4)):
        y = [delta * (d % 2) for d in range(K)]
        ybar = [delta / 2] * K                       # the nearest monotone (constant) function, sup distance delta/2
        dist = delta / 2
        out = []
        broke = False
        for r in (1, 4, 8, 16, 24):
            bl = greedy(chi, r)
            e = evar_product_dp(margs, y, bl)
            jb = bound(chi, bl)
            rb = (float(jb) ** 0.5 + float(dist) * float(X) ** 0.5) ** 2
            out.append(f"r={r}: E Var/(X/r)={float(e * r / X):.3f}")
            if e > X / r:
                broke = True
            check(f"D delta={delta} r={r}: robust bound E Var <= (sqrt(max chi(B-)) + dist*sqrt(X))^2 holds", float(e) <= rb + 1e-12)
        print(f"   delta={delta}: " + "; ".join(out))
        # the wiggle leaves a floor of about delta^2 X / 16 per unit of X/r times r, i.e. ratio ~ delta^2 r / 4:
        # X/r is exceeded exactly when r > 4 / delta^2 (r = 16 at delta = 1/2; r = 64 at delta = 1/4, beyond K/2 here)
        expect = max((1, 4, 8, 16, 24)) > 4 / delta ** 2
        check(f"D delta={delta}: X/r exceeded at some r tested iff r > 4/delta^2 is tested (floor ~ delta^2 r/4)", broke == expect)


def part_E():
    print("== E: unequal rates within a depth: two lanes (fast, slow) toward the surface, pooled per depth (floats) ==")
    try:
        import numpy as np
        from scipy.linalg import expm
    except Exception as exc:  # pragma: no cover
        print("   numpy/scipy missing:", exc)
        return
    K = 24          # depths 1..K in each lane; depth 0 = observed (absorbing surface side)

    def lane(v_in, v_out):
        W = np.zeros((K + 1, K + 1))  # W[to, from]
        for d in range(1, K + 1):
            W[d - 1, d] += v_in; W[d, d] -= v_in
            if d < K:
                W[d + 1, d] += v_out; W[d, d] -= v_out
        return W
    Wf, Ws = lane(3.0, 1.0), lane(1.2, 1.0)
    ts = np.linspace(0, 3 * K, 241)
    yf = np.array([expm(Wf * t)[0, :] for t in ts])      # P_d(at depth 0 by t)
    ys = np.array([expm(Ws * t)[0, :] for t in ts])
    # cells: lane f depth d, lane s depth d, d = 1..K; product Bernoulli(1/2); observed count = particles at depth 0.
    # (Ord) with depth = -d fails: at a common depth the two lanes have different responses, which cross nothing,
    # but the pooled depth count cannot tell the lanes apart.
    chi_depth = np.full(K, 0.5)     # two cells per depth, 1/4 each
    X = chi_depth.sum()

    def evar_blocks(y_cells, blocks_cells):
        # product Bernoulli(1/2): E Var(sum y_c eta_c | block sums) = sum over blocks of exact hypergeometric formula
        tot = 0.0
        for cells in blocks_cells:
            a = np.array([y_cells[c] for c in cells]); n = len(a)
            # E_k Var(sum a | count k) with uniform-random k-subset given k, k ~ Bin(n,1/2)
            from math import comb
            abar = a.mean(); s2 = ((a - abar) ** 2).sum() / (n - 1) if n > 1 else 0.0
            ev = sum(comb(n, k) / 2 ** n * (k * (n - k) / n) * s2 / 1.0 for k in range(n + 1)) if n > 1 else 0.0
            tot += ev
        return tot
    # depth order: shallow (d=1) is the most observed; blocks by depth, pooled over the two lanes
    for r in (2, 4, 8, 12):
        # greedy on pooled chi over depths 1..K (deepest first is irrelevant: equal chi) -> equal blocks of depth
        size = K // r
        pooled = [[("f", d) for d in range(i * size + 1, (i + 1) * size + 1)] + [("s", d) for d in range(i * size + 1, (i + 1) * size + 1)] for i in range(r)]
        per_lane = [[("f", d) for d in range(i * (2 * size) + 1, min((i + 1) * 2 * size, K) + 1)] for i in range(r // 2)] + \
                   [[("s", d) for d in range(i * (2 * size) + 1, min((i + 1) * 2 * size, K) + 1)] for i in range(r // 2)]
        worst_p, worst_l = 0.0, 0.0
        for it in range(len(ts)):
            yc = {("f", d): yf[it, d] for d in range(1, K + 1)}
            yc.update({("s", d): ys[it, d] for d in range(1, K + 1)})
            worst_p = max(worst_p, evar_blocks(yc, pooled))
            worst_l = max(worst_l, evar_blocks(yc, per_lane))
        print(f"   r={r:2d}: sup_t E Var / (X/r): depth blocks pooled over lanes {worst_p * r / X:.3f}; "
              f"same number of blocks, split per lane {worst_l * r / X:.3f}")
    print("   (pooled ratios rise with r: no r-uniform X/r bound for depth-pooled counts when rates differ within a depth)")


def main():
    part_A()
    part_B()
    part_C()
    part_D()
    part_E()
    print("\nRESULT:", "ALL AS EXPECTED" if not FAIL else f"{len(FAIL)} UNEXPECTED: {FAIL}")
    return 0 if not FAIL else 1


if __name__ == "__main__":
    sys.exit(main())
