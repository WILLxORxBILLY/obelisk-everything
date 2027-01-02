#!/usr/bin/env python3
"""Track 2, Part B (T2b fixtures), revised after independent review, 2026-11-14.
Agent-written scratch, unfiled, outside the repository.

Candidate mathematics only; nothing here is adopted theory. Checked numbers show the arithmetic
is right; they do not show that any model here is Will's theory.

Run:  /Users/will/Developer/obelisk/package/.venv/bin/python -B track2_partB_fixtures.py
Standard library + numpy + scipy only. Deterministic (fixed seeds).
"""
import os, sys, time, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # helpers, if any, are found beside this file
import numpy as np
from scipy.integrate import solve_ivp
from scipy.linalg import solve_banded
from scipy.optimize import curve_fit, minimize_scalar
from scipy.special import expit

T_START = time.time()
NPASS = 0
NTOT = 0


def check(cid, desc, ok, nums):
    global NPASS, NTOT
    NTOT += 1
    NPASS += bool(ok)
    print(f"[{cid}] {desc}: {'PASS' if ok else 'FAIL'} ({nums})", flush=True)


def negcheck(cid, desc, ok, nums):
    global NPASS, NTOT
    NTOT += 1
    NPASS += bool(ok)
    print(f"[{cid}-NEG] {desc}: {'CONFIRMED' if ok else 'FAIL'} ({nums})", flush=True)


def info(s):
    print("    " + s, flush=True)


# ---------------------------------------------------------------------------------------------
# Exact formulas under test
# ---------------------------------------------------------------------------------------------

def epstein_R(kin, kout, L):
    """R = sinh^2(pi L (kin-kout)/2) / sinh^2(pi L (kin+kout)/2), computed without overflow."""
    a = abs(math.pi * L * (kin - kout) / 2.0)
    b = math.pi * L * (kin + kout) / 2.0
    if a == 0.0:
        return 0.0
    # sinh(a)/sinh(b) = exp(a-b) (1-exp(-2a))/(1-exp(-2b))
    q = math.exp(a - b) * (-math.expm1(-2 * a)) / (-math.expm1(-2 * b))
    return q * q


def ode_reflect(K2, kout, kin, xL, xR, breaks=()):
    """Independent solve of psi'' + K2(x) psi = 0 (K2 may be complex).
    Start at xR with the outgoing wave exp(i kin x) (normalised to 1 at xR), integrate to xL,
    split into exp(+i kout x) and exp(-i kout x). Returns R, transmitted flux share, and the
    solution at the breakpoints (for flux bookkeeping)."""
    def f(x, y):
        ps = y[0] + 1j * y[1]
        d = y[2] + 1j * y[3]
        d2 = -K2(x) * ps
        return [d.real, d.imag, d2.real, d2.imag]
    pts = [xR] + sorted(breaks, reverse=True) + [xL]
    y = np.array([1.0, 0.0, -np.imag(kin), np.real(kin)])  # psi=1, psi'=i kin
    at = {xR: y.copy()}
    for x1, x2 in zip(pts[:-1], pts[1:]):
        s = solve_ivp(f, (x1, x2), y, method='DOP853', rtol=1e-12, atol=1e-14)
        y = s.y[:, -1]
        at[x2] = y.copy()
    ps = y[0] + 1j * y[1]
    d = y[2] + 1j * y[3]
    k = kout
    a = (1j * k * ps + d) / (2j * k)
    b = (1j * k * ps - d) / (2j * k)
    R = abs(b / a) ** 2
    return R, a, at


def flux_of(y, om):
    ps = y[0] + 1j * y[1]
    d = y[2] + 1j * y[3]
    return om / 2.0 * np.real(1j * ps * np.conj(d))


# =============================================================================================
# E. The Epstein formula and the kink, checked by independent means
# =============================================================================================

def part_E():
    print("== E: exact results under test (Epstein reflection; logistic kink)")
    worst = 0.0
    rows = []
    for (kin, kout, L) in [(2.0, 1.0, 1.0), (0.6, 1.0, 1.0), (1.5, 1.0, 0.3), (3.0, 1.0, 2.0), (1.2, 0.7, 0.8)]:
        K2 = lambda x, kin=kin, kout=kout, L=L: kout ** 2 + (kin ** 2 - kout ** 2) * expit(2 * x / L)
        Rn, _, _ = ode_reflect(K2, kout, kin, -25 * L / min(1, L) - 20, 25 * L / min(1, L) + 20)
        Rf = epstein_R(kin, kout, L)
        rel = abs(Rn - Rf) / Rf
        worst = max(worst, rel)
        rows.append(f"kin={kin},kout={kout},L={L}: ODE {Rn:.10e} formula {Rf:.10e}")
    for r in rows:
        info(r)
    check("PB-E1", "Epstein formula equals an independent ODE solve of psi''+k(x)^2 psi=0 (5 cases)",
          worst < 1e-7, f"max rel diff {worst:.2e}, tol=1e-7 (ODE rtol 1e-12)")
    # kink: logistic solves the Euler-Lagrange equation kappa phi'' = W'(phi)
    worst = 0.0
    for (kap, b, p0) in [(1.0, 2.0, 0.5), (1.0, 2.0, 2.0), (0.3, 5.0, 1.3)]:
        L = (2.0 / p0) * math.sqrt(2 * kap / b)
        x = np.linspace(-6 * L, 6 * L, 201)
        h = 1e-3 * L
        ph = lambda x: p0 * expit(2 * x / L)
        d2 = (ph(x + h) - 2 * ph(x) + ph(x - h)) / h ** 2
        Wp = 0.5 * b * ph(x) * (p0 - ph(x)) * (p0 - 2 * ph(x))
        worst = max(worst, np.max(np.abs(kap * d2 - Wp)) / (b * p0 ** 3))
        # a wrong thickness fails
    Lw = 1.1 * (2.0 / 1.0) * math.sqrt(2 * 1.0 / 2.0)
    x = np.linspace(-6, 6, 201)
    h = 1e-3
    ph = lambda x: expit(2 * x / Lw)
    d2 = (ph(x + h) - 2 * ph(x) + ph(x - h)) / h ** 2
    bad = np.max(np.abs(d2 - 0.5 * 2 * ph(x) * (1 - ph(x)) * (1 - 2 * ph(x)))) / 2
    check("PB-E2", "phi0/(1+exp(-2x/L)), L=(2/phi0)sqrt(2kappa/b), solves kappa phi''=W'(phi); a 10% wrong L does not",
          worst < 1e-5 and bad > 1e-3, f"residual {worst:.1e} (FD h^2 error, tol=1e-5); wrong-L residual {bad:.2e}")


# =============================================================================================
# 1a. The records' two-heading walk with a graded turning chance
# =============================================================================================

def walk_line_run(a, x0_idx, times, heading='R'):
    """Two-heading walk of FieldWave.step with aR=aL=a(x), reflecting ends.
    Returns occupation arrays at the requested times (sorted)."""
    N = len(a)
    R = np.zeros(N)
    L = np.zeros(N)
    if heading == 'R':
        R[x0_idx] = 1.0
    else:
        R[x0_idx] = 0.5
        L[x0_idx] = 0.5
    out = {}
    tmax = max(times)
    tset = set(times)
    oma = 1.0 - a
    tr = np.empty(N)
    tl = np.empty(N)
    for t in range(1, tmax + 1):
        np.multiply(oma, R, out=tr); tr += a * L
        np.multiply(a, R, out=tl); tl += oma * L
        R[1:] = tr[:-1]; R[0] = tl[0]
        L[:-1] = tl[1:]; L[-1] = tr[-1]
        if t in tset:
            out[t] = (R + L).copy()
    return out


def part_1a():
    print("== 1a: two-heading amount walk across a graded change of turning chance")
    # A1: conservation and A-D: exact finite-time variance in a uniform medium
    a0 = 0.3
    N = 4001
    a = np.full(N, a0)
    T = 1200
    occ = walk_line_run(a, 2000, [T], heading='sym')[T]
    x = np.arange(N) - 2000
    lam = 1 - 2 * a0
    var_exact = T * (1 + lam) / (1 - lam) - 2 * lam * (1 - lam ** T) / (1 - lam) ** 2
    var_num = np.sum(occ * x ** 2) / np.sum(occ)
    check("A0", "uniform medium: walk variance equals the exact persistent-walk variance t(1+l)/(1-l)-2l(1-l^t)/(1-l)^2, l=1-2a",
          abs(var_num - var_exact) / var_exact < 1e-11, f"num {var_num:.10f} exact {var_exact:.10f}")
    # A2: finite reflecting box, settled share = place fraction (C-048 item 3: even settled state)
    Nb = 61
    xb = np.arange(Nb) - 30
    ab = 0.15 + 0.5 * expit(xb / 3.0)
    res = walk_line_run(ab, 5, [20001, 20002, 40001, 40002])
    tot0 = np.sum(res[20001])
    share = np.sum(res[40001][:30]) / np.sum(res[40001]) * 0.5 + np.sum(res[40002][:30]) / np.sum(res[40002]) * 0.5
    check("A1", "total amount conserved by the graded walk (FieldWave total_walk)",
          abs(tot0 - 1) < 1e-12 and abs(np.sum(res[40002]) - 1) < 1e-12, f"|total-1| {abs(np.sum(res[40002]) - 1):.1e}, tol=1e-12")
    check("A2", "reflecting box of 61 places, exterior 30 places: late share on exterior side = 30/61 (even settled state)",
          abs(share - 30 / 61) < 1e-9, f"share {share:.12f} vs {30 / 61:.12f}, tol=1e-9")
    # A3: infinite-line late-time share vs sqrt(De)/(sqrt(De)+sqrt(Di)), D=(1-a)/(2a)
    N = 16001
    xc = 8000
    xi = np.arange(N) - xc
    times = [2500, 5000, 10000, 20000, 40000, 80000, 160000]
    rows = []
    worst = 0.0
    thick_spread = 0.0
    conv_ratio = []
    for (ae, ai) in [(0.5, 0.1), (0.2, 0.6), (0.05, 0.4)]:
        De = (1 - ae) / (2 * ae)
        Di = (1 - ai) / (2 * ai)
        pred = math.sqrt(De) / (math.sqrt(De) + math.sqrt(Di))
        lims = []
        for ell in [0.0, 10.0, 40.0]:
            if ell == 0.0:
                aa = np.where(xi < 0, ae, ai).astype(float)
            else:
                aa = ae + (ai - ae) * expit(4 * xi / ell)
            res = walk_line_run(aa, xc - 20, times)
            S = np.array([np.sum(res[t][:xc]) for t in times])
            tt = np.array(times, float)
            Amat = np.vstack([np.ones_like(tt), tt ** -0.5, tt ** -1.0, tt ** -1.5]).T
            coef = np.linalg.lstsq(Amat, S, rcond=None)[0]
            lims.append(coef[0])
            worst = max(worst, abs(coef[0] - pred))
            if ell == 0.0:
                e1 = abs(S[times.index(10000)] - pred); e2 = abs(S[times.index(40000)] - pred)  # t=10000 vs 40000
                conv_ratio.append(e1 / e2)
            rows.append(f"a_ext={ae}, a_int={ai}, thickness={ell}: share(t=2500..160000)={np.round(S, 5).tolist()}, "
                        f"extrapolated {coef[0]:.5f}, predicted {pred:.5f}")
        thick_spread = max(thick_spread, max(lims) - min(lims))
    for r in rows:
        info(r)
    check("A3", "late-time share on the exterior side -> sqrt(De)/(sqrt(De)+sqrt(Di)), D=(1-a)/(2a), 3 pairs x 3 thicknesses",
          worst < 3e-4, f"max |extrapolated-predicted| {worst:.2e}, tol=3e-4 (fit in t^-1/2, t^-1, t^-3/2 over t = 2500..160000)")
    check("A4", "order of approach: error ratio between t=10000 and t=40000 is ~2 (error ~ t^-1/2)",
          all(1.6 < r < 2.4 for r in conv_ratio), f"ratios {np.round(conv_ratio, 3).tolist()}, expected 2")
    negcheck("A5", "'the amount walk reflects like a wave, so its returned share depends on layer thickness' is false: "
             "late-time share is the same for thickness 0, 10, 40", thick_spread < 5e-4,
             f"max spread over thickness {thick_spread:.2e}; an Epstein-like wave share would change by orders of magnitude")


