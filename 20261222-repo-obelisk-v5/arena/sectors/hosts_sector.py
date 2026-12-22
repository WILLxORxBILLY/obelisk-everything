"""Sector-m hosts and slope hosts on the arena lattice, with exact construction checks.

Every arena host (arena/hosts.py) is axisymmetric and carries only the angular sector m = 0.
Sector m replaces the meridian operator (1/r)d_r(r d_r) + d_hh by (1/r)d_r(r d_r) + d_hh - m^2/r^2.
In finite-volume (stiffness) form this adds  m^2 * vol(s) / rhat(s)^2  to the diagonal of the
stiffness matrix K of every site s, where rhat(s) = i + 1/2 is the centre of the site's radius bin
i in bin units. (Host volumes are physical volume / delta^2 and host conductances are physical
conductances, so the host generator is delta^2 times the physical one and the centrifugal term
-m^2/r^2 becomes -m^2/rhat^2 in host units.)

Representative radius. Every site uses the centre of its own radius bin, including:
  * the axis bin i = 0 (rhat = 1/2). Reason: with this choice the discrete radial operator
    annihilates rhat^|m| EXACTLY for m = 0, 1, 2, at every bin including the axis bin (checked in
    Fractions below; one line of algebra: (i+1)((i+3/2)^m-(i+1/2)^m) - i((i+1/2)^m-(i-1/2)^m)
    = m^2 (i+1/2)^(m-1) for m = 1, 2 and every i >= 0). The volume-averaged 1/r^2 would be infinite
    in the axis bin (forcing a Dirichlet axis); the centre radius keeps the axis bin finite and
    reproduces the exact regular Bessel behaviour r^|m| for the integer sectors used here.
    For half-integer m the axis row is not exact (see the check output).
  * both halves of a split diagonal cell (k, k): rhat = k + 1/2 on both sheets, matching the
    equal-half convention of Cone3D, which gives both halves the ring weight of bin k.

Slope. A cone r <= m_s (1-h) of half-angle alpha = arctan(m_s), unit height and base radius m_s,
on bins of width m_s/n by 1/n. After dividing every volume by m_s^2 n^-2 ... (b1-slope method):
volumes and depth links are those of the 45-degree host, radial links are multiplied by
tau = m_s^-2, and so is the centrifugal term (it is part of the radial operator).
Method and the m = 1 equality with Cone3D are from
  ~/Developer/obelisk-replay-archives/20261205-claude-research-team/team/b1-slope/slope_hosts.py
(READ). It is re-derived here independently (physical_sector) and checked exactly.

Two builders:
  sector_host(...)   exact arena Host (Fractions) + a `potential` dict; for checks at small n.
  sheet(...)         fast float sparse stiffness matrix of one sheet, for the large-n runs.
The self-test (python -I -B hosts_sector.py) checks that the two agree, that m = 0 and tau = 1 give
back Cone3D (and FlatMeridian, MatchedCylinder) exactly, and that the scaled slope host equals the
independent physical build. It also runs the axis checks against the exact Bessel behaviour.
"""
import math
import sys
from fractions import Fraction as F
from pathlib import Path

import numpy as np
import scipy.sparse as sp

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import hosts as H  # noqa: E402  (arena/hosts.py, standard library only)


def rhat(i):
    """Centre of radius bin i in bin units (axis bin: 1/2)."""
    return F(2 * i + 1, 2)


def _radial(h, a, b):
    return h.x[a] == h.x[b] and abs(h.y[a] - h.y[b]) == 1


# ---------------------------------------------------------------- exact hosts
def sector_host(base, n, m2=0, tau=1):
    """Exact sector-m (m2 = m^2), slope tau = m_s^-2 version of an arena host.
    base: H.Cone3D, H.Cone3DExactArea, H.MatchedCylinder or H.FlatMeridian (m2 = 0 only)."""
    m2, tau = F(m2), F(tau)
    h = base(n)
    if base is H.FlatMeridian and m2 != 0:
        raise ValueError("a flat slice has no axis of revolution; sector m != 0 is undefined on it")
    if tau != 1:
        for k in list(h.links):
            if _radial(h, *k):
                h.links[k] = h.links[k] * tau
    h.potential = {}
    if m2 != 0:
        for s in h.sites:
            h.potential[s] = tau * m2 * h.vol[s] / rhat(h.y[s]) ** 2
    h.m2, h.tau = m2, tau
    if m2 != 0 or tau != 1:
        h.name = f"{h.name}[m^2={m2},tau={tau}]"
    return h


