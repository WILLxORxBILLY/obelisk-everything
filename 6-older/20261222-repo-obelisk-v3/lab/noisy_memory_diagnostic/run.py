"""Bounded native-engine diagnostic for noisy constitutive memory (theory/dynamics/noisy-memory-contract.md).

Run from the repository root:
    PYTHONPATH=. .venv/bin/python lab/noisy_memory_diagnostic/run.py
Writes results.json next to this file and prints the compact tables in README.md.

Everything is predetermined: one native pair on a four-cell layout, a noncommuting H, distributed process
noise q Re(G) at q in {0, 0.01, 0.04, 0.3} (plus q = 100 for the moment-model stability analysis only), three
centerings (none, fixed background calibrated at z = -1, stationary noise). Two models are run separately:
  engine   = ConstitutiveMemorySystem: z a deterministic controller driven by the moment R (model B);
  sample   = noisy_memory.MicroscopicMemoryPath: z driven by the realized coactivity (model A), seeded paths.
Seeded sample paths are consistency checks, not rare-event estimates: zero observed failures is reported as a
count, never as a zero probability.
"""
from __future__ import annotations

import json
import math
import sys
from pathlib import Path
from typing import Dict, List, Optional, Tuple

import numpy as np

from engine.coherent_bridge.constitutive_memory import ConstitutiveMemorySystem, g_coupling
from engine.coherent_bridge.obelisk_system import ObeliskSystem, ProcessNoise
from engine.coherent_bridge.smooth_profiles import SmoothCell
from engine.coherent_bridge import noisy_memory as nm

ORDERS = (16, 12, 32)
K0, ALPHA = 1.8, 1.0
CELLS = [SmoothCell(0.60, 0.30, 0.0), SmoothCell(0.60, 0.30, 0.9),
         SmoothCell(0.45, 0.15, 2.6), SmoothCell(0.80, 0.20, 4.2)]
PAIR = (0, 1)
NOISE_LEVELS = (0.0, 0.01, 0.04, 0.3)
STABILITY_LEVELS = (0.04, 100.0)
CENTERINGS = ("none", "fixed_background", "stationary_noise")
CLAMP, HOLD, SETTLE, RETAIN, BACKGROUND = 1.2, 6.0, 6.0, 20.0, 20.0
EPS, T_READ, OBS_VAR = 0.5, 0.7, 0.1
DT = 0.02
N_PATHS = 12
SEED = 20261122
OUT = Path(__file__).with_name("results.json")


def base_system() -> ConstitutiveMemorySystem:
    return ConstitutiveMemorySystem("Noisy memory axiom A", CELLS, [PAIR], k0=K0, alpha=ALPHA, orders=ORDERS)


BASE = base_system()
H = BASE.build_hamiltonian(poly_coeffs=(0.0, 0.3), residual_mode="antisymmetric", theta_flow=0.4)
T_PAIR = BASE.templates[0]
COMMUTATOR = float(np.linalg.norm(H @ T_PAIR - T_PAIR @ H))


def noise(q: float) -> Optional[ProcessNoise]:
    return None if q == 0.0 else ProcessNoise.distributed(q)


def stationary_law(s: ConstitutiveMemorySystem, q: float, z: float) -> np.ndarray:
    pn = noise(q)
    if pn is None:
        return np.zeros((2 * s.n_cells, 2 * s.n_cells))
    return s.stationary_covariance(H, process_noise=pn, K_loss=s.generator(np.array([z])))


def build(centering: str, q: float, z0: float) -> ConstitutiveMemorySystem:
    if centering == "none":
        return ConstitutiveMemorySystem("Noisy memory axiom A", CELLS, [PAIR], k0=K0, alpha=ALPHA, z0=z0, orders=ORDERS)
    if centering == "fixed_background":
        probe = base_system()
        probe.set_gaussian_state(np.zeros(probe.n_cells), stationary_law(probe, q, -1.0))
        return ConstitutiveMemorySystem("Noisy memory axiom A", CELLS, [PAIR], k0=K0, alpha=ALPHA, z0=z0,
                                        R_bg=probe.R, orders=ORDERS)
    # q = 0 declares a zero-noise reference (q_bg = 0); the run's process noise is then None, which matches it.
    return ConstitutiveMemorySystem("Noisy memory axiom A", CELLS, [PAIR], k0=K0, alpha=ALPHA, z0=z0,
                                    noise_reference=ProcessNoise.distributed(q), reference_H=H, orders=ORDERS)


