"""Models for the umpire zone field benchmark (protocol.md). NumPy + SciPy only.

Every arm = the same league logistic prior (per face x batter side x count bucket, fit on the
preceding season) + one per-umpire online log-odds term. Arms differ only in that term:

  geometric arms : a paired coherent-bridge field on native two-anchor cells, propagated between
                   calls by exp(-(gamma + lam L + i th1 L) dtau), read at the pitch's canon site,
                   corrected by the point-sensor reciprocal observer. Hosts: cone(k) for k = tan
                   (half-angle), the volume-preserving cylinder twin of cone(1), and a flat slab.
  baselines      : per-face shift Kalman, flat perimeter kernel reader, per-tile memory, league only.

Geometry (canon/geometry.md): cell (a, b, theta) has P_r = (k D_a, theta, a), P_v = (k D_b, theta, b)
on a slope-k host, D = 1 - h. Chart (protocol 3.1): pitch -> (theta, delta) -> canon site; inside
pitches are interior points (k (1 - a*), theta, a* - kappa |delta|); outside pitches are exterior sites
read at their swap partner, which is the same interior point, with the L2 transport factor sqrt(J).
"""
from __future__ import annotations

import math
from dataclasses import dataclass
from typing import Dict, List, Sequence, Tuple

import numpy as np
from numpy.polynomial.legendre import leggauss

TAU = 2.0 * math.pi
EDGE_BAND = 0.4
BALL_R, HALF_W = 0.121, 0.708


# =============================================================================== data and chart

def load_season(path: str) -> Dict[str, np.ndarray]:
    d = dict(np.load(path))
    u = d["plate_x"] / (HALF_W + BALL_R)
    v = (d["plate_z"] - 0.5 * (d["sz_bot"] + d["sz_top"])) / (0.5 * (d["sz_top"] - d["sz_bot"]) + BALL_R)
    d["u"], d["v"] = u, v
    d["delta"] = np.maximum(np.abs(u), np.abs(v)) - 1.0
    d["theta"] = np.arctan2(v, u) % TAU
    # L-infinity face: 0 right, 1 top, 2 left, 3 bottom (by the dominant coordinate)
    horiz = np.abs(u) >= np.abs(v)
    d["face"] = np.where(horiz, np.where(u >= 0, 0, 2), np.where(v >= 0, 1, 3)).astype(np.int64)
    b, s = d["balls"], d["strikes"]
    d["count_bucket"] = np.where(s > b, 0, np.where(s == b, 1, 2)).astype(np.int64)  # pitcher / even / hitter
    # perimeter coordinate in [0, 4): position along the L-infinity unit square
    t = np.clip(np.where(horiz, v / np.maximum(np.abs(u), 1e-9), u / np.maximum(np.abs(v), 1e-9)), -1, 1)
    d["perim"] = np.select([d["face"] == 0, d["face"] == 1, d["face"] == 2, d["face"] == 3],
                           [(t + 1) / 2, 1 + (1 - t) / 2, 2 + (1 - t) / 2, 3 + (t + 1) / 2]) % 4.0
    return d


def league_group(d: Dict[str, np.ndarray]) -> np.ndarray:
    return d["face"] * 6 + d["stand_left"] * 3 + d["count_bucket"]  # 24 groups


def fit_league(d: Dict[str, np.ndarray], ridge: float = 1e-3) -> np.ndarray:
    """Per-group logistic on delta (intercept, slope): 24 x 2, by Newton steps."""
    g, x, y = league_group(d), d["delta"], d["strike"].astype(float)
    beta = np.zeros((24, 2))
    for k in range(24):
        m = g == k
        X = np.column_stack([np.ones(m.sum()), x[m]])
        bk = np.array([0.0, -10.0])
        for _ in range(50):
            p = 1 / (1 + np.exp(-(X @ bk)))
            H = X.T @ (X * (p * (1 - p))[:, None]) + ridge * np.eye(2)
            step = np.linalg.solve(H, X.T @ (y[m] - p) - ridge * bk)
            bk += step
            if np.max(np.abs(step)) < 1e-9:
                break
        beta[k] = bk
    return beta


