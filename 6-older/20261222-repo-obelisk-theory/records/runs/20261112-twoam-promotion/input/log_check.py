#!/usr/bin/env python3
"""Entry 3 of the thought-experiment notes. Agent-written; speculation; standard library only.

Places on the cone's region are stretches [ac, dn], 1 <= ac <= dn <= N (as in mix_check.py).
"Down reading" of a pattern at patch k = total over places whose down point is k (a column total);
"across reading" at patch k = total over places whose across point is k (a row total).

Parts
  G  sums against products under a field that is a down-profile plus an across-profile
  H  out-and-back as the product of the two readings
  I  the switch under four kinds of reply
"""
import math, random, sys
from mix_check import jacobi, places, cast, dot

# ---------- G ----------
def chain(n, Phi, tau):
    """one tick of a conserving walk on a line with rates set by a field; returns matrix M[x][y] (from y to x)"""
    M = [[0.0] * n for _ in range(n)]
    for x in range(n): M[x][x] = 1.0
    for x in range(n - 1):
        k = math.exp((Phi[x + 1] - Phi[x]) / 2)
        M[x + 1][x] += tau * k; M[x][x] -= tau * k
        M[x][x + 1] += tau / k; M[x + 1][x + 1] -= tau / k
    return M

def partG():
    print("== G. Sums against products ==")
    random.seed(3)
    I, J, tau, ticks = 7, 6, 0.08, 150
    A = [random.uniform(-1, 1) for _ in range(I)]; B = [random.uniform(-1, 1) for _ in range(J)]
    Mi, Mj = chain(I, A, tau), chain(J, B, tau)
    def tick(u):  # across-links, then down-links
        v = [[sum(Mi[i][k] * u[k][j] for k in range(I)) for j in range(J)] for i in range(I)]
        return [[sum(Mj[j][k] * v[i][k] for k in range(J)) for j in range(J)] for i in range(I)]
    def readings(u): return [sum(r) for r in u], [sum(u[i][j] for i in range(I)) for j in range(J)]
    def logsq(u): return max(abs(math.log(u[i + 1][j + 1] * u[i][j] / (u[i + 1][j] * u[i][j + 1]))) for i in range(I - 1) for j in range(J - 1))
    def addsq(u): return max(abs(u[i + 1][j + 1] + u[i][j] - u[i + 1][j] - u[i][j + 1]) for i in range(I - 1) for j in range(J - 1))
    u0 = [[random.uniform(0.2, 2.0) for _ in range(J)] for _ in range(I)]
    T = sum(map(sum, u0)); m0, n0 = readings(u0)
    r0 = [[u0[i][j] - m0[i] * n0[j] / T for j in range(J)] for i in range(I)]
    u, r, m, n = u0, r0, m0[:], n0[:]
    worst_read = worst_split = 0.0; rsize = []
    for t in range(ticks):
        u, r = tick(u), tick(r)
        m = [sum(Mi[i][k] * m[k] for k in range(I)) for i in range(I)]
        n = [sum(Mj[j][k] * n[k] for k in range(J)) for j in range(J)]
        mu, nu = readings(u)
        worst_read = max(worst_read, max(abs(a - b) for a, b in zip(m + n, mu + nu)))
        worst_split = max(worst_split, max(abs(u[i][j] - m[i] * n[j] / T - r[i][j]) for i in range(I) for j in range(J)))
        if t in (0, 9, 49, 149): rsize.append((t + 1, math.sqrt(sum(x * x for row in r for x in row))))
    print(f"  rectangle {I}x{J}, uneven field that is a down-profile plus an across-profile, {ticks} ticks")
    print(f"   the two readings follow laws of their own (never hear the rest): worst gap {worst_read:.1e}")
    print(f"   pattern = (product of its two readings / total) + remainder, each evolving alone: worst gap {worst_split:.1e}")
    print("   size of the remainder: " + "  ".join(f"tick {t}: {s:.3e}" for t, s in rsize))
    p = [[m0[i] * n0[j] / T for j in range(J)] for i in range(I)]
    print(f"   a product pattern: squares in its logarithm at start {logsq(p):.1e}, squares in its raw amounts {addsq(p):.3f}")
    dm = [x - sum(m0) / I for x in m0]; dn_ = [x - sum(n0) / J for x in n0]
    gap = max(abs((p[i + 1][j + 1] + p[i][j] - p[i + 1][j] - p[i][j + 1]) - (dm[i + 1] - dm[i]) * (dn_[j + 1] - dn_[j]) / T) for i in range(I - 1) for j in range(J - 1))
    print(f"   those raw squares equal (step in one reading) x (step in the other) / total: worst gap {gap:.1e}")
    for t in range(ticks): p = tick(p)
    print(f"   after {ticks} ticks: squares in its logarithm {logsq(p):.1e} (stays a product); raw squares {addsq(p):.3f}")
    # the cone's region: same two half-ticks, on stretches
    N = 12; pl = places(N); idx = {q: k for k, q in enumerate(pl)}
    cA = [random.uniform(-1, 1) for _ in range(N + 2)]; cB = [random.uniform(-1, 1) for _ in range(N + 2)]
    def tickT(u):
        v = dict(u)
        for (ac, dn) in pl:        # across-links: dn <-> dn+1 at fixed ac
            if dn < N:
                k = math.exp((cA[dn + 1] - cA[dn]) / 2)
                f = tau * (k * u[(ac, dn)] - u[(ac, dn + 1)] / k); v[(ac, dn)] -= f; v[(ac, dn + 1)] += f
        w = dict(v)
        for (ac, dn) in pl:        # down-links: ac <-> ac+1 at fixed dn
            if ac + 1 <= dn:
                k = math.exp((cB[ac + 1] - cB[ac]) / 2)
                f = tau * (k * v[(ac, dn)] - v[(ac + 1, dn)] / k); w[(ac, dn)] -= f; w[(ac + 1, dn)] += f
        return w
    a = [random.uniform(0.3, 2) for _ in range(N + 2)]; b = [random.uniform(0.3, 2) for _ in range(N + 2)]
    u = {(ac, dn): a[dn] * b[ac] for (ac, dn) in pl}
    def logsqT(u):
        out = {}
        for ac in range(2, N + 1):
            for dn in range(ac, N):
                v = abs(math.log(u[(ac, dn)] * u[(ac - 1, dn + 1)] / (u[(ac, dn + 1)] * u[(ac - 1, dn)])))
                d = dn - ac; out[d] = max(out.get(d, 0.0), v)
        return out
    for t in range(1, 151):
        u = tickT(u)
        if t in (1, 10, 150):
            ls = logsqT(u)
            print(f"  cone's region N={N}, product pattern, tick {t}: squares in the logarithm by departure of the square's nearest corner: "
                  + " ".join(f"{d}:{ls[d]:.1e}" for d in range(0, 6)))

