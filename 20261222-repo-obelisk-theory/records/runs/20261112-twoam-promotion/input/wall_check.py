#!/usr/bin/env python3
"""Entry 4 of the thought-experiment notes. Agent-written; speculation; standard library only.

Places are stretches [ac, dn], 1 <= ac <= dn <= N; a = ac/N is the across point, b = dn/N the down point.
Along the wall s = (a + b)/2, away from it d = b - a (the departure).
u[ac][dn] is the amount; "logsq" of the little square with corners
[ac,dn], [ac,dn+1], [ac-1,dn+1], [ac-1,dn] is ln( u[ac,dn] u[ac-1,dn+1] / (u[ac,dn+1] u[ac-1,dn]) ),
which is minus the mixed second difference of ln u in (a, b).

Parts
  K1  tick 1 on the lattice: what the missing links at the wall do
  K2  the sheet the wall lays down, under refinement
  K3  the cone's region as a folded square; the added arrivals follow a law of their own
  K4  the plain-product reply: one parameter, and where it lights first
  K5  the continuum number behind the kick
  K6  reciprocity on the lattice, in exact fractions
"""
import math, random, sys

def grid(N, fn): return [[fn(ac, dn) if 1 <= ac <= dn <= N else 0.0 for dn in range(N + 2)] for ac in range(N + 2)]

def tick_full(N, u, kA, kB, tau):
    """across-links then down-links; surface places are whole cells with two links (the lattice of entries 1-3)"""
    v = [row[:] for row in u]
    for ac in range(1, N + 1):
        ua, va = u[ac], v[ac]
        for dn in range(ac, N):
            f = tau * (kA[dn] * ua[dn] - ua[dn + 1] / kA[dn]); va[dn] -= f; va[dn + 1] += f
    w = [row[:] for row in v]
    for ac in range(1, N):
        for dn in range(ac + 1, N + 1):
            f = tau * (kB[ac] * v[ac][dn] - v[ac + 1][dn] / kB[ac]); w[ac][dn] -= f; w[ac + 1][dn] += f
    return w

def tick_sim(N, u, tau):
    """both sets of links at once, no field; removes the small bias the across-then-down order puts on the wall"""
    w = [row[:] for row in u]
    for ac in range(1, N + 1):
        ua, wa = u[ac], w[ac]
        for dn in range(ac, N):
            f = tau * (ua[dn] - ua[dn + 1]); wa[dn] -= f; wa[dn + 1] += f
        if ac < N:
            ub, wb = u[ac + 1], w[ac + 1]
            for dn in range(ac + 1, N + 1):
                f = tau * (ua[dn] - ub[dn]); wa[dn] -= f; wb[dn] += f
    return w

def logsq(u, ac, dn): return math.log(u[ac][dn] * u[ac - 1][dn + 1] / (u[ac][dn + 1] * u[ac - 1][dn]))

def partK1():
    print("== K1. Tick 1 on the lattice ==")
    N = 12; random.seed(5)
    cA = [random.uniform(-1, 1) for _ in range(N + 2)]; cB = [random.uniform(-1, 1) for _ in range(N + 2)]
    kA = [math.exp((cA[k + 1] - cA[k]) / 2) for k in range(N + 1)]; kB = [math.exp((cB[k + 1] - cB[k]) / 2) for k in range(N + 1)]
    f = [random.uniform(0.3, 2) for _ in range(N + 2)]; g = [random.uniform(0.3, 2) for _ in range(N + 2)]
    for tau in (1e-2, 1e-3, 1e-4):
        u = grid(N, lambda ac, dn: f[dn] * g[ac]); u1 = tick_full(N, u, kA, kB, tau)
        worst = 0.0; deeper = 0.0
        for k in range(2, N):
            # what the two links the wall removes would have carried into the surface place [k,k]
            q = tau * (kA[k - 1] * f[k - 1] * g[k] - u[k][k] / kA[k - 1]) - tau * (kB[k] * u[k][k] - f[k] * g[k + 1] / kB[k])
            pred = -q / u[k][k]; got = logsq(u1, k, k)
            worst = max(worst, abs(got / pred - 1))
        for ac in range(2, N + 1):
            for dn in range(ac + 1, N): deeper = max(deeper, abs(logsq(u1, ac, dn)))
        print(f"  tick size {tau:g}: squares in the logarithm at the wall = -(what the removed links would have carried in) / (amount there), worst relative gap {worst:.1e}; largest anywhere deeper {deeper:.1e}")