def league_logit(d: Dict[str, np.ndarray], beta: np.ndarray) -> np.ndarray:
    g = league_group(d)
    return beta[g, 0] + beta[g, 1] * d["delta"]


def reading_sites(d: Dict[str, np.ndarray], a_star: float, kappa: float):
    """Abstract (45-degree) interior reading point (r, theta, h) and transport weight per pitch."""
    delta = d["delta"]
    r = np.full_like(delta, 1.0 - a_star)
    h = a_star - kappa * np.abs(delta)
    r_ext = 1.0 - a_star + kappa * np.maximum(delta, 0.0)
    weight = np.where(delta >= 0, np.sqrt((1.0 - a_star) / r_ext), 1.0)  # sqrt(J) = sqrt((1 - h_P)/r_P)
    return r, d["theta"], h, weight


# =============================================================================== hosts and profiles

@dataclass(frozen=True)
class Host:
    kind: str            # "cone", "twin", "slab"
    slope: float = 1.0   # cone r <= slope * D
    radius: float = 1.0  # twin radius R
    rho0: float = 0.5    # slab: azimuthal length scale y = rho0 * theta

    @property
    def name(self) -> str:
        if self.kind == "cone":
            return f"cone{round(math.degrees(math.atan(self.slope)))}"
        return self.kind


CONE45, CONE30, CONE60 = Host("cone", 1.0), Host("cone", math.tan(math.radians(30))), Host("cone", math.tan(math.radians(60)))
TWIN, SLAB = Host("twin", 1.0, 1.0), Host("slab")


@dataclass(frozen=True)
class Cells:
    a: np.ndarray
    b: np.ndarray
    theta: np.ndarray
    w_t: np.ndarray      # tangent width (along the generator)
    w_y: np.ndarray      # azimuthal width (arc length)
    w_n0: np.ndarray     # inward width floor
    kappa_w: float = 0.7

    @property
    def m(self) -> int:
        return len(self.a)


def layout(a_star: float, kappa: float, alpha: float, total: int = 120, rings: int = 4,
           width_scale: float = 1.0) -> Cells:
    """Rings sharing radial setpoint a*; departures tile the reading band; m_n proportional to D_b^alpha."""
    d = 0.4 * kappa * (np.arange(rings) + 1) / rings
    b = a_star - d
    weights = (1.0 - b) ** alpha
    m = np.maximum(4, np.round(total * weights / weights.sum())).astype(int)
    A, B, TH, WT, WY, WN = [], [], [], [], [], []
    for n in range(rings):
        r_mid = 1.0 - 0.5 * (a_star + b[n])
        for j in range(m[n]):
            A.append(a_star); B.append(b[n])
            TH.append((TAU * (j + 0.5 * (n % 2)) / m[n]) % TAU)
            WT.append(width_scale * (0.03 + 0.5 * d[n]))
            WY.append(width_scale * 0.8 * TAU * r_mid / m[n])
            WN.append(width_scale * (0.03 + 0.3 * d[n]))
    return Cells(*(np.array(x) for x in (A, B, TH, WT, WY, WN)))


def _cone_frame(cells: Cells, k: float):
    c, s = np.cos(cells.theta), np.sin(cells.theta)
    hm = 0.5 * (cells.a + cells.b)
    mid = np.stack([k * (1 - hm) * c, k * (1 - hm) * s, hm], -1)
    nrm = math.sqrt(1 + k * k)
    e_t = np.stack([-k * c, -k * s, np.ones_like(c)], -1) / nrm
    e_n = np.stack([-c, -s, -k * np.ones_like(c)], -1) / nrm
    e_y = np.stack([-s, c, np.zeros_like(c)], -1)
    half = 0.5 * (cells.a - cells.b) * nrm  # half anchor separation = partner distance on slope k
    return mid, np.stack([e_t, e_n, e_y], -1), half  # frame (m, 3, 3): columns e_t, e_n, e_y


