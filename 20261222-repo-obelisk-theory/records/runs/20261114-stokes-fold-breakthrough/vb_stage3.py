"""Stage 3 checks: the fold of the cone's volume onto a hemisphere, its kernel and what it loses,
and a fold coordinate that comes out of a drift toward the boundary instead of being prescribed.

tracker #225. Agent-written, 2026-11-14. The drift-and-spread column law is a candidate; the
checks show its arithmetic is right, nothing more.

Coordinates on the cone of base radius R and height R: q in [0,1] is the distance from the axis
over R, theta the angle round the axis, w in [0,1] the height within the vertical column over
(q, theta), which has length R(1-q). w = 1 is the slanted surface.
"""
from __future__ import annotations

import math
import random
from fractions import Fraction as Fr

import numpy as np
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

from vb_common import gauss_legendre, langevin, rank_exact

SUPPORTS_ONLY = True


# --------------------------------------------------------------------------------------------
# the two meridian maps (q -> polar angle on the hemisphere), each with its derivative
# --------------------------------------------------------------------------------------------
def alpha_lin(q):
    return math.pi * q / 2


def dalpha_lin(q):
    return math.pi / 2


def _ea_parts(q):
    c = (1 - q) ** 2 * (1 + 2 * q)                       # cos(alpha)
    s = q * math.sqrt(max((3 - 2 * q) * (2 - q * q * (3 - 2 * q)), 0.0))   # sin(alpha), written to avoid cancellation
    return c, s


def alpha_ea(q):
    c, s = _ea_parts(q)
    return math.atan2(s, c)


def dalpha_ea(q):
    c, s = _ea_parts(q)
    if q < 1e-9:
        return math.sqrt(6.0)
    return 6 * q * (1 - q) / s


MAPS = {"linear": (alpha_lin, dalpha_lin), "equal-area": (alpha_ea, dalpha_ea)}


# independent geometry: the fold map in Cartesian coordinates (no claimed formula used)
def fold_point(q, th, w, lam, alpha, R=1.0):
    a = alpha(q)
    s = R * ((1 - lam) * q + lam * math.sin(a))
    z = R * ((1 - lam) * (1 - q) * w + lam * math.cos(a))
    return np.array([s * math.cos(th), s * math.sin(th), z])


def rho0_fn(q, th, w, c=1.0):
    return c * (1 + 0.5 * np.cos(th)) * np.exp(-q) * (1 + w ** 2)


def fbar(q):                                            # column average of exp(-q)(1+w^2) over w
    return math.exp(-q) * (1 + 1.0 / 3.0)


# --------------------------------------------------------------------------------------------
# the column law, discretised (finite volumes with exponentially fitted fluxes; D = 1, length 1)
# --------------------------------------------------------------------------------------------
def bern(x):
    return 1.0 if abs(x) < 1e-12 else x / math.expm1(x)


def column_generator(N, Pe):
    h = 1.0 / N
    P = Pe * h
    up, dn = bern(-P) / h ** 2, bern(P) / h ** 2        # rate i -> i+1 and i+1 -> i
    A = np.zeros((N, N))
    for i in range(N - 1):
        A[i, i] -= up; A[i + 1, i] += up
        A[i + 1, i + 1] -= dn; A[i, i + 1] += dn
    return A


def lam_eff(rho):
    N = len(rho)
    w = (np.arange(N) + 0.5) / N
    return 2 * float(np.sum(w * rho) / np.sum(rho)) - 1


