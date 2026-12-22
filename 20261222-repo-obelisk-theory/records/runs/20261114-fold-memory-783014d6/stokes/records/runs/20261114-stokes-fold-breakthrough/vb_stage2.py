"""Stage 2 checks: a boundary coupling that keeps the matrix in the cone, the exact condition,
and the two readings of L3 under the flow.

tracker #225. Agent-written, 2026-11-14. The laws here are candidates; the checks show the
arithmetic of each candidate is right, nothing more.
"""
from __future__ import annotations

import math
import random
from fractions import Fraction as Fr

import numpy as np
from scipy.integrate import solve_ivp
from scipy.linalg import expm
from scipy.optimize import minimize, minimize_scalar

from vb_common import Q2, QI, SIG, gauss_legendre, qdet2, qmat_add, qmat_dag, qmat_eq, qmat_mul, qmat_scale, rand_fr, stokes_of
from vb_stage1 import PYTH, pauli_J, proj, unit3

SUPPORTS_ONLY = True
QL = np.diag([1.0, -1.0, -1.0, -1.0])            # the cone's quadratic form S0^2 - |s|^2


def herm(M):
    return (M + M.conj().T) / 2


def rand_psd(rng, rank=2, scale=1.0):
    A = rng.normal(size=(2, rank)) + 1j * rng.normal(size=(2, rank))
    return scale * (A @ A.conj().T)


def rand_contraction(rng, rows=2, top=1.0):
    A = rng.normal(size=(rows, 2)) + 1j * rng.normal(size=(rows, 2))
    U, s, Vh = np.linalg.svd(A, full_matrices=False)
    s = top * rng.uniform(0.2, 1.0, size=s.shape)
    return U @ np.diag(s) @ Vh


def stokes_generator(lin):
    """The 4x4 real matrix G with dS/dt = G S for a linear map `lin` on 2x2 matrices."""
    G = np.zeros((4, 4))
    for nu in range(4):
        out = lin(0.5 * SIG[nu])
        for mu in range(4):
            G[mu, nu] = np.trace(SIG[mu] @ out).real
    return G


def fib_sphere(n):
    i = np.arange(n) + 0.5
    phi = np.arccos(1 - 2 * i / n)
    th = math.pi * (1 + 5 ** 0.5) * i
    return np.stack([np.cos(th) * np.sin(phi), np.sin(th) * np.sin(phi), np.cos(phi)], axis=1)


SPH = fib_sphere(6000)


def boundary_margin(G):
    """min over the cone's boundary rays x = (1, s), |s| = 1, of x.Q.G.x (brute force, then polished)."""
    X = np.concatenate([np.ones((len(SPH), 1)), SPH], axis=1)
    vals = np.einsum("ij,jk,ik->i", X, QL @ G, X)
    best = np.argsort(vals)[:6]

    def f(ang):
        s = np.array([math.sin(ang[0]) * math.cos(ang[1]), math.sin(ang[0]) * math.sin(ang[1]), math.cos(ang[0])])
        x = np.concatenate([[1.0], s])
        return float(x @ QL @ G @ x)

    out = float(vals[best[0]])
    for b in best:
        s = SPH[b]
        res = minimize(f, [math.acos(max(-1, min(1, s[2]))), math.atan2(s[1], s[0])], method="Nelder-Mead",
                       options={"xatol": 1e-10, "fatol": 1e-13, "maxiter": 2000})
        out = min(out, float(res.fun))
    return out


