#!/usr/bin/env python3
"""Exact finite-law and deterministic quadrature checks for shannon-seams.md.

Standard library only. These checks exercise conditional mathematical models;
they do not estimate entropies from data or establish an empirical advantage.
"""

import itertools
import json
import math
import random
from functools import lru_cache
from pathlib import Path


def entropy(p):
    return -sum(v * math.log2(v) for v in p.values() if v > 0)


def marginal(p, indices):
    out = {}
    for x, mass in p.items():
        key = tuple(x[i] for i in indices)
        out[key] = out.get(key, 0.0) + mass
    return out


def kl(p, q):
    return sum(v * math.log2(v / q[x]) for x, v in p.items() if v > 0)


def close(a, b, tol=2e-11):
    assert abs(a - b) <= tol, (a, b, abs(a - b))


def binary_law(n, rng):
    p = {x: rng.random() ** 3 + 0.001
         for x in itertools.product((0, 1), repeat=n)}
    total = sum(p.values())
    return {x: v / total for x, v in p.items()}


def cell_calculus(p):
    @lru_cache(None)
    def h(i, j):
        return entropy(marginal(p, range(i, j)))

    n = len(next(iter(p)))
    cells = {(i, j): h(i, j) + h(i + 1, j + 1)
             - h(i + 1, j) - h(i, j + 1)
             for i in range(n) for j in range(i + 1, n)}
    return h, cells


def cell_log_ratio(p, i, j, x):
    """Pointwise signed information, in bits; finite on positive p support."""
    def mass(start, stop):
        return marginal(p, range(start, stop)).get(x[start:stop], 0.0)
    return math.log2(mass(i, j + 1) * mass(i + 1, j)
                     / (mass(i, j) * mass(i + 1, j + 1)))


def truncated_law(p, starts):
    """q=product_j p(x_j | x_starts[j]:j), with zero-based slices."""
    nums = [marginal(p, range(b, j + 1)) for j, b in enumerate(starts)]
    dens = [marginal(p, range(b, j)) for j, b in enumerate(starts)]
    q = {}
    for x in p:
        value = 1.0
        for j, b in enumerate(starts):
            den = dens[j].get(x[b:j], 0.0)
            # A null conditioning row can use any normalized distribution.
            value *= nums[j].get(x[b:j + 1], 0.0) / den if den else 0.5
        q[x] = value
    close(sum(q.values()), 1)
    return q


def gluing(p, left_end, middle_end):
    n = len(next(iter(p)))
    lm = marginal(p, range(middle_end))
    mr = marginal(p, range(left_end, n))
    m = marginal(p, range(left_end, middle_end))
    q = {x: lm[x[:middle_end]] * mr[x[left_end:]]
         / m[x[left_end:middle_end]] for x in p}
    close(sum(q.values()), 1)
    return q


def optimal_frontier(cells, n, budget):
    """Exact DP for a declared proxy cost: number of retained context slots."""
    dp = {0: (0.0, [])}
    for j in range(n):
        nxt = {}
        for cost, (error, starts) in dp.items():
            for b in range(j + 1):
                new_cost = cost + j - b
                if new_cost > budget:
                    continue
                new_error = error + sum(cells[i, j] for i in range(b))
                if new_cost not in nxt or new_error < nxt[new_cost][0]:
                    nxt[new_cost] = (new_error, starts + [b])
        dp = nxt
    cost, (error, starts) = min(dp.items(), key=lambda row: row[1][0])
    return cost, error, starts


def finite_checks():
    rng = random.Random(20311116)
    worst = 0.0
    case_count = 0
    for n in range(2, 7):
        for _ in range(8):
            p = binary_law(n, rng)
            h, cells = cell_calculus(p)
            assert min(cells.values()) > -1e-12
            tc = sum(h(i, i + 1) for i in range(n)) - h(0, n)
            close(sum(cells.values()), tc)
            candidates = [[max(0, j - k) for j in range(n)] for k in range(n)]
            candidates += [[rng.randrange(j + 1) for j in range(n)] for _ in range(10)]
            s = sorted(rng.uniform(0, 4) for _ in range(n))
            for width in (0.1, 0.7, 1.6, 5):
                candidates.append([next(i for i in range(j + 1)
                                        if s[j] - s[i] <= width)
                                   for j in range(n)])
            for starts in candidates:
                q = truncated_law(p, starts)
                discarded = sum(v for (i, j), v in cells.items() if i < starts[j])
                actual = kl(p, q)
                worst = max(worst, abs(actual - discarded))
                close(actual, discarded)
                tv = sum(abs(p[x] - q[x]) for x in p) / 2
                assert tv <= math.sqrt(math.log(2) * max(0, actual) / 2) + 1e-12
                case_count += 1
            for k in range(1, n):
                for m in range(k, n):
                    q = gluing(p, k, m)
                    rectangle = sum(cells[i, j] for i in range(k) for j in range(m, n))
                    cmi = h(0, m) + h(k, n) - h(k, m) - h(0, n)
                    close(rectangle, cmi)
                    close(kl(p, q), cmi)
            # Check pointwise likelihood reconstruction, not only entropy means.
            starts = candidates[-3]
            q = truncated_law(p, starts)
            for x in p:
                information = sum(cell_log_ratio(p, i, j, x)
                                  for i, j in cells if i < starts[j])
                close(information, math.log2(p[x] / q[x]))
            # Transporting the same endpoint laws under contraction preserves ell.
            hs = [1 - math.exp(-si) for si in s]
            c = 0.37
            for i, j in cells:
                r, d = 1 - hs[i], 1 - hs[j]
                close(math.log(r / d), s[j] - s[i])
                close(math.log(c * r / (c * d)), s[j] - s[i])
                close((1 - c * d) - (1 - c * r), c * (hs[j] - hs[i]))
    p = binary_law(5, rng)
    _, cells = cell_calculus(p)
    budget = 5
    cost, err, starts = optimal_frontier(cells, 5, budget)
    brute = min(sum(v for (i, j), v in cells.items() if i < bs[j])
                for bs in itertools.product(*(range(j + 1) for j in range(5)))
                if sum(j - b for j, b in enumerate(bs)) <= budget)
    close(err, brute)
    close(err, kl(p, truncated_law(p, starts)))
    return {"laws": 40, "frontiers": case_count, "max_KL_identity_error": worst,
            "DP_example": {"budget": budget, "used": cost, "starts_zero_based": starts,
                           "optimal_KL_bits": err}}