# ----------------------------------------------------------------------
# 1. Exact / analysis quantities (frozen stationary analysis and the moment-model Jacobian)
# ----------------------------------------------------------------------


def right_equilibrium(s: ConstitutiveMemorySystem, pn: ProcessNoise) -> Optional[float]:
    """Root of the frozen averaged drift on [0.3, 3] nearest +1 (bisection; None if no sign change)."""
    lo, hi = 0.3, 3.0
    flo = nm.frozen_averaged_drift(s, lo, pn, H)
    fhi = nm.frozen_averaged_drift(s, hi, pn, H)
    if flo * fhi > 0.0:
        return None
    for _ in range(60):
        mid = 0.5 * (lo + hi)
        fm = nm.frozen_averaged_drift(s, mid, pn, H)
        if fm * flo > 0.0:
            lo, flo = mid, fm
        else:
            hi = mid
    return 0.5 * (lo + hi)


def analysis() -> Dict[str, object]:
    rows: List[Dict[str, object]] = []
    for q in STABILITY_LEVELS:
        pn = ProcessNoise.distributed(q)
        g_minus = float(g_coupling(np.array([-1.0]), ALPHA)[0])
        slope = nm.coactivity_slope(BASE, g_minus, pn, H)
        h = 1e-5
        fd = (nm.stationary_coactivity(BASE, g_minus + h, pn, H) - nm.stationary_coactivity(BASE, g_minus - h, pn, H)) / (2 * h)
        for c in CENTERINGS:
            s = build(c, q, -1.0)
            lin = nm.moment_model_linearization(s, -1.0, pn, H)
            rows.append({
                "q": q, "centering": c,
                "F_minus1": nm.frozen_averaged_drift(s, -1.0, pn, H),
                "F_plus1": nm.frozen_averaged_drift(s, 1.0, pn, H),
                "F_prime_minus1": lin["adiabatic_slope"],
                "moment_jacobian_max_real_at_minus1": lin["max_real_part"],
                "fixed_point_residual_at_minus1": lin["fixed_point_residual_force"],
                "right_equilibrium": right_equilibrium(s, pn),
                "criterion_gamma": lin["gamma"], "criterion_rhs": lin["criterion_rhs"],
                "sufficient_stability_criterion": lin["sufficient_stability_criterion"],
                "slope_identity": slope["slope"], "slope_finite_difference": fd, "slope_bound": slope["slope_bound"],
            })
    # The reviewer's analytic 2 x 2 fixture (not native ports): stationary centering, exact equilibrium, unstable.
    g0 = 0.257
    be, bf = np.array([1.0, 0.0]), np.array([g0, math.sqrt(1.0 - g0 * g0)])
    cex = nm.coupled_moment_jacobian(1.0, np.outer(be, bf) + np.outer(bf, be), np.diag([0.0, 5.0]),
                                     1.0e4 * (np.outer(be, be) + np.outer(bf, bf)), 0.5, -1.0, "stationary_noise")
    counterexample = {"kappa": 1.0 - 0.5 * (1.0 + g0), "eigenvalues": [complex(e) for e in cex["eigenvalues"]],
                      "adiabatic_slope": cex["adiabatic_slope"], "gamma": cex["gamma"],
                      "criterion_rhs": cex["criterion_rhs"],
                      "sufficient_stability_criterion": cex["sufficient_stability_criterion"]}
    return {"commutator_norm_H_T": COMMUTATOR, "rows": rows, "stationary_centering_counterexample": counterexample}