# --------------------------------------------------------------------------------------------
# the claimed formulas of stage 2
# --------------------------------------------------------------------------------------------
def install(F):
    # the two arms as repairs of a matrix with a negative value, N = (r - D)/2
    F.repair_down = lambda Jm, N, nsig: qmat_add(Jm, qmat_scale(N, QI))            # add N times the identity
    F.repair_across = lambda Jm, N, nsig: qmat_add(Jm, qmat_scale(N, nsig), -1)    # take away N times n.sigma
    F.mirror_params = lambda D, r: (r, D)                                          # swap total and arrow length
    F.trace_norm = lambda D, r: r                                                  # for r >= D >= 0
    F.landing_contrast = lambda D, r: (r - D) / (r + D)                            # = -least/greatest eigenvalue
    # the balance at the boundary: incident = reflected + absorbed + dissipated there
    F.balance = lambda C, R, T: (np.trace(R @ C @ R.conj().T).real, np.trace(T @ C @ T.conj().T).real,
                                 np.trace((np.eye(2) - R.conj().T @ R - T.conj().T @ T) @ C).real)
    # the interior law at amplitude level
    F.interior_rhs = lambda J, Q, K: Q - (K @ J + J @ K.conj().T)

    def voc(J0, K, Qfun, T, n=160):
        x, w = gauss_legendre(n, 0.0, T)
        E = expm(-K * T)
        out = E @ J0 @ E.conj().T
        for xi, wi in zip(x, w):
            Es = expm(-K * (T - xi))
            out = out + wi * (Es @ Qfun(xi) @ Es.conj().T)
        return out

    F.voc = voc
    F.amp_conformal = lambda K: -np.trace(K + K.conj().T).real      # Q G + G^T Q = this times Q
    F.congruence_scale = lambda detT: detT.normsq()                 # the form scales by |det T|^2
    # the exact condition at intensity level
    F.form_metric = lambda: QL

    def lmi_margin(G, Qm):
        # Qm is passed in by the caller (F.form_metric()), so that a planted error in the form reaches this function
        M = Qm @ G + G.T @ Qm
        B = 10 * (np.linalg.norm(M) + 1)
        res = minimize_scalar(lambda xi: -np.linalg.eigvalsh(M - xi * Qm)[0], bounds=(-B, B), method="bounded",
                              options={"xatol": 1e-12})
        return -float(res.fun)              # equals the least value of x.Q.G.x over the cone's rays x = (1, s)

    F.lmi_margin = lmi_margin
    F.struct_margin = lambda kappa0, Gam: float(np.linalg.eigvalsh((Gam + Gam.T) / 2)[0]) - kappa0
    F.exit_time = lambda m0, kappa0, gam: math.log(1 / m0) / (kappa0 - gam)
    F.p_condition = lambda k0, g: all(x >= k0 for x in g)
    F.cp_condition = lambda k0, g: (g[1] + g[2] - g[0] >= k0 and g[0] + g[2] - g[1] >= k0 and g[0] + g[1] - g[2] >= k0)
    # readings of L3 under the flow
    F.memory_rate = lambda kappa: kappa
    # turning at rate om about a unit axis e across the reading axis n, even fading kappa (ds/dt = q - kappa s + om e x s):
    # the lean at rest, from the arrival's lean along n and its lean along n x e (review finding 1: the first version
    # of this entry kept only the first term, which is right only for an arrival with no part along n x e)
    F.rot_lean = lambda kappa, om, lean_n, lean_cross: kappa * (kappa * lean_n + om * lean_cross) / (kappa ** 2 + om ** 2)
    # an outside place's own matrix (least value -N) landed steadily on an inside that starts at c.1 and fades at kappa
    F.raw_exit_time = lambda c, kappa, N: math.log(1 + kappa * c / N) / kappa
    F.depol_factor = lambda kappa, gam: kappa / (kappa + gam)
    F.reflected_share = lambda Z1, Z2: ((Z2 - Z1) / (Z2 + Z1)) ** 2
    F.reflect_amp = lambda Z1, Z2: (Z2 - Z1) / (Z2 + Z1)
    # a boundary that takes in the share tp of the part along n and tm of the part against n, and reflects the rest:
    # (absorbed - reflected)/incident, as a function of the arriving state's lean along n (length times cosine)
    F.flux_contrast = lambda tp, tm, lean: (tp + tm - 1) + (tp - tm) * lean


# --------------------------------------------------------------------------------------------
# checks
# --------------------------------------------------------------------------------------------
def c_arms_exact(F, rec):
    prng = random.Random(22501)
    ok = True
    for _ in range(300):
        (v, ln) = PYTH[prng.randrange(len(PYTH))]
        n = [Fr(x, ln) * prng.choice([-1, 1]) for x in v]                 # exact unit vector
        D = Fr(prng.randint(0, 40), 9)
        r = D + Fr(prng.randint(0, 40), 7)                                 # on or outside the cone
        N = (r - D) / 2
        Jm = F.Jq([D] + [r * x for x in n])
        nsig = F.Jq([0] + [2 * x for x in n])                              # n.sigma
        across_true = F.Jq([D] + [D * x for x in n])                       # same height, on the surface
        down_true = F.Jq([r] + [r * x for x in n])                         # same radius, on the surface
        mr = F.mirror_params(D, r)
        mirror = F.Jq([mr[0]] + [mr[1] * x for x in n])
        ok &= qmat_eq(F.repair_across(Jm, N, nsig), across_true)
        ok &= qmat_eq(F.repair_down(Jm, N, nsig), down_true)
        ok &= qmat_eq(mirror, qmat_add(qmat_add(across_true, down_true), Jm, -1))      # both arms at once
        ok &= qmat_eq(qmat_mul(mirror, mirror), qmat_mul(Jm, Jm))                      # same square
        half = qmat_scale(Fr(1, 2), qmat_add(across_true, down_true))
        pn = F.Jq([1] + n)
        ok &= qmat_eq(half, qmat_scale((r + D) / 2, pn))                               # rank one along n
        ok &= qmat_eq(qmat_mul(pn, pn), pn)
    rec.check("S2-01", ok, "exact, 300 places: down = J + N.1, across = J - N n.sigma, mirror = both, mirror^2 = J^2, "
                           "half the two landings = ((r+D)/2) P_n")


