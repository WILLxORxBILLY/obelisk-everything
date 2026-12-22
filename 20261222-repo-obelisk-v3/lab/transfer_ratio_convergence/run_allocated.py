"""Allocated calibration and noisy held-out decisions on the resolved space.

The truth is the window=None transfer ratio already measured. A pilot estimates
|w|; its reads count. The remaining calibration reads obey N_fe / N_ff ≈ |w|.
The declared bounds are |w| ≤ 8 and preparation amplitude 1. The energy cap is
the maximum agree-record energy on that disk. Held-out records are read with
two destructive homodyne shots, not with the expected intensity.

``PYTHONUNBUFFERED=1 PYTHONPATH=. .venv/bin/python lab/transfer_ratio_convergence/run_allocated.py``
"""

from __future__ import annotations

import json
import math
from pathlib import Path

import numpy as np

import importlib.util

_spec = importlib.util.spec_from_file_location(
    "transfer_ratio_run", Path(__file__).resolve().parent / "run.py"
)
_run = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_run)
ALPHAS = _run.ALPHAS
RECORDS = _run.RECORDS
engine = _run.engine
exact_weight = _run.exact_weight
homodyne = _run.homodyne
pack = _run.pack
prep_energy = _run.prep_energy

W_MAX = 8.0
A0_FLOOR = 1.0
BUDGET = 96
PILOT_PER_PHASE = 4
REPEATS = 20
OUT = Path(__file__).resolve().parent / "allocated_results.json"
SCALE = math.sqrt(2.0)


def project_weight(w: complex) -> tuple[complex, bool]:
    if abs(w) <= W_MAX:
        return w, False
    return w / abs(w) * W_MAX, True


def split_reads(n_cal: int, ratio: float) -> tuple[int, int]:
    """Return even (N_fe, N_ff) with N_fe / N_ff ≈ ratio and N_fe + N_ff = n_cal."""
    ratio = max(float(ratio), 1e-3)
    n_ff = int(round(n_cal / (1.0 + ratio)))
    n_ff -= n_ff % 2
    n_ff = min(max(n_ff, 2), n_cal - 2)
    n_fe = n_cal - n_ff
    if n_fe % 2:
        n_fe -= 1
        n_ff += 1
    return n_fe, n_ff


def beta_from_shots(eng, prepare, n_phase: int, rng) -> tuple[complex, float]:
    y0, vars0 = [], []
    y1, vars1 = [], []
    for _ in range(n_phase):
        y, _, var = prepare(0.0)
        y0.append(y)
        vars0.append(var)
        y, _, var = prepare(0.5 * math.pi)
        y1.append(y)
        vars1.append(var)
    beta = (float(np.mean(y0)) + 1j * float(np.mean(y1))) / SCALE
    # Known meter variance on each averaged quadrature, converted to |β|² units.
    noise = (float(np.mean(vars0)) + float(np.mean(vars1))) / (n_phase * SCALE**2)
    return beta, noise


def probe(eng, vector, amplitude, phase, rng):
    return homodyne(eng, vector, amplitude, phase, rng)


def estimate_alpha(eng, vector, amplitude, n_phase, rng) -> tuple[complex, float]:
    def prepare(phase, eng=eng, vector=vector, amplitude=amplitude, rng=rng):
        return probe(eng, vector, amplitude, phase, rng)

    beta, noise = beta_from_shots(eng, prepare, n_phase, rng)
    return beta / float(amplitude), noise


def record_shot(eng, w, x, c, amplitude, phase, rng):
    eng.reset_to_vacuum()
    a0 = float(amplitude)
    eng.system.coherent_write(float(x) * a0 * complex(w) * eng.fe)
    eng.system.coherent_write(float(c) * a0 * eng.ff)
    eng.system.evolve(0.18, H=eng.system.L, gamma=0.2)
    pred = eng.system.predict_port_reading(eng.bf, zeta=0.0, phase=phase, obs_var=0.0)
    y = pred["y_pred"] + math.sqrt(pred["predictive_var"]) * float(rng.normal())
    return y, float(pred["predictive_var"])