# ----------------------------------------------------------------------
# 2. Engine moment model (B): background, write, retention, common probe
# ----------------------------------------------------------------------


def engine_read(s: ConstitutiveMemorySystem, pn: Optional[ProcessNoise], dt: float) -> float:
    shot = s.read_shot(0, EPS, T_READ, 0.0, dt, obs_var=OBS_VAR, H=H, process_noise=pn,
                       observation_mode="classical")
    return float(shot["y_pred"])


def engine_protocol(centering: str, q: float, written: bool, dt: float) -> Dict[str, object]:
    pn = noise(q)
    s = build(centering, q, -1.0)
    n = s.n_cells
    s.reprepare_field(np.zeros(n), stationary_law(s, q, -1.0), "prepare: noise-only stationary law at z = -1")
    target = np.array([[CLAMP, CLAMP]] if written else [[0.0, 0.0]], dtype=complex)
    s.evolve_for(HOLD, dt, H=H, clamp=target, process_noise=pn)
    z_write = float(s.z[0])
    s.evolve_for(SETTLE, dt, H=H, process_noise=pn)
    well = 1.0 if written else -1.0
    P_well = stationary_law(s, q, well)
    mismatch = s.field_return_error(np.zeros(n), P_well)
    s.reprepare_field(np.zeros(n), P_well, f"retention start: stationary law at z = {well:+.0f}")
    s.reset_z_extremes()
    s.evolve_for(RETAIN, dt, H=H, process_noise=pn)
    z_ret, z_min, z_max = float(s.z[0]), float(s.z_min[0]), float(s.z_max[0])
    s.reprepare_field(np.zeros(n), stationary_law(s, q, -1.0), "common probe reference: stationary law at z = -1")
    y = engine_read(s, pn, dt)
    return {"z_after_write": z_write, "z_after_retention": z_ret, "z_min_retention": z_min,
            "z_max_retention": z_max, "field_mismatch_before_reprep": mismatch, "response": y,
            "z_after_read": float(s.z[0]), "interventions": len(s.interventions),
            "reference_mismatch_steps": s.reference_mismatch_steps}


def engine_background(centering: str, q: float, z0: float) -> Dict[str, float]:
    pn = noise(q)
    s = build(centering, q, z0)
    s.reprepare_field(np.zeros(s.n_cells), stationary_law(s, q, z0), f"prepare: stationary law at z = {z0:+.0f}")
    s.reset_z_extremes()
    s.evolve_for(BACKGROUND, DT, H=H, process_noise=pn)
    return {"z0": z0, "z_end": float(s.z[0]), "z_min": float(s.z_min[0]), "z_max": float(s.z_max[0])}


def engine_section() -> Dict[str, object]:
    rows = []
    for q in NOISE_LEVELS:
        for c in CENTERINGS:
            w = engine_protocol(c, q, True, DT)
            r = engine_protocol(c, q, False, DT)
            w_half = engine_protocol(c, q, True, DT / 2)
            r_half = engine_protocol(c, q, False, DT / 2)
            rows.append({
                "q": q, "centering": c,
                "background": [engine_background(c, q, -1.0), engine_background(c, q, 1.0)],
                "written": w, "reference": r,
                "write_success": w["z_after_retention"] > 0.0,
                "reference_switched": r["z_max_retention"] >= 0.0 or r["z_after_write"] >= 0.0,
                "contrast": w["response"] - r["response"],
                "dt_sensitivity": {
                    "z_written": abs(w["z_after_retention"] - w_half["z_after_retention"]),
                    "z_reference": abs(r["z_after_retention"] - r_half["z_after_retention"]),
                    "contrast": abs((w["response"] - r["response"]) - (w_half["response"] - r_half["response"])),
                },
            })
    return {"rows": rows}


# ----------------------------------------------------------------------
# 3. Certificates for the sample-forced memory (model A)
# ----------------------------------------------------------------------


