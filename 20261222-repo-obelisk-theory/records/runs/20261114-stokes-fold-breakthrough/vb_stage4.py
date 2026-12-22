"""Stage 4 checks: when the boundary's view predicts itself, and how much leaks when it does not.

tracker #225. Agent-written, 2026-11-14.

One statement covers the lattice shadow, the column fold and the reading of a 2x2 matrix along an
axis: with P the map from the full state to what is seen, the seen part moves by a law of its own
exactly when the full law carries the kernel of P into itself.
"""
from __future__ import annotations

import math
import random
from fractions import Fraction as Fr

import numpy as np
from scipy.integrate import quad, solve_ivp
from scipy.linalg import expm

from vb_common import SIG, h2, langevin, rank_exact
from vb_stage1 import PYTH, pauli_J, proj
from vb_stage3 import column_generator

SUPPORTS_ONLY = True


# --------------------------------------------------------------------------------------------
# exact linear algebra
# --------------------------------------------------------------------------------------------
def nullspace_exact(rows):
    M = [list(map(Fr, r)) for r in rows]
    ncol = len(M[0])
    piv_cols, r = [], 0
    for c in range(ncol):
        piv = next((i for i in range(r, len(M)) if M[i][c] != 0), None)
        if piv is None:
            continue
        M[r], M[piv] = M[piv], M[r]
        pv = M[r][c]
        M[r] = [x / pv for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c]
                M[i] = [a - f * b for a, b in zip(M[i], M[r])]
        piv_cols.append(c); r += 1
    basis = []
    for free in (c for c in range(ncol) if c not in piv_cols):
        v = [Fr(0)] * ncol
        v[free] = Fr(1)
        for row, pc in zip(M, piv_cols):
            v[pc] = -row[free]
        basis.append(v)
    return basis


def matvec(M, v):
    return [sum(a * b for a, b in zip(row, v)) for row in M]


def matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]


def closed_by_rank(P, L):
    """Independent test: some Lbar with P L = Lbar P exists iff the rows of P L lie in the row space of P."""
    return rank_exact(P + matmul(P, L)) == rank_exact(P)


# --------------------------------------------------------------------------------------------
# the lattice: places (i, j), j <= i < n; band k
# --------------------------------------------------------------------------------------------
def places(n):
    return [(i, j) for i in range(n) for j in range(i + 1)]


def landing(n, kind):
    pl = places(n)
    K = [[Fr(0)] * n for _ in pl]
    for x, (i, j) in enumerate(pl):
        if kind == "two points":
            K[x][i] += Fr(1, 2); K[x][j] += Fr(1, 2)
        elif kind == "shadow":
            for k in range(j, i + 1):
                K[x][k] = Fr(1, i - j + 1)
        elif kind == "flat shadow":                       # the landing of ShadowKernel.lean: every band of the stretch gets the whole sending
            for k in range(j, i + 1):
                K[x][k] = Fr(1)
        elif kind == "one arm":
            K[x][i] = Fr(1)
    return pl, K


def transpose(M):
    return [list(r) for r in zip(*M)]