def c_arms_spectral(F, rec):
    rng = np.random.default_rng(22502)
    worst = 0.0
    for _ in range(200):
        n = unit3(rng)
        D = rng.uniform(0, 1)
        r = D + rng.uniform(1e-3, 1.5)
        Jm = pauli_J(np.concatenate([[D], r * n]))
        w, U = np.linalg.eigh(Jm)
        absJ = U @ np.diag(np.abs(w)) @ U.conj().T
        posJ = U @ np.diag(np.maximum(w, 0)) @ U.conj().T
        mr = F.mirror_params(D, r)
        mirror = pauli_J(np.concatenate([[mr[0]], mr[1] * n]))
        half = 0.5 * (pauli_J(np.concatenate([[D], D * n])) + pauli_J(np.concatenate([[r], r * n])))
        worst = max(worst, np.max(np.abs(mirror - absJ)), np.max(np.abs(half - posJ)),
                    abs(np.sum(np.abs(w)) - F.trace_norm(D, r)), abs(np.trace(Jm).real - D),
                    abs(F.landing_contrast(D, r) + w[0] / w[1]),
                    abs((np.sum(np.abs(w)) - np.trace(Jm).real) - (r - D)))         # departure = trace norm - trace
    # the positive part is the nearest matrix with no negative value (a direct search, three cases)
    near = 0.0
    for _ in range(3):
        n = unit3(rng); D = rng.uniform(0.1, 1); r = D + rng.uniform(0.1, 1)
        Jm = pauli_J(np.concatenate([[D], r * n]))
        w, U = np.linalg.eigh(Jm)
        posJ = U @ np.diag(np.maximum(w, 0)) @ U.conj().T

        def obj(p):
            A = (p[:4] + 1j * p[4:]).reshape(2, 2)
            return float(np.linalg.norm(A @ A.conj().T - Jm) ** 2)

        best = min((minimize(obj, rng.normal(size=8), method="BFGS", options={"gtol": 1e-12}) for _ in range(4)), key=lambda z: z.fun)
        A = (best.x[:4] + 1j * best.x[4:]).reshape(2, 2)
        near = max(near, float(np.max(np.abs(A @ A.conj().T - posJ))))
    rec.check("S2-02", worst < 1e-10 and near < 1e-4,
              f"mirror = |J|; half the two landings = positive part; trace norm = r, trace = 1-h, departure = their difference; "
              f"(r-D)/(r+D) = -least/greatest; worst {worst:.1e}; nearest-positive search agrees to {near:.1e}")


def c_balance(F, rec):
    rng = np.random.default_rng(22503)
    worst, ok = 0.0, True
    for _ in range(300):
        W = rand_contraction(rng, rows=4)                 # stacked [R; T] with every singular value <= 1
        R, T = W[:2], W[2:]
        C = rand_psd(rng, rank=rng.integers(1, 3))
        refl, absb, diss = F.balance(C, R, T)
        ok &= refl >= -1e-12 and absb >= -1e-12 and diss >= -1e-12
        worst = max(worst, abs(refl + absb + diss - np.trace(C).real))
        ok &= np.linalg.eigvalsh(herm(T @ C @ T.conj().T))[0] >= -1e-12          # what is absorbed is in the cone
    rec.check("S2-03", ok and worst < 1e-12,
              f"300 passive boundaries: incident = reflected + absorbed + dissipated, each share >= 0, absorbed matrix in the cone; worst {worst:.1e}")


def _run_flow(F, rng, extra_drain=0.0, trials=6, tmax=20.0):
    worst_min, worst_herm = 0.0, 0.0
    s3 = SIG[3]
    for trial in range(trials):
        kappa = rng.uniform(0.2, 1.0)
        Lam = kappa * np.eye(2) + rand_psd(rng, rank=1, scale=0.2)
        H = herm(rng.normal(size=(2, 2)) + 1j * rng.normal(size=(2, 2)))
        K0 = Lam / 2 + 1j * H
        vs = [rng.normal(size=2) + 1j * rng.normal(size=2) for _ in range(3)]
        amp, om, ph = rng.uniform(0.05, 0.6, 3), rng.uniform(0.3, 3, 3), rng.uniform(0, 6, 3)
        U = rand_contraction(rng)
        gam = rng.uniform(0, 0.5)
        v0 = rng.normal(size=2) + 1j * rng.normal(size=2)
        J0 = np.outer(v0, v0.conj()) if trial % 2 == 0 else rand_psd(rng)          # half the runs start on the cone itself

        def rhs(t, y):
            J = y.reshape(2, 2)
            C = sum(amp[k] * (1 + math.sin(om[k] * t + ph[k])) * np.outer(vs[k], vs[k].conj()) for k in range(3))
            if trial % 2 == 0:
                C = 0.02 * C                                                        # a faint drive: the state stays near the cone
            tr = max(np.trace(J).real, 0.0)
            T = U / (1 + tr)                                                        # the boundary answers the interior
            K = (1 + 0.5 * tr) * K0
            out = F.interior_rhs(J, T @ C @ T.conj().T, K) + gam * (s3 @ J @ s3 - J)
            return out.reshape(-1)

        sol = solve_ivp(rhs, (0, tmax), J0.astype(complex).reshape(-1), method="DOP853", rtol=1e-10, atol=1e-13,
                        t_eval=np.linspace(0, tmax, 400))
        for y in sol.y.T:
            J = y.reshape(2, 2)
            worst_herm = max(worst_herm, float(np.max(np.abs(J - J.conj().T))))
            worst_min = min(worst_min, float(np.linalg.eigvalsh(herm(J))[0]))
    return worst_min, worst_herm


def c_positivity(F, rec):
    rng = np.random.default_rng(22504)
    wmin, wherm = _run_flow(F, rng)
    rec.check("S2-04", wmin > -1e-9 and wherm < 1e-9,
              f"6 runs, arrivals varying in time, boundary and loss answering the interior, with dephasing: "
              f"least eigenvalue never below {wmin:.1e}; stays Hermitian ({wherm:.1e})")


