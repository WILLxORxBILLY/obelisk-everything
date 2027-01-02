"""Bounded stationary port comparison. Run from the repo root as a module."""
import argparse
import json
import math
import platform
import sys
from pathlib import Path

import numpy as np
import scipy
from scipy.optimize import minimize_scalar
from scipy.stats import chi2, norm

from engine.coherent_bridge.coactivity_acquisition import (
    contrast_log_density,
    full_pair_log_likelihood,
)
from engine.coherent_bridge.coactivity_overhead import (
    coupling_template,
    stationary_pair,
    three_mode_family,
    zero_coupling_spectrum,
)
from engine.coherent_bridge.obelisk_system import (
    ObeliskSystem,
    ProcessNoise,
    anomalous_covariance,
    complex_covariance,
)
from engine.coherent_bridge.smooth_profiles import SmoothCell

HERE = Path(__file__).resolve().parent
DOMAIN = (-0.75, 0.75)
TRUE_G = 0.12
N = 4096
TRIALS = 400
SEED = 42
OBS_VAR = 0.5
FLOOR = 0.5 + OBS_VAR
K0 = 1.0
C0 = 0.5
LR_DROP = chi2.ppf(0.95, 1) / 2


def cells_engine():
    cells = [SmoothCell(0.60, 0.30, 0.0), SmoothCell(0.60, 0.30, 0.9),
             SmoothCell(0.45, 0.15, 2.6)]
    system = ObeliskSystem("Declared stationary acquisition fixture", cells, orders=(16, 12, 32))
    np.testing.assert_allclose(system.Pi, np.eye(3), atol=1e-12)
    return system


class Fixture:
    def __init__(self, name, levels, e, f):
        self.name = name
        self.H = np.diag(levels)
        self.e, self.f = e, f
        self.T = coupling_template(e, f)
        self.spectrum = zero_coupling_spectrum(levels, e, f)
        _, _, derivative = stationary_pair(self.H, 0, e, f, k0=K0, c=C0)
        eigvals, eigvecs = np.linalg.eigh(derivative)
        largest = np.max(np.abs(eigvals))
        # Prefer the positive slope in an absolute-eigenvalue tie.
        best = np.flatnonzero(np.isclose(np.abs(eigvals), largest, rtol=1e-12, atol=1e-14))[-1]
        self.ports = np.column_stack(((e + f) / np.sqrt(2), (e - f) / np.sqrt(2), eigvecs[:, best]))
        self.system = cells_engine()
        self.noise = ProcessNoise.from_complex_diffusion(2 * K0 * C0 * np.eye(3))

    def engine_variances(self, g):
        P = self.system.stationary_covariance(
            self.H, process_noise=self.noise, K_loss=K0 * np.eye(3) - g * self.T)
        self.system.set_gaussian_state(np.zeros(3, dtype=complex), P)
        predictions = [self.system.predict_port_reading(b, zeta=0, obs_var=OBS_VAR)
                       for b in self.ports.T]
        assert all(p["y_pred"] == 0 for p in predictions)
        return np.array([p["predictive_var"] for p in predictions]), P

    def variances(self, g):
        _, C, _ = stationary_pair(self.H, g, self.e, self.f, k0=K0, c=C0)
        return np.einsum("ij,ij->j", self.ports.conj(), C @ self.ports).real + FLOOR

    def population(self, g):
        _, C, dC = stationary_pair(self.H, g, self.e, self.f, k0=K0, c=C0)
        v = np.einsum("ij,ij->j", self.ports.conj(), C @ self.ports).real + FLOOR
        dv = np.einsum("ij,ij->j", self.ports.conj(), dC @ self.ports).real
        single = 0.5 * (dv / v) ** 2
        return {
            "variances": v.tolist(), "slopes": dv.tolist(),
            "pair_information_per_read": float(single[:2].mean()),
            "mean_based_coactivity_information_per_read": float((dv[0] - dv[1])**2 / (4 * (v[:2] @ v[:2]))),
            "frozen_baseline_information_per_read": float(single[2]),
        }


def plane_control():
    # Same real ports as in the ZIP's commuting control.
    e = np.array([1., .25, 0.])
    e /= np.linalg.norm(e)
    f = np.array([-.2, .1, 1.])
    f -= e * np.vdot(e, f)
    f /= np.linalg.norm(f)
    return e, f