def _profile_local(t, n, y, cells: Cells, half):
    """phi = exp(-V/2) and dV/d(t, n, y) for the two-anchor quartic potential."""
    d2 = half ** 2
    wt2 = cells.w_t ** 2
    den = wt2 * (wt2 + 4 * d2)
    wn2 = cells.w_n0 ** 2 + (cells.kappa_w * half) ** 2
    wy2 = cells.w_y ** 2
    V = (t * t - d2) ** 2 / den + n * n / wn2 + y * y / wy2
    dV = np.stack([4 * t * (t * t - d2) / den, 2 * n / wn2, 2 * y / wy2], -1)
    return np.exp(-0.5 * V), dV


def profiles(points: np.ndarray, cells: Cells, host: Host, grad: bool = False):
    """Unnormalized profile values (N, m) at host points (N, 3), and optionally Cartesian gradients (N, m, 3).

    cone/twin points are Cartesian (x, y, z); slab points are (r, y = rho0 theta, h).
    For the twin, pass cone(1) points: its profiles are the cone's carried by a volume-preserving map.
    """
    if host.kind in ("cone", "twin"):
        k = host.slope if host.kind == "cone" else 1.0
        mid, frame, half = _cone_frame(cells, k)
        rel = points[:, None, :] - mid[None, :, :]                      # (N, m, 3)
        loc = np.einsum("nmi,mij->nmj", rel, frame)                       # (N, m, 3)
        phi, dV = _profile_local(loc[..., 0], loc[..., 1], loc[..., 2], cells, half)
        if not grad:
            return phi
        g = -0.5 * phi[..., None] * np.einsum("nmj,mij->nmi", dV, frame)
        return phi, g
    # slab: meridional (r, h) Euclidean, azimuth y periodic with length 2 pi rho0
    hm = 0.5 * (cells.a + cells.b)
    rm, ym = 1 - hm, host.rho0 * cells.theta
    period = TAU * host.rho0
    dr = points[:, None, 0] - rm[None, :]
    dh = points[:, None, 2] - hm[None, :]
    dy = (points[:, None, 1] - ym[None, :] + 0.5 * period) % period - 0.5 * period
    half = 0.5 * (cells.a - cells.b) * math.sqrt(2.0)
    t = (-dr + dh) / math.sqrt(2.0)
    n = (-dr - dh) / math.sqrt(2.0)
    phi, dV = _profile_local(t, n, dy, cells, half)
    if not grad:
        return phi
    # d/d(r, y, h) of V via t = (-dr + dh)/sqrt2, n = (-dr - dh)/sqrt2, y = dy
    s2 = math.sqrt(2.0)
    dVr = (-dV[..., 0] - dV[..., 1]) / s2
    dVh = (dV[..., 0] - dV[..., 1]) / s2
    g = -0.5 * phi[..., None] * np.stack([dVr, dV[..., 2], dVh], -1)
    return phi, g


def quadrature(host: Host, orders=(32, 24, 64)):
    """Points (host coordinates), weights and the coordinates (r, theta, D) of each node."""
    qd, wd = leggauss(orders[0]); qu, wu = leggauss(orders[1])
    D, wd = 0.5 * (qd + 1), 0.5 * wd
    U, wu = 0.5 * (qu + 1), 0.5 * wu
    th = TAU * np.arange(orders[2]) / orders[2]
    dd, uu, tt = np.meshgrid(D, U, th, indexing="ij")
    wdd = (wd[:, None, None] * wu[None, :, None] * np.ones_like(tt) * (TAU / orders[2]))
    if host.kind in ("cone", "twin"):
        k = host.slope if host.kind == "cone" else 1.0
        rr = k * dd * uu
        pts = np.stack([rr * np.cos(tt), rr * np.sin(tt), 1 - dd], -1)
        w = wdd * k * k * dd * dd * uu
    else:
        rr = dd * uu
        pts = np.stack([rr, host.rho0 * tt, 1 - dd], -1)
        w = wdd * dd * host.rho0  # dr = D du, dy = rho0 dtheta, no radial weight
    return pts.reshape(-1, 3), w.reshape(-1), (rr.reshape(-1), tt.reshape(-1), dd.reshape(-1))