# --------------------------------------------------------------------------------------------
# the claimed formulas of stage 3
# --------------------------------------------------------------------------------------------
def install(F):
    F.dV0 = lambda q, R: R ** 3 * q * (1 - q)                              # volume per dq dtheta dw
    F.cone_volume = lambda R: math.pi * R ** 3 / 3

    def jac(q, lam, alpha, dalpha, R=1.0):
        """Volume per dq dtheta dw of the folded cone at fold parameter lam."""
        a = alpha(q)
        s = R * ((1 - lam) * q + lam * math.sin(a))
        ds = R * ((1 - lam) + lam * dalpha(q) * math.cos(a))
        return s * ds * R * (1 - lam) * (1 - q)

    F.jac = jac
    F.sigma = lambda q, rb, R, alpha, dalpha: R * q * (1 - q) * rb / (math.sin(alpha(q)) * dalpha(q))
    F.sigma_lin = lambda q, rb, R: R * q * (1 - q) * rb / ((math.pi / 2) * math.sin(math.pi * q / 2))
    F.sigma_ea = lambda rb, R: R * rb / 6
    F.ea_cos = lambda q: (1 - q) ** 2 * (1 + 2 * q)                        # the map that sends level to level
    F.sigma_pole_lin = lambda R: 4 * R / math.pi ** 2                      # linear map, level density, at the pole
    F.fold_loss = lambda pXY: _cond_entropy(pXY)                           # bits lost = H(X | Y)
    # the column
    F.lam_of_pe = lambda Pe: langevin(Pe / 2)
    F.gap = lambda Pe, n=1: (n * math.pi) ** 2 + Pe ** 2 / 4               # rates of the column's modes (D = 1)

    def Phi(b):
        """Distance (relative entropy, nats) of the profile exp(b w) from the level one; written to stay finite for large b."""
        if abs(b) < 1e-5:
            return b * b / 24
        return b * math.exp(-b) / (-math.expm1(-b)) - 1 - math.log1p(-math.exp(-b)) + math.log(b)

    F.Phi = Phi
    F.layer_work = lambda lam: math.log(1 / (1 - lam))                     # level layer of thickness 1 - lam
    F.unfolded_asym = lambda x: (2 / math.e) * math.exp(-x)               # 1 - lam at stored work x (large x)
    F.fold_threshold = lambda: 6.0                                         # slope dPe/dlam at lam = 0 for a fold from rest
    F.onset_coeff = lambda: 5.0 / 3.0                                      # lam^2 ~ coeff * (gI/6 - 1) just above

    def steep_threshold():
        """Pe = I lam^2: with x = I lam^2/2 a resting fold needs sqrt(I/2) L(x)/sqrt(x) = 1, so the least drive is
        I_c = 2/max_x (L(x)^2/x), reached at lam_c = L(x*)."""
        res = minimize_scalar(lambda x: -langevin(x) / math.sqrt(x), bounds=(0.5, 8.0), method="bounded", options={"xatol": 1e-12})
        return 2.0 / res.fun ** 2, langevin(res.x)

    F.steep_threshold = steep_threshold
    F.w1_identity = lambda w1: 1 - 2 * w1


def _cond_entropy(pXY):
    """H(X|Y) in bits for a dict {y: [p(x) for x in the fibre of y]}."""
    out = 0.0
    for fibre in pXY.values():
        py = sum(fibre)
        for p in fibre:
            if p > 0:
                out -= p * math.log2(p / py)
    return out


# --------------------------------------------------------------------------------------------
# checks
# --------------------------------------------------------------------------------------------
def c_jacobian(F, rec):
    rng = np.random.default_rng(22531)
    worst = 0.0
    for name, (al, dal) in MAPS.items():
        for _ in range(150):
            q, th, w, lam = rng.uniform(0.02, 0.98), rng.uniform(0, 6.28), rng.uniform(0.02, 0.98), rng.uniform(0, 0.97)
            e = 1e-6
            cols = []
            for k in range(3):
                d = [0, 0, 0]; d[k] = e
                cols.append((fold_point(q + d[0], th + d[1], w + d[2], lam, al) - fold_point(q - d[0], th - d[1], w - d[2], lam, al)) / (2 * e))
            det = abs(np.linalg.det(np.stack(cols, axis=1)))
            worst = max(worst, abs(det - F.jac(q, lam, al, dal)) / det)
    # the cone's own volume from the claimed volume element
    x, wq = gauss_legendre(40)
    vol = 2 * math.pi * sum(wi * F.dV0(xi, 1.7) for xi, wi in zip(x, wq))
    rec.check("S3-01", worst < 1e-6 and abs(vol - F.cone_volume(1.7)) < 1e-12 and abs(F.jac(0.37, 0.0, alpha_lin, dalpha_lin, 1.7) - F.dV0(0.37, 1.7)) < 1e-12,
              f"volume element of the folded cone against a numerical Jacobian determinant, 300 points, both meridian maps; worst relative {worst:.1e}; "
              f"cone volume pi R^3/3 from R^3 q(1-q)")


def _mass_physical(F, lam, al, dal, c, qmax=1.0):
    """Amount of rho_lam = rho0/J_lam in the image of {q < qmax}, integrated in physical (s, z) coordinates."""
    sfun = lambda q: (1 - lam) * q + lam * math.sin(al(q))

    def g(s):
        q = brentq(lambda qq: sfun(qq) - s, 0.0, 1.0, xtol=1e-15)
        Jl = F.jac(q, lam, al, dal) / (q * (1 - q)) if 0 < q < 1 else float("nan")    # volume ratio dV_lam / dV_0
        thick = (1 - lam) * (1 - q)                                                  # vertical extent of the shell here
        return s * thick * c * fbar(q) / Jl                                           # s ds times the z-integral of rho0/J

    val, _ = quad(g, 0.0, sfun(qmax), epsabs=1e-13, epsrel=1e-12, limit=400)
    return 2 * math.pi * val                                                          # the angle integral of (1 + cos/2) is 2 pi