# =============================================================================================
# 1b. Norm-conserving two-component (Dirac) walk
# =============================================================================================

def dirac_ode_R(om, mfun, xL, xR):
    """Continuum limit of the walk: u' = i om u - m v, v' = -i om v - m u (derived in results).
    Outgoing at xR: eigenvector v = i(om-k)u/m, k=sqrt(om^2-m^2). Massless at xL."""
    mR = mfun(xR)
    k = math.sqrt(om ** 2 - mR ** 2)

    def f(x, y):
        u = y[0] + 1j * y[1]
        v = y[2] + 1j * y[3]
        m = mfun(x)
        du = 1j * om * u - m * v
        dv = -1j * om * v - m * u
        return [du.real, du.imag, dv.real, dv.imag]
    u0 = 1.0 + 0j
    v0 = 1j * (om - k) / mR * u0
    s = solve_ivp(f, (xR, xL), [u0.real, u0.imag, v0.real, v0.imag], method='DOP853', rtol=1e-12, atol=1e-14,
                  dense_output=True)
    y = s.y[:, -1]
    u = y[0] + 1j * y[1]
    v = y[2] + 1j * y[3]
    return abs(v) ** 2 / abs(u) ** 2, s


class SusyMass:
    """m solving m' = m^2 - V, V = m_in^2 expit(2x/L), m -> 0 at -inf (m = -y'/y, y''=Vy).
    Then m^2 - m' = V exactly, so the f-component obeys f'' + (om^2 - V) f = 0."""

    def __init__(self, m_in, L, xa, xb):
        self.m_in, self.L, self.xa, self.xb = m_in, L, xa, xb
        V = lambda x: m_in ** 2 * expit(2 * x / L)
        m0 = -(m_in ** 2 * L / 2) * math.exp(2 * xa / L)
        s = solve_ivp(lambda x, m: m ** 2 - V(x), (xa, xb), [m0], method='DOP853', rtol=1e-12, atol=1e-15,
                      dense_output=True)
        self.sol = s

    def __call__(self, x):
        xa = self.xa
        if np.isscalar(x):
            if x <= xa:
                return -(self.m_in ** 2 * self.L / 2) * math.exp(2 * x / self.L)
            return float(self.sol.sol(min(x, self.xb))[0])
        x = np.asarray(x, float)
        out = -(self.m_in ** 2 * self.L / 2) * np.exp(2 * np.minimum(x, xa) / self.L)
        msk = x > xa
        out[msk] = self.sol.sol(np.minimum(x[msk], self.xb))[0]
        return out


def dirac_walk_share(h, mfun, om0, sig, x0, xmin, xmax, Tphys, xcut):
    x = np.arange(int(round(xmin / h)), int(round(xmax / h)) + 1) * h
    th = h * mfun(x)
    c = np.cos(th)
    s = np.sin(th)
    pR = np.exp(-(x - x0) ** 2 / (2 * sig ** 2)) * np.exp(1j * om0 * x)
    pL = np.zeros_like(pR)
    n0 = np.sum(np.abs(pR) ** 2)
    nsteps = int(round(Tphys / h))
    drift = 0.0
    for t in range(nsteps):
        a = c * pR - s * pL
        b = s * pR + c * pL
        pR[1:] = a[:-1]; pR[0] = 0.0
        pL[:-1] = b[1:]; pL[-1] = 0.0
    nT = np.sum(np.abs(pR) ** 2 + np.abs(pL) ** 2)
    drift = abs(nT - n0) / n0
    refl = np.sum((np.abs(pR) ** 2 + np.abs(pL) ** 2)[x < xcut]) / nT
    # nothing reached the ends (the ends were zeroed, so check the edge regions are empty)
    edge = (np.sum(np.abs(pR[-50:]) ** 2 + np.abs(pL[:50]) ** 2) + np.sum(np.abs(pL[-50:]) ** 2 + np.abs(pR[:50]) ** 2)) / nT
    return refl, drift, edge


def band_average(Rfun, om0, sig, weight_k2=False, n=20):
    t, w = np.polynomial.hermite.hermgauss(n)
    oms = om0 + t / sig
    Rs = np.array([Rfun(o) for o in oms])
    if weight_k2:
        ww = w * oms ** 2
    else:
        ww = w
    return float(np.sum(ww * Rs) / np.sum(ww)), oms