# --------------------------------------------------------------------------------------------
# the claimed formulas of stage 4
# --------------------------------------------------------------------------------------------
def install(F):
    def closure_holds(P, L):
        """Claimed criterion: the law carries the kernel of P into itself."""
        return all(all(x == 0 for x in matvec(P, matvec(L, k))) for k in nullspace_exact(P))

    F.closure_holds = closure_holds

    def lattice_closed(pl, K, tau):
        """Claimed: closed iff every place fades at the rate of the surface place of each band it lands on."""
        surf = {i: tau[x] for x, (i, j) in enumerate(pl) if i == j}
        return all(tau[x] == surf[k] for x in range(len(pl)) for k in range(len(K[0])) if K[x][k] != 0)

    F.lattice_closed = lattice_closed
    F.unequal_defect = lambda Kt, tau, du: [-v for v in matvec(Kt, [t * d for t, d in zip(tau, du)])]
    F.fold_closed = lambda coeffs: all(c == coeffs[0] for c in coeffs)

    def stokes_closed(a, Gam, Om, n):
        cross = lambda u, v: [u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0]]
        dot = lambda u, v: sum(x * y for x, y in zip(u, v))
        Gtn = [sum(Gam[i][j] * n[i] for i in range(3)) for j in range(3)]          # Gamma^T n
        perp = [g - dot(Gtn, n) * x for g, x in zip(Gtn, n)]
        return all(x == 0 for x in cross(a, n)) and perp == cross(n, Om)

    F.stokes_closed = stokes_closed

    def gauss_cmi(P, U, Sig, Nm):
        PS = P @ Sig
        cond = Sig - PS.T @ np.linalg.solve(P @ Sig @ P.T, PS)                    # what is left unknown once Z is seen
        B = P @ U
        M = np.eye(len(Nm)) + np.linalg.solve(Nm, B @ cond @ B.T)
        return 0.5 * math.log(np.linalg.det(M))

    F.gauss_cmi = gauss_cmi
    F.leak_exponent = lambda: 2.0
    F.delta_two_rate = lambda hh, g1, g2, t: 2 * hh * abs(math.exp(-g1 * t) - math.exp(-g2 * t))
    F.peak_time = lambda g1, g2: math.log(g2 / g1) / (g2 - g1)

    def binary_info(d):
        """Bits one noisy reading gives about which of two equally likely states, d = separation / noise."""
        a = d / 2
        val, _ = quad(lambda g: math.exp(-g * g / 2) / math.sqrt(2 * math.pi) * float(np.logaddexp(0, -2 * a * (g + a))) / math.log(2),
                      -14, 14, epsabs=1e-14, epsrel=1e-13, limit=400)
        return 1 - val

    F.binary_info = binary_info
    F.binary_small = lambda d: d * d / (8 * math.log(2))

    def kappa_T(Pe):
        """Spreading along the surface made by depth-dependent carrying (unit shear, D = 1): integral of G^2/pi."""
        if Pe < 1e-8:
            return 1.0 / 120
        c0 = -math.expm1(-Pe)

        def integrand(w):
            y = math.exp(Pe * (w - 1))
            G = w * y / c0 - (y - math.exp(-Pe)) / c0 ** 2
            return G * G / (Pe * y / c0)

        pts = [max(0.0, 1 - 30 / Pe)] if Pe > 30 else None
        val, _ = quad(integrand, 0, 1, epsabs=1e-16, epsrel=1e-12, limit=400, points=pts)
        return val

    F.kappa_T = kappa_T
    F.kappa_small = lambda: 1.0 / 120
    F.kappa_large = lambda Pe: 2.0 / Pe ** 4
    F.kappa_fold = lambda lam: (1 - lam) ** 4 / 8
    F.shear_leak = lambda k, upsi, g1, t: -1j * k * upsi * (1 - math.exp(-g1 * t)) / g1
    F.coh_info = lambda phi, c=1.0: h2((2 + c * math.sin(phi)) / 4) - 0.5 * h2((1 + c * math.sin(phi)) / 2) - 0.5
    F.coh_small = lambda phi: math.sin(phi) ** 2 / (8 * math.log(2))
    F.fid = lambda b, x: b * (np.exp(b + 1j * x) - 1) / ((b + 1j * x) * math.expm1(b))
    F.t2star = lambda b, omp: b / omp


# --------------------------------------------------------------------------------------------
# checks
# --------------------------------------------------------------------------------------------
def c_closure_abstract(F, rec):
    prng = random.Random(22551)
    ok, n_closed, n_open, worst = True, 0, 0, 0.0
    for trial in range(120):
        N, m = prng.randint(3, 6), prng.randint(1, 2)
        T = [[Fr(prng.randint(-3, 3)) for _ in range(N)] for _ in range(N)]
        if rank_exact(T) < N:
            continue
        # in coordinates y = T x the seen part is the first m entries
        P = [T[i] for i in range(m)]
        Ly = [[Fr(prng.randint(-3, 3)) for _ in range(N)] for _ in range(N)]
        make_closed = trial % 2 == 0
        if make_closed:
            for i in range(m):
                for j in range(m, N):
                    Ly[i][j] = Fr(0)                                             # the seen part does not read the hidden part
        Tf = np.array([[float(x) for x in r] for r in T])
        Lf = np.linalg.solve(Tf, np.array([[float(x) for x in r] for r in Ly]) @ Tf)
        # exact L = T^-1 Ly T through rationals: solve T L = Ly T column by column
        LyT = matmul(Ly, T)
        L = _solve_exact(T, LyT)
        truth = closed_by_rank(P, L)
        ok &= F.closure_holds(P, L) == truth
        n_closed += truth; n_open += not truth
        Pf = np.array([[float(x) for x in r] for r in P])
        if truth:                                                                 # then the seen part runs on its own law for all times
            Lbar = np.array([[float(Ly[i][j]) for j in range(m)] for i in range(m)])
            for t in (0.3, 1.1):
                worst = max(worst, float(np.max(np.abs(Pf @ expm(Lf * t) - expm(Lbar * t) @ Pf))) / (1 + float(np.max(np.abs(expm(Lf * t))))))
        else:                                                                     # otherwise some hidden pattern shows up later
            ks = np.array([[float(x) for x in k] for k in nullspace_exact(P)])
            ok &= float(np.max(np.abs(Pf @ expm(Lf * 0.3) @ ks.T))) > 1e-9
    rec.check("S4-01", ok and n_closed >= 20 and n_open >= 20 and worst < 1e-9,
              f"exact, {n_closed} closed and {n_open} open random laws: 'the law carries the kernel into itself' agrees with 'a law for the seen part exists'; "
              f"when closed, P exp(tL) = exp(t Lbar) P ({worst:.1e}); when open, a hidden pattern becomes visible")