def c_mass(F, rec):
    worst = 0.0
    for name, (al, dal) in MAPS.items():
        for c in (0.8, 1.0, 3.7):
            for qmax in (1.0, 0.5):
                m0, _ = quad(lambda q: q * (1 - q) * c * fbar(q), 0, qmax, epsabs=1e-14)
                m0 *= 2 * math.pi
                for lam in (0.2, 0.5, 0.9, 0.99):
                    worst = max(worst, abs(_mass_physical(F, lam, al, dal, c, qmax) / m0 - 1))
    rec.check("S3-02", worst < 1e-8,
              f"amount is conserved: rho0/J integrated in physical coordinates over the folded cone (and over the part inside q < 1/2) "
              f"equals the starting amount, for a density that is not level, three overall factors (0.8, 1, 3.7), four fold parameters, both maps; worst {worst:.1e}")


def _push_integral(phi, lam, al, c=1.0, nq=80, nth=24, nw=24):
    """Integral of phi against the pushed measure, straight from the definition of a pushforward."""
    xq, wq = gauss_legendre(nq); xw, ww = gauss_legendre(nw)
    th = 2 * math.pi * np.arange(nth) / nth
    tot = 0.0
    for q, wqi in zip(xq, wq):
        a = al(q)
        s = (1 - lam) * q + lam * math.sin(a)
        for w, wwi in zip(xw, ww):
            z = (1 - lam) * (1 - q) * w + lam * math.cos(a)
            vals = phi(s * np.cos(th), s * np.sin(th), z) * rho0_fn(q, th, w, c)
            tot += wqi * wwi * (2 * math.pi / nth) * float(np.sum(vals)) * q * (1 - q)
    return tot


def _surface_integral(F, phi, al, dal, sig, c=1.0, nq=80, nth=24):
    xq, wq = gauss_legendre(nq)
    th = 2 * math.pi * np.arange(nth) / nth
    tot = 0.0
    for q, wqi in zip(xq, wq):
        a = al(q)
        rb = c * (1 + 0.5 * np.cos(th)) * fbar(q)                                    # column average at each angle
        sigma = np.array([sig(q, r) for r in rb])
        area = math.sin(a) * dal(q)                                                   # hemisphere area per dq dtheta (R = 1)
        vals = phi(math.sin(a) * np.cos(th), math.sin(a) * np.sin(th), math.cos(a)) * sigma
        tot += wqi * (2 * math.pi / nth) * float(np.sum(vals)) * area
    return tot


PHIS = [lambda x, y, z: z + 0 * x,
        lambda x, y, z: x * (1 + z),
        lambda x, y, z: np.exp(-((z - 0.6) / 0.1) ** 2) + 0 * x,
        lambda x, y, z: np.cos(3 * x) * np.exp(-z) + y ** 2]


def c_limit(F, rec):
    worst, rates_ok = 0.0, True
    for name, (al, dal) in MAPS.items():
        sig_general = lambda q, r: F.sigma(q, r, 1.0, al, dal)
        sig_closed = (lambda q, r: F.sigma_lin(q, r, 1.0)) if name == "linear" else (lambda q, r: F.sigma_ea(r, 1.0))
        for phi in PHIS:
            target = _push_integral(phi, 1.0, al)                                     # all of each column on one point
            worst = max(worst, abs(_surface_integral(F, phi, al, dal, sig_general) - target),
                        abs(_surface_integral(F, phi, al, dal, sig_closed) - target))
            errs = [abs(_push_integral(phi, lam, al) - target) for lam in (0.9, 0.99, 0.999)]
            # each tenfold step toward 1 cuts the distance tenfold (measured ratios 0.077 to 0.101, then 0.097 to 0.100)
            rates_ok &= 0.07 < errs[1] / errs[0] < 0.11 and 0.095 < errs[2] / errs[1] < 0.105
    rec.check("S3-03", worst < 1e-9 and rates_ok,
              f"limit of the fold: the pushed measure tends to the surface density sigma = R q(1-q) (column average)/(sin(alpha) alpha') "
              f"on the hemisphere, tested against four functions, both maps, general and closed forms; worst {worst:.1e}; "
              f"the distance shrinks in proportion to 1 - lambda")