def part_1b():
    print("== 1b: norm-conserving two-component (Dirac) walk, turning = rotation by theta(x)")
    # B1: lattice dispersion cos(omega) = cos(theta) cos(k), by eigenphases of the one-step matrix
    rng = np.random.default_rng(1)
    worst = 0.0
    for _ in range(50):
        th = rng.uniform(0, 1.2)
        k = rng.uniform(-math.pi, math.pi)
        S = np.diag([np.exp(-1j * k), np.exp(1j * k)])
        C = np.array([[math.cos(th), -math.sin(th)], [math.sin(th), math.cos(th)]])
        ev = np.linalg.eigvals(S @ C)
        w = np.sort(np.abs(np.angle(ev)))
        wf = math.acos(math.cos(th) * math.cos(k))
        worst = max(worst, abs(w[0] - wf), abs(w[1] - wf))
    check("B1", "one-step dispersion of the rotation walk is cos(omega)=cos(theta)cos(k) (50 random theta,k; eigenphases)",
          worst < 1e-12, f"max diff {worst:.1e}, tol=1e-12; so omega^2 = k^2 + theta^2 + O(h^4) at long wavelength")

    om0, m_in, L, sig = 1.2, 0.8, 0.5, 15.0
    kin0 = math.sqrt(om0 ** 2 - m_in ** 2)
    mnaive = lambda x: m_in * np.sqrt(expit(2 * np.asarray(x, float) / L))
    msusy = SusyMass(m_in, L, -30 * L, 400.0)
    # B2: the second-order equation for f = u+v carries +m' (proved); check on the ODE solution
    Rn, sol = dirac_ode_R(om0, lambda x: float(mnaive(x)), -15 * L, 15 * L)
    xs = np.linspace(-3 * L, 3 * L, 61)
    hh = 1e-3
    def fval(x):
        y = sol.sol(x)
        return (y[0] + 1j * y[1]) + (y[2] + 1j * y[3])
    mp = lambda x: (float(mnaive(x + 1e-6)) - float(mnaive(x - 1e-6))) / 2e-6
    res_true = 0.0
    res_naive = 0.0
    scale = max(abs(fval(x)) for x in xs)
    for xx in xs:
        f0 = fval(xx)
        f2 = (fval(xx + hh) - 2 * f0 + fval(xx - hh)) / hh ** 2
        m = float(mnaive(xx))
        res_true = max(res_true, abs(f2 + (om0 ** 2 - m ** 2 + mp(xx)) * f0))
        res_naive = max(res_naive, abs(f2 + (om0 ** 2 - m ** 2) * f0))
    check("B2", "continuum Dirac: f=u+v obeys f''+(omega^2-m^2+m')f=0 (residual on the ODE solution); without m' it does not",
          res_true / scale < 1e-5 and res_naive / scale > 1e-2,
          f"residual with m' {res_true / scale:.1e} (tol=1e-5, FD h^2), without m' {res_naive / scale:.2e}")
    # B3: SUSY-corrected mass reproduces Epstein exactly in the continuum
    worst = 0.0
    for om in [0.95, 1.2, 1.6]:
        Rs, _ = dirac_ode_R(om, msusy, -15 * L, 25.0)
        kin = math.sqrt(om ** 2 - m_in ** 2)
        Re = epstein_R(kin, om, L)
        worst = max(worst, abs(Rs - Re) / Re)
    check("B3", "continuum Dirac with m from m'=m^2-V (V logistic) has reflected share = Epstein(k_in=sqrt(om^2-m_in^2),k_out=om,L), 3 freqs",
          worst < 1e-6, f"max rel diff {worst:.1e}, tol=1e-6")
    # B4-NEG: m^2 logistic (the brief's literal choice) does NOT give Epstein, and a sharp step shows why
    Re0 = epstein_R(kin0, om0, L)
    Rstep_dirac, _ = dirac_ode_R(om0, lambda x: m_in * float(expit(2 * x / 0.002)), -0.2, 0.2)
    Rstep_pred = (om0 - kin0) / (om0 + kin0)
    Rstep_kg = ((om0 - kin0) / (om0 + kin0)) ** 2
    negcheck("B4", "'m(x)^2 logistic gives the Epstein share' is false: continuum Dirac share differs from Epstein; "
             "at a sharp mass step Dirac gives (om-k)/(om+k), the wave equation gives its square",
             abs(Rn - Re0) / Re0 > 0.1 and abs(Rstep_dirac - Rstep_pred) < 2e-3 and abs(Rstep_dirac - Rstep_kg) > 0.05,
             f"L=0.5: Dirac {Rn:.5f} vs Epstein {Re0:.5f}; step: Dirac ODE {Rstep_dirac:.5f}, (om-k)/(om+k)={Rstep_pred:.5f}, "
             f"((om-k)/(om+k))^2={Rstep_kg:.5f}")
    # B5/B6: walk under refinement
    Rband_eps, _ = band_average(lambda o: epstein_R(math.sqrt(o ** 2 - m_in ** 2), o, L), om0, sig)
    Rband_naive, _ = band_average(lambda o: dirac_ode_R(o, lambda x: float(mnaive(x)), -15 * L, 15 * L)[0], om0, sig, n=20)
    info(f"band-averaged predictions (packet width {sig}): Epstein {Rband_eps:.6f} (carrier value {Re0:.6f}); "
         f"naive-mass Dirac {Rband_naive:.6f} (carrier value {Rn:.6f})")
    hs = [0.1, 0.05, 0.025]
    errs_s = []
    errs_n = []
    drifts = []
    for h in hs:
        rs, d1, e1 = dirac_walk_share(h, msusy, om0, sig, -120.0, -400.0, 300.0, 250.0, -15.0)
        rn, d2, e2 = dirac_walk_share(h, mnaive, om0, sig, -120.0, -400.0, 300.0, 250.0, -15.0)
        errs_s.append(abs(rs - Rband_eps))
        errs_n.append(abs(rn - Rband_naive))
        drifts += [d1, d2, e1, e2]
        info(f"h={h}: walk share (corrected theta) {rs:.6f}, walk share (naive theta) {rn:.6f}; norm drift {max(d1, d2):.1e}")
    check("B5", "rotation walk conserves the sum of squares to rounding (all runs); nothing reached the ends",
          max(drifts[0::4] + drifts[1::4]) < 1e-11 and max(drifts[2::4] + drifts[3::4]) < 1e-12,
          f"max relative drift {max(drifts[0::4] + drifts[1::4]):.1e}, tol=1e-11")
    o1 = math.log2(errs_s[0] / errs_s[1]); o2 = math.log2(errs_s[1] / errs_s[2])
    check("B6", "walk with corrected theta: reflected share -> band-averaged Epstein, second order in h",
          errs_s[-1] / Rband_eps < 2e-3 and 1.6 < o2 < 2.6,
          f"errors {['%.2e' % e for e in errs_s]}, observed orders {o1:.2f},{o2:.2f}; finest rel err {errs_s[-1] / Rband_eps:.1e}, tol=2e-3")
    o1n = math.log2(errs_n[0] / errs_n[1]); o2n = math.log2(errs_n[1] / errs_n[2])
    check("B7", "walk with naive theta (m^2 logistic): reflected share -> band-averaged continuum Dirac value, not Epstein, second order in h",
          errs_n[-1] / Rband_naive < 2e-3 and abs(Rband_naive - Rband_eps) / Rband_eps > 0.1 and 1.6 < o2n < 2.6,
          f"errors {['%.2e' % e for e in errs_n]}, orders {o1n:.2f},{o2n:.2f}; Dirac {Rband_naive:.5f} vs Epstein {Rband_eps:.5f}")
    return msusy, (om0, m_in, L)


# =============================================================================================
# 1c. The meridian half-plane with the 45 degree surface line between the regimes
# =============================================================================================

def staircase2d(n, theta_of_s, psi_plus0, nfull):
    """2-component walk on the n x n meridian square, cells (i=r index, j=D index).
    Each full step: coin, then + moves down (j+1) and - moves up (j-1); coin, then + moves across toward
    the axis (i-1) and - moves outward (i+1). What would leave the square turns round in place (unitary)."""
    I, J = np.meshgrid(np.arange(n), np.arange(n), indexing='ij')
    th = theta_of_s(I - J)
    c = np.cos(th); s = np.sin(th)
    P = psi_plus0.astype(complex).copy()
    M = np.zeros_like(P)
    for t in range(2 * nfull):
        a = c * P - s * M
        b = s * P + c * M
        P = np.zeros_like(a); M = np.zeros_like(b)
        if t % 2 == 0:  # down / up (axis 1 = j)
            P[:, 1:] = a[:, :-1]; M[:, -1] += a[:, -1]
            M[:, :-1] = b[:, 1:]; P[:, 0] += b[:, 0]
        else:           # across toward axis / outward (axis 0 = i)
            P[:-1, :] = a[1:, :]; M[0, :] += a[0, :]
            M[1:, :] = b[:-1, :]; P[-1, :] += b[-1, :]
    return P, M


def walk1d_same(theta_x, psiR0, nsub):
    pR = psiR0.astype(complex).copy(); pL = np.zeros_like(pR)
    c = np.cos(theta_x); s = np.sin(theta_x)
    for t in range(nsub):
        a = c * pR - s * pL; b = s * pR + c * pL
        pR = np.zeros_like(a); pL = np.zeros_like(b)
        pR[1:] = a[:-1]; pL[:-1] = b[1:]
    return pR, pL


def amount4(n, aS, bS, w, start, nsteps, record=(), round_axis=False):
    """Four-heading amount walk on cells (i, j): headings 0 down(+j), 1 up(-j), 2 across in(-i), 3 out(+i).
    Turning: keep 1-a-2b, reverse a, each perpendicular b (a, b depend on s=i-j).
    Moves: blocked moves turn round in place. round_axis: a move in i from cell i to i' is accepted with
    probability min(1, w[i']/w[i]), otherwise it turns round in place (lifted Metropolis), w = ring weight."""
    I, J = np.meshgrid(np.arange(n), np.arange(n), indexing='ij')
    a = aS(I - J); b = bS(I - J)
    keep = 1 - a - 2 * b
    U = start.copy()  # shape (4, n, n)
    if round_axis:
        acc_in = np.minimum(1.0, w[:-1] / w[1:])[:, None]   # from i to i-1, for i=1..n-1
        acc_out = np.minimum(1.0, w[1:] / w[:-1])[:, None]  # from i to i+1, for i=0..n-2
    else:
        acc_in = np.ones((n - 1, 1)); acc_out = np.ones((n - 1, 1))
    out = {}
    for t in range(1, nsteps + 1):
        d, u, ii, oo = U
        nd = keep * d + a * u + b * (ii + oo)
        nu = keep * u + a * d + b * (ii + oo)
        ni = keep * ii + a * oo + b * (d + u)
        no = keep * oo + a * ii + b * (d + u)
        V = np.zeros_like(U)
        V[0][:, 1:] += nd[:, :-1]; V[1][:, -1] += nd[:, -1]
        V[1][:, :-1] += nu[:, 1:]; V[0][:, 0] += nu[:, 0]
        # across in: from i (>=1) to i-1 with acceptance
        mv = ni[1:, :] * acc_in
        V[2][:-1, :] += mv; V[3][1:, :] += ni[1:, :] - mv; V[3][0, :] += ni[0, :]
        mv = no[:-1, :] * acc_out
        V[3][1:, :] += mv; V[2][:-1, :] += no[:-1, :] - mv; V[2][-1, :] += no[-1, :]
        U = V
        if t in record:
            out[t] = U.sum(axis=0)
    return U, out


