"""Three-arm diagnostic + synthetic controls for the density-gradient / equal-area pyramid module.

Arm 1: cone, exact equal-area pyramid (1, 3, 9, 27, 81 cells), partner-anchored 3-factor modes.
Arm 2: cylinder, equal-area cells with m = 25 in every ring (closure only), flat cells.
Arm 3: cone, flat angular-width cells on the same constant layout (Theorem 6 control).

D1  Theorem-6 audit: can a cylinder with the same cells reproduce each cone Gram matrix?
D2  Per-ring QFT and the harmonic pyramid (121 cells).
D3  Coherent bridge on Arm 1, and how far bridge dynamics move when G moves.
C1  Distinguishability: KL per snapshot and likelihood-ratio accuracy, cone vs cylinder.
C2  Prediction: kriging of held-out cells with the wrong geometry's G.
C3  Field capture across layouts: physically homogeneous field (positive control for the cone),
    cylinder-homogeneous field (negative control), white noise (null).

Run: PYTHONPATH=. .venv/bin/python lab/density_pyramid_probe/run.py
"""
from __future__ import annotations

import json
import math
import sys
import time
from pathlib import Path

import numpy as np
from scipy.special import ive

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))

from engine.coherent_bridge.density_pyramid import (  # noqa: E402
    CONE,
    FLAT_AREA_CELLS,
    PARTNER_GRADIENT_CELLS,
    Geometry,
    ModeSpec,
    Ring,
    angular_fourier_coefficient,
    angular_overlap,
    best_cylinder_height_map,
    bridge_identity_errors,
    constant_layout,
    density_gram,
    exact_pyramid,
    gl_on,
    harmonic_block_sqrt,
    isotropic_pyramid,
    layout_size,
    meridional_value,
    power_law_cylinder_match,
    pyramid_harmonic_blocks,
)

OUT = Path(__file__).resolve().parent / "results.json"
NOISE = 0.01  # reading noise variance for C1/C2 (1% of a unit-norm mode's self-overlap)
TAU = 2.0 * math.pi

PYR = exact_pyramid(3, 5)
D_MIN = PYR[0].d_a
CONST = constant_layout(25, 5, D_MIN)
ISO = isotropic_pyramid(5, D_MIN, cells_per_unit_depth=11.0)


def nested_layout(n_rings: int = 5) -> list:
    """Dense overlaps: every band runs from its radial setpoint to the base (b = 0)."""
    q = math.sqrt(3.0)
    d0 = 1.0 / q ** n_rings
    return [Ring(d0 * q ** n, 1.0, 3 ** n, offset=math.pi / 3 ** n) for n in range(n_rings)]


def g_np(rings, spec, geometry=CONE):
    return np.array(density_gram(rings, spec, geometry).G)


# ------------------------------------------------------------------------------------------- D1