def c_level(F, rec):
    ok = True
    # the map that sends a level cone to a level hemisphere
    for q in np.linspace(0.01, 0.99, 50):
        e = 1e-6
        num = (alpha_ea(q + e) - alpha_ea(q - e)) / (2 * e)
        ok &= abs(num - dalpha_ea(q)) < 1e-6
        ok &= abs(math.cos(alpha_ea(q)) - F.ea_cos(q)) < 1e-12
        ok &= abs(math.sin(alpha_ea(q)) * dalpha_ea(q) - 6 * q * (1 - q)) < 1e-9
        ok &= abs(F.sigma(q, 1.0, 1.0, alpha_ea, dalpha_ea) - F.sigma_ea(1.0, 1.0)) < 1e-9      # level stays level
    ok &= abs(alpha_ea(0.0)) < 1e-12 and abs(alpha_ea(1.0) - math.pi / 2) < 1e-12
    # under the linear map a level cone is not level on the hemisphere
    s_lin = [F.sigma_lin(q, 1.0, 1.0) for q in (1e-6, 0.5, 1 - 1e-6)]
    ok &= abs(s_lin[0] - F.sigma_pole_lin(1.0)) < 1e-6 and s_lin[2] < 1e-5 and s_lin[1] < s_lin[0]
    # both carry the whole amount
    for name, (al, dal) in MAPS.items():
        tot, _ = quad(lambda q: F.sigma(q, 1.0, 1.0, al, dal) * math.sin(al(q)) * dal(q), 0, 1, epsabs=1e-13)
        ok &= abs(2 * math.pi * tot - F.cone_volume(1.0)) < 1e-10
    rec.check("S3-04", ok, "cos(alpha) = (1-q)^2 (1+2q) sends a level cone to a level hemisphere (sigma = R rho/6) and is the map with "
                           "sin(alpha) alpha' = 6q(1-q); under alpha = pi q/2 a level cone gives 4R rho/pi^2 at the pole and 0 at the rim; "
                           "both carry the whole amount")


def c_kernel(F, rec):
    prng = random.Random(22535)
    nq, nth, nw = 3, 2, 4
    ok = True
    rows_lin, rows_ea = [], []
    for iq in range(nq):
        for it in range(nth):
            r1, r2 = [0] * (nq * nth * nw), [0] * (nq * nth * nw)
            m1, m2 = Fr(prng.randint(1, 9), 7), Fr(prng.randint(1, 9), 5)        # two different positive multipliers per column
            for iw in range(nw):
                r1[(iq * nth + it) * nw + iw] = m1
                r2[(iq * nth + it) * nw + iw] = m2
            rows_lin.append(r1); rows_ea.append(r2)
    ncol = nq * nth * nw
    ok &= rank_exact(rows_lin) == nq * nth                                   # onto: every surface density is a fold
    ok &= rank_exact(rows_lin + rows_ea) == nq * nth                         # same kernel whatever the meridian map
    for _ in range(50):                                                       # in the kernel iff every column sums to zero
        d = [Fr(prng.randint(-9, 9)) for _ in range(ncol)]
        col_sums = [sum(d[c * nw:(c + 1) * nw]) for c in range(nq * nth)]
        in_ker = all(sum(a * b for a, b in zip(row, d)) == 0 for row in rows_lin)
        ok &= in_ker == all(x == 0 for x in col_sums)
        for c in range(nq * nth):                                             # remove the column means: lands in the kernel
            mean = col_sums[c] / nw
            for iw in range(nw):
                d[c * nw + iw] -= mean
        ok &= all(sum(a * b for a, b in zip(row, d)) == 0 for row in rows_lin)
    rec.check("S3-05", ok, f"exact, a {nq}x{nth}x{nw} grid: the fold is onto; its kernel has dimension {ncol - nq * nth} = columns x (depth cells - 1), "
                           f"is exactly the patterns whose every column sums to zero, and does not depend on the meridian map")