def certificate_section() -> Dict[str, object]:
    rows = []
    for q in NOISE_LEVELS:
        pn = noise(q)
        for c in ("fixed_background", "stationary_noise"):
            s = build(c, q, -1.0)
            for well, label in ((-1.0, "background from z=-1"), (1.0, "retention after write, z>=+1")):
                prep = nm.FieldPreparation(np.zeros(s.n_cells, dtype=complex), stationary_law(s, q, well),
                                           f"declared re-preparation: stationary law at z = {well:+.0f}")
                cert = nm.retention_certificate(s, RETAIN, preparation=prep, process_noise=pn, H=H)
                d = cert.write if well < 0 else cert.erase
                rows.append({"q": q, "centering": c, "case": label, "direction": d.direction,
                             "status": d.status, "bound": d.probability_bound, "threshold": d.threshold,
                             "crossing_x": d.crossing_x, "c": d.exponential_rate_c})
        # Immediately after a write with only a mean reset (no re-preparation). With q = 0 and P_cl = 0, model A
        # and the engine are the same ODE, so the engine's post-write field is model A's exact (deterministic)
        # law. With q > 0 the displacement -m_engine applied to a realized field leaves a law nobody declared.
        s = build("stationary_noise", q, -1.0)
        s.reprepare_field(np.zeros(s.n_cells), stationary_law(s, q, -1.0), "prepare")
        s.evolve_for(HOLD, DT, H=H, clamp=np.array([[CLAMP, CLAMP]], dtype=complex), process_noise=pn)
        s.evolve_for(SETTLE, DT, H=H, process_noise=pn)
        s.drive(-s.mean)
        prep = (nm.FieldPreparation.from_system(s, "exact: q = 0, P_cl = 0, model A = engine") if q == 0.0
                else None)
        cert = nm.retention_certificate(s, RETAIN, preparation=prep, process_noise=pn, H=H,
                                        z0_erase=float(s.z[0]))
        rows.append({"q": q, "centering": "stationary_noise", "case": "after write, mean reset only",
                     "direction": "erase", "status": cert.erase.status, "bound": cert.erase.probability_bound,
                     "threshold": cert.erase.threshold, "crossing_x": cert.erase.crossing_x, "c": None})
    # Accessibility: one declared native source along b_e + b_f.
    be, bf = BASE.ports[0]
    src = ProcessNoise.from_sources((be + bf)[:, None], [2.0], label="source along b_e + b_f")
    s = base_system()
    acc = {}
    for name, Hx in (("H = 0", None), ("noncommuting H", H)):
        cert = nm.retention_certificate(s, RETAIN, preparation=nm.FieldPreparation.vacuum(s.n_cells),
                                        process_noise=src, H=Hx)
        acc[name] = {"accessible_dim": cert.accessible_dim, "write": cert.write.status,
                     "write_bound": cert.write.probability_bound, "erase": cert.erase.status,
                     "erase_bound": cert.erase.probability_bound}
    return {"rows": rows, "accessibility": acc}


# ----------------------------------------------------------------------
# 4. Sample paths of model A (consistency checks; native operators)
# ----------------------------------------------------------------------


def sample_protocol(c: str, q: float, written: bool, rng: np.random.Generator) -> Dict[str, object]:
    pn = noise(q)
    s = build(c, q, -1.0)
    prep0 = nm.FieldPreparation(np.zeros(s.n_cells, dtype=complex), stationary_law(s, q, -1.0), "prep")
    p = nm.MicroscopicMemoryPath(s, nm.sample_preparation(s, prep0, rng), -1.0, rng)
    target = np.array([CLAMP, CLAMP] if written else [0.0, 0.0], dtype=complex)
    p.evolve_for(HOLD, DT, H=H, process_noise=pn, clamp=target)
    p.evolve_for(SETTLE, DT, H=H, process_noise=pn)
    well = 1.0 if written else -1.0
    prep = nm.FieldPreparation(np.zeros(s.n_cells, dtype=complex), stationary_law(s, q, well), "ret")
    p.reprepare(nm.sample_preparation(s, prep, rng), "retention start: stationary law")
    z_start = float(p.z[0])
    p.reset_tracking()
    p.evolve_for(RETAIN, DT, H=H, process_noise=pn)
    crossed = p.first_zero_time is not None
    z_ret = float(p.z[0])
    p.reprepare(nm.sample_preparation(s, prep0, rng), "common probe reference")
    p.drive(s.dual_probe(0, EPS))
    p.evolve_for(T_READ, DT, H=H, process_noise=pn)
    bf = s.ports[0][1]
    return {"z_start_retention": z_start, "z_after_retention": z_ret, "crossed_zero": crossed,
            "response": float(np.real(np.vdot(bf, p.alpha)))}