def c_voc(F, rec):
    rng = np.random.default_rng(22505)
    worst = 0.0
    for _ in range(4):
        K = (rng.uniform(0.2, 1) * np.eye(2) + rand_psd(rng, 1, 0.2)) / 2 + 1j * herm(rng.normal(size=(2, 2)) + 1j * rng.normal(size=(2, 2)))
        A, B = rand_psd(rng), rand_psd(rng)
        Qf = lambda t: A * (1 + math.sin(1.3 * t)) + B * (1 + math.cos(0.7 * t))
        J0 = rand_psd(rng)
        T = 3.0
        sol = solve_ivp(lambda t, y: (Qf(t) - (K @ y.reshape(2, 2) + y.reshape(2, 2) @ K.conj().T)).reshape(-1), (0, T),
                        J0.astype(complex).reshape(-1), method="DOP853", rtol=1e-12, atol=1e-14)
        worst = max(worst, float(np.max(np.abs(sol.y[:, -1].reshape(2, 2) - F.voc(J0, K, Qf, T)))))
    rec.check("S2-05", worst < 1e-8, f"solution = carried start + carried arrivals (each a congruence of a matrix in the cone); worst {worst:.1e}")


def c_amp_edge(F, rec):
    rng = np.random.default_rng(22506)
    worst, pure = 0.0, 0.0
    for _ in range(50):
        K = rand_psd(rng, 2, 0.4) / 2 + 1j * herm(rng.normal(size=(2, 2)) + 1j * rng.normal(size=(2, 2)))
        G = stokes_generator(lambda J: -(K @ J + J @ K.conj().T))
        worst = max(worst, float(np.max(np.abs(QL @ G + G.T @ QL - F.amp_conformal(K) * QL))))
        v = rng.normal(size=2) + 1j * rng.normal(size=2)
        E = expm(-K * 1.7)
        pure = max(pure, abs(np.linalg.det(E @ np.outer(v, v.conj()) @ E.conj().T)))
    rec.check("S2-06", worst < 1e-12 and pure < 1e-12,
              f"amplitude-level loss and rotation sit exactly on the edge of the cone condition (QG + G^T Q = -tr(loss) Q; "
              f"worst {worst:.1e}) and keep a state on the cone on the cone (det stays 0: {pure:.1e})")


def c_lorentz_exact(F, rec):
    prng = random.Random(22507)
    ok = True
    for _ in range(200):
        S = [rand_fr(prng) for _ in range(4)]
        T = [[Q2(rand_fr(prng), rand_fr(prng)) for _ in range(2)] for _ in range(2)]
        Jq = F.Jq(S)
        TJT = qmat_mul(qmat_mul(T, Jq), qmat_dag(T))
        ok &= qdet2(TJT) == Q2(F.congruence_scale(qdet2(T))) * qdet2(Jq)
        ok &= qmat_eq(TJT, qmat_dag(TJT))
    rec.check("S2-07", ok, "exact, 200 cases: det(T J T*) = |det T|^2 det J, so a congruence scales the cone's form by |det T|^2")


def c_cross_positive(F, rec):
    rng = np.random.default_rng(22508)
    agree, flow_ok, n_pos, n_neg, worst_struct, worst_val = True, True, 0, 0, 0.0, 0.0
    X = np.concatenate([np.ones((len(SPH), 1)), SPH], axis=1)
    for _ in range(60):
        k0 = rng.uniform(0, 1)
        gbar = k0 + rng.uniform(-0.4, 1.6)
        Gam = gbar * np.eye(3) + 0.25 * rng.normal(size=(3, 3))
        a = rng.normal(size=3)
        b = a + 0.25 * rng.normal(size=3)
        G = np.zeros((4, 4))
        G[0, 0], G[0, 1:], G[1:, 0], G[1:, 1:] = -k0, a, b, -Gam
        mu = boundary_margin(G)                          # direct: least outward rate on the cone's surface
        lm = F.lmi_margin(G, F.form_metric())            # claimed: max over xi of the least eigenvalue of QG + G^T Q - xi Q
        worst_val = max(worst_val, abs(lm - mu) / (1 + abs(mu)))
        if abs(mu) < 2e-3:
            continue
        agree &= (lm >= 0) == (mu > 0)
        n_pos += mu > 0; n_neg += mu < 0
        for t in ((1e-4,) if mu < 0 else (1e-4, 0.5, 2.0)):
            Y = X @ expm(G * t).T
            form = Y[:, 0] ** 2 - np.sum(Y[:, 1:] ** 2, axis=1)
            if t == 1e-4:                                 # the flow's first move off the surface has that rate
                flow_ok &= abs(form.min() / (2 * t) - mu) < 5e-3 * (1 + abs(mu))
            if mu < 0:
                flow_ok &= form.min() < 0                 # some ray leaves at once
            else:
                flow_ok &= form.min() > -1e-9 and Y[:, 0].min() > 0     # nothing ever leaves
        # symmetric coupling: the margin is the least fading rate of the arrow minus the fading rate of the total
        Gs = G.copy(); Gs[1:, 0] = a
        worst_struct = max(worst_struct, abs(boundary_margin(Gs) - F.struct_margin(k0, Gam)))
    rec.check("S2-08", agree and flow_ok and n_pos >= 10 and n_neg >= 10 and worst_struct < 1e-6 and worst_val < 1e-5,
              f"{n_pos} laws that keep the cone and {n_neg} that do not: max over xi of the least eigenvalue of QG + G^T Q - xi Q "
              f"equals the least outward rate on the cone's surface (worst relative gap {worst_val:.1e}) and the flow's first move; "
              f"its sign decides whether the flow ever leaves; with symmetric coupling it is (least arrow fading) - (total fading), "
              f"worst {worst_struct:.1e}")


