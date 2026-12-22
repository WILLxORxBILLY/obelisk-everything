#!/usr/bin/env python3
"""Track 2, Part A (T2a analysis), revised after independent review, 2026-11-14.
Candidate mathematics; nothing here is adopted theory. Agent-written scratch, unfiled, outside the repository.

Picture throughout E1-E6: one scalar wave field moving like a wave through a graded layer
between an exterior regime (wave number k_out) and an interior regime (k_in); the cone
reflects and absorbs; nothing fills cells and there is no storing surface.
E7 is bare linear algebra on the records' lattice (fold) plus the same wave picture (scattering).

Run:  /Users/will/Developer/obelisk/package/.venv/bin/python -B track2_partA_analysis.py
Deterministic; standard library, numpy, scipy only.
"""
import os
import sys
import time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # helpers, if any, are found beside this file
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq, minimize_scalar, minimize
from scipy.integrate import quad
from scipy.special import loggamma
from fractions import Fraction as Fr

T0 = time.time()
RESULTS = []


def check(cid, what, ok, detail):
    RESULTS.append(bool(ok))
    print(f"[{cid}] {what}: {'PASS' if ok else 'FAIL'} ({detail})")
    sys.stdout.flush()


def neg(cid, what, confirmed, detail):
    RESULTS.append(bool(confirmed))
    print(f"[{cid}-NEG] {what}: {'CONFIRMED' if confirmed else 'FAIL'} ({detail})")
    sys.stdout.flush()


# ---------------------------------------------------------------------------------------
# Closed forms (the claims under test)
# ---------------------------------------------------------------------------------------
def ratio_sinh(u, v):
    """|sinh(u)| / sinh(v) for v > 0, computed without overflow."""
    au = np.abs(u)
    with np.errstate(over="ignore", invalid="ignore"):
        out = np.exp(au - v) * (-np.expm1(-2 * au)) / (-np.expm1(-2 * v))
    return np.where(au == 0, 0.0, out)


def R_epstein(kin, kout, L):
    """Claimed: R = sinh^2(pi L (kin-kout)/2) / sinh^2(pi L (kin+kout)/2), real kin > 0."""
    a = np.pi * L / 2
    return ratio_sinh(a * (kin - kout), a * (kin + kout)) ** 2


def logR_epstein(kin, kout, L):
    """log R computed stably (no underflow)."""
    a = np.pi * L / 2
    u, v = np.abs(a * (kin - kout)), a * (kin + kout)
    return 2 * (u - v + np.log(-np.expm1(-2 * u)) - np.log(-np.expm1(-2 * v)))


def R_epstein_complex(kin, kout, L):
    a = np.pi * L / 2
    return np.abs(np.sinh(a * (kin - kout)) / np.sinh(a * (kin + kout))) ** 2


def R_step(kin, kout):
    return ((kin - kout) / (kin + kout)) ** 2


def sig(x, L):
    """1/(1+exp(-2x/L)) written stably."""
    return 0.5 * (1.0 + np.tanh(x / L))


# ---------------------------------------------------------------------------------------
# Independent numerical scattering: integrate psi'' + k^2(x) psi = 0 (complex k^2 allowed)
# backward from the interior side, where only a transmitted wave exp(i kR x) is present,
# and decompose on the exterior side.  An extra state accumulates the absorbed flux
#   Q = int Im(k^2) |psi|^2 dx   (since j' = -Im(k^2)|psi|^2 for j = Im(conj(psi) psi')).
# ---------------------------------------------------------------------------------------
def scatter(k2, kL, kR, xL, xR, rtol=1e-11, atol=1e-13):
    psi0 = np.exp(1j * kR * xR)
    dpsi0 = 1j * kR * psi0

    def rhs(x, y):
        p = y[0] + 1j * y[1]
        dp = y[2] + 1j * y[3]
        kk = k2(x)
        ddp = -kk * p
        return [dp.real, dp.imag, ddp.real, ddp.imag, -np.imag(kk) * abs(p) ** 2]

    sol = solve_ivp(rhs, (xR, xL), [psi0.real, psi0.imag, dpsi0.real, dpsi0.imag, 0.0],
                    method="DOP853", rtol=rtol, atol=atol)
    y = sol.y[:, -1]
    p = y[0] + 1j * y[1]
    dp = y[2] + 1j * y[3]
    A = 0.5 * (p + dp / (1j * kL)) * np.exp(-1j * kL * xL)
    B = 0.5 * (p - dp / (1j * kL)) * np.exp(1j * kL * xL)
    Rn = abs(B / A) ** 2
    jinc = kL * abs(A) ** 2
    Tn = np.real(kR) * abs(np.exp(1j * kR * xR)) ** 2 / jinc  # flux still carried at xR (decays with xR if kR is complex)
    Qabs = y[4] / jinc  # y4 ran from xR down to xL with rate -Im(k^2)|psi|^2, so y4 = +int_{xL}^{xR} Im(k^2)|psi|^2
    return Rn, Tn, Qabs, A, B


def epstein_k2(kout, kin, L, loss=0.0, slab=None):
    D = kin ** 2 - kout ** 2

    def k2(x):
        s = sig(x, L)
        val = kout ** 2 + D * s
        if loss:
            if slab is None:
                val = val + 1j * loss * s
            else:
                val = val + 1j * loss * s * (1 - sig(x - slab, L))
        return val
    return k2


def span(L, k):
    return 30.0 * L + 6.0 * np.pi / max(k, 0.3) + 2.0


# =======================================================================================
print("T2a: graded layer, reflection, feedback, fold algebra")
# E1 ------------------------------------------------------------------------------------
worst, worst_rel, worst_flux, n_cases = 0.0, 0.0, 0.0, 0
for kout in (0.5, 1.0, 2.0):
    for kin in (0.3, 0.8, 1.5, 3.0):
        for L in (0.05, 0.3, 1.0, 2.0):
            X = span(L, min(kin, kout))
            Rn, Tn, _, _, _ = scatter(epstein_k2(kout, kin, L), kout, kin, -X, X)
            Rf = R_epstein(kin, kout, L)
            worst = max(worst, abs(Rn - Rf))
            if Rf > 1e-6:
                worst_rel = max(worst_rel, abs(Rn - Rf) / Rf)
            worst_flux = max(worst_flux, abs(Rn + Tn - 1))
            n_cases += 1
check("E1-a", f"Epstein R formula vs independent integration on {n_cases} (k_in,k_out,L) cases",
      worst < 1e-8 and worst_rel < 1e-6,
      f"max |R_num-R_formula|={worst:.2e}, max rel (R>1e-6)={worst_rel:.2e}, tol abs 1e-8 rel 1e-6")
check("E1-b", "T = 1 - R (flux constancy) on the same grid", worst_flux < 1e-8,
      f"max |R+T-1|={worst_flux:.2e}, tol=1e-8")

# convergence of the integrator under refinement (tolerance ladder)
kout, kin, L = 1.0, 2.0, 0.4
X = span(L, kout)
Rf = R_epstein(kin, kout, L)
errs = []
for rt in (1e-5, 1e-7, 1e-9, 1e-11):
    Rn = scatter(epstein_k2(kout, kin, L), kout, kin, -X, X, rtol=rt, atol=rt * 1e-2)[0]
    errs.append(abs(Rn - Rf))
check("E1-c", "integration error falls under refinement (rtol 1e-5,1e-7,1e-9,1e-11)",
      errs[-1] < 1e-9 and errs[-1] < errs[0] / 100,
      "errors=" + ",".join(f"{e:.1e}" for e in errs))
# domain refinement: the layer's tail is exp(-2X/L); doubling the tail margin changes nothing
Rn1 = scatter(epstein_k2(kout, kin, L), kout, kin, -X, X)[0]
Rn2 = scatter(epstein_k2(kout, kin, L), kout, kin, -1.5 * X, 1.5 * X)[0]
check("E1-d", "result independent of the truncation of the layer's tails (X vs 1.5X)",
      abs(Rn1 - Rn2) < 1e-9, f"|dR|={abs(Rn1-Rn2):.1e}, tol=1e-9")

