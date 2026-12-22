"""Track 3, Part A (T3a, revised after review): what holds a field together in open space, and what
empties it at A. Candidate mathematics; nothing here is adopted theory.
Run: /Users/will/Developer/obelisk/package/.venv/bin/python -B track3_partA_binding.py
Standard library, numpy, scipy only. Deterministic (fixed seeds).

Regions (stated for every result about the cone; D = depth below A, r = distance from the axis):
  inside             0 <= r <= D <= 1 (the records' solid cone), flat base D = 1 with a zero-value condition;
  records' outside   0 <= D <= r <= 1 (between the cone surface and the plane through A), wall r = 1 with a
                     zero-value condition, and a stated condition (zero value or zero slope) on the plane D = 0;
  full complement    every point outside the cone, including the region above A (theta > 45 deg from the
                     downward axis); this is what the first version called "outside". It is NOT the records'
                     outside part and is kept only, labelled, as the first version's result.
"""
import os, sys, time, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
import scipy.fft as sf
import scipy.sparse as sp
import scipy.sparse.linalg as sla
from scipy.integrate import solve_ivp, quad
from scipy.optimize import brentq
from scipy.special import kv, kvp, jv, jvp, lpmv, hankel1, jn_zeros
from scipy.linalg import eigh_tridiagonal

T_START = time.time()
RESULTS = []


def check(cid, what, ok, nums):
    RESULTS.append(bool(ok))
    print("[%s] %s: %s (%s)" % (cid, what, "PASS" if ok else "FAIL", nums), flush=True)


def neg(cid, what, ok, nums):
    RESULTS.append(bool(ok))
    print("[%s] %s: %s (%s)" % (cid, what, "CONFIRMED" if ok else "FAIL", nums), flush=True)


# ---------------------------------------------------------------- V1
def v1():
    # Derrick scaling on a test profile phi(x)=exp(-|x|^2)(1+0.3|x|^2), V=phi^2/2-phi^4/4+phi^6/6
    phi = lambda s: np.exp(-s * s) * (1 + 0.3 * s * s)
    dphi = lambda s: np.exp(-s * s) * (0.6 * s - 2 * s * (1 + 0.3 * s * s))
    V = lambda p: p * p / 2 - p ** 4 / 4 + p ** 6 / 6
    for n in (2, 3):
        area = 2 * np.pi if n == 2 else 4 * np.pi
        def TU(lam):
            T = quad(lambda r: 0.5 * (lam * dphi(lam * r)) ** 2 * area * r ** (n - 1), 0, 40 / lam, limit=400, epsabs=0, epsrel=1e-13)[0]
            U = quad(lambda r: V(phi(lam * r)) * area * r ** (n - 1), 0, 40 / lam, limit=400, epsabs=0, epsrel=1e-13)[0]
            return T, U
        T1, U1 = TU(1.0)
        worst = 0.0
        for lam in (0.5, 0.8, 1.3, 2.0):
            T, U = TU(lam)
            pred = lam ** (2 - n) * T1 + lam ** (-n) * U1
            worst = max(worst, abs(T + U - pred) / abs(pred))
        check("V1-DER-n%d" % n, "Derrick scaling E(lam)=lam^(2-n)T+lam^(-n)U for the scaled test profile in %d dimensions, by direct quadrature" % n,
              worst < 1e-9, "max rel dev %.2e over lam in {0.5,0.8,1.3,2}, T=%.6f U=%.6f, tol=1e-9" % (worst, T1, U1))
    # Derrick second variation for n>=3 at a stationary point: E''(1)=2(2-n)T<0  (algebra check with exact fractions)
    from fractions import Fraction as F
    ok = True
    for n in range(3, 8):
        T = F(7, 3)
        U = F(2 - n, n) * T  # stationarity (2-n)T - nU = 0
        E2 = (2 - n) * (1 - n) * T + n * (n + 1) * U
        ok &= (E2 == 2 * (2 - n) * T) and E2 < 0
    check("V1-DER-2ND", "at a Derrick-stationary point in n>=3, E''(1)=2(2-n)T<0 (exact arithmetic, n=3..7)", ok, "exact")
    # Rellich: outgoing free waves are not square-integrable outside a ball: r|H_m(kr)|^2 -> 2/(pi k)
    k = 1.3
    worst = 0.0
    for m in (0, 1, 2):
        for r in (400.0, 800.0):
            val = r * abs(hankel1(m, k * r)) ** 2
            worst = max(worst, abs(val / (2 / (np.pi * k)) - 1))
    check("V1-REL", "2D outgoing free wave: r|H_m(kr)|^2 tends to 2/(pi k) (so the integral of |u|^2 r dr grows linearly, not L2)",
          worst < 2e-3, "max rel dev %.2e at r=400,800, m=0,1,2, tol=2e-3 (O(1/r) correction)" % worst)


# ---------------------------------------------------------------- V2 stationary states
def rhs(r, y, m, b, q):
    R, P = y
    return [P, -P / r + m * m * R / r ** 2 + b * R - R ** 3 + q * R ** 5]


def series_c2(a, m, b, q):
    if m == 0:
        return (b - a * a + q * a ** 4) / 4
    return b / (4 * (m + 1))   # m>=1: the R^3 term (order r^(3m)) first enters the coefficient of r^(m+4) or later


def start(a, m, b, q, r0):
    c = series_c2(a, m, b, q)
    if m == 0:
        return [a * (1 + c * r0 * r0), 2 * a * c * r0]
    return [a * r0 ** m * (1 + c * r0 * r0), a * (m * r0 ** (m - 1) + c * (m + 2) * r0 ** (m + 1))]


def shoot(a, m, b, q, rmax=90, dense=False):
    r0 = 1e-3
    ev0 = lambda r, y, *args: y[0]; ev0.terminal = True; ev0.direction = -1
    evm = lambda r, y, *args: y[1]; evm.terminal = True; evm.direction = 1
    evb = lambda r, y, *args: y[0] - 20.0; evb.terminal = True
    s = solve_ivp(rhs, [r0, rmax], start(a, m, b, q, r0), args=(m, b, q), events=[ev0, evm, evb],
                  rtol=1e-12, atol=1e-15, dense_output=dense, method='DOP853')
    for lab, e in zip('CNB', s.t_events):
        if e.size:
            return lab, e[0], s
    return '?', s.t[-1], s


_GS = {}


def ground(m, b, q=1.0):
    key = (m, b, q)
    if key in _GS:
        return _GS[key]
    al = np.logspace(-3, 1.5, 46)
    cl = [shoot(a, m, b, q)[0] for a in al]
    i = next(k for k in range(len(cl)) if cl[k] != 'N')
    lo, hi = al[i - 1], al[i]
    for _ in range(200):
        mid = 0.5 * (lo + hi)
        if mid == lo or mid == hi:
            break
        if shoot(mid, m, b, q)[0] == 'N':
            lo = mid
        else:
            hi = mid
    _, rL, sL = shoot(lo, m, b, q, dense=True)
    _, rH, _ = shoot(hi, m, b, q)
    rc = 0.6 * min(rL, rH)   # stay well before the growing mode (shooting parameter known to ~1e-16) is visible
    kap = math.sqrt(b)
    C = sL.sol(rc)[0] / kv(m, kap * rc)

    def f(r):
        r = np.asarray(r, dtype=float)
        out = np.empty_like(r)
        inn = r <= rc
        out[inn] = sL.sol(np.maximum(r[inn], 1e-3))[0]
        out[~inn] = C * kv(m, kap * r[~inn])
        return out
    _GS[key] = (lo, sL, rc, f, C)
    return _GS[key]


def norm_N(f, rc, m, b, C):
    kap = math.sqrt(b)
    I1 = quad(lambda r: f(np.array([r]))[0] ** 2 * r, 1e-3, rc, limit=500, epsrel=1e-12)[0]
    I2 = quad(lambda r: (C * kv(m, kap * r)) ** 2 * r, rc, np.inf, limit=200)[0]
    return 2 * np.pi * (I1 + I2)