def sample_background(c: str, q: float, z0: float, rng: np.random.Generator) -> Dict[str, object]:
    pn = noise(q)
    s = build(c, q, z0)
    prep = nm.FieldPreparation(np.zeros(s.n_cells, dtype=complex), stationary_law(s, q, z0), "prep")
    p = nm.MicroscopicMemoryPath(s, nm.sample_preparation(s, prep, rng), z0, rng)
    p.evolve_for(BACKGROUND, DT, H=H, process_noise=pn)
    return {"crossed_zero": p.first_zero_time is not None, "z_end": float(p.z[0])}


def sample_section() -> Dict[str, object]:
    rows = []
    rng = np.random.default_rng(SEED)
    for q in NOISE_LEVELS[1:]:
        for c in CENTERINGS:
            w = [sample_protocol(c, q, True, rng) for _ in range(N_PATHS)]
            r = [sample_protocol(c, q, False, rng) for _ in range(N_PATHS)]
            bg_minus = [sample_background(c, q, -1.0, rng) for _ in range(N_PATHS)]
            bg_plus = [sample_background(c, q, 1.0, rng) for _ in range(N_PATHS)]
            yw = np.array([x["response"] for x in w])
            yr = np.array([x["response"] for x in r])
            rows.append({
                "q": q, "centering": c, "n_paths": N_PATHS,
                "write_success": sum(x["z_after_retention"] > 0.0 for x in w),
                "written_erased_during_retention": sum(x["crossed_zero"] for x in w),
                "reference_switched": sum(x["z_start_retention"] >= 0.0 or x["crossed_zero"] for x in r),
                "background_switch_from_minus1": sum(x["crossed_zero"] for x in bg_minus),
                "background_switch_from_plus1": sum(x["crossed_zero"] for x in bg_plus),
                "contrast_mean": float(yw.mean() - yr.mean()),
                "contrast_se": float(math.sqrt(yw.var(ddof=1) / len(yw) + yr.var(ddof=1) / len(yr))),
                "mean_z_after_retention_written": float(np.mean([x["z_after_retention"] for x in w])),
            })
    return {"rows": rows}


def zero_noise_equivalence() -> Dict[str, float]:
    """With q = 0 and a deterministic field, model A and the engine moment model are the same ODE."""
    s_eng = build("none", 0.0, -1.0)
    s_eng.set_gaussian_state(np.zeros(s_eng.n_cells), np.zeros((2 * s_eng.n_cells, 2 * s_eng.n_cells)))
    p = nm.MicroscopicMemoryPath(build("none", 0.0, -1.0), np.zeros(s_eng.n_cells), -1.0,
                                 np.random.default_rng(0))
    target = np.array([[CLAMP, CLAMP]], dtype=complex)
    s_eng.evolve_for(HOLD, DT, H=H, clamp=target)
    p.evolve_for(HOLD, DT, H=H, clamp=target[0])
    s_eng.evolve_for(SETTLE, DT, H=H)
    p.evolve_for(SETTLE, DT, H=H)
    return {"z_engine": float(s_eng.z[0]), "z_sample": float(p.z[0]),
            "field_difference": float(np.linalg.norm(s_eng.mean - p.alpha))}