def parity_checks():
    n = 6
    out = []
    for theta in (0, 0.6, -0.6, 1, -1):
        p = {x: (1 + theta * (-1) ** sum(x)) / 2 ** n
             for x in itertools.product((0, 1), repeat=n)}
        h, cells = cell_calculus(p)
        for size in range(n):
            for indices in itertools.combinations(range(n), size):
                close(entropy(marginal(p, indices)), size)
        strength = 1 - entropy({0: (1 + theta) / 2, 1: (1 - theta) / 2})
        for key, value in cells.items():
            close(value, strength if key == (0, n - 1) else 0)
        witness = sum(v * (-1) ** sum(x) for x, v in p.items())
        close(witness, theta)
        errors = []
        for k in range(n):
            q = truncated_law(p, [max(0, j - k) for j in range(n)])
            errors.append(kl(p, q))
            close(errors[-1], strength if k < n - 1 else 0)
        out.append({"theta": theta, "marginal_entropy_bits": 1,
                    "only_nonzero_cell": [0, n - 1] if theta else None,
                    "cell_bits": strength, "signed_witness": witness,
                    "KL_by_context_length": errors})
    return out


def response_checks():
    results = []
    n = 5
    p0 = {x: 1 / 2 ** n for x in itertools.product((0, 1), repeat=n)}
    for lam in (-1.4, -0.2, 0, 0.2, 1.4):
        p = {x: mass * math.exp(lam * (-1) ** sum(x)) / math.cosh(lam)
             for x, mass in p0.items()}
        mean = sum(mass * (-1) ** sum(x) for x, mass in p.items())
        close(mean, math.tanh(lam))
        information = kl(p, p0) * math.log(2)
        close(information, lam * math.tanh(lam) - math.log(math.cosh(lam)))
        close(1 - mean ** 2, 1 / math.cosh(lam) ** 2)
        results.append({"lambda": lam, "signed_response": mean,
                        "response_derivative": 1 - mean ** 2,
                        "KL_nats": information})
    return results


def bernoulli_kl(p, q):
    return sum(a * math.log(a / b) for a, b in ((p, q), (1 - p, 1 - q)) if a)


