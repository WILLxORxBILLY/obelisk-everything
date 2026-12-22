#!/usr/bin/env python3
"""Entry 2 of the thought-experiment notes. Agent-written; speculation; standard library only.

Places are written as stretches of surface [ac, dn], 1 <= ac <= dn <= N
(ac = across point, dn = down point, departure d = dn - ac). In the
(i, j) of invert_check.py: i = dn, j = N - ac.

Parts
  A  a surface that keeps time: rank and conditioning, per departure
  B  the turning dial: what the summed landing sees, and the top of the round trip
  C  an internal field: does a first-order flow stir squares into the wave part
  D  the ratio: top of the round trip against places per patch; up the ladder
  E  circulation round a little square
"""
from fractions import Fraction as Fr
import math, random, sys

# ---------- region ----------
def places(N): return [(ac, dn) for ac in range(1, N + 1) for dn in range(ac, N + 1)]
def squares(N):
    out = []
    for ac in range(2, N + 1):
        for dn in range(ac, N):
            out.append(((ac, dn), (ac, dn + 1), (ac - 1, dn + 1), (ac - 1, dn)))  # in order round the loop
    return out
def links(N, idx):
    L = []
    for (ac, dn) in idx:
        for q in ((ac + 1, dn), (ac, dn + 1)):
            if q in idx: L.append(((ac, dn), q))
    return L

# ---------- linear algebra, plain ----------
def rank_exact(rows):
    M = [r[:] for r in rows]; r = 0
    ncol = len(M[0]) if M else 0
    for c in range(ncol):
        piv = next((k for k in range(r, len(M)) if M[k][c] != 0), None)
        if piv is None: continue
        M[r], M[piv] = M[piv], M[r]
        pv = M[r][c]
        for k in range(r + 1, len(M)):
            if M[k][c] != 0:
                f = M[k][c] / pv
                M[k] = [x - f * y for x, y in zip(M[k], M[r])]
        r += 1
        if r == len(M): break
    return r
def dot(a, b): return sum(x * y for x, y in zip(a, b))
def gram(vs, tol=1e-9):
    Q = []
    for v in vs:
        w = v[:]
        for _ in range(2):
            for q in Q:
                c = dot(w, q); w = [x - c * y for x, y in zip(w, q)]
        n = math.sqrt(dot(w, w))
        if n > tol: Q.append([x / n for x in w])
    return Q
def proj(Q, v):
    out = [0.0] * len(v)
    for q in Q:
        c = dot(q, v); out = [o + c * x for o, x in zip(out, q)]
    return out
def matvec(M, v): return [dot(r, v) for r in M]
def jacobi(A, sweeps=60):
    n = len(A); A = [r[:] for r in A]
    for _ in range(sweeps):
        off = sum(A[i][j] ** 2 for i in range(n) for j in range(i + 1, n))
        if off < 1e-22: break
        for p in range(n):
            for q in range(p + 1, n):
                if abs(A[p][q]) < 1e-300: continue
                th = (A[q][q] - A[p][p]) / (2 * A[p][q])
                t = (1 if th >= 0 else -1) / (abs(th) + math.sqrt(th * th + 1))
                c = 1 / math.sqrt(t * t + 1); s = t * c
                for k in range(n):
                    akp, akq = A[k][p], A[k][q]
                    A[k][p], A[k][q] = c * akp - s * akq, s * akp + c * akq
                for k in range(n):
                    apk, aqk = A[p][k], A[q][k]
                    A[p][k], A[q][k] = c * apk - s * aqk, s * apk + c * aqk
    return sorted((A[i][i] for i in range(n)), reverse=True)
def top_metzler(M, iters=4000):
    """largest real eigenvalue of a matrix with non-negative off-diagonal entries"""
    n = len(M); c = max(0.0, max(-M[i][i] for i in range(n))) + 1.0
    v = [1.0] * n; lam = 0.0
    for _ in range(iters):
        w = [dot(M[i], v) + c * v[i] for i in range(n)]
        lam = math.sqrt(dot(w, w) / dot(v, v))
        s = max(abs(x) for x in w); v = [x / s for x in w]
    return lam - c