def accessibility_paths() -> Dict[str, object]:
    """Native 'noise writes but cannot erase': source along b_e + b_f, H = 0, uncentered (beta = 0)."""
    be, bf = BASE.ports[0]
    src = ProcessNoise.from_sources((be + bf)[:, None], [2.0], label="source along b_e + b_f")
    rng = np.random.default_rng(SEED + 1)
    out = {}
    for z0 in (-1.0, 1.0):
        zmins, crossed = [], 0
        for _ in range(N_PATHS):
            p = nm.MicroscopicMemoryPath(base_system(), np.zeros(BASE.n_cells), z0, rng)
            p.evolve_for(BACKGROUND, DT, H=None, process_noise=src)
            zmins.append(p.z_min)
            crossed += p.first_zero_time is not None
        out[f"from_{z0:+.0f}"] = {"crossed_zero": crossed, "n_paths": N_PATHS, "min_z": float(min(zmins))}
    return out


def dt_coupled_sample() -> Dict[str, object]:
    """Pathwise step-size check for model A: dt and dt/2 on the same Brownian increments (q = 0.04)."""
    q, c = 0.04, "stationary_noise"
    pn = noise(q)
    diffs = []
    agree = 0
    rng = np.random.default_rng(SEED + 2)
    n_paths = 4
    for _ in range(n_paths):
        s = build(c, q, -1.0)
        prep = nm.FieldPreparation(np.zeros(s.n_cells, dtype=complex), stationary_law(s, q, -1.0), "prep")
        a0 = nm.sample_preparation(s, prep, rng)
        coarse = nm.MicroscopicMemoryPath(s, a0, -1.0, rng)
        fine = nm.MicroscopicMemoryPath(build(c, q, -1.0), a0, -1.0, rng)
        target = np.array([CLAMP, CLAMP], dtype=complex)
        n_steps = int(round((HOLD + SETTLE) / DT))
        hold_steps = int(round(HOLD / DT))
        coarse.clamp_ports(target); fine.clamp_ports(target)
        for k in range(n_steps):
            w1 = rng.standard_normal(2 * s.n_cells)
            w2 = rng.standard_normal(2 * s.n_cells)
            coarse.step(DT, H=H, process_noise=pn, normals=[w1, w2])
            fine.step(DT / 2, H=H, process_noise=pn, normals=[w1])
            if k < hold_steps:
                fine.clamp_ports(target)
            fine.step(DT / 2, H=H, process_noise=pn, normals=[w2])
            if k < hold_steps:
                coarse.clamp_ports(target); fine.clamp_ports(target)
        diffs.append(abs(float(coarse.z[0]) - float(fine.z[0])))
        agree += (coarse.z[0] > 0) == (fine.z[0] > 0)
    return {"q": q, "centering": c, "n_paths": n_paths, "max_abs_z_difference": float(max(diffs)),
            "sign_agreement": int(agree)}


def fmt(x: Optional[float], spec: str = ".3g") -> str:
    return "—" if x is None else format(x, spec)


