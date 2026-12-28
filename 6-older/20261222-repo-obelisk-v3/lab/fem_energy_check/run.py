"""Independent finite-element check of the gradient-budget result (lab/gradient_budget_probe/).

The probe computes each cell's Dirichlet energy from a hand-derived metric formula
(engine/coherent_bridge/density_pyramid.surface_gradient_energy). This check shares only the
cells themselves (the same rings, hat profiles and Fejer bumps) and recomputes everything else:

  * the surface metric is not written down: it is built at every quadrature point from the
    3D embedding, g = J^T J, with J taken by central differences of the embedding map
      cone      q(D, theta) = (D cos theta, D sin theta, 1 - D)
      cylinder  q(D, theta) = (R cos theta, R sin theta, sqrt(2) D^2 / (2 R))   (R dz = sqrt(2) D dD,
                the area-matched cylinder the probe uses)
  * energy and mass are assembled by scikit-fem with quadratic (P2) triangles on the (D, theta)
    parameter domain, E = int g^{ab} d_a phi d_b phi sqrt(det g), |phi|^2 = int phi^2 sqrt(det g);
  * the Gram matrix of a whole layout is assembled from the same FEM mass matrix on each surface.

Readouts: per-ring normalized energy E / |phi|^2 against the engine, mesh convergence, the twin
control (same G, different energy), the per-ring spread for alpha in {0, 1/2, 1, 3/2, 2}, and the
Gram matrix on both surfaces against engine density_gram.

Run: PYTHONPATH=. .venv/bin/python lab/fem_energy_check/run.py
"""
from __future__ import annotations

import json
import math
import sys
import time
from pathlib import Path

import numpy as np
from skfem import Basis, BilinearForm, ElementTriP2, Functional, MeshTri

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))

from engine.coherent_bridge.density_pyramid import (  # noqa: E402
    CONE,
    Geometry,
    ModeSpec,
    density_gram,
    equal_area_family,
    exact_pyramid,
    fejer_coefficient,
    fejer_order,
    meridional_value,
    surface_gradient_energy,
)

OUT = Path(__file__).resolve().parent / "results.json"
TAU = 2.0 * math.pi
R_CYL = 1.0
D_MIN = exact_pyramid(3, 5)[0].d_a  # same depth range as the probe
BUDGET = 121
N_RINGS = 7
ALPHAS = [0.0, 0.5, 1.0, 1.5, 2.0]
CONE_NATIVE = ModeSpec(meridional="hat", radial="shell", convention="area", meridional_coordinate="depth")
CYL_NATIVE = ModeSpec(meridional="hat", radial="shell", convention="area", meridional_coordinate="area_u")
RESOLUTIONS = [(8, 128), (16, 256), (32, 512)]  # (elements per depth segment, elements around theta)
FD_STEP = 1e-6


# ------------------------------------------------------------------------------ embeddings


def embed(surface: str, d: np.ndarray, th: np.ndarray) -> np.ndarray:
    if surface == "cone":
        return np.stack([d * np.cos(th), d * np.sin(th), 1.0 - d])
    return np.stack([R_CYL * np.cos(th), R_CYL * np.sin(th), math.sqrt(2.0) * d * d / (2.0 * R_CYL)])


def metric(surface: str, d: np.ndarray, th: np.ndarray):
    """(g^{-1}, sqrt det g) at the given points, from the embedding's Jacobian (central differences)."""
    j_d = (embed(surface, d + FD_STEP, th) - embed(surface, d - FD_STEP, th)) / (2.0 * FD_STEP)
    j_t = (embed(surface, d, th + FD_STEP) - embed(surface, d, th - FD_STEP)) / (2.0 * FD_STEP)
    g11 = (j_d * j_d).sum(axis=0)
    g12 = (j_d * j_t).sum(axis=0)
    g22 = (j_t * j_t).sum(axis=0)
    det = g11 * g22 - g12 * g12
    return (g22 / det, -g12 / det, g11 / det), np.sqrt(det)