# ---------- H ----------
def ipf(N, colT, rowT, sweeps=4000):
    """the pattern alpha[dn]*beta[ac] on stretches whose down readings are colT and across readings rowT"""
    al = [1.0] * (N + 2); be = [1.0] * (N + 2)
    for _ in range(sweeps):
        pre = [0.0] * (N + 2)
        for ac in range(1, N + 1): pre[ac] = pre[ac - 1] + be[ac]
        for dn in range(1, N + 1): al[dn] = colT[dn] / pre[dn] if pre[dn] > 0 else 0.0
        suf = [0.0] * (N + 3)
        for dn in range(N, 0, -1): suf[dn] = suf[dn + 1] + al[dn]
        for ac in range(1, N + 1): be[ac] = rowT[ac] / suf[ac] if suf[ac] > 0 else 0.0
    return al, be
def read2(N, pl, e):
    col = [0.0] * (N + 2); row = [0.0] * (N + 2)
    for k, (ac, dn) in enumerate(pl): col[dn] += e[k]; row[ac] += e[k]
    return col, row
def back(N, pl, col, row, sweeps=4000):
    al, be = ipf(N, col, row, sweeps)
    return [al[dn] * be[ac] for (ac, dn) in pl]

def partH():
    print("== H. Out-and-back as the product of the two readings ==")
    N = 12; pl = places(N); P = len(pl); random.seed(11)
    a = [random.uniform(0.3, 2) for _ in range(N + 2)]; b = [random.uniform(0.3, 2) for _ in range(N + 2)]
    v = [a[dn] * b[ac] for (ac, dn) in pl]
    f = back(N, pl, *read2(N, pl, v))
    print(f"  a product pattern comes back as itself: worst relative gap {max(abs(x - y) / y for x, y in zip(f, v)):.1e}")
    e = [random.uniform(0.1, 2.0) for _ in range(P)]
    col, row = read2(N, pl, e); f = back(N, pl, col, row); col2, row2 = read2(N, pl, f)
    f2 = back(N, pl, col2, row2)
    print(f"  an arbitrary pattern: every patch's two readings handed back in full (worst gap {max(abs(x - y) for x, y in zip(col + row, col2 + row2)):.1e});")
    print(f"     doing it twice = doing it once (worst gap {max(abs(x - y) for x, y in zip(f, f2)):.1e}); share of the pattern's size not returned {math.sqrt(sum((x - y) ** 2 for x, y in zip(e, f)) / sum(x * x for x in e)):.3f}")
    idx = {q: k for k, q in enumerate(pl)}
    ls = max(abs(math.log(f[idx[(ac, dn)]] * f[idx[(ac - 1, dn + 1)]] / (f[idx[(ac, dn + 1)]] * f[idx[(ac - 1, dn)]]))) for ac in range(2, N + 1) for dn in range(ac, N))
    print(f"     what comes back is a down-profile plus an across-profile in the logarithm: squares in its logarithm {ls:.1e}")
    # the additive out-and-back for contrast
    C = cast(N, pl, 0.0, 0.5)
    arr = [dot(C[k], e) for k in range(N)]
    g = [0.5 * arr[dn - 1] + 0.5 * arr[ac - 1] for (ac, dn) in pl]
    print(f"  contrast, replies added and heard in full: total sent {sum(e):.1f}, total coming back {sum(g):.1f} ({sum(g) / sum(e):.2f} times; places per patch {P / N:.2f})")

