"""
trunk_model.py -- an independent rebuild of the records' trunk (record C-080) with a choice of
landing.  Candidate mathematics, scratch work, adopts nothing.  Built from the Lean definitions
(theory/proofs/lean/Obelisk/*.lean, read-only), not from any earlier float script.

Checked numbers show the arithmetic is right; they do not show that any model here is Will's
theory.  The store law (C-045 family), the answer law (C-049) and the shared-out reply (C-079) are
records' encodings, not his choices; his recorded choices are W-097/W-098 (arrivals by the two arms
add, the count round the centre line, stores counting arrivals per unit of surface, an even split).
The Shadow landings are candidate encodings of a what-if of his (2026-11-10), not a ruling.

Picture used throughout: what is spread over the space is AMOUNTS (each place sends an amount);
how it moves: the amount a place sends lands on the surface (sharp, by the landing table K) and the
surface replies; the cone LANDS AND REPLIES (bands with stores, the reply shared out among feeders).

PUBLIC API (all arrays numpy float64)
------------------------------------
places(n, weights="axis") -> dict
    i, j      : int arrays (P,), down cell i, across cell j, j <= i          (Lean ConeSwitch.Place n)
    a         : place weights (P,)  axis: tri(i,j)*mid(i)/n^2  (Lean RoundTheAxis.vol / volP)
                                     slice: tri(i,j)/n^2       (flat slice, places uniform in area)
    area      : band weights (n,)   axis: mid(k)/n             (Lean RoundTheAxis.area)
                                     slice: 1/n                (per unit length)
    mid       : (k+1/2)/n                                      (Lean ConeSwitch.mid)
    tri       : 1 below the diagonal, 1/2 on it                (Lean ConeSwitch.tri)
landing(n, kind, nq=10, weights="axis") -> K (P, n)
    kind in "two", "shadow_len", "shadow_area", "shadow_angle", "shadow_flat".
    "two" is Lean ConeSwitch.castK at p = 1/2 (coneK (1/2)).  Conserving kinds have row sums 1.
    CONVENTION (shadow kinds): a lattice place is the cell of points (r, D) with r in band i and
    D in band j (for i = j the half cell D <= r).  Its row of K is the AVERAGE, over the points of
    that cell weighted as places are weighted (by r round the axis, uniformly in the slice), of the
    exact continuum landing of each point.  Why: (1) the same averaging applied to the two-point
    landing gives exactly the records' castK (every point of cell (i,j) casts down into band i and
    across into band j), so the convention adds nothing for the records' landing; (2) a band's
    arrivals are then exactly the continuum arrivals integrated over the band, so the lattice
    converges to the continuum.  A point's stretch runs between its two cast points, radii D..r;
    for i = j the stretch lies inside band i, so all its sending lands on band i exactly.
    The cell average is computed with nq x nq Gauss-Legendre points per cell (checked against
    2*nq in f0_verify.py).
    Profiles, with s in [0, 1] the fraction of the way along the stretch from the across point
    (radius D) to the down point (radius r):
      shadow_len   : uniform in s (even per unit of slant length);          CDF F(s) = s
      shadow_area  : density proportional to the radius rho = D + s(r - D) (even per unit area)
      shadow_angle : density proportional to 1/(s^2 + (1-s)^2) (even in angle inside the place's
                     90 degree cone in the meridian half-plane);  CDF (2/pi)(atan(2s-1) + pi/4)
      shadow_flat  : weight 1 on every band the stretch meets, i.e. bands j..i; NOT conserving,
                     for the analysis of the round trip only.
class Trunk(n, kind="two", kappa=1.0, lam=0.75, weights="axis", nq=10)
    .K, .a, .area, .feed (= K^T a, Lean ReplyConservation.reach), .c (= feed/area, the factor at
    which a level sending is counted per unit of surface, Lean `hearing ... wA`)
    .send_map(e, gamma)     the resting map on sendings (Lean System.sendMap of countSys)
    .arrivals(e)            per unit of surface, I_k = sum_x a_x K_xk e_x / area_k
    .rest_share(I)          kappa I/(kappa I + lam)                      (famPatch_restShare)
greatest_rest(n, gamma, kappa, lam, kind, weights="axis", T=None) -> (e, info)
least_gain(n, kappa, lam, kind, tol=1e-7, weights="axis", T=None) -> (gamma_star, info)
run(n, kind, kappa, lam, gamma, t_span, e0=None, sigma0=None, tau=1.0, drive=0.0, noise=0.0,
    seed=0, t_eval=None, weights="axis", dt=None, rtol=1e-8, atol=1e-10, T=None) -> dict
    gamma may be a number or a function of t; tau a number or an array (P,) of positive place
    rates; drive a number or array (P,) added to what returns (Lean System.f); noise >= 0 the
    standard deviation per unit sqrt(time) of additive white noise on every coordinate (then a
    fixed-step Euler-Maruyama scheme with step dt and numpy default_rng(seed) is used; otherwise
    scipy solve_ivp, LSODA).  Returns {"t": (T,), "e": (T,P), "sigma": (T,n)}.
surface_round_trip(n, kind, per_area=True, weights="axis") -> (n, n)
    per_area=True : S = diag(1/area) K^T diag(a) K.  A pattern f on the bands, read per unit of
                    surface, reaches each place with weight K (unit share sent back, no
                    normalisation), the places send what they hear, and S f is what arrives back per
                    unit of surface.  For kind "two" this is Lean RoundTheAxis.latA3 (axis) and
                    ConeSwitch.latA (slice) up to transpose (the Gram matrix is symmetric).
    per_area=False: Q = K^T diag(a) K diag(1/feed), the trunk's own shared-out round trip on
                    amounts sent back (column sums one for a conserving K: the books balance).

THE LAWS (exactly as Lean has them; ReplyConservation.countSys with M = K, a = volP, w = area)
    arrivals per unit of surface   I_k = (sum_x a_x K_xk e_x) / area_k
    resting store and share        sigma_k = kappa I_k/(kappa I_k + lam)   (share = store, clamp01)
    sent back                      sigma_k I_k  (per unit of surface; times area_k in amounts)
    reply to place x (shared out)  R_kx = K_xk area_k / feed_k;  return_x = sum_k K_xk sigma_k A_k/feed_k
                                   with A_k = area_k I_k.
    answer                         e_x' = gamma b/(1+b), b = max(return_x + drive_x, 0)
    continuous time (WholeSystemFlow.field)
        de_x/dt     = tau_x (gamma b/(1+b) - e_x),  b from the stores NOT at rest:
                      return_x = sum_k K_xk clamp01(sigma_k) A_k/feed_k
        dsigma_k/dt = kappa (1 - clamp01(sigma_k)) I_k - lam sigma_k
For a general K this is C-079's general medium: "A reply R k sent back by cell k reaches place x as
K x k · w k · R k", with the shared-out weight w k = 1/feed k.
"""
import math
import numpy as np
from scipy.integrate import solve_ivp