def physical_sector(n, m2, ms2, exact_area=False):
    """Independent exact build of the sealed two-sided slope cone in sector m from physical bins.
    Physical radius r = m_s y, bins m_s/n (radial) by 1/n (depth). Per radian:
      volume            int r dr dh               = ms2 (2i+1)/(2n^3)   (full bin)
      radial face       r_face * (1/n) / (m_s/n)   = (i+1)/n             (no m_s)
      depth face        int r dr / (1/n)           = ms2 (2i+1)/(2n^2)
      centrifugal       m^2 * volume / r_centre^2  = m^2 (2i+1)/(2n) / (i+1/2)^2   (no m_s)
    then volumes times n^2/ms2 and every conductance-like term times 1/ms2."""
    m2, ms2 = F(m2), F(ms2)
    vol_full = lambda i: ms2 * F(2 * i + 1, 2 * n ** 3)
    vol_ext_tri = lambda k: ms2 * F(3 * k + 2, 6 * n ** 3)
    c_rad = lambda i: F(i + 1, n)
    c_dep = lambda i: ms2 * F(2 * i + 1, 2 * n ** 2) * n
    r_centre2 = lambda i: ms2 * F(2 * i + 1, 2 * n) ** 2
    norm_v, norm_c = F(n * n) / ms2, 1 / ms2
    h = H.Host("SectorSlopePhysical", n, "physical slope cone, sector m", True,
               "ring-weighted triangle integrals" if exact_area else "equal halves")
    for i in range(n):
        for j in range(n):
            if i > j: h.add(("E", i, j), vol_full(i) * norm_v, i, j)
            if i < j: h.add(("I", i, j), vol_full(i) * norm_v, i, j)
    for k in range(n):
        ext = vol_ext_tri(k) if exact_area else vol_full(k) / 2
        h.add(("E", k, k), ext * norm_v, k, k)
        h.add(("I", k, k), (vol_full(k) - ext) * norm_v, k, k)
    side = lambda i, j: "I" if i < j else "E"
    for i in range(n):
        for j in range(n):
            if i + 1 < n:
                a = side(i, j) if i != j else "E"
                h.link((a, i, j), (a, i + 1, j), c_rad(i) * norm_c)
            if j + 1 < n:
                a = side(i, j) if i != j else "I"
                h.link((a, i, j), (a, i, j + 1), c_dep(i) * norm_c)
    for s in h.sites:
        h.partner[s] = ("I" if s[0] == "E" else "E", s[2], s[1])
    h.potential = {}
    if m2 != 0:
        for s in h.sites:
            # physical volume of the site = host-normalized volume * ms2 / n^2
            h.potential[s] = m2 * (h.vol[s] * ms2 / (n * n)) / r_centre2(h.y[s]) * norm_c
    return h


def same_host(a, b):
    return (a.sites == b.sites and a.vol == b.vol and a.links == b.links and a.partner == b.partner
            and a.x == b.x and a.y == b.y and a.seed == b.seed
            and getattr(a, "potential", {}) == getattr(b, "potential", {}))


def stiffness_apply(h, u, sites=None):
    """(K u)(s) = sum_t c(s,t)(u_s - u_t) + potential_s u_s, exactly, for s in `sites`."""
    out = {s: F(0) for s in (sites or h.sites)}
    for (a, b), c in h.links.items():
        if a in out: out[a] += c * (u[a] - u[b])
        if b in out: out[b] += c * (u[b] - u[a])
    for s in out:
        out[s] += h.potential.get(s, 0) * u[s]
    return out


