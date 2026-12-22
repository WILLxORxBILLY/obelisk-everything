#!/usr/bin/env python3
"""Acquisition checks using only finite samples, plus separate exact validators.

Standard library only. The learners receive samples and stated class bounds,
never the source couplings or its joint probability table.
"""

import bisect
import itertools
import json
import math
import random
from collections import Counter, defaultdict
from pathlib import Path


def product(values):
    ans = 1
    for value in values:
        ans *= value
    return ans


def prefix(x):
    z = [1]
    for value in x:
        z.append(z[-1] * value)
    return tuple(z)


def increments(z):
    return tuple(a * b for a, b in zip(z[:-1], z[1:]))


def close(a, b, tol=1e-10):
    assert abs(a - b) <= tol, (a, b, abs(a - b))


def boundary(mask):
    """Indices of boundary prefix variables; zero is the fixed anchor."""
    padded = (0,) + tuple(mask) + (0,)
    return tuple(i for i in range(len(mask) + 1) if padded[i] != padded[i + 1])


def transform_checks():
    n = 7
    count = 0
    for x in itertools.product((-1, 1), repeat=n):
        z = prefix(x)
        assert increments(z) == x
        for mask in itertools.product((0, 1), repeat=n):
            lhs = product(x[i] for i in range(n) if mask[i])
            rhs = product(z[i] for i in boundary(mask))
            assert lhs == rhs
            runs = sum(mask[i] and (i == 0 or not mask[i - 1]) for i in range(n))
            assert len(boundary(mask)) == 2 * runs
            count += 1
    return {"exhaustive_state_mask_pairs": count,
            "law": "support with r runs becomes 2r endpoints, including fixed anchor"}


def group_checks():
    group = tuple(itertools.permutations(range(3)))
    identity = (0, 1, 2)
    def compose(a, b):
        return tuple(a[b[i]] for i in range(3))
    def inverse(a):
        return tuple(a.index(i) for i in range(3))
    comparisons = 0
    for x in itertools.product(group, repeat=3):
        z = [identity]
        for value in x:
            z.append(compose(z[-1], value))
        for a in range(3):
            interval = identity
            for b in range(a, 3):
                interval = compose(interval, x[b])
                assert compose(inverse(z[a]), z[b+1]) == interval
                comparisons += 1
    return {"group": "S3, noncommutative", "interval_checks": comparisons}


def matching_sample(n, couplings, count, rng):
    """Source only: an unknown-to-learner matching Ising law on prefixes 1..n."""
    samples = []
    for _ in range(count):
        z = [1] + [rng.choice((-1, 1)) for _ in range(n)]
        for (u, v), strength in couplings.items():
            relation = 1 if rng.random() < (1 + math.tanh(strength)) / 2 else -1
            z[v] = z[u] * relation
        samples.append(increments(z))
    return samples


def matching_learner(x_samples, beta, delta):
    """Unknown locations/signs; assumes a zero-field matching and min |J|>=beta."""
    n, count = len(x_samples[0]), len(x_samples)
    pairs = list(itertools.combinations(range(1, n + 1), 2))
    sums = dict.fromkeys(pairs, 0)
    for x in x_samples:
        z = prefix(x)
        for u, v in pairs:
            sums[u, v] += z[u] * z[v]
    radius = math.sqrt(2 * math.log(2 * len(pairs) / delta) / count)
    threshold = math.tanh(beta) / 2
    assert radius <= threshold
    correlations = {edge: value / count for edge, value in sums.items()}
    selected = {edge: value for edge, value in correlations.items() if abs(value) > threshold}
    estimates = {edge: math.atanh(max(-0.999999, min(0.999999, value)))
                 for edge, value in selected.items()}
    intervals = {}
    for edge in selected:
        mu = correlations[edge]
        lo, hi = mu - radius, mu + radius
        intervals[edge] = (-math.inf if lo <= -1 else math.atanh(lo),
                           math.inf if hi >= 1 else math.atanh(hi))
    return estimates, correlations, intervals, radius


