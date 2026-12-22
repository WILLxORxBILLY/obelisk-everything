"""Decision limit with an oracle weight on the resolved space.

The 96-read pilot allocation in allocated_results.json stays the negative
result. Here the weight and the output scale are the exact resolved values.
Observations are the port homodyne. The optimal rule is the likelihood for a
Gaussian centered at zero against an equal mixture of the two opposite agree
amplitudes. The intensity rule thresholds the debiased normalized intensity at
one half.

Two-shot trials use one read at each phase. The 96-read budget is then split
evenly across the four records. Calibration is not estimated.

``PYTHONUNBUFFERED=1 PYTHONPATH=. .venv/bin/python lab/transfer_ratio_convergence/run_decision_limit.py``
"""

from __future__ import annotations

import importlib.util
import json
import math
from pathlib import Path

import numpy as np

_spec = importlib.util.spec_from_file_location(
    "transfer_ratio_run", Path(__file__).resolve().parent / "run.py"
)
_run = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_run)

ALPHAS = _run.ALPHAS
RECORDS = _run.RECORDS
TAU = _run.TAU
GAMMA = _run.GAMMA
engine = _run.engine
exact_weight = _run.exact_weight
pack = _run.pack
prep_energy = _run.prep_energy

W_MAX = 8.0
A0 = 1.0
BUDGET = 96
SHOT_REPEATS = 80
BUDGET_REPEATS = 24
SCALE = math.sqrt(2.0)
OUT = Path(__file__).resolve().parent / "decision_results.json"


def log_gauss(y: float, mean: float, var: float) -> float:
    return -0.5 * (y - mean) ** 2 / var - 0.5 * math.log(2.0 * math.pi * var)


def component_ll(y0: float, y1: float, beta: complex, var: float) -> float:
    return log_gauss(y0, SCALE * beta.real, var) + log_gauss(y1, SCALE * beta.imag, var)


def mixture_ll(y0: float, y1: float, beta_plus: complex, var: float) -> float:
    a = component_ll(y0, y1, beta_plus, var)
    b = component_ll(y0, y1, -beta_plus, var)
    top = a if a > b else b
    return top + math.log(0.5 * (math.exp(a - top) + math.exp(b - top)))


def likelihood_call(y0: float, y1: float, beta_plus: complex, var: float) -> float:
    agree = mixture_ll(y0, y1, beta_plus, var)
    disagree = component_ll(y0, y1, 0.0 + 0.0j, var)
    return 1.0 if agree > disagree else 0.0


def intensity_call(y0: float, y1: float, var: float, n: int, scale_unit: float):
    beta_hat = (y0 + 1j * y1) / SCALE
    bias = 2.0 * (var / n) / SCALE**2
    normalized = max(0.0, abs(beta_hat) ** 2 - bias) / scale_unit
    return (1.0 if normalized >= 0.5 else 0.0), normalized


def prepare_and_read(eng, w: complex, x: int, c: int, phase: float, rng):
    eng.reset_to_vacuum()
    eng.system.coherent_write(float(x) * A0 * w * eng.fe)
    eng.system.coherent_write(float(c) * A0 * eng.ff)
    eng.system.evolve(TAU, H=eng.system.L, gamma=GAMMA)
    pred = eng.system.predict_port_reading(eng.bf, zeta=0.0, phase=phase, obs_var=0.0)
    y = pred["y_pred"] + math.sqrt(pred["predictive_var"]) * float(rng.normal())
    return y, float(pred["y_pred"]), float(pred["predictive_var"])


def sample_means(eng, w, x, c, n_phase: int, rng):
    y0, m0, v0 = [], [], []
    y1, m1, v1 = [], [], []
    for _ in range(n_phase):
        y, mean, var = prepare_and_read(eng, w, x, c, 0.0, rng)
        y0.append(y)
        m0.append(mean)
        v0.append(var)
        y, mean, var = prepare_and_read(eng, w, x, c, 0.5 * math.pi, rng)
        y1.append(y)
        m1.append(mean)
        v1.append(var)
    return (
        float(np.mean(y0)),
        float(np.mean(y1)),
        float(np.mean(m0)),
        float(np.mean(m1)),
        float(np.mean(v0 + v1)),
    )


def score_batch(eng, w, beta_plus, scale_exact, scale_wrong, n_phase, rng):
    rows = []
    for x, c in RECORDS:
        y0, y1, _m0, _m1, var = sample_means(eng, w, x, c, n_phase, rng)
        bit = 0.5 * (1.0 + float(x) * float(c))
        var_mean = var / n_phase
        lr = likelihood_call(y0, y1, beta_plus, var_mean)
        inten, norm = intensity_call(y0, y1, var, n_phase, scale_exact)
        wrong, norm_wrong = intensity_call(y0, y1, var, n_phase, scale_wrong)
        rows.append({
            "bit": bit,
            "likelihood_err": 0.0 if lr == bit else 1.0,
            "intensity_err": 0.0 if inten == bit else 1.0,
            "intensity_abs": abs(norm - bit),
            "wrong_scale_err": 0.0 if wrong == bit else 1.0,
            "wrong_scale_abs": abs(norm_wrong - bit),
        })
    return rows