# limits
lim_err = max(abs(R_epstein(ki, 1.0, 1e-6) - R_step(ki, 1.0)) for ki in (0.2, 0.7, 1.3, 4.0))
Rn_small = scatter(epstein_k2(1.0, 2.5, 1e-3), 1.0, 2.5, -8.0, 8.0)[0]
check("E1-e", "sharp-step limit L->0: formula and integration at L=1e-3 approach ((ki-ko)/(ki+ko))^2",
      lim_err < 1e-10 and abs(Rn_small - R_step(2.5, 1.0)) < 1e-5,
      f"formula@L=1e-6 err={lim_err:.1e}; numeric@L=1e-3 err={abs(Rn_small-R_step(2.5,1.0)):.1e}, "
      f"tol 1e-10 / 1e-5 (deviation is O((kL)^2))")
Rbig = [R_epstein(2.0, 1.0, L) for L in (1.0, 2.0, 4.0, 8.0)]
pred = [np.exp(-2 * np.pi * L * 1.0) for L in (1.0, 2.0, 4.0, 8.0)]
check("E1-f", "smooth limit L large: R -> 0 like exp(-2 pi L k_out) (exact asymptote of the formula)",
      all(abs(r / p - 1) < 1e-2 for r, p in zip(Rbig[1:], pred[1:])) and Rbig[-1] < 1e-20,
      "R(L=1,2,4,8)=" + ",".join(f"{r:.2e}" for r in Rbig))
# convention: the variant with pi*L in place of pi*L/2 must fail against the integration
kout, kin, L = 1.0, 2.0, 0.4
Rn = scatter(epstein_k2(kout, kin, L), kout, kin, -X, X)[0]
Rwrong = R_epstein(kin, kout, 2 * L)
neg("E1", "the convention sinh(pi L (..)) without the 1/2 matches the integration",
    abs(Rn - Rwrong) > 1e-3, f"R_num={Rn:.6f}, wrong-convention={Rwrong:.6f}, right={R_epstein(kin,kout,L):.6f}")

# E2 ------------------------------------------------------------------------------------
kk = np.linspace(0.01, 6.0, 1200)
okA = okB = okC = True
for kout in (0.5, 1.0, 2.0):
    for L in (0.05, 0.5, 2.0):
        lR = logR_epstein(kk, kout, L)
        dR = np.diff(lR)
        resol = 1e-12 * np.abs(lR[1:]) + 1e-15   # below this a difference is rounding, not a sign
        above = kk[:-1] > kout
        below = kk[1:] < kout
        okA &= bool(np.all(dR[above] > -resol[above])) and bool(np.sum(dR[above] > resol[above]) > 0.5 * np.sum(above))
        okB &= bool(np.all(dR[below] < 0))
    for kin in (1.2 * kout, 3 * kout, 0.5 * kout):
        Ls = np.linspace(0.01, 3.0, 600)
        okC &= bool(np.all(np.diff(logR_epstein(kin, kout, Ls)) < 0))
check("E2-a", "k_in>k_out: R rises with k_in (grid, 9 (k_out,L) pairs; log R, differences below rounding ignored)", okA, "no difference below -1e-12|log R|; most strictly positive")
check("E2-b", "k_in<k_out: R strictly falls as k_in rises toward k_out (grid)", okB, "all forward differences < 0")
check("E2-c", "R strictly falls with L at fixed k_in != k_out, both regimes (grid)", okC, "all differences < 0")
check("E2-d", "R = 0 exactly at matched k_in = k_out; R -> 1 as k_in -> 0+; sup over k_in at fixed L is exp(-2 pi L k_out) < 1",
      R_epstein(1.0, 1.0, 0.7) == 0.0 and abs(R_epstein(1e-9, 1.0, 0.7) - 1) < 1e-8
      and abs(R_epstein(1e4, 1.0, 0.7) / np.exp(-2 * np.pi * 0.7) - 1) < 1e-3,
      f"R(1e-9)={R_epstein(1e-9,1.0,0.7):.10f}, R(1e4)={R_epstein(1e4,1.0,0.7):.4e} vs {np.exp(-2*np.pi*0.7):.4e}")
xs = np.linspace(1e-3, 10, 4000)
g = xs / np.tanh(xs)
check("E2-e", "lemma: x coth x strictly increasing on (0,inf); coth strictly decreasing", bool(np.all(np.diff(g) > 0)) and bool(np.all(np.diff(1/np.tanh(xs)) < 0)), "grid of 4000 points")

# E3 ------------------------------------------------------------------------------------
worst = 0.0
for (kout, kin, L, eps, W) in [(1.0, 1.5, 0.3, 0.5, 3.0), (1.0, 2.0, 0.8, 1.0, 5.0), (0.7, 0.5, 0.2, 0.3, 4.0), (1.0, 1.0, 0.5, 2.0, 2.0)]:
    X = span(L, min(kin, kout)) + W
    Rn, Tn, Qa, _, _ = scatter(epstein_k2(kout, kin, L, loss=eps, slab=W), kout, kin, -X, X + W)
    worst = max(worst, abs(Rn + Tn + Qa - 1))
check("E3-a", "lossy slab: R + T + A = 1 with A = int Im(k^2)|psi|^2 / incident flux computed independently",
      worst < 1e-8, f"max |R+T+A-1|={worst:.2e} over 4 cases, tol 1e-8")
worst, worstA, dev, Ttail = 0.0, 0.0, [], []
for (kout, kin0, L, eps) in [(1.0, 1.5, 0.3, 0.5), (1.0, 2.0, 0.8, 1.0), (0.7, 0.5, 0.2, 0.3)]:
    kinc = np.sqrt(complex(kin0 ** 2 + 1j * eps))
    X = span(L, kout)
    Rn, Tx, Qa, _, _ = scatter(epstein_k2(kout, kin0, L, loss=eps), kout, kinc, -X, X)
    Rn2, Tx2, Qa2, _, _ = scatter(epstein_k2(kout, kin0, L, loss=eps), kout, kinc, -1.5 * X, 2.5 * X, rtol=1e-12, atol=1e-14)
    worstA = max(worstA, abs(Rn + Qa + Tx - 1), abs(Rn2 + Qa2 + Tx2 - 1))
    Ttail.append((Tx, Tx2))
    worst = max(worst, abs(Rn - Rn2))
    dev.append(abs(Rn2 - R_epstein_complex(kinc, kout, L)))
check("E3-b", "loss throughout the interior: R + A + T_X = 1 at every cut X, T_X -> 0 as X grows, so A -> 1 - R",
      worstA < 1e-8 and worst < 1e-9 and all(b < 1e-6 * max(a, 1e-30) + 1e-20 or b < 1e-12 for a, b in Ttail),
      f"max|R+A+T_X-1|={worstA:.1e}, flux left at the cut T_X: " + ",".join(f"{a:.1e}->{b:.1e}" for a, b in Ttail) + f"; |dR| under refinement={worst:.1e}")
neg("E3", "the modulus formula sinh^2/sinh^2 continued naively to complex k_in is exact", max(dev) > 1e-4,
    "deviations " + ",".join(f"{d:.1e}" for d in dev) + " (refined integration); the |Gamma|^2 = pi/(y sinh pi y) step needs real y")


# The reviewer's Gamma-function amplitude (derived by the reviewer through Gauss's connection formula;
# here it is only CHECKED, against the integration above, which is a different method):
#   r = G(i L k_out) G(nu-mu) G(1+nu-mu) / [G(-i L k_out) G(mu+nu) G(1+mu+nu)],  mu = i L k_out/2, nu = -i L k_in/2
def r_gamma(kin, kout, L):
    mu = 1j * L * kout / 2
    nu = -1j * L * kin / 2
    lg = (loggamma(2 * mu) + loggamma(nu - mu) + loggamma(1 + nu - mu)
          - loggamma(-2 * mu) - loggamma(mu + nu) - loggamma(1 + mu + nu))
    return np.exp(lg)