# ---------- the walk of C-042 ----------
def walk_kernel(d, a, pD):
    """chance of landing m steps along the stretch from the across point (m = number of down steps)"""
    one = pD * 0 + 1
    if d == 0: return {0: one}
    st = {(1, 0): pD, (0, 1): one - pD}
    for _ in range(2, d + 1):
        new = {}
        for (m, h), w in st.items():
            for h2, pr in ((h, one - a), (1 - h, a)):
                if pr == 0: continue
                key = (m + 1 if h2 == 0 else m, h2)
                new[key] = new.get(key, 0) + w * pr
        st = new
    out = {}
    for (m, h), w in st.items(): out[m] = out.get(m, 0) + w
    return out
def cast(N, pl, a, pD, zero=0.0):
    C = [[zero] * len(pl) for _ in range(N)]
    for c, (ac, dn) in enumerate(pl):
        for m, w in walk_kernel(dn - ac, a, pD).items(): C[ac + m - 1][c] += w
    return C

def partA():
    print("== A. A surface that keeps time ==")
    N = 10; P = N * (N + 1) // 2
    for pD in (Fr(1, 2), Fr(1, 3)):
        for a in (Fr(0), Fr(1, 4), Fr(1, 2), Fr(3, 4), Fr(1)):
            tot = 0
            for d in range(0, N):
                ker = walk_kernel(d, a, pD)
                K = [[Fr(0)] * (N - d) for _ in range(N)]
                for s in range(N - d):
                    for m, w in ker.items(): K[s + m][s] += w
                tot += rank_exact(K)
            print(f"  N={N} share down={pD} turning={a}: recovered {tot} of {P} places")
    print("  smallest stretch factor (how faint the faintest pattern arrives), N=12, even split:")
    N = 12
    for a in (0.0, 0.1, 0.25, 0.5):
        row = []
        for d in (1, 2, 4, 6, 8):
            ker = walk_kernel(d, a, 0.5); n = N - d
            K = [[0.0] * n for _ in range(N)]
            for s in range(n):
                for m, w in ker.items(): K[s + m][s] += w
            G = [[sum(K[k][x] * K[k][y] for k in range(N)) for y in range(n)] for x in range(n)]
            ev = jacobi(G); row.append(math.sqrt(max(ev[-1], 0.0)))
        print(f"   turning={a}: " + "  ".join(f"d={d}: {v:.2e}" for d, v in zip((1, 2, 4, 6, 8), row)))

def sectors(N, pl, idx):
    P = len(pl)
    sq = []
    for q in squares(N):
        v = [0.0] * P
        for s, c in zip((1, -1, 1, -1), q): v[idx[c]] = s
        sq.append(v)
    S = gram(sq)
    prof = []
    for k in range(1, N + 1):
        prof.append([1.0 if dn == k else 0.0 for (ac, dn) in pl])
        prof.append([1.0 if ac == k else 0.0 for (ac, dn) in pl])
    W = gram(prof)
    return S, W, sq

def partB():
    print("== B. The turning dial and the summed landing ==")
    N = 12; pl = places(N); idx = {p: k for k, p in enumerate(pl)}; P = len(pl)
    S, W, _ = sectors(N, pl, idx)
    print(f"  N={N}: places {P}, patches {N}, squares part {len(S)}, two-profile part {len(W)}, places per patch {P / N:.3f}")
    for a in (0.0, 0.05, 0.1, 0.25, 0.5, 0.75, 1.0):
        C = cast(N, pl, a, 0.5)
        R = gram(C)
        inS = sum(dot(proj(S, q), proj(S, q)) for q in R) / len(R)
        G = [[dot(C[x], C[y]) for y in range(N)] for x in range(N)]
        ev = jacobi(G)
        print(f"  turning={a:<4}: sees {len(R)} things; share of them lying in the squares part {inS:.3f}; "
              f"top of round trip {ev[0]:.3f}, next {ev[1]:.3f}, smallest {ev[-1]:.3f}")