def c_information(F, rec):
    rng = np.random.default_rng(22536)
    worst, ok = 0.0, True
    H = lambda ps: -sum(p * math.log2(p) for p in ps if p > 0)
    for _ in range(200):
        ny = int(rng.integers(2, 6))
        sizes = [2] * ny if rng.random() < 0.5 else [int(rng.integers(1, 6)) for _ in range(ny)]
        raw = [rng.random(k) for k in sizes]
        tot = sum(float(r.sum()) for r in raw)
        pXY = {y: list(r / tot) for y, r in enumerate(raw)}
        hx = H([p for f in pXY.values() for p in f]); hy = H([sum(f) for f in pXY.values()])
        loss = F.fold_loss(pXY)
        worst = max(worst, abs(hx - hy - loss))
        if all(k == 2 for k in sizes):
            ok &= loss <= 1 + 1e-12
    even = {y: [0.125, 0.125] for y in range(4)}                              # a 2-to-1 fold with equal halves loses exactly one bit
    ok &= abs(F.fold_loss(even) - 1) < 1e-12
    ok &= F.fold_loss({y: [0.2, 0.05] for y in range(4)}) < 1 - 1e-3
    ok &= abs(F.fold_loss({y: [0.25] for y in range(4)})) < 1e-15            # nothing folded together, nothing lost
    # the chain rule for the distance to a reference: what the fold keeps plus what it erases
    for _ in range(100):
        p = rng.random((5, 4)); p /= p.sum(); u = rng.random((5, 4)); u /= u.sum()
        D = lambda a, b: float(np.sum(a * np.log(a / b)))
        py, uy = p.sum(1), u.sum(1)
        erased = sum(py[y] * D(p[y] / py[y], u[y] / uy[y]) for y in range(5))
        worst = max(worst, abs(D(p, u) - D(py, uy) - erased))
    # the column's distance to level: closed forms
    for b in (0.3, 2.0, 9.0, 40.0):
        num, _ = quad(lambda w: (b * math.exp(b * (w - 1)) / (-math.expm1(-b))) * math.log(b * math.exp(b * (w - 1)) / (-math.expm1(-b))), 0, 1, epsabs=1e-13)
        worst = max(worst, abs(num - F.Phi(b)))
    for lam in (0.1, 0.5, 0.9):
        worst = max(worst, abs(math.log(1 / (1 - lam)) - F.layer_work(lam)))
    rec.check("S3-06", ok and worst < 1e-9,
              f"what a fold loses is H(X|Y): H(X) = H(Y) + H(X|Y) on 200 random folds; a 2-to-1 fold loses at most one bit, exactly one when the two "
              f"halves are equally likely; distance to a reference = kept + erased; column distances to level in closed form; worst {worst:.1e}")


def c_column(F, rec):
    worst_lam, worst_gap, worst_eig, worst_flux = 0.0, 0.0, 0.0, 0.0
    for Pe in (0.5, 3.0, 12.0, 40.0):
        num, _ = quad(lambda w: w * Pe * math.exp(Pe * (w - 1)) / (-math.expm1(-Pe)), 0, 1, epsabs=1e-14)
        worst_lam = max(worst_lam, abs((2 * num - 1) - F.lam_of_pe(Pe)))
        # the exponential profile carries no flux, and the modes have the claimed rates
        for n in (1, 2, 3):
            k = n * math.pi
            psi = lambda w: math.exp(Pe * w / 2) * (math.cos(k * w) + Pe / (2 * k) * math.sin(k * w))
            e = 1e-4
            for w in (0.2, 0.5, 0.8):
                d1 = (psi(w + e) - psi(w - e)) / (2 * e); d2 = (psi(w + e) - 2 * psi(w) + psi(w - e)) / e ** 2
                worst_eig = max(worst_eig, abs((d2 - Pe * d1) / psi(w) + F.gap(Pe, n)) / F.gap(Pe, n))
            for w in (0.0, 1.0):                                               # no flux through either end
                d1 = (psi(w + e) - psi(w - e)) / (2 * e)
                worst_flux = max(worst_flux, abs(d1 - Pe * psi(w)) / (abs(Pe * psi(w)) + 1))
    for Pe in (0.5, 3.0, 12.0):
        ev = np.sort(np.linalg.eigvals(column_generator(400, Pe)).real)[::-1]
        worst_gap = max(worst_gap, abs(ev[0]), abs(-ev[1] - F.gap(Pe, 1)) / F.gap(Pe, 1), abs(-ev[2] - F.gap(Pe, 2)) / F.gap(Pe, 2))
    tail = [(1 - F.lam_of_pe(Pe)) * Pe / 2 for Pe in (50, 200, 800)]
    rec.check("S3-07", worst_lam < 1e-12 and worst_eig < 1e-5 and worst_flux < 1e-5 and worst_gap < 2e-3 and all(abs(t - 1) < 1e-9 for t in tail)
              and all(F.lam_of_pe(Pe) < 1 for Pe in (1, 10, 100, 1e4)),
              f"column at rest: fold coordinate = coth(Pe/2) - 2/Pe ({worst_lam:.1e}), below 1 at every finite push, 1 - lambda -> 2/Pe; "
              f"modes fade at rates (n pi)^2 + Pe^2/4 (formula {worst_eig:.1e}, ends {worst_flux:.1e}, discretised operator {worst_gap:.1e})")


def _run_column(pe_of_state, rho0, tmax, N=120, nt=200):
    """Integrate the column with a push that may depend on the state."""
    A_cache = {}

    def rhs(t, rho):
        Pe = pe_of_state(t, rho)
        key = round(Pe, 9)
        if key not in A_cache:
            if len(A_cache) > 4000:
                A_cache.clear()
            A_cache[key] = column_generator(N, Pe)
        return A_cache[key] @ rho

    return solve_ivp(rhs, (0, tmax), rho0, method="BDF", rtol=1e-9, atol=1e-12, t_eval=np.linspace(0, tmax, nt))