KINDS = ("two", "shadow_len", "shadow_area", "shadow_angle", "shadow_flat")
CONSERVING = ("two", "shadow_len", "shadow_area", "shadow_angle")


def places(n, weights="axis"):
    ii, jj = np.tril_indices(n)          # j <= i
    i = ii.astype(int); j = jj.astype(int)
    tri = np.where(j < i, 1.0, 0.5)
    mid = (np.arange(n) + 0.5) / n
    if weights == "axis":
        a = tri * mid[i] / n ** 2
        area = mid / n
    elif weights == "slice":
        a = tri / n ** 2
        area = np.full(n, 1.0 / n)
    else:
        raise ValueError(weights)
    return {"i": i, "j": j, "a": a, "area": area, "mid": mid, "tri": tri, "n": n}


def _cdf(kind, s, r, D):
    if kind == "shadow_len":
        return s
    if kind == "shadow_area":
        L = r - D
        return (s * D + 0.5 * s * s * L) / (0.5 * (r + D))
    if kind == "shadow_angle":
        return (2.0 / math.pi) * (np.arctan(2.0 * s - 1.0) + math.pi / 4.0)
    raise ValueError(kind)


_CACHE = {}


def landing(n, kind, nq=10, weights="axis"):
    key = (n, kind, nq, weights)
    if key in _CACHE:
        return _CACHE[key]
    pl = places(n, weights)
    i, j = pl["i"], pl["j"]
    P = len(i)
    K = np.zeros((P, n))
    if kind == "two":
        K[np.arange(P), i] += 0.5
        K[np.arange(P), j] += 0.5
    elif kind == "shadow_flat":
        for x in range(P):
            K[x, j[x]:i[x] + 1] = 1.0
    elif kind in ("shadow_len", "shadow_area", "shadow_angle"):
        g, gw = np.polynomial.legendre.leggauss(nq)
        u = 0.5 * (g + 1.0); uw = 0.5 * gw            # nodes on [0, 1]
        edges = np.arange(n + 1) / n
        for x in range(P):
            ci, cj = i[x], j[x]
            if ci == cj:
                K[x, ci] = 1.0
                continue
            r = (ci + u[:, None]) / n * np.ones((1, nq))      # (nq, nq): r varies on axis 0
            D = (cj + u[None, :]) / n * np.ones((nq, 1))
            w = uw[:, None] * uw[None, :]
            if weights == "axis":
                w = w * r
            w = w / w.sum()
            L = r - D
            ed = edges[cj:ci + 2]                               # bands cj..ci
            s = np.clip((ed[None, None, :] - D[:, :, None]) / L[:, :, None], 0.0, 1.0)
            F = _cdf(kind, s, r[:, :, None], D[:, :, None])
            mass = np.diff(F, axis=2)                           # (nq, nq, ci-cj+1)
            K[x, cj:ci + 1] = np.tensordot(w, mass, axes=([0, 1], [0, 1]))
    else:
        raise ValueError(kind)
    _CACHE[key] = K
    return K