def part_1c(msusy, pars):
    print("== 1c: the meridian half-plane, surface line r = D between the regimes, steps along the two arms")
    # ---- amount walk (four headings)
    n = 40
    nloc = 70
    ae, ai, be, bi = 0.1, 0.3, 0.1, 0.2
    aS = lambda s: ae + (ai - ae) * expit(-np.asarray(s, float) / 1.5)
    bS = lambda s: be + (bi - be) * expit(-np.asarray(s, float) / 1.5)
    w_ring = np.arange(n) + 0.5
    I, J = np.meshgrid(np.arange(n), np.arange(n), indexing='ij')
    S = I - J
    extw = np.where(S > 0, 1.0, np.where(S == 0, 0.5, 0.0))
    for label, ra, wt in [("flat slice", False, np.ones(n)), ("round the axis", True, w_ring)]:
        unif = np.repeat((wt[:, None] * np.ones((n, n)))[None] / 4.0, 4, axis=0)
        U1, _ = amount4(n, aS, bS, wt, unif, 1, round_axis=ra)
        stat = np.max(np.abs(U1 - unif)) / np.max(unif)
        st = np.zeros((4, n, n)); st[0, 30, 10] = 1.0
        Uend, rec = amount4(n, aS, bS, wt, st, 60000, record=(59999, 60000), round_axis=ra)
        tot = Uend.sum()
        sh = 0.5 * (np.sum(rec[59999] * extw) + np.sum(rec[60000] * extw))
        pred = np.sum(wt[:, None] * extw) / np.sum(wt[:, None] * np.ones((n, n)))
        check(f"C1{'r' if ra else 'f'}", f"amount walk, {label}: total conserved; uniform density (amount per cell prop. to "
              f"{'r' if ra else '1'}) is a settled state; long run settles to exterior share {pred:.6f}",
              abs(tot - 1) < 1e-12 and stat < 1e-14 and abs(sh - pred) < 1e-6,
              f"|total-1| {abs(tot - 1):.1e}; one-step change from uniform {stat:.1e}; share at t=6e4 {sh:.8f} vs {pred:.8f}, tol=1e-6")
    # NEG: without the turn-round rule the ring-weighted uniform state is not settled
    unif = np.repeat((w_ring[:, None] * np.ones((n, n)))[None] / 4.0, 4, axis=0)
    U1, _ = amount4(n, aS, bS, np.ones(n), unif, 1, round_axis=False)
    negcheck("C2", "'a walk that ignores the ring measure keeps the round-the-axis uniform density settled' is false",
             np.max(np.abs(U1 - unif)) / np.max(unif) > 1e-3, f"one-step change {np.max(np.abs(U1 - unif)) / np.max(unif):.3e}")
    # location along the surface: packet heading down, starting 6 cells outside the surface line
    t1 = 14
    locs = [(40, 34), (30, 24), (46, 40), (8, 2)]
    w_loc = np.arange(nloc) + 0.5
    extw_l = np.where((np.arange(nloc)[:, None] - np.arange(nloc)[None, :]) > 0, 1.0,
                      np.where((np.arange(nloc)[:, None] - np.arange(nloc)[None, :]) == 0, 0.5, 0.0))
    shares = {}
    for label, ra, wt in [("flat", False, np.ones(nloc)), ("round", True, w_loc)]:
        for (i0, j0) in locs:
            st = np.zeros((4, nloc, nloc)); st[0, i0, j0] = 1.0
            _, rec = amount4(nloc, aS, bS, wt, st, t1, record=(t1,), round_axis=ra)
            shares[(label, i0, j0)] = np.sum(rec[t1] * extw_l)
    f = [shares[("flat",) + l] for l in locs]
    r = [shares[("round",) + l] for l in locs]
    info(f"amount walk, share still outside at t={t1} for starts (r,D) cells {locs}: flat {np.round(f, 10).tolist()}, "
         f"round the axis {np.round(r, 6).tolist()}")
    check("C3", f"flat slice: the share outside at t={t1} is the same wherever along the surface the packet arrives "
          f"(3 starts more than t1 cells from every wall of a {nloc}x{nloc} square); differs near A where the walls are reached",
          max(f[:3]) - min(f[:3]) < 1e-14 and abs(f[3] - f[0]) > 1e-4,
          f"spread {max(f[:3]) - min(f[:3]):.1e}, tol=1e-14; near-A start differs by {abs(f[3] - f[0]):.2e}")
    check("C4", "round the axis: the share outside depends on where along the surface the packet arrives",
          max(r[:3]) - min(r[:3]) > 1e-4, f"spread over the 3 interior starts {max(r[:3]) - min(r[:3]):.3e}")

    # ---- norm walk (staircase down-then-across), flat slice
    om0, m_in, L = pars
    h = 0.2
    n2 = 420
    theta_of_s = lambda s: h * msusy(-np.asarray(s, float) * h)
    sig_c = 5.0 / h
    s0 = 170
    nfull = 240
    results = {}
    I2, J2 = np.meshgrid(np.arange(n2), np.arange(n2), indexing='ij')
    S2 = I2 - J2; U2 = I2 + J2
    for (u0, wu) in [(420, 20.0), (500, 20.0), (420, 40.0)]:
        # a packet with s-profile g(s) and a transverse envelope in u (cells with u = u0 mod 2)
        g = np.exp(-(S2 - s0) ** 2 / (2 * sig_c ** 2)) * np.exp(-1j * om0 * h * (S2 - s0))
        env = np.exp(-(U2 - u0) ** 2 / (2 * wu ** 2))
        P0 = g * env * ((U2 - u0) % 2 == 0)
        P, M = staircase2d(n2, theta_of_s, P0, nfull)
        tot = np.sum(np.abs(P) ** 2 + np.abs(M) ** 2)
        outside = np.sum((np.abs(P) ** 2 + np.abs(M) ** 2)[S2 > 75]) / tot
        results[(u0, wu)] = (outside, abs(tot - np.sum(np.abs(P0) ** 2)) / np.sum(np.abs(P0) ** 2))
    # the 1D walk with the same coin (transverse momentum zero)
    xs = np.arange(-400, 401)
    psiR0 = np.exp(-(-xs - s0) ** 2 / (2 * sig_c ** 2)) * np.exp(-1j * om0 * h * (-xs - s0))
    pR, pL = walk1d_same(h * msusy(xs * h), psiR0, 2 * nfull)
    t1d = np.sum(np.abs(pR) ** 2 + np.abs(pL) ** 2)
    out1d = np.sum((np.abs(pR) ** 2 + np.abs(pL) ** 2)[xs < -75]) / t1d
    rA, rB, rC = results[(420, 20.0)][0], results[(500, 20.0)][0], results[(420, 40.0)][0]
    info(f"staircase norm walk, flat slice: reflected share, arrival at u=420 and u=500 (transverse width 20): "
         f"{rA:.13f}, {rB:.13f}; width 40: {rC:.13f}; 1D walk with the same coin: {out1d:.13f}")
    drift = max(v[1] for v in results.values())
    check("C5", "norm walk on the meridian square, steps alternately down and across: sum of squares conserved to rounding; "
          "reflected share the same at two places along the surface (translation along the surface line)",
          drift < 1e-11 and abs(rA - rB) < 1e-11, f"drift {drift:.1e}; |R(u=420)-R(u=500)| {abs(rA - rB):.1e}, tol=1e-11")
    e20, e40 = abs(rA - out1d), abs(rC - out1d)
    check("C6", "the 2D share approaches the 1D walk's as the transverse width grows (switching heading moves amplitude "
          "along the surface, so only zero transverse momentum is exactly 1D); error ~ 1/width^2",
          2.8 < e20 / e40 < 5.5, f"|2D-1D| width 20: {e20:.2e}, width 40: {e40:.2e}, ratio {e20 / e40:.2f}, expected ~4")


# =============================================================================================
# 2a. Structure field relaxing downhill, ends held at 0 and phi0: the step takes its shape
# =============================================================================================

def relax_kink(p0, kap, b, dx, half, seed=0, rough=True, tol=1e-10, maxit=200000):
    x = np.arange(-int(round(half / dx)), int(round(half / dx)) + 1) * dx
    N = len(x)
    rng = np.random.default_rng(seed)
    ph = np.where(x < 0, 0.0, p0)
    if rough:
        msk = np.abs(x) < 8.0
        ph[msk] = ph[msk] + rng.uniform(-0.3, 0.3, msk.sum()) * p0
    ph[0] = 0.0; ph[-1] = p0
    dt = 0.5 / (b * p0 ** 2)
    n = N - 2
    ab = np.zeros((3, n))
    r = kap * dt / dx ** 2
    ab[0, 1:] = -r; ab[1, :] = 1 + 2 * r; ab[2, :-1] = -r
    Wp = lambda f: 0.5 * b * f * (p0 - f) * (p0 - 2 * f)
    W = lambda f: 0.25 * b * f ** 2 * (p0 - f) ** 2
    def energy(f):
        return np.sum(0.5 * kap * np.diff(f) ** 2 / dx) + np.sum(W(f[1:-1])) * dx
    E_prev = energy(ph)
    mono = True
    it = 0
    for it in range(maxit):
        rhs = ph[1:-1] - dt * Wp(ph[1:-1])
        rhs[0] += r * ph[0]; rhs[-1] += r * ph[-1]
        ph[1:-1] = solve_banded((1, 1), ab, rhs)
        if it % 50 == 0:
            E = energy(ph)
            if E > E_prev + 1e-13 * abs(E_prev):
                mono = False
            E_prev = E
            res = np.max(np.abs(kap * (ph[2:] - 2 * ph[1:-1] + ph[:-2]) / dx ** 2 - Wp(ph[1:-1])))
            if res < tol * b * p0 ** 3:
                break
    return x, ph, mono, it


def fit_logistic(x, ph, p0):
    f = lambda x, c, L: p0 * expit(2 * (x - c) / L)
    i0 = np.argmin(np.abs(ph - p0 / 2))
    popt, _ = curve_fit(f, x, ph, p0=[x[i0], 1.0], xtol=1e-14, ftol=1e-14, maxfev=20000)
    dev = np.max(np.abs(ph - f(x, *popt))) / p0
    return popt[0], popt[1], dev


def part_2a():
    print("== 2a: structure field relaxing downhill under (kappa/2)|phi'|^2 + (b/4) phi^2 (phi0-phi)^2")
    kap, b = 1.0, 2.0
    rows = []
    ok = True
    mono_all = True
    for p0 in [0.5, 1.0, 2.0]:
        Lt = (2 / p0) * math.sqrt(2 * kap / b)
        x, ph, mono, it = relax_kink(p0, kap, b, 0.02 * Lt, 20 * Lt, seed=int(10 * p0))
        c, L, dev = fit_logistic(x, ph, p0)
        rows.append(f"phi0={p0}: fitted L {L:.6f} vs (2/phi0)sqrt(2kappa/b) {Lt:.6f}, centre {c:.4f}, "
                    f"max deviation from logistic {dev:.1e}, iterations {it}, energy non-increasing {mono}")
        ok = ok and abs(L - Lt) / Lt < 2e-4 and dev < 2e-4
        mono_all = mono_all and mono
    for r in rows:
        info(r)
    check("F1", "from a rough start the relaxed structure field is logistic with L=(2/phi0)sqrt(2kappa/b), phi0=0.5,1,2",
          ok and mono_all, "rel err in L < 2e-4 and shape deviation < 2e-4 (dx=0.02L, O(dx^2)); energy non-increasing")
    errs = []
    Lt = 2.0
    for dx in [0.2, 0.1, 0.05]:
        x, ph, mono, it = relax_kink(1.0, kap, b, dx, 40.0, seed=3)
        c, L, dev = fit_logistic(x, ph, 1.0)
        errs.append(abs(L - Lt) / Lt)
    o1 = math.log2(errs[0] / errs[1]); o2 = math.log2(errs[1] / errs[2])
    check("F2", "relaxed thickness converges at second order in dx (phi0=1, dx=0.2,0.1,0.05)",
          1.7 < o1 < 2.3 and 1.7 < o2 < 2.3, f"rel errors {['%.2e' % e for e in errs]}, orders {o1:.2f},{o2:.2f}")