def d1_theorem6_audit() -> dict:
    rows = []
    configs = [
        ("Arm3 vs Arm2: constant layout, flat cells", CONST, FLAT_AREA_CELLS),
        ("Route A alone: pyramid, flat cells", PYR, FLAT_AREA_CELLS),
        ("pyramid, Fejer + ramp + relative-radius shell", PYR, ModeSpec(radial="shell")),
        ("pyramid, Fejer + twin + relative-radius shell", PYR, ModeSpec(meridional="twin", radial="shell")),
        ("Arm 1: pyramid, Fejer + ramp + partner Gaussian", PYR, PARTNER_GRADIENT_CELLS),
        ("pyramid, Fejer + ramp + partner triangle", PYR, ModeSpec(radial="partner_triangle")),
        ("pyramid, Fejer + twin + partner Gaussian", PYR, ModeSpec(meridional="twin")),
        ("pyramid, Fejer + flat + partner Gaussian", PYR, ModeSpec(meridional="flat")),
        ("pyramid, Fejer + ledger + partner Gaussian", PYR, ModeSpec(meridional="ledger")),
        ("constant layout, Fejer + ramp + partner Gaussian", CONST, PARTNER_GRADIENT_CELLS),
        ("nested bands, Fejer + flat + partner Gaussian", nested_layout(), ModeSpec(meridional="flat")),
        ("nested bands, Fejer + ramp + partner Gaussian", nested_layout(), PARTNER_GRADIENT_CELLS),
        ("nested bands, Fejer + flat + partner triangle", nested_layout(), ModeSpec(meridional="flat", radial="partner_triangle")),
    ]
    for label, rings, spec in configs:
        t0 = time.time()
        fit = best_cylinder_height_map(rings, spec, n_sub=4, restarts=6)
        row = {
            "config": label,
            "cells": layout_size(rings),
            "natural_map_max_gap": {k: v["max_entry_gap"] for k, v in fit["natural_maps"].items()},
            "fitted_map_max_gap": fit["best_max_entry_gap_direct"],
            "fitted_radius": fit["best_radius"],
            "ring_pairs_to_match": fit["n_constraints"],
            "free_map_parameters": fit["n_free_parameters"],
        }
        try:
            pl = power_law_cylinder_match(rings, spec, lo=-6.0, hi=8.0)
            row["single_power_law"] = {"power": pl["power"], "max_gap": pl["max_entry_gap"]}
        except ValueError:
            row["single_power_law"] = None
        row["seconds"] = round(time.time() - t0, 2)
        rows.append(row)
    # the repo's earlier Mechanism-B check (bridge.check_theorem6_and_gradient_separation)
    bands = [Ring(0.20, 0.60, 1), Ring(0.35, 0.80, 1), Ring(0.50, 0.95, 1)]
    old = ModeSpec(meridional="ramp_up", radial="partner_gauss", sigma_abs=1 / math.sqrt(8.0))
    fit = best_cylinder_height_map(bands, old, n_sub=1, restarts=6)
    ident = np.abs(g_np(bands, old) - g_np(bands, old, Geometry("cylinder", "identity", 1.0))).max()
    rows.append({
        "config": "repo's earlier 3-band Mechanism-B example",
        "cells": 3,
        "natural_map_max_gap": {"identity (the only map it tested)": float(ident)},
        "fitted_map_max_gap": fit["best_max_entry_gap_direct"],
        "fitted_radius": fit["best_radius"],
        "ring_pairs_to_match": fit["n_constraints"],
        "free_map_parameters": fit["n_free_parameters"],
        "single_power_law": None,
    })
    return {"rows": rows}


# ------------------------------------------------------------------------------------------- D2


def d2_harmonics() -> dict:
    out = {}
    for label, rings, spec in [
        ("Arm 1 (pyramid, Fejer partner)", PYR, PARTNER_GRADIENT_CELLS),
        ("pyramid, flat indicator cells", PYR, FLAT_AREA_CELLS),
        ("Arm 3 (constant, flat indicator)", CONST, FLAT_AREA_CELLS),
        ("constant, Fejer partner", CONST, PARTNER_GRADIENT_CELLS),
    ]:
        gram = density_gram(rings, spec)
        hb = harmonic_block_sqrt(gram)
        gt = hb["G_tilde"]
        within = 0.0
        ring_kappa = []
        for n, r in enumerate(rings):
            s = gram.starts[n]
            blk = gt[s:s + r.m, s:s + r.m]
            off = blk - np.diag(np.diag(blk))
            within = max(within, float(np.abs(off).max()) if r.m > 1 else 0.0)
            ev = np.real(np.diag(blk))
            ring_kappa.append(float(ev.max() / ev.min()))
        g = np.array(gram.G)
        w = np.linalg.eigvalsh(g)
        entry = {
            "cells": gram.size,
            "within_ring_offdiag_after_dft": within,
            "block_sizes": hb["component_sizes"][:12] + (["..."] if len(hb["component_sizes"]) > 12 else []),
            "n_blocks": len(hb["component_sizes"]),
            "cost_ratio_sum_block3_over_m3": hb["cost_ratio"],
            "kappa_G": float(w.max() / w.min()),
            "ring_kappa": ring_kappa,
        }
        if spec.angular == "fejer" and len({r.m for r in rings}) > 1:
            pred = sorted((len(v) for v in pyramid_harmonic_blocks(rings).values()), reverse=True)
            entry["matches_predicted_pyramid"] = pred == hb["component_sizes"]
            entry["rings_per_harmonic"] = {
                "k=0": len(pyramid_harmonic_blocks(rings)[0]),
                "|k|=1": len(pyramid_harmonic_blocks(rings)[1]),
                "|k|=2..4": len(pyramid_harmonic_blocks(rings)[3]),
                "|k|=5..13": len(pyramid_harmonic_blocks(rings)[9]),
                "|k|=14..40": len(pyramid_harmonic_blocks(rings)[30]),
            }
        out[label] = entry
    return out


