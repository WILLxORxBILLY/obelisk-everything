"""Check what happens when Tier 1 (64-patch 3D cone + broad-tent B) is wired
together with Tier 2 (thresholded non-dying nodes + C1 gradient + C2 4-pole loop + budget).
Strictly synthetic; writes nothing to billy or obelisk-theory."""
import numpy as np
from scipy.sparse.csgraph import connected_components

import sys
sys.path.insert(0, "/Users/wrm/Downloads")
import obelisk_testbed as tb


def build_cone(nD=8, nphi=8, shells=(0.15, 0.5, 1.2), lattice="cell", kappa=0.4, tanb=0.5, a0=0.18):
    p = dict(tb.P, nD=nD, nphi=nphi, shells=shells, lattice=lattice, kappa=kappa, tanb=tanb, a0=a0)
    g = tb.build(p)
    g["nD"] = nD
    g["nphi"] = nphi
    g["dD"] = 2.0 / nD
    g["dphi"] = 2.0 * np.pi / nphi
    return g, p


def patch_grad_and_loop(s, g, grad_mode="azimuthal", nD=8, nphi=8):
    S = s.reshape(nD, nphi)
    # Azimuthal difference scaled per quadrant (pi/2) so 8-sector matches 4-sector ring units
    q_scale = nphi / 4.0
    dphi_plus = (np.roll(S, -1, axis=1) - S) * q_scale   # sigma(phi + dphi) - sigma(phi)
    dphi_minus = (S - np.roll(S, 1, axis=1)) * q_scale
    grad_az = np.sqrt(0.5 * (dphi_plus**2 + dphi_minus**2))

    # Vertical difference along slant length sqrt(2)*dD (normalized to ~1 quadrant scale pi/2)
    dD_up = np.zeros_like(S)
    dD_dn = np.zeros_like(S)
    dD_up[1:, :] = (S[1:, :] - S[:-1, :]) / (np.sqrt(2) * g["dD"]) * (np.pi / 2)
    dD_dn[:-1, :] = (S[1:, :] - S[:-1, :]) / (np.sqrt(2) * g["dD"]) * (np.pi / 2)
    # Count only interior vertical neighbors cleanly
    vert_sq = 0.5 * (dD_up**2 + dD_dn**2)
    vert_sq[0, :] = dD_dn[0, :]**2
    vert_sq[-1, :] = dD_up[-1, :]**2

    if grad_mode == "azimuthal":
        grad = grad_az
    elif grad_mode == "full2d":
        grad = np.sqrt(grad_az**2 + vert_sq)
    elif grad_mode == "metric2d":
        # True slant metric gradient: d/ds_slant and (1/r) d/dphi
        r = np.sqrt(2) * g["D"].reshape(nD, nphi)
        d_s_az = (0.5 * ((np.roll(S, -1, axis=1) - S)**2 + (S - np.roll(S, 1, axis=1))**2)) / (r * g["dphi"])**2
        d_s_vert = vert_sq / (np.pi / 2)**2
        grad = np.sqrt(d_s_az + d_s_vert)
    else:
        raise ValueError(grad_mode)

    return grad.ravel(), dphi_plus.ravel()