# ---------------------------------------------------------------- fast float sheets
def sheet(n, m2=0.0, tau=1.0, kind="cone", side="E"):
    """Float sparse stiffness matrix of one sealed sheet.
    kind: 'cone' (Cone3D, equal halves), 'flat' (FlatMeridian; m2 = 0, tau = 1), 'cyl' (MatchedCylinder).
    side: 'E' (exterior, sites i >= j) or 'I' (interior, sites i <= j); ignored for 'cyl'.
    Sites are (i = radius bin, j = depth bin). Returns dict with K (csr), vol, idx (n x n, -1 absent),
    diag (site index of the diagonal bin k on this sheet, k = 0..n-1)."""
    ring = kind in ("cone", "cyl")
    if kind == "flat" and (m2 != 0 or tau != 1):
        raise ValueError("flat slice: sector and slope are undefined")
    I, J = np.meshgrid(np.arange(n), np.arange(n), indexing="ij")
    if kind == "cyl":
        mask = np.ones((n, n), bool)
    elif side == "E":
        mask = I >= J
    else:
        mask = I <= J
    idx = -np.ones((n, n), np.int64)
    idx[mask] = np.arange(mask.sum())
    r = (2 * np.arange(n) + 1) / (2.0 * n)
    rh = np.arange(1, n + 1) / float(n)          # face radius between bins i and i+1
    w = r if ring else np.ones(n)
    vol = w[I[mask]].astype(float)
    if kind != "cyl":
        diag_sites = idx[np.arange(n), np.arange(n)]
        vol[diag_sites] *= 0.5
    rows, cols, vals = [], [], []

    def add(a, b, c):
        rows.extend([a, b, a, b]); cols.extend([a, b, b, a]); vals.extend([c, c, -c, -c])
    # radial links (i, j)-(i+1, j)
    ii, jj = I[:-1, :], J[:-1, :]
    if kind == "cyl":
        sel = np.ones_like(ii, bool)
    elif side == "E":
        sel = ii >= jj
    else:
        sel = ii < jj
    a, b = idx[ii[sel], jj[sel]], idx[ii[sel] + 1, jj[sel]]
    c = tau * (rh[ii[sel]] if ring else np.ones(sel.sum()))
    add(a, b, c)
    # depth links (i, j)-(i, j+1)
    ii, jj = I[:, :-1], J[:, :-1]
    if kind == "cyl":
        sel = np.ones_like(ii, bool)
    elif side == "E":
        sel = ii > jj
    else:
        sel = ii <= jj
    a, b = idx[ii[sel], jj[sel]], idx[ii[sel], jj[sel] + 1]
    add(a, b, w[ii[sel]])
    rows = np.concatenate([np.atleast_1d(x) for x in rows])
    cols = np.concatenate([np.atleast_1d(x) for x in cols])
    vals = np.concatenate([np.atleast_1d(x) for x in vals])
    N = int(mask.sum())
    K = sp.coo_matrix((vals, (rows, cols)), shape=(N, N)).tocsr()
    if m2:
        pot = tau * m2 * vol / (I[mask] + 0.5) ** 2
        K = K + sp.diags(pot)
    diag = idx[np.arange(n), np.arange(n)]
    return {"K": K.tocsr(), "vol": vol, "idx": idx, "diag": diag, "n": n,
            "i": I[mask], "j": J[mask]}


def exact_to_sparse(h, side=None):
    """Float stiffness matrix of one sheet of an exact Host, in the fast builder's site order."""
    n = h.n
    if side is None:          # cylinder: sites (i, j)
        key = lambda s: s
        sites = [s for s in h.sites]
        idx_of = lambda s: (s[0], s[1])
    else:
        sites = [s for s in h.sites if s[0] == side]
        idx_of = lambda s: (s[1], s[2])
    ref = sheet(n, float(h.m2), float(h.tau),
                "cyl" if side is None else ("flat" if h.name.startswith("FlatMeridian") else "cone"),
                side or "E")
    pos = {s: ref["idx"][idx_of(s)] for s in sites}
    N = len(sites)
    K = np.zeros((N, N))
    vol = np.zeros(N)
    for s in sites:
        vol[pos[s]] = float(h.vol[s])
        K[pos[s], pos[s]] += float(h.potential.get(s, 0))
    for (a, b), c in h.links.items():
        if a in pos and b in pos:
            p, q = pos[a], pos[b]
            K[p, p] += float(c); K[q, q] += float(c); K[p, q] -= float(c); K[q, p] -= float(c)
        else:
            assert a not in pos and b not in pos, "a link crosses the sealed surface"
    return K, vol, ref


# ---------------------------------------------------------------- 1D radial (axis) check
def radial_1d(N, m2):
    i = np.arange(N)
    vol = (2 * i + 1) / (2.0 * N)
    c = (i[:-1] + 1) / float(N)
    main = np.zeros(N)
    main[:-1] += c; main[1:] += c
    main += m2 * vol / (i + 0.5) ** 2
    K = sp.diags([main, -c, -c], [0, 1, -1]).tocsc()
    return K, vol


def bessel_neumann_root(m):
    from scipy.optimize import brentq
    from scipy.special import jvp
    z = np.linspace(0.05, 8, 4000)
    v = jvp(m, z)
    for a, b, fa, fb in zip(z[:-1], z[1:], v[:-1], v[1:]):
        if fa * fb < 0:
            return brentq(lambda t: jvp(m, t), a, b, xtol=1e-14)