def operators(cells: Cells, host: Host, orders=(32, 24, 64), cutoff: float = 1e-7, chunk: int = 4000):
    """Normalized G, stiffness A, S^+ (cutoff relative to max eigenvalue), L = S^+ A S^+ / median, norms."""
    pts, w, (rr, tt, dd) = quadrature(CONE45 if host.kind == "twin" else host, orders)
    m = cells.m
    mass = np.zeros((m, m)); stiff = np.zeros((m, m))
    for s in range(0, len(w), chunk):
        sl = slice(s, s + chunk)
        phi, g = profiles(pts[sl], cells, host if host.kind != "twin" else CONE45, grad=True)
        mass += phi.T @ (w[sl, None] * phi)
        if host.kind == "twin":
            # N2: |grad|^2_cyl = (D/R)^2 f_r^2 + (R/D)^4 (f_D + (r/D) f_r)^2 + (D/(R r))^2 f_theta^2
            c, sn = np.cos(tt[sl]), np.sin(tt[sl])
            r, D, R = rr[sl], dd[sl], host.radius
            f_r = g[..., 0] * c[:, None] + g[..., 1] * sn[:, None]
            f_th = r[:, None] * (-g[..., 0] * sn[:, None] + g[..., 1] * c[:, None])
            f_D = -g[..., 2]
            dens = [(D / R)[:, None] * f_r, (R / D)[:, None] ** 2 * (f_D + (r / D)[:, None] * f_r),
                    (D / (R * np.maximum(r, 1e-12)))[:, None] * f_th]
            for comp in dens:
                stiff += comp.T @ (w[sl, None] * comp)
        else:
            stiff += np.einsum("q,qik,qjk->ij", w[sl], g, g, optimize=True)
    norms = np.sqrt(np.diag(mass))
    G = mass / np.outer(norms, norms)
    A = stiff / np.outer(norms, norms)
    ev, V = np.linalg.eigh(0.5 * (G + G.T))
    keep = ev > cutoff * ev.max()
    S = (V[:, keep] * np.sqrt(ev[keep])) @ V[:, keep].T
    Sp = (V[:, keep] / np.sqrt(ev[keep])) @ V[:, keep].T
    L = Sp @ A @ Sp
    L = 0.5 * (L + L.T)
    eL = np.linalg.eigvalsh(L)
    L /= np.median(eL[eL > 1e-12 * eL.max()])
    return {"G": G, "A": A, "S": S, "Sp": Sp, "L": L, "norms": norms, "rank": int(keep.sum()),
            "cond_G": float(ev.max() / ev[keep].min())}


def host_points(r_abs, theta, h, host: Host) -> np.ndarray:
    """Abstract reading point (45-degree units) -> host coordinates (twin readings use cone(1) points)."""
    if host.kind == "cone":
        r = host.slope * r_abs
        return np.stack([r * np.cos(theta), r * np.sin(theta), h], -1)
    if host.kind == "twin":
        return np.stack([r_abs * np.cos(theta), r_abs * np.sin(theta), h], -1)
    return np.stack([r_abs, host.rho0 * theta, h], -1)