gdev, gref = [], []
for (kout, kin0, L, eps) in [(1.0, 1.5, 0.3, 0.5), (1.0, 2.0, 0.8, 1.0), (0.7, 0.5, 0.2, 0.3), (1.0, 1.0, 0.5, 2.0)]:
    kinc = np.sqrt(complex(kin0 ** 2 + 1j * eps))      # principal root: Im k_in > 0 (a wave that decays inward)
    X = span(L, kout)
    Rref = scatter(epstein_k2(kout, kin0, L, loss=eps), kout, kinc, -1.5 * X, 2.5 * X, rtol=1e-12, atol=1e-14)[0]
    gdev.append(abs(abs(r_gamma(kinc, kout, L)) ** 2 - Rref) / Rref)
    gref.append(Rref)
real_red = max(abs(abs(r_gamma(ki, ko, L)) ** 2 - R_epstein(ki, ko, L))
               for ko in (0.5, 1.0, 2.0) for ki in (0.3, 0.8, 1.5, 3.0) for L in (0.05, 0.3, 1.0, 2.0))
check("E3-c", "lossy interior (complex k_in, Im k_in > 0): the Gamma-function amplitude |r|^2 equals the integration; for real k it reduces to the sinh^2 ratio",
      max(gdev) < 1e-7 and real_red < 1e-12,
      "rel dev " + ",".join(f"{d:.1e}" for d in gdev) + f" (R={','.join(f'{r:.5f}' for r in gref)}), tol 1e-7; real-k reduction max |diff|={real_red:.1e} over 48 cases, tol 1e-12")

# E4 ------------------------------------------------------------------------------------
def dlogR(kin, kout, L, dkin, dL):
    """Claimed exact formula: d log R = 2[a(coth u - coth v) dkin + ((u coth u - v coth v)/a) da]."""
    a = np.pi * L / 2
    u, v = a * (kin - kout), a * (kin + kout)
    da = np.pi * dL / 2
    return 2 * (a * (1 / np.tanh(u) - 1 / np.tanh(v)) * dkin + ((u / np.tanh(u) - v / np.tanh(v)) / a) * da)


laws = {
    "kin rises, L fixed": (lambda E: 1.0 + 0.5 * E, lambda E: 0.6 + 0 * E, +1),
    "kin falls toward kout, L fixed": (lambda E: 1.0 + 1.0 / (1 + E), lambda E: 0.6 + 0 * E, -1),
    "kin fixed, layer thickens": (lambda E: 2.0 + 0 * E, lambda E: 0.3 * (1 + E), -1),
    "kin rises, layer thickens fast": (lambda E: 1.0 + 0.1 * E, lambda E: 0.6 * np.exp(2 * E), -1),
}
okf, oks, msg, signs = True, True, [], []
for name, (kf, Lf, sgn) in laws.items():
    for E in (0.3, 1.0, 2.0):
        h = 1e-6
        fd = (np.log(R_epstein(kf(E + h), 1.0, Lf(E + h))) - np.log(R_epstein(kf(E - h), 1.0, Lf(E - h)))) / (2 * h)
        an = dlogR(kf(E), 1.0, Lf(E), (kf(E + h) - kf(E - h)) / (2 * h), (Lf(E + h) - Lf(E - h)) / (2 * h))
        okf &= abs(fd - an) < 1e-6 * max(1, abs(an))
        oks &= np.sign(an) == sgn
        signs.append(int(np.sign(an)))
    msg.append(f"{name}:{'+' if sgn>0 else '-'}")
check("E4-a", "exact chain-rule formula for d log R/dE vs central differences (4 laws x 3 E)", okf, "tol 1e-6 rel (O(h^2), h=1e-6)")
neg("E4", "dR/dE > 0 is a fact of wave physics; laws with negative sign: " + "; ".join(msg[1:]),
    oks, f"signs at E=0.3,1,2 per law: {signs}; first law positive, the other three negative")

# the closure: double-well structure field
kap, bb, chi, kout = 1.0, 8.0, 1.0, 1.0
def Lclos(phi0):
    return (2.0 / phi0) * np.sqrt(2 * kap / bb)
def phi_prof(x, phi0):
    return phi0 * sig(x, Lclos(phi0))
res_ok, res_bad = 0.0, 0.0
for phi0 in (0.3, 1.0, 4.0):
    L = Lclos(phi0); s = 2 / L
    x = np.linspace(-6 * L, 6 * L, 2001)
    sg = sig(x, L)
    ph = phi0 * sg
    d2 = phi0 * s ** 2 * sg * (1 - sg) * (1 - 2 * sg)
    Wp = (bb / 2) * ph * (phi0 - ph) * (phi0 - 2 * ph)
    res_ok = max(res_ok, np.max(np.abs(kap * d2 - Wp)) / np.max(np.abs(Wp)))
    Lb = L / 2; sb = 2 / Lb; sgb = sig(x, Lb); phb = phi0 * sgb
    d2b = phi0 * sb ** 2 * sgb * (1 - sgb) * (1 - 2 * sgb)
    Wpb = (bb / 2) * phb * (phi0 - phb) * (phi0 - 2 * phb)
    res_bad = max(res_bad, np.max(np.abs(kap * d2b - Wpb)) / np.max(np.abs(Wpb)))
check("E4-b", "substitution: phi0/(1+exp(-2x/L)), L=(2/phi0)sqrt(2kappa/b), solves kappa phi'' = W'(phi)",
      res_ok < 1e-12, f"max rel residual={res_ok:.1e}")
neg("E4b", "the same profile with half that thickness also solves it", res_bad > 0.5, f"rel residual={res_bad:.2f}")

def minimise_kink(phi0, N):
    """Minimise the discretised energy on [-X,X], phi(-X)=0, phi(X)=phi0, with phi(-x)=phi0-phi(x)."""
    L = Lclos(phi0); X = 12 * L
    x = np.linspace(-X, X, 2 * N + 1); h = x[1] - x[0]
    def full(q):  # q = values at x_1..x_{N-1} (positive side interior)
        right = np.concatenate([[phi0 / 2], q, [phi0]])
        left = phi0 - right[::-1][:-1]
        return np.concatenate([left, right])
    def energy(q):
        p = full(q)
        dp = np.diff(p) / h
        pm = 0.5 * (p[1:] + p[:-1])
        Wv = 0.25 * bb * p ** 2 * (phi0 - p) ** 2
        return np.sum(0.5 * kap * dp ** 2) * h + (np.sum(Wv) - 0.5 * (Wv[0] + Wv[-1])) * h
    q0 = np.full(N - 1, 0.9 * phi0)
    r = minimize(energy, q0, method="L-BFGS-B", options={"maxiter": 20000, "ftol": 1e-15, "gtol": 1e-12})
    p = full(r.x)
    exact = phi0 * sig(x, L)
    dp = np.diff(p) / h
    sigma_num = np.sum(kap * dp ** 2) * h
    return np.max(np.abs(p - exact)), sigma_num

phi0 = 1.5
e1, s1 = minimise_kink(phi0, 60)
e2, s2 = minimise_kink(phi0, 120)
sig_exact = np.sqrt(kap * bb / 2) * phi0 ** 3 / 6
check("E4-c", "numerical energy minimisation reproduces the kink; error falls ~4x on halving the grid (2nd order)",
      e2 < 2e-3 * phi0 and 2.5 < e1 / e2 < 6.0,
      f"max err N=60:{e1:.2e}, N=120:{e2:.2e}, ratio={e1/e2:.2f}")