def c_exit(F, rec):
    rng = np.random.default_rng(22509)
    worst = 0.0
    for _ in range(20):
        k0 = rng.uniform(0.5, 1.5); gam = k0 - rng.uniform(0.1, 0.4); m0 = rng.uniform(0.2, 0.9)
        n = unit3(rng)
        S0 = np.concatenate([[1.0], m0 * n])
        G = np.diag([-k0, -gam, -gam, -gam])
        ev = lambda t, y: y[0] - np.linalg.norm(y[1:])
        ev.terminal, ev.direction = True, -1
        sol = solve_ivp(lambda t, y: G @ y, (0, 50), S0, events=ev, rtol=1e-11, atol=1e-13)
        worst = max(worst, abs(sol.t_events[0][0] - F.exit_time(m0, k0, gam)))
    rec.check("S2-09", worst < 1e-7, f"a law that drains the total faster than the arrow leaves the cone at t = ln(1/m0)/(k0 - gamma); worst {worst:.1e}")


def c_cp_vs_p(F, rec):
    rng = np.random.default_rng(22510)
    ok, counts = True, {"both": 0, "P only": 0, "neither": 0}
    cases =[(0.0, (1.0, 0.0, 0.0)), (0.3, (0.3, 0.3, 0.3)), (0.0, (1.0, 1.0, 0.0)), (0.5, (0.4, 0.9, 0.9))]
    for _ in range(300):
        k0 = rng.uniform(0, 1)
        cases.append((k0, tuple(k0 + rng.uniform(-0.5, 1.5, 3))))
    for k0, g in cases:
        rates = (k0,) + tuple(g)
        margins = [g[0] - k0, g[1] - k0, g[2] - k0, g[1] + g[2] - g[0] - k0, g[0] + g[2] - g[1] - k0, g[0] + g[1] - g[2] - k0]
        if min(abs(x) for x in margins) < 1e-3 and (k0, g) not in cases[:4]:
            continue
        p_true, cp_true = True, True
        for t in (0.01, 0.1, 0.5, 1.0, 3.0):
            phi = lambda M: 0.5 * sum(math.exp(-rates[k] * t) * np.trace(SIG[k] @ M) * SIG[k] for k in range(4))
            for s in SPH[::300]:                                             # positive: every state on the cone stays in it
                p_true &= np.linalg.eigvalsh(herm(phi(proj(s))))[0] >= -1e-12
            choi = np.zeros((4, 4), dtype=complex)
            for i in range(2):
                for j in range(2):
                    E = np.zeros((2, 2), dtype=complex); E[i, j] = 1
                    choi += np.kron(phi(E), E)
            cp_true &= np.linalg.eigvalsh(herm(choi))[0] >= -1e-12
        ok &= (F.p_condition(k0, g) == p_true) and (F.cp_condition(k0, g) == cp_true)
        counts["both" if cp_true else ("P only" if p_true else "neither")] += 1
    rec.check("S2-10", ok and counts["P only"] >= 20 and counts["both"] >= 20 and counts["neither"] >= 20,
              f"fading rates (total k0; arrow g1, g2, g3): stays in the cone iff every g >= k0; is a mixture of amplitude maps iff "
              f"g_i + g_j - g_k >= k0 for all three; {counts}")


def c_memory(F, rec):
    rng = np.random.default_rng(22511)
    worst, steady = 0.0, 0.0
    for _ in range(5):
        kappa, om = rng.uniform(0.3, 1.2), rng.uniform(0.5, 3)
        n = unit3(rng)
        H = 0.5 * om * sum(n[k] * SIG[k + 1] for k in range(3))             # rotation about the reading axis
        A, B = rand_psd(rng, 1), rand_psd(rng, 2)
        Qf = lambda t: A * (1 + math.sin(1.1 * t + 0.3)) + B * (1 + math.cos(2.3 * t))
        T = 6.0
        K = kappa / 2 * np.eye(2) + 1j * H
        sol = solve_ivp(lambda t, y: (Qf(t) - (K @ y.reshape(2, 2) + y.reshape(2, 2) @ K.conj().T)).reshape(-1), (0, T),
                        np.zeros(4, dtype=complex), method="DOP853", rtol=1e-12, atol=1e-14)
        S = stokes_of(sol.y[:, -1].reshape(2, 2))
        state_contrast = float(np.dot(S[1:], n)) / S[0]
        x, w = gauss_legendre(200, 0.0, T)
        ker = np.exp(-F.memory_rate(kappa) * (T - x))
        qp = np.array([np.trace(Qf(t) @ proj(n)).real for t in x])
        qm = np.array([np.trace(Qf(t) @ proj(n, -1)).real for t in x])
        flux_contrast = float(np.sum(w * ker * (qp - qm)) / np.sum(w * ker * (qp + qm)))
        worst = max(worst, abs(state_contrast - flux_contrast))
        Q0 = Qf(0.4)                                                        # steady arrivals: the state contrast is the arrival contrast
        Jst = Q0 / kappa
        Sst = stokes_of(Jst)
        steady = max(steady, abs(float(np.dot(Sst[1:], n)) / Sst[0]
                                 - (np.trace(Q0 @ proj(n)).real - np.trace(Q0 @ proj(n, -1)).real) / np.trace(Q0).real))
    rec.check("S2-11", worst < 1e-9 and steady < 1e-12,
              f"even loss (and any turning about the reading axis): the state's contrast at one moment equals the arrivals' "
              f"two-port contrast over the interior's own fading window; worst {worst:.1e}; at rest it is the arrival contrast ({steady:.1e})")