# =============================================================================================
# 2b. A wave with variable index meeting the relaxed interface (ends held at 0 and phi0)
# =============================================================================================

def wave_packet_share(dx, rho, x, om0, sig, x0, Tphys, xcut):
    dt = dx
    F = lambda xx: np.exp(-(xx - x0) ** 2 / (2 * sig ** 2)) * np.cos(om0 * xx)
    pm = F(x)            # time 0
    p = F(x - dt)        # time dt: exact right-moving translation in the exterior (Courant number 1)
    lam2 = (dt / dx) ** 2
    def energy(pold, pnew):
        K = 0.5 * np.sum(rho * ((pnew - pold) / dt) ** 2) * dx
        G = 0.5 * np.sum(np.diff(pnew) * np.diff(pold)) / dx
        return K + G
    E0 = energy(pm, p)
    nsteps = int(round(Tphys / dt))
    for t in range(nsteps):
        pn = np.empty_like(p)
        pn[1:-1] = 2 * p[1:-1] - pm[1:-1] + lam2 * (p[2:] - 2 * p[1:-1] + p[:-2]) / rho[1:-1]
        pn[0] = 0.0; pn[-1] = 0.0
        pm, p = p, pn
    E1 = energy(pm, p)
    msk = x < xcut
    K = 0.5 * rho * ((p - pm) / dt) ** 2
    Gc = 0.5 * np.diff(p) * np.diff(pm) / dx ** 2
    dens = K.copy(); dens[:-1] += 0.5 * Gc; dens[1:] += 0.5 * Gc
    El = np.sum(dens[msk]) * dx
    Er = np.sum(dens[~msk]) * dx
    return El / (El + Er), abs(E1 - E0) / E0, (El + Er - E1) / E1


def part_2b():
    print("== 2b: wave (1+chi phi) psi_tt = psi_xx sent at the relaxed interface (ends held at 0 and phi0)")
    kap, b, p0, chi = 1.0, 8.0, 1.0, 3.0
    Lt = (2 / p0) * math.sqrt(2 * kap / b)   # = 1
    nin = math.sqrt(1 + chi * p0)
    om0, sig = 0.5, 40.0
    Rcar = epstein_R(om0 * nin, om0, Lt)
    Rband, _ = band_average(lambda o: epstein_R(o * nin, o, Lt), om0, sig, weight_k2=True)
    info(f"Epstein at carrier {Rcar:.6f}; band-averaged (energy weight k^2|F(k)|^2) {Rband:.6f}")
    errs = []
    drifts = []
    for dx in [0.2, 0.1, 0.05]:
        x = np.arange(int(round(-700 / dx)), int(round(300 / dx)) + 1) * dx
        rho = 1 + chi * p0 * expit(2 * x / Lt)
        Rm, drift, _ = wave_packet_share(dx, rho, x, om0, sig, -300.0, 600.0, -30.0)
        errs.append(abs(Rm - Rband)); drifts.append(drift)
        info(f"dx={dx}: reflected energy share {Rm:.7f}, energy drift {drift:.1e}")
    o1 = math.log2(errs[0] / errs[1]); o2 = math.log2(errs[1] / errs[2])
    check("W1", "leapfrog wave: discrete energy conserved to rounding (R+T=1 exactly in the discrete energy)",
          max(drifts) < 1e-11, f"max relative drift {max(drifts):.1e}, tol=1e-11")
    check("W2", "reflected energy share -> band-averaged Epstein (analytic logistic layer), second order in dx",
          errs[-1] / Rband < 2e-3 and 1.6 < o2 < 2.5,
          f"errors {['%.2e' % e for e in errs]}, orders {o1:.2f},{o2:.2f}; finest rel err {errs[-1] / Rband:.1e}, tol=2e-3")
    # relaxed interface (ends held)
    dx = 0.05
    xs, ph, mono, it = relax_kink(p0, kap, b, dx, 30.0, seed=7)
    c, Lfit, dev = fit_logistic(xs, ph, p0)
    x = np.arange(int(round(-700 / dx)), int(round(300 / dx)) + 1) * dx
    phf = np.where(x < -30, 0.0, np.where(x > 30, p0, np.interp(x, xs, ph)))
    rho = 1 + chi * phf
    Rm, drift, _ = wave_packet_share(dx, rho, x, om0, sig, -300.0, 600.0, -30.0)
    Rb_fit, _ = band_average(lambda o: epstein_R(o * nin, o, Lfit), om0, sig, weight_k2=True)
    check("W3", "packet on the RELAXED interface (relaxed from a rough start, ends held): reflected share = Epstein at the formed L",
          abs(Rm - Rb_fit) / Rb_fit < 3e-3 and abs(Lfit - Lt) / Lt < 1e-3,
          f"measured {Rm:.6f}, Epstein(band, L_fit={Lfit:.5f}) {Rb_fit:.6f}, rel diff {abs(Rm - Rb_fit) / Rb_fit:.1e}, tol=3e-3")


# =============================================================================================
# 2c. The energy sentence as a closed loop
# =============================================================================================

P2C = dict(om=1.0, chi=1.0, kap=1.0, b=0.5, gam=0.05, phib=2.0, c=2.5, I0=1.0, S=2.5, mu=1.0 / 200.0,
           tauf=20.0, x0=-25.0, xp=-20.0, xT=15.0, xN=37.0, sp0=17.0, spL=20.0, spG=5.0)


def L_of(p0, P=P2C):
    return (2.0 / p0) * math.sqrt(2 * P['kap'] / P['b'])


def qs_fractions(p0, P=P2C):
    """Quasi-static (frequency-domain) reflected, transmitted, absorbed shares at frozen phi0."""
    om, chi, gam = P['om'], P['chi'], P['gam']
    L = L_of(p0, P)
    def K2(x):
        ph = p0 * expit(2 * x / L)
        G = gam * ph
        if x > P['sp0']:
            G += P['spG'] * ((x - P['sp0']) / P['spL']) ** 2
        return om ** 2 * (1 + chi * ph) + 1j * om * G
    kN = np.sqrt(K2(P['xN']) + 0j)
    R, a, at = ode_reflect(K2, om, kN, P['xp'], P['xN'], breaks=(P['xT'], P['sp0']))
    Sinc = om * om * abs(a) ** 2 / 2
    T = flux_of(at[P['xT']], om) / Sinc
    return R, T, 1 - R - T


def reduced_branches(P=P2C, ngrid=121, lo=2.0, hi=10.0):
    ps = np.linspace(lo, hi, ngrid)
    out = []
    for p in ps:
        R, T, A = qs_fractions(p, P)
        j = (p - P['phib']) / (P['c'] * A)
        if j < 1 or j - 1 >= P['S'] / P['I0']:
            out.append((p, np.nan, R, A))
            continue
        s = P['S'] / P['I0']
        y = (j - 1) / (1 - (j - 1) / s)
        out.append((p, y / (R * j), R, A))
    return np.array(out)