# interface energy: (1) adaptive quadrature of the exact kink (two integrals: int kappa phi'^2, and the
# energy int (kappa/2)phi'^2 + W, equal by equipartition); (2) the minimised discrete kink, Richardson-extrapolated.
sig_q_ok, sig_q_msg = True, []
for (kq, bq, pq) in ((kap, bb, phi0), (0.3, 2.0, 0.7), (2.0, 0.5, 3.0)):
    Lq = (2.0 / pq) * np.sqrt(2 * kq / bq)
    dphi = lambda x: pq * (2 / Lq) * sig(x, Lq) * (1 - sig(x, Lq))
    Wq = lambda x: 0.25 * bq * (pq * sig(x, Lq)) ** 2 * (pq - pq * sig(x, Lq)) ** 2
    I1 = quad(lambda x: kq * dphi(x) ** 2, -60 * Lq, 60 * Lq, epsabs=0, epsrel=1e-13, limit=400)[0]
    I2 = quad(lambda x: 0.5 * kq * dphi(x) ** 2 + Wq(x), -60 * Lq, 60 * Lq, epsabs=0, epsrel=1e-13, limit=400)[0]
    ex = np.sqrt(kq * bq / 2) * pq ** 3 / 6
    sig_q_ok &= abs(I1 / ex - 1) < 1e-10 and abs(I2 / ex - 1) < 1e-10
    sig_q_msg.append(f"{I1 / ex - 1:.1e}/{I2 / ex - 1:.1e}")
s_rich = (4 * s2 - s1) / 3
check("E4-d", "interface energy per unit area int kappa phi'^2 = int (kappa/2)phi'^2 + W = sqrt(kappa b/2) phi0^3/6: quadrature of the exact kink (3 parameter sets) and the minimised discrete kink (Richardson)",
      sig_q_ok and abs(s_rich - sig_exact) / sig_exact < 1e-4,
      f"quadrature rel dev (two integrals) {', '.join(sig_q_msg)}, tol 1e-10; discrete N=60:{s1:.6f}, N=120:{s2:.6f}, Richardson {s_rich:.7f} vs formula {sig_exact:.7f}, tol 1e-4 rel")

def R_clos(phi0):
    phi0 = np.asarray(phi0, dtype=float)
    return R_epstein(np.sqrt(kout ** 2 + chi * phi0), kout, Lclos(phi0))
ph = np.logspace(-3, 6, 4000)
Rc = R_clos(ph)
lRc = logR_epstein(np.sqrt(kout ** 2 + chi * ph), kout, Lclos(ph))
check("E4-e", "closure: R strictly increasing in phi0 on [1e-3,1e6] (log R), R->0 at small phi0, R->1 at large phi0",
      bool(np.all(np.diff(lRc) > 0)) and lRc[0] < -100 and Rc[-1] > 0.99,
      f"log R(1e-3)={lRc[0]:.1f}, R(1)={float(R_clos(1.0)):.4f}, R(1e6)={Rc[-1]:.5f}")
# one closure point through the integrator (not the formula)
p0 = 2.0; Lc = Lclos(p0); kin_c = np.sqrt(1 + chi * p0)
Rn = scatter(epstein_k2(kout, kin_c, Lc), kout, kin_c, -span(Lc, 1), span(Lc, 1))[0]
check("E4-f", "closure interface is an Epstein layer: integration at phi0=2 equals closed form", abs(Rn - float(R_clos(p0))) < 1e-9,
      f"R_num={Rn:.10f}, formula={float(R_clos(p0)):.10f}")
okm = True
for gname, gfun in (("interface", lambda p: np.sqrt(kap*bb/2)*p**3/6), ("quadratic", lambda p: 0.5*p**2), ("linear", lambda p: p)):
    Es = gfun(ph)
    okm &= bool(np.all(np.diff(Es) > 0)) and bool(np.all(np.diff(lRc) / np.diff(Es) > 0))
check("E4-g", "sign of dR/dE the same for three increasing energies E=g(phi0) (interface ~phi0^3, quadratic, linear); a consequence of E4-e and g increasing (chain rule), recorded, not an independent check",
      okm, "dR/dE > 0 on the whole grid in each case")

# E5 ------------------------------------------------------------------------------------
lam = 1.0
Eof = lambda p: np.sqrt(kap * bb / 2) * p ** 3 / 6  # interface energy
cE = np.sqrt(kap * bb / 2) / 6
def R_of_E(E, p=3, c=cE):
    E = np.maximum(E, 1e-300)
    return R_clos((E / c) ** (1.0 / p))
def Estar(I, p=3, c=cE):
    f = lambda lE: (1 - R_of_E(np.exp(lE), p, c)) * I - lam * np.exp(lE)
    return np.exp(brentq(f, np.log(1e-12 * max(I, 1e-30)) - 5, np.log(I / lam) + 1, xtol=1e-14, rtol=1e-14))
I = 50.0
Es_ = Estar(I)
finals, maxR = [], 0.0
for E0 in (0.0, 0.1, 10.0, 500.0):
    sol = solve_ivp(lambda t, y: [(1 - R_of_E(y[0])) * I - lam * y[0]], (0, 40), [E0], rtol=1e-10, atol=1e-12, dense_output=True)
    finals.append(sol.y[0, -1])
    maxR = max(maxR, float(np.max(R_of_E(sol.y[0]))))
check("E5-a", "fixed drive: runs from four starts converge to the one root E* of (1-R)I = lam E",
      max(abs(f - Es_) for f in finals) < 1e-6 * Es_, f"E*={Es_:.6f}, finals=" + ",".join(f"{f:.6f}" for f in finals))
check("E5-b", "no clamp needed: R < 1 along every run", maxR < 1, f"max R on runs={maxR:.6f}")
Is = np.logspace(-2, 4, 60)
Ess = np.array([Estar(i) for i in Is])
check("E5-c", "E* strictly increasing in I (60 drives, 1e-2..1e4)", bool(np.all(np.diff(Ess) > 0)), f"E*(1e-2)={Ess[0]:.3e}, E*(1e4)={Ess[-1]:.3e}")
def one_minus_R_clos(phi0):
    """1 - R under the closure, formed without cancellation: sinh^2 v - sinh^2 u = sinh(v-u) sinh(v+u),
    v - u = 2 a k_out, v + u = 2 a k_in (k_in > k_out), so 1 - R = sinh(2a k_out) sinh(2a k_in) / sinh^2 v."""
    kin_ = np.sqrt(kout ** 2 + chi * phi0); a = np.pi * Lclos(phi0) / 2; v = a * (kin_ + kout)
    if v > 300:
        return -np.expm1(float(logR_epstein(kin_, kout, Lclos(phi0))))
    return np.sinh(2 * a * kout) * np.sinh(2 * a * kin_) / np.sinh(v) ** 2


def Estar_big(I, p, c=1.0):
    """rest of (1-R) I = lam c phi0^p by bisection in log10 phi0 (stable for I up to 1e60)."""
    lo, hi = -30.0, 60.0
    for _ in range(200):
        m = 0.5 * (lo + hi)
        if one_minus_R_clos(10.0 ** m) * I - lam * c * (10.0 ** m) ** p > 0:
            lo = m
        else:
            hi = m
    return c * (10.0 ** (0.5 * (lo + hi))) ** p, 10.0 ** (0.5 * (lo + hi))


Ibig = [1e20, 1e30, 1e40, 1e50, 1e60]
slopes, okd = {}, True
for p_, tgt in ((3, 6 / 7), (2, 4 / 5), (1, 2 / 3)):
    Es_b = [Estar_big(i, p_)[0] for i in Ibig]
    slopes[p_] = [np.log(Es_b[k + 1] / Es_b[k]) / np.log(Ibig[k + 1] / Ibig[k]) for k in range(len(Ibig) - 1)]
    okd &= abs(slopes[p_][-1] - tgt) < 1e-4
# the compression is seen already at moderate drives (the original grid), approaching from above
sl3 = [np.log(Estar(10 * i) / Estar(i)) / np.log(10) for i in (1e4, 1e8, 1e12)]
okd &= all(s > 6 / 7 for s in sl3) and sl3[-1] < sl3[0]
check("E5-d", "large-I law: d log E*/d log I -> 2p/(2p+1) (p=3: 6/7, p=2: 4/5, p=1: 2/3) -- a compression, no ceiling; fitted at I = 1e20..1e60 with a cancellation-free 1-R",
      okd, "; ".join(f"p={p_}: slopes " + ",".join(f"{s:.7f}" for s in slopes[p_]) for p_ in (3, 2, 1))
      + f"; tol 1e-4 on the last slope; moderate-I slopes (p=3) " + ",".join(f"{s:.4f}" for s in sl3) + " above 6/7 and falling")