def matching_moment(indices, couplings):
    remaining = set(indices) - {0}
    ans = 1.0
    for (u, v), value in couplings.items():
        if u in remaining and v in remaining:
            ans *= math.tanh(value)
            remaining.remove(u)
            remaining.remove(v)
    return 0.0 if remaining else ans


def matching_checks():
    n, beta, delta = 16, 0.65, 0.01
    truth = {(1, 9): 0.8, (3, 13): -0.9, (5, 11): 0.7, (7, 15): -0.65}
    pair_count = n * (n - 1) // 2
    required = math.ceil(8 * math.log(2 * pair_count / delta) / math.tanh(beta) ** 2)
    samples = matching_sample(n, truth, required, random.Random(20311117))
    estimated, observed, intervals, radius = matching_learner(samples, beta, delta)
    assert set(estimated) == set(truth)
    for edge, value in truth.items():
        assert estimated[edge] * value > 0
        lo, hi = intervals[edge]
        assert lo <= value <= hi
    # Exact raw one- and two-variable moments, checked separately from learner.
    raw_moments = []
    for size in (1, 2):
        for indices in itertools.combinations(range(n), size):
            mask = [int(i in indices) for i in range(n)]
            raw_moments.append(matching_moment(boundary(mask), truth))
    assert max(abs(v) for v in raw_moments) == 0
    max_error = max(abs(observed[e] - (math.tanh(truth[e]) if e in truth else 0))
                    for e in observed)
    assert max_error <= radius
    # At prefix cut 12, only two earlier endpoints plus the current carry remain.
    k = 12
    active = sorted({u for u, v in estimated if u <= k < v})
    retained = sorted(set(active + [k]))
    assert retained == [3, 7, 12]
    def information(theta):
        p = (1 + theta) / 2
        entropy = -sum(v * math.log2(v) for v in (p, 1-p) if v)
        return 1 - entropy
    crossed = [e for e in estimated if e[0] <= k < e[1]]
    cost = sum(information(math.tanh(truth[e])) for e in crossed)
    cost_estimate = sum(information(observed[e]) for e in crossed)
    cost_lower = sum(information(max(0, abs(observed[e])-radius)) for e in crossed)
    cost_upper = sum(information(min(1, abs(observed[e])+radius)) for e in crossed)
    assert cost_lower <= cost <= cost_upper
    return {"variables": n, "full_joint_episodes": required,
            "raw_bit_readings": n * required, "candidate_cells": pair_count,
            "class_conditional_failure_bound": delta, "uniform_moment_radius": radius,
            "actual_max_moment_error": max_error,
            "all_raw_single_and_pair_moments": 0,
            "recovered": [{"prefix_endpoints": list(e), "original_interval": [e[0] + 1, e[1]],
                           "true_J": truth[e], "estimated_J": estimated[e],
                           "simultaneous_confidence_interval": intervals[e]} for e in sorted(estimated)],
            "cut": k, "retained_prefix_indices": retained,
            "past_bits": k, "sufficient_summary_bits": len(retained),
            "cut_KL_bits": cost, "estimated_cut_KL_bits": cost_estimate,
            "simultaneous_cut_KL_confidence_interval_bits": [cost_lower, cost_upper]}


def ising_law(n, edges, fields=None):
    fields = fields or [0.0] * n
    weights = {}
    for z in itertools.product((-1, 1), repeat=n):
        energy = sum(value * z[i] * z[j] for (i, j), value in edges.items())
        energy += sum(value * zi for value, zi in zip(fields, z))
        weights[z] = math.exp(energy)
    norm = sum(weights.values())
    return {z: value / norm for z, value in weights.items()}


def draw_joint_samples(law, count, rng):
    states, cum = [], []
    total = 0
    for z, mass in law.items():
        states.append(z)
        total += mass
        cum.append(total)
    return [increments((1,) + states[min(bisect.bisect_left(cum, rng.random()), len(states) - 1)])
            for _ in range(count)]