def partK2():
    print("== K2. The sheet the wall lays down ==")
    tau = 0.08; N = 320; h = 1.0 / N
    cases = {
        "smooth: ln u = 0.8 sin(3b) + 0.6 cos(2a) + 0.5a": (lambda b: math.exp(0.8 * math.sin(3 * b)), lambda a: math.exp(0.6 * math.cos(2 * a) + 0.5 * a),
                                                           lambda s: 0.5 * (2.4 * math.cos(3 * s) - (-1.2 * math.sin(2 * s) + 0.5))),
        "the plain-product reply to an even pattern: u = b (1 - a)": (lambda b: b, lambda a: 1.0 - a, lambda s: 0.5 * (1 / s + 1 / (1 - s))),
    }
    print(f"  N={N}, both sets of links moved at once, no field. Sum of the squares in the logarithm along a line straight out from the wall, x 2N,")
    print("  against the formula (1/2)(slope of ln u along the down point - slope along the across point), taken on the wall.")
    print("  The lattice sum falls short by an amount that halves each time the number of ticks is quadrupled; 'limit' removes that.")
    for name, (f, g, pred) in cases.items():
        print(f"  {name}")
        off = h if "plain" in name else 0.0
        u = grid(N, lambda ac, dn: f(dn * h) * g(ac * h - off))
        got = {}
        for n in range(1, 129):
            u = tick_sim(N, u, tau)
            if n in (8, 32, 128):
                for s in (0.3, 0.5, 0.7):
                    k = round(s * N); tot = 0.0; mom = 0.0; j = 0
                    while k - j >= 2 and k + j <= N - 1 and j < 80:
                        v = logsq(u, k - j, k + j); tot += v; mom += v * ((2 * j + 1) * h) ** 2; j += 1
                    got[(n, s)] = (2 * tot / h, math.sqrt(abs(mom / tot)))
        for s in (0.3, 0.5, 0.7):
            v8, v32, v128 = got[(8, s)][0], got[(32, s)][0], got[(128, s)][0]
            print(f"     s={s}: 8 ticks {v8:+.3f}, 32 ticks {v32:+.3f}, 128 ticks {v128:+.3f}, limit {2 * v128 - v32:+.3f}; formula {pred(s):+.3f}; "
                  f"spread at 128 ticks {got[(128, s)][1] / h:.1f} cells (formula {2 * math.sqrt(128 * tau):.1f})")