pre, pre2 = [], []
for i in (1e6, 1e10, 1e14):
    p_ = (Estar(i) / cE) ** (1 / 3); ki_ = np.sqrt(kout ** 2 + chi * p_)
    pre2.append((1 - R_of_E(Estar(i))) / (4 * ki_ * kout / (ki_ + kout) ** 2))
for i in (1e20, 1e40, 1e60):
    E_, p_ = Estar_big(i, 3, cE)
    pre.append(one_minus_R_clos(p_) / (4 * kout / np.sqrt(chi * p_)))
check("E5-e", "asymptote at the rest: 1-R / [4 k_in k_out/(k_in+k_out)^2] -> 1 (relative error ~1/phi0); 1-R / [4 k_out/sqrt(chi phi0)] -> 1 (error ~2k_out/k_in), the latter at I = 1e20, 1e40, 1e60",
      abs(pre2[-1] - 1) < 1e-4 and abs(pre2[-1] - 1) < abs(pre2[0] - 1) / 50 and abs(pre[-1] - 1) < 1e-4 and abs(pre[-1] - 1) < abs(pre[0] - 1),
      "sharp ratios " + ",".join(f"{x:.8f}" for x in pre2) + "; crude ratios " + ",".join(f"{x:.8f}" for x in pre) + "; tol 1e-4 on the last of each")
absorbed = [lam * Estar(i) for i in (1e2, 1e5, 1e8, 1e11)]
check("E5-f", "absorbed flux lam E* grows without bound (no ceiling)", all(np.diff(absorbed) > 0) and absorbed[-1] > 1e8,
      "lam E* at I=1e2,1e5,1e8,1e11: " + ",".join(f"{a:.3e}" for a in absorbed))

# E6 ------------------------------------------------------------------------------------
def sweep_drive(Rfun, Ilo, Ihi, Tr, E0):
    def Ift(t):
        return Ilo + (Ihi - Ilo) * t / Tr if t <= Tr else Ihi - (Ihi - Ilo) * (t - Tr) / Tr
    ts = np.linspace(0, 2 * Tr, 4001)
    sol = solve_ivp(lambda t, y: [(1 - Rfun(y[0])) * Ift(t) - lam * y[0]], (0, 2 * Tr), [E0],
                    t_eval=ts, rtol=1e-9, atol=1e-11, max_step=1.0)
    Iv = np.array([Ift(t) for t in ts])
    return ts, Iv, sol.y[0]

ts, Iv, Ev = sweep_drive(lambda E: R_of_E(E), 1.0, 30.0, 3000.0, Estar(1.0))
up = Ev[:2001]; dn = Ev[2000:][::-1]
qs = np.array([Estar(i) for i in Iv[:2001]])
gap = np.max(np.abs(up - dn) / qs)
# lag-corrected comparison: along a slow ramp the state trails the quasi-static rest by
#   E - E* = -(dE*/dt)/k_eff,  k_eff = lam + R'(E*) I,  dE*/dt = Idot (1-R)/k_eff   (first order in the ramp rate)
Idot = (30.0 - 1.0) / 3000.0
def lag_pred(Ivals, sgn):
    Es_ = np.array([Estar(i) for i in Ivals])
    dRp = (R_of_E(Es_ * (1 + 1e-6)) - R_of_E(Es_ * (1 - 1e-6))) / (2e-6 * Es_)
    keff = lam + dRp * Ivals
    return Es_, Es_ - sgn * Idot * (1 - R_of_E(Es_)) / keff ** 2
Iup, Idn = Iv[:2001], Iv[2000:][::-1]
qs_up, pr_up = lag_pred(Iup, +1)
qs_dn, pr_dn = lag_pred(Idn, -1)
sel = slice(20, 1980)   # away from the start and the turning point, where the lag is still building
dev_up = np.max(np.abs(up[sel] - pr_up[sel]) / qs_up[sel])
dev_dn = np.max(np.abs(dn[sel] - pr_dn[sel]) / qs_dn[sel])
order_ok = bool(np.all(up[sel] < qs_up[sel]) and np.all(dn[sel] > qs_dn[sel]))
neg("E6", "hysteresis from reflection alone (R rising with E, fixed drive swept up and down)",
    gap < 2e-2 and max(dev_up, dev_dn) < 1e-4 and order_ok,
    f"up and down branches differ only by the ramp lag: max rel gap={gap:.1e}; after the first-order lag correction "
    f"each branch matches the quasi-static rest to {dev_up:.1e} (up) / {dev_dn:.1e} (down), tol 1e-4; up below E*, down above: {order_ok}")
# uniqueness proof check: F(E)=(1-R)I-lam E strictly decreasing on a grid
Eg = np.logspace(-6, 4, 5000)
okd = all(bool(np.all(np.diff((1 - R_of_E(Eg)) * i - lam * Eg) < 0)) for i in (0.1, 10, 1e3))
check("E6-a", "with R non-decreasing, F(E)=(1-R(E))I - lam E is strictly decreasing (unique rest)", okd, "grid 5000 x 3 drives")
# the necessary condition for two rests is "dR/dE < -(1-R)/E somewhere, or equality on a whole interval":
# R = 1 - lam E / I0 on an interval gives a continuum of rests with equality (reviewer's C10), exact in Fractions
I0f, lamf = Fr(2), Fr(1)
Eqs = [Fr(1, 2) + Fr(k, 10) for k in range(11)]
Rq = [1 - lamf * e / I0f for e in Eqs]
cont = all((1 - r) * I0f - lamf * e == 0 for r, e in zip(Rq, Eqs))
eq_bd = all(-lamf / I0f == -(1 - r) / e for r, e in zip(Rq, Eqs))
check("E6-a2", "the strict '<' in the necessary condition is not necessary: R = 1 - lam E/I0 on [1/2, 3/2] gives a whole interval of rests with dR/dE = -(1-R)/E exactly (Fractions)",
      cont and eq_bd, f"(1-R)I0 - lam E = 0 at all 11 points: {cont}; dR/dE = -(1-R)/E at all 11: {eq_bd}")

# route (b): interior less dense than exterior, compacted through the matched point
kb, kt, mm, Lb_ = 0.02, 1.3, 6, 0.8
def R_b(E):
    E = np.maximum(E, 0.0)
    kin = np.sqrt(kb ** 2 + (kt ** 2 - kb ** 2) * E ** mm / (1 + E ** mm))
    return R_epstein(kin, 1.0, Lb_)
Ematch = brentq(lambda E: kb ** 2 + (kt ** 2 - kb ** 2) * E ** mm / (1 + E ** mm) - 1.0, 0.01, 50)
hfun = lambda E: lam * E / (1 - R_b(E))  # resting drive as a function of E
dh = lambda E: (hfun(E + 1e-7) - hfun(E - 1e-7)) / 2e-7
Eg = np.linspace(1e-4, 5, 20001)
sgn = np.sign(dh(Eg))
idx = np.where(sgn[1:] != sgn[:-1])[0]
folds = [brentq(dh, Eg[i], Eg[i + 1]) for i in idx]
Ifold = [hfun(f) for f in folds]
check("E6-b", "route (b): exactly two folds of the resting curve; three rests between them",
      len(folds) == 2 and Ifold[1] < Ifold[0],
      f"fold E={folds[0]:.4f},{folds[1]:.4f}; I_up={Ifold[0]:.4f}, I_down={Ifold[1]:.4f}; matched point E={Ematch:.4f}")
Imid = 0.5 * (Ifold[0] + Ifold[1])
roots = []
Eg2 = np.linspace(1e-4, 5, 50001)
Fm = (1 - R_b(Eg2)) * Imid - lam * Eg2
roots = Eg2[np.where(np.sign(Fm[1:]) != np.sign(Fm[:-1]))[0]]
dRb = [(R_b(r + 1e-6) - R_b(r - 1e-6)) / 2e-6 for r in roots]
check("E6-c", "route (b): at a drive between the folds, three rests; the positive feedback is R falling with E (dR/dE<0) at the middle one",
      len(roots) == 3 and dRb[1] < 0, f"rests E={','.join(f'{r:.4f}' for r in roots)}; dR/dE there={','.join(f'{d:.3f}' for d in dRb)}")