def flow(pl, idx, lk, Phi, beta):
    P = len(pl); L = [[0.0] * P for _ in range(P)]
    for (x, y) in lk:
        ix, iy = idx[x], idx[y]
        kxy = math.exp(beta * (Phi[iy] - Phi[ix]) / 2); kyx = 1 / kxy
        L[iy][ix] += kxy; L[ix][ix] -= kxy
        L[ix][iy] += kyx; L[iy][iy] -= kyx
    return L

def partC():
    print("== C. An internal field (first-order flow along links, collecting law) ==")
    N = 12; pl = places(N); idx = {p: k for k, p in enumerate(pl)}; P = len(pl)
    S, W, sq = sectors(N, pl, idx); lk = links(N, idx)
    random.seed(7)
    cA = [random.uniform(-1, 1) for _ in range(N + 2)]; cB = [random.uniform(-1, 1) for _ in range(N + 2)]
    fields = {
        "no field": [0.0] * P,
        "pull toward the surface (two-profile)": [-(dn - ac) * 0.4 for (ac, dn) in pl],
        "random down-profile + across-profile": [cA[dn] + cB[ac] for (ac, dn) in pl],
        "field with squares in it (product)": [0.08 * dn * ac for (ac, dn) in pl],
    }
    for name, Phi in fields.items():
        L = flow(pl, idx, lk, Phi, 1.0)
        pi = [math.exp(Phi[k]) for k in range(P)]
        # forward law on amounts: squares -> wave
        num = den = 0.0; byd = {}
        for q, v in zip(squares(N), sq):
            Lv = matvec(L, v); w = proj(W, Lv)
            n2, d2 = dot(w, w), dot(Lv, Lv); num += n2; den += d2
            dmin = min(c[1] - c[0] for c in q); byd.setdefault(dmin, []).append(n2 / d2)
        # relative law (amount over settled amount): backward operator, phi' = pi^-1 L pi phi
        numr = denr = 0.0; bydr = {}
        for q, v in zip(squares(N), sq):
            Lv = matvec(L, [pi[k] * v[k] for k in range(P)]); Lv = [Lv[k] / pi[k] for k in range(P)]
            w = proj(W, Lv); n2, d2 = dot(w, w), dot(Lv, Lv); numr += n2; denr += d2
            dmin = min(c[1] - c[0] for c in q); bydr.setdefault(dmin, []).append(n2 / d2)
        pS = proj(S, pi); kap = dot(pS, pS) / (dot(pi, pi) - dot(pS, pS))
        lp = [math.log(x) for x in pi]; lS = proj(S, lp)
        f = lambda b: " ".join(f"{d}:{max(b[d]):.1e}" for d in sorted(b)[:5])
        print(f"  {name}")
        print(f"     amounts: share of a square's change that lands in the wave part {num / den:.3e}; worst by the square's nearest departure  {f(byd)}")
        print(f"     amounts relative to settled: {numr / denr:.3e}; by departure  {f(bydr)}")
        print(f"     settled pattern: squares-to-wave ratio {kap:.3e}; squares in its logarithm {dot(lS, lS):.1e}")