def decide(eng, w, alpha_ff_hat, x, c, amplitude, rng):
    shots = {0.0: None, 0.5 * math.pi: None}
    variances = []
    for phase in (0.0, 0.5 * math.pi):
        y, var = record_shot(eng, w, x, c, amplitude, phase, rng)
        shots[phase] = y
        variances.append(var)
    beta = (shots[0.0] + 1j * shots[0.5 * math.pi]) / SCALE
    raw = abs(beta) ** 2
    debiased = max(0.0, raw - sum(variances) / SCALE**2)
    scale_unit = 4.0 * float(amplitude) ** 2 * abs(alpha_ff_hat) ** 2
    norm = debiased / scale_unit if scale_unit > 0.0 else float("inf")
    bit = 0.5 * (1.0 + float(x) * float(c))
    call = 1.0 if norm >= 0.5 else 0.0
    return {
        "x": int(x),
        "c": int(c),
        "bit": bit,
        "normalized": norm,
        "intensity_abs_err": abs(norm - bit),
        "classification_err": 0.0 if call == bit else 1.0,
    }


def energy_cap(eng) -> float:
    """Maximum agree-record energy on the declared disk |w| = 8 at amplitude 1."""
    return max(
        prep_energy(eng, W_MAX * np.exp(1j * theta), A0_FLOOR)
        for theta in np.linspace(0.0, 2.0 * math.pi, 16, endpoint=False)
    )