ts, Iv, Ev = sweep_drive(R_b, 0.4, 2.2, 4000.0, 0.01)
up_E, up_I = Ev[:2001], Iv[:2001]
dn_E, dn_I = Ev[2000:], Iv[2000:]
jup = up_I[np.argmax(np.diff(up_E)) + 1]
jdn = dn_I[np.argmin(np.diff(dn_E)) + 1]
check("E6-d", "route (b): sweep up jumps at the upper fold, sweep down at the lower fold (hysteresis loop)",
      abs(jup - Ifold[0]) < 0.03 and abs(jdn - Ifold[1]) < 0.03 and jup > jdn + 0.1,
      f"jump up at I={jup:.4f} (fold {Ifold[0]:.4f}), jump down at I={jdn:.4f} (fold {Ifold[1]:.4f}), ramp 4000/leg")

# route (a): the records' return loop, one place one band
kapU, lamU = 1.0, 0.05
def rests_a(Rf, gam):
    """lit rests solve kapU(1-R)(gam - 1/R) = lamU E with gam R > 1."""
    Eg = np.linspace(1e-6, 0.999999, 200001) if Rf is not R_clos_E else np.logspace(-3, 4, 200001)
    Rv = Rf(Eg)
    with np.errstate(divide="ignore"):
        H = kapU * (1 - Rv) * (gam - 1 / Rv) - lamU * Eg
    H = np.where(gam * Rv > 1, H, -1.0)
    return Eg[np.where(np.sign(H[1:]) != np.sign(H[:-1]))[0]]
def gmin_a(Rf, lo, hi):
    f = lambda E: 1 / Rf(E) + lamU * E / (kapU * (1 - Rf(E)))
    r = minimize_scalar(f, bounds=(lo, hi), method="bounded", options={"xatol": 1e-12})
    return r.fun, r.x
R_lang = lambda E: np.asarray(E, dtype=float)
def R_clos_E(E):
    return R_of_E(np.asarray(E, dtype=float))
gL, EL = gmin_a(R_lang, 1e-6, 1 - 1e-9)
formula = 1 + 2 * np.sqrt(lamU / kapU)
nb = len(rests_a(R_lang, gL - 1e-3)); na = len(rests_a(R_lang, gL + 1e-3))
check("E6-e", "route (a), records' store (share = store): least gain with a lit state = 1 + 2 sqrt(lam/uptake)",
      abs(gL - formula) < 1e-9 and nb == 0 and na == 2,
      f"min={gL:.10f}, formula={formula:.10f}, at share {EL:.6f}=1/(1+sqrt(lam/k)); lit rests just below/above: {nb}/{na}")
# The factor of two against the approved one-band bound 1 + 2 sqrt(2 lam/kappa) (W-103 item 1), from the
# records' weights as the Lean files define them (RoundTheAxis.lean: vol n z = tri z * mid n z.1 / n^2,
# area n k = mid n k / n; ConeSwitch.lean: tri = 1/2 on the surface; ReplyConservation.lean: hearing =
# (1/area) * sum vol * cast).  On one band the one place is a surface place and both arms land on the band.
def one_band_hearing(p, tri, mid=Fr(7, 3), n=1):
    vol = tri * mid / n ** 2
    area = mid / n
    cast_down, cast_across = p, 1 - p          # both arms reach the one band
    return (vol * (cast_down + cast_across)) / area
hear = {p: one_band_hearing(p, Fr(1, 2)) for p in (Fr(0), Fr(1, 3), Fr(1, 2), Fr(1))}
hear_whole = {p: one_band_hearing(p, Fr(1)) for p in (Fr(0), Fr(1, 2), Fr(1))}
def gmin_family(c):
    """least gain of the one-place family gamma(R) = 1/R + c R/(1-R) (c = lam/uptake): exact at (1-R)/R = sqrt c."""
    s = Fr(float(c) ** 0.5).limit_denominator(1000)
    if s * s != c:          # not an exact square: no exact least gain to compare (the check then fails)
        return None, False
    Rm = 1 / (1 + s)
    g = 1 / Rm + c * Rm / (1 - Rm)
    near = min(1 / (Rm + d) + c * (Rm + d) / (1 - Rm - d) for d in (Fr(1, 1000), Fr(-1, 1000)))
    return g, near > g
okf2, msgf2 = True, []
for lk in (Fr(1, 8), Fr(1, 18), Fr(2, 25)):     # lam/kappa with 2 lam/kappa a square
    m = hear[Fr(1, 2)]
    g_half, mn1 = gmin_family(lk / m)           # uptake kappa * (hearing) = kappa/2
    g_appr = 1 + 2 * Fr(float(2 * lk) ** 0.5).limit_denominator(1000)
    okf2 &= g_half == g_appr and mn1
    msgf2.append(f"lam/kappa={lk}: least gain {g_half} = 1+2sqrt(2lam/kappa) = {g_appr}")
okf2 &= all(h == Fr(1, 2) for h in hear.values()) and all(h == 1 for h in hear_whole.values())
g_whole, _ = gmin_family(Fr(1, 4) / hear_whole[Fr(1, 2)])
okf2 &= g_whole == 2      # with a whole place, lam/kappa = 1/4 gives 1 + 2 sqrt(1/4) = 2, the bound 1 + 2 sqrt(lam/kappa)
check("E6-e2", "the factor of two: on one band the store counts arrivals per unit of surface, and the one place is a surface place counted as a half place, so it hears 1/2 of the sending at EVERY split; uptake kappa/2 gives 1+2sqrt(2lam/kappa); a whole place would give 1+2sqrt(lam/kappa) (exact Fractions)",
      okf2, "hearing at p=0,1/3,1/2,1: " + ",".join(str(h) for h in hear.values()) + "; whole place: " + ",".join(str(h) for h in hear_whole.values())
      + "; " + "; ".join(msgf2) + f"; whole place, lam/kappa=1/4: {g_whole}")
gC, EC = gmin_a(R_clos_E, 1e-2, 1e4)
nb = len(rests_a(R_clos_E, gC * (1 - 1e-4))); na = len(rests_a(R_clos_E, gC * (1 + 1e-4)))
check("E6-f", "PLAIN NUMBER OUTSIDE ANY MODEL (mixes the wave's reflected share into the records' amounts; not a route): least gain of the formula with R(E) from the closure, by minimisation and by root count",
      nb == 0 and na == 2, f"gamma_min={gC:.5f} at E={EC:.4f} (R={float(R_clos_E(EC)):.4f}); lit rests below/above: {nb}/{na}")

def sweep_gain(Rf, g0, g1, Tr, y0, tau=1.0, f=1e-8):
    gt = lambda t: g0 + (g1 - g0) * t / Tr
    def rhs(t, y):
        e, E = max(y[0], 0.0), max(y[1], 0.0)
        R = float(Rf(E)); b = R * e + f  # f: a tiny steady input standing for noise, so a lost stability shows
        return [(gt(t) * b / (1 + b) - e) / tau, kapU * (1 - R) * e - lamU * E]
    ts = np.linspace(0, Tr, 3001)
    sol = solve_ivp(rhs, (0, Tr), y0, t_eval=ts, rtol=1e-9, atol=1e-12, max_step=2.0)
    return np.array([gt(t) for t in ts]), sol.y[0], sol.y[1]
# down-sweep from lit, records' store: falls to silence near gamma_min
gv, ev, Ev = sweep_gain(R_lang, 3.0, 1.0, 40000.0, [3.0 - 1/0.9, 0.9])
gdrop = gv[np.argmax(ev < 1e-3)]
gv2, ev2, Ev2 = sweep_gain(R_lang, 1.0, 3.0, 40000.0, [1e-6, 0.0])
check("E6-g", "route (a) sweeps, records' store: down-sweep stays lit to gamma_min then drops; up-sweep from near silence never lights",
      abs(gdrop - gL) < 0.05 and np.max(ev2) < 1e-5, f"drop at gamma={gdrop:.4f} (gamma_min={gL:.4f}); max sending on up-sweep={np.max(ev2):.1e}")