def features(d, cells: Cells, host: Host, ops, a_star: float, kappa: float, chunk: int = 20000) -> np.ndarray:
    """g_q = S^+ phi(q) * transport weight, per pitch (N, m): the point-sensor row in cell coordinates."""
    r, th, h, wt = reading_sites(d, a_star, kappa)
    pts = host_points(r, th, h, host)
    out = np.empty((len(r), cells.m))
    for s in range(0, len(r), chunk):
        sl = slice(s, s + chunk)
        phi = profiles(pts[sl], cells, CONE45 if host.kind == "twin" else host) / ops["norms"][None, :]
        out[sl] = (phi @ ops["Sp"]) * wt[sl, None]
    return out


# =============================================================================== online filtering (batched over umpires)

def umpire_sequences(d: Dict[str, np.ndarray]):
    """Index arrays: order (per-umpire chronological), umpire slot per row, step per row, day gaps."""
    order = np.lexsort((d["pitch"], d["pa"], d["start"], d["umpire"]))
    ump = d["umpire"][order]
    uniq, slot = np.unique(ump, return_inverse=True)
    step = np.zeros(len(order), dtype=np.int64)
    starts = np.r_[0, np.flatnonzero(np.diff(slot)) + 1]
    for s, e in zip(starts, np.r_[starts[1:], len(order)]):
        step[s:e] = np.arange(e - s)
    days = d["date"][order].astype(np.int64)
    dd = np.array([np.datetime64(f"{x // 10000:04d}-{x // 100 % 100:02d}-{x % 100:02d}") for x in days])
    gap = np.zeros(len(order))
    gap[1:] = (dd[1:] - dd[:-1]).astype("timedelta64[D]").astype(float)
    gap[starts] = 0.0
    return {"order": order, "slot": slot, "step": step, "n_ump": len(uniq), "gap_days": gap}


def _run_steps(seq, n_state: int, predict, update, propagate):
    """Generic batched online loop: for each step k, every umpire with a k-th call predicts then updates."""
    order, slot, step = seq["order"], seq["slot"], seq["step"]
    T = int(step.max()) + 1
    rows_by_step = np.argsort(step, kind="stable")
    bounds = np.searchsorted(step[rows_by_step], np.arange(T + 1))
    pred = np.empty(len(order))
    for k in range(T):
        idx = rows_by_step[bounds[k]:bounds[k + 1]]   # positions in the sorted sequence
        u = slot[idx]
        propagate(u, idx)
        p = predict(u, idx)
        pred[idx] = p
        update(u, idx, p)
    return pred


def run_field_arm(d, seq, base_logit, feat_eig, mu, prm):
    """Bridge field arm in the eigenbasis of L: w_j <- w_j exp(-(gamma + lam mu_j + i th1 mu_j) dtau)."""
    order = seq["order"]
    y = d["strike"][order].astype(float)
    z0 = base_logit[order]
    F = feat_eig[order]                                   # (N, m) real, eigen coordinates
    gap = seq["gap_days"]
    rate = prm["gamma"] + prm["lam"] * mu + 1j * prm["th1"] * mu
    W = np.zeros((seq["n_ump"], len(mu)), dtype=complex)
    eta, r_obs = prm["eta"], prm["r_obs"]

    def propagate(u, idx):
        dtau = gap[idx] + prm["c_pitch"]
        W[u] *= np.exp(-np.outer(dtau, rate))

    def predict(u, idx):
        return 1 / (1 + np.exp(-(z0[idx] + np.real(np.einsum("ij,ij->i", F[idx], W[u])))))

    def update(u, idx, p):
        f = F[idx]
        v = (y[idx] - p) / (r_obs + eta * np.einsum("ij,ij->i", f, f))
        W[u] += eta * f * v[:, None]

    pred_sorted = _run_steps(seq, len(mu), predict, update, propagate)
    out = np.empty_like(pred_sorted); out[order] = pred_sorted
    return out