def _solve_exact(T, B):
    """Solve T X = B exactly (T square, invertible)."""
    n = len(T)
    M = [list(T[i]) + list(B[i]) for i in range(n)]
    for c in range(n):
        piv = next(i for i in range(c, n) if M[i][c] != 0)
        M[c], M[piv] = M[piv], M[c]
        pv = M[c][c]
        M[c] = [x / pv for x in M[c]]
        for i in range(n):
            if i != c and M[i][c] != 0:
                f = M[i][c]
                M[i] = [a - f * b for a, b in zip(M[i], M[c])]
    return [row[n:] for row in M]


def c_lattice(F, rec):
    prng = random.Random(22552)
    ok, counts, total = True, {}, 0
    for kind in ("two points", "shadow", "flat shadow", "one arm"):
        for n in (2, 3, 4):
            pl, K = landing(n, kind)
            Kt = transpose(K)                                                    # what is seen: arrivals per band
            for trial in range(30):
                if trial == 0:
                    tau = [Fr(3, 2)] * len(pl)                                   # one pace
                elif trial % 3 == 1:
                    tau = [Fr(prng.choice([1, 2])) for _ in pl]
                elif trial % 3 == 2:                                             # one pace per band of the down landing
                    band = [Fr(prng.choice([1, 2, 3])) for _ in range(n)]
                    tau = [band[i] for (i, j) in pl]
                else:
                    tau = [Fr(1)] * len(pl); tau[prng.randrange(len(pl))] = Fr(2)   # a single place out of step
                L = [[(-tau[x] if x == y else Fr(0)) for y in range(len(pl))] for x in range(len(pl))]
                truth = closed_by_rank(Kt, L)
                total += 1
                ok &= F.lattice_closed(pl, K, tau) == truth
                ok &= F.closure_holds(Kt, L) == truth
                if kind != "one arm":
                    ok &= truth == (len(set(tau)) == 1)                         # with both arms, or a shadow: closed iff one pace
                counts[(kind, truth)] = counts.get((kind, truth), 0) + 1
                # the first separation of two states that look the same today
                for du in nullspace_exact(Kt)[:2]:
                    exact_rate = [-v for v in matvec(Kt, [t * d for t, d in zip(tau, du)])]   # d/dt of K^T (exp(-tau t) du) at 0
                    ok &= F.unequal_defect(Kt, tau, du) == exact_rate
                    shifted = [-v for v in matvec(Kt, [(t - Fr(7, 3)) * d for t, d in zip(tau, du)])]
                    ok &= shifted == exact_rate                                  # any common pace drops out
    rec.check("S4-02", ok and counts.get(("one arm", True), 0) > 5 and counts.get(("two points", False), 0) > 20,
              f"exact, {total} lattices (two-point, even-share shadow, flat shadow, one-arm landings on 2 to 4 bands): the bands' arrivals close iff "
              f"every place fades at the pace of the surface place of each band it lands on; for the two-point landing and both shadows that "
              f"means one pace for all; the first separation is -K^T(tau x difference) "
              f"{ {f'{k[0]}:{k[1]}': v for k, v in counts.items()} }")