def partK3():
    print("== K3. The cone's region as a folded square ==")
    N = 12; tau = 0.05; ticks = 100; random.seed(9)
    def run(sym, half):
        cA = [random.uniform(-1, 1) for _ in range(N + 2)]
        cB = cA[:] if sym else [random.uniform(-1, 1) for _ in range(N + 2)]
        kA = [math.exp((cA[k + 1] - cA[k]) / 2) for k in range(N + 1)]; kB = [math.exp((cB[k + 1] - cB[k]) / 2) for k in range(N + 1)]
        v = grid(N, lambda ac, dn: random.uniform(0.2, 2))
        def R(v): return [0.0] + [sum(0.5 * v[ac][k] for ac in range(1, k)) + v[k][k] + sum(0.5 * v[k][dn] for dn in range(k + 1, N + 1)) for k in range(1, N + 1)]
        r = R(v); worst = 0.0
        # the square, for the fold check
        U = [[0.0] * (N + 2) for _ in range(N + 2)]
        for x in range(1, N + 1):
            for y in range(1, N + 1): U[x][y] = v[min(x, y)][max(x, y)] * (1.0 if x == y else 0.5)
        foldgap = 0.0
        for _ in range(ticks):
            w = [row[:] for row in v]
            for ac in range(1, N + 1):
                for dn in range(ac, N):       # across-link [ac,dn] - [ac,dn+1]
                    m = 2.0 if (half and ac == dn) else 1.0
                    fl = tau * (m * kA[dn] * v[ac][dn] - v[ac][dn + 1] / kA[dn]); w[ac][dn] -= fl; w[ac][dn + 1] += fl
            for ac in range(1, N):
                for dn in range(ac + 1, N + 1):   # down-link [ac,dn] - [ac+1,dn]
                    m = 2.0 if (half and ac + 1 == dn) else 1.0
                    fl = tau * (kB[ac] * v[ac][dn] - m * v[ac + 1][dn] / kB[ac]); w[ac][dn] -= fl; w[ac + 1][dn] += fl
            v = w
            r2 = r[:]
            for k in range(1, N):
                fl = tau * (kA[k] * r[k] - r[k + 1] / kA[k]); r2[k] -= fl; r2[k + 1] += fl
            r = r2
            worst = max(worst, max(abs(x - y) for x, y in zip(r, R(v))))
            if sym and half:
                W = [row[:] for row in U]
                for x in range(1, N + 1):
                    for y in range(1, N):
                        fl = tau * (kA[y] * U[x][y] - U[x][y + 1] / kA[y]); W[x][y] -= fl; W[x][y + 1] += fl
                        fl = tau * (kA[y] * U[y][x] - U[y + 1][x] / kA[y]); W[y][x] -= fl; W[y + 1][x] += fl
                U = W
                foldgap = max(foldgap, max(abs(v[ac][dn] - U[ac][dn] * (1.0 if ac == dn else 2.0)) for ac in range(1, N + 1) for dn in range(ac, N + 1)))
        return worst, foldgap
    w, fg = run(True, True)
    print(f"  surface places as half cells, field = one profile used twice: region = square folded on its diagonal, worst gap {fg:.1e};")
    print(f"     the added arrivals (even split, as in entry 1) follow a one-line law of their own: worst gap {w:.1e}")
    w, _ = run(True, False); print(f"  surface places as whole cells (the lattice of entries 1 to 3), same field: added arrivals against that law, worst gap {w:.2e}")
    w, _ = run(False, True); print(f"  half cells, field with two different profiles: worst gap {w:.2e}")