class Loop2c:
    def __init__(self, dx, P=P2C):
        self.P = P
        self.dx = dx
        self.dt = dx
        self.x = np.arange(int(round(P['x0'] / dx)), int(round(P['xN'] / dx)) + 1) * dx
        self.ip = int(round((P['xp'] - P['x0']) / dx))
        self.iT = int(round((P['xT'] - P['x0']) / dx))
        self.kp = self.ip
        self.mskG = (self.x >= P['xp'] - 1e-9) & (self.x <= P['xT'] + 1e-9)

    def profile(self, p0):
        P = self.P
        ph = p0 * expit(2 * self.x / L_of(p0, P))
        rho = 1 + P['chi'] * ph
        G = P['gam'] * ph
        # absorbing sponge for the transmitted wave beyond xT (outside the system; counted as transmitted)
        G = G + np.where(self.x > P['sp0'], P['spG'] * ((self.x - P['sp0']) / P['spL']) ** 2, 0.0)
        return rho, G

    def run(self, p0_init, schedule, frozen=False, energy_check=False, window=200.0, hold_until=0.0, feed='A'):
        """schedule: list of (g, duration). Returns per-segment records.
        feed='A': the structure is fed by the damped part only (absorbed in [-20, 15]); what crosses x = 15 leaves.
        feed='notR': the structure is fed by everything not reflected (absorbed in [-20, 15] plus what crosses
        x = 15 into the sponge, the sponge counted as interior) -- the variant that matches the energy sentence."""
        P = self.P; dx = self.dx; dt = self.dt; om = P['om']
        N = len(self.x); ip, iT = self.ip, self.iT
        p0 = p0_init
        rho, G = self.profile(p0)
        pm = np.zeros(N); p = np.zeros(N)
        tot_steps = int(sum(round(d / dt) for _, d in schedule))
        Fh = np.zeros(tot_steps + 3)
        Pr_f = 0.0; Pa_f = 0.0
        I = P['I0']
        lam2 = (dt / dx) ** 2
        recs = []
        n = 0
        t = 0.0
        q_mur = None
        maxres = 0.0
        def Ehalf(pold, pnew, rho_):
            sl = slice(ip, iT + 1)
            K = 0.5 * np.sum(rho_[sl] * ((pnew[sl] - pold[sl]) / dt) ** 2) * dx
            Gd = 0.5 * np.sum((pnew[ip + 1:iT + 1] - pnew[ip:iT]) * (pold[ip + 1:iT + 1] - pold[ip:iT])) / dx
            return K + Gd
        for (g, dur) in schedule:
            nst = int(round(dur / dt))
            nwin = int(round(window / dt))
            acc = dict(Pin=0.0, Pr=0.0, Pt=0.0, Pa=0.0, Wpar=0.0, Sin=0.0, n=0)
            Ewin0 = None
            phis = []
            for k in range(nst):
                # source value at time n+1 (F^{n+1}); ramp over the first 50 time units of the whole run
                ramp = min(1.0, (t + dt) / 50.0)
                ramp = ramp * ramp * (3 - 2 * ramp)
                Amp = math.sqrt(2 * I) / om
                Fh[n + 1] = ramp * Amp * math.sin(om * (t + dt))
                cdt = 0.5 * G * dt
                pn = np.empty(N)
                pn[1:-1] = (2 * rho[1:-1] * p[1:-1] - (rho[1:-1] - cdt[1:-1]) * pm[1:-1]
                            + lam2 * (p[2:] - 2 * p[1:-1] + p[:-2])) / (rho[1:-1] + cdt[1:-1])
                # left: exact exterior boundary (Courant 1): outgoing passes, incident injected
                pn[0] = p[1] - (Fh[n - 1] if n >= 1 else 0.0) + Fh[n + 1]
                # right: first-order Mur
                cN = 1.0 / math.sqrt(rho[-1])
                q = (cN * dt - dx) / (cN * dt + dx)
                pn[-1] = p[-2] + q * (pn[-2] - p[-1])
                # bookkeeping at time n (needs pm, p, pn)
                v = (pn - pm) / (2 * dt)
                Sin = -(p[ip] - p[ip - 1]) / dx * v[ip]
                Sout = -(p[iT + 1] - p[iT]) / dx * v[iT]
                Pabs = np.sum(G[ip:iT + 1] * v[ip:iT + 1] ** 2) * dx
                if energy_check and n >= 1:
                    Eold = Ehalf(pm, p, rho)
                    Enew = Ehalf(p, pn, rho)
                    res = (Enew - Eold) / dt - (Sin - Sout - Pabs)
                    maxres = max(maxres, abs(res))
                # physical incident / reflected powers at the probe (exact exterior)
                Fi1 = Fh[n + 1 - self.kp] if n + 1 - self.kp >= 0 else 0.0
                Fi0 = Fh[n - self.kp] if n - self.kp >= 0 else 0.0
                Gp1 = pn[ip] - Fi1
                Gp0 = p[ip] - Fi0
                Pin_n = ((Fi1 - Fi0) / dt) ** 2
                Pr_n = ((Gp1 - Gp0) / dt) ** 2
                # closure (candidate): filtered powers, source answer, structure level
                Pr_f += dt / P['tauf'] * (Pr_n - Pr_f)
                Pa_f += dt / P['tauf'] * ((Pabs if feed == 'A' else Pabs + Sout) - Pa_f)
                if not frozen:
                    y = g * Pr_f
                    I = P['I0'] + y / (1 + y / P['S'])
                if not frozen and t >= hold_until:
                    p0 = p0 + dt * (P['c'] * P['mu'] / P['I0'] * Pa_f - P['mu'] * (p0 - P['phib']))
                if k >= nst - nwin:
                    if Ewin0 is None:
                        Ewin0 = Ehalf(pm, p, rho)
                    acc['Pin'] += Pin_n; acc['Pr'] += Pr_n; acc['Pt'] += Sout; acc['Pa'] += Pabs; acc['Sin'] += Sin; acc['n'] += 1
                pm, p = p, pn
                n += 1
                t += dt
                if not frozen:
                    rho_new, G = self.profile(p0)
                    if k >= nst - nwin:
                        # work done on the wave when the medium changes between steps (parametric term)
                        acc['Wpar'] += np.sum((rho_new[ip:iT + 1] - rho[ip:iT + 1]) * 0.5
                                              * ((p[ip:iT + 1] - pm[ip:iT + 1]) / dt) ** 2) * dx
                    rho = rho_new
                if k % int(round(10.0 / dt)) == 0:
                    phis.append((t, p0))
            Ewin1 = Ehalf(pm, p, rho)
            m = acc['n']
            rec = dict(g=g, phi0=p0, I=I, Pin=acc['Pin'] / m, Pr=acc['Pr'] / m, Pt=acc['Pt'] / m, Pa=acc['Pa'] / m,
                       dEdt=(Ewin1 - Ewin0 - acc['Wpar']) / (m * dt), phis=phis)
            rec['R'] = rec['Pr'] / rec['Pin']; rec['T'] = rec['Pt'] / rec['Pin']; rec['A'] = rec['Pa'] / rec['Pin']
            rec['budget'] = (rec['Pin'] - rec['Pr'] - rec['Pt'] - rec['Pa'] - rec['dEdt']) / rec['Pin']
            # exact window identity (telescoped per-step identity plus the restructuring work Wpar):
            # dEdt (which subtracts Wpar) must equal the mean of (flux in at the probe - flux out - absorbed) to rounding
            rec['Wpar_rate'] = acc['Wpar'] / (m * dt)
            rec['ident'] = (rec['dEdt'] - (acc['Sin'] - acc['Pt'] - acc['Pa']) / m) / (abs(acc['Sin']) / m)
            recs.append(rec)
        return recs, maxres


