"""Window convergence of the complex transfer ratio, then a noisy freeze.

Window ``K`` keeps the lowest ``K`` eigenmodes of one resolved ``H_A`` and then
the cell-orthogonal interior. ``window=None`` is that resolved space. The
scalar ``w = σ α_ff / α_fe`` is comparable across truncations.

Calibration is two homodyne phases of two probe preparations, at the vacuum
variance the port law actually returns. The estimated weight is frozen. Held-out
records are the four definite pitch/call pairs, read as call-port intensity
over the scale built from the estimated ``α_ff``. Shot count is fixed. Raising
the preparation amplitude is the rescaling whose energy cost is reported.

``PYTHONPATH=. .venv/bin/python lab/transfer_ratio_convergence/run.py``
"""

from __future__ import annotations

import json
import math
from pathlib import Path

import numpy as np

from engine.coherent_bridge.apex_engine import ApexReference
from engine.coherent_bridge.referential_computation import (
    ReferentialComputationEngine,
    UmpireRuleSpec,
)

PROV = "Declared zone rule, transfer-ratio convergence probe"
TAU = 0.18
GAMMA = 0.2
ZETA = 0.0
N_QUAD = 16
REPEATS = 8
ALPHAS = (-2.0, 2.0)
WINDOWS = (40, 80, None)
RECORDS = ((1, 1), (1, -1), (-1, 1), (-1, -1))
OUT = Path(__file__).resolve().parent / "results.json"


def engine(alpha: float, window):
    ref = ApexReference(
        apex_alpha=alpha,
        provenance=PROV,
        resolution=(3, 6),
        cutoff=(0.45, 0.9),
        window=window,
    )
    spec = UmpireRuleSpec(
        apex_reference=ref, rule_sign=1, pitch_cell=0, call_cell=4, amplitude=1.0
    )
    return ReferentialComputationEngine(spec)


def exact_weight(eng):
    cal = eng.fixed_port_transfer_calibration(tau=TAU, gamma=GAMMA)
    return complex(cal["alpha_fe"]), complex(cal["alpha_ff"]), complex(cal["w_e"])


def pack(z: complex):
    return {
        "re": z.real,
        "im": z.imag,
        "abs": abs(z),
        "arg_deg": math.degrees(math.atan2(z.imag, z.real)),
    }


def chord(a: complex, b: complex):
    return abs(a - b)


def ang_diff(a_deg: float, b_deg: float) -> float:
    d = abs(a_deg - b_deg) % 360.0
    return min(d, 360.0 - d)


def homodyne(eng, vector, amplitude, phase, rng):
    eng.reset_to_vacuum()
    eng.system.coherent_write(float(amplitude) * vector)
    eng.system.evolve(TAU, H=eng.system.L, gamma=GAMMA)
    pred = eng.system.predict_port_reading(eng.bf, zeta=ZETA, phase=phase, obs_var=0.0)
    y = pred["y_pred"] + math.sqrt(pred["predictive_var"]) * float(rng.normal())
    return y, float(pred["y_pred"]), float(pred["predictive_var"])


def estimate_beta(eng, vector, amplitude, n, rng):
    scale = math.sqrt(2.0 * (1.0 - ZETA))
    y0 = [homodyne(eng, vector, amplitude, 0.0, rng)[0] for _ in range(n)]
    y1 = [homodyne(eng, vector, amplitude, 0.5 * math.pi, rng)[0] for _ in range(n)]
    return (float(np.mean(y0)) + 1j * float(np.mean(y1))) / scale


def agree_with_frozen(eng, w, alpha_ff_hat, x, c, amplitude):
    eng.reset_to_vacuum()
    a0 = float(amplitude)
    eng.system.coherent_write(float(x) * a0 * complex(w) * eng.fe)
    eng.system.coherent_write(float(c) * a0 * eng.ff)
    eng.system.evolve(TAU, H=eng.system.L, gamma=GAMMA)
    intensity = eng.system.port_intensity(eng.bf, zeta=ZETA)
    scale = 4.0 * (a0 ** 2) * (abs(alpha_ff_hat) ** 2)
    bit = 0.5 * (1.0 + float(x) * float(c))
    return intensity / scale, bit, intensity


def prep_energy(eng, w, amplitude):
    m = float(amplitude) * (complex(w) * eng.fe + eng.ff)
    return float(np.real(np.vdot(m, m)))


def noisy_campaign(eng, amplitude, n_quad, repeats, seed):
    rng = np.random.default_rng(seed)
    rows = []
    for _ in range(repeats):
        beta_fe = estimate_beta(eng, eng.fe, amplitude, n_quad, rng)
        beta_ff = estimate_beta(eng, eng.ff, amplitude, n_quad, rng)
        if abs(beta_fe) < 1e-12:
            continue
        alpha_fe = beta_fe / float(amplitude)
        alpha_ff = beta_ff / float(amplitude)
        w_hat = alpha_ff / alpha_fe
        held = []
        for x, c in RECORDS:
            got, bit, _ = agree_with_frozen(eng, w_hat, alpha_ff, x, c, amplitude)
            held.append({"x": x, "c": c, "read": got, "bit": bit, "abs_err": abs(got - bit)})
        rows.append({
            "w": pack(w_hat),
            "mean_abs_err": float(np.mean([h["abs_err"] for h in held])),
            "held": held,
        })
    return rows