def partD():
    print("== D. The ratio ==")
    for N in (6, 10, 14):
        pl = places(N); P = len(pl)
        C = cast(N, pl, Fr(0), Fr(1, 2), Fr(0))
        G = [[sum(C[x][k] * C[y][k] for k in range(P)) for y in range(N)] for x in range(N)]
        ok = all(G[x][y] == (Fr(1, 4) + (Fr(N + 2, 4) if x == y else 0)) for x in range(N) for y in range(N))
        print(f"  N={N}: out-and-back between patches = 1/4 everywhere + (N+2)/4 on the diagonal: {ok}; "
              f"so top = (N+1)/2 = {Fr(N + 1, 2)} = places/patches = {Fr(P, N)} = 1 + destroyed/seen = {1 + Fr(P - N, N)}; "
              f"the other {N - 1} all equal (N+2)/4 = {Fr(N + 2, 4)}")
    N = 12; pl = places(N); idx = {p: k for k, p in enumerate(pl)}; P = len(pl)
    S, W, _ = sectors(N, pl, idx)
    C = cast(N, pl, 0.0, 0.5); V = gram(C)
    rho = [0.15 + 0.8 * (k / N) ** 2 for k in range(1, N + 1)]
    T = [[sum(C[k][x] * rho[k] * C[k][y] for k in range(N)) for y in range(P)] for x in range(P)]
    G = [[math.sqrt(rho[x] * rho[y]) * dot(C[x], C[y]) for y in range(N)] for x in range(N)]
    ev = jacobi(G); top = ev[0]
    print(f"  uneven surface, N={N}: the {N} values of the round trip: " + " ".join(f"{x:.2f}" for x in ev))
    print(f"     bounds: smallest share x places/patches = {min(rho) * P / N:.2f} <= top {top:.2f} <= largest share x places/patches = {max(rho) * P / N:.2f}")
    print("  up the ladder (tanh answer): gain x top | lit max | hidden/seen by the round trip | squares/wave | gain x wave return / (1 + hidden/seen) | saturation")
    for gl in (1.02, 1.1, 1.3, 1.6, 2.5, 4.0, 8.0, 20.0):
        g = gl / top; e = [0.3] * P
        for _ in range(6000): e = [math.tanh(g * x) for x in matvec(T, e)]
        u = [g * x for x in matvec(T, e)]
        w = proj(V, e); hid = (dot(e, e) - dot(w, w)) / dot(w, w)
        eS = proj(S, e); sqw = dot(eS, eS) / (dot(e, e) - dot(eS, eS))
        mu_w = dot(w, matvec(T, w)) / dot(w, w)
        sat = dot(u, e) / dot(e, e)
        print(f"     {gl:5.2f} | {max(e):.3f} | {hid:.4f} | {sqw:.2e} | {g * mu_w / (1 + hid):.4f} | {sat:.4f}")
    # joined riff: places relax toward their answer AND expression moves along links
    print("  joined riff: gain needed to switch on when expression also moves along links (1.00 = no motion)")
    lk = links(N, idx)
    def need(L, sigma):
        lo, hi = 0.0, 50.0 / top
        for _ in range(40):
            mid = (lo + hi) / 2
            M = [[sigma * L[x][y] + mid * T[x][y] - (1.0 if x == y else 0.0) for y in range(P)] for x in range(P)]
            if top_metzler(M, 1500) > 0: hi = mid
            else: lo = mid
        return (lo + hi) / 2 * top
    for name, Phi in (("no field", [0.0] * P),
                      ("pull toward the surface", [-(dn - ac) * 0.4 for (ac, dn) in pl]),
                      ("push away from the surface", [(dn - ac) * 0.4 for (ac, dn) in pl])):
        L = flow(pl, idx, lk, Phi, 1.0)
        print(f"     {name}: " + "  ".join(f"motion {s}: {need(L, s):.3f}" for s in (0.1, 1.0, 10.0)))