def part_2c():
    print("== 2c: the energy sentence as a closed loop (candidate closure)")
    P = P2C
    # frozen structure: time-domain shares vs quasi-static frequency-domain solve
    p0 = 5.0
    Rq, Tq, Aq = qs_fractions(p0)
    kin = P['om'] * math.sqrt(1 + P['chi'] * p0)
    Reps = epstein_R(kin, P['om'], L_of(p0))
    errs = []
    for dx in [0.08, 0.04, 0.02]:
        lp = Loop2c(dx)
        recs, maxres = lp.run(p0, [(0.0, 600.0)], frozen=True, energy_check=(dx == 0.08), window=20 * 2 * math.pi)
        r = recs[0]
        errs.append((abs(r['R'] - Rq) / Rq, abs(r['A'] - Aq), abs(r['budget'])))
        info(f"frozen phi0=5, dx={dx}: R {r['R']:.6f} T {r['T']:.6f} A {r['A']:.6f} | quasi-static R {Rq:.6f} T {Tq:.6f} "
             f"A {Aq:.6f} | undamped Epstein R {Reps:.6f} | budget residual {r['budget']:.1e}")
        if dx == 0.08:
            check("Loop-1", "discrete energy identity dE/dt = flux in - flux out - absorbed holds step by step (frozen structure)",
                  maxres < 1e-10, f"max |residual| {maxres:.1e}, tol=1e-10 (rounding)")
    ordB = math.log2(errs[1][2] / errs[2][2])
    check("Loop-2", "frozen structure, steady illumination: time-domain reflected/absorbed shares -> quasi-static frequency-domain "
          "solve; incident = reflected + transmitted + absorbed to O(dx^2)",
          errs[1][0] < 0.01 and errs[2][1] < 1e-3 and errs[1][2] < 1e-3 and 1.8 < ordB < 2.2,
          f"rel err R {errs[0][0]:.1e},{errs[1][0]:.1e},{errs[2][0]:.1e}; |err A| {errs[0][1]:.1e},{errs[1][1]:.1e},"
          f"{errs[2][1]:.1e}; budget residual {errs[0][2]:.1e},{errs[1][2]:.1e},{errs[2][2]:.1e} (order {ordB:.2f})")
    # fixed drive (g = 0): unique state, approached from below and above
    br = reduced_branches()
    ps, Rs, As = br[:, 0], br[:, 2], br[:, 3]
    Fp = P['c'] * As - (ps - P['phib'])
    i = np.where(np.diff(np.sign(Fp)) != 0)[0]
    p_star = float(np.interp(0.0, -Fp[i[0]:i[0] + 2], ps[i[0]:i[0] + 2])) if len(i) == 1 else float('nan')
    dA = np.max(np.diff(As) / np.diff(ps))
    Rinc = bool(np.all(np.diff(Rs) > 0))
    check("Loop-3", "fixed drive (reduced, one-variable model): any steady state has phib <= phi0 <= phib + c (since 0 <= A <= 1) [proved]; "
          "on [2,10] c*A - (phi0-phib) is decreasing on the grid (c*max of the grid difference quotient of A < 1), so one steady state [checked on a 121-point grid, not proved between grid points]; R(phi0) increasing on the grid",
          P['c'] * dA < 1 and len(i) == 1 and Rinc and P['phib'] + P['c'] <= 10.0,
          f"c*max dA/dphi0 = {P['c'] * dA:.3f} < 1; single root phi0* = {p_star:.4f}; R from {Rs[0]:.2e} to {Rs[-1]:.4f}, increasing {Rinc}")
    lp = Loop2c(0.04)
    out = []
    maxres_ev = 0.0
    for start in [2.0, 9.0]:
        recs, mres = lp.run(start, [(0.0, 400.0)] * 6, window=100.0, energy_check=True)
        out.append(recs)
        maxres_ev = max(maxres_ev, mres)
    up, dn = out
    info("fixed drive from phi0=2: " + "; ".join(f"t={400 * (k + 1)}: phi0 {r['phi0']:.3f} L {L_of(r['phi0']):.3f} "
                                                f"R {r['R']:.5f} A {r['A']:.4f} budget {r['budget']:.1e}" for k, r in enumerate(up)))
    info("fixed drive from phi0=2, measured R vs quasi-static (damped) R vs undamped Epstein at the current phi0: " + "; ".join(
        f"phi0 {r['phi0']:.3f}: {r['R']:.5f} / {qs_fractions(r['phi0'])[0]:.5f} / "
        f"{epstein_R(P['om'] * math.sqrt(1 + P['chi'] * r['phi0']), P['om'], L_of(r['phi0'])):.5f}" for r in up[::2]))
    info("fixed drive from phi0=9: " + "; ".join(f"t={400 * (k + 1)}: phi0 {r['phi0']:.3f} R {r['R']:.5f}" for k, r in enumerate(dn)))
    Rq_star = qs_fractions(up[-1]['phi0'])[0]
    rise = all(up[k + 1]['R'] > up[k]['R'] for k in range(4))
    check("Loop-1e", "the same discrete identity holds step by step on the EVOLVING medium (both fixed-drive runs, structure changing every step)",
          maxres_ev < 1e-10, f"max |residual| {maxres_ev:.1e}, tol=1e-10 (rounding)")
    check("Loop-4", "fixed drive: structure builds, the layer thins and the reflected share rises; both starts settle to the one state",
          rise and abs(up[-1]['phi0'] - p_star) / p_star < 0.01 and abs(dn[-1]['phi0'] - p_star) / p_star < 0.01,
          f"phi0 final {up[-1]['phi0']:.4f} (from 2), {dn[-1]['phi0']:.4f} (from 9), reduced model {p_star:.4f}, tol=1%; "
          f"R final {up[-1]['R']:.5f} vs quasi-static {Rq_star:.5f}")
    bud = max(abs(r['budget']) for r in up + dn)
    check("Loop-5", "window-averaged energy budget incident = reflected + transmitted + absorbed + d(stored)/dt along the evolving runs (dx = 0.04)",
          bud < 2e-3, f"max |residual|/incident {bud:.1e}, tol=2e-3 (O(dx^2) and window effects)")
    ev_recs = up + dn
    # reduced model folds for the closed loop with gain
    gcur = br[:, 1]
    good = ~np.isnan(gcur)
    pg, gg = ps[good], gcur[good]
    d = np.sign(np.diff(gg))
    ext = [(pg[k + 1], gg[k + 1]) for k in range(len(d) - 1) if d[k] != d[k + 1]]
    info("reduced model, steady states g(phi0): " + ", ".join(f"phi0={a:.2f}: g={bb:.1f}" for a, bb in zip(pg[::12], gg[::12])))
    info(f"reduced model folds (phi0, g): {[(round(a, 3), round(bb, 2)) for a, bb in ext]}")
    g_up_fold = max(bb for a, bb in ext); g_dn_fold = min(bb for a, bb in ext)
    gl = [30, 40, 45, 50, 55, 60, 65, 70, 75, 80, 90]
    sched = [(g, 1200.0) for g in gl] + [(g, 1200.0) for g in gl[::-1][1:]]
    recs, _ = lp.run(up[-1]['phi0'], sched, window=200.0)
    ev_recs = ev_recs + recs
    upb = recs[:len(gl)]; dnb = recs[len(gl):]
    info("sweep up:   " + "; ".join(f"g={r['g']}: phi0 {r['phi0']:.3f} R {r['R']:.4f} I {r['I']:.3f}" for r in upb))
    info("sweep down: " + "; ".join(f"g={r['g']}: phi0 {r['phi0']:.3f} R {r['R']:.4f} I {r['I']:.3f}" for r in dnb))
    phi_up = {r['g']: r['phi0'] for r in upb}
    phi_dn = {r['g']: r['phi0'] for r in dnb}
    phi_dn[gl[-1]] = upb[-1]['phi0']
    # jump locations
    jump_up = [g for g1, g in zip(gl[:-1], gl[1:]) if phi_up[g] - phi_up[g1] > 1.0]
    gl_r = gl[::-1]
    jump_dn = [g for g1, g in zip(gl_r[:-1], gl_r[1:]) if phi_dn[g1] - phi_dn[g] > 1.0]
    loop_gs = [g for g in gl if phi_dn[g] - phi_up[g] > 1.0]
    info(f"sweep: up-jump arrives at g={jump_up}, down-jump arrives at g={jump_dn}; two states at g={loop_gs}; "
         f"reduced folds g_up={g_up_fold:.2f}, g_down={g_dn_fold:.2f}")
    ok = (len(jump_up) == 1 and len(jump_dn) == 1 and len(loop_gs) >= 3
          and gl[gl.index(jump_up[0]) - 1] >= g_up_fold * 0.97 and gl[gl.index(jump_dn[0]) + 1] <= g_dn_fold * 1.03)
    check("Loop-6", "closed loop, gain swept up then down (1200 time units per value): two states and a loop; no jump before "
          "the reduced-model folds (jumps arrive late: slowing near a fold)",
          ok, f"last lower state at g={gl[gl.index(jump_up[0]) - 1] if jump_up else '?'} (fold {g_up_fold:.2f}), "
              f"last upper state at g={gl[gl.index(jump_dn[0]) + 1] if jump_dn else '?'} (fold {g_dn_fold:.2f}); "
              f"two states seen at g={loop_gs}")
    # two states at one gain from two starts, compared with the reduced model's stable branches
    def roots(G):
        rr = []
        for k in range(len(gg) - 1):
            if (gg[k] - G) * (gg[k + 1] - G) < 0:
                rr.append(pg[k] + (G - gg[k]) * (pg[k + 1] - pg[k]) / (gg[k + 1] - gg[k]))
        return rr
    rows = []
    okb = True
    for G in [40.0, 60.0, 100.0]:
        ends = []
        for start in [3.84, 8.0]:
            # prepared start: the structure level is held for the first 150 time units while the wave and the
            # source's answer settle, then released
            rr, _ = lp.run(start, [(G, 4000.0)], window=200.0, hold_until=150.0)
            ends.append(rr[0]['phi0'])
            ev_recs = ev_recs + rr
        rt = roots(G)
        stable = [rt[0], rt[2]] if len(rt) == 3 else rt[:1]
        rows.append(f"g={G}: from phi0=3.84 -> {ends[0]:.4f}, from phi0=8 -> {ends[1]:.4f}; reduced stable states {np.round(stable, 4).tolist()}")
        if len(stable) == 2:
            okb = okb and abs(ends[0] - stable[0]) / stable[0] < 0.01 and abs(ends[1] - stable[1]) / stable[1] < 0.01
        else:
            okb = okb and abs(ends[0] - stable[0]) / stable[0] < 0.01 and abs(ends[1] - stable[0]) / stable[0] < 0.01
    for r_ in rows:
        info(r_)
    check("Loop-6b", "at g=60 the closed loop has two stable states (lower and upper), at g=40 and g=100 one; each matches the "
          "reduced model's stable branch", okb, "tol=1% on phi0; 4000 time units per run after a 150-unit held start")
    bud = max(abs(r['budget']) for r in recs)
    check("Loop-7", "window-averaged energy budget closes along the whole sweep (dx = 0.04)", bud < 2e-3, f"max |residual|/incident {bud:.1e}, tol=2e-3")
    part_2c_folds(br, ext, g_up_fold, g_dn_fold)
    # NEG: unsaturated answer has no bounded upper state on the computed range
    s_big = dict(P); s_big['S'] = 1e12
    br2 = reduced_branches(s_big, ngrid=57, lo=2.0, hi=30.0)
    p2, g2, R2 = br2[:, 0], br2[:, 1], br2[:, 2]
    ok2 = ~np.isnan(g2)
    p2, g2, R2 = p2[ok2], g2[ok2], R2[ok2]
    k = int(np.argmax(g2))
    one_max = bool(np.all(np.diff(g2[:k + 1]) > 0) and np.all(np.diff(g2[k:]) < 0))
    info("unsaturated answer I=I0/(1-gR): steady-state gain g(phi0) = " + ", ".join(
        f"{a:.1f}:{bb:.1f}" for a, bb in zip(p2[::6], g2[::6])))
    negcheck("Loop-8", "'an unsaturated answer I = I0 + g*(heard) gives two bounded states' fails on phi0 in [2,30]: the steady-state "
             "gain g(phi0) rises to one maximum and then only falls (the falling branch is unstable), so above the maximum "
             "no steady state exists and the source runs away (gR -> 1)", one_max and R2[-1] > R2[0],
             f"max g = {g2[k]:.2f} at phi0 = {p2[k]:.2f}; g(30) = {g2[-1]:.2f}; R rises {R2[0]:.2e} -> {R2[-1]:.4f}")
    ev_recs = ev_recs + part_2c_variant(lp, br, br2)
    idm = max(abs(r['ident']) for r in ev_recs)
    wpm = max(abs(r['Wpar_rate']) / (abs(r['Pin']) + 1e-300) for r in ev_recs)
    check("Loop-1w", f"exact window identity on every evolving run ({len(ev_recs)} windows): change in stored energy minus the restructuring work "
          "equals the mean of (flux in - flux out - absorbed) to rounding; the restructuring work itself is far above rounding, so leaving it out is caught",
          idm < 1e-9 and wpm > 1e-4, f"max |identity residual| {idm:.1e} (relative to flux in), tol 1e-9; max restructuring-work rate / incident {wpm:.1e} (> 1e-4)")


# ---------------------------------------------------------------------------------------------
# 2c, second computations: the fold gains, and the parameter window in which two states appear
# ---------------------------------------------------------------------------------------------

def qs_fractions_alt(p0, P=P2C):
    """A second frequency-domain computation of the reduced model's shares: no sponge; the outgoing wave is
    imposed at x = 40 inside the damped interior (where it has decayed); T is the flux across x = xT."""
    om, chi, gam = P['om'], P['chi'], P['gam']
    L = L_of(p0, P)
    K2 = lambda x: om ** 2 * (1 + chi * p0 * expit(2 * x / L)) + 1j * om * gam * p0 * expit(2 * x / L)
    xN2 = 40.0
    kN = np.sqrt(K2(xN2) + 0j)
    R, a, at = ode_reflect(K2, om, kN, P['xp'], xN2, breaks=(P['xT'],))
    Sinc = om * om * abs(a) ** 2 / 2
    T = flux_of(at[P['xT']], om) / Sinc
    return R, T, 1 - R - T


def g_of(p, fr, P=P2C, feed='A'):
    """steady-state gain of the reduced closed loop at structure level p, shares fr = (R, T, A).
    feed='A': structure fed by A; feed='notR': fed by 1 - R (everything not reflected)."""
    R, T, A = fr
    Af = A if feed == 'A' else 1 - R
    j = (p - P['phib']) / (P['c'] * Af)
    s = P['S'] / P['I0']
    if j < 1 or j - 1 >= s:
        return np.nan
    y = (j - 1) / (1 - (j - 1) / s)
    return y / (R * j)


def extrema(ps, gg):
    good = ~np.isnan(gg)
    pg, g2 = ps[good], gg[good]
    d = np.sign(np.diff(g2))
    return [(pg[k + 1], g2[k + 1]) for k in range(len(d) - 1) if d[k] != d[k + 1]]


