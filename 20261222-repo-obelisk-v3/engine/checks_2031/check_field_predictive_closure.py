"""Exact closure/observation tests and independent event simulation; stdlib only."""

import json
import sys
from fractions import Fraction as F
from itertools import product
from math import exp, isclose, sqrt
from pathlib import Path
from random import Random

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "lab"))
import field_transport_closure as model


HOLD = ((F(0), F(0)), (F(0), F(0)))
SELECTIVE_DECAY = ((F(0), F(1, 2)), (F(0), F(0)))
ACTIONS = (
    HOLD, SELECTIVE_DECAY,
    ((F(1, 3), F(1, 4)), (F(1, 5), F(2, 3))),
    ((F(1), F(0)), (F(0), F(1))),
    ((F(0), F(1)), (F(1), F(0))),
)


def close(x, y, tol=1e-11):
    assert isclose(float(x), float(y), abs_tol=tol, rel_tol=tol), (x, y)


def check_transport_and_law():
    assert model.P == ((F(2, 3), F(2, 9)), (F(2, 9), F(2, 3)))
    for ticks in range(9):
        for row in model.transport_kernel(ticks):
            assert sum(row) == 1-F(1, 3)**ticks
    cases = 0
    for n, h, bg, rate in product(model.COUNTS, (F(1, 4), F(1, 2)),
                                 ((F(0), F(0)), (F(2, 5), F(7, 9))), (F(1), F(3, 2))):
        logs = [model.log_empty(n, g, bg, rate) for g in model.masks(h)]
        assert model.decode(model.contrasts(logs), h, rate) == n
        c, d = model.contrasts(logs)
        assert c == rate*h*h*F(8, 27)*sum(n)
        assert d == rate*h*h*(F(8, 9)*n[0]+F(8, 81)*n[1])
        single = [model.log_empty(n, g, bg, rate, offspring=1) for g in model.masks(h)]
        assert model.contrasts(single) == (0, 0)
        cases += 1
    # Detector thinning must be per packet: same-bin pairs are retained separately.
    for n in model.COUNTS:
        for g in model.masks():
            pgf = F(1)
            # Enumerate the routes of one pair, including the missed/lost route.
            for k, row in enumerate(model.P):
                route = (row[0], row[1], 1-sum(row))
                miss = sum(route[i]*route[j]*(1-(g[i] if i<2 else 0)) *
                           (1-(g[j] if j<2 else 0)) for i, j in product(range(3), repeat=2))
                assert miss == (1-sum(p*a for p, a in zip(row, g)))**2
                pgf *= exp(float(n[k]*(miss-1)))
            close(pgf, exp(float(model.log_empty(n, g))))
    return cases


def check_lumpability():
    comparisons = 0
    for action in ACTIONS:
        for x in model.MICRO:
            coarse = model.count_transition(model.summary(x), action)
            fine = model.micro_transition(x, action)
            assert sum(fine.values()) == sum(coarse.values()) == 1
            agg = model.aggregate(fine)
            for n in model.COUNTS:
                assert agg.get(n, 0) == coarse.get(n, 0)
                comparisons += 1
    # Every pair of distinct count states has different population contrast vectors.
    signatures = {model.contrasts([model.log_empty(n, g) for g in model.masks()])
                  for n in model.COUNTS}
    assert len(signatures) == len(model.COUNTS) == 9
    return comparisons