# closed loop: background share R_b>0 so silence loses stability at gamma = 1/R_b
Rb0 = 0.25
R_off = lambda E: Rb0 + (1 - Rb0) * np.asarray(E, dtype=float)
gO, EO = gmin_a(R_off, 1e-9, 1 - 1e-9)
gvu, evu, _ = sweep_gain(R_off, 1.0, 6.0, 40000.0, [1e-6, 0.0])
gvd, evd, _ = sweep_gain(R_off, 6.0, 1.0, 40000.0, [evu[-1], _[-1]])
gup = gvu[np.argmax(evu > 0.5)]
gdn = gvd[np.argmax(evd < 1e-3)]
check("E6-h", "route (a) closed loop with background share 0.25: up-switch near 1/R_b = 4, down-switch near the fold",
      abs(gup - 1 / Rb0) < 0.2 and abs(gdn - gO) < 0.05 and gdn < gup - 1,
      f"up at gamma={gup:.3f} (1/R_b=4), down at gamma={gdn:.4f} (fold {gO:.4f})")
# no hardening: constant share -> one lit rest (no memory)
Rc0 = 0.4
lit = []
for gam in (3.0, 5.0, 8.0):
    e_ = gam - 1 / Rc0
    lit.append(e_)
nroots = []
for gam in (3.0, 5.0, 8.0):
    eg = np.linspace(1e-6, 20, 200001)
    H = gam * Rc0 * eg / (1 + Rc0 * eg) - eg
    nroots.append(int(np.sum(np.sign(H[1:]) != np.sign(H[:-1]))))
neg("E6a", "route (a) multistability without hardening (constant share 0.4)", all(n == 1 for n in nroots),
    f"one lit rest e=gamma-1/R at each gamma; root counts {nroots}; no second lit state, no fold")

# E7 ------------------------------------------------------------------------------------
def lattice(n):
    sq = [(i, j) for i in range(n) for j in range(n)]
    reg = [(i, j) for i in range(n) for j in range(n) if j <= i]
    si = {p: k for k, p in enumerate(sq)}; ri = {p: k for k, p in enumerate(reg)}
    eta = np.zeros((n * n, n * n))
    for (i, j) in sq:
        eta[si[(j, i)], si[(i, j)]] = 1
    F = np.zeros((len(reg), n * n))  # fold onto the outside: a place receives itself plus its mirror image
    for (i, j) in sq:
        F[ri[(max(i, j), min(i, j))], si[(i, j)]] += 2 if i == j else 1  # surface place: itself plus its own mirror image
    w = np.array([0.5 if i == j else 1.0 for (i, j) in reg])  # surface places as half places
    return sq, reg, si, ri, eta, F, np.diag(w)
okall = True; info = []
for n in (3, 5, 8):
    sq, reg, si, ri, eta, F, Wm = lattice(n)
    U = F.T @ Wm  # adjoint of F for the half-place inner product on the outside
    I_s, I_r = np.eye(n * n), np.eye(len(reg))
    a1 = np.allclose(U @ F, I_s + eta, atol=0); a2 = np.allclose(F @ U, 2 * I_r, atol=0)
    # the same with the plain transpose after scaling the surface places by sqrt(2)
    Ft = np.sqrt(Wm) @ F  # unweighted form: surface entries sqrt(2)
    a3 = np.allclose(Ft.T @ Ft, I_s + eta, atol=1e-14) and np.allclose(Ft @ Ft.T, 2 * I_r, atol=1e-14)
    N = (I_s + eta) / np.sqrt(2)
    a4 = np.allclose(N @ N, I_s + eta, atol=1e-14) and np.allclose(eta @ N, N, atol=1e-14) and np.allclose(N @ eta, N, atol=1e-14) and np.allclose(eta @ eta, I_s)
    ev = np.sort(np.linalg.eigvalsh(N))
    nz = int(np.sum(np.abs(ev) < 1e-12)); ns = int(np.sum(np.abs(ev - np.sqrt(2)) < 1e-12))
    a5 = nz == n * (n - 1) // 2 and ns == n * (n + 1) // 2 and np.linalg.matrix_rank(N) < n * n
    okall &= a1 and a2 and a3 and a4 and a5
    info.append(f"n={n}: UF=1+eta {a1}, FU=2 {a2}, sqrt2-transpose form {a3}, fusion {a4}, spec(N): {ns}x sqrt2, {nz}x 0")
check("E7-a", "fold algebra on the lattice: UF = 1+eta, FU = 2, N N = 1+eta, eta N = N eta = N, eta eta = 1, N singular",
      okall, "; ".join(info))
# which identities need the half-place weight: without it (plain transpose as the unfolding) UF = 1+eta and
# FU = 2 FAIL, with the exact defects F^T F = 1 + eta + 2 P_surface and F F^T = 2 + 2 P_surface
ok_w, info_w = True, []
for n in (1, 2, 3, 5, 8):
    sq, reg, si, ri, eta, F, Wm = lattice(n)
    I_s, I_r = np.eye(n * n), np.eye(len(reg))
    Ps = np.diag([1.0 if i == j else 0.0 for (i, j) in sq])
    Pr = np.diag([1.0 if i == j else 0.0 for (i, j) in reg])
    UF0, FU0 = F.T @ F, F @ F.T
    fails = (not np.allclose(UF0, I_s + eta)) and (not np.allclose(FU0, 2 * I_r))
    exact_defect = np.array_equal(UF0, I_s + eta + 2 * Ps) and np.array_equal(FU0, 2 * I_r + 2 * Pr)
    ok_w &= fails and exact_defect
    info_w.append(f"n={n}: both fail {fails}, defects exact {exact_defect}")
check("E7-a2", "without the half-place weight unfolding is not the transpose of folding: U F = 1+eta and F U = 2 fail (defects 2 P_surface exactly)",
      ok_w, "; ".join(info_w))