def make_forms(surface: str):
    @Functional
    def energy(w):
        (i11, i12, i22), sq = metric(surface, w.x[0], w.x[1])
        du = w["u"].grad
        return (i11 * du[0] ** 2 + 2.0 * i12 * du[0] * du[1] + i22 * du[1] ** 2) * sq

    @Functional
    def mass(w):
        _, sq = metric(surface, w.x[0], w.x[1])
        return w["u"].value ** 2 * sq

    @BilinearForm
    def mass_matrix(u, v, w):
        _, sq = metric(surface, w.x[0], w.x[1])
        return u * v * sq

    return energy, mass, mass_matrix


FORMS = {s: make_forms(s) for s in ("cone", "cylinder")}


# ------------------------------------------------------------------------------ cells (shared definition)


def fejer(m: int, delta: np.ndarray) -> np.ndarray:
    out = np.full_like(delta, fejer_coefficient(m, 0))
    for k in range(1, fejer_order(m) + 1):
        out += 2.0 * fejer_coefficient(m, k) * np.cos(k * delta)
    return out


def cell_values(ring, j: int, spec: ModeSpec, d: np.ndarray, th: np.ndarray) -> np.ndarray:
    g = np.array([meridional_value(ring, x, spec.meridional, spec.meridional_coordinate) for x in d])
    return g * fejer(ring.m, th - ring.theta(j))


# ------------------------------------------------------------------------------ meshes


def depth_nodes(breaks, per_segment: int) -> np.ndarray:
    pts = sorted(set(round(b, 15) for b in breaks))
    nodes = [pts[0]]
    for lo, hi in zip(pts[:-1], pts[1:]):
        if hi - lo > 1e-12:
            nodes += list(np.linspace(lo, hi, per_segment + 1)[1:])
    return np.array(nodes)


def basis_on(d_nodes: np.ndarray, n_theta: int) -> Basis:
    mesh = MeshTri.init_tensor(d_nodes, np.linspace(0.0, TAU, n_theta + 1))
    return Basis(mesh, ElementTriP2())


def ring_energy_fem(ring, spec: ModeSpec, surface: str, per_segment: int, n_theta: int) -> float:
    basis = basis_on(depth_nodes([ring.d_a, ring.d_b], per_segment), n_theta)
    d, th = basis.doflocs
    u = cell_values(ring, 0, spec, d, th)
    energy, mass, _ = FORMS[surface]
    field = basis.interpolate(u)
    return float(energy.assemble(basis, u=field) / mass.assemble(basis, u=field))


def rel(a: float, b: float) -> float:
    return abs(a - b) / abs(b)


# ------------------------------------------------------------------------------ main