# ------------------------------------------------------------------------------------------- D3


def evolve_probs(g, z0, s_grid):
    w, v = np.linalg.eigh(g)
    sq = np.sqrt(np.clip(w, 0, None))
    c0 = v.T @ z0
    return np.array([np.abs(v @ (np.exp(-1j * s * sq) * c0)) ** 2 for s in s_grid])


def d3_bridge(power: float) -> dict:
    g1 = g_np(PYR, PARTNER_GRADIENT_CELLS)
    out = {"bridge_identities_arm1": bridge_identity_errors(g1)}
    rng = np.random.default_rng(3)
    s_grid = np.linspace(0, 20, 201)
    zs = []
    for _ in range(8):
        z = rng.normal(size=g1.shape[0]) + 1j * rng.normal(size=g1.shape[0])
        zs.append(z / np.linalg.norm(z))
    rivals = {
        "cylinder identity map": g_np(PYR, PARTNER_GRADIENT_CELLS, Geometry("cylinder", "identity")),
        "cylinder volume map": g_np(PYR, PARTNER_GRADIENT_CELLS, Geometry("cylinder", "volume")),
        f"cylinder power law D^{power:.4f}": g_np(PYR, PARTNER_GRADIENT_CELLS, Geometry("cylinder", "power", 50.0, (), power)),
    }
    tv = {}
    for name, g2 in rivals.items():
        worst = 0.0
        for z in zs:
            p1, p2 = evolve_probs(g1, z, s_grid), evolve_probs(g2, z, s_grid)
            worst = max(worst, float(0.5 * np.abs(p1 - p2).sum(axis=1).max()))
        tv[name] = worst
    g3, g2 = g_np(CONST, FLAT_AREA_CELLS), g_np(CONST, FLAT_AREA_CELLS, Geometry("cylinder", "area"))
    rng2 = np.random.default_rng(4)
    z3 = rng2.normal(size=g3.shape[0]) + 1j * rng2.normal(size=g3.shape[0])
    z3 /= np.linalg.norm(z3)
    tv["Arm 3 vs Arm 2"] = float(0.5 * np.abs(evolve_probs(g3, z3, s_grid) - evolve_probs(g2, z3, s_grid)).sum(axis=1).max())
    out["max_cell_probability_tv_over_s_0_to_20"] = tv
    return out


# ------------------------------------------------------------------------------------------- C1, C2


def gauss_kl(s1, s2):
    n = s1.shape[0]
    tr = float(np.trace(np.linalg.solve(s2, s1)))
    ld1 = 2 * np.log(np.diag(np.linalg.cholesky(s1))).sum()
    ld2 = 2 * np.log(np.diag(np.linalg.cholesky(s2))).sum()
    return 0.5 * (tr - n + ld2 - ld1)