class Trunk:
    def __init__(self, n, kind="two", kappa=1.0, lam=0.75, weights="axis", nq=10, K=None):
        self.n, self.kind, self.kappa, self.lam, self.weights = n, kind, kappa, lam, weights
        self.pl = places(n, weights)
        self.a = self.pl["a"]; self.area = self.pl["area"]; self.mid = self.pl["mid"]
        self.K = landing(n, kind, nq, weights) if K is None else K
        self.KT = np.ascontiguousarray(self.K.T)
        self.feed = self.KT @ self.a
        self.c = self.feed / self.area

    # resting map pieces
    def amounts(self, e):
        return self.KT @ (self.a * e)

    def arrivals(self, e):
        return self.amounts(e) / self.area

    def rest_share(self, I):
        I = np.maximum(I, 0.0)
        return self.kappa * I / (self.kappa * I + self.lam)

    def _psi(self, A):           # sigma_k * A_k with sigma at rest
        A = np.maximum(A, 0.0)
        return self.kappa * A * A / (self.kappa * A + self.lam * self.area)

    def _dpsi(self, A):
        A = np.maximum(A, 0.0)
        den = self.kappa * A + self.lam * self.area
        return self.kappa * A * (self.kappa * A + 2.0 * self.lam * self.area) / den ** 2

    def ret_from_amounts(self, A):
        return self.K @ (self._psi(A) / self.feed)

    def send_map(self, e, gamma, drive=0.0):
        b = np.maximum(self.ret_from_amounts(self.amounts(e)) + drive, 0.0)
        return gamma * b / (1.0 + b)

    # the map on amounts A (n-dimensional), A' = gamma * G(A)
    def G(self, A):
        b = self.ret_from_amounts(A)
        return self.KT @ (self.a * (b / (1.0 + b)))

    def jacG(self, A):
        b = self.ret_from_amounts(A)
        dphi = 1.0 / (1.0 + b) ** 2
        M = (self.KT * (self.a * dphi)[None, :]) @ self.K
        return M * (self._dpsi(A) / self.feed)[None, :]

    def sendings_from_amounts(self, A, gamma):
        b = self.ret_from_amounts(A)
        return gamma * b / (1.0 + b)

    def dark_bound(self, gamma):
        """Every resting state other than silence has max sending >= this (proof in F0 R4)."""
        M = self.c.max()
        return self.lam / (self.kappa * M * max(gamma - 1.0, 1e-300))