def summarize_campaign(rows, w_true):
    if not rows:
        return {"n": 0}
    ws = np.array([r["w"]["re"] + 1j * r["w"]["im"] for r in rows])
    errs = np.array([r["mean_abs_err"] for r in rows])
    center = complex(np.mean(ws.real), np.mean(ws.imag))
    spread = float(np.sqrt(np.mean(np.abs(ws - center) ** 2)))
    return {
        "n": len(rows),
        "w_mean": pack(center),
        "w_rms_radius": spread,
        "w_chord_to_exact": chord(center, w_true),
        "mean_abs_err_mean": float(errs.mean()),
        "mean_abs_err_std": float(errs.std(ddof=1)) if len(errs) > 1 else 0.0,
    }


def main():
    exact = {}
    engines = {}
    for alpha in ALPHAS:
        exact[str(alpha)] = {}
        engines[alpha] = {}
        for window in WINDOWS:
            eng = engine(alpha, window)
            fe, ff, w = exact_weight(eng)
            engines[alpha][window] = eng
            red = eng.system.apex.reduction
            exact[str(alpha)][str(window)] = {
                "dim": eng.system.dim,
                "full_rank": int(eng.system.apex.full_rank),
                "g_retained": red["g_retained"],
                "alpha_fe": pack(fe),
                "alpha_ff": pack(ff),
                "w": pack(w),
            }
            print(
                f"alpha={alpha:+.0f} window={window} dim={eng.system.dim} "
                f"|w|={abs(w):.4f} arg={math.degrees(math.atan2(w.imag, w.real)):.2f}",
                flush=True,
            )

    convergence = {}
    same = {}
    for alpha in ALPHAS:
        full = exact[str(alpha)]["None"]["w"]
        w_full = full["re"] + 1j * full["im"]
        row = {}
        for window in (40, 80):
            w = exact[str(alpha)][str(window)]["w"]
            z = w["re"] + 1j * w["im"]
            gap = chord(z, w_full)
            row[str(window)] = {
                "chord_to_full": gap,
                "relative_chord": gap / abs(w_full),
                "arg_error_deg": ang_diff(
                    math.degrees(math.atan2(z.imag, z.real)), full["arg_deg"]
                ),
            }
        w40 = exact[str(alpha)]["40"]["w"]
        w80 = exact[str(alpha)]["80"]["w"]
        z40 = w40["re"] + 1j * w40["im"]
        z80 = w80["re"] + 1j * w80["im"]
        between = chord(z40, z80)
        # Same resolved experiment, and both truncations inside 5% and 5 degrees of it.
        close = all(
            row[k]["relative_chord"] < 0.05 and row[k]["arg_error_deg"] < 5.0
            for k in ("40", "80")
        )
        same[str(alpha)] = close
        convergence[str(alpha)] = {
            "to_full": row,
            "chord_40_to_80": between,
            "relative_40_to_80": between / abs(w_full),
            "approximates_same_resolved_ratio": close,
        }

    # Noisy calibration on the resolved space. Budget: 32 reads × 2 phases × 2 probes.
    reads_per_calibration = 4 * N_QUAD
    campaigns = {}
    for alpha in ALPHAS:
        eng = engines[alpha][None]
        _, _, w_true = exact_weight(eng)
        unit_energy = prep_energy(eng, 1.0 + 0.0j, 1.0)
        true_energy = prep_energy(eng, w_true, 1.0)
        by_amp = {}
        required = None
        for amplitude in (1.0, 4.0, 16.0):
            rows = noisy_campaign(eng, amplitude, N_QUAD, REPEATS, seed=1000 + int(10 * alpha) + int(amplitude))
            summary = summarize_campaign(rows, w_true)
            energy = prep_energy(eng, w_true, amplitude)
            summary["preparation_energy_agree"] = energy
            summary["energy_versus_a0_1"] = energy / true_energy
            summary["energy_versus_unit_weight"] = energy / (amplitude ** 2 * unit_energy)
            by_amp[str(amplitude)] = summary
            print(
                f"noisy alpha={alpha:+.0f} a0={amplitude} "
                f"err={summary['mean_abs_err_mean']:.4f} "
                f"chord={summary['w_chord_to_exact']:.4f}",
                flush=True,
            )
            if required is None and summary["mean_abs_err_mean"] < 0.05:
                required = {
                    "amplitude": amplitude,
                    "energy_factor_vs_a0_1": energy / true_energy,
                    "energy_factor_vs_unit_weight_at_a0_1": true_energy / unit_energy,
                    "mean_abs_err": summary["mean_abs_err_mean"],
                }
        campaigns[str(alpha)] = {
            "reads_per_calibration": reads_per_calibration,
            "held_out_records": [list(r) for r in RECORDS],
            "repeats": REPEATS,
            "by_amplitude": by_amp,
            "required_rescaling": required,
        }

    payload = {
        "status": "explore",
        "tau": TAU,
        "gamma": GAMMA,
        "zeta": ZETA,
        "n_per_quadrature": N_QUAD,
        "same_resolved_experiment": True,
        "ratio_converged_at_40_and_80": all(same.values()),
        "exact": exact,
        "convergence": convergence,
        "noisy": campaigns,
    }
    OUT.write_text(json.dumps(payload, indent=2))
    print("wrote", OUT)


if __name__ == "__main__":
    main()