def axis_checks():
    from scipy.linalg import eigh
    lines = []
    # exact: 1D radial stencil annihilates rhat^m for m = 0, 1, 2 at every bin before the wall
    for m in (0, 1, 2, 3):
        bad = []
        for i in range(0, 12):
            u = lambda k: rhat(k) ** m
            left = F(0) if i == 0 else F(i) * (u(i) - u(i - 1))          # face radius i (bin units)
            right = F(i + 1) * (u(i + 1) - u(i))
            vol = rhat(i)
            res = right - left - m * m * vol / rhat(i) ** 2 * u(i)
            if res != 0: bad.append(i)
        lines.append(f"1D radial, rhat^{m}: exact zero residual at bins 0..11 except {bad}")
    for m in (0.5, 1.5):
        u = lambda k: (k + 0.5) ** m
        res0 = 1.0 * (u(1) - u(0)) - m * m * 0.5 / 0.25 * u(0)
        calib = math.sqrt(m * m / (2 * (3 ** m - 1)))
        lines.append(f"1D radial, rhat^{m}: axis-row residual {res0:+.6f} (relative to u(0)); "
                     f"axis ratio u1/u0 forced by the stencil {1 + 4*m*m/2:.4f} vs exact 3^m = {3**m:.4f}; "
                     f"the axis radius making r^m exact there would be {calib:.4f} (centre 0.5)")
    # Bessel: lowest nonzero Neumann eigenvalue on the unit disk in sector m, and the local exponent
    for m in (0, 0.5, 1, 1.5, 2):
        jp = bessel_neumann_root(m) if m > 0 else 3.8317059702075125
        exact = jp ** 2
        errs = []
        for N in (16, 32, 64, 128, 256, 512):
            K, vol = radial_1d(N, m * m)
            w, V = eigh(K.toarray(), np.diag(vol))
            k0 = 1 if m == 0 else 0
            lam = N * N * w[k0]
            errs.append((N, lam, lam - exact))
            if N == 512:
                u = V[:, k0] * np.sign(V[0, k0] if m > 0 else V[1, k0])
                loc = [math.log(u[i + 1] / u[i]) / math.log((i + 1.5) / (i + 0.5)) for i in (0, 1, 3, 7)]
        orders = [math.log2(abs(errs[q][2] / errs[q + 1][2])) for q in range(len(errs) - 1)]
        lines.append(f"Bessel m={m}: exact (j'_m1)^2 = {exact:.8f}; discrete " +
                     ", ".join(f"N={N}:{lam:.8f}" for N, lam, _ in errs) +
                     "; observed orders " + ", ".join(f"{o:.2f}" for o in orders))
        if m > 0:
            lines.append(f"   local exponent log(u_(i+1)/u_i)/log(r_(i+1)/r_i) at N=512, i=0,1,3,7: " +
                         ", ".join(f"{v:.4f}" for v in loc) + f"   (exact |m| = {m})")
    return lines