def c_part_ways(F, rec):
    rng = np.random.default_rng(22512)
    worst_rot, worst_axis, worst_dep, ok = 0.0, 0.0, 0.0, True
    for _ in range(40):
        kappa, om, gam = rng.uniform(0.3, 1.2), rng.uniform(0.3, 3), rng.uniform(0.1, 2)
        n = unit3(rng)
        e = unit3(rng); e = e - np.dot(e, n) * n; e /= np.linalg.norm(e)      # the turning axis, across the reading axis
        q0 = 1.0
        qv = rng.uniform(0.1, 0.95) * unit3(rng)                              # the arrival's arrow, in any direction
        q = np.concatenate([[q0], qv])
        lean_n = float(np.dot(qv, n)) / q0
        lean_cross = float(np.dot(qv, np.cross(n, e))) / q0
        # turning about e: ds/dt = q - kappa s + om e x s, solved at rest
        cross = np.array([[0, -e[2], e[1]], [e[2], 0, -e[0]], [-e[1], e[0], 0]])
        G = np.zeros((4, 4)); G[0, 0] = -kappa
        G[1:, 1:] = -kappa * np.eye(3) + om * cross
        Sst = np.linalg.solve(-G, q)
        worst_rot = max(worst_rot, abs(float(np.dot(Sst[1:], n)) / Sst[0] - F.rot_lean(kappa, om, lean_n, lean_cross)))
        worst_axis = max(worst_axis, abs(float(np.dot(Sst[1:], e)) / Sst[0] - float(np.dot(qv, e)) / q0))   # the part along e is untouched
        # extra fading of the arrow only
        G2 = np.diag([-kappa, -(kappa + gam), -(kappa + gam), -(kappa + gam)])
        S2 = np.linalg.solve(-G2, q)
        worst_dep = max(worst_dep, abs(float(np.dot(S2[1:], n)) / S2[0] - F.depol_factor(kappa, gam) * lean_n))
        # at rest under even loss the lean is (relative length) x cosine: the cosine itself only for a full-length arrow
        for mlen in (1.0, rng.uniform(0.2, 0.9)):
            S3 = np.linalg.solve(kappa * np.eye(4), np.concatenate([[q0], mlen * unit3(rng)]))
            lean3 = float(np.dot(S3[1:], n)) / S3[0]
            cosine = float(np.dot(S3[1:], n)) / float(np.linalg.norm(S3[1:]))
            ok &= abs(lean3 - mlen * cosine) < 1e-12
            ok &= (abs(lean3 - cosine) < 1e-12) == (mlen == 1.0)
        # in/out contrast over a window: a - b is the change of the total; it dies at rest while the state contrast does not
        q0t = lambda t: q0 * (1 + 0.5 * math.sin(1.7 * t) * math.exp(-0.2 * t))     # arrivals that settle to q0
        sol = solve_ivp(lambda t, y: [q0t(t) - kappa * y[0], q0t(t), kappa * y[0]], (0, 60), [0.3, 0, 0], rtol=1e-11, atol=1e-13)
        S0T, a, b = sol.y[:, -1]
        ok &= abs((a - b) - (S0T - 0.3)) < 1e-8
        ok &= abs((a - b) / (a + b)) < 0.05
    rec.check("S2-12", worst_rot < 1e-12 and worst_axis < 1e-12 and worst_dep < 1e-12 and ok,
              f"where they part, 40 arrivals with arrows in any direction: turning at rate w about an axis e across the reading axis n gives "
              f"the lean at rest k(k x lean along n + w x lean along n x e)/(k^2+w^2) ({worst_rot:.1e}), the part along e untouched ({worst_axis:.1e}); "
              f"extra fading of the arrow gives k/(k+g) ({worst_dep:.1e}); at rest under even loss the lean is length x cosine, the cosine "
              f"itself only for a full-length arrow; the in-minus-out contrast is the change of the total over the throughput and dies at rest")