def l1_projection(vector, radius):
    if sum(abs(v) for v in vector) <= radius:
        return vector
    sorted_abs = sorted((abs(v) for v in vector), reverse=True)
    total = 0
    for k, value in enumerate(sorted_abs, 1):
        total += value
        threshold = (total - radius) / k
        if k == len(vector) or sorted_abs[k] <= threshold:
            break
    return [math.copysign(max(abs(v) - threshold, 0), v) for v in vector]


def conditional_learner(x_samples, width):
    """Projected conditional logistic regression. No source-law queries."""
    histogram = Counter(prefix(x)[1:] for x in x_samples)
    n, count = len(x_samples[0]), len(x_samples)
    node_models, stationarity = [], []
    for node in range(n):
        others = [j for j in range(n) if j != node]
        rows = [(z[node], (1,) + tuple(z[j] for j in others), mass / count)
                for z, mass in histogram.items()]
        weights = [0.0] * n
        for iteration in range(650):
            grad = [0.0] * n
            for label, features, frequency in rows:
                eta = sum(a * b for a, b in zip(weights, features))
                residual = frequency * (math.tanh(eta) - label)
                for j, feature in enumerate(features):
                    grad[j] += residual * feature
            updated = l1_projection([w - g / n for w, g in zip(weights, grad)], width)
            step = max(abs(a - b) for a, b in zip(weights, updated))
            weights = updated
            if step < 1e-9:
                break
        stationarity.append(step)
        node_models.append((weights[0], dict(zip(others, weights[1:]))))
    fields = [model[0] for model in node_models]
    edges = {(i, j): (node_models[i][1][j] + node_models[j][1][i]) / 2
             for i in range(n) for j in range(i + 1, n)}
    return edges, fields, max(stationarity)


def kl_nats(p, q):
    return sum(mass * math.log(mass / q[x]) for x, mass in p.items() if mass)


def marginal(p, indices):
    out = defaultdict(float)
    for x, mass in p.items():
        out[tuple(x[i] for i in indices)] += mass
    return dict(out)


def entropy_nats(p):
    return -sum(v * math.log(v) for v in p.values() if v)


def conditional_checks():
    n = 8
    truth = {(0, 3): 0.6, (1, 4): -0.55, (2, 6): 0.45,
             (3, 7): 0.5, (1, 7): -0.4, (4, 6): 0.35, (5, 7): -0.5}
    fields = [0.2, 0, 0, -0.1, 0, 0, 0, 0]
    p = ising_law(n, truth, fields)
    samples = draw_joint_samples(p, 12000, random.Random(20311118))
    estimated, estimated_fields, step = conditional_learner(samples, width=1.5)
    selected = {e for e, value in estimated.items() if abs(value) > 0.175}
    assert selected == set(truth)
    errors = [abs(estimated[e] - truth.get(e, 0)) for e in estimated]
    assert max(errors) < 0.1
    for e in truth:
        assert estimated[e] * truth[e] > 0
    # Source-only checks: partition invariance and conditional log-odds formula.
    px = {increments((1,) + z): value for z, value in p.items()}
    for x, mass in px.items():
        z = prefix(x)[1:]
        energy_x = sum(j * product(x[i + 1:k + 1]) for (i, k), j in truth.items())
        energy_x += sum(h * product(x[:i + 1]) for i, h in enumerate(fields))
        energy_z = sum(j * z[i] * z[k] for (i, k), j in truth.items())
        energy_z += sum(h * zi for h, zi in zip(fields, z))
        close(energy_x, energy_z)
    # A bounded cut can be certified without evaluating its partition function.
    left, middle, right = list(range(3)), [3, 4], [5, 6, 7]
    crossing = {e for e in truth if e[0] in left and e[1] in right}
    q = ising_law(n, {e: j for e, j in truth.items() if e not in crossing}, fields)
    strength = sum(abs(truth[e]) for e in crossing)
    actual_kl = kl_nats(p, q)
    bound = min(strength ** 2 / 2, 2 * strength)
    cmi = (entropy_nats(marginal(p, left + middle))
           + entropy_nats(marginal(p, middle + right))
           - entropy_nats(marginal(p, middle)) - entropy_nats(p))
    assert 0 <= cmi <= actual_kl + 1e-12 <= bound + 1e-12
    qx = {increments((1,) + z): value for z, value in q.items()}
    close(kl_nats(px, qx), actual_kl)
    return {"variables": n, "joint_episodes": len(samples), "declared_width_bound": 1.5,
            "edges_recovered": len(selected), "true_edges": len(truth),
            "maximum_parameter_error_against_hidden_truth": max(errors),
            "maximum_field_error": max(abs(a-b) for a,b in zip(fields,estimated_fields)),
            "maximum_final_projected_step": step,
            "cut_crossing_edges_zero_based": [list(e) for e in sorted(crossing)],
            "crossing_coupling_l1": strength, "CMI_bits": cmi / math.log(2),
            "actual_cut_KL_bits": actual_kl / math.log(2),
            "partition_free_upper_bound_bits": bound / math.log(2)}


