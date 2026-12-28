"""Same-physical-budget geometry test on the boundary surface (the revised taper test).

Source of the design: the shared conversation chatgpt:6b02e6bd and its bundle's audit (Test 5,
Appendix D). A cone and a cylinder carrying the same cells share every Gram entry (Theorem 8),
so a fair geometry test must hold a PHYSICAL constraint fixed instead: here, the Dirichlet
gradient energy of each cell measured with each geometry's own metric.

Families (all equal-area, about 121 cells, Fejer angular bumps, finite-energy hat profiles):
  cone-native     hat in slant length (depth D); energy on the cone metric ds^2 = 2 dD^2 + D^2 dtheta^2
  cylinder-native hat in the area-matched cylinder's height u = D^2 / 2; energy on dz^2 + R^2 dtheta^2
Layouts: equal_area_family(alpha, n_rings): m(D) ~ D^alpha, alpha in [0, 2] (0 = Arms 2/3,
  1 = fixed physical cell size, 2 = Theorem 5's pyramid), n_rings in 4..10.
Fields on the cone surface (unit variance):
  physical (positive control for the cone): stationary in 3D Euclidean distance, lambda = 0.1, 0.2
  cylinder (negative control): stationary in (u, theta), scales matched at mid-depth
  white (null): every arm captures exactly its rank
Readouts: fraction of field variance captured by each layout's span; the capture-optimal
("learned") allocation; per-cell energy on each family's own metric; and the best capture among
layouts admitted by a fixed energy budget.

Run: PYTHONPATH=. .venv/bin/python lab/gradient_budget_probe/run.py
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
    Geometry,
    ModeSpec,
    angular_overlap,
    density_gram,
    equal_area_family,
    exact_pyramid,
    gl_on,
    layout_size,
    meridional_value,
    surface_gradient_energy,
)

OUT = Path(__file__).resolve().parent / "results.json"
TAU = 2.0 * math.pi
D_MIN = exact_pyramid(3, 5)[0].d_a  # same depth range as lab/density_pyramid_probe
BUDGET = 121
ALPHAS = [round(0.25 * i, 2) for i in range(9)]
N_RINGS = [4, 5, 6, 7, 8, 9, 10]
CYL_RADIUS = 1.0
FAMILIES = {
    "cone-native": (ModeSpec(meridional="hat", radial="shell", convention="area", meridional_coordinate="depth"), "cone"),
    "cylinder-native": (ModeSpec(meridional="hat", radial="shell", convention="area", meridional_coordinate="area_u"), "cylinder"),
}
FIELDS = {
    "physical_0.10": ("physical", 0.10),
    "physical_0.20": ("physical", 0.20),
    "cylinder_0.15": ("cylinder", 0.15),
}
AREA = math.sqrt(2.0) * math.pi * (1.0 - D_MIN ** 2)  # unit-variance field: total variance = area


def kernel_harmonic(kind: str, scale: float, dd: np.ndarray, k: int) -> np.ndarray:
    """Angular harmonic k of the field covariance between surface depths D and D'."""
    if kind == "physical":
        # x = (D cos t, D sin t, 1 - D): |x - x'|^2 = 2 (D - D')^2 + 2 D D' (1 - cos dt)
        return np.exp(-np.subtract.outer(dd, dd) ** 2 / scale ** 2) * ive(k, np.outer(dd, dd) / scale ** 2)
    u = 0.5 * dd ** 2
    d_mid = 0.6
    kappa = (d_mid / scale) ** 2
    lam_u = d_mid * scale
    return np.exp(-np.subtract.outer(u, u) ** 2 / (2 * lam_u ** 2)) * ive(k, kappa)