def _perron(J):
    ev = np.linalg.eigvals(J)
    return float(np.max(np.abs(ev)))


def greatest_rest(n, gamma, kappa=1.0, lam=0.75, kind="two", weights="axis", T=None,
                  max_iter=400000, chunk=200, newton_every=200, tol=1e-13):
    """Greatest resting state by the records' monotone iteration from the top (every place sending
    gamma, Lean WholeSystemRuns.top / WholeSystem.greatest), accelerated by Newton polishing in the
    n-dimensional space of band amounts.  Returns (e, info); info["status"] is "lit" or "dark".
    "dark": the decreasing iterate (which lies above every resting state) fell below
            T.dark_bound(gamma), below which no resting state other than silence exists.
    "lit" : a fixed point A* with relative residual < tol, below the current iterate, with Perron
            root of the Jacobian <= 1 + 1e-7 (so it is approached from above, not a middle branch);
            or the plain iteration converged (step < tol).
    """
    if T is None:
        T = Trunk(n, kind, kappa, lam, weights)
    A = gamma * T.feed.copy()
    bound = T.dark_bound(gamma)
    info = {"iterations": 0, "newton_tries": 0}
    it = 0
    while it < max_iter:
        for _ in range(chunk):
            A_new = gamma * T.G(A)
            step = np.max(np.abs(A_new - A)) / max(np.max(A), 1e-300)
            A = A_new
            it += 1
            if step < tol:
                break
        e = T.sendings_from_amounts(A, gamma)
        if e.max() < bound:
            info.update(status="dark", iterations=it, max_sending=float(e.max()), bound=bound)
            return np.zeros_like(e), info
        if step < tol:
            info.update(status="lit", iterations=it, method="iteration", residual=step,
                        perron=_perron(gamma * T.jacG(A)))
            return T.sendings_from_amounts(A, gamma), info
        if it % newton_every == 0:
            info["newton_tries"] += 1
            B = A.copy(); ok = False
            for _ in range(40):
                F = gamma * T.G(B) - B
                J = gamma * T.jacG(B)
                try:
                    d = np.linalg.solve(np.eye(n) - J, F)
                except np.linalg.LinAlgError:
                    break
                t = 1.0
                while np.any(B + t * d < 0) and t > 1e-4:
                    t *= 0.5
                B = np.maximum(B + t * d, 0.0)
                res = np.max(np.abs(gamma * T.G(B) - B)) / max(np.max(B), 1e-300)
                if res < tol:
                    ok = True
                    break
            if ok and B.max() > 0 and np.all(B <= A * (1 + 1e-9) + 1e-300):
                eB = T.sendings_from_amounts(B, gamma)
                pr = _perron(gamma * T.jacG(B))
                if eB.max() >= bound and pr <= 1 + 1e-7:
                    info.update(status="lit", iterations=it, method="newton", residual=res,
                                perron=pr)
                    return eB, info
    info.update(status="undecided", iterations=it)
    return T.sendings_from_amounts(A, gamma), info


def least_gain(n, kappa=1.0, lam=0.75, kind="two", tol=1e-7, weights="axis", T=None,
               lo=None, hi=None):
    """Least gain at which a resting state other than silence exists, by bisection on gamma.
    The set of such gains is an interval [g*, inf) (a lit rest at g is a sub-solution at any larger
    gain, proof F0 R4), so bisection is valid.  'Exists' is decided by greatest_rest's status.
    Bracket: the proved bounds 1 + 2 sqrt(lam/(kappa max c)) <= g* <= 1 + 2 sqrt(lam/(kappa min c))
    (F0 R4; Lean dens_no_lit / dens_lit for kind "two").  Returns (g*, info) with g* the upper end
    of the final bracket, |bracket| < tol."""
    if T is None:
        T = Trunk(n, kind, kappa, lam, weights)
    blo = 1 + 2 * math.sqrt(lam / (kappa * T.c.max()))
    bhi = 1 + 2 * math.sqrt(lam / (kappa * T.c.min()))
    lo = blo if lo is None else lo
    hi = (bhi + 1e-9) if hi is None else hi
    if not np.isfinite(hi):
        hi = 10.0
    s, _ = greatest_rest(n, hi, kappa, lam, kind, weights, T)[1]["status"], None
    while s != "lit":
        hi *= 1.5
        s = greatest_rest(n, hi, kappa, lam, kind, weights, T)[1]["status"]
    und = 0; its = 0
    while hi - lo > tol:
        m = 0.5 * (lo + hi)
        _, inf = greatest_rest(n, m, kappa, lam, kind, weights, T)
        its += inf["iterations"]
        if inf["status"] == "undecided":
            und += 1
        if inf["status"] == "lit":
            hi = m
        else:
            lo = m
    return hi, {"bracket": (lo, hi), "undecided": und, "bound_lo": blo, "bound_hi": bhi,
                "iterations": its}