# ---------------------------------------------------------------- self-test
def main():
    out = []
    bases = [H.Cone3D, H.Cone3DExactArea, H.FlatMeridian, H.MatchedCylinder]
    # (a) m = 0, tau = 1 gives back every base host exactly
    for n in (2, 3, 4, 8, 16):
        for base in bases:
            a, b = base(n), sector_host(base, n, 0, 1)
            assert same_host(a, b) and a.geometry() == b.geometry(), (base.__name__, n)
    out.append("(a) sector_host(base, n, m=0, tau=1) == base(n) exactly (sites, volumes, links, partners, "
               "seeds, empty potential, geometry sha256) for Cone3D, Cone3DExactArea, FlatMeridian, "
               "MatchedCylinder at n = 2, 3, 4, 8, 16")
    out.append("    Cone3D n=4 sha256 prefix " + sector_host(H.Cone3D, 4).geometry()["sha256"][:16] +
               " (b1-slope host_check.txt records 932adc0293001f9e)")
    # (b) scaled slope sector host == independent physical build; slope 1 == Cone3D
    for n in (2, 3, 4, 8):
        for ea, base in ((False, H.Cone3D), (True, H.Cone3DExactArea)):
            for m2 in (F(0), F(1, 4), F(1), F(9, 4), F(4)):
                p1 = physical_sector(n, m2, 1, ea)
                s1 = sector_host(base, n, m2, 1)
                assert same_host(p1, s1), (n, ea, m2, "slope 1")
                for ms2 in (F(1, 3), F(3), F(1, 4), F(4), F(2)):
                    assert same_host(physical_sector(n, m2, ms2, ea), sector_host(base, n, m2, 1 / ms2)), \
                        (n, ea, m2, ms2)
            assert same_host(physical_sector(n, 0, 1, ea), base(n))
    out.append("(b) physical_sector(n, m^2, m_s^2) == sector_host(base, n, m^2, tau=1/m_s^2) exactly for "
               "m^2 in {0, 1/4, 1, 9/4, 4}, m_s^2 in {1, 1/3, 3, 1/4, 4, 2}, both surface conventions, "
               "n = 2, 3, 4, 8; at m = 0, m_s = 1 both equal Cone3D / Cone3DExactArea")
    # (c) fast float builder == exact host
    worst = 0.0
    for n in (2, 3, 4, 8, 16):
        cases = [(H.Cone3D, s, m2, tau) for s in "EI" for m2 in (F(0), F(1, 4), F(1), F(9, 4))
                 for tau in (F(1), F(3), F(1, 3))]
        cases += [(H.FlatMeridian, s, F(0), F(1)) for s in "EI"]
        cases += [(H.MatchedCylinder, None, m2, F(1)) for m2 in (F(0), F(1), F(4))]
        for base, side, m2, tau in cases:
            h = sector_host(base, n, m2, tau)
            K, vol, ref = exact_to_sparse(h, side)
            dK = np.abs(K - ref["K"].toarray()).max() / max(1.0, np.abs(K).max())
            dv = np.abs(vol - ref["vol"]).max()
            worst = max(worst, dK, dv)
    assert worst < 1e-13, worst
    out.append(f"(c) fast float sheet() == exact host, every sheet, n = 2..16, m^2 in {{0,1/4,1,9/4}}, "
               f"tau in {{1,3,1/3}}, flat, cylinder m^2 in {{0,1,4}}: max relative difference {worst:.1e}")
    # (d) exact discrete harmonics (Fractions) at n = 8 and 16
    for n in (8, 16):
        h = sector_host(H.Cone3D, n, 1, 1)
        u = {s: rhat(s[1]) * rhat(s[2]) for s in h.sites}
        I_sites = [s for s in h.sites if s[0] == "I"]
        res = stiffness_apply(h, u, I_sites)
        bad = sorted({(s[1], s[2]) for s, v in res.items() if v != 0})
        assert all(j == n - 1 for _, j in bad), bad
        out.append(f"(d) n={n}: interior sheet, sector 1, u = rhat*xhat (= r(1-h), the exact 45-degree "
                   f"m=1 cap harmonic): K u = 0 exactly at every interior site incl. axis bin and sealed "
                   f"diagonal halves, except the {len(bad)} base-row sites (depth bin n-1)")
        hs = sector_host(H.Cone3D, n, 1, 3)
        res = stiffness_apply(hs, u, [s for s in hs.sites if s[0] == "I"])
        bad3 = sorted({(s[1], s[2]) for s, v in res.items() if v != 0 and s[2] != n - 1})
        out.append(f"    same u on the 30-degree slope host (tau=3): nonzero at {len(bad3)} non-base sites, "
                   f"all diagonal: {all(i == j for i, j in bad3)} (r(1-h) is not seal-compatible off 45 deg)")
        for m2, f, name in ((1, lambda s: rhat(s[0]), "rhat"),
                            (4, lambda s: rhat(s[0]) ** 2, "rhat^2"),
                            (0, lambda s: 2 * rhat(s[1]) ** 2 - rhat(s[0]) ** 2, "2 xhat^2 - rhat^2")):
            hc = sector_host(H.MatchedCylinder, n, m2, 1)
            u = {s: f(s) for s in hc.sites}
            res = stiffness_apply(hc, u)
            bad = sorted(s for s, v in res.items() if v != 0)
            ok = all(i == n - 1 or j == n - 1 for i, j in bad)
            assert ok, bad
            out.append(f"    n={n}: MatchedCylinder sector m^2={m2}, u = {name}: K u = 0 exactly except on "
                       f"outer-wall/base rows ({len(bad)} sites)")
    out.extend("(e) " + l if k == 0 else "    " + l for k, l in enumerate(axis_checks()))
    print("\n".join(out))


if __name__ == "__main__":
    main()