def check_failures():
    a, b = (1, 0), (0, 1)
    mask = (F(1, 2), F(1, 2))
    scalar = lambda n: model.contrasts([model.log_empty(n, g) for g in model.masks()])[0]
    assert scalar(a) == scalar(b)
    close(model.log_empty(a, mask), model.log_empty(b, mask))
    empty_after = lambda n: sum(float(p)*exp(float(model.log_empty(m, mask)))
                               for m, p in model.count_transition(n, SELECTIVE_DECAY).items())
    r = exp(-56/81)
    distance = abs(empty_after(a)-empty_after(b))
    close(distance, (1-r)/2)
    assert distance > .24
    # Site-selective erasure breaks class-count closure.
    x, y = (1, 0, 0, 0), (0, 1, 0, 0)
    assert model.summary(x) == model.summary(y)
    erase_first = lambda z: (0, z[1], z[2], z[3])
    assert model.summary(erase_first(x)) != model.summary(erase_first(y))
    # Equal posterior means do not give equal future observation laws.
    fixed = r
    mixture = (1+r*r)/2
    close(mixture-fixed, (1-r)**2/2)
    # Undrained exterior packet: zero interior activity is not a complete summary.
    assert sum(model.P[0])*F(1, 2) == F(4, 9)
    return {"scalar_one_step_tv": distance, "scalar_minimax_tv_lower_bound": distance/2,
            "same_mean_posterior_prediction_gap": mixture-fixed,
            "undrained_single_packet_click_probability": 4/9}


def check_adaptive_filter():
    # Nonexchangeable prior: no independence or uniformity assumption on preparation.
    prior = {x: F(i+1, 136) for i, x in enumerate(model.MICRO)}
    coarse_prior = model.aggregate(prior)
    rows_fine = {a: {x: model.micro_transition(x, a) for x in model.MICRO} for a in ACTIONS}
    rows_coarse = {a: {n: model.count_transition(n, a) for n in model.COUNTS} for a in ACTIONS}
    nodes = [(prior, coarse_prior, ())]
    max_error = 0.0
    checked = 0
    background = (F(1, 10), F(1, 5))
    for depth in range(6):
        next_nodes = []
        for fine, coarse, history in nodes:
            # Genuine history-based intervention and probe choices, shared by both models.
            index = (depth+sum(history)) % len(ACTIONS)
            action = ACTIONS[index]
            mask = model.masks()[(depth+sum(history)) % 4]
            fine = model.propagate(fine, lambda x, a: rows_fine[a][x], action)
            coarse = model.propagate(coarse, lambda n, a: rows_coarse[a][n], action)
            for empty in (False, True):
                fp, fe = model.update(fine, model.summary, mask, empty, background)
                cp, ce = model.update(coarse, lambda n: n, mask, empty, background)
                agg = model.aggregate(fp)
                error = max([abs(fe-ce)]+[abs(agg.get(n, 0)-cp.get(n, 0)) for n in model.COUNTS])
                max_error = max(max_error, error)
                close(error, 0)
                checked += 1
                next_nodes.append((fp, cp, history+(int(empty),)))
        nodes = next_nodes
    return {"posterior_updates": checked, "max_error": max_error}


def check_event_simulation():
    rng = Random(20311116)
    windows = 12000
    records = []
    for n, mask, offspring in [((1, 0), (F(1, 2), F(0)), 2),
                                ((0, 1), (F(1, 2), F(1, 2)), 2),
                                ((2, 1), (F(1), F(0)), 2),
                                ((1, 2), (F(1, 2), F(1, 2)), 1)]:
        bg = (F(1, 10), F(1, 5))
        predicted = exp(float(model.log_empty(n, mask, bg, offspring=offspring)))
        observed = sum(model.sample_window(n, mask, rng, bg, offspring=offspring)
                       for _ in range(windows))/windows
        se = sqrt(predicted*(1-predicted)/windows)
        assert abs(observed-predicted) <= 6*se+1/windows
        records.append({"counts": n, "mask": [float(v) for v in mask],
                        "offspring": offspring, "windows": windows,
                        "predicted": predicted, "observed": observed,
                        "standard_errors": abs(observed-predicted)/se})
    return records


def check_calibrated_acquisition():
    probabilities = model.calibrated_probabilities()
    certificate = model.calibrated_certificate(probabilities)
    windows = certificate["windows_per_setting"]
    rng = Random(20311117)
    errors = 0
    trials = 100
    for state in model.COUNTS:
        for _ in range(trials):
            # Aggregate Bernoulli sampling; the separate event test checks the readout law.
            observed = [sum(rng.random() < p for _ in range(windows))
                        for p in probabilities[state]]
            errors += model.classify_calibrated(observed, windows, probabilities) != state
    assert certificate["uniform_error_bound"] <= .05
    # This is a reproducible diagnostic, not the proof of the uniform certificate.
    assert errors < trials*len(model.COUNTS)*.05
    return {**certificate, "simulated_classifications": trials*len(model.COUNTS),
            "simulated_errors": errors}