def run(n, kind, kappa, lam, gamma, t_span, e0=None, sigma0=None, tau=1.0, drive=0.0,
        noise=0.0, seed=0, t_eval=None, weights="axis", dt=None, rtol=1e-8, atol=1e-10, T=None):
    """The records' continuous-time law (Lean WholeSystemFlow.field): places relax toward their
    answer at rates tau, stores follow C-045's store law.  See module docstring."""
    if T is None:
        T = Trunk(n, kind, kappa, lam, weights)
    P = len(T.a)
    gfun = gamma if callable(gamma) else (lambda t, g=float(gamma): g)
    tau = np.broadcast_to(np.asarray(tau, float), (P,)).copy()
    drv = np.broadcast_to(np.asarray(drive, float), (P,)).copy()
    e0 = np.full(P, gfun(t_span[0])) if e0 is None else np.asarray(e0, float).copy()
    s0 = np.zeros(n) if sigma0 is None else np.asarray(sigma0, float).copy()

    def field(t, z):
        e = z[:P]; sg = z[P:]
        A = T.KT @ (T.a * e)
        I = A / T.area
        r = np.clip(sg, 0.0, 1.0)
        b = np.maximum(T.K @ (r * A / T.feed) + drv, 0.0)
        de = tau * (gfun(t) * b / (1.0 + b) - e)
        ds = T.kappa * (1.0 - r) * I - T.lam * sg
        return np.concatenate([de, ds])

    z0 = np.concatenate([e0, s0])
    if noise <= 0:
        sol = solve_ivp(field, t_span, z0, method="LSODA", t_eval=t_eval, rtol=rtol, atol=atol)
        Z = sol.y.T; tt = sol.t
    else:
        rng = np.random.default_rng(seed)
        dt = 1e-3 if dt is None else dt
        m = int(math.ceil((t_span[1] - t_span[0]) / dt))
        tt = t_span[0] + dt * np.arange(m + 1)
        Z = np.empty((m + 1, len(z0))); Z[0] = z0; z = z0.copy()
        for k in range(m):
            z = z + dt * field(tt[k], z) + noise * math.sqrt(dt) * rng.standard_normal(len(z))
            Z[k + 1] = z
        if t_eval is not None:
            idx = np.clip(np.searchsorted(tt, t_eval), 0, m)
            tt, Z = tt[idx], Z[idx]
    return {"t": tt, "e": Z[:, :P], "sigma": Z[:, P:]}


def surface_round_trip(n, kind, per_area=True, weights="axis", nq=10):
    pl = places(n, weights)
    K = landing(n, kind, nq, weights)
    Gm = K.T @ (pl["a"][:, None] * K)
    if per_area:
        return Gm / pl["area"][:, None]
    feed = K.T @ pl["a"]
    return Gm / feed[None, :]


def sym_round_trip(n, kind, weights="axis", nq=10):
    """diag(area)^(1/2) S diag(area)^(-1/2) = diag(area)^(-1/2) Gram diag(area)^(-1/2): symmetric,
    same eigenvalues as surface_round_trip(per_area=True); eigenvector v gives pattern v/sqrt(area)."""
    pl = places(n, weights)
    K = landing(n, kind, nq, weights)
    Gm = K.T @ (pl["a"][:, None] * K)
    s = 1.0 / np.sqrt(pl["area"])
    return Gm * s[:, None] * s[None, :], pl