def v2_static():
    betas = (0.05, 0.10, 0.15, 0.17)
    res_w = [0.0, 0.0]; core_w = 0.0; core_w2 = 0.0; tail_w = 0.0; poh_w = 0.0; neh_w = 0.0
    table = []
    for m in (0, 1, 2):
        for b in betas:
            a, s, rc, f, C = ground(m, b)
            # FD residual on two uniform grids (independent of the integrator)
            for gi, hh in enumerate((0.02, 0.01)):
                r = np.arange(0.2, rc - 1, hh)
                R = s.sol(r)[0]
                Rpp = (R[2:] - 2 * R[1:-1] + R[:-2]) / hh ** 2
                Rp = (R[2:] - R[:-2]) / (2 * hh)
                rr = r[1:-1]; Rm = R[1:-1]
                res = Rpp + Rp / rr - m * m * Rm / rr ** 2 - b * Rm + Rm ** 3 - Rm ** 5
                res_w[gi] = max(res_w[gi], np.abs(res).max() / max(R.max(), 1e-300))
            # core law: local slope d ln R / d ln r at r=0.05 vs m + 2 c2 r^2
            e = 1e-4; devs = []
            for r1 in (0.05, 0.025):
                sl = (np.log(s.sol(r1 * (1 + e))[0]) - np.log(s.sol(r1 * (1 - e))[0])) / (np.log(1 + e) - np.log(1 - e))
                devs.append(abs(sl - (m + 2 * series_c2(a, m, b, 1.0) * r1 ** 2)))
            core_w = max(core_w, devs[0]); core_w2 = max(core_w2, devs[1])
            # tail ratio R / K_m(sqrt(b) r) over [r_t, rc-1]
            rgrid = np.linspace(1e-3, rc, 20000); Rg = s.sol(rgrid)[0]
            rt = rgrid[np.where(Rg > 1e-3 * Rg.max())[0][-1]]
            rr = np.linspace(rt, rc - 1, 400)
            ratio = s.sol(rr)[0] / kv(m, math.sqrt(b) * rr)
            tail_w = max(tail_w, (ratio.max() - ratio.min()) / abs(ratio.mean()))
            # Pohozaev and Nehari identities
            Rr = lambda r: s.sol(r)[0]
            Pr = lambda r: s.sol(r)[1]
            g = lambda fn: quad(fn, 1e-3, rc, limit=800, epsrel=1e-12)[0]
            bN = g(lambda r: b * Rr(r) ** 2 * r)
            poh = g(lambda r: (b * Rr(r) ** 2 - Rr(r) ** 4 / 2 + Rr(r) ** 6 / 3) * r)
            neh = g(lambda r: (Pr(r) ** 2 + m * m * Rr(r) ** 2 / r ** 2 + b * Rr(r) ** 2 - Rr(r) ** 4 + Rr(r) ** 6) * r)
            poh_w = max(poh_w, abs(poh) / bN); neh_w = max(neh_w, abs(neh) / bN)
            table.append((m, b, a, norm_N(f, rc, m, b, C)))
    check("V2-RES", "cubic-quintic profiles (m=0,1,2; beta=0.05,0.10,0.15,0.17) satisfy the radial ODE by an independent centred-difference residual, second order",
          res_w[1] < 2e-5 and 3.0 < res_w[0] / res_w[1] < 5.0,
          "max rel residual %.2e (h=0.02), %.2e (h=0.01), ratio %.2f; tol 2e-5 and ratio in (3,5)" % (res_w[0], res_w[1], res_w[0] / res_w[1]))
    check("V2-CORE", "core law: d ln R/d ln r equals |m| + 2 c2 r^2 + O(r^4) (Frobenius, c2 from the series); the remainder shrinks like r^4",
          core_w < 1e-4 and core_w2 < core_w / 8, "max |dev| %.2e at r=0.05, %.2e at r=0.025 (ratio %.1f, r^4 predicts 16); tol: <1e-4 and ratio >8" % (core_w, core_w2, core_w / core_w2))
    check("V2-TAIL", "tail: R(r)/K_m(sqrt(beta) r) is constant beyond the core (relative spread)", tail_w < 1e-4,
          "max rel spread %.2e, tol 1e-4 (nonlinear correction ~R^2<1e-6 relative, plus integrator)" % tail_w)
    check("V2-POH", "Pohozaev (Derrick) identity int(beta R^2 - R^4/2 + R^6/3) = 0 holds for every state: the conserved-norm term beta*N is what lets the state exist",
          poh_w < 1e-6, "max |P|/(beta N) %.2e, tol 1e-6" % poh_w)
    check("V2-NEH", "Nehari identity int(R'^2 + m^2R^2/r^2 + beta R^2 - R^4 + R^6) = 0 for every state", neh_w < 1e-6, "max rel %.2e, tol 1e-6" % neh_w)
    # N(beta) and slope
    lines = []
    allpos = True
    for m in (0, 1, 2):
        for b in (0.05, 0.10, 0.15):
            db = 2e-3
            Np = norm_N(*[ground(m, b + db)[i] for i in (3, 2)], m, b + db, ground(m, b + db)[4])
            Nm = norm_N(*[ground(m, b - db)[i] for i in (3, 2)], m, b - db, ground(m, b - db)[4])
            N0 = [t[3] for t in table if t[0] == m and t[1] == b][0]
            sl = (Np - Nm) / (2 * db)
            allpos &= sl > 0
            lines.append("m=%d b=%.2f N=%.4f dN/db=%.2f" % (m, b, N0, sl))
    print("    N(beta) table: " + "; ".join("m=%d b=%.2f N=%.4f" % (t[0], t[1], t[3]) for t in table))
    check("V2-NSLOPE", "dN/dbeta > 0 for m=0,1,2 at beta=0.05,0.10,0.15 (Vakhitov-Kolokolov sign; not sufficient for stability against splitting)", allpos, "; ".join(lines))
    # cubic (no quintic): exact scaling R_b(r)=sqrt(b) R_1(sqrt(b) r) so N independent of beta
    worst = 0.0; wprof = 0.0
    for m in (0, 1):
        g1 = ground(m, 1.0, 0.0); g2 = ground(m, 0.25, 0.0)
        N1 = norm_N(g1[3], g1[2], m, 1.0, g1[4]); N2 = norm_N(g2[3], g2[2], m, 0.25, g2[4])
        worst = max(worst, abs(N1 / N2 - 1))
        rr = np.linspace(0.1, 6, 50)
        wprof = max(wprof, np.abs(g2[3](rr) - 0.5 * g1[3](0.5 * rr)).max() / g1[3](rr).max())
        print("    cubic m=%d: N(beta=1)=%.5f N(beta=0.25)=%.5f" % (m, N1, N2))
    check("V2-CUBIC-SCALE", "pure cubic: N does not depend on beta and R_b(r)=sqrt(b)R_1(sqrt(b)r) (critical case; the family is marginal)",
          worst < 1e-6 and wprof < 1e-6, "rel dN %.2e, profile dev %.2e, tol 1e-6" % (worst, wprof))