def main() -> None:
    t0 = time.time()
    res = {"d_min": D_MIN, "budget": BUDGET, "n_rings": N_RINGS, "cylinder_radius": R_CYL,
           "resolutions": RESOLUTIONS, "element": "P2 triangles (scikit-fem)",
           "metric_source": "g = J^T J from the 3D embedding, central differences"}

    # 1. per-ring energy against the engine, all alphas, three resolutions
    cases = [("cone-native", CONE_NATIVE, "cone"), ("cone-native", CONE_NATIVE, "cylinder"),
             ("cylinder-native", CYL_NATIVE, "cylinder")]
    rows = []
    worst = 0.0
    for alpha in ALPHAS:
        rings = equal_area_family(alpha, N_RINGS, BUDGET, D_MIN)
        for fam, spec, surface in cases:
            engine = [e["total"] for e in surface_gradient_energy(rings, spec, surface, R_CYL)]
            fem = {f"{ps}x{nt}": [ring_energy_fem(r, spec, surface, ps, nt) for r in rings] for ps, nt in RESOLUTIONS}
            finest = fem[f"{RESOLUTIONS[-1][0]}x{RESOLUTIONS[-1][1]}"]
            gap = max(rel(f, e) for f, e in zip(finest, engine))
            worst = max(worst, gap)
            rows.append({
                "alpha": alpha, "family": fam, "surface": surface, "counts": [r.m for r in rings],
                "engine": engine, "fem": fem, "max_rel_gap_finest": gap,
                "max_rel_change_last_refinement": max(rel(a, b) for a, b in zip(
                    fem[f"{RESOLUTIONS[-2][0]}x{RESOLUTIONS[-2][1]}"], finest)),
                "fem_energy_max": max(finest), "fem_spread": max(finest) / min(finest),
                "engine_energy_max": max(engine), "engine_spread": max(engine) / min(engine),
            })
    res["per_ring"] = rows
    res["worst_rel_gap_vs_engine"] = worst

    # 2. Gram matrix of the alpha = 1 layout on both surfaces, against the engine
    rings = equal_area_family(1.0, N_RINGS, BUDGET, D_MIN)
    ps, nt = RESOLUTIONS[-1]
    basis = basis_on(depth_nodes([D_MIN, 1.0] + [v for r in rings for v in (r.d_a, r.d_b)], ps // 2), nt)
    d, th = basis.doflocs
    cells = np.array([cell_values(r, j, CONE_NATIVE, d, th) for r in rings for j in range(r.m)])
    grams = {}
    for surface in ("cone", "cylinder"):
        m = FORMS[surface][2].assemble(basis)
        raw = cells @ (m @ cells.T)
        nrm = np.sqrt(np.diag(raw))
        grams[surface] = raw / np.outer(nrm, nrm)
    g_engine_cone = np.array(density_gram(rings, CONE_NATIVE, CONE).G)
    g_engine_cyl = np.array(density_gram(rings, CONE_NATIVE, Geometry("cylinder", "area")).G)
    res["gram_alpha1"] = {
        "cells": int(cells.shape[0]),
        "fem_cone_vs_fem_cylinder": float(np.abs(grams["cone"] - grams["cylinder"]).max()),
        "fem_cone_vs_engine_cone": float(np.abs(grams["cone"] - g_engine_cone).max()),
        "fem_cylinder_vs_engine_cylinder": float(np.abs(grams["cylinder"] - g_engine_cyl).max()),
        "engine_cone_vs_engine_cylinder": float(np.abs(g_engine_cone - g_engine_cyl).max()),
        "largest_offdiagonal": float(np.abs(grams["cone"] - np.eye(len(cells))).max()),
    }
    res["seconds"] = round(time.time() - t0, 1)
    OUT.write_text(json.dumps(res, indent=2) + "\n")

    print(f"{res['element']}, metric from embedding; depth [{D_MIN:.3f}, 1], {N_RINGS} rings, ~{BUDGET} cells")
    print(f"worst relative gap FEM vs engine (finest mesh, all rings, all cases): {worst:.2e}")
    for r in rows:
        print(f"  alpha={r['alpha']:.1f} {r['family']:15s} on {r['surface']:8s} max {r['fem_energy_max']:8.1f} "
              f"(engine {r['engine_energy_max']:8.1f})  spread {r['fem_spread']:5.2f} (engine {r['engine_spread']:5.2f})"
              f"  gap {r['max_rel_gap_finest']:.1e}  last refinement {r['max_rel_change_last_refinement']:.1e}")
    g = res["gram_alpha1"]
    print(f"Gram (alpha=1, {g['cells']} cells): FEM cone vs FEM cylinder {g['fem_cone_vs_fem_cylinder']:.1e}; "
          f"FEM vs engine {g['fem_cone_vs_engine_cone']:.1e} (cone), {g['fem_cylinder_vs_engine_cylinder']:.1e} (cylinder); "
          f"largest off-diagonal {g['largest_offdiagonal']:.3f}")
    print(f"{res['seconds']} s")


if __name__ == "__main__":
    main()