def fold_checks():
    def hb(p):
        return entropy({0: p, 1: 1 - p})

    def midpoint(f, count):
        return sum(f((i + 0.5) / count) for i in range(count)) / count

    closed = 4 / 3 - 1 / (3 * math.log(2))
    integral = midpoint(lambda t: 2 * (1 + t) / 3 * hb(1 / (1 + t)), 100000)
    close(integral, closed, 1e-9)
    cases = []
    for ell in (0.01, 0.2, 1, 3, 6):
        p = 1 / (1 + math.exp(-ell))
        fisher = p * (1 - p)
        close(fisher, 1 / (4 * math.cosh(ell / 2) ** 2))
        eps = 1e-4
        perturbed = 1 / (1 + math.exp(-ell - eps))
        ratio = 2 * bernoulli_kl(perturbed, p) / eps ** 2
        close(ratio, fisher, 1e-5)
        cases.append({"ell": ell, "exterior_probability": p,
                      "branch_entropy_bits": hb(p), "contrast_Fisher": fisher})
    # Smooth antisymmetric contrast delta=lambda*ell vanishes at the interface.
    lo, hi = 0.1, 5.0
    for _ in range(80):
        mid = (lo + hi) / 2
        if mid * math.tanh(mid / 2) < 2:
            lo = mid
        else:
            hi = mid
    optimum = (lo + hi) / 2
    smooth_fisher = lambda ell: ell ** 2 / (4 * math.cosh(ell / 2) ** 2)
    close(optimum * math.tanh(optimum / 2), 2)
    assert smooth_fisher(optimum) > smooth_fisher(optimum - 0.1)
    assert smooth_fisher(optimum) > smooth_fisher(optimum + 0.1)
    # Finite orbit quadrature: cylindrical masses include radius weights.
    weights = []
    for u, v in ((0.8, 0.2), (0.6, 0.4), (0.9, 0.1)):
        rho_e, rho_i = math.exp(0.7 * u - v), math.exp(0.7 * v - u)
        weights.append((u * rho_e, v * rho_i, u, v, rho_e, rho_i))
    norm = sum(a + b for a, b, *_ in weights)
    expectation_exp_minus_s = 0
    p_joint, q_joint = {}, {}
    for i, (a, b, u, v, rho_e, rho_i) in enumerate(weights):
        prob = a / (a + b)
        s = math.log(a / b)
        close(s, math.log(u / v) + math.log(rho_e / rho_i))
        close(prob, 1 / (1 + math.exp(-s)))
        expectation_exp_minus_s += (a * math.exp(-s) + b * math.exp(s)) / norm
        # Keep the quotient marginal exactly fixed while changing branch weights.
        quotient = (a + b) / norm
        p_joint[i, 1], p_joint[i, 0] = quotient * prob, quotient * (1 - prob)
        q_joint[i, 1], q_joint[i, 0] = quotient / 2, quotient / 2
    close(expectation_exp_minus_s, 1)
    close(kl(marginal(p_joint, [0]), marginal(q_joint, [0])), 0)
    branch_kl = sum((a + b) / norm * bernoulli_kl(a / (a + b), 0.5) / math.log(2)
                    for a, b, *_ in weights)
    close(kl(p_joint, q_joint), branch_kl)
    return {"uniform_volume_mean_branch_entropy_bits": closed,
            "quadrature_bits": integral,
            "uniform_volume_branch_mutual_information_bits": hb(2 / 3) - closed,
            "uniform_volume_reflection_KL_nats": 0.5,
            "involution_exponential_identity": expectation_exp_minus_s,
            "same_quotient_hidden_branch_KL_bits": branch_kl,
            "smooth_contrast_optimal_ell": optimum,
            "smooth_contrast_optimal_r_over_D": math.exp(optimum),
            "smooth_contrast_max_conditional_Fisher": smooth_fisher(optimum),
            "local_cases": cases}


def composition_checks():
    rng = random.Random(14)
    initial = {(0,): 0.4, (1,): 0.6}
    p_path = dict(initial)
    q_path = dict(initial)
    costs = []
    # Three feedback-dependent stages, each emitting a 3-bit ordered vector.
    for _ in range(3):
        kernels = {z: binary_law(3, rng) for z in (0, 1)}
        approximations = {z: truncated_law(kernels[z], [0, 0, 1]) for z in (0, 1)}
        nxt_p, nxt_q = {}, {}
        expected_cost = 0
        for history, mass in p_path.items():
            z = sum(history[-3:]) % 2
            _, cells = cell_calculus(kernels[z])
            expected_cost += mass * cells[0, 2]
            for x, px in kernels[z].items():
                nxt_p[history + x] = mass * px
                nxt_q[history + x] = q_path[history] * approximations[z][x]
        p_path, q_path = nxt_p, nxt_q
        costs.append(expected_cost)
        close(kl(p_path, q_path), sum(costs))
    endpoint_p = marginal(p_path, [-1])
    endpoint_q = marginal(q_path, [-1])
    output_kl = kl(endpoint_p, endpoint_q)
    path_kl = kl(p_path, q_path)
    assert output_kl <= path_kl + 1e-12
    return {"stages": 3, "conditional_discarded_bits_by_stage": costs,
            "path_KL_bits": path_kl, "sum_bits": sum(costs),
            "last_bit_KL_bits": output_kl}


def equal_arm_checks():
    # Declared common-mode Gaussian nuisance field with covariance exp(-distance²).
    # U=Z+N(Lr)+e1, V=-Z+N(Lh)+e2, D=(U-V)/2.
    departure, signal_variance, sensor_variance = 0.4, 1.0, 0.04
    results = []
    for slope in (0.5, 1, 2):
        lr, lh = slope * departure, departure
        nuisance = (1 - math.exp(-(lr - lh) ** 2)) / 2
        noise = nuisance + sensor_variance / 2
        info = 0.5 * math.log2(1 + signal_variance / noise)
        results.append({"slope": slope, "arm_lengths": [lr, lh],
                        "residual_nuisance_variance": nuisance,
                        "differential_channel_MI_bits": info})
    assert results[1]["differential_channel_MI_bits"] > max(
        results[0]["differential_channel_MI_bits"], results[2]["differential_channel_MI_bits"])
    return results


if __name__ == "__main__":
    results = {"status": "passed", "finite_laws": finite_checks(),
               "parity": parity_checks(), "perturbation": response_checks(),
               "reflection_fold": fold_checks(),
               "composition": composition_checks(), "equal_arm_model": equal_arm_checks()}
    destination = Path(__file__).with_name("shannon-seams-results.json")
    destination.write_text(json.dumps(results, indent=2) + "\n")
    print(json.dumps(results, indent=2))