def check_asynchronous():
    cases = 0
    for n, g in product(model.COUNTS, model.masks()):
        # Two ticks: new emissions only on tick 1, no interior changes, same mask.
        # Substitute tick-2 empty factor for each pending-packet PGF variable.
        z = tuple(1-F(2, 3)*v for v in g)
        prefactor, exponent = model.asynchronous_pgf_parts(n, (0, 0), g, z)
        assert prefactor == 1
        assert exponent == model.log_empty(n, g)
        unit, zero = model.asynchronous_pgf_parts(n, (2, 1), (F(0), F(0)), (F(1), F(1)))
        assert (unit, zero) == (1, 0)
        cases += 1
    n, pending, g, z = (1, 2), (2, 1), (F(1, 2), F(1, 4)), (F(3, 4), F(1, 2))
    prefactor, exponent = model.asynchronous_pgf_parts(n, pending, g, z)
    predicted = float(prefactor)*exp(float(exponent))
    rng, windows = Random(20311118), 20000
    values = []
    for _ in range(windows):
        empty, following = model.sample_asynchronous(n, pending, g, rng)
        values.append(float(empty*z[0]**following[0]*z[1]**following[1]))
    observed = sum(values)/windows
    se = sqrt((sum(v*v for v in values)/windows-observed**2)/windows)
    assert abs(predicted-observed) < 6*se
    # Exact finite coefficients of compound Poisson survivor law.
    # Each burst has 0,1,2 survivors with probabilities 4/9,4/9,1/9.
    # For <=4 active sites, the maximum-tail law uses Poisson mean 4.
    a, b = 16/9, 4/9
    coeffs = [exp(-(a+b))]
    for j in range(1, 21):
        coeffs.append((a*coeffs[j-1]+(2*b*coeffs[j-2] if j>=2 else 0))/j)
    exact_tail_float = max(0, 1-sum(coeffs))
    certificate = model.exterior_overflow_certificate()
    assert exact_tail_float < certificate["one_step_overflow_bound"] < 1e-6
    kernels_checked = 0
    for n, pending, mask in product(model.COUNTS, ((0, 0), (2, 1), (0, 4)), model.masks()):
        kernel = model.asynchronous_exterior_kernel(n, pending, mask)
        close(sum(a+b for a, b in kernel.values()), 1)
        assert all(min(a, b) >= 0 for a, b in kernel.values())
        assert sum(kernel[None]) <= certificate["one_step_overflow_bound"]+1e-12
        multiplier, exponent = model.asynchronous_pgf_parts(n, pending, mask, z)
        exact_pgf = float(multiplier)*exp(float(exponent))
        finite_pgf = sum(v[0]*float(z[0])**e[0]*float(z[1])**e[1]
                         for e, v in kernel.items() if e is not None)
        assert -1e-12 <= exact_pgf-finite_pgf <= kernel[None][0]+1e-12
        kernels_checked += 1
    return {"two_tick_compositions": cases, "joint_pgf_simulation_windows": windows,
            "joint_pgf_predicted": predicted, "joint_pgf_observed": observed,
            "joint_pgf_standard_errors": abs(predicted-observed)/se,
            "overflow_tail_from_recurrence": exact_tail_float,
            "normalized_joint_kernels_checked": kernels_checked, **certificate}


def main():
    p_min = min(exp(float(model.log_empty(n, g, (F(1, 5), F(1, 5)))))
                for n in model.COUNTS for g in model.masks())
    result = {"observation_algebra_cases": check_transport_and_law(),
              "exact_lumpability_comparisons": check_lumpability(),
              "counterexamples": check_failures(), "adaptive_filter": check_adaptive_filter(),
              "event_simulation": check_event_simulation(),
              "calibrated_acquisition": check_calibrated_acquisition(),
              "asynchronous_extension": check_asynchronous(),
              "conservative_acquisition_certificate": {"p_min": p_min, **model.certified_budget(p_min)}}
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