def c_fold_closure(F, rec):
    prng = random.Random(22553)
    ok, n_c, n_o = True, 0, 0
    nth, nw = 4, 3
    idx = lambda t, w: t * nw + w
    P = [[Fr(1) if s // nw == t else Fr(0) for s in range(nth * nw)] for t in range(nth)]
    for trial in range(80):
        coeffs = [Fr(2)] * nw if trial % 2 == 0 else [Fr(prng.randint(0, 3)) for _ in range(nw)]
        Acol = [[Fr(0)] * nw for _ in range(nw)]
        for a in range(nw):                                                      # any exchange between depths that keeps the column's amount
            for b in range(nw):
                if a != b:
                    r = Fr(prng.randint(0, 4))
                    Acol[b][a] += r; Acol[a][a] -= r
        L = [[Fr(0)] * (nth * nw) for _ in range(nth * nw)]
        for t in range(nth):
            for w in range(nw):
                for w2 in range(nw):
                    L[idx(t, w)][idx(t, w2)] += Acol[w][w2]
                L[idx(t, w)][idx((t - 1) % nth, w)] += coeffs[w]                # carried round the axis at a speed set by depth
                L[idx(t, w)][idx(t, w)] -= coeffs[w]
        truth = closed_by_rank(P, L)
        ok &= F.fold_closed(coeffs) == truth and F.closure_holds(P, L) == truth
        n_c += truth; n_o += not truth
    rec.check("S4-03", ok and n_c >= 20 and n_o >= 20,
              f"exact, {n_c} closed and {n_o} open laws on a ring of {nth} columns of depth {nw}: the folded density has a law of its own "
              f"iff carrying along the surface does not depend on depth (any exchange within a column is allowed)")


def c_stokes_closure(F, rec):
    prng = random.Random(22554)
    ok, n_c, n_o = True, 0, 0
    cross = lambda u, v: [u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0]]
    for trial in range(200):
        (v, ln) = PYTH[prng.randrange(len(PYTH))]
        n = [Fr(x, ln) for x in v]
        Om = [Fr(prng.randint(-3, 3)) for _ in range(3)]
        b = [Fr(prng.randint(-3, 3)) for _ in range(3)]
        k0 = Fr(prng.randint(0, 3))
        mode = trial % 5
        if mode in (0, 4):                                                       # the Gamma and Omega part built to close
            al, ga = Fr(prng.randint(-3, 3)), Fr(prng.randint(0, 4))
            a = [al * x for x in n]
            nxO = cross(n, Om)
            S = [[Fr(prng.randint(-2, 2)) for _ in range(3)] for _ in range(3)]
            # Gamma^T n = ga n + n x Om: take Gamma = ga I + (n x Om) n^T + S (I - n n^T)^T  so that Gamma^T n has the right value
            Gam = [[(ga if i == j else 0) + n[i] * nxO[j] + sum(S[i][k] * ((1 if k == j else 0) - n[k] * n[j]) for k in range(3)) - n[i] * sum(n[l] * sum(S[l][k] * ((1 if k == j else 0) - n[k] * n[j]) for k in range(3)) for l in range(3)) for j in range(3)] for i in range(3)]
            if mode == 4:                                                        # ... but the arrow feeds the total across n
                perp = cross(n, [Fr(1), Fr(2), Fr(3)])
                if all(x == 0 for x in perp):
                    perp = cross(n, [Fr(3), Fr(1), Fr(2)])
                a = [al * x + Fr(prng.randint(1, 3)) * y for x, y in zip(n, perp)]
        elif mode == 1:                                                          # even fading, turning about the reading axis
            a = [Fr(0)] * 3; Om = [Fr(2) * x for x in n]
            Gam = [[Fr(1) if i == j else Fr(0) for j in range(3)] for i in range(3)]
        elif mode == 2:                                                          # even fading, turning about some other axis
            a = [Fr(0)] * 3
            Gam = [[Fr(1) if i == j else Fr(0) for j in range(3)] for i in range(3)]
        else:
            a = [Fr(prng.randint(-3, 3)) for _ in range(3)]
            Gam = [[Fr(prng.randint(-2, 2)) for _ in range(3)] for _ in range(3)]
        G = [[Fr(0)] * 4 for _ in range(4)]
        G[0][0] = -k0
        for j in range(3):
            G[0][j + 1] = a[j]; G[j + 1][0] = b[j]
        Ox = [[0, -Om[2], Om[1]], [Om[2], 0, -Om[0]], [-Om[1], Om[0], 0]]
        for i in range(3):
            for j in range(3):
                G[i + 1][j + 1] = -Gam[i][j] + Ox[i][j]
        P = [[Fr(1), Fr(0), Fr(0), Fr(0)], [Fr(0)] + n]
        truth = closed_by_rank(P, G)
        ok &= F.stokes_closed(a, Gam, Om, n) == truth and F.closure_holds(P, G) == truth
        if mode == 0 or mode == 1:
            ok &= truth
        if mode == 4:
            ok &= not truth
        n_c += truth; n_o += not truth
    rec.check("S4-04", ok and n_c >= 60 and n_o >= 40,
              f"exact, {n_c} closed and {n_o} open laws: the reading along n (total and the arrow's part along n) has a law of its own iff the "
              f"arrow feeds the total only along n and the sideways part of Gamma^T n equals n x Omega (40 cases have the second and not the first); "
              f"with even fading and no feeding across n, iff the turning is about n")


def c_gauss(F, rec):
    rng = np.random.default_rng(22555)
    worst, zero, expo = 0.0, 0.0, []
    for _ in range(40):
        N, m = 6, 2
        P = rng.normal(size=(m, N))
        L = rng.normal(size=(N, N)) * 0.5
        U = expm(L * 0.7)
        A = rng.normal(size=(N, N)); Sig = A @ A.T + 0.3 * np.eye(N)
        B_ = rng.normal(size=(m, m)); Nm = B_ @ B_.T + 0.2 * np.eye(m)
        # independent route: condition the joint Gaussian of (hidden, seen now, seen later) directly
        _, _, Vt = np.linalg.svd(P)
        Bk = Vt[m:].T                                                            # an orthonormal basis of the kernel
        Mx = np.vstack([Bk.T, P, P @ U])                                         # (H, Z, Y) as linear maps of x
        C = Mx @ Sig @ Mx.T
        C[N:, N:] += Nm                                                          # reading noise on Y only
        iH, iZ, iY = slice(0, N - m), slice(N - m, N), slice(N, N + m)
        SYgZ = C[iY, iY] - C[iY, iZ] @ np.linalg.solve(C[iZ, iZ], C[iZ, iY])
        iHZ = slice(0, N)
        SYgHZ = C[iY, iY] - C[iY, iHZ] @ np.linalg.solve(C[iHZ, iHZ], C[iHZ, iY])
        truth = 0.5 * (math.log(np.linalg.det(SYgZ)) - math.log(np.linalg.det(SYgHZ)))
        worst = max(worst, abs(F.gauss_cmi(P, U, Sig, Nm) - truth))
        # a law that carries the kernel into itself leaks nothing
        Tm = np.vstack([P, Bk.T])
        Ly = rng.normal(size=(N, N)) * 0.5; Ly[:m, m:] = 0
        Lc = np.linalg.solve(Tm, Ly @ Tm)
        zero = max(zero, abs(F.gauss_cmi(P, expm(Lc * 0.7), Sig, Nm)))
        # a small departure from such a law leaks in proportion to its square
        L1 = rng.normal(size=(N, N)) * 0.5
        i1 = F.gauss_cmi(P, expm((Lc + 1e-3 * L1) * 0.7), Sig, Nm)
        i2 = F.gauss_cmi(P, expm((Lc + 5e-4 * L1) * 0.7), Sig, Nm)
        expo.append(math.log(i1 / i2) / math.log(2))
    rec.check("S4-05", worst < 1e-9 and zero < 1e-10 and all(abs(e - F.leak_exponent()) < 0.02 for e in expo),
              f"40 random linear laws with Gaussian noise: I(state now; seen later | seen now) = (1/2) log det(1 + N^-1 B S B^T), with B the law's "
              f"map from hidden to seen-later and S the spread of the hidden part given what is seen (worst {worst:.1e}); zero when the kernel is "
              f"carried into itself ({zero:.1e}); grows as the square of a small departure (exponents {min(expo):.3f} to {max(expo):.3f})")


def c_binary(F, rec):
    worst, small = 0.0, 0.0
    for d in (0.05, 0.3, 1.0, 2.5, 6.0):
        a = d / 2
        y = np.linspace(-a - 12, a + 12, 400001)
        f = 0.5 * (np.exp(-(y - a) ** 2 / 2) + np.exp(-(y + a) ** 2 / 2)) / math.sqrt(2 * math.pi)
        integrand = np.where(f > 0, -f * np.log2(np.maximum(f, 1e-300)), 0.0)
        hY = float(np.sum((integrand[1:] + integrand[:-1]) / 2) * (y[1] - y[0]))
        truth = hY - 0.5 * math.log2(2 * math.pi * math.e)
        worst = max(worst, abs(F.binary_info(d) - truth))
    for d in (0.02, 0.05):
        small = max(small, abs(F.binary_info(d) / F.binary_small(d) - 1))
    rec.check("S4-06", worst < 1e-8 and small < 2e-3 and abs(F.binary_info(40.0) - 1) < 1e-9,
              f"two equally likely states read once through Gaussian noise: bits = 1 - E log2(1 + exp(-d(g + d/2))) (worst {worst:.1e}); "
              f"small separations give d^2/(8 ln 2) ({small:.1e}); wide ones give one bit")


def c_two_rate(F, rec):
    rng = np.random.default_rng(22557)
    worst, wpeak, expo = 0.0, 0.0, []
    for _ in range(30):
        g1 = rng.uniform(0.3, 1.5); g2 = g1 * rng.uniform(1.2, 4); hh = rng.uniform(0.1, 1)
        z = rng.uniform(1, 2)
        plus, minus = np.array([z / 2 + hh, z / 2 - hh]), np.array([z / 2 - hh, z / 2 + hh])   # same total today
        ts = np.linspace(0, 10 / g1, 20001)
        E = np.exp(-np.outer(ts, [g1, g2]))
        sep = np.abs(E @ plus - E @ minus)
        formula = np.array([F.delta_two_rate(hh, g1, g2, t) for t in ts[::400]])
        worst = max(worst, float(np.max(np.abs(sep[::400] - formula))))
        wpeak = max(wpeak, abs(ts[int(np.argmax(sep))] - F.peak_time(g1, g2)) * g1)
    # the bits one noisy reading carries about which state it was: square law in the spread of paces
    for dg in (0.02, 0.01):
        gbar, hh, s, t = 1.0, 0.5, 1.0, 1.0
        d = F.delta_two_rate(hh, gbar - dg / 2, gbar + dg / 2, t) / s
        expo.append(F.binary_info(d))
    slope = math.log(expo[0] / expo[1]) / math.log(2)
    lead = (2 * 0.5 * 0.02 * 1.0 * math.exp(-1.0)) ** 2 / (8 * math.log(2))
    rec.check("S4-07", worst < 1e-12 and wpeak < 2e-3 and abs(slope - 2) < 0.01 and abs(expo[0] / lead - 1) < 1e-2,
              f"two places with one total and two paces: the totals part by 2h|exp(-g1 t) - exp(-g2 t)| ({worst:.1e}), most at "
              f"t = ln(g2/g1)/(g2 - g1) ({wpeak:.1e}); the bits a reading carries grow as the square of the spread of paces (exponent {slope:.3f})")


def c_lattice_nonlinear(F, rec):
    """Two full states with the same arrivals today, under a law with a non-linear reply."""
    rng = np.random.default_rng(22558)
    pl, K = landing(3, "two points")
    Kf = np.array([[float(x) for x in r] for r in K])                           # places x bands
    a = np.array([0.5 if i == j else 1.0 for (i, j) in pl])
    Pm = Kf.T * a                                                               # arrivals A = K^T (a e)
    kern = np.array([[float(x) for x in k] for k in nullspace_exact([[Fr(v).limit_denominator(10 ** 6) for v in row] for row in Pm])])
    gamma = 3.2
    res = {}
    for label, tau in (("one pace", np.ones(len(pl))), ("two paces", np.array([1.0, 1.0, 2.0, 1.0, 2.0, 1.0]))):
        def rhs(t, e, tau=tau):
            A = Pm @ e
            b = Kf @ A                                                           # the reply reads the sending only through what lands
            return tau * (gamma * b / (1 + b) - e)
        e0 = 0.4 + 0.2 * rng.random(len(pl))
        k = kern[0] / np.max(np.abs(kern[0])) * 0.15
        sols = [solve_ivp(rhs, (0, 6), e0 + sgn * k, rtol=1e-11, atol=1e-13, t_eval=np.linspace(0, 6, 61)) for sgn in (1, -1)]
        sepA = np.max(np.abs(Pm @ (sols[0].y - sols[1].y)), axis=0)
        fd = Pm @ (rhs(0, e0 + k) - rhs(0, e0 - k))                              # first separation rate, straight from the law
        res[label] = (float(np.max(sepA)), float(np.max(np.abs(fd - (-(Pm @ (tau * 2 * k)))))), float(np.max(np.abs(Pm @ (2 * k)))))
    rec.check("S4-08", res["one pace"][0] < 1e-9 and res["two paces"][0] > 1e-3 and res["two paces"][1] < 1e-12 and res["one pace"][2] < 1e-12,
              f"lattice with a non-linear reply, two states with the same arrivals today: with one pace their arrivals never part "
              f"({res['one pace'][0]:.1e}); with two paces they part (up to {res['two paces'][0]:.3f}), starting at the rate -K^T(a tau x difference)")


def c_shear(F, rec):
    worst, lim_small, lim_large, wleak = 0.0, 0.0, 0.0, 0.0
    N = 400
    w = (np.arange(N) + 0.5) / N
    table = []
    for Pe in (0.0, 2.0, 6.0, 12.0):
        A = column_generator(N, Pe)
        vals = []
        for k in (0.2, 0.1):
            ev = np.linalg.eigvals(A - 1j * k * np.diag(w))
            vals.append(-float(np.max(ev.real)) / k ** 2)
        direct = (4 * vals[1] - vals[0]) / 3                                     # removes the k^4 term
        worst = max(worst, abs(direct - F.kappa_T(Pe)) / F.kappa_T(Pe))
        table.append((Pe, F.kappa_T(Pe)))
    lim_small = abs(F.kappa_T(0.01) / F.kappa_small() - 1)
    for Pe in (60.0, 200.0):
        lim_large = max(lim_large, abs(F.kappa_T(Pe) / F.kappa_large(Pe) - 1), abs(F.kappa_T(Pe) / F.kappa_fold(langevin(Pe / 2)) - 1))
    # two densities with the same fold today part under shear: first order in the shear
    for Pe in (0.0, 4.0):
        A = column_generator(N, Pe)
        ev, V = np.linalg.eig(A)
        order = np.argsort(-ev.real)
        psi = V[:, order[1]].real; g1 = -ev[order[1]].real
        psi = psi / np.sum(np.abs(psi))                                          # one unit of hidden depth pattern; its column sum is zero
        for k, t in ((0.02, 0.05), (0.02, 0.5), (0.005, 2.0)):          # first order in the shear: the error is of order k t
            truth = np.sum(expm(t * (A - 1j * k * np.diag(w))) @ psi)
            formula = F.shear_leak(k, float(np.dot(w, psi)), g1, t)
            wleak = max(wleak, abs(truth - formula) / abs(formula))
    rec.check("S4-09", worst < 2e-3 and lim_small < 1e-4 and lim_large < 1e-9 and wleak < 0.02,
              f"depth-dependent carrying: the spreading it makes along the surface is the integral of G^2/pi, against the discretised operator's own "
              f"eigenvalue (worst {worst:.1e}); 1/120 for a level column ({lim_small:.1e}); 2/Pe^4 = (1-lambda)^4/8 for a folded one "
              f"(to {lim_large:.1e} at Pe = 60, 200); to first order in the shear a hidden depth pattern shows on the surface as -ik(u.psi)(1 - e^-g1 t)/g1 (worst {wleak:.1e}, for k t <= 0.01); "
              f"values {', '.join(f'Pe={p:g}: {v:.3e}' for p, v in table)}")


def c_coherence(F, rec):
    worst, zero, small = 0.0, 0.0, 0.0
    e3 = np.array([0, 0, 1.0])
    for c in (1.0, 0.6):
        rp = pauli_J(np.array([1.0, c, 0, 0]))                                   # a sideways arrow of length c
        rm = pauli_J(np.array([1.0, 0, 0, 0]))                                   # no arrow: the same reading along e3 today
        for phi in np.linspace(0, math.pi, 25):
            U = expm(-0.5j * phi * SIG[2])                                       # turning about an axis across the reading axis
            ps = [float(np.trace(U @ r @ U.conj().T @ proj(e3)).real) for r in (rp, rm)]
            truth = h2(0.5 * (ps[0] + ps[1])) - 0.5 * h2(ps[0]) - 0.5 * h2(ps[1])
            worst = max(worst, abs(truth - F.coh_info(phi, c)))
            Uz = expm(-0.5j * phi * SIG[3])                                      # turning about the reading axis itself
            pz = [float(np.trace(Uz @ r @ Uz.conj().T @ proj(e3)).real) for r in (rp, rm)]
            zero = max(zero, abs(h2(0.5 * (pz[0] + pz[1])) - 0.5 * h2(pz[0]) - 0.5 * h2(pz[1])))
    for phi in (0.02, 0.05):
        small = max(small, abs(F.coh_info(phi) / F.coh_small(phi) - 1))
    quarter = F.coh_info(math.pi / 2)
    rec.check("S4-10", worst < 1e-12 and zero < 1e-12 and small < 2e-3 and abs(quarter - (h2(0.75) - 0.5)) < 1e-14 and abs(quarter - 0.311278) < 1e-6,
              f"the coherent sideways state and the even mixture read the same today; after a turn phi about an axis across the reading axis one "
              f"reading tells them apart by h2((2 + sin phi)/4) - h2((1 + sin phi)/2)/2 - 1/2 bits (worst {worst:.1e}), {quarter:.6f} at a quarter turn, "
              f"sin^2(phi)/(8 ln 2) for small turns; nothing if the turn is about the reading axis ({zero:.1e})")


def c_fid(F, rec):
    worst, t2 = 0.0, 0.0
    for b in (0.5, 4.0, 20.0):
        for x in (0.3, 2.0, 15.0):
            re, _ = quad(lambda w: math.cos(x * w) * b * math.exp(b * (w - 1)) / (-math.expm1(-b)), 0, 1, epsabs=1e-13, limit=200)
            im, _ = quad(lambda w: math.sin(x * w) * b * math.exp(b * (w - 1)) / (-math.expm1(-b)), 0, 1, epsabs=1e-13, limit=200)
            worst = max(worst, abs(complex(re, im) - F.fid(b, x)))
    for b in (60.0, 200.0):
        omp = 1.7
        t = F.t2star(b, omp)
        t2 = max(t2, abs(abs(F.fid(b, omp * t)) - 1 / math.sqrt(2)))
    rec.check("S4-11", worst < 1e-10 and t2 < 1e-9,
              f"a turning rate that varies with depth washes out the folded sideways part by the factor b(e^(b+ix) - 1)/((b+ix)(e^b - 1)), x = (rate "
              f"slope) x time (worst {worst:.1e}); for a folded column it falls to 1/sqrt(2) at time Pe/(rate slope) = 2/((rate slope)(1 - lambda)) ({t2:.1e})")


CHECKS = [("S4-01", c_closure_abstract), ("S4-02", c_lattice), ("S4-03", c_fold_closure), ("S4-04", c_stokes_closure),
          ("S4-05", c_gauss), ("S4-06", c_binary), ("S4-07", c_two_rate), ("S4-08", c_lattice_nonlinear),
          ("S4-09", c_shear), ("S4-10", c_coherence), ("S4-11", c_fid)]


def run(F, rec, only=None):
    for cid, fn in CHECKS:
        if only is None or cid in only:
            fn(F, rec)
    return rec


# --------------------------------------------------------------------------------------------
# planted errors
# --------------------------------------------------------------------------------------------
def _m_closure(F):
    def wrong(P, L):                                                             # tests the complement of the kernel instead
        Lt = transpose(L)
        return rank_exact(P + matmul(P, Lt)) == rank_exact(P)
    F.closure_holds = wrong


def _m_lattice(F):
    def wrong(pl, K, tau):                                                       # surface places left out of the comparison
        off = [tau[x] for x, (i, j) in enumerate(pl) if i != j]
        return len(set(off)) <= 1
    F.lattice_closed = wrong


def _m_defect(F):
    F.unequal_defect = lambda Kt, tau, du: matvec(Kt, [t * d for t, d in zip(tau, du)])


def _m_fold(F):
    F.fold_closed = lambda coeffs: True


def _m_stokes(F):
    def wrong(a, Gam, Om, n):
        cross = lambda u, v: [u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0]]
        return all(x == 0 for x in cross(a, n))                                  # the turning forgotten
    F.stokes_closed = wrong