# ---------- I ----------
def partI():
    print("== I. The switch under four kinds of reply ==")
    print("  N | places/patch | A: added, heard in full: top | B: added, shared out equally: top | C: product, shares conserved: growth per round trip | D: plain product: smallest even start that lights (gain 1)")
    for uneven in (False, True):
        print("  " + ("uneven surface (share 0.15 at the apex end rising to 0.95)" if uneven else "even surface, share 0.6"))
        for N in (6, 12, 24, 48):
            pl = places(N); P = len(pl)
            rho = [0.0] + [(0.15 + 0.8 * (k / N) ** 2) if uneven else 0.6 for k in range(1, N + 1)] + [0.0]
            # A
            C = cast(N, pl, 0.0, 0.5)
            cnt = {}
            G = [[0.0] * N for _ in range(N)]
            for (ac, dn) in pl:
                if ac == dn: G[ac - 1][ac - 1] += 1.0
                else:
                    G[ac - 1][ac - 1] += 0.25; G[dn - 1][dn - 1] += 0.25; G[ac - 1][dn - 1] += 0.25; G[dn - 1][ac - 1] += 0.25
            G = [[math.sqrt(rho[x + 1] * rho[y + 1]) * G[x][y] for y in range(N)] for x in range(N)]
            topA = jacobi(G)[0]
            # B: each patch's reply shared equally among the N places that feed it
            v = [1.0] * P; topB = 0.0
            for _ in range(400):
                arr = [0.0] * (N + 2)
                for k, (ac, dn) in enumerate(pl):
                    if ac == dn: arr[ac] += v[k]
                    else: arr[ac] += 0.5 * v[k]; arr[dn] += 0.5 * v[k]
                w = [(rho[dn] * arr[dn] + rho[ac] * arr[ac]) / N if ac != dn else rho[ac] * arr[ac] / N for (ac, dn) in pl]
                topB = sum(w) / sum(v); s = sum(w); v = [x / s for x in w]
            # C: product of the two replied readings, each arm's shape kept, total conserved
            v = [random.uniform(0.5, 1.5) for _ in range(P)]; muC = 0.0
            for _ in range(60):
                col, row = read2(N, pl, v)
                rc = [rho[k] * col[k] for k in range(N + 2)]; rr = [rho[k] * row[k] for k in range(N + 2)]
                tot = (sum(rc) + sum(rr)) / 2
                rc = [x * tot / sum(rc) for x in rc]; rr = [x * tot / sum(rr) for x in rr]
                w = back(N, pl, rc, rr, 600)
                muC = sum(w) / sum(v); s = sum(w); v = [x / s for x in w]
            # D: plain product of the two replies, nothing normalised
            def lights(s0):
                e = [s0] * P
                for _ in range(400):
                    col, row = read2(N, pl, e)
                    e = [math.tanh(rho[dn] * col[dn] * 0.5 * rho[ac] * row[ac] * 0.5) for (ac, dn) in pl]
                return max(e) > 1e-3
            lo, hi = 0.0, 5.0
            if not lights(hi): sD = float('nan')
            else:
                for _ in range(40):
                    mid = (lo + hi) / 2
                    if lights(mid): hi = mid
                    else: lo = mid
                sD = hi
            print(f"   {N:3d} | {P / N:5.1f} | {topA:7.3f} | {topB:.4f} | {muC:.4f} | {sD:.5f}")

if __name__ == "__main__":
    which = sys.argv[1:] or list("GHI")
    for p in which: {"G": partG, "H": partH, "I": partI}[p]()