def c_moment(F, rec):
    N = 120
    w = (np.arange(N) + 0.5) / N
    rho0 = 1 + 0.4 * np.sin(3 * w)
    pe_t = lambda t, rho: 4 + 3 * math.sin(5 * t)
    sol = _run_column(pe_t, rho0, 1.0, N=N, nt=2001)
    lam = np.array([lam_eff(y) for y in sol.y.T])
    h = 1.0 / N
    worst = 0.0
    for k in range(200, 1801, 200):
        t = sol.t[k]; rho = sol.y[:, k]; Pe = pe_t(t, rho)
        P = Pe * h
        flux = (bern(-P) * rho[:-1] - bern(P) * rho[1:]) / h                    # flux through each inner face
        rhs_val = 2 * h * float(np.sum(flux)) / float(np.sum(rho) * h)
        lhs = (lam[k + 1] - lam[k - 1]) / (sol.t[k + 1] - sol.t[k - 1])
        worst = max(worst, abs(lhs - rhs_val))
    mass = float(np.max(np.abs(sol.y.sum(axis=0) - rho0.sum())))
    rec.check("S3-08", worst < 2e-5 and mass < 1e-8,
              f"with a push that varies in time: rate of the fold coordinate = 2 x (total flux)/(amount) at every moment (worst {worst:.1e}); "
              f"the column's amount is conserved ({mass:.1e})")


def c_work(F, rec):
    worst = 0.0
    for b in (0.5, 2.0, 7.0, 25.0):
        m = lambda x: (1 / (1 - math.exp(-x)) - 1 / x) if x > 1e-6 else 0.5 + x / 12
        dm = lambda x: (m(x + 1e-5) - m(x - 1e-5)) / 2e-5 if x > 1e-4 else 1 / 12
        work, _ = quad(lambda x: x * dm(x), 0, b, epsabs=1e-12)                  # force times displacement along a slow fold
        worst = max(worst, abs(work - F.Phi(b)) / (1 + F.Phi(b)))
    small = abs(F.Phi(0.01) / (0.01 ** 2 / 24) - 1)
    halving = [F.Phi(2 * b) - F.Phi(b) for b in (200.0, 2000.0)]                 # each halving of what is left costs ln 2
    asym = []
    for x in (6.0, 10.0, 14.0):                                                  # stored work x: what is left unfolded
        b = brentq(lambda bb: F.Phi(bb) - x, 1e-3, 1e9)
        asym.append((1 - langevin(b / 2)) / F.unfolded_asym(x))
    rec.check("S3-09", worst < 1e-6 and small < 1e-4 and all(abs(h - math.log(2)) < 1e-9 for h in halving) and all(abs(a - 1) < 1e-8 for a in asym)
              and F.Phi(1e6) > 12,
              f"work of a slow fold (push times displacement) = distance of the column from level ({worst:.1e}); it grows without bound; "
              f"for a strong push each doubling of it costs ln 2 per unit of amount (to {max(abs(h - math.log(2)) for h in halving):.1e} at P = 200, 2000); "
              f"at stored work x the unfolded part is (2/e) e^-x (to {max(abs(a - 1) for a in asym):.1e} at x = 6, 10, 14)")


def _count_roots(g, lo=0.0, n=20001):
    xs = np.linspace(lo, 1 - 1e-9, n)
    vals = np.array([g(x) for x in xs])
    return int(np.sum(np.sign(vals[1:]) != np.sign(vals[:-1])))