def partK4():
    print("== K4. The plain-product reply ==")
    def lights(N, gain, rho, s0, iters=150, trace=None):
        e = grid(N, lambda ac, dn: s0); c = gain * rho * rho / 4
        for t in range(iters):
            col = [0.0] * (N + 2); row = [0.0] * (N + 2)
            for ac in range(1, N + 1):
                ea = e[ac]; row[ac] = sum(ea[ac:N + 1])
                for dn in range(ac, N + 1): col[dn] += ea[dn]
            e = [[math.tanh(c * col[dn] * row[ac]) if 1 <= ac <= dn <= N else 0.0 for dn in range(N + 2)] for ac in range(N + 2)]
            if trace is not None:
                for name, (ac, dn) in trace["at"].items():
                    if name not in trace["lit"] and e[ac][dn] > 0.5: trace["lit"][name] = t + 1
            mx = max(max(r) for r in e)
            if mx < 1e-9: return False
            if mx > 0.999 and t > 20 and trace is None: return True
        return max(max(r) for r in e) > 1e-3
    def kick(N, gain, rho):
        lo, hi = 0.0, 1.0
        if not lights(N, gain, rho, hi): return float("nan")
        for _ in range(26):
            mid = (lo + hi) / 2
            if lights(N, gain, rho, mid): hi = mid
            else: lo = mid
        return hi
    print("  one number: G = gain x share^2 x N^2 / 4.   N, gain, share | G | smallest even start that lights | start x G")
    for N, gain, rho in ((12, 1, 0.6), (24, 1, 0.6), (48, 1, 0.6), (96, 1, 0.6), (24, 4, 0.3), (24, 2, 0.6), (48, 0.25, 0.6), (48, 1, 0.3)):
        s = kick(N, gain, rho); G = gain * rho * rho * N * N / 4
        print(f"     {N:3d}, {gain:5.2f}, {rho:.1f} | {G:8.2f} | {s:.5f} | {s * G:.3f}")
    N = 48; s = kick(N, 1, 0.6)
    tr = {"at": {"far corner (stretch = whole surface)": (1, N), "surface, middle": (N // 2, N // 2), "surface, quarter way": (N // 4, N // 4),
                 "surface, apex end": (1, 1), "surface, base end": (N, N), "half-way out, middle": (N // 4, 3 * N // 4)}, "lit": {}}
    lights(N, 1, 0.6, s * 1.02, iters=150, trace=tr)
    print(f"  N={N}, start 2 percent above the smallest that lights: round trip at which each place passes one half")
    for name in tr["at"]: print(f"     {name}: {tr['lit'].get(name, 'never')}")
    print("  first reply to an even pattern at a place = (places above its down point) x (places out from its across point) = N^2 x b (1 - a) = N^2 x radius x height;")
    print("     on the surface at radius p that is N^2 x p (1 - p)")

def partK5():
    print("== K5. The continuum number behind the kick ==")
    print("  Before anything saturates, the reply to a pattern F(b) F(1 - a) is the same form with F(b) -> F(b) x (total of F from 1 - b to 1).")
    print("  An even start c either dies or runs away; the dividing value of c, on finer and finer grids:")
    for n in (500, 2000, 8000):
        h = 1.0 / n
        def runs_away(c):
            F = [math.sqrt(c)] * n          # F at midpoints b = (i + 1/2) h
            for _ in range(200):
                cum = [0.0] * (n + 1)       # cum[i] = integral of F from (n - i) h to 1
                for i in range(n): cum[i + 1] = cum[i] + F[n - 1 - i] * h
                F = [F[i] * 0.5 * (cum[i] + cum[i + 1]) for i in range(n)]
                tot = sum(F) * h
                if tot > 1e6: return True
                if tot < 1e-6: return False
            return sum(F) * h > 1.0
        lo, hi = 1.0, 4.0
        for _ in range(40):
            mid = (lo + hi) / 2
            if runs_away(mid): hi = mid
            else: lo = mid
        print(f"     grid {n}: {hi:.4f}")

def partK6():
    print("== K6. Reciprocity on the lattice, exactly ==")
    from fractions import Fraction as Fr
    print("  pattern u = dn x (N - ac + 1) (the plain-product reply to an even pattern), no field, both sets of links at once.")
    print("  rate at which squares in the logarithm appear at the wall square with corner [k,k], per unit tick, against (N+1)/(k(N-k+1)); deeper squares against 0")
    for N in (6, 12, 48):
        u = [[Fr(dn * (N - ac + 1)) if 1 <= ac <= dn <= N else Fr(0) for dn in range(N + 2)] for ac in range(N + 2)]
        Lu = [[Fr(0)] * (N + 2) for _ in range(N + 2)]
        for ac in range(1, N + 1):
            for dn in range(ac, N + 1):
                if dn < N: f = u[ac][dn] - u[ac][dn + 1]; Lu[ac][dn] -= f; Lu[ac][dn + 1] += f
                if ac + 1 <= dn: f = u[ac][dn] - u[ac + 1][dn]; Lu[ac][dn] -= f; Lu[ac + 1][dn] += f
        r = lambda ac, dn: Lu[ac][dn] / u[ac][dn]
        rate = lambda ac, dn: r(ac, dn) + r(ac - 1, dn + 1) - r(ac, dn + 1) - r(ac - 1, dn)
        wall = all(rate(k, k) == Fr(N + 1, k * (N - k + 1)) for k in range(2, N))
        deep = all(rate(ac, dn) == 0 for ac in range(2, N + 1) for dn in range(ac + 1, N))
        prod = all(rate(k, k) * u[k][k] == N + 1 for k in range(2, N))
        print(f"     N={N}: wall rate matches {wall}; deeper squares zero {deep}; (wall rate) x (reply at that surface place) = N + 1 at every k: {prod}")

if __name__ == "__main__":
    which = sys.argv[1:] or ["K1", "K2", "K3", "K4", "K5", "K6"]
    for p in which: {"K1": partK1, "K2": partK2, "K3": partK3, "K4": partK4, "K5": partK5, "K6": partK6}[p]()