def c_fresnel(F, rec):
    prng = random.Random(22513)
    ok = True
    for _ in range(200):
        Z1, Z2 = Fr(prng.randint(1, 50), prng.randint(1, 9)), Fr(prng.randint(1, 50), prng.randint(1, 9))
        # solve the two matching conditions: 1 + rho = t and (1 - rho)/Z1 = t/Z2
        rho = (Z2 - Z1) / (Z2 + Z1); t = 1 + rho
        assert (1 - rho) / Z1 == t / Z2
        refl_true, trans_true = rho * rho, (t * t / Z2) / (1 / Z1)
        ok &= refl_true + trans_true == 1
        ok &= F.reflected_share(Z1, Z2) == refl_true and F.reflect_amp(Z1, Z2) == rho
        ok &= F.reflected_share(Z2, Z1) == F.reflected_share(Z1, Z2)            # the share cannot tell the two sides apart
        ok &= F.reflect_amp(Z2, Z1) == -F.reflect_amp(Z1, Z2)                   # the amplitude can
    rec.check("S2-13", ok, "exact, 200 steps: reflected share = ((Z2-Z1)/(Z2+Z1))^2, same from either side; the amplitude changes sign")


def c_signed_arrival(F, rec):
    rng = np.random.default_rng(22514)
    ok, worst = True, 0.0
    for _ in range(50):
        n = unit3(rng); D = rng.uniform(0.1, 1); r = D + rng.uniform(0.05, 1); kappa = rng.uniform(0.3, 2.5)
        raw = pauli_J(np.concatenate([[D], r * n]))                             # the outside place's own matrix
        cast = 0.5 * (pauli_J(np.concatenate([[D], D * n])) + pauli_J(np.concatenate([[r], r * n])))  # its two landings, evenly
        for t in (0.1, 1.0, 10.0):
            f = (1 - math.exp(-kappa * t)) / kappa
            ok &= np.linalg.eigvalsh(f * raw)[0] < 0                            # from an empty inside: outside the cone at once
            ok &= np.linalg.eigvalsh(f * cast)[0] > -1e-14                      # the cast lands in the cone
        # from a start inside the cone (c.1) the raw landing takes it out later, at a time that can be written down
        c0 = rng.uniform(0.1, 1.0)
        tstar = F.raw_exit_time(c0, kappa, (r - D) / 2)
        least = lambda t: np.linalg.eigvalsh(math.exp(-kappa * t) * c0 * np.eye(2) + (1 - math.exp(-kappa * t)) / kappa * raw)[0]
        ok &= least(0.999 * tstar) > 0 and least(1.001 * tstar) < 0
        worst = max(worst, abs(least(tstar)))
        ok &= np.linalg.eigvalsh(math.exp(-kappa * 50.0) * c0 * np.eye(2) + (1 - math.exp(-kappa * 50.0)) / kappa * cast)[0] > -1e-14
    rec.check("S2-14", ok and worst < 1e-12,
              f"an outside place's own matrix, landed as it is, takes the inside out of the cone: at once from an empty inside, and from a start "
              f"c.1 at time ln(1 + kc/N)/k (least value there {worst:.1e}); its two cast landings never do")


def c_malus(F, rec):
    rng = np.random.default_rng(22515)
    worst, malus = 0.0, 0.0
    for _ in range(300):
        n = unit3(rng)
        tp, tm = rng.uniform(0, 1), rng.uniform(0, 1)
        Pp, Pm = proj(n), proj(n, -1)
        T = math.sqrt(tp) * Pp + math.sqrt(tm) * Pm                          # taken in
        R = math.sqrt(1 - tp) * Pp + math.sqrt(1 - tm) * Pm                  # sent back; nothing is lost at the boundary
        m = rng.uniform(0, 1); s = m * unit3(rng)
        C = pauli_J(np.concatenate([[1.0], s])) * rng.uniform(0.2, 3)
        refl, absb, diss = F.balance(C, R, T)
        lean = float(np.dot(s, n))                                           # length times cosine
        worst = max(worst, abs((absb - refl) / (absb + refl) - F.flux_contrast(tp, tm, lean)), abs(diss))
        # a boundary that takes in all of one part and none of the other, and a full-length arrow: the contrast is the cosine
        u = unit3(rng)
        Cp = pauli_J(np.concatenate([[1.0], u]))
        a_, r_ = np.trace(Pp @ Cp @ Pp).real, np.trace(Pm @ Cp @ Pm).real
        malus = max(malus, abs((a_ - r_) / (a_ + r_) - float(np.dot(u, n))), abs(a_ - (1 + float(np.dot(u, n))) / 2))
    flat = abs(F.flux_contrast(0.7, 0.7, 0.9) - F.flux_contrast(0.7, 0.7, -0.4))      # an unselective boundary cannot see the lean
    rec.check("S2-15", worst < 1e-12 and malus < 1e-12 and flat < 1e-15,
              f"300 boundaries: (absorbed - reflected)/incident = (tp + tm - 1) + (tp - tm) x (arrow length x cosine), worst {worst:.1e}; "
              f"with tp = 1, tm = 0 and a full-length arrow it is the cosine itself ({malus:.1e}); with tp = tm it does not depend on the lean")


CHECKS = [("S2-01", c_arms_exact), ("S2-02", c_arms_spectral), ("S2-03", c_balance), ("S2-04", c_positivity),
          ("S2-05", c_voc), ("S2-06", c_amp_edge), ("S2-07", c_lorentz_exact), ("S2-08", c_cross_positive),
          ("S2-09", c_exit), ("S2-10", c_cp_vs_p), ("S2-11", c_memory), ("S2-12", c_part_ways),
          ("S2-13", c_fresnel), ("S2-14", c_signed_arrival), ("S2-15", c_malus)]