def c_selfconsistent(F, rec):
    rng = np.random.default_rng(22540)
    ok = True
    # a boundary that takes in no more as the field gathers at it: exactly one resting fold, whatever the drive
    for _ in range(200):
        a0, k, p, I = rng.uniform(0.2, 1), rng.uniform(0, 5), rng.uniform(0.5, 3), rng.uniform(0.1, 60)
        A = lambda lam: a0 / (1 + k * lam ** p)
        ok &= _count_roots(lambda lam: lam - F.lam_of_pe(I * A(lam))) == 1
    # pure self-feeding push Pe = gI * lam: besides rest (lam = 0), a fold exists exactly when gI passes the threshold
    thr = F.fold_threshold()
    nz = lambda gI: _count_roots(lambda lam: lam - F.lam_of_pe(gI * lam), lo=1e-3)
    ok &= nz(thr * 0.98) == 0 and nz(thr * 1.02) == 1
    lo_, hi_ = 3.0, 12.0                                                        # the least gI with a fold, by bisection on the direct count
    for _ in range(40):
        mid = (lo_ + hi_) / 2
        lo_, hi_ = (mid, hi_) if nz(mid) == 0 else (lo_, mid)
    thr_direct = hi_
    ok &= abs(thr_direct - thr) < 2e-5                                          # the count starts at lam = 1e-3, so the direct value sits 4e-6 above
    for eps in (2.5e-4, 1e-3):
        gI = 6.0 * (1 + eps)
        root = brentq(lambda lam: lam - langevin(gI * lam / 2), 1e-5, 0.9)
        ok &= abs(root ** 2 / (F.onset_coeff() * eps) - 1) < 2 * eps            # the next term is of relative size 1.6 eps
    # the same in the column itself, with the push fed back from the fold coordinate
    N = 120
    w = (np.arange(N) + 0.5) / N
    rho0 = 1 + 0.2 * (w - 0.5)
    ends = {}
    for gI in (5.0, 8.0):
        sol = _run_column(lambda t, rho: gI * max(lam_eff(rho), 0.0), rho0, 12.0, N=N, nt=50)
        ends[gI] = lam_eff(sol.y[:, -1])
    root8 = brentq(lambda lam: lam - F.lam_of_pe(8.0 * lam), 1e-3, 0.99)
    ok &= abs(ends[5.0]) < 1e-3 and abs(ends[8.0] - root8) < 2e-3
    # a steep self-feeding push Pe = I * lam^2: rest stays stable, and a folded state appears suddenly at a finite size
    nroots = lambda I: _count_roots(lambda lam: lam - langevin(I * lam * lam / 2), lo=1e-3)
    lo_, hi_ = 1.0, 60.0
    for _ in range(50):
        mid = (lo_ + hi_) / 2
        lo_, hi_ = (mid, hi_) if nroots(mid) == 0 else (lo_, mid)
    I_direct = hi_
    grid = np.linspace(0.05, 0.99, 9401)
    lam_direct = float(grid[np.argmin([lam - langevin(I_direct * lam * lam / 2) for lam in grid])])
    I_c, lam_c = F.steep_threshold()
    ok &= abs(I_direct - I_c) < 1e-6 and abs(lam_direct - lam_c) < 2e-4         # measured 1.3e-8 and 4.5e-5
    ok &= nroots(I_c * 1.01) == 2 and nroots(I_c * 0.99) == 0 and lam_c > 0.3
    rec.check("S3-10", ok, f"resting folds: one and only one when the boundary takes in no more as the field gathers (200 laws); with a self-feeding push "
                           f"Pe = gI lam a fold appears from rest exactly at gI = 6 (direct count {thr_direct:.4f}), growing like sqrt((5/3)(gI/6 - 1)), "
                           f"and the column with the push fed back does the same (ends at {ends[5.0]:.1e} for gI = 5, {ends[8.0]:.4f} for gI = 8 against "
                           f"{root8:.4f}); with a steeper push Pe = I lam^2 a folded state appears suddenly at I = {I_c:.4f} with lam = {lam_c:.4f} "
                           f"(direct count {I_direct:.4f}, {lam_direct:.4f})")


def c_wasserstein(F, rec):
    rng = np.random.default_rng(22541)
    worst = 0.0
    N = 4000
    w = (np.arange(N) + 0.5) / N
    for _ in range(50):
        p = np.abs(rng.normal(size=6)) @ np.array([np.ones(N), w, w ** 2, np.sin(4 * w) + 1, np.exp(5 * (w - 1)), (w > 0.7) * 1.0])
        p /= p.sum()
        cdf = np.cumsum(p)
        w1 = float(np.sum(cdf - 0.5 * p) / N)                                  # area between the two cumulative curves (target: all at w = 1)
        worst = max(worst, abs(F.w1_identity(w1) - (2 * float(np.sum(w * p)) - 1)))
    rec.check("S3-11", worst < 1e-6, f"fold coordinate = 1 - 2 x (transport distance from the column's profile to 'all of it at the boundary'); worst {worst:.1e}")


CHECKS = [("S3-01", c_jacobian), ("S3-02", c_mass), ("S3-03", c_limit), ("S3-04", c_level), ("S3-05", c_kernel),
          ("S3-06", c_information), ("S3-07", c_column), ("S3-08", c_moment), ("S3-09", c_work),
          ("S3-10", c_selfconsistent), ("S3-11", c_wasserstein)]


def run(F, rec, only=None):
    for cid, fn in CHECKS:
        if only is None or cid in only:
            fn(F, rec)
    return rec


# --------------------------------------------------------------------------------------------
# planted errors
# --------------------------------------------------------------------------------------------
def _m_dv0(F):
    F.dV0 = lambda q, R: R ** 3 * q


