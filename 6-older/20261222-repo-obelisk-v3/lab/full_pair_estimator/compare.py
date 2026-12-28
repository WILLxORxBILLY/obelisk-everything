"""One bounded comparison of the contrast estimator, the full-pair likelihood, and a frozen best direction.

Equal allocation on the sum and difference ports. The baseline direction is the best homodyne
at nominal ``g = 0`` and then held fixed. It receives the same number of fresh copies.
No pilot readings: the allocation and the baseline direction are declared, not estimated.
"""
from __future__ import annotations

import math
from typing import Callable, Dict, List, Sequence, Tuple

import numpy as np

from engine.coherent_bridge import coactivity_overhead as co
from engine.coherent_bridge.coactivity_acquisition import (
    estimate_contrast_from_ports,
    estimate_full_pair,
    estimate_single_port_power,
)

BRACKET = (-0.75, 0.75)
TRUE_G = 0.2
NU = 0.5
BUDGETS = (256, 1024, 4096)
TRIALS = 24
SEED = 7


def _ports(e: np.ndarray, f: np.ndarray) -> Tuple[np.ndarray, np.ndarray]:
    plus = (e + f) / math.sqrt(2.0)
    minus = (e - f) / math.sqrt(2.0)
    return plus / np.linalg.norm(plus), minus / np.linalg.norm(minus)


def _variance(levels: np.ndarray, e: np.ndarray, f: np.ndarray, port: np.ndarray) -> Callable[[float], float]:
    cache: Dict[float, float] = {}

    def variance(g: float) -> float:
        key = round(float(g), 10)
        if key not in cache:
            _T, C, _dC = co.stationary_pair(np.diag(np.asarray(levels, dtype=float)), float(g), e, f)
            cache[key] = float(np.real(np.vdot(port, C @ port))) + NU
        return cache[key]

    return variance


def _q_of(levels: np.ndarray, e: np.ndarray, f: np.ndarray) -> Callable[[float], float]:
    def q_of(g: float) -> float:
        _T, C, _dC = co.stationary_pair(np.diag(np.asarray(levels, dtype=float)), float(g), e, f)
        return float(np.real(np.vdot(e, C @ f)))

    return q_of


def fisher_per_reading(levels: np.ndarray, e: np.ndarray, f: np.ndarray, g: float) -> Dict[str, float]:
    """Local Fisher information per physical reading of each design, at the true coupling."""
    plus, minus = _ports(e, f)
    vp, vm = _variance(levels, e, f, plus), _variance(levels, e, f, minus)
    step = 1e-4
    q = _q_of(levels, e, f)
    slope = (q(g + step) - q(g - step)) / (2.0 * step)
    v_plus, v_minus = vp(g), vm(g)
    contrast = slope ** 2 / (v_plus ** 2 + v_minus ** 2)
    # ``n`` readings on each port, ``N = 2n`` physical readings:
    # ``Var(q) = (V+^2 + V-^2) / (2n)``, so total information is ``N * slope^2 / (V+^2 + V-^2)``.

    def one(variance: Callable[[float], float]) -> float:
        deriv = (variance(g + step) - variance(g - step)) / (2.0 * step)
        value = variance(g)
        return 0.5 * (deriv / value) ** 2

    pair = 0.5 * (one(vp) + one(vm))
    best = co.overhead(np.diag(np.asarray(levels, dtype=float)), 0.0, e, f, nu=NU)
    base_var = _variance(levels, e, f, np.asarray(best["port"]))
    return {"contrast": contrast, "full_pair": pair, "best_at_0": one(base_var)}


def fixtures() -> Dict[str, Tuple[np.ndarray, np.ndarray, np.ndarray]]:
    """A two-level control, and the existing three-mode lean where the total slope is comparable to ``q'``."""
    two_e = np.array([1.0, 0.0], dtype=complex)
    two_f = np.array([0.0, 1.0], dtype=complex)
    three = co.three_mode_family(4.0, 0.35)
    return {
        "two-level": (np.array([1.5, -1.5]), two_e, two_f),
        "three-mode": three,
    }