def _m_stokes_a(F):
    def wrong(a, Gam, Om, n):
        cross = lambda u, v: [u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0]]
        dot = lambda u, v: sum(x * y for x, y in zip(u, v))
        Gtn = [sum(Gam[i][j] * n[i] for i in range(3)) for j in range(3)]
        perp = [g - dot(Gtn, n) * x for g, x in zip(Gtn, n)]
        return perp == cross(n, Om)                                              # the feeding of the total forgotten
    F.stokes_closed = wrong


def _m_gauss_half(F):
    old = F.gauss_cmi
    F.gauss_cmi = lambda P, U, Sig, Nm: 2 * old(P, U, Sig, Nm)


def _m_gauss_cond(F):
    def wrong(P, U, Sig, Nm):
        B = P @ U
        return 0.5 * math.log(np.linalg.det(np.eye(len(Nm)) + np.linalg.solve(Nm, B @ Sig @ B.T)))
    F.gauss_cmi = wrong


def _m_exponent(F):
    F.leak_exponent = lambda: 1.0


def _m_two_rate(F):
    F.delta_two_rate = lambda hh, g1, g2, t: 2 * hh * abs(math.exp(-g1 * t) + math.exp(-g2 * t))


def _m_peak(F):
    F.peak_time = lambda g1, g2: 2 / (g1 + g2)