def _m_jac(F):
    def jac(q, lam, alpha, dalpha, R=1.0):
        a = alpha(q)
        s = R * ((1 - lam) * q + lam * math.sin(a))
        return s * R * (1 - lam) * R * (1 - lam) * (1 - q)                     # the meridian stretch left out
    F.jac = jac


def _m_sigma(F):
    F.sigma = lambda q, rb, R, alpha, dalpha: R * q * (1 - q) * rb / (math.cos(alpha(q)) * dalpha(q) + 1e-300)


def _m_sigma_lin(F):
    F.sigma_lin = lambda q, rb, R: R * q * (1 - q) * rb / math.sin(math.pi * q / 2)


def _m_sigma_ea(F):
    F.sigma_ea = lambda rb, R: R * rb / 3


def _m_ea(F):
    F.ea_cos = lambda q: (1 - q) ** 2


def _m_loss(F):
    def hy(pXY):
        return -sum(sum(f) * math.log2(sum(f)) for f in pXY.values() if sum(f) > 0)
    F.fold_loss = hy


def _m_langevin(F):
    F.lam_of_pe = lambda Pe: langevin(Pe)


def _m_gap(F):
    F.gap = lambda Pe, n=1: (n * math.pi) ** 2 + Pe ** 2 / 2


def _m_phi(F):
    def Phi(b):                                                                 # the sign of log Z flipped
        logZ = b + math.log1p(-math.exp(-b)) - math.log(b)
        m = 1 / (-math.expm1(-b)) - 1 / b
        return b * m + logZ
    F.Phi = Phi


def _m_asym(F):
    F.unfolded_asym = lambda x: 2 * math.exp(-x)


def _m_thr(F):
    F.fold_threshold = lambda: 3.0


def _m_onset(F):
    F.onset_coeff = lambda: 5.0 / 9.0


def _m_steep(F):
    def steep_threshold():
        res = minimize_scalar(lambda x: -langevin(x) / math.sqrt(x), bounds=(0.5, 8.0), method="bounded", options={"xatol": 1e-12})
        return 1.0 / res.fun ** 2, langevin(res.x)                              # the factor 2 dropped
    F.steep_threshold = steep_threshold


def _m_steep_size(F):
    old = F.steep_threshold
    F.steep_threshold = lambda: (old()[0], old()[1] + 0.004)


def _m_onset_small(F):
    F.onset_coeff = lambda: 1.04 * 5.0 / 3.0


def _m_asym_small(F):
    F.unfolded_asym = lambda x: 1.015 * (2 / math.e) * math.exp(-x)


def _m_w1(F):
    F.w1_identity = lambda w1: 1 - w1


MUTANTS = [
    ("M3-a", "volume element R^3 q with the factor (1-q) dropped", _m_dv0, {"S3-01"}),
    ("M3-b", "Jacobian with the meridian stretch left out", _m_jac, {"S3-01", "S3-02"}),
    ("M3-c", "surface density with cos(alpha) in place of sin(alpha)", _m_sigma, {"S3-03"}),
    ("M3-d", "the mission's formula without its pi/2", _m_sigma_lin, {"S3-03"}),
    ("M3-e", "level-to-level density R rho/3", _m_sigma_ea, {"S3-03", "S3-04"}),
    ("M3-f", "level-to-level map cos(alpha) = (1-q)^2", _m_ea, {"S3-04"}),
    ("M3-g", "loss taken as H(Y) in place of H(X|Y)", _m_loss, {"S3-06"}),
    ("M3-h", "fold coordinate coth(Pe) - 1/Pe (Pe not halved)", _m_langevin, {"S3-07"}),
    ("M3-i", "mode rates with Pe^2/2", _m_gap, {"S3-07"}),
    ("M3-j", "distance from level with the sign of log Z flipped", _m_phi, {"S3-06", "S3-09"}),
    ("M3-k", "unfolded part 2 e^-x without the 1/e", _m_asym, {"S3-09"}),
    ("M3-l", "fold threshold 3 in place of 6", _m_thr, {"S3-10"}),
    ("M3-m", "onset coefficient 5/9", _m_onset, {"S3-10"}),
    ("M3-n", "fold coordinate 1 - W1 without the 2", _m_w1, {"S3-11"}),
    ("M3-o", "sudden-fold threshold without its factor 2", _m_steep, {"S3-10"}),
    # the next three are the reviewer's own planted errors, which the first tolerances let through (review finding 6)
    ("M3-p", "sudden-fold size off by 0.004", _m_steep_size, {"S3-10"}),
    ("M3-q", "onset coefficient 4% high", _m_onset_small, {"S3-10"}),
    ("M3-r", "unfolded part at stored work x 1.5% high", _m_asym_small, {"S3-09"}),
]