def partE():
    print("== E. Circulation round a little square ==")
    N = 12; pl = places(N); idx = {p: k for k, p in enumerate(pl)}; P = len(pl)
    S, W, sq = sectors(N, pl, idx); lk = links(N, idx)
    print(f"  places {P}, links {len(lk)}, independent loops = links - places + 1 = {len(lk) - P + 1}, little squares {len(squares(N))}, "
          f"destroyed when headings are told apart {P - len(W)}")
    worstSW = worstWS = 0.0; own = 0.0; settle = 0.0
    for q, v in zip(squares(N), sq):
        Lc = {}
        for t in range(4):
            a, b = idx[q[t]], idx[q[(t + 1) % 4]]
            Lc[(b, a)] = Lc.get((b, a), 0) + 1.0; Lc[(a, a)] = Lc.get((a, a), 0) - 1.0
        def ap(x):
            out = [0.0] * P
            for (r, c), val in Lc.items(): out[r] += val * x[c]
            return out
        settle = max(settle, max(abs(x) for x in ap([1.0] * P)))
        Lv = ap(v); own = max(own, max(abs(Lv[k] + 2 * v[k]) for k in range(P)))
        for wv in W:
            Lw = ap(wv); s = proj(S, Lw); worstWS = max(worstWS, math.sqrt(dot(s, s)))
        for sv in S[:20]:
            Ls = ap(sv); w = proj(W, Ls); worstSW = max(worstSW, math.sqrt(dot(w, w)))
    print(f"  even pattern stays settled under every little circulation: residual {settle:.1e}")
    print(f"  a square's own (+,-,-,+) pattern under its own circulation: -2 x itself, residual {own:.1e}")
    print(f"  largest stirring wave -> squares {worstWS:.3f}; squares -> wave {worstSW:.3f} (0 would mean the two parts stay apart)")

def partF():
    print("== F. The other direction, and a square that moves ==")
    import cmath
    N = 12; pl = places(N); idx = {p: k for k, p in enumerate(pl)}; P = len(pl)
    S, W, sq = sectors(N, pl, idx); lk = links(N, idx)
    random.seed(7)
    cA = [random.uniform(-1, 1) for _ in range(N + 2)]; cB = [random.uniform(-1, 1) for _ in range(N + 2)]
    deep = [k for k, (ac, dn) in enumerate(pl) if dn - ac >= 2 and ac >= 2 and dn <= N - 1]   # places with all four neighbours well inside
    for name, Phi in (("no field", [0.0] * P),
                      ("pull toward the surface (two-profile)", [-(dn - ac) * 0.4 for (ac, dn) in pl]),
                      ("random down-profile + across-profile", [cA[dn] + cB[ac] for (ac, dn) in pl]),
                      ("field with squares in it (product)", [0.08 * dn * ac for (ac, dn) in pl])):
        L = flow(pl, idx, lk, Phi, 1.0)
        # wave -> squares, looked at only deep inside: is the change of a two-profile pattern, restricted to deep places, free of squares there?
        worst = 0.0
        for q, v in zip(squares(N), sq):
            if min(c[1] - c[0] for c in q) < 2 or min(c[0] for c in q) < 2 or max(c[1] for c in q) > N - 1: continue
            for wv in W:
                Lw = matvec(L, wv); worst = max(worst, abs(dot(v, Lw)) / (math.sqrt(dot(Lw, Lw)) + 1e-300))
        print(f"  {name}: wave -> squares deep inside, largest overlap {worst:.2e}")
    C = cast(N, pl, 0.0, 0.5)
    q = squares(N)[30]; v = sq[30]
    print(f"  one little square {q}, sharp cast, even split: how much of its (+,-,-,+) pattern the surface receives when the pattern turns over at a steady rate")
    for th in (0.0, 0.05, 0.1, 0.2, 0.5, 1.0, math.pi):
        z = cmath.exp(1j * th)
        arr = [sum(C[k][c] * v[c] * z ** (-(pl[c][1] - pl[c][0])) for c in range(P)) for k in range(N)]
        n = math.sqrt(sum(abs(x) ** 2 for x in arr))
        print(f"     turn per tick {th:.2f}: received {n:.4f}   (2 sin(turn/2) = {2*math.sin(th/2):.4f})")

if __name__ == "__main__":
    which = sys.argv[1:] or list("ABCDEF")
    for p in which: {"A": partA, "B": partB, "C": partC, "D": partD, "E": partE, "F": partF}[p]()