def frontier_checks():
    n, k = 8, 6
    edges = {(0, 4): 0.8, (1, 5): -0.7, (4, 6): 0.5, (5, 7): -0.6}
    p = ising_law(n, edges)
    px = {increments((1,) + z): mass for z, mass in p.items()}
    active = sorted({i + 1 for i, j in edges if i + 1 <= k < j + 1})
    retained = sorted(set(active + [k]))
    histories, summaries = defaultdict(lambda: defaultdict(float)), defaultdict(lambda: defaultdict(float))
    for x, mass in px.items():
        history, suffix = x[:k], x[k:]
        z = prefix(history)
        state = tuple(z[i] for i in retained)
        histories[history][suffix] += mass
        summaries[state][suffix] += mass
    error = 0
    for history, distribution in histories.items():
        z = prefix(history)
        state = tuple(z[i] for i in retained)
        hnorm, snorm = sum(distribution.values()), sum(summaries[state].values())
        for suffix, mass in distribution.items():
            error = max(error, abs(mass / hnorm - summaries[state][suffix] / snorm))
    assert error < 1e-12
    return {"cut": k, "active_prefix_indices": active, "retained_with_carry": retained,
            "distinct_histories": len(histories), "distinct_summaries": len(summaries),
            "max_conditional_suffix_error": error}


def limits_and_noise_checks():
    # Higher-order prefix parity is invisible to all fitted pairwise moments.
    n, eta = 6, 0.7
    pz = {z: (1 + eta * z[0] * z[2] * z[3] * z[5]) / 2 ** n
          for z in itertools.product((-1, 1), repeat=n)}
    max_pair = max(abs(sum(mass * z[i] * z[j] for z, mass in pz.items()))
                   for i, j in itertools.combinations(range(n), 2))
    close(max_pair, 0)
    hidden = sum(mass * z[0] * z[2] * z[3] * z[5] for z, mass in pz.items())
    close(hidden, eta)
    noise = 0.05
    rho = 1 - 2 * noise
    cases = [{"interval_length": length, "raw_noise_signal_factor": rho ** length,
              "boundary_readout_signal_factor": rho ** 2,
              "raw_sample_multiplier": rho ** (-2 * length),
              "boundary_sample_multiplier": rho ** -4}
             for length in (2, 8, 32)]
    # Enumerate independent raw noise and compare with endpoint-channel noise.
    for length in range(1, 7):
        mean_noise = 0
        for errors in itertools.product((-1, 1), repeat=length):
            mass = product(noise if e == -1 else 1 - noise for e in errors)
            mean_noise += mass * product(errors)
        close(mean_noise, rho ** length)
    return {"misspecification_pair_moments": max_pair,
            "misspecification_four_prefix_witness": hidden,
            "raw_bit_flip_probability": noise, "noise_cases": cases,
            "sample_ratio_raw_to_boundary_length_32": rho ** -60}


if __name__ == "__main__":
    result = {"status": "passed", "transform": transform_checks(),
              "finite_group_extension": group_checks(),
              "blind_matching_acquisition": matching_checks(),
              "blind_conditional_acquisition": conditional_checks(),
              "learned_frontier_state": frontier_checks(),
              "limits_and_noise": limits_and_noise_checks()}
    destination = Path(__file__).with_name("interval-acquisition-results.json")
    destination.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))