def run_unified(
    lattice="cell",
    B=False,
    grad_mode="azimuthal",
    gc=np.inf,
    m=4,
    bc=0.0,
    kb=0.0,
    Dsig=0.02,
    Du=0.0,
    a=2.0,
    w=3.0,
    th=1.2,
    Dw=0.2,
    eps=0.05,
    k=6.0,
    Eon=0.3,
    Astar=4.0,
    chi0=0.2,
    seed_mode="sector0",
    s0=0.2,
    T=35.0,
    dt=0.002,
):
    g, p = build_cone(lattice=lattice)
    nD, nphi = g["nD"], g["nphi"]
    n_sites = len(g["d"])
    n_patches = len(g["area"])

    # Initial node activation u and surface structure s
    phi_s = g["phi"]
    D_s = g["D"]
    phi_u = phi_s[g["foot"]]
    D_u_coord = D_s[g["foot"]]

    if seed_mode == "sector0":
        # Asymmetric seed in sector 0 (stronger near cone)
        on = (phi_u < 0.1) | (phi_u > 2 * np.pi - 0.1)
        u = np.where(on & (g["d"] < 0.3), 0.9, np.where(on & (g["d"] < 0.7), 0.5, 0.05))
        s = np.where((phi_s < 0.1) | (phi_s > 2 * np.pi - 0.1), 1.5, s0)
    elif seed_mode == "narrow_base":
        on = (D_u_coord > 1.4) & (phi_u < 0.5)
        u = np.where(on, 0.9, 0.0)
        s = np.full(n_patches, float(s0))
    elif seed_mode == "broad_band":
        on = D_u_coord > 1.0
        u = np.where(on, 0.8, 0.0)
        s = np.full(n_patches, float(s0))
    elif seed_mode == "uniform":
        u = np.full(n_sites, 0.5)
        s = np.full(n_patches, float(s0))
    else:
        raise ValueError(seed_mode)

    steps = int(T / dt)
    every = max(1, int(0.02 / dt))
    hist_t, hist_M, hist_db, hist_Esec, hist_Eapex, hist_Ebase = [], [], [], [], [], []
    resid = 0.0

    for step in range(steps):
        E = (g["K0"] * (g["att"] * g["n"] * u)[:, None]).sum(0) / g["area"]
        rho = p["rmin"] + (p["rmax"] - p["rmin"]) * s**2 / (s**2 + 1.0)
        chi = 1.0
        if B:
            lit = E > Eon
            nc, lab = connected_components(g["A"] * np.outer(lit, lit), directed=False)
            Acl = np.bincount(lab, weights=g["area"] * lit, minlength=nc)[lab] * lit
            chi = chi0 + (1.0 - chi0) * (1.0 - np.exp(-Acl / Astar))

        grad, dphi_s = patch_grad_and_loop(s, g, grad_mode=grad_mode, nD=nD, nphi=nphi)
        gamma_g = 1.0 / (1.0 + (grad / gc) ** m) if np.isfinite(gc) else 1.0
        re = rho * chi * gamma_g

        # Return drive & footprint-averaged loop drive
        ret_drive = (
            (g["att"] ** 2) * a * (g["K0"] * re[None, :]).sum(1)
            + g["att"] * w * (g["K0"] * (re * E)[None, :]).sum(1)
        )
        loop_drive = bc * (g["K0"] * dphi_s[None, :]).sum(1)
        # Scale M so 1 active sector out of 4 matches Tier 2 budget magnitude
        M = (g["n"] * u).sum()
        M_scaled = 8.0 * M / g["n"].sum()

        arg = ret_drive + loop_drive - kb * M_scaled - th
        lap_u = 0.0
        if Du > 0:
            U = u.reshape(len(p["shells"]), -1)
            lap_u = Du * (U @ g["A"] - U * g["A"].sum(1)).ravel()

        du = (-u + 1.0 / (1.0 + np.exp(-np.clip(arg / Dw, -60, 60)))) / eps + lap_u
        ds = k * (1.0 - re) * E - s + Dsig * (g["A"] @ s - g["A"].sum(1) * s)

        # Energy conservation check on surface
        land = (E * g["area"]).sum()
        absb = ((1.0 - re) * E * g["area"]).sum()
        refl_surf = (re * E * g["area"]).sum()
        if M > 1e-12:
            resid = max(resid, abs(M - (M - land) - refl_surf - absb) / M)

        if step % every == 0:
            E2 = E.reshape(nD, nphi)
            # Area-weighted mean irradiance per azimuthal sector
            area2 = g["area"].reshape(nD, nphi)
            Esec = (E2 * area2).sum(0) / area2.sum(0)
            top = g["D"] < 0.5
            hist_t.append(step * dt)
            hist_M.append(M)
            hist_db.append((g["n"] * u * g["d"]).sum() / max(M, 1e-12))
            hist_Esec.append(Esec)
            hist_Eapex.append(E[top].mean())
            hist_Ebase.append(E[~top].mean())

        u = np.clip(u + dt * du, 0.0, 1.0)
        s = np.maximum(s + dt * ds, 0.0)

    t = np.array(hist_t)
    M_arr = np.array(hist_M)
    db_arr = np.array(hist_db)
    Esec_arr = np.array(hist_Esec)
    Eap = np.array(hist_Eapex)
    Eba = np.array(hist_Ebase)

    tail = t > 0.6 * T
    Esec_t = Esec_arr[tail]
    M_t = M_arr[tail]
    db_t = db_arr[tail]

    amp_sec = float(np.ptp(Esec_t, axis=0).max())
    amp_apex = float(np.ptp(Eap[tail]))
    amp_base = float(np.ptp(Eba[tail]))
    ripple_M = float(np.ptp(M_t) / max(M_t.mean(), 1e-12))
    ripple_db = float(np.ptp(db_t) / max(db_t.mean(), 1e-12))

    # Check direction & period if oscillating
    period = None
    phase_steps = None
    if amp_sec > 0.03:
        q = int(np.argmax(np.ptp(Esec_t, axis=0)))
        sig = Esec_t[:, q] - Esec_t[:, q].mean()
        zc = np.where((sig[:-1] < 0) & (sig[1:] >= 0))[0]
        if len(zc) >= 2:
            Tp = float(np.mean(np.diff(t[tail][zc])))
            period = round(Tp, 2)
            sl = slice(zc[0], zc[-1])
            w_ft = np.exp(-2j * np.pi * t[tail][sl] / Tp)
            ph = [np.angle(((Esec_t[sl, j] - Esec_t[sl, j].mean()) * w_ft).sum()) for j in range(nphi)]
            # Phase relative to sector 0, in [0, 1) cycles; positive lead at larger phi means wave goes decreasing phi
            phase_steps = [round(float(((ph[j] - ph[0]) / (2 * np.pi)) % 1.0), 2) for j in range(0, nphi, 2)]

    top = g["D"] < 0.5
    return dict(
        M_end=round(float(M_arr[-1]), 2),
        M_mean=round(float(M_t.mean()), 2),
        dbar_end=round(float(db_arr[-1]), 3),
        ripple_M=round(ripple_M, 3),
        ripple_db=round(ripple_db, 3),
        amp_sec=round(amp_sec, 3),
        amp_apex=round(amp_apex, 3),
        amp_base=round(amp_base, 3),
        E_ap_over_ba=round(float(Eap[tail].mean() / max(Eba[tail].mean(), 1e-12)), 2),
        sig_ap=round(float(s[top].mean()), 2),
        sig_ba=round(float(s[~top].mean()), 2),
        period=period,
        leads_0_90_180_270=phase_steps,
        Esec_end=np.round(Esec_arr[-1], 2).tolist(),
        resid=float(f"{resid:.1e}"),
    )