def lrt_accuracy(s_a, s_b, n_snap):
    """Accuracy of the likelihood-ratio rule after n_snap independent snapshots (equal priors).

    Per snapshot the log-likelihood ratio has mean KL(a||b) and variance (1/2) tr((S_b^-1 S_a - I)^2)
    under a (and symmetrically under b); the CLT gives the n-snapshot accuracy.
    """
    from scipy.stats import norm as _norm

    n = s_a.shape[0]
    eye = np.eye(n)
    kab, kba = gauss_kl(s_a, s_b), gauss_kl(s_b, s_a)
    va = 0.5 * float(np.sum((np.linalg.solve(s_b, s_a) - eye) ** 2))
    vb = 0.5 * float(np.sum((np.linalg.solve(s_a, s_b) - eye) ** 2))
    if max(abs(kab), abs(kba)) < 1e-10 or va <= 1e-28 or vb <= 1e-28:
        return 0.5  # numerically identical models: the rule is a coin flip
    za = math.sqrt(n_snap) * kab / math.sqrt(va)
    zb = math.sqrt(n_snap) * kba / math.sqrt(vb)
    return 0.5 * (float(_norm.cdf(za)) + float(_norm.cdf(zb)))


def kriging_excess(s_true, s_model, n_masks=40, seed=1):
    """Exact expected MSE of predicting a random half of the cells from the other half."""
    rng = np.random.default_rng(seed)
    n = s_true.shape[0]
    rel = []
    for _ in range(n_masks):
        perm = rng.permutation(n)
        o, u = np.sort(perm[: n // 2]), np.sort(perm[n // 2:])

        def mse(cov_model):
            a = cov_model[np.ix_(u, o)] @ np.linalg.inv(cov_model[np.ix_(o, o)])
            e = s_true[np.ix_(u, u)] - a @ s_true[np.ix_(o, u)] - s_true[np.ix_(u, o)] @ a.T + a @ s_true[np.ix_(o, o)] @ a.T
            return float(np.trace(e)) / len(u)

        rel.append(mse(s_model) / mse(s_true) - 1.0)
    return float(np.mean(rel)), float(np.max(rel))


def c1_c2(power: float, fitted_weights) -> dict:
    eye = lambda m: NOISE * np.eye(m)  # noqa: E731
    g1 = g_np(PYR, PARTNER_GRADIENT_CELLS)
    n1 = g1.shape[0]
    rivals = {
        "cylinder identity map": g_np(PYR, PARTNER_GRADIENT_CELLS, Geometry("cylinder", "identity")),
        "cylinder area map": g_np(PYR, PARTNER_GRADIENT_CELLS, Geometry("cylinder", "area")),
        "cylinder volume map": g_np(PYR, PARTNER_GRADIENT_CELLS, Geometry("cylinder", "volume")),
        f"cylinder power law D^{power:.4f}": g_np(PYR, PARTNER_GRADIENT_CELLS, Geometry("cylinder", "power", 50.0, (), power)),
    }
    res = {"noise_variance": NOISE, "pairs": {}}
    s1 = g1 + eye(n1)
    for name, g2 in rivals.items():
        s2 = g2 + eye(n1)
        kl12, kl21 = max(gauss_kl(s1, s2), 0.0), max(gauss_kl(s2, s1), 0.0)
        acc = {str(ns): lrt_accuracy(s1, s2, ns) for ns in (1, 10, 100, 1000)}
        k_true_cone, k_max = kriging_excess(s1, s2)
        k_true_cyl, _ = kriging_excess(s2, s1)
        res["pairs"][f"Arm 1 cone vs {name}"] = {
            "max_entry_gap": float(np.abs(g1 - g2).max()),
            "kl_nats_per_snapshot": [kl12, kl21],
            "snapshots_for_kl_of_3_nats": (3.0 / max(min(kl12, kl21), 1e-300)),
            "lrt_accuracy_by_snapshots": acc,
            "kriging_excess_mse_data_from_cone": [k_true_cone, k_max],
            "kriging_excess_mse_data_from_cylinder": k_true_cyl,
        }
    g3, g2 = g_np(CONST, FLAT_AREA_CELLS), g_np(CONST, FLAT_AREA_CELLS, Geometry("cylinder", "area"))
    s3, s2 = g3 + eye(g3.shape[0]), g2 + eye(g3.shape[0])
    res["pairs"]["Arm 3 cone vs Arm 2 cylinder"] = {
        "max_entry_gap": float(np.abs(g3 - g2).max()),
        "kl_nats_per_snapshot": [max(gauss_kl(s3, s2), 0.0), max(gauss_kl(s2, s3), 0.0)],
        "lrt_accuracy_by_snapshots": {str(ns): lrt_accuracy(s3, s2, ns) for ns in (1, 100)},
        "kriging_excess_mse_data_from_cone": list(kriging_excess(s3, s2, n_masks=10)),
    }
    nest = nested_layout()
    spec = ModeSpec(meridional="flat")
    gn = g_np(nest, spec)
    gf = np.array(density_gram(nest, spec, Geometry("cylinder", "piecewise", fitted_weights["radius"], fitted_weights["weights"])).G)
    sn, sf = gn + eye(gn.shape[0]), gf + eye(gn.shape[0])
    res["pairs"]["nested flat-gradient cone vs its best-fit cylinder (the one real residual)"] = {
        "max_entry_gap": float(np.abs(gn - gf).max()),
        "kl_nats_per_snapshot": [gauss_kl(sn, sf), gauss_kl(sf, sn)],
        "snapshots_for_kl_of_3_nats": 3.0 / max(min(gauss_kl(sn, sf), gauss_kl(sf, sn)), 1e-300),
        "lrt_accuracy_by_snapshots": {str(ns): lrt_accuracy(sn, sf, ns) for ns in (10, 100, 1000)},
        "kriging_excess_mse_data_from_cone": list(kriging_excess(sn, sf)),
    }
    return res


# ------------------------------------------------------------------------------------------- C3


def _rho_nodes(fine: bool = False):
    """Relative-radius nodes split at the shell edge 0.8. `fine` adds resolution near the axis,
    needed when a cylinder's physical-radius Gaussians are pulled back to small rho."""
    parts = ((0.0, 0.05, 12), (0.05, 0.2, 12), (0.2, 0.8, 14), (0.8, 1.0, 8)) if fine else ((0.0, 0.8, 14), (0.8, 1.0, 8))
    xs, ws = [], []
    for lo, hi, n in parts:
        a, w = gl_on(lo, hi, n)
        xs += a
        ws += w
    return np.array(xs), np.array(ws)


def _depth_nodes(rings, n_per=10, extra=()):
    pts = sorted({v for r in rings for v in (r.d_a, r.d_b)} | {D_MIN, 1.0} | set(extra))
    ds, ws = [], []
    for lo, hi in zip(pts[:-1], pts[1:]):
        if hi - lo < 1e-12:
            continue
        x, w = gl_on(lo, hi, n_per)
        ds += x
        ws += w
    return np.array(ds), np.array(ws)


def profiles(rings, spec, dd, rr, embedding):
    """Depth-radial amplitude Psi_n(D, rho) of each ring's modes on the cone grid.

    embedding = ("cone",) for native cone modes, ("cylinder", weight_fn, R) for a cylinder's modes
    pulled back to the cone by the unitary (z(D), theta, rho) <-> (D, theta, rho).
    """
    out = []
    for ring in rings:
        g = np.array([meridional_value(ring, d, spec.meridional) for d in dd])
        if embedding[0] == "cone":
            r_phys = rr * dd
            amp = np.ones_like(dd) if spec.convention == "volume" else 1.0 / np.sqrt(dd)
        else:
            _, weight_fn, big_r = embedding
            r_phys = rr * big_r
            amp = big_r * np.sqrt(weight_fn(dd)) / dd
        if spec.radial == "shell":
            f = (rr >= spec.rho0).astype(float)
        elif spec.radial == "partner_gauss":
            f = np.exp(-((r_phys - ring.d_a) ** 2) / (2 * spec.sigma(ring) ** 2))
        else:
            f = (r_phys >= ring.d_a).astype(float)
        out.append(g * f * amp)
    return np.array(out)


def field_kernel_blocks(kind, dd, rr, k):
    """S_k(p, p') of the field's angular harmonic k on the grid points p = (D, rho)."""
    if kind in ("physical", "physical_wide"):  # stationary in 3D Euclidean space: exp(-|x - x'|^2 / 2 lam^2)
        lam = FIELD["physical_length"] if kind == "physical" else FIELD["physical_length_wide"]
        r = rr * dd
        h = 1.0 - dd
        z = np.outer(r, r) / lam ** 2
        base = np.exp(-(np.subtract.outer(r, r) ** 2 + np.subtract.outer(h, h) ** 2) / (2 * lam ** 2))
        return base * ive(k, z)
    # cylinder-homogeneous in (u = D^2/2, theta, rho), area amplitude D^-1/2
    u = 0.5 * dd ** 2
    base = np.exp(-np.subtract.outer(u, u) ** 2 / (2 * FIELD["cyl_u_length"] ** 2))
    base *= np.exp(-np.subtract.outer(rr, rr) ** 2 / (2 * FIELD["cyl_rho_length"] ** 2))
    base /= np.sqrt(np.outer(dd, dd))
    return base * ive(k, FIELD["cyl_kappa"])


FIELD = {"physical_length": 0.15, "physical_length_wide": 0.30, "cyl_kappa": 16.0, "cyl_u_length": 0.09,
         "cyl_rho_length": 0.25}


def capture(rings, spec, embedding, kinds=("physical", "physical_wide", "cylinder"), k_cap=300, exact_geometry=CONE):
    extra = [v for lo, hi, _ in exact_geometry.weights for v in (lo, hi)]
    dd1, wd = _depth_nodes(rings, n_per=10 if not extra else 4, extra=extra)
    rr1, wr = _rho_nodes(fine=embedding[0] != "cone")
    dd = np.repeat(dd1, len(rr1))
    rr = np.tile(rr1, len(dd1))
    w = np.repeat(wd * dd1 ** 2, len(rr1)) * np.tile(wr * rr1, len(dd1))  # D^2 rho dD drho
    psi = profiles(rings, spec, dd, rr, embedding)  # (N, P)
    x = psi * w
    dr = x @ psi.T  # depth-radial overlaps on the grid (theta handled exactly)
    n_r = len(rings)
    cells = [(n, j) for n, r in enumerate(rings) for j in range(r.m)]
    ring_of = np.array([n for n, _ in cells])
    theta = np.array([rings[n].theta(j) for n, j in cells])
    ang_self = np.array([angular_overlap(r, r, 0.0, spec) for r in rings])
    norm2 = dr[ring_of, ring_of] * ang_self[ring_of]
    # Gram on the grid (angular part exact), for consistency with the field moments
    gmat = np.zeros((len(cells), len(cells)))
    for a in range(len(cells)):
        na = ring_of[a]
        for b in range(a, len(cells)):
            nb = ring_of[b]
            if dr[na, nb] == 0.0:
                continue
            val = dr[na, nb] * angular_overlap(rings[na], rings[nb], (theta[b] - theta[a]) % TAU, spec)
            gmat[a, b] = gmat[b, a] = val
    gmat /= np.sqrt(np.outer(norm2, norm2))
    exact = np.array(density_gram(rings, spec, exact_geometry).G)
    out = {"cells": len(cells), "rank": int(np.linalg.matrix_rank(gmat, tol=1e-10)),
           "grid_vs_exact_G_max_gap": float(np.abs(gmat - exact).max())}
    ginv = np.linalg.pinv(gmat, rcond=1e-12)
    for kind in kinds:
        e_bb = np.zeros((len(cells), len(cells)))
        m0 = None
        for k in range(0, k_cap + 1):
            s_k = field_kernel_blocks(kind, dd, rr, k)
            m_k = x @ s_k @ x.T  # (N, N)
            if m0 is None:
                m0 = np.abs(m_k).max()
            a_k = np.array([angular_fourier_coefficient(r, spec, k) for r in rings])
            u = (TAU * a_k[ring_of]) * np.exp(1j * k * theta)
            contrib = np.real(np.outer(u, u.conj()) * m_k[np.ix_(ring_of, ring_of)])
            e_bb += contrib if k == 0 else 2.0 * contrib
            if k > 5 and np.abs(m_k).max() < 1e-13 * m0:
                break
        e_bb /= np.sqrt(np.outer(norm2, norm2))
        if kind in ("physical", "physical_wide"):
            total = math.pi * (1 - D_MIN ** 3) / 3
        else:
            total = math.pi * (1 - D_MIN ** 2) / 2
        out[kind] = float(np.trace(ginv @ e_bb)) / total
        out[f"{kind}_harmonics_used"] = k
    out["white_noise_dimensions_captured"] = float(np.trace(ginv @ gmat))
    return out


def c3_fields(fitted_pyr) -> dict:
    area = ("cylinder", lambda d: d, 1.0)

    def pw(weights):
        lo = np.array([a for a, _, _ in weights])
        hi = np.array([b for _, b, _ in weights])
        val = np.array([v for _, _, v in weights])

        def f(d):
            idx = np.clip(np.searchsorted(hi, d, side="right"), 0, len(val) - 1)
            return val[idx]
        return f

    fit_geom = Geometry("cylinder", "piecewise", fitted_pyr["radius"], fitted_pyr["weights"])
    arms = [
        ("Arm 1: cone pyramid, partner gradients", PYR, PARTNER_GRADIENT_CELLS, ("cone",), CONE),
        ("Arm 2: cylinder constant, flat cells (pulled back)", CONST, FLAT_AREA_CELLS, area, Geometry("cylinder", "area")),
        ("Arm 3: cone constant, flat cells", CONST, FLAT_AREA_CELLS, ("cone",), CONE),
        ("Route A only: cone pyramid, flat cells", PYR, FLAT_AREA_CELLS, ("cone",), CONE),
        ("Route B only: cone constant, partner gradients", CONST, PARTNER_GRADIENT_CELLS, ("cone",), CONE),
        ("m ~ D pyramid, flat cells", ISO, FLAT_AREA_CELLS, ("cone",), CONE),
        ("m ~ D pyramid, partner gradients", ISO, PARTNER_GRADIENT_CELLS, ("cone",), CONE),
        ("Arm 1's cells on its best-fit cylinder (same G as Arm 1), pulled back", PYR, PARTNER_GRADIENT_CELLS,
         ("cylinder", pw(fitted_pyr["weights"]), fitted_pyr["radius"]), fit_geom),
    ]
    out = {"field_parameters": FIELD, "arms": {}}
    for label, rings, spec, emb, geom in arms:
        t0 = time.time()
        res = capture(rings, spec, emb, exact_geometry=geom)
        res["seconds"] = round(time.time() - t0, 1)
        out["arms"][label] = res
    return out


# ------------------------------------------------------------------------------------------- main


def main() -> None:
    t_all = time.time()
    results = {"layouts": {
        "pyramid": [(r.d_a, r.d_b, r.m) for r in PYR],
        "constant": [(r.d_a, r.d_b, r.m) for r in CONST],
        "m_proportional_to_D": [(r.d_a, r.d_b, r.m) for r in ISO],
    }}
    print("D1 Theorem-6 audit ...", flush=True)
    results["D1"] = d1_theorem6_audit()
    pl = power_law_cylinder_match(PYR, PARTNER_GRADIENT_CELLS)
    results["arm1_power_law"] = pl
    print("D2 harmonics ...", flush=True)
    results["D2"] = d2_harmonics()
    print("D3 bridge ...", flush=True)
    results["D3"] = d3_bridge(pl["power"])
    fit_nest = best_cylinder_height_map(nested_layout(), ModeSpec(meridional="flat"), n_sub=4, restarts=6)
    w_nest = {"radius": fit_nest["best_radius"],
              "weights": tuple((lo, hi, w) for (lo, hi), w in zip(fit_nest["pieces"], fit_nest["best_omega"]))}
    print("C1/C2 distinguishability + kriging ...", flush=True)
    results["C1_C2"] = c1_c2(pl["power"], w_nest)
    fit_pyr = best_cylinder_height_map(PYR, PARTNER_GRADIENT_CELLS, n_sub=4, restarts=6)
    w_pyr = {"radius": fit_pyr["best_radius"],
             "weights": tuple((lo, hi, w) for (lo, hi), w in zip(fit_pyr["pieces"], fit_pyr["best_omega"]))}
    results["arm1_best_fit_cylinder"] = {"max_gap": fit_pyr["best_max_entry_gap_direct"], "radius": fit_pyr["best_radius"]}
    print("C3 field capture ...", flush=True)
    results["C3"] = c3_fields(w_pyr)
    results["seconds"] = round(time.time() - t_all, 1)
    OUT.write_text(json.dumps(results, indent=2, default=float) + "\n")
    summarize(results)


def summarize(res: dict) -> None:
    print("\n=== D1: can a cylinder with the same cells reproduce the cone's G? (max |G_cone - G_cyl|)")
    for row in res["D1"]["rows"]:
        nat = min(row["natural_map_max_gap"].values())
        pl = row.get("single_power_law")
        pls = f"{pl['max_gap']:.1e} @ p={pl['power']:.4f}" if pl else "-"
        print(f"  {row['config'][:52]:52s} best natural {nat:8.2e} | one power law {pls:22s} | fitted {row['fitted_map_max_gap']:8.1e} "
              f"({row['ring_pairs_to_match']} pairs vs {row['free_map_parameters']} params)")
    print("\n=== D2: harmonic structure")
    for k, v in res["D2"].items():
        print(f"  {k:36s} cells {v['cells']:3d}  within-ring {v['within_ring_offdiag_after_dft']:.1e}  blocks {v['n_blocks']:3d} "
              f"largest {v['block_sizes'][:5]}  cost {v['cost_ratio_sum_block3_over_m3']:.4f}  kappa(G) {v['kappa_G']:.1f}"
              + (f"  pyramid-exact {v['matches_predicted_pyramid']}" if "matches_predicted_pyramid" in v else ""))
    print("\n=== D3: bridge on Arm 1", {k: (round(v, 3) if k in ("rank", "kernel_dim", "kappa_G") else f"{v:.1e}") for k, v in res["D3"]["bridge_identities_arm1"].items()})
    for k, v in res["D3"]["max_cell_probability_tv_over_s_0_to_20"].items():
        print(f"  max TV of cell probabilities vs {k:34s}: {v:.2e}")
    print("\n=== C1/C2: distinguishability and prediction (noise var %.2f)" % res["C1_C2"]["noise_variance"])
    for k, v in res["C1_C2"]["pairs"].items():
        kl = min(v["kl_nats_per_snapshot"])
        print(f"  {k[:70]:70s} gap {v['max_entry_gap']:.1e}  KL {kl:.2e}  LRT acc {v['lrt_accuracy_by_snapshots']}  "
              f"kriging excess {v['kriging_excess_mse_data_from_cone'][0]:+.2e}")
    print("\n=== C3: fraction of field variance captured (higher is better)")
    for k, v in res["C3"]["arms"].items():
        print(f"  {k[:66]:66s} cells {v['cells']:3d} rank {v['rank']:3d}  phys0.15 {v['physical']:.4f}  phys0.30 {v['physical_wide']:.4f}  cylinder {v['cylinder']:.4f}  white-dims {v['white_noise_dimensions_captured']:.1f}"
              + (f"  (grid G err {v['grid_vs_exact_G_max_gap']:.0e})" if "grid_vs_exact_G_max_gap" in v else ""))
    print(f"\nTotal {res['seconds']} s -> {OUT.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