def run(F, rec, only=None):
    for cid, fn in CHECKS:
        if only is None or cid in only:
            fn(F, rec)
    return rec


# --------------------------------------------------------------------------------------------
# planted errors
# --------------------------------------------------------------------------------------------
def _m_down(F):
    F.repair_down = lambda Jm, N, nsig: qmat_add(Jm, qmat_scale(N, QI), -1)


def _m_across(F):
    F.repair_across = lambda Jm, N, nsig: qmat_add(Jm, qmat_scale(N, nsig))


def _m_tracenorm(F):
    F.trace_norm = lambda D, r: (r + D) / 2


def _m_balance(F):
    F.balance = lambda C, R, T: (np.trace(R @ C @ R.conj().T).real, np.trace(T @ C @ T.conj().T).real,
                                 np.trace((np.eye(2) - R.conj().T @ R) @ C).real)


def _m_drain(F):
    old = F.interior_rhs
    F.interior_rhs = lambda J, Q, K: old(J, Q, K) - 0.3 * np.trace(J).real * np.eye(2) / 2


def _m_voc(F):
    def voc(J0, K, Qfun, T, n=160):
        x, w = gauss_legendre(n, 0.0, T)
        E = expm(-K * T)
        out = E @ J0 @ E.conj().T
        for xi, wi in zip(x, w):
            Es = expm(-K * (T - xi))
            out = out + wi * (Es @ Qfun(xi) @ Es)                     # the second factor not conjugated
        return out
    F.voc = voc


def _m_conformal(F):
    F.amp_conformal = lambda K: np.trace(K + K.conj().T).real


def _m_scale(F):
    F.congruence_scale = lambda detT: detT.re * detT.re


def _m_metric(F):
    F.form_metric = lambda: np.eye(4)


def _m_struct(F):
    F.struct_margin = lambda kappa0, Gam: float(np.linalg.eigvalsh((Gam + Gam.T) / 2)[-1]) - kappa0


def _m_exit(F):
    F.exit_time = lambda m0, kappa0, gam: math.log(1 / m0) / (kappa0 + gam)


def _m_cp(F):
    F.cp_condition = F.p_condition


def _m_p(F):
    F.p_condition = lambda k0, g: all(x >= 0 for x in g)


def _m_memory(F):
    F.memory_rate = lambda kappa: 2 * kappa


def _m_rot(F):
    F.rot_lean = lambda kappa, om, lean_n, lean_cross: kappa ** 2 * lean_n / (kappa ** 2 + om ** 2)


def _m_raw_exit(F):
    F.raw_exit_time = lambda c, kappa, N: math.log(1 + c / N) / kappa


def _m_fresnel(F):
    F.reflected_share = lambda Z1, Z2: abs((Z2 - Z1) / (Z2 + Z1))


def _m_malus(F):
    F.flux_contrast = lambda tp, tm, lean: (tp + tm - 1) + (tp + tm) * lean


def _m_contrast(F):
    F.landing_contrast = lambda D, r: (r - D) / (r + D) * 2


MUTANTS = [
    ("M2-a", "the arm straight down takes N.1 away instead of adding it", _m_down, {"S2-01"}),
    ("M2-b", "the arm straight across adds N n.sigma instead of taking it away", _m_across, {"S2-01"}),
    ("M2-c", "trace norm taken as (r+D)/2", _m_tracenorm, {"S2-02"}),
    ("M2-d", "dissipated share forgets what was absorbed", _m_balance, {"S2-03"}),
    ("M2-e", "an extra drain on the total that leaves the arrow alone", _m_drain, {"S2-04"}),
    ("M2-f", "carried arrivals with the second factor not conjugated", _m_voc, {"S2-05"}),
    ("M2-g", "sign of the edge constant", _m_conformal, {"S2-06"}),
    ("M2-h", "congruence scale (Re det T)^2 in place of |det T|^2", _m_scale, {"S2-07"}),
    ("M2-i", "cone condition tested with the wrong form (all plus signs)", _m_metric, {"S2-08"}),
    ("M2-j", "margin taken from the greatest arrow fading rate", _m_struct, {"S2-08"}),
    ("M2-k", "exit time with k0 + gamma", _m_exit, {"S2-09"}),
    ("M2-l", "'stays in the cone' passed off as 'is a mixture of amplitude maps'", _m_cp, {"S2-10"}),
    ("M2-m", "cone condition g >= 0 with the total's fading forgotten", _m_p, {"S2-10"}),
    ("M2-n", "memory window fading twice as fast", _m_memory, {"S2-11"}),
    ("M2-o", "lean under turning with the part along n x e left out (the form first written in this run)", _m_rot, {"S2-12"}),
    ("M2-s", "exit time of a raw landing with the fading rate left out of the logarithm", _m_raw_exit, {"S2-14"}),
    ("M2-p", "reflected share |rho| in place of rho^2", _m_fresnel, {"S2-13"}),
    ("M2-q", "landing contrast doubled", _m_contrast, {"S2-02"}),
    ("M2-r", "flux contrast with slope tp + tm in place of tp - tm", _m_malus, {"S2-15"}),
]