# ---------------------------------------------------------------- V2 time evolution
def evolve(m, b, q, L, N, dt, T, eps, seed, nout=10, stop_amp=None, amp_factor=1.0, unpert=False):
    _, _, _, f, _ = ground(m, b, q)
    x = (np.arange(N) - N // 2) * (L / N)
    X, Y = np.meshgrid(x, x, indexing='ij')
    r = np.hypot(X, Y); ph = np.arctan2(Y, X)
    R0 = f(r)
    psi = amp_factor * R0 * np.exp(1j * m * ph)
    if not unpert:
        rng = np.random.default_rng(seed)
        noise = rng.standard_normal(r.shape) + 1j * rng.standard_normal(r.shape)
        kk = np.fft.fftfreq(N, L / N)
        noise = sf.ifft2(sf.fft2(noise) * np.exp(-np.add.outer(kk ** 2, kk ** 2) * (2 * np.pi) ** 2))
        noise = noise / np.abs(noise).max()
        psi = psi * (1 + eps * np.cos(2 * ph)) + 0.5 * eps * R0.max() * noise * (R0 > 1e-3 * R0.max())
    k = 2 * np.pi * np.fft.fftfreq(N, L / N)
    KX, KY = np.meshgrid(k, k, indexing='ij'); K2 = KX ** 2 + KY ** 2
    dA = (L / N) ** 2

    def H(p):
        P = sf.fft2(p); gx = sf.ifft2(1j * KX * P); gy = sf.ifft2(1j * KY * P); d = np.abs(p) ** 2
        return np.sum(np.abs(gx) ** 2 + np.abs(gy) ** 2 - d ** 2 / 2 + q * d ** 3 / 3).real * dA

    def asym(p):
        d = np.abs(p) ** 2; M = d.sum(); cx = (d * X).sum() / M; cy = (d * Y).sum() / M
        a = np.arctan2(Y - cy, X - cx)
        return max(abs((d * np.exp(-1j * n * a)).sum()) / M for n in range(1, 7))
    N0 = np.sum(np.abs(psi) ** 2) * dA; H0 = H(psi); A0 = np.abs(psi).max()
    psi_init = psi.copy()
    half = np.exp(-1j * K2 * dt / 2)
    steps = int(round(T / dt)); rec = []
    every = max(1, steps // nout)
    for s_ in range(steps):
        psi = sf.ifft2(half * sf.fft2(psi, workers=4), workers=4)
        d = np.abs(psi) ** 2
        psi = psi * np.exp(1j * (d - q * d * d) * dt)
        psi = sf.ifft2(half * sf.fft2(psi, workers=4), workers=4)
        if (s_ + 1) % every == 0 or s_ == steps - 1:
            amp = np.abs(psi).max()
            rec.append(dict(t=(s_ + 1) * dt, asym=asym(psi), amp=amp / A0,
                            dN=abs(np.sum(np.abs(psi) ** 2) * dA / N0 - 1), dH=abs(H(psi) / H0 - 1),
                            prof=np.abs(np.abs(psi) - np.abs(psi_init)).max() / A0))
            if stop_amp and amp / A0 > stop_amp:
                break
    return rec


def v2_dynamics():
    # convergence of the splitting (Strang, second order): energy error at dt and dt/2 over t=20
    e0 = max(x['dH'] for x in evolve(1, 0.05, 1.0, 110, 256, 0.04, 20, 0.02, 1))
    e1 = max(x['dH'] for x in evolve(1, 0.05, 1.0, 110, 256, 0.02, 20, 0.02, 1))
    e2 = max(x['dH'] for x in evolve(1, 0.05, 1.0, 110, 256, 0.01, 20, 0.02, 1))
    check("V2-EVO-CONV", "split-step energy error falls like dt^2 (m=1, beta=0.05, t<=20)", 3.5 < e1 / e2 < 4.5 and e0 > e1,
          "max |dH/H| %.2e (dt=0.04), %.2e (dt=0.02), %.2e (dt=0.01); ratio of the finer pair %.2f, expected 4 (coarsest pair %.2f, pre-asymptotic)" % (e0, e1, e2, e1 / e2, e0 / e1))
    # stationarity of the unperturbed state (profile + solver)
    st = evolve(1, 0.16, 1.0, 100, 256, 0.04, 50, 0.0, 0, unpert=True)
    pm = max(x['prof'] for x in st)
    check("V2-EVO-STAT", "unperturbed m=1, beta=0.16 state keeps |psi| fixed for t<=50", pm < 5e-3, "max change of |psi| / max|psi| = %.2e, tol 5e-3" % pm)
    runs = [("CQ m=1 beta=0.05", (1, 0.05, 1.0, 110, 256, 0.04, 150), (1, 2)),
            ("CQ m=1 beta=0.16", (1, 0.16, 1.0, 100, 256, 0.04, 250), (1, 2)),
            ("CQ m=0 beta=0.05", (0, 0.05, 1.0, 110, 256, 0.04, 250), (1,))]
    out = {}
    dNmax = 0.0; dHmax = 0.0
    for name, (m, b, q, L, N, dt, T), seeds in runs:
        res = []
        for sd in seeds:
            rec = evolve(m, b, q, L, N, dt, T, 0.02, sd)
            dNmax = max(dNmax, max(x['dN'] for x in rec)); dHmax = max(dHmax, max(x['dH'] for x in rec))
            fin = rec[-1]['asym']; mx = max(x['asym'] for x in rec)
            res.append((fin, mx))
            print("    %s seed %d: asymmetry at end %.3f, max %.3f, final t=%.0f; peak |psi| ratio %.3f; |dN| %.1e |dH| %.1e"
                  % (name, sd, fin, mx, rec[-1]['t'], rec[-1]['amp'], max(x['dN'] for x in rec), max(x['dH'] for x in rec)))
        out[name] = res
    check("V2-EVO-NORM", "norm conserved in every cubic-quintic run", dNmax < 1e-10, "max |dN/N| %.1e, tol 1e-10" % dNmax)
    check("V2-EVO-ENERGY", "energy conserved in every cubic-quintic run", dHmax < 1e-4, "max |dH/H| %.1e, tol 1e-4 (dt=0.04, O(dt^2))" % dHmax)
    lo = out["CQ m=1 beta=0.05"]; hi = out["CQ m=1 beta=0.16"]; z = out["CQ m=0 beta=0.05"]
    check("V2-EVO-m1-LOW", "m=1 at beta=0.05 breaks up (asymmetry of the density grows past 0.5), same outcome for two noise seeds",
          all(f > 0.5 for f, _ in lo), "final asymmetries %s (start ~0.02)" % [round(f, 3) for f, _ in lo])
    check("V2-EVO-m1-HIGH", "m=1 at beta=0.16 survives (asymmetry stays below 0.05 to t=250), two seeds",
          all(mx < 0.05 for _, mx in hi), "max asymmetries %s" % [round(mx, 3) for _, mx in hi])
    check("V2-EVO-m0-LOW", "m=0 at beta=0.05 (no winding) survives the same perturbation to t=250", all(mx < 0.05 for _, mx in z),
          "max asymmetry %s" % [round(mx, 3) for _, mx in z])
    neg("V2-NEG-WIND", "the claim 'winding stabilises a self-bound core' is false; counterexample: at beta=0.05 the wound (m=1) state breaks up while the unwound (m=0) state with the same nonlinearity and perturbation survives",
        all(f > 0.5 for f, _ in lo) and all(mx < 0.05 for _, mx in z), "m=1 final asym %.3f vs m=0 max asym %.3f" % (lo[0][0], z[0][1]))
    # pure cubic: perturbed vortex collapses; Townes m=0 is knife-edge
    rc = evolve(1, 0.5, 0.0, 40, 256, 0.005, 20, 0.02, 1, nout=40, stop_amp=4.0)
    rup = evolve(0, 0.5, 0.0, 40, 256, 0.005, 30, 0.0, 0, nout=60, stop_amp=4.0, unpert=True, amp_factor=1.02)
    rdn = evolve(0, 0.5, 0.0, 40, 256, 0.005, 30, 0.0, 0, nout=60, unpert=True, amp_factor=0.98)
    neg("V2-NEG-CUBIC", "winding alone (pure cubic, no saturation) does not hold a core together: the perturbed m=1 state collapses (peak grows past 4x before t=20)",
        rc[-1]['amp'] > 4.0, "peak ratio %.2f at t=%.2f, asym %.2f" % (rc[-1]['amp'], rc[-1]['t'], rc[-1]['asym']))
    # review F6: the collapse time is not "a few time units" in general; the pure cubic equation is scale
    # invariant (psi_b(x,t) = sqrt(b) psi_1(sqrt(b) x, b t)), so the time scales like 1/beta.
    # Same m=1 start at beta=0.25 (box and time step scaled with the core size and with 1/beta).
    rc2 = evolve(1, 0.25, 0.0, 40 * math.sqrt(2), 256, 0.01, 60, 0.02, 1, nout=60, stop_amp=4.0)
    tb1 = rc[-1]['t'] * 0.5; tb2 = rc2[-1]['t'] * 0.25
    neg("V2-NEG-CUBIC-SCALE", "pure cubic m=1 also collapses at beta=0.25, and the collapse time times beta agrees with the beta=0.5 run within a factor 2 (time scale 1/beta, not a fixed few units)",
        rc2[-1]['amp'] > 4.0 and 0.5 < tb2 / tb1 < 2.0,
        "beta=0.5: peak x%.2f at t=%.2f (t*beta=%.2f); beta=0.25: peak x%.2f at t=%.2f (t*beta=%.2f)" % (rc[-1]['amp'], rc[-1]['t'], tb1, rc2[-1]['amp'], rc2[-1]['t'], tb2))
    neg("V2-NEG-TOWNES", "pure cubic m=0 is knife-edge: 2% more amplitude collapses, 2% less spreads away",
        rup[-1]['amp'] > 4.0 and rdn[-1]['amp'] < 0.8, "x1.02: peak ratio %.2f at t=%.2f; x0.98: peak ratio %.3f at t=%.0f" % (rup[-1]['amp'], rup[-1]['t'], rdn[-1]['amp'], rdn[-1]['t']))


# ---------------------------------------------------------------- V3 topology
def v3_topology():
    # counterexample: psi=(x+iy)^3/r is C^1, single valued, winding 3, but |psi|=r^2 (not O(r^3))
    psi = lambda x, y: (x + 1j * y) ** 3 / np.hypot(x, y)
    g = []
    for eps in (1e-2, 1e-3):
        th = np.linspace(0, 2 * np.pi, 64, endpoint=False); x = eps * np.cos(th); y = eps * np.sin(th); h = eps * 1e-4
        gx = (psi(x + h, y) - psi(x - h, y)) / (2 * h); gy = (psi(x, y + h) - psi(x, y - h)) / (2 * h)
        g.append(np.sqrt(np.abs(gx) ** 2 + np.abs(gy) ** 2).max())
    ratio_r3 = abs(psi(1e-3, 0.0)) / 1e-9
    wind = np.angle(psi(np.cos(0.1), np.sin(0.1)) / psi(1.0, 0.0)) / 0.1
    neg("V3-NEG-C1", "the claim 'C^1 with winding m vanishes like r^|m|' is false as stated; counterexample (x+iy)^3/r: gradient -> 0 linearly (C^1), winding 3, |psi|/r^3 = 1/r unbounded",
        abs(g[0] / g[1] - 10) < 0.05 and ratio_r3 > 999 and abs(wind - 3) < 1e-9, "max|grad| %.3e at r=1e-2, %.3e at r=1e-3 (ratio %.3f); |psi|/r^3 at r=1e-3 = %.0f; winding %.6f" % (g[0], g[1], g[0] / g[1], ratio_r3, wind))
    # review F4: C^1 with winding |m| >= 2 forces only o(r), nothing faster: r^(1+e) e^(3 i phi) is C^1 for every e > 0.
    # e = 0.1: the gradient is homogeneous of degree 0.1 (exact size r^0.1 sqrt(1.1^2 + 9)), so it tends to 0 slowly;
    # |psi|/r^2 = r^(-0.9) is unbounded, so even the r^2 rate of (x+iy)^3/r is not forced.
    psi2 = lambda x, y: np.hypot(x, y) ** 1.1 * np.exp(3j * np.arctan2(y, x))
    g2 = []
    for eps in (1e-2, 1e-3, 1e-4):
        th = np.linspace(0, 2 * np.pi, 64, endpoint=False); x = eps * np.cos(th); y = eps * np.sin(th); h = eps * 1e-4
        gx = (psi2(x + h, y) - psi2(x - h, y)) / (2 * h); gy = (psi2(x, y + h) - psi2(x, y - h)) / (2 * h)
        g2.append(np.sqrt(np.abs(gx) ** 2 + np.abs(gy) ** 2).max())
    exact = [e ** 0.1 * math.sqrt(1.1 ** 2 + 9) for e in (1e-2, 1e-3, 1e-4)]
    r2 = abs(psi2(1e-4, 0.0)) / 1e-8
    wind2 = np.angle(psi2(np.cos(0.1), np.sin(0.1)) / psi2(1.0, 0.0)) / 0.1
    neg("V3-NEG-C1-SHARP", "C^1 with winding 3 does not force even r^2: r^1.1 e^(3i phi) is C^1 (gradient -> 0 like r^0.1, matching the exact size), |psi|/r^2 unbounded; C^1 forces only o(r) for |m| >= 2",
        all(abs(a / b - 1) < 1e-4 for a, b in zip(g2, exact)) and g2[0] > g2[1] > g2[2] and r2 > 3000 and abs(wind2 - 3) < 1e-9,
        "max|grad| %.4f, %.4f, %.4f at r=1e-2,1e-3,1e-4 (exact %.4f, %.4f, %.4f); |psi|/r^2 at r=1e-4 = %.0f; winding %.6f" % (g2[0], g2[1], g2[2], exact[0], exact[1], exact[2], r2, wind2))
    # lemma: a polynomial of degree < m has zero e^{im phi} Fourier coefficient on every circle
    rng = np.random.default_rng(7)
    worst_lo = 0.0; best_hi = np.inf
    th = np.linspace(0, 2 * np.pi, 256, endpoint=False)
    for m in (1, 2, 3, 4):
        for trial in range(5):
            d = m - 1
            c = rng.standard_normal((d + 1, d + 1)) + 1j * rng.standard_normal((d + 1, d + 1))
            rr = 0.7; x = rr * np.cos(th); y = rr * np.sin(th)
            P = sum(c[i, j] * x ** i * y ** j for i in range(d + 1) for j in range(d + 1 - i))
            worst_lo = max(worst_lo, abs(np.mean(P * np.exp(-1j * m * th))) / np.abs(P).max())
            P2 = P + (x + 1j * y) ** m
            best_hi = min(best_hi, abs(np.mean(P2 * np.exp(-1j * m * th))))
    check("V3-TOPO-LEMMA", "a polynomial of degree < m has zero e^(i m phi) coefficient on a circle (step in the proof that C^|m| fields with winding m are O(r^|m|)); degree m does not",
          worst_lo < 1e-13 and best_hi > 0.1, "max rel coeff, degree<m: %.1e; min coeff with (x+iy)^m added: %.3f" % (worst_lo, best_hi))


# ---------------------------------------------------------------- V3 geometry: exponents nu
def ang_end(nu, m, alpha):
    t0 = 1e-4; Lm = nu * (nu + 1)
    y0 = [1 - Lm * t0 ** 2 / 4, -Lm * t0 / 2] if m == 0 else [t0 ** m, m * t0 ** (m - 1)]
    fn = lambda t, y: [y[1], -np.cos(t) / np.sin(t) * y[1] - (Lm - m * m / np.sin(t) ** 2) * y[0]]
    s = solve_ivp(fn, [t0, alpha], y0, rtol=1e-12, atol=1e-14, method='DOP853')
    return s.y[0, -1], s.y[1, -1]


def first_root(g, lo, hi=8.0, step=0.01):
    grid = np.arange(lo, hi, step); vals = [g(x) for x in grid]
    for i in range(len(grid) - 1):
        if vals[i] * vals[i + 1] < 0:
            return brentq(g, grid[i], grid[i + 1], xtol=1e-13)


def nu_ode(m, alpha, bc):
    kk = 0 if bc == 'D' else 1
    return first_root(lambda nu: ang_end(nu, m, alpha)[kk], 1e-3)


def nu_lpmv(m, alpha, bc):
    x = np.cos(alpha)
    if bc == 'D':
        g = lambda nu: lpmv(m, nu, x)
    else:
        e = 1e-6
        g = lambda nu: (lpmv(m, nu, np.cos(alpha + e)) - lpmv(m, nu, np.cos(alpha - e))) / (2 * e)
    # Ferrers P_nu^m vanishes identically at integer nu < m; start above m-1
    return first_root(g, max(1e-3, m - 1 + 0.02))


NU = {}    # first version's regions: ('in', bc, m) inside; ('out', bc, m) = FULL COMPLEMENT (labelled, not the records' outside part)
NUW = {}   # records' outside part 0 <= D <= r <= 1: (m, surface bc, plane bc)
SLV = {}   # second method (finite-difference Sturm-Liouville) for every case


def sl_nu(m, a, b, ca, cb, n):
    """Lowest eigenvalue lam = nu(nu+1) of -(sin P')'/sin + m^2 P/sin^2 = lam P on [a, b] (theta from the downward
    axis), cell-centred second-order differences. ca, cb in {'axis', 'D', 'N'}; 'axis' = regular axis (no flux)."""
    h = (b - a) / n
    th = a + (np.arange(n) + 0.5) * h
    s = np.sin(th)
    sfc = np.sin(a + np.arange(n + 1) * h)
    diag = np.zeros(n)
    for i in range(n):
        left = sfc[i] / h ** 2; right = sfc[i + 1] / h ** 2
        d = left if i > 0 else (2 * left if ca == 'D' else 0.0)
        d += right if i < n - 1 else (2 * right if cb == 'D' else 0.0)
        diag[i] = d + m * m / s[i]
    off = -sfc[1:n] / h ** 2
    W = 1 / np.sqrt(s)
    lam, vec = eigh_tridiagonal(diag * W * W, off * W[:-1] * W[1:], select='i', select_range=(0, 0))
    lam = lam[0]; P = vec[:, 0] * W
    return (-1 + math.sqrt(1 + 4 * max(lam, 0.0))) / 2, lam, P


def sl_case(key, n):
    if key[0] == 'in':
        return sl_nu(key[2], 0.0, np.pi / 4, 'axis', key[1], n)
    if key[0] == 'out':
        return sl_nu(key[2], np.pi / 4, np.pi, key[1], 'axis', n)
    m, cs, cp = key[1:]
    return sl_nu(m, np.pi / 4, np.pi / 2, cs, cp, n)


def wedge_end(nu, m, cp):
    """angular ODE shot from the plane through A (theta = 90 deg) to the cone surface (theta = 45 deg)"""
    Lm = nu * (nu + 1)
    y0 = [0.0, 1.0] if cp == 'D' else [1.0, 0.0]
    fn = lambda t, y: [y[1], -np.cos(t) / np.sin(t) * y[1] - (Lm - m * m / np.sin(t) ** 2) * y[0]]
    s = solve_ivp(fn, [np.pi / 2, np.pi / 4], y0, rtol=1e-12, atol=1e-14, method='DOP853')
    return s.y[0, -1], s.y[1, -1]


def nu_wedge(m, cs, cp, lo=1e-3):
    if m == 0 and cs == 'N' and cp == 'N' and lo < 0.1:
        return 0.0   # P = 1
    kk = 0 if cs == 'D' else 1
    return first_root(lambda nu: wedge_end(nu, m, cp)[kk], lo, 9.0, 0.01)


def all_keys():
    ks = [('in', bc, m) for bc in 'DN' for m in (0, 1, 2)] + [('out', bc, m) for bc in 'DN' for m in (0, 1, 2)]
    ks += [('w', m, cs, cp) for m in (0, 1, 2) for cs in 'DN' for cp in 'DN']
    return ks


def nu_of(key):
    return NU[key] if key[0] != 'w' else NUW[key[1:]]


def kname(key):
    if key[0] == 'w':
        return "rec-out m=%d surf %s plane %s" % key[1:]
    return "%s %s m=%d" % ((('in' if key[0] == 'in' else 'fullcomp'),) + tuple(key[1:]))


def v3_nu():
    worst = 0.0
    rows = []
    for reg, al in (('in', np.pi / 4), ('out', 3 * np.pi / 4)):
        for bc in 'DN':
            for m in (0, 1, 2):
                if bc == 'N' and m == 0:
                    NU[(reg, bc, m)] = 0.0
                    rows.append("%s %s m=0: nu=0 (P=1)" % (reg, bc))
                    continue
                a = nu_ode(m, al, bc); b = nu_lpmv(m, al, bc)
                worst = max(worst, abs(a - b))
                NU[(reg, bc, m)] = a
                rows.append("%s %s m=%d: %.6f" % (reg, bc, m, a))
    print("    nu table, first version's regions (in = inside the cone; out = FULL COMPLEMENT, theta > 45 deg from the downward axis, including above A): " + "; ".join(rows))
    check("V3-NU-AGREE", "lowest exponent nu by angular ODE shooting equals the root of scipy's Legendre function P_nu^m (inside; full complement)", worst < 1e-8, "max |diff| %.1e, tol 1e-8" % worst)
    for m in (0, 1, 2):
        for cs in 'DN':
            for cp in 'DN':
                NUW[(m, cs, cp)] = nu_wedge(m, cs, cp)
    print("    nu table, records' outside part 0<=D<=r (theta 45..90 deg), condition on the surface x condition on the plane through A: " +
          "; ".join("m=%d %s%s: %.6f" % (k[0], k[1], k[2], v) for k, v in NUW.items()))
    # second method for every case (review F8c: the first version's nu=0 check could not fail)
    w_sl = 0.0; w_conv = 0.0
    for key in all_keys():
        a2 = sl_case(key, 2000)[0]; a4 = sl_case(key, 4000)[0]
        SLV[key] = a4
        w_sl = max(w_sl, abs(a4 - nu_of(key))); w_conv = max(w_conv, abs(a2 - a4))
    check("V3-NU-SL", "every tabulated lowest exponent (inside 6, full complement 6, records' outside part 12, including the three nu=0 cases) equals the lowest eigenvalue of a finite-difference Sturm-Liouville solve of the angular problem",
          w_sl < 1e-5 and w_conv < 1e-5, "max |table - SL(n=4000)| %.1e, |SL(2000) - SL(4000)| %.1e, tol 1e-5" % (w_sl, w_conv))
    # nu = 0 is the lowest exactly when m = 0 and every boundary through A has zero slope; eigenvector constant then
    lamN = []; spread = 0.0
    for key in (('in', 'N', 0), ('out', 'N', 0), ('w', 0, 'N', 'N')):
        _, lam, P = sl_case(key, 4000)
        lamN.append(lam); spread = max(spread, (P.max() - P.min()) / abs(P).max())
    check("V3-NU-N0", "m=0 with zero slope on every boundary through A (inside; full complement; records' outside part with a zero-slope plane): the lowest angular eigenvalue is 0 and its eigenfunction is constant (a level field)",
          max(abs(l) for l in lamN) < 1e-8 and spread < 1e-6, "lowest eigenvalues %s, eigenvector spread %.1e" % (["%.1e" % l for l in lamN], spread))
    cls_ok = True; rows = []
    for key in all_keys():
        if key[0] == 'w':
            allN = key[1] == 0 and key[2] == 'N' and key[3] == 'N'
        else:
            allN = key[2] == 0 and key[1] == 'N'
        zero_sl = SLV[key] < 1e-6; zero_tab = nu_of(key) < 1e-6
        cls_ok &= (zero_sl == allN) and (zero_tab == allN)
    mn = min(SLV[k] for k in all_keys() if SLV[k] >= 1e-6)
    check("V3-EMPTY-IFF", "lowest mode: nu = 0 (field level, not empty, at A) exactly when m = 0 and every boundary through A has zero slope; nu > 0 (A empty) in every other case of all 24 (records' regions and full complement)",
          cls_ok, "smallest nonzero lowest exponent %.4f" % mn)
    neg("V3-EMPTY-NOWIND", "the first version's list 'A is empty only with winding or a zero-value cone surface' is too narrow: records' outside part, m=0, zero-slope surface, zero-value plane through A gives nu > 0",
        NUW[(0, 'N', 'D')] > 1.0 and abs(SLV[('w', 0, 'N', 'D')] - NUW[(0, 'N', 'D')]) < 1e-5, "nu = %.6f (shooting), %.6f (SL)" % (NUW[(0, 'N', 'D')], SLV[('w', 0, 'N', 'D')]))
    # exact closed forms: P = sin(theta)cos(theta) (m = 1) has P' = cos(2 theta) = 0 at 45 deg and P = 0 at 90 deg
    check("V3-NU-EXACT", "nu = 2 exactly with angular function sin(theta)cos(theta): inside, zero slope, m=1; and records' outside part, m=1, zero-slope surface, zero-value plane",
          abs(NU[('in', 'N', 1)] - 2) < 1e-10 and abs(NUW[(1, 'N', 'D')] - 2) < 1e-10, "nu=%.12f, %.12f" % (NU[('in', 'N', 1)], NUW[(1, 'N', 'D')]))
    # identity dP_nu/dtheta = -P_nu^1: m=0 zero-slope roots carry over to m=1 roots
    i1 = first_root(lambda nu: ang_end(nu, 0, np.pi / 4)[1], 0.5); o1 = first_root(lambda nu: ang_end(nu, 0, 3 * np.pi / 4)[1], 0.3)
    w1 = nu_wedge(0, 'N', 'N', lo=0.5)
    check("V3-NU-ID", "derivative identity (dP/dtheta of an m=0 solution solves the m=1 equation): second m=0 zero-slope exponent = m=1 zero-value exponent (inside, full complement, records' outside part with zero-slope plane -> m=1 zero value on both); m=0 surf N plane D = m=1 surf D plane N",
          abs(i1 - NU[('in', 'D', 1)]) < 1e-8 and abs(o1 - NU[('out', 'D', 1)]) < 1e-8 and abs(w1 - NUW[(1, 'D', 'D')]) < 1e-8 and abs(NUW[(0, 'N', 'D')] - NUW[(1, 'D', 'N')]) < 1e-8,
          "%.8f vs %.8f; %.8f vs %.8f; %.8f vs %.8f; %.8f vs %.8f" % (i1, NU[('in', 'D', 1)], o1, NU[('out', 'D', 1)], w1, NUW[(1, 'D', 'D')], NUW[(0, 'N', 'D')], NUW[(1, 'D', 'N')]))
    neg("V3-EMPTY-MODE", "a field chosen without the level angular part also empties A: the second m=0 zero-slope angular mode has nu > 0 (inside, full complement, records' outside part)",
        min(i1, o1, w1) > 1.0, "nu = %.6f, %.6f, %.6f" % (i1, o1, w1))


# finite differences in the (r, D) half-plane; key as in all_keys()
def fd_mode(key, n):
    h = 1.0 / n
    region = key[0]
    if region == 'w':
        m, bc, pbc = key[1:]
    else:
        bc, m = key[1], key[2]; pbc = None
    jr = range(0, n + 1) if region in ('in', 'w') else range(-n, n + 1)

    def inside_box(i, j):
        if region == 'in':
            return 0 <= i and j <= n - 1 and i <= j          # flat base D=1: zero value
        if region == 'out':
            return 0 <= i <= n - 1 and -n + 1 <= j <= n - 1 and i >= j  # full complement, box walls r=1, D=+-1: zero value
        return 0 <= j and j <= i <= n - 1                     # records' outside part, wall r=1: zero value

    def unknown(i, j):
        if not inside_box(i, j):
            return False
        if i == j and bc == 'D':
            return False
        if region == 'w' and j == 0 and pbc == 'D':
            return False
        if i == 0 and m != 0:
            return False
        return True
    idx = {}; pts = []
    for i in range(0, n + 1):
        for j in jr:
            if unknown(i, j):
                idx[(i, j)] = len(pts); pts.append((i, j))

    def resolve(i, j):
        for _ in range(6):
            if i < 0:
                if m == 0:
                    i = -i; continue
                return None
            if region == 'w' and j < 0:
                if pbc == 'N':
                    j = -j; continue      # mirror across the plane through A: zero slope
                return None
            wrong = (i > j) if region == 'in' else (i < j)
            if wrong:
                if bc == 'N':
                    i, j = j, i; continue      # mirror across the surface line r=D: zero slope
                return None
            break
        return idx.get((i, j))
    rows = []; cols = []; vals = []
    for k, (i, j) in enumerate(pts):
        r = i * h

        def add(ii, jj, w):
            qq = resolve(ii, jj)
            if qq is not None:
                rows.append(k); cols.append(qq); vals.append(w)
        if i == 0:  # m=0 on the axis: 2 u_rr + u_DD
            add(1, j, 4 / h ** 2); add(0, j + 1, 1 / h ** 2); add(0, j - 1, 1 / h ** 2)
            rows.append(k); cols.append(k); vals.append(-6 / h ** 2)
        else:
            add(i + 1, j, 1 / h ** 2 + 1 / (2 * h * r)); add(i - 1, j, 1 / h ** 2 - 1 / (2 * h * r))
            add(i, j + 1, 1 / h ** 2); add(i, j - 1, 1 / h ** 2)
            rows.append(k); cols.append(k); vals.append(-4 / h ** 2 - m * m / r ** 2)
    Lmat = sp.csr_matrix((vals, (rows, cols)), shape=(len(pts), len(pts)))
    w, v = sla.eigs(-Lmat, k=3, sigma=0, which='LM')
    o = np.argsort(w.real); u = v[:, o[0]].real
    u = u / u[np.argmax(np.abs(u))]
    return w.real[o[0]], {p: u[qq] for p, qq in idx.items()}, h


def fit_nu(U, h, n, region):
    ks = np.arange(4, int(0.3 * n))
    if region == 'in':
        R = ks * h * np.sqrt(5); u = np.array([U.get((k, 2 * k), 0.0) for k in ks])   # ray D=2r
    elif region == 'out':
        R = ks * h; u = np.array([U.get((k, 0), 0.0) for k in ks])                   # ray D=0 (level of A)
    else:
        ks = np.arange(2, int(0.15 * n))
        R = ks * h * np.sqrt(5); u = np.array([U.get((2 * k, k), 0.0) for k in ks])   # ray r=2D, inside the records' outside part
    A = np.vstack([np.log(R), np.ones_like(R), R ** 2]).T
    return np.linalg.lstsq(A, np.log(np.abs(u) + 1e-300), rcond=None)[0][0]


FD = {}


def v3_fd():
    errs = {80: [], 160: []}; errw = {80: [], 160: []}
    for n in (80, 160):
        for key in all_keys():
            lam, U, h = fd_mode(key, n)
            FD[(n,) + key] = (lam, U, h)
            nf = fit_nu(U, h, n, key[0])
            (errw if key[0] == 'w' else errs)[n].append(abs(nf - nu_of(key)))
            if n == 160:
                print("    FD n=160 %s: k^2=%.4f nu_fit=%.4f nu=%.4f u(A)=%.3f" % (kname(key), lam, nf, nu_of(key), U.get((0, 0), 0.0)))
    e80 = max(errs[80]); e160 = max(errs[160])
    check("V3-FD-EXP", "2D finite-difference modes in the (r,D) half-plane (inside with flat base; full complement with box) show density ~ R^(2 nu) near A with the tabulated nu",
          e160 < 0.04 and e160 < e80, "max |nu_fit - nu| %.4f (h=1/80), %.4f (h=1/160); tol 0.04 and decreasing" % (e80, e160))
    w80 = max(errw[80]); w160 = max(errw[160])
    check("V3-FD-EXP-REC", "2D finite-difference modes in the records' outside part 0<=D<=r<=1 (wall r=1, plane condition as stated) show density ~ R^(2 nu) near A with the tabulated nu",
          w160 < 0.04 and w160 < w80, "max |nu_fit - nu| %.4f (h=1/80), %.4f (h=1/160); tol 0.04 and decreasing" % (w80, w160))
    uA = [FD[(160, 'in', 'N', 0)][1][(0, 0)], FD[(160, 'out', 'N', 0)][1][(0, 0)], FD[(160, 'w', 0, 'N', 'N')][1][(0, 0)]]
    neg("V3-NEG-GEOM", "the claim 'the cone geometry forces the field to vanish at A' is false; counterexample: m=0, zero slope on every boundary through A, lowest mode (inside; full complement; records' outside part)",
        min(uA) > 0.5, "u(A)/max|u| = %.4f (inside), %.4f (full complement), %.4f (records' outside part) at h=1/160" % tuple(uA))
    uz = FD[(160, 'w', 0, 'N', 'D')][1].get((0, 0), 0.0)
    neg("V3-EMPTY-NOWIND-FD", "records' outside part, m=0, zero-slope surface, zero-value plane: the computed lowest mode is zero at A (A empty with no winding and no zero-value surface)",
        (0, 0) not in FD[(160, 'w', 0, 'N', 'D')][1] and abs(fit_nu(FD[(160, 'w', 0, 'N', 'D')][1], 1 / 160, 160, 'w') - NUW[(0, 'N', 'D')]) < 0.04,
        "A lies on the zero-value plane, u(A)=%.1f; fitted nu %.4f vs %.4f" % (uz, fit_nu(FD[(160, 'w', 0, 'N', 'D')][1], 1 / 160, 160, 'w'), NUW[(0, 'N', 'D')]))


# ---------------------------------------------------------------- V4 peak along the surface
def ang_P(key, nu):
    """dense angular solution P(theta) of degree nu for the case, from its regular end (axis or plane)."""
    if key[0] == 'w':
        m, cp = key[1], key[3]
        y0 = [0.0, 1.0] if cp == 'D' else [1.0, 0.0]; span = [np.pi / 2, np.pi / 4 - 0.05]
    else:
        m = key[2]; t0 = 1e-4
        Lm = nu * (nu + 1)
        y0 = [1 - Lm * t0 ** 2 / 4, -Lm * t0 / 2] if m == 0 else [t0 ** m, m * t0 ** (m - 1)]
        span = [t0, np.pi / 4 + 0.05] if key[0] == 'in' else [np.pi - t0, np.pi / 4 - 0.05]
        if key[0] == 'out':
            y0 = [y0[0], -y0[1]]   # measured from the downward axis, the regular end is theta = pi
    Lm = nu * (nu + 1)
    fn = lambda t, y: [y[1], -np.cos(t) / np.sin(t) * y[1] - (Lm - m * m / np.sin(t) ** 2) * y[0]]
    return solve_ivp(fn, span, y0, rtol=1e-12, atol=1e-14, method='DOP853', dense_output=True).sol


def surf_bc(key):
    return key[2] if key[0] == 'w' else key[1]


def wall_profile(key, U, n):
    """surface quantity along the cone from A: density u^2 under zero slope; (du/dn)^2 just off the wall under zero value"""
    if surf_bc(key) == 'N':
        return np.array([U.get((a, a), 0.0) ** 2 for a in range(0, n)])
    off = (0, 1) if key[0] == 'in' else (1, 0)
    return np.array([U.get((a + off[0], a + off[1]), 0.0) ** 2 for a in range(0, n)])


def peak_frac(prof, n):
    i = int(np.argmax(prof))
    if 0 < i < len(prof) - 1:
        y0, y1, y2 = prof[i - 1], prof[i], prof[i + 1]
        den = y0 - 2 * y1 + y2
        d = 0.5 * (y0 - y2) / den if den != 0 else 0.0
        return (i + d) / n
    return i / n


def v4():
    def x0(nu):
        g = lambda x: jv(nu + 0.5, x)
        return first_root(g, 0.05, 30, 0.01)
    fr = {}
    worst = 0.0
    for key in all_keys():
        nu = nu_of(key)
        z = x0(nu); p = 1 if surf_bc(key) == 'N' else 3   # zero slope: density j_nu^2; zero value: (d u/dn)^2 ~ (j_nu/R)^2
        S = lambda x: jv(nu + 0.5, x) ** 2 / x ** p
        xs = np.linspace(1e-7, z, 400001); s = S(xs); i = int(np.argmax(s))
        if 0 < i < len(xs) - 1:
            dS = lambda x: 2 * jv(nu + 0.5, x) * jvp(nu + 0.5, x) / x ** p - p * jv(nu + 0.5, x) ** 2 / x ** (p + 1)
            xr = brentq(dS, xs[i - 1], xs[i + 1])
            worst = max(worst, abs(xr - xs[i]) / z)
            fr[key] = xr / z
        else:
            fr[key] = 0.0
    print("    cap closure (spherical cap at slant sqrt2 with zero value; an alternative closure, not the records' region): fraction of the way from A to the rim at which the surface quantity peaks: " +
          "; ".join("%s: %.3f" % (kname(k), v) for k, v in fr.items()))
    check("V4-CAP-ROOT", "cap-closure peak positions by dense sampling agree with the root of the derivative (36 cases)", worst < 1e-5, "max diff %.1e of the slant, tol 1e-5" % worst)
    # independent route (review F8a): build u(R, theta) = R^(-1/2) J_(nu+1/2)(kR) P(theta) from the angular ODE and take the
    # surface quantity from the field itself (u^2 on a zero-slope wall; ((1/R) du/dtheta)^2 by a centred difference on a
    # zero-value wall), then locate its peak by sampling. No exponent of R is written by hand here.
    wi = 0.0
    for key in all_keys():
        nu = nu_of(key); z = x0(nu); k = z / math.sqrt(2)
        Psol = ang_P(key, nu); al = np.pi / 4; dl = 1e-5
        Rs = np.linspace(1e-6, math.sqrt(2), 200001)
        rad = jv(nu + 0.5, k * Rs) / np.sqrt(Rs)
        if surf_bc(key) == 'N':
            q = (rad * Psol(al)[0]) ** 2
        else:
            dP = (Psol(al + dl)[0] - Psol(al - dl)[0]) / (2 * dl)
            q = (rad * dP / Rs) ** 2
        i = int(np.argmax(q)); fi = Rs[i] / math.sqrt(2) if 0 < i < len(Rs) - 1 else 0.0
        wi = max(wi, abs(fi - fr[key]))
    check("V4-CAP-INDEP", "cap-closure peak positions agree with an independent computation from the field u(R,theta) itself (36 cases)", wi < 1e-4, "max |diff| %.1e of the slant, tol 1e-4" % wi)
    # finite-difference closures: flat base inside (records' region), box for the full complement (first version),
    # wall r=1 for the records' outside part (records' region)
    flat = {}
    for n in (80, 160, 240):
        for key in all_keys():
            if (n,) + key in FD:
                lam, U, h = FD[(n,) + key]
            else:
                lam, U, h = fd_mode(key, n)
                if n == 240:
                    FD[(n,) + key] = (lam, U, h)
            flat[(n,) + key] = peak_frac(wall_profile(key, U, n), n)
    conv1 = max(abs(flat[(160,) + k] - flat[(80,) + k]) for k in all_keys())
    conv2 = max(abs(flat[(240,) + k] - flat[(160,) + k]) for k in all_keys())
    print("    finite-difference closures (h=1/240; flat base inside, r=1 wall for the records' outside part, box for the full complement): " +
          "; ".join("%s: %.3f" % (kname(k), flat[(240,) + k]) for k in all_keys()))
    check("V4-FLAT-CONV", "finite-difference peak positions (parabolic refinement) converge: change h=1/80->1/160 and 1/160->1/240",
          conv2 <= 0.01 and conv2 <= conv1 + 1e-9, "max change %.4f then %.4f, tol 0.01 and not growing" % (conv1, conv2))
    # after the recheck: the records' outside-part peak table pinned against an independent computation (the recheck's
    # method of particular solutions, checks/recheck_track3_independent.py of 2026-11-14; values copied from its output)
    REF_REC = {(0, 'D', 'D'): 0.4614, (0, 'D', 'N'): 0.2254, (0, 'N', 'D'): 0.4601, (0, 'N', 'N'): 0.0000,
               (1, 'D', 'D'): 0.4703, (1, 'D', 'N'): 0.2782, (1, 'N', 'D'): 0.4859, (1, 'N', 'N'): 0.3252,
               (2, 'D', 'D'): 0.4928, (2, 'D', 'N'): 0.3639, (2, 'N', 'D'): 0.5360, (2, 'N', 'N'): 0.4628}
    dref = max(abs(flat[(240, 'w') + k] - v) for k, v in REF_REC.items())
    check("V4-REC-INDEP", "records' outside part, records' closures: the 12 finite-difference peak positions agree with an independent computation by particular solutions (reference values from the recheck)",
          dref < 0.003, "max |diff| %.4f of the slant, tol 0.003 (the grid refinement above changes these positions by about 0.001 to 0.002 at this spacing)" % dref)
    neg("V4-NEG-N0", "with m=0 and zero slope on every boundary through A the surface quantity peaks AT A, not mid-cone (cap and finite-difference closures; inside, full complement, records' outside part)",
        max(fr[k] for k in (('in', 'N', 0), ('out', 'N', 0), ('w', 0, 'N', 'N'))) < 1e-3 and max(flat[(240,) + k] for k in (('in', 'N', 0), ('out', 'N', 0), ('w', 0, 'N', 'N'))) < 0.02,
        "cap %s; FD %s" % (["%.1e" % fr[k] for k in (('in', 'N', 0), ('out', 'N', 0), ('w', 0, 'N', 'N'))], ["%.3f" % flat[(240,) + k] for k in (('in', 'N', 0), ('out', 'N', 0), ('w', 0, 'N', 'N'))]))
    # wall slope squared near A under a zero-value wall: (du/dn)^2 ~ R^(2 nu - 2). Nothing crosses a zero-value wall
    # (the flux Im(conj(u) du/dn) vanishes because u = 0 there); this is only the size of the slope.
    nu0 = NU[('out', 'D', 0)]
    xs = np.array([1e-3, 1e-4]); S = jv(nu0 + 0.5, xs) ** 2 / xs ** 3
    slope = np.log(S[1] / S[0]) / np.log(xs[1] / xs[0])
    check("V4-WALL-FORMULA", "[formula consistency, not physics] small-argument power of J_(nu+1/2)^2/x^3 is 2nu-2 (full complement, zero value, m=0)",
          abs(slope - (2 * nu0 - 2)) < 1e-3, "nu=%.4f, log-slope %.4f vs 2nu-2=%.4f" % (nu0, slope, 2 * nu0 - 2))
    fits = {}
    for key in (('out', 'D', 0), ('w', 0, 'D', 'N'), ('w', 0, 'D', 'D')):
        n = 240; U = FD[(n,) + key][1]; d = math.sqrt(2) / n
        g = lambda a, k: U.get((a + k, a - k), 0.0)      # points along the outward normal from the wall point (a, a)
        ks = np.arange(6, int(0.15 * n)); R = ks * math.sqrt(2) / n
        sl = np.array([(18 * g(a, 1) - 9 * g(a, 2) + 2 * g(a, 3)) / (6 * d) for a in ks])   # third-order one-sided du/dn (u = 0 on the wall)
        A_ = np.vstack([np.log(R), np.ones_like(R), R ** 2]).T
        fits[key] = 2 * np.linalg.lstsq(A_, np.log(np.abs(sl)), rcond=None)[0][0]
    ok = all(abs(fits[k] - (2 * nu_of(k) - 2)) < 0.05 for k in fits) and fits[('out', 'D', 0)] < 0 and fits[('w', 0, 'D', 'N')] > 0
    check("V4-WALL-EXP", "zero-value surface, m=0: the wall slope squared computed from the 2D finite-difference mode grows toward A like R^(2nu-2) in the full complement (nu<1) but tends to 0 in the records' outside part (nu>1), while the field itself vanishes at A in all three",
          ok, "; ".join("%s: fitted %.3f vs 2nu-2 = %.3f" % (kname(k), fits[k], 2 * nu_of(k) - 2) for k in fits) + "; h=1/240, tol 0.05")
    rec = [k for k in all_keys() if k[0] in ('in', 'w')]
    first = [k for k in all_keys() if k[0] in ('in', 'out')]
    band = lambda v: 1 / 3 <= v <= 0.5
    def count(keys, src):
        return [k for k in keys if band(src(k))]
    rec_fd = count(rec, lambda k: flat[(240,) + k]); rec_cap = count(rec, lambda k: fr[k])
    fst_fd = count(first, lambda k: flat[(240,) + k]); fst_cap = count(first, lambda k: fr[k])
    edge = [k for k in rec + first[6:] if (band(flat[(160,) + k]) != band(flat[(240,) + k])) or min(abs(flat[(240,) + k] - 1 / 3), abs(flat[(240,) + k] - 0.5)) < 0.01]
    print("    in the reported Shadow band [1/3, 1/2], records' regions (inside 6 + records' outside part 12): records' closures (flat base, wall r=1): %d of 18 %s; cap closure: %d of 18 %s" %
          (len(rec_fd), [kname(k) for k in rec_fd], len(rec_cap), [kname(k) for k in rec_cap]))
    print("    first version's regions (inside + full complement, 12 each closure, labelled 'full complement, not the records' outside part'): box/flat %d of 12, cap %d of 12; total %d of 24" %
          (len(fst_fd), len(fst_cap), len(fst_fd) + len(fst_cap)))
    print("    resolution-sensitive cases (membership changes between h=1/160 and 1/240, or within 0.01 of a band edge): %s" % [(kname(k), round(flat[(240,) + k], 4)) for k in edge])
    allv = [flat[(240,) + k] for k in rec] + [fr[k] for k in rec]
    check("V4-SPREAD", "on the records' regions the peak position depends on case, plane condition and closure: across the 36 cases it ranges over more than 0.5 of the slant",
          max(allv) - min(allv) > 0.5 and len(rec_fd) == 9 and len(rec_cap) == 3,   # the quoted counts pinned after the recheck
          "range %.3f to %.3f; %d of 36 in [1/3,1/2] (%d records' closures, %d cap)" % (min(allv), max(allv), len(rec_fd) + len(rec_cap), len(rec_fd), len(rec_cap)))
    return fr, flat


# ---------------------------------------------------------------- V5 tapered guide
def char(m, V, p):
    q = np.sqrt(V * V - p * p)
    return p * jvp(m, p) / jv(m, p) - q * kvp(m, q) / kv(m, q)


def guided_roots(m, V, npts=20000):
    ps = np.linspace(1e-6, V - 1e-9, npts)
    f = np.array([char(m, V, p) for p in ps]); out = []
    for i in range(len(ps) - 1):
        if np.isfinite(f[i]) and np.isfinite(f[i + 1]) and f[i] * f[i + 1] < 0 and abs(f[i]) < 50 and abs(f[i + 1]) < 50:
            out.append(brentq(lambda p: char(m, V, p), ps[i], ps[i + 1], xtol=1e-14))
    return out


def radial_fd(m, V, Rmax=30.0, Nn=6000):
    h = Rmax / Nn
    r = (np.arange(Nn) + 0.5) * h
    k2 = np.where(r < 1.0, 1.0 + V * V, 1.0)     # a=1, k0=1, k1^2 = 1 + V^2; interface on a cell face
    rf = np.arange(1, Nn + 1) * h                 # faces r_{i+1/2}
    main = np.zeros(Nn); off = np.zeros(Nn - 1)
    main += rf / h ** 2
    main[1:] += rf[:-1] / h ** 2
    main[-1] += rf[-1] / h ** 2                   # Dirichlet at Rmax (ghost)
    main += m * m / r - r * k2
    off -= rf[:-1] / h ** 2
    B = r
    d = main / B; e = off / np.sqrt(B[:-1] * B[1:])
    from scipy.linalg import eigh_tridiagonal
    w = eigh_tridiagonal(d, e, select='v', select_range=(-(1 + V * V), -1.0), eigvals_only=True)
    return np.sort(-w)  # beta^2 values, largest first after sort? returns ascending of -w


def v5():
    worst = {}; store = {}
    for Nn in (3000, 6000):
        wv = 0.0
        for m in (0, 1, 2):
            for V in (3.0, 6.0):
                pr = guided_roots(m, V)
                b2_char = sorted([1 + V * V - p * p for p in pr], reverse=True)
                b2_fd = sorted(radial_fd(m, V, Nn=Nn), reverse=True)
                b2_fd = [x for x in b2_fd if x > 1.0 + 1e-3][:len(b2_char)]
                if len(b2_fd) != len(b2_char):
                    wv = np.inf
                else:
                    wv = max([wv] + [abs(a - b) / a for a, b in zip(b2_char, b2_fd)])
                store[(Nn, m, V)] = (b2_char, b2_fd)
                if Nn == 6000:
                    print("    V5 m=%d V=%.0f: beta^2 from matching %s, from radial FD %s" % (m, V, [round(x, 6) for x in b2_char], [round(x, 6) for x in b2_fd]))
        worst[Nn] = wv
    rich = 0.0
    for (Nn, m, V), (bc_, bf) in store.items():
        if Nn == 6000:
            bc3 = store[(3000, m, V)][1]
            rich = max([rich] + [abs((4 * x6 - x3) / 3 - xc) / xc for xc, x6, x3 in zip(bc_, bf, bc3)])
    check("V5-CHAR-FD", "guided-mode condition p J_m'(p)/J_m(p) = q K_m'(q)/K_m(q) agrees with a direct radial eigenvalue computation (m=0,1,2; V=3,6), second-order FD",
          rich < 2e-5 and 3.0 < worst[3000] / worst[6000] < 5.0,
          "max rel diff in beta^2: %.2e (N=3000), %.2e (N=6000), ratio %.2f (expect 4); after Richardson extrapolation %.2e, tol 2e-5" % (worst[3000], worst[6000], worst[3000] / worst[6000], rich))
    # cutoffs: smallest V with a guided root, by bisection, vs zeros of J_{m-1}
    cut = {}
    for m in (1, 2):
        lo, hi = 0.5, 6.0
        for _ in range(40):
            mid = 0.5 * (lo + hi)
            if guided_roots(m, mid, 4000):
                hi = mid
            else:
                lo = mid
        cut[m] = hi
    ref = {1: jn_zeros(0, 1)[0], 2: jn_zeros(1, 1)[0]}
    check("V5-CUTOFF", "cutoff V_c(m) is the first zero of J_(m-1): m=1 -> 2.4048, m=2 -> 3.8317", all(abs(cut[m] - ref[m]) < 2e-3 for m in (1, 2)),
          "found %.4f, %.4f; tol 2e-3 (root-scan resolution near q->0)" % (cut[1], cut[2]))
    # m=0: no cutoff, but q -> 0 like 2 exp(1/4 - gamma) exp(-2/V^2): the mode spreads without bound
    g_e = 0.5772156649015329
    rows = []; ok = True; fracs = []; errs = []
    for V in (1.0, 0.7, 0.5):
        p = guided_roots(0, V, 200000)[0]; q = math.sqrt(V * V - p * p)
        pred = 2 * math.exp(0.25 - g_e) * math.exp(-2 / V ** 2)
        core = quad(lambda r: jv(0, p * r) ** 2 * r, 0, 1)[0]
        clad = (jv(0, p) / kv(0, q)) ** 2 * quad(lambda r: kv(0, q * r) ** 2 * r, 1, np.inf, limit=400)[0]
        fracs.append(core / (core + clad))
        errs.append(abs(q / pred - 1))
        rows.append("V=%.1f q=%.3e pred=%.3e rel err %.2e core fraction %.2e" % (V, q, pred, abs(q / pred - 1), core / (core + clad)))
    # review F8b: the first tolerance (5% (V/0.5)^2 + 1%) let a 5% wrong constant pass. An asymptotic formula must be
    # approached: the relative error must fall as V falls and be below 0.5% at V = 0.5.
    ok = errs[0] > errs[1] > errs[2] and errs[2] < 5e-3
    ok &= fracs[0] > fracs[1] > fracs[2] and fracs[2] < 1e-2
    check("V5-m0", "m=0 is guided at every V>0 (no cutoff) but its decay rate q ~ 2exp(1/4-gamma)exp(-2/V^2) -> 0 (relative error falling, below 0.5% at V=0.5) and its share in the core -> 0: it spreads without bound toward A",
          ok, "; ".join(rows))


if __name__ == '__main__':
    v1()
    v2_static()
    v2_dynamics()
    v3_topology()
    v3_nu()
    v3_fd()
    v4()
    v5()
    p = sum(RESULTS); t = len(RESULTS)
    print("runtime %.1f s" % (time.time() - T_START))
    print("SUMMARY Track 3 Part A: %d/%d checks passed" % (p, t))
    sys.exit(0 if p == t else 1)