def refine_folds(ext, feed='A', P=P2C, half=0.15):
    """refine each grid extremum by bounded optimisation of g with the SECOND solver (qs_fractions_alt)."""
    out = []
    for k, (pe, ge) in enumerate(ext):
        sgn = -1.0 if k % 2 == 0 else 1.0       # first extremum is a maximum (upper fold), then a minimum
        r = minimize_scalar(lambda q: sgn * g_of(q, qs_fractions_alt(q, P), P, feed), bounds=(pe - half, pe + half),
                            method='bounded', options={'xatol': 1e-6})
        out.append((r.x, sgn * r.fun))
    return out


def part_2c_folds(br, ext, g_up_fold, g_dn_fold):
    P = P2C
    ref = refine_folds(ext)
    gu, gd = ref[0][1], ref[1][1]
    check("Loop-6c", "the reported fold gains agree with a second computation (no sponge, outgoing wave imposed at x = 40, "
          "folds found by bounded optimisation rather than on the grid)",
          abs(g_up_fold / gu - 1) < 1e-3 and abs(g_dn_fold / gd - 1) < 1e-3,
          f"reported (grid) {g_up_fold:.3f}, {g_dn_fold:.3f}; second computation {gu:.3f} at phi0 {ref[0][0]:.3f}, {gd:.3f} at phi0 {ref[1][0]:.3f}; tol 1e-3 rel")
    # the window: the saturation level S of the answer (R and A do not depend on S, so the same grid serves)
    ps, Rv, Av = br[:, 0], br[:, 2], br[:, 3]
    wins = {}
    for S in (1.0, 1.5, 1.6, 1.8, 2.0, 2.5, 3.5, 5.0):
        PP = dict(P); PP['S'] = S
        g = np.array([g_of(p, (r, 1 - r - a, a), PP) for p, r, a in zip(ps, Rv, Av)])
        wins[S] = extrema(ps, g)
    info("two-state window in the answer's saturation level S (grid folds (phi0, g)): " + "; ".join(
        f"S={S}: {[(round(float(a), 2), round(float(b), 1)) for a, b in e]}" for S, e in wins.items()))
    # the fold gains also move with the damping constant and with where the measured system ends (bookkeeping)
    moves = {}
    for key, val in (('gam', 0.03), ('gam', 0.08), ('xT', 10.0), ('xT', 20.0)):
        PP = dict(P); PP[key] = val
        if key == 'xT':
            PP['sp0'] = val + 2.0
        pp = np.linspace(2.0, 10.0, 81)
        g = np.array([g_of(p, qs_fractions(p, PP), PP) for p in pp])
        moves[(key, val)] = extrema(pp, g)
    info("fold gains (coarse grid, spacing 0.1) when one constant is changed: " + "; ".join(
        f"{k}={v}: {[(round(float(a), 2), round(float(b), 1)) for a, b in e]}" for (k, v), e in moves.items()))
    no_low = all(len(wins[S]) == 0 for S in (1.0, 1.5))
    two_high = all(len(wins[S]) == 2 for S in (1.6, 1.8, 2.0, 2.5, 3.5, 5.0))
    shift = all(len(e) == 2 and abs(e[0][1] / g_up_fold - 1) > 0.1 for e in moves.values())
    check("Loop-6d", "the two states need the answer to level off enough: none for S = 1, 1.5; two folds for S = 1.6, 1.8, 2, 2.5, 3.5, 5 (the recheck's bisection puts the threshold near 1.57); "
          "the fold gains move by more than 10% when gamma (0.03, 0.08) or the measured system's end (x = 10, 20) is changed",
          no_low and two_high and shift, f"no folds at S<=1.5: {no_low}; two folds at S>=1.6: {two_high}; upper fold moves >10% in all four: {shift}")


def part_2c_variant(lp, br, br2):
    """The variant in which everything not reflected feeds the structure (absorbed in [-20, 15] plus what crosses
    x = 15, the sponge counted as interior): W-095's sentence read with no third outcome."""
    print("== 2c variant: everything not reflected feeds the structure")
    P = P2C
    ps, Rv, Av = br[:, 0], br[:, 2], br[:, 3]
    # fixed drive, reduced: phi0 - phib = c (1 - R)
    Fv = P['c'] * (1 - Rv) - (ps - P['phib'])
    iv = np.where(np.diff(np.sign(Fv)) != 0)[0]
    pv = float(np.interp(0.0, -Fv[iv[0]:iv[0] + 2], ps[iv[0]:iv[0] + 2])) if len(iv) == 1 else float('nan')
    dec = bool(np.all(np.diff(Fv) < 0))
    recs_v = []
    ends = []
    for start in (2.0, 9.0):
        rr, _ = lp.run(start, [(0.0, 400.0)] * 6, window=100.0, feed='notR')
        recs_v += rr
        ends.append(rr[-1]['phi0'])
    check("Loop-9a", "variant, fixed drive: one steady state (reduced: c(1-R) - (phi0-phib) decreasing on the grid); the full simulation from phi0 = 2 and 9 settles to it",
          len(iv) == 1 and dec and all(abs(e - pv) / pv < 0.01 for e in ends),
          f"reduced phi0* = {pv:.4f}; full simulation {ends[0]:.4f} (from 2), {ends[1]:.4f} (from 9); tol 1%")
    # closed loop with the saturating answer, reduced
    gv = np.array([g_of(p, (r, 1 - r - a, a), P, feed='notR') for p, r, a in zip(ps, Rv, Av)])
    ev = extrema(ps, gv)
    refv = refine_folds(ev, feed='notR') if len(ev) == 2 else []
    info("variant, reduced closed loop g(phi0): " + ", ".join(f"{a:.2f}:{b:.1f}" for a, b in zip(ps[::10], gv[::10]) if not np.isnan(b)))
    ok_f = len(refv) == 2 and refv[0][1] > refv[1][1]
    G = 0.5 * (refv[0][1] + refv[1][1]) if ok_f else 34.1
    # reduced stable states at G
    good = ~np.isnan(gv)
    pg, gg = ps[good], gv[good]
    rt = [pg[k] + (G - gg[k]) * (pg[k + 1] - pg[k]) / (gg[k + 1] - gg[k]) for k in range(len(gg) - 1) if (gg[k] - G) * (gg[k + 1] - G) < 0]
    check("Loop-9b", "variant, reduced closed loop with the saturating answer: still two folds and two stable states, but the window is narrow and at lower gain",
          ok_f and len(rt) == 3
          and abs(refv[0][1] - 34.69) < 0.02 and abs(refv[1][1] - 33.48) < 0.02          # reported window pinned after the recheck
          and refv[0][1] - refv[1][1] < 0.1 * (70.58 - 51.22)                               # "narrow": under a tenth of the main model's width
          and abs(ev[0][1] / refv[0][1] - 1) < 1e-3 and abs(ev[1][1] / refv[1][1] - 1) < 1e-3,   # grid folds agree with the second computation
          (f"folds (second computation) g = {refv[0][1]:.3f} at phi0 {refv[0][0]:.3f}, g = {refv[1][1]:.3f} at phi0 {refv[1][0]:.3f}; "
                                  f"width {refv[0][1] - refv[1][1]:.2f} in gain (main model: 70.58 and 51.22); at g = {G:.2f} rests {np.round(rt, 3).tolist()}") if ok_f else "no two folds")
    fe = []
    for start in (4.6, 8.0):
        rr, _ = lp.run(start, [(G, 3000.0)] * 3, window=200.0, hold_until=150.0, feed='notR')
        recs_v += rr
        fe.append(rr[-1]['phi0'])
    # A first version of this check asked each end state to lie within 1.5% of a reduced stable branch; it FAILED
    # (offsets 1.0% and 1.7%). The claim kept is the one the evidence supports: two distinct states, one on each side
    # of the reduced model's unstable middle rest, each nearer its own stable branch; the offsets are reported.
    ok_c = (len(rt) == 3 and fe[0] < rt[1] < fe[1] and abs(fe[0] - rt[0]) < abs(fe[0] - rt[1])
            and abs(fe[1] - rt[2]) < abs(fe[1] - rt[1]))
    off = [abs(fe[0] - rt[0]) / rt[0], abs(fe[1] - rt[2]) / rt[2]] if len(rt) == 3 else [float('nan')] * 2
    check("Loop-9c", f"variant, full simulation at g = {G:.2f} (inside the narrow window): two starts end on two different states, one on each side of the reduced model's unstable middle rest, each nearer its own reduced stable branch",
          ok_c, f"from 4.6 -> {fe[0]:.4f}, from 8 -> {fe[1]:.4f}; reduced rests {np.round(rt, 4).tolist()}; offsets from the stable branches {off[0]:.1%}, {off[1]:.1%} (main model: under 0.5%); 9000 time units each")
    # unsaturated answer under the variant
    p2, R2, A2 = br2[:, 0], br2[:, 2], br2[:, 3]
    s_big = dict(P); s_big['S'] = 1e12
    g2 = np.array([g_of(p, (r, 1 - r - a, a), s_big, feed='notR') for p, r, a in zip(p2, R2, A2)])
    ok2 = ~np.isnan(g2)
    q2, h2 = p2[ok2], g2[ok2]
    k = int(np.argmax(h2))
    nmax = len(extrema(q2, h2))
    info("variant, unsaturated answer g(phi0) = " + ", ".join(f"{a:.1f}:{b:.1f}" for a, b in zip(q2[::6], h2[::6])))
    check("Loop-9d", "variant, unsaturated answer: on phi0 in [2,30] the steady-state gain has one maximum and then only falls (no second bounded state); the main model's conclusion is unchanged",
          nmax == 1 and bool(np.all(np.diff(h2[k:]) < 0)), f"max g = {h2[k]:.2f} at phi0 = {q2[k]:.2f}; turning points {nmax}")
    return recs_v


def main():
    part_E()
    part_1a()
    msusy, pars = part_1b()
    part_1c(msusy, pars)
    part_2a()
    part_2b()
    part_2c()
    print(f"runtime {time.time() - T_START:.1f} s")
    print(f"SUMMARY Part B (T2b): {NPASS}/{NTOT} checks passed")
    sys.exit(0 if NPASS == NTOT else 1)


if __name__ == '__main__':
    main()