def validate_engine(fixture):
    model_error = covariance_error = circularity = 0.
    for g in np.append(np.linspace(*DOMAIN, 41), TRUE_G):
        v, P = fixture.engine_variances(g)
        _, C, _ = stationary_pair(fixture.H, g, fixture.e, fixture.f, k0=K0, c=C0)
        model_error = max(model_error, float(np.max(abs(v - fixture.variances(g)))))
        covariance_error = max(covariance_error, float(np.linalg.norm(complex_covariance(P) - C)))
        circularity = max(circularity, float(np.linalg.norm(anomalous_covariance(P))))
        if fixture.name == "commuting":
            np.testing.assert_allclose(v[:2], FLOOR + C0 / (1 - g * np.array([1, -1])), atol=1e-12)
    assert max(model_error, covariance_error, circularity) < 1e-12
    return {"maximum_variance_error": model_error, "maximum_complex_covariance_error": covariance_error,
            "maximum_anomalous_covariance_norm": circularity}


def likelihood(method, statistics, v):
    if method == "pair":
        u, w = statistics
        return full_pair_log_likelihood(u, N // 2, w, N // 2, v[..., 0], v[..., 1])
    if method == "contrast":
        return contrast_log_density(statistics, N // 2, v[..., 0], v[..., 1])
    return -0.5 * (N * np.log(v[..., 2]) + statistics / v[..., 2])


def fit(grid, values, loglik):
    if not np.all(np.isfinite(values)):
        raise ArithmeticError("nonfinite log likelihood")
    index = int(np.argmax(values))
    estimate, maximum = grid[index], values[index]
    interior = np.flatnonzero((values[1:-1] >= values[:-2]) & (values[1:-1] >= values[2:])) + 1
    cells = [(i - 1, i + 1) for i in interior]
    if values[0] >= values[1]:
        cells.append((0, 1))
    if values[-1] >= values[-2]:
        cells.append((len(grid) - 2, len(grid) - 1))
    for left, right in cells:
        result = minimize_scalar(lambda g: -loglik(g), method="bounded",
                                 bounds=(grid[left], grid[right]), options={"xatol": 1e-10})
        if not result.success or not np.isfinite(result.fun):
            raise ArithmeticError("local likelihood refinement failed")
        # Contrast log-density arithmetic can round off at about this scale.
        if -result.fun > maximum + 1e-10:
            estimate, maximum = result.x, -result.fun
    return estimate, maximum


def confidence_set(grid, values, maximum, loglik):
    residual = values - maximum + LR_DROP
    changes = np.flatnonzero((residual[:-1] >= 0) != (residual[1:] >= 0))
    crossings = [grid[i] - residual[i] * (grid[i+1] - grid[i]) / (residual[i+1] - residual[i])
                 for i in changes]
    edges = ([grid[0]] if residual[0] >= 0 else []) + crossings + ([grid[-1]] if residual[-1] >= 0 else [])
    intervals = np.array(edges).reshape(-1, 2)
    return intervals.tolist(), bool(loglik(TRUE_G) >= maximum - LR_DROP)


def measure(fixture, u, v, baseline):
    grid = np.linspace(*DOMAIN, 1281)
    variances = np.array([fixture.variances(g) for g in grid])
    results = {}
    for method, stats in {"pair": (u[:, None], v[:, None]),
                          "contrast": (u - v)[:, None],
                          "frozen_best": baseline[:, None]}.items():
        values = likelihood(method, stats, variances)
        records = []
        max_grid_change = 0.
        for i, row in enumerate(values):
            stat = (u[i], v[i]) if method == "pair" else stats[i, 0]

            def loglik(g):
                return float(likelihood(method, stat, fixture.variances(g)))

            coarse, _ = fit(grid[::4], row[::4], loglik)
            estimate, maximum = fit(grid, row, loglik)
            max_grid_change = max(max_grid_change, abs(estimate - coarse))
            interval, covers = confidence_set(grid, row, maximum, loglik)
            records.append({"estimate": estimate, "interval": interval, "covers": covers,
                            "boundary": "lower" if estimate == DOMAIN[0] else
                            "upper" if estimate == DOMAIN[1] else None})
        assert max_grid_change < 3e-5, (fixture.name, method, max_grid_change)
        results[method] = {"records": records, "maximum_grid_refinement_change": max_grid_change}
    return results


def summarize(methods):
    errors = {}
    for method, out in methods.items():
        records = out["records"]
        err = np.array([r["estimate"] - TRUE_G for r in records])
        errors[method] = err
        squared = err ** 2
        rmse = np.sqrt(squared.mean())
        coverage = np.mean([r["covers"] for r in records])
        widths = np.array([sum(b - a for a, b in r["interval"]) for r in records])
        out["summary"] = {
            "bias": float(err.mean()), "error_sd": float(err.std(ddof=1)),
            "bias_mc_se": float(err.std(ddof=1) / math.sqrt(TRIALS)),
            "rmse": float(rmse), "rmse_mc_se": float(squared.std(ddof=1) / (math.sqrt(TRIALS) * 2 * rmse)),
            "coverage": float(coverage), "coverage_wilson_95": wilson(coverage),
            "mean_interval_width": float(widths.mean()),
            "width_mc_se": float(widths.std(ddof=1) / math.sqrt(TRIALS)),
            "full_domain_count": int(np.count_nonzero(widths == DOMAIN[1] - DOMAIN[0])),
            "disconnected_count": sum(len(r["interval"]) > 1 for r in records),
            "boundary_lower": sum(r["boundary"] == "lower" for r in records),
            "boundary_upper": sum(r["boundary"] == "upper" for r in records),
            "failures": 0,
        }
    delta = errors["pair"]**2 - errors["contrast"]**2
    delta_se = float(delta.std(ddof=1) / math.sqrt(TRIALS))
    return {
        "paired_mse_delta": float(delta.mean()), "paired_mse_delta_mc_se": delta_se,
        "paired_mse_delta_mc_normal_95": [float(delta.mean() - 1.96 * delta_se), float(delta.mean() + 1.96 * delta_se)],
        "pair_closer_count": int(np.sum(abs(errors["pair"]) < abs(errors["contrast"]))),
        "contrast_closer_count": int(np.sum(abs(errors["pair"]) > abs(errors["contrast"]))),
    }


def wilson(rate):
    z = norm.ppf(.975)
    denominator = 1 + z*z/TRIALS
    center = (rate + z*z/(2*TRIALS)) / denominator
    radius = z * np.sqrt(rate*(1-rate)/TRIALS + z*z/(4*TRIALS**2)) / denominator
    return [max(0., float(center - radius)), min(1., float(center + radius))]


def run(output_path):
    fixtures = [
        Fixture("commuting", np.zeros(3), *plane_control()),
        Fixture("three_mode", *three_mode_family(4., .35)),
    ]
    assert abs(fixtures[1].spectrum["c_P"] / fixtures[1].spectrum["y"]) > 0.5
    seed_sequences = np.random.SeedSequence(SEED).spawn(len(fixtures))
    output = {
        "assertion_tested": "Paired comparison of constrained MLEs at one g, budget and seed per fixture.",
        "status": "completed", "seed": SEED, "trials_per_fixture": TRIALS,
        "command": [sys.executable, "-u", "-m", "lab.port_likelihood_comparison.run", *sys.argv[1:]],
        "software": {"python": sys.version.split()[0], "numpy": np.__version__, "scipy": scipy.__version__,
                     "platform": platform.platform()},
        "domain": DOMAIN, "true_g": TRUE_G, "k0": K0, "D_complex": "I",
        "detector_obs_var": OBS_VAR, "vacuum_variance": 0.5, "total_floor": FLOOR,
        "reading_allocation": {"pair_plus": N//2, "pair_minus": N//2, "pair_total": N,
                               "contrast_same_dataset": N, "frozen_best_independent_total": N,
                               "unique_simulated_readings_per_trial": 2*N, "calibration": 0, "pilot": 0},
        "confidence_sets": "nominal 95% likelihood-ratio, all grid-detected components within the domain",
        "grid_points": [321, 1281], "fixtures": {},
    }
    for fixture, seed in zip(fixtures, seed_sequences):
        checks = validate_engine(fixture)
        truth, _ = fixture.engine_variances(TRUE_G)
        pair_seed, baseline_seed = seed.spawn(2)
        rng = np.random.default_rng(pair_seed)
        u, v = [rng.gamma(N / 4, 2 * variance, TRIALS) for variance in truth[:2]]
        baseline = np.random.default_rng(baseline_seed).gamma(N / 2, 2 * truth[2], TRIALS)
        methods = measure(fixture, u, v, baseline)
        paired = summarize(methods)
        output["fixtures"][fixture.name] = {
            "spectrum": fixture.spectrum, "level_diagonal": fixture.H.diagonal().tolist(),
            "ports_real": fixture.ports.real.tolist(), "ports_imag": fixture.ports.imag.tolist(),
            "at_zero": fixture.population(0), "at_true": fixture.population(TRUE_G),
            "checks": checks, "U": u.tolist(), "V": v.tolist(), "baseline_power": baseline.tolist(),
            "methods": methods, "paired": paired,
        }
        print(f"{fixture.name}: {paired}", flush=True)
    output_path.write_text(json.dumps(output, indent=2, allow_nan=False) + "\n")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=HERE / "engine_results.json")
    run(parser.parse_args().output)