def campaign(eng, mode: str, rng, e_cap: float) -> dict:
    pilot_budget = 2 * 2 * PILOT_PER_PHASE
    decision_reads = len(RECORDS) * 2
    if mode == "ratio":
        beta_fe, _ = beta_from_shots(
            eng,
            lambda phase: probe(eng, eng.fe, A0_FLOOR, phase, rng),
            PILOT_PER_PHASE,
            rng,
        )
        beta_ff, _ = beta_from_shots(
            eng,
            lambda phase: probe(eng, eng.ff, A0_FLOOR, phase, rng),
            PILOT_PER_PHASE,
            rng,
        )
        w_pilot = beta_ff / beta_fe if abs(beta_fe) > 1e-12 else 1.0 + 0.0j
        w_for_split, _ = project_weight(complex(w_pilot))
        cal_reads = BUDGET - pilot_budget - decision_reads
        n_fe, n_ff = split_reads(cal_reads, abs(w_for_split))
        pilot_reads = pilot_budget
        pilot_abs = abs(complex(w_pilot))
    else:
        w_pilot = None
        pilot_abs = None
        # No pilot. Every non-decision read is split equally.
        n_fe, n_ff = split_reads(BUDGET - decision_reads, 1.0)
        pilot_reads = 0
    # Amplitude stays at 1. The weight disk is what keeps the preparation inside the cap.
    a0 = A0_FLOOR
    alpha_fe, _ = estimate_alpha(eng, eng.fe, a0, n_fe // 2, rng)
    alpha_ff, _ = estimate_alpha(eng, eng.ff, a0, n_ff // 2, rng)
    if abs(alpha_fe) < 1e-12:
        w_hat, clipped = 1.0 + 0.0j, True
    else:
        w_hat, clipped = project_weight(alpha_ff / alpha_fe)
    held = [decide(eng, w_hat, alpha_ff, x, c, a0, rng) for x, c in RECORDS]
    realized = prep_energy(eng, w_hat, a0)
    return {
        "pilot_abs_w": None if w_pilot is None else abs(complex(w_pilot)),
        "n_fe": n_fe,
        "n_ff": n_ff,
        "n_pilot": pilot_reads,
        "n_decision": decision_reads,
        "n_total": n_fe + n_ff + pilot_reads + decision_reads,
        "a0": a0,
        "clipped": clipped,
        "w": pack(w_hat),
        "realized_energy": realized,
        "energy_cap": e_cap,
        "within_energy_cap": realized <= e_cap * (1.0 + 1e-9),
        "mean_intensity_abs_err": float(np.mean([h["intensity_abs_err"] for h in held])),
        "classification_err": float(np.mean([h["classification_err"] for h in held])),
        "held": held,
    }


def aggregate(rows: list[dict], w_true: complex) -> dict:
    cls = np.array([r["classification_err"] for r in rows])
    inten = np.array([r["mean_intensity_abs_err"] for r in rows])
    ws = np.array([r["w"]["re"] + 1j * r["w"]["im"] for r in rows])
    center = complex(float(np.mean(ws.real)), float(np.mean(ws.imag)))
    return {
        "repeats": len(rows),
        "classification_error": float(cls.mean()),
        "classification_error_std": float(cls.std(ddof=1)),
        "normalized_intensity_error": float(inten.mean()),
        "normalized_intensity_error_std": float(inten.std(ddof=1)),
        "w_mean": pack(center),
        "w_rms_radius": float(np.sqrt(np.mean(np.abs(ws - center) ** 2))),
        "w_chord_to_resolved": float(abs(center - w_true)),
        "mean_n_fe": float(np.mean([r["n_fe"] for r in rows])),
        "mean_n_ff": float(np.mean([r["n_ff"] for r in rows])),
        "mean_a0": float(np.mean([r["a0"] for r in rows])),
        "clip_rate": float(np.mean([r["clipped"] for r in rows])),
        "mean_realized_energy": float(np.mean([r["realized_energy"] for r in rows])),
        "energy_cap": rows[0]["energy_cap"],
        "fraction_within_energy_cap": float(np.mean([r["within_energy_cap"] for r in rows])),
    }


def main():
    payload = {
        "resolved_space": True,
        "budget_reads": BUDGET,
        "pilot_reads_if_used": 2 * 2 * PILOT_PER_PHASE,
        "decision_reads": len(RECORDS) * 2,
        "declared_bounds": {"abs_w_max": W_MAX, "a0_floor": A0_FLOOR},
        "allocation_rule": "N_fe/N_ff ≈ |w_pilot|, pilot counted, |w| projected onto the declared disk",
        "alphas": {},
    }
    for alpha in ALPHAS:
        eng = engine(alpha, None)
        fe, ff, w_true = exact_weight(eng)
        e_cap = energy_cap(eng)
        e_true = prep_energy(eng, w_true, A0_FLOOR)
        print(
            f"resolved alpha={alpha:+.0f} |w|={abs(w_true):.4f} "
            f"E(|w|)={e_true:.3f} E(cap)={e_cap:.3f}",
            flush=True,
        )
        out = {
            "resolved_w": pack(w_true),
            "resolved_alpha_fe": pack(fe),
            "resolved_alpha_ff": pack(ff),
            "energy_at_resolved_w_a0_1": e_true,
            "energy_cap_abs_w_8_a0_1": e_cap,
        }
        for mode, seed in (("ratio", 7), ("equal", 11)):
            rng = np.random.default_rng(seed + (0 if alpha < 0 else 100) + int(10 * abs(alpha)))
            rows = [campaign(eng, mode, rng, e_cap) for _ in range(REPEATS)]
            summary = aggregate(rows, w_true)
            out[mode] = summary
            print(
                f"  {mode:5} class={summary['classification_error']:.3f} "
                f"intensity={summary['normalized_intensity_error']:.3f} "
                f"Nfe/Nff={summary['mean_n_fe']:.0f}/{summary['mean_n_ff']:.0f} "
                f"a0={summary['mean_a0']:.2f} clip={summary['clip_rate']:.2f}",
                flush=True,
            )
        payload["alphas"][str(alpha)] = out
    OUT.write_text(json.dumps(payload, indent=2))
    print("wrote", OUT, flush=True)


if __name__ == "__main__":
    main()