def summarize(batches, key):
    per = np.array([float(np.mean([r[key] for r in rows])) for rows in batches])
    mean = float(per.mean())
    std = float(per.std(ddof=1))
    return {
        "mean": mean,
        "std_across_repeats": std,
        "standard_error": std / math.sqrt(len(per)),
        "repeats": len(per),
        "decisions_per_repeat": len(batches[0]),
    }


def check_means(eng, w, alpha_ff):
    worst = 0.0
    meter = None
    for x, c in RECORDS:
        _y0, _y1, m0, m1, var = sample_means(eng, w, x, c, 1, np.random.default_rng(0))
        beta = A0 * alpha_ff * (float(x) + float(c))
        worst = max(worst, abs(m0 - SCALE * beta.real), abs(m1 - SCALE * beta.imag))
        meter = var
    if worst > 1e-8:
        raise RuntimeError(f"homodyne mean disagrees with a0*alpha_ff*(x+c) by {worst}")
    return meter


def analytic_bayes(mu: float, var: float) -> float:
    """Equal prior on agree and disagree. Agree is an equal mixture of ±μ."""
    t = mu * mu / (2.0 * var)
    level = math.exp(t)
    arcosh = math.log(level + math.sqrt(max(level * level - 1.0, 0.0)))
    thresh = arcosh * var / mu
    std = math.sqrt(var)

    def phi(z):
        return 0.5 * (1.0 + math.erf(z / math.sqrt(2.0)))

    false_agree = 2.0 * (1.0 - phi(thresh / std))
    miss = phi((thresh - mu) / std) - phi((-thresh - mu) / std)
    return 0.5 * (false_agree + miss)


def main():
    payload = {
        "calibration": "oracle diagnostic, not estimated",
        "negative_result_preserved": "allocated_results.json",
        "bounds": {"abs_w_max": W_MAX, "amplitude": A0},
        "budget_reads": BUDGET,
        "likelihood": "Gaussian at 0 versus equal mixture of the two opposite agree amplitudes",
        "alphas": {},
    }
    for alpha in ALPHAS:
        eng = engine(alpha, None)
        _fe, alpha_ff, w = exact_weight(eng)
        if abs(w) > W_MAX:
            raise RuntimeError("resolved weight exceeds the declared disk")
        meter = check_means(eng, w, alpha_ff)
        beta_plus = 2.0 * A0 * alpha_ff
        scale_exact = abs(beta_plus) ** 2
        scale_wrong = scale_exact / 4.0
        mu = SCALE * abs(beta_plus)
        print(
            f"alpha={alpha:+.0f} |alpha_ff|={abs(alpha_ff):.4f} "
            f"signal={mu:.4f} meter_var={meter:.4f} "
            f"analytic_2shot={analytic_bayes(mu, meter):.4f}",
            flush=True,
        )
        two = []
        rng = np.random.default_rng(50 + int(10 * abs(alpha)) + (0 if alpha < 0 else 100))
        for _ in range(SHOT_REPEATS):
            two.append(score_batch(eng, w, beta_plus, scale_exact, scale_wrong, 1, rng))
        n_phase = BUDGET // (len(RECORDS) * 2)
        if n_phase * len(RECORDS) * 2 != BUDGET:
            raise RuntimeError("budget does not split evenly")
        full = []
        rng_b = np.random.default_rng(90 + int(10 * abs(alpha)) + (0 if alpha < 0 else 100))
        for _ in range(BUDGET_REPEATS):
            full.append(score_batch(eng, w, beta_plus, scale_exact, scale_wrong, n_phase, rng_b))
        entry = {
            "resolved_w": pack(w),
            "resolved_alpha_ff": pack(alpha_ff),
            "signal_mean": mu,
            "meter_variance": meter,
            "energy_at_resolved_w": prep_energy(eng, w, A0),
            "two_shots_per_record": {
                "shots_per_phase": 1,
                "reads_per_repeat": 8,
                "likelihood": summarize(two, "likelihood_err"),
                "intensity_threshold": summarize(two, "intensity_err"),
                "intensity_threshold_normalized_error": summarize(two, "intensity_abs"),
                "wrong_normalization_classification": summarize(two, "wrong_scale_err"),
                "wrong_normalization_intensity_error": summarize(two, "wrong_scale_abs"),
                "analytic_likelihood_error": analytic_bayes(mu, meter),
            },
            "budget_96_oracle_calibration": {
                "shots_per_phase": n_phase,
                "reads_per_repeat": BUDGET,
                "likelihood": summarize(full, "likelihood_err"),
                "intensity_threshold": summarize(full, "intensity_err"),
                "intensity_threshold_normalized_error": summarize(full, "intensity_abs"),
                "analytic_likelihood_error": analytic_bayes(mu, meter / n_phase),
            },
        }
        payload["alphas"][str(alpha)] = entry
        print(
            f"  2-shot likelihood={entry['two_shots_per_record']['likelihood']['mean']:.3f} "
            f"intensity={entry['two_shots_per_record']['intensity_threshold']['mean']:.3f} "
            f"96-read likelihood={entry['budget_96_oracle_calibration']['likelihood']['mean']:.3f}",
            flush=True,
        )
    OUT.write_text(json.dumps(payload, indent=2))
    print("wrote", OUT, flush=True)


if __name__ == "__main__":
    main()