def _draw(variance: float, n: int, rng: np.random.Generator) -> np.ndarray:
    return rng.normal(0.0, math.sqrt(variance), size=n)


def run_trial(levels: np.ndarray, e: np.ndarray, f: np.ndarray, n_total: int,
              rng: np.random.Generator) -> Dict[str, object]:
    if n_total < 2 or n_total % 2:
        raise ValueError("the shared budget is a positive even number of fresh copies")
    plus, minus = _ports(e, f)
    vp, vm = _variance(levels, e, f, plus), _variance(levels, e, f, minus)
    q_of = _q_of(levels, e, f)
    n_each = n_total // 2
    y_plus = _draw(vp(TRUE_G), n_each, rng)
    y_minus = _draw(vm(TRUE_G), n_each, rng)
    contrast = estimate_contrast_from_ports(y_plus, y_minus, q_of=q_of, bracket=BRACKET, n_calibration=0)
    full = estimate_full_pair(y_plus, y_minus, variance_plus=vp, variance_minus=vm, bracket=BRACKET, n_calibration=0)
    best = co.overhead(np.diag(np.asarray(levels, dtype=float)), 0.0, e, f, nu=NU)
    base_port = np.asarray(best["port"])
    vb = _variance(levels, e, f, base_port)
    y_base = _draw(vb(TRUE_G), n_total, rng)
    baseline = estimate_single_port_power(
        y_base, variance_of=vb, bracket=BRACKET, direction_name="best-at-0", n_calibration=0)
    return {"contrast": contrast, "full_pair": full, "best_at_0": baseline}


def _column(fits: Sequence[object], g_true: float) -> Dict[str, float]:
    values = np.array([float(fit.g_hat) for fit in fits], dtype=float)
    ok = np.isfinite(values)
    err = values[ok] - g_true
    return {
        "bias": float(np.mean(err)) if ok.any() else math.nan,
        "rmse": float(np.sqrt(np.mean(err ** 2))) if ok.any() else math.nan,
        "sd": float(np.std(err, ddof=1)) if int(ok.sum()) > 1 else math.nan,
        "boundary": float(np.mean([bool(fit.boundary) for fit in fits])),
        "fail": float(np.mean([bool(fit.failed) or not math.isfinite(fit.g_hat) for fit in fits])),
        "n_physical": int(fits[0].n_physical),
        "n_calibration": int(fits[0].n_calibration),
    }


def run_comparison(trials: int = TRIALS, budgets: Sequence[int] = BUDGETS, seed: int = SEED
                   ) -> List[Dict[str, object]]:
    rng = np.random.default_rng(seed)
    rows: List[Dict[str, object]] = []
    for name, (levels, e, f) in fixtures().items():
        predicted = fisher_per_reading(levels, e, f, TRUE_G)
        for n_total in budgets:
            bag: Dict[str, List[object]] = {"contrast": [], "full_pair": [], "best_at_0": []}
            for _ in range(trials):
                outcome = run_trial(levels, e, f, n_total, rng)
                for key in bag:
                    bag[key].append(outcome[key])
            for key, fits in bag.items():
                row = _column(fits, TRUE_G)
                row.update({"fixture": name, "estimator": key, "predicted_fisher": predicted[key]})
                rows.append(row)
    return rows


def table(rows: Sequence[Dict[str, object]]) -> str:
    head = "fixture | estimator | N | cal | bias | rmse | sd | boundary | fail | rmse*sqrt(N) | 1/sqrt(F)"
    lines = [head, "---|---|---|---|---|---|---|---|---|---|---"]
    for row in rows:
        fisher = float(row["predicted_fisher"])
        scale = 1.0 / math.sqrt(fisher) if fisher > 0.0 else math.nan
        lines.append(
            "{fixture} | {estimator} | {n_physical} | {n_calibration} | {bias:.4f} | {rmse:.4f} | "
            "{sd:.4f} | {boundary:.2f} | {fail:.2f} | {trend:.3f} | {scale:.3f}".format(
                trend=float(row["rmse"]) * math.sqrt(int(row["n_physical"])),
                scale=scale, **row)
        )
    return "\n".join(lines)