def run_face_shift(d, seq, base_logit, prm):
    """Per-umpire per-face log-odds shift, Kalman / Laplace random walk (v2 smooth reader, online)."""
    order = seq["order"]
    y = d["strike"][order].astype(float); z0 = base_logit[order]; face = d["face"][order]
    gap = seq["gap_days"]
    m = np.zeros((seq["n_ump"], 4)); P = np.full((seq["n_ump"], 4), prm["p0"])

    def propagate(u, idx):
        P[u] += prm["q_day"] * gap[idx][:, None] + prm["q_pitch"]

    def predict(u, idx):
        return 1 / (1 + np.exp(-(z0[idx] + m[u, face[idx]])))

    def update(u, idx, p):
        f = face[idx]
        Pf = P[u, f]
        K = Pf / (1 + Pf * p * (1 - p))
        m[u, f] += K * (y[idx] - p)
        P[u, f] = Pf / (1 + Pf * p * (1 - p))

    pred_sorted = _run_steps(seq, 4, predict, update, propagate)
    out = np.empty_like(pred_sorted); out[order] = pred_sorted
    return out


def perimeter_tiles(d, n_perim: int = 48, n_band: int = 8):
    ip = np.minimum((d["perim"] / 4.0 * n_perim).astype(int), n_perim - 1)
    ib = np.minimum(((d["delta"] + EDGE_BAND) / (2 * EDGE_BAND) * n_band).astype(int), n_band - 1)
    return ip * n_band + ib, n_perim, n_band


def run_kernel_reader(d, seq, base_logit, prm, n_perim: int = 48, n_band: int = 8):
    """Flat perimeter kernel reader: per-umpire tile field, Gaussian feedback in (perimeter, band), retention."""
    order = seq["order"]
    y = d["strike"][order].astype(float); z0 = base_logit[order]
    tile, NP, NB = perimeter_tiles(d, n_perim, n_band)
    tile = tile[order]
    ip, ib = np.divmod(np.arange(NP * NB), NB)
    dp = np.abs(ip[:, None] - ip[None, :]); dp = np.minimum(dp, NP - dp)
    db = np.abs(ib[:, None] - ib[None, :])
    if prm["sig_p"] <= 0:
        K = np.eye(NP * NB)
    else:
        K = np.exp(-0.5 * (dp / prm["sig_p"]) ** 2 - 0.5 * (db / max(prm["sig_b"], 1e-6)) ** 2)
    Fd = np.zeros((seq["n_ump"], NP * NB))
    gap = seq["gap_days"]

    def propagate(u, idx):
        Fd[u] *= (prm["ret_pitch"] * prm["ret_day"] ** gap[idx])[:, None]

    def predict(u, idx):
        return 1 / (1 + np.exp(-(z0[idx] + Fd[u, tile[idx]])))

    def update(u, idx, p):
        Fd[u] += prm["eta"] * (y[idx] - p)[:, None] * K[tile[idx]]

    pred_sorted = _run_steps(seq, NP * NB, predict, update, propagate)
    out = np.empty_like(pred_sorted); out[order] = pred_sorted
    return out


# =============================================================================== scoring

def brier_by_umpire(d, pred) -> Tuple[float, Dict[int, float]]:
    err = (pred - d["strike"]) ** 2
    ump = d["umpire"]
    per = {int(u): float(err[ump == u].mean()) for u in np.unique(ump)}
    return float(np.mean(list(per.values()))), per


def paired_bootstrap(per_a: Dict[int, float], per_b: Dict[int, float], n_boot: int = 5000, seed: int = 0,
                     level: float = 0.99):
    """Umpire-level paired bootstrap of mean(per_a - per_b) (umpire-equal weights)."""
    keys = sorted(set(per_a) & set(per_b))
    diff = np.array([per_a[k] - per_b[k] for k in keys])
    rng = np.random.default_rng(seed)
    boots = diff[rng.integers(0, len(diff), size=(n_boot, len(diff)))].mean(1)
    lo, hi = np.quantile(boots, [(1 - level) / 2, 1 - (1 - level) / 2])
    return {"mean_diff": float(diff.mean()), "lo": float(lo), "hi": float(hi),
            "a_better_umpires": int((diff < 0).sum()), "n": len(diff)}