def main() -> int:
    assert isinstance(BASE, ObeliskSystem)
    res = {
        "setup": {"cells": [[c.a, c.b, c.theta] for c in CELLS], "pair": PAIR, "k0": K0, "alpha": ALPHA,
                  "gamma": float(BASE.gammas[0]), "kappa": BASE.kappa, "orders": ORDERS, "dt": DT,
                  "H": "build_hamiltonian((0, 0.3), antisymmetric, theta_flow=0.4)", "commutator_norm": COMMUTATOR,
                  "noise": "ProcessNoise.distributed(q) = q Re(G)", "noise_levels": NOISE_LEVELS,
                  "protocol": {"clamp": CLAMP, "hold": HOLD, "settle": SETTLE, "retain": RETAIN,
                               "background": BACKGROUND, "probe_eps": EPS, "t_read": T_READ, "obs_var": OBS_VAR},
                  "n_paths": N_PATHS, "seed": SEED, "h_star": nm.H_STAR, "x_star": nm.X_STAR},
        "analysis": analysis(),
        "engine": engine_section(),
        "certificates": certificate_section(),
        "sample_paths": sample_section(),
        "zero_noise_equivalence": zero_noise_equivalence(),
        "accessibility_paths": accessibility_paths(),
        "dt_coupled_sample": dt_coupled_sample(),
    }
    OUT.write_text(json.dumps(res, indent=2, default=lambda o: o.tolist() if hasattr(o, "tolist") else str(o)))

    print(f"gamma = {res['setup']['gamma']:.4f}, kappa = {res['setup']['kappa']:.4f}, ||[H, T]|| = {COMMUTATOR:.3f}\n")
    print("Analysis (frozen stationary + exact moment-model Jacobian at z = -1)")
    print("| q | centering | F(-1) | F(+1) | F'(-1) | Jacobian max Re | criterion gamma > rhs | right equilibrium |")
    print("|---|---|---|---|---|---|---|---|")
    for r in res["analysis"]["rows"]:
        print(f"| {r['q']:g} | {r['centering']} | {r['F_minus1']:.2e} | {r['F_plus1']:.3g} | {r['F_prime_minus1']:.3f} "
              f"| {r['moment_jacobian_max_real_at_minus1']:.3f} | {r['criterion_gamma']:.3g} > {r['criterion_rhs']:.3g}: "
              f"{r['sufficient_stability_criterion']} | {fmt(r['right_equilibrium'], '.4f')} |")
    cx = res["analysis"]["stationary_centering_counterexample"]
    print(f"counterexample (2x2 fixture, stationary centering): eigenvalues {[complex(round(e.real, 5), round(e.imag, 5)) for e in cx['eigenvalues']]}, "
          f"criterion {cx['gamma']:.4g} > {cx['criterion_rhs']:.4g}: {cx['sufficient_stability_criterion']}")
    print("\nEngine moment model (B): write + 20 retention + common probe")
    print("| q | centering | bg z_end from -1 / +1 | z after write | z after retention (written / ref) | contrast | dt/2 change in contrast |")
    print("|---|---|---|---|---|---|---|")
    for r in res["engine"]["rows"]:
        bg = r["background"]
        print(f"| {r['q']:g} | {r['centering']} | {bg[0]['z_end']:.4f} / {bg[1]['z_end']:.4f} | {r['written']['z_after_write']:.3f} "
              f"| {r['written']['z_after_retention']:.4f} / {r['reference']['z_after_retention']:.4f} | {r['contrast']:.4f} "
              f"| {r['dt_sensitivity']['contrast']:.1e} |")
    print("\nCertificates for model A (horizon 20)")
    print("| q | centering | case | direction | status | bound | L |")
    print("|---|---|---|---|---|---|---|")
    for r in res["certificates"]["rows"]:
        print(f"| {r['q']:g} | {r['centering']} | {r['case']} | {r['direction']} | {r['status']} | {r['bound']:.2g} | {fmt(r['threshold'])} |")
    for k, v in res["certificates"]["accessibility"].items():
        print(f"accessibility ({k}): dim {v['accessible_dim']}, write {v['write']} ({v['write_bound']:.2g}), "
              f"erase {v['erase']} ({v['erase_bound']:.2g})")
    print(f"\nModel A sample paths ({N_PATHS} seeded paths per arm; counts, not probabilities)")
    print("| q | centering | write success | erased in retention | ref switched | bg switch -1 / +1 | contrast ± se |")
    print("|---|---|---|---|---|---|---|")
    for r in res["sample_paths"]["rows"]:
        print(f"| {r['q']:g} | {r['centering']} | {r['write_success']}/{N_PATHS} | {r['written_erased_during_retention']}/{N_PATHS} "
              f"| {r['reference_switched']}/{N_PATHS} | {r['background_switch_from_minus1']} / {r['background_switch_from_plus1']} "
              f"| {r['contrast_mean']:.3f} ± {r['contrast_se']:.3f} |")
    print("\nzero-noise equivalence:", res["zero_noise_equivalence"])
    print("accessibility paths:", res["accessibility_paths"])
    print("coupled dt check:", res["dt_coupled_sample"])
    return 0


if __name__ == "__main__":
    sys.exit(main())