if __name__ == "__main__":
    cases = [
        ("U1: base (no B, no C1/C2, no kb)", dict(B=False, gc=np.inf, bc=0.0, kb=0.0)),
        ("U2a: B only, narrow built", dict(B=True, seed_mode="narrow_base", s0=2.0)),
        ("U2b: B only, broad built", dict(B=True, seed_mode="broad_band", s0=2.0)),
        ("U2c: B only, broad unworked", dict(B=True, seed_mode="broad_band", s0=0.0)),
        ("U3a: B=False, C1 az (gc=2.0), no bc/kb", dict(B=False, gc=2.0, grad_mode="azimuthal", bc=0.0, kb=0.0)),
        ("U3b: B=False, C1 full2d (gc=2.0), no bc/kb", dict(B=False, gc=2.0, grad_mode="full2d", bc=0.0, kb=0.0)),
        ("U3c: B=False, C1 az + C2 + kb (cell)", dict(B=False, gc=2.0, grad_mode="azimuthal", bc=1.0, kb=0.6, lattice="cell")),
        ("U3d: B=False, C1 full2d + C2 + kb (cell)", dict(B=False, gc=2.0, grad_mode="full2d", bc=1.0, kb=0.6, lattice="cell")),
        ("U4a: B=True + C1 az + C2 + kb (cell)", dict(B=True, gc=2.0, grad_mode="azimuthal", bc=1.0, kb=0.6, lattice="cell")),
        ("U4b: B=True + C1 full2d + C2 + kb (cell)", dict(B=True, gc=2.0, grad_mode="full2d", bc=1.0, kb=0.6, lattice="cell")),
        ("U4c: B=True + C1 az + C2 + kb (space)", dict(B=True, gc=2.0, grad_mode="azimuthal", bc=1.0, kb=0.6, lattice="space")),
        ("U4d: B=True + C1 full2d + C2 + kb (space)", dict(B=True, gc=2.0, grad_mode="full2d", bc=1.0, kb=0.6, lattice="space")),
        ("U5: B=True + C2 + kb (no C1, space)", dict(B=True, gc=np.inf, bc=1.0, kb=0.6, lattice="space")),
        ("U6: B=True + C1 az + C2 + kb (Du=0.3, space)", dict(B=True, gc=2.0, grad_mode="azimuthal", bc=1.0, kb=0.6, Du=0.3, lattice="space")),
    ]
    for name, kw in cases:
        res = run_unified(**kw)
        print(f"{name:44s} -> {res}")