def _m_binary(F):
    F.binary_small = lambda d: d * d / (4 * math.log(2))


def _m_ksmall(F):
    F.kappa_small = lambda: 1.0 / 60


def _m_klarge(F):
    F.kappa_large = lambda Pe: 1.0 / Pe ** 4


def _m_klarge_small(F):
    F.kappa_large = lambda Pe: 2.3 / Pe ** 4


def _m_kfold_small(F):
    F.kappa_fold = lambda lam: (1 - lam) ** 4 / 7


def _m_kappa(F):
    old = F.kappa_T
    F.kappa_T = lambda Pe: 2 * old(Pe)


def _m_leak(F):
    F.shear_leak = lambda k, upsi, g1, t: -1j * k * upsi * t


def _m_coh(F):
    F.coh_info = lambda phi, c=1.0: h2((1 + c * math.sin(phi)) / 4) - 0.5 * h2((1 + c * math.sin(phi)) / 2) - 0.5


def _m_fid(F):
    F.t2star = lambda b, omp: b / (2 * omp)


MUTANTS = [
    ("M4-a", "closure tested on the complement of the kernel", _m_closure, {"S4-01"}),
    ("M4-b", "lattice closure with the surface places left out", _m_lattice, {"S4-02"}),
    ("M4-c", "first separation with the wrong sign", _m_defect, {"S4-02"}),
    ("M4-d", "'the fold always closes'", _m_fold, {"S4-03"}),
    ("M4-e", "axis-reading closure with the turning forgotten", _m_stokes, {"S4-04"}),
    ("M4-r", "axis-reading closure with the arrow's feeding of the total forgotten", _m_stokes_a, {"S4-04"}),
    ("M4-f", "leak formula without its 1/2", _m_gauss_half, {"S4-05"}),
    ("M4-g", "leak formula with the whole spread in place of the hidden spread given what is seen", _m_gauss_cond, {"S4-05"}),
    ("M4-h", "leak said to grow linearly in the departure", _m_exponent, {"S4-05"}),
    ("M4-i", "two-pace separation with a sum in place of a difference", _m_two_rate, {"S4-07"}),
    ("M4-j", "peak time taken as one over the mean pace", _m_peak, {"S4-07"}),
    ("M4-k", "small-separation bits d^2/(4 ln 2)", _m_binary, {"S4-06"}),
    ("M4-l", "level-column spreading 1/60", _m_ksmall, {"S4-09"}),
    ("M4-m", "folded-column spreading 1/Pe^4", _m_klarge, {"S4-09"}),
    ("M4-n", "spreading formula doubled", _m_kappa, {"S4-09"}),
    # the next two are the reviewer's own planted errors, which the first tolerance let through (review finding 6)
    ("M4-s", "folded-column spreading 2.3/Pe^4", _m_klarge_small, {"S4-09"}),
    ("M4-t", "folded-column spreading (1-lambda)^4/7", _m_kfold_small, {"S4-09"}),
    ("M4-o", "surface trace of a hidden depth pattern growing without limit", _m_leak, {"S4-09"}),
    ("M4-p", "coherence bits with the wrong mixture", _m_coh, {"S4-10"}),
    ("M4-q", "wash-out time halved", _m_fid, {"S4-11"}),
]