# N = (1+eta)/sqrt2 squares to 1+eta for ANY operation that undoes itself, on any space: the identity carries
# no information about the cone (random permutation involutions and random non-orthogonal involutions)
rng7 = np.random.default_rng(7)
ok_any, worst_any = True, 0.0
for dim in (2, 5, 9, 16):
    perm = np.arange(dim); idx = rng7.permutation(dim)
    for a_, b_ in zip(idx[0::2][: dim // 3], idx[1::2][: dim // 3]):
        perm[a_], perm[b_] = b_, a_
    P_inv = np.eye(dim)[perm]
    k_ = dim // 2
    Smat = rng7.normal(size=(dim, dim)) + dim * np.eye(dim)
    J_inv = Smat @ np.diag([1.0] * k_ + [-1.0] * (dim - k_)) @ np.linalg.inv(Smat)   # J J = 1, J not a mirror
    for J in (P_inv, J_inv):
        assert np.allclose(J @ J, np.eye(dim))
        Nn = (np.eye(dim) + J) / np.sqrt(2)
        d_ = max(np.max(np.abs(Nn @ Nn - (np.eye(dim) + J))), np.max(np.abs(J @ Nn - Nn)), np.max(np.abs(Nn @ J - Nn)))
        worst_any = max(worst_any, d_ / max(1.0, np.max(np.abs(J))))
ok_any = worst_any < 1e-10
check("E7-g", "N = (1+eta)/sqrt2 gives N N = 1+eta, eta N = N eta = N for ANY involution eta (8 random involutions on spaces of size 2..16, half of them not permutations): no information about the cone",
      ok_any, f"max scaled residual {worst_any:.1e}, tol 1e-10")
# representation of the Ising fusion ring: check all products in the basis {1, psi, sigma} -> {I, eta, N}
n = 4; sq, reg, si, ri, eta, F, Wm = lattice(n); I_s = np.eye(n * n); N = (I_s + eta) / np.sqrt(2)
rep = {"1": I_s, "p": eta, "s": N}
table = {("1", "1"): {"1": 1}, ("1", "p"): {"p": 1}, ("1", "s"): {"s": 1}, ("p", "1"): {"p": 1}, ("p", "p"): {"1": 1},
         ("p", "s"): {"s": 1}, ("s", "1"): {"s": 1}, ("s", "p"): {"s": 1}, ("s", "s"): {"1": 1, "p": 1}}
okr = all(np.allclose(rep[a] @ rep[b], sum(c * rep[k] for k, c in table[(a, b)].items()), atol=1e-14) for (a, b) in table)
# characters: mirror-even (psi=1, sigma=sqrt2) and mirror-odd (psi=-1, sigma=0); the third character (1,-sqrt2) is absent
evN = np.linalg.eigvalsh(N)
check("E7-b", "{1, eta, N} is a representation of the Ising fusion ring (all 9 products); characters (1,sqrt2) on mirror-even, (-1,0) on mirror-odd; (1,-sqrt2) absent",
      okr and np.min(evN) > -1e-12, f"min eigenvalue of N={np.min(evN):.1e}")
# landing and the even-split return are mirror-even
land = np.zeros((n, n * n))
for (i, j) in sq:
    land[i, si[(i, j)]] += 0.5; land[j, si[(i, j)]] += 0.5
rng = np.random.default_rng(1)
S = rng.random(n)
ret = np.array([(S[i] + S[j]) / 2 for (i, j) in sq])
odd = rng.random(n * n); odd = odd - eta @ odd
check("E7-c", "two-point landing at an even split satisfies landing.eta = landing (blind to mirror-odd patterns); the even-split return (S_i+S_j)/2 is mirror-even, N ret = sqrt2 ret",
      np.allclose(land @ eta, land) and np.allclose(land @ odd, 0) and np.allclose(N @ ret, np.sqrt(2) * ret),
      f"|landing(odd)|={np.max(np.abs(land@odd)):.1e}")
neg("E7", "N has an inverse", np.linalg.matrix_rank(N) == n * (n + 1) // 2 < n * n,
    f"rank N={np.linalg.matrix_rank(N)} of {n*n}; kernel = mirror-odd patterns")

# scattering matrix of a lossless layer
kout, kin, L = 1.0, 2.0, 0.5
X = span(L, kout)
Rl, Tl, _, A, B = scatter(epstein_k2(kout, kin, L), kout, kin, -X, X)
r = B / A; t = np.sqrt(kin / kout) / A
# incidence from the interior side: integrate forward from the exterior side with only exp(-i kout x)
def scatter_right(k2, kL, kR, xL, xR):
    psi0 = np.exp(-1j * kL * xL); dpsi0 = -1j * kL * psi0
    def rhs(x, y):
        p = y[0] + 1j * y[1]; dp = y[2] + 1j * y[3]; ddp = -k2(x) * p
        return [dp.real, dp.imag, ddp.real, ddp.imag]
    sol = solve_ivp(rhs, (xL, xR), [psi0.real, psi0.imag, dpsi0.real, dpsi0.imag], method="DOP853", rtol=1e-11, atol=1e-13)
    y = sol.y[:, -1]; p = y[0] + 1j * y[1]; dp = y[2] + 1j * y[3]
    Cp = 0.5 * (p + dp / (1j * kR)) * np.exp(-1j * kR * xR)   # outgoing (reflected) to the right
    Dm = 0.5 * (p - dp / (1j * kR)) * np.exp(1j * kR * xR)    # incoming from the right
    return Cp / Dm, np.sqrt(kL / kR) * 1.0 / Dm
rp, tp = scatter_right(epstein_k2(kout, kin, L), kout, kin, -X, X)
Smat = np.array([[r, tp], [t, rp]])
uni = np.max(np.abs(Smat.conj().T @ Smat - np.eye(2)))
check("E7-d", "lossless layer: full scattering matrix (flux-normalised) is unitary; exterior-only map is multiplication by r with |r|<1",
      uni < 1e-8 and abs(r) < 1 and abs(abs(r) ** 2 + abs(t) ** 2 - 1) < 1e-8,
      f"|S^H S - 1|={uni:.1e}, |r|={abs(r):.6f}, |t|^2={abs(t)**2:.6f}")
# stacks: slab = up-layer at 0, down-layer at D
def slab_k2(D):
    def k2(x):
        return kout ** 2 + (kin ** 2 - kout ** 2) * (sig(x, L) - sig(x - D, L))
    return k2
Rst = []
Ds = np.linspace(8.0, 8.0 + np.pi / kin, 41)
for D in Ds:
    Rst.append(scatter(slab_k2(D), kout, kout, -X, D + X)[0])
Rst = np.array(Rst)
R1 = R_epstein(kin, kout, L)
neg("E7s", "stacked layers' reflection is a function of the two layers' reflections (as a composition law would need)",
    Rst.max() - Rst.min() > 0.5 * R1 and Rst.min() < 1e-3 and Rst.max() > 2 * R1,
    f"single-layer R={R1:.5f}; slab R ranges {Rst.min():.2e}..{Rst.max():.5f} as separation D varies over half a wavelength")
# transfer matrices compose (a group): plane-wave basis about a common origin
def transfer(k2, kL, kR, xL, xR):
    cols = []
    for (a0, b0) in ((1.0, 0.0), (0.0, 1.0)):
        p0 = a0 * np.exp(1j * kL * xL) + b0 * np.exp(-1j * kL * xL)
        dp0 = 1j * kL * (a0 * np.exp(1j * kL * xL) - b0 * np.exp(-1j * kL * xL))
        def rhs(x, y):
            p = y[0] + 1j * y[1]; dp = y[2] + 1j * y[3]; ddp = -k2(x) * p
            return [dp.real, dp.imag, ddp.real, ddp.imag]
        sol = solve_ivp(rhs, (xL, xR), [p0.real, p0.imag, dp0.real, dp0.imag], method="DOP853", rtol=1e-11, atol=1e-13)
        y = sol.y[:, -1]; p = y[0] + 1j * y[1]; dp = y[2] + 1j * y[3]
        cols.append([0.5 * (p + dp / (1j * kR)) * np.exp(-1j * kR * xR), 0.5 * (p - dp / (1j * kR)) * np.exp(1j * kR * xR)])
    return np.array(cols).T
D = 9.0
M1 = transfer(epstein_k2(kout, kin, L), kout, kin, -X, D / 2)
k2down = lambda x: kout ** 2 + (kin ** 2 - kout ** 2) * (1 - sig(x - D, L))
M2 = transfer(k2down, kin, kout, D / 2, D + X)
M12 = transfer(slab_k2(D), kout, kout, -X, D + X)
comp = np.max(np.abs(M2 @ M1 - M12)) / np.max(np.abs(M12))
detok = abs(np.linalg.det(M1) - kout / kin) < 1e-8
check("E7-e", "transfer matrices compose: M(stack) = M(layer2) M(layer1), det M1 = k_out/k_in (invertible)",
      comp < 1e-7 and detok, f"rel |M2M1-M12|={comp:.1e}, det M1={np.linalg.det(M1):.8f} vs {kout/kin:.8f}")
# the reflected share alone is many-to-one: two different interiors, same R
kin2 = 3.0
L2 = brentq(lambda Lx: R_epstein(kin2, kout, Lx) - R_epstein(kin, kout, L), 0.01, 5.0)
Rn_a = scatter(epstein_k2(kout, kin, L), kout, kin, -X, X)[0]
X2 = span(L2, kout)
Rn_b = scatter(epstein_k2(kout, kin2, L2), kout, kin2, -X2, X2)[0]
check("E7-f", "reflected share is many-to-one: (k_in=2, L=0.5) and (k_in=3, L=L2) give the same R (by integration)",
      abs(Rn_a - Rn_b) < 1e-8, f"L2={L2:.6f}, R={Rn_a:.8f} vs {Rn_b:.8f}")

# ---------------------------------------------------------------------------------------
npass, ntot = sum(RESULTS), len(RESULTS)
print(f"runtime {time.time()-T0:.1f} s")
print(f"SUMMARY Part A (T2a): {npass}/{ntot} checks passed")
sys.exit(0 if npass == ntot else 1)