def capture(rings, spec) -> dict:
    pts = sorted({v for r in rings for v in (r.d_a, r.d_b, 0.5 * (r.d_a + r.d_b),
                                             math.sqrt(0.5 * (r.d_a ** 2 + r.d_b ** 2)))} | {D_MIN, 1.0})
    dd, wd = [], []
    for lo, hi in zip(pts[:-1], pts[1:]):
        if hi - lo > 1e-12:
            x, w = gl_on(lo, hi, 8)
            dd += x
            wd += w
    dd, wd = np.array(dd), np.array(wd)
    w = math.sqrt(2.0) * dd * wd  # dA / dtheta
    psi = np.array([[meridional_value(r, d, spec.meridional, spec.meridional_coordinate) for d in dd] for r in rings])
    x = psi * w
    cells = [(n, j) for n, r in enumerate(rings) for j in range(r.m)]
    ring_of = np.array([n for n, _ in cells])
    theta = np.array([rings[n].theta(j) for n, j in cells])
    ang_self = np.array([angular_overlap(r, r, 0.0, spec) for r in rings])
    mass = (x * psi).sum(axis=1)
    norm2 = mass[ring_of] * ang_self[ring_of]
    g = np.array(density_gram(rings, spec, CONE).G)
    ginv = np.linalg.pinv(g, rcond=1e-12)
    k_max = max((r.m - 1) // 2 for r in rings)
    coef = np.array([[max(0.0, 1.0 - abs(k) / ((r.m - 1) // 2 + 1.0)) if abs(k) <= (r.m - 1) // 2 else 0.0
                      for k in range(k_max + 1)] for r in rings])
    out = {"cells": len(cells), "rank": int(np.linalg.matrix_rank(g, tol=1e-10)),
           "white_dims": float(np.trace(ginv @ g))}
    for name, (kind, scale) in FIELDS.items():
        e_bb = np.zeros((len(cells), len(cells)))
        for k in range(k_max + 1):
            m_k = x @ kernel_harmonic(kind, scale, dd, k) @ x.T
            u = TAU * coef[ring_of, k] * np.exp(1j * k * theta)
            contrib = np.real(np.outer(u, u.conj()) * m_k[np.ix_(ring_of, ring_of)])
            e_bb += contrib if k == 0 else 2.0 * contrib
        e_bb /= np.sqrt(np.outer(norm2, norm2))
        out[name] = float(np.trace(ginv @ e_bb)) / AREA
    return out


def main() -> None:
    t0 = time.time()
    rows = []
    for fam, (spec, metric) in FAMILIES.items():
        for alpha in ALPHAS:
            for n_rings in N_RINGS:
                rings = equal_area_family(alpha, n_rings, BUDGET, D_MIN)
                energy = [e["total"] for e in surface_gradient_energy(rings, spec, metric, CYL_RADIUS)]
                cap = capture(rings, spec)
                rows.append({"family": fam, "alpha": alpha, "n_rings": n_rings, "counts": [r.m for r in rings],
                             "energy_max": max(energy), "energy_spread": max(energy) / min(energy), **cap})
    res = {"d_min": D_MIN, "budget": BUDGET, "cylinder_radius": CYL_RADIUS, "rows": rows}

    # twin control: cone-native cells transplanted to the area-matched cylinder
    rings = equal_area_family(1.0, 7, BUDGET, D_MIN)
    spec = FAMILIES["cone-native"][0]
    gc = np.array(density_gram(rings, spec, CONE).G)
    gy = np.array(density_gram(rings, spec, Geometry("cylinder", "area")).G)
    e_cone = [e["total"] for e in surface_gradient_energy(rings, spec, "cone")]
    e_cyl = [e["total"] for e in surface_gradient_energy(rings, spec, "cylinder", CYL_RADIUS)]
    res["twin"] = {"layout": "alpha=1, 7 rings", "max_G_gap": float(np.abs(gc - gy).max()),
                   "energy_cone_metric": e_cone, "energy_cylinder_metric": e_cyl}

    # summaries
    summary = {}
    for fam in FAMILIES:
        fam_rows = [r for r in rows if r["family"] == fam]
        best_energy = min(fam_rows, key=lambda r: r["energy_max"])
        summary[fam] = {"min_max_energy_layout": {k: best_energy[k] for k in ("alpha", "n_rings", "energy_max", "energy_spread")}}
        budget = 1.5 * best_energy["energy_max"]
        admitted = [r for r in fam_rows if r["energy_max"] <= budget]
        summary[fam]["energy_budget"] = budget
        summary[fam]["admitted_alphas"] = sorted({r["alpha"] for r in admitted})
        for field in FIELDS:
            best = max(fam_rows, key=lambda r: r[field])
            best_adm = max(admitted, key=lambda r: r[field])
            per_alpha = {a: max(r[field] for r in fam_rows if r["alpha"] == a) for a in ALPHAS}
            summary[fam][field] = {
                "learned_alpha": best["alpha"], "learned_n_rings": best["n_rings"], "best_capture": best[field],
                "best_capture_by_alpha": per_alpha,
                "best_capture_within_energy_budget": best_adm[field],
                "budget_layout": {"alpha": best_adm["alpha"], "n_rings": best_adm["n_rings"]},
            }
    res["summary"] = summary
    res["seconds"] = round(time.time() - t0, 1)
    OUT.write_text(json.dumps(res, indent=2) + "\n")

    print(f"budget {BUDGET} cells, depth [{D_MIN:.3f}, 1], {len(rows)} layouts, {res['seconds']} s")
    print(f"twin (alpha=1, 7 rings): max |G_cone - G_cyl| = {res['twin']['max_G_gap']:.1e}; "
          f"max energy cone metric {max(e_cone):.0f} vs cylinder metric {max(e_cyl):.0f}")
    for fam, s in summary.items():
        mm = s["min_max_energy_layout"]
        print(f"\n[{fam}] energy-optimal layout: alpha={mm['alpha']} rings={mm['n_rings']} "
              f"(max {mm['energy_max']:.0f}, spread {mm['energy_spread']:.2f}); budget 1.5x admits alpha {s['admitted_alphas']}")
        for field in FIELDS:
            f = s[field]
            curve = "  ".join(f"{a:.2f}:{v:.3f}" for a, v in f["best_capture_by_alpha"].items())
            print(f"  {field:14s} learned alpha={f['learned_alpha']:.2f} (rings {f['learned_n_rings']}) capture {f['best_capture']:.3f}"
                  f" | within budget {f['best_capture_within_energy_budget']:.3f} | by alpha: {curve}")


if __name__ == "__main__":
    main()
