#!/usr/bin/env python3
"""Finite-law checks for information-map-transforms.md; no empirical claims.

All information quantities use natural logarithms. Independent probability
table calculations check the analytic transformations, support cases,
maximum-entropy order projections, and counterexamples.
"""

import itertools
import json
import math
import random
from pathlib import Path


def close(a, b, tol=2e-9):
    assert abs(a - b) <= tol, (a, b, abs(a - b))


def norm(p):
    z = sum(p.values())
    return {x: v / z for x, v in p.items()}


def marginal(p, indices):
    out = {}
    for x, v in p.items():
        y = tuple(x[i] for i in indices)
        out[y] = out.get(y, 0.0) + v
    return out


def entropy(p):
    return -sum(v * math.log(v) for v in p.values() if v > 0)


def kl(p, q):
    return sum(v * math.log(v / q[x]) for x, v in p.items() if v > 0)


def cmi(p, left, right, middle):
    return (entropy(marginal(p, left + middle))
            + entropy(marginal(p, right + middle))
            - entropy(marginal(p, middle))
            - entropy(marginal(p, left + middle + right)))


def glue(p, left, middle, right):
    """p must contain precisely the three disjoint blocks of coordinates."""
    assert sorted(left + middle + right) == list(range(len(next(iter(p)))))
    lm = marginal(p, left + middle)
    mr = marginal(p, middle + right)
    m = marginal(p, middle)
    return {x: lm[tuple(x[i] for i in left + middle)]
            * mr[tuple(x[i] for i in middle + right)]
            / m[tuple(x[i] for i in middle)] for x in p}


def conditional(p, indices, values):
    remaining = [i for i in range(len(next(iter(p)))) if i not in indices]
    return norm({tuple(x[i] for i in remaining): v for x, v in p.items()
                 if tuple(x[i] for i in indices) == values})


def random_law(n, rng):
    return norm({x: 0.1 + rng.random() ** 2
                 for x in itertools.product((0, 1), repeat=n)})


def parity(n, eta, participants=None):
    participants = range(n) if participants is None else participants
    return {x: (1 + eta * math.prod(2 * x[i] - 1 for i in participants)) / 2**n
            for x in itertools.product((0, 1), repeat=n)}


def kernel_from_map(p, f):
    return {x: {f(x): 1.0} for x in p}


def push(p, kernel):
    out = {}
    for x, px in p.items():
        for y, prob in kernel[x].items():
            out[y] = out.get(y, 0.0) + px * prob
    return out


def transfer_check(p, q, kernel):
    py, qy = push(p, kernel), push(q, kernel)
    residual = 0.0
    variance = 0.0
    for y in py:
        ratio_mean = sum(q[x] * kernel[x].get(y, 0) * p[x] / q[x]
                         for x in p) / qy[y]
        close(ratio_mean, py[y] / qy[y])
        for x in p:
            k = kernel[x].get(y, 0)
            if k:
                variance += q[x] * k * (p[x] / q[x] - ratio_mean)**2
                if p[x] > 0:
                    residual += p[x] * k * math.log(
                        (p[x] / py[y]) / (q[x] / qy[y]))
    close(kl(p, q), kl(py, qy) + residual)
    assert residual >= -1e-12
    return py, qy, residual, variance


def conditioning_checks(rng):
    max_error = 0.0
    for _ in range(25):
        # Coordinates: left, middle, right, extra context C.
        p = random_law(4, rng)
        base = marginal(p, [0, 1, 2])
        q = glue(base, [0], [1], [2])
        pc = marginal(p, [3])
        after, gamma_mean = 0.0, 0.0

        def prob_c(c, indices, vals):
            joint = marginal(p, indices + [3])
            den = marginal(p, indices)
            return joint[vals + (c,)] / den[vals]

        for (c,), mass_c in pc.items():
            cond = conditional(p, [3], (c,))
            qc = glue(cond, [0], [1], [2])
            local_gamma = 0.0
            for x, px in cond.items():
                a, m, b = x
                gamma = math.log(
                    prob_c(c, [0, 1, 2], x) * prob_c(c, [1], (m,))
                    / (prob_c(c, [0, 1], (a, m))
                       * prob_c(c, [1, 2], (m, b))))
                actual = math.log(cond[x] / qc[x])
                predicted = math.log(base[x] / q[x]) + gamma
                max_error = max(max_error, abs(actual - predicted))
                close(actual, predicted)
                local_gamma += px * gamma
            kc = kl(cond, qc)
            selection_drift = sum(cond[x] * math.log(base[x] / q[x])
                                  for x in cond) - kl(base, q)
            close(kc - kl(base, q), selection_drift + local_gamma)
            after += mass_c * kc
            gamma_mean += mass_c * local_gamma
        delta = after - kl(base, q)
        close(delta, gamma_mean)
        close(delta, cmi(p, [0], [3], [1, 2]) - cmi(p, [0], [3], [1]))
    return {"positive_laws": 25, "max_pointwise_error_nats": max_error}


def block_checks(rng):
    max_error = 0.0
    for _ in range(20):
        p = random_law(6, rng)
        q = glue(p, [0, 1], [2, 3], [4, 5])
        fields = []
        for i in [0, 1]:
            for j in [4, 5]:
                interval = marginal(p, list(range(i, j + 1)))
                qi = glue(interval, [0], list(range(1, j - i)), [j - i])
                fields.append((i, j, {z: math.log(v / qi[z])
                                      for z, v in interval.items()}))
        for x in p:
            value = sum(w[x[i:j + 1]] for i, j, w in fields)
            err = abs(value - math.log(p[x] / q[x]))
            max_error = max(max_error, err)
            close(value, math.log(p[x] / q[x]))
        # Locally randomized endpoint channels; middle retained or erased.
        for keep_middle in [True, False]:
            kernel = {}
            for x in p:
                u0, v0 = x[0] ^ x[1], x[4] & x[5]
                z = x[2:4] if keep_middle else ()
                kernel[x] = {(u,) + z + (v,):
                             (0.83 if u == u0 else 0.17)
                             * (0.71 if v == v0 else 0.29)
                             for u, v in itertools.product((0, 1), repeat=2)}
            py, qy, loss, _ = transfer_check(p, q, kernel)
            last = len(next(iter(py))) - 1
            rebuilt = glue(py, [0], list(range(1, last)), [last])
            correction = sum(py[y] * math.log(qy[y] / rebuilt[y]) for y in py)
            close(kl(py, rebuilt), kl(p, q) - loss + correction)
            joint = {}
            for x in p:
                for y, probability in kernel[x].items():
                    z = y[1:-1]
                    joint[x + (y[0], y[-1], z)] = p[x] * probability
            endpoint_loss = (cmi(joint, [0, 1], [4, 5], [6, 2, 3])
                             + cmi(joint, [6], [4, 5], [7, 2, 3]))
            context_change = (cmi(joint, [6], [2, 3], [8])
                              - cmi(joint, [6], [2, 3], [7, 8]))
            close(kl(py, rebuilt), kl(p, q) - endpoint_loss + context_change)
            if keep_middle:
                close(correction, 0)
                for y in py:
                    close(qy[y], rebuilt[y])
    # Repeated deterministic reduction satisfies the conditional expectation tower.
    p = random_law(4, rng)
    q = {x: 1 / 16 for x in p}
    k1 = kernel_from_map(p, lambda x: (x[0], x[1], x[2] ^ x[3]))
    p1, q1, loss1, _ = transfer_check(p, q, k1)
    k2 = kernel_from_map(p1, lambda x: (x[0] & x[1], x[2]))
    p2, q2, loss2, _ = transfer_check(p1, q1, k2)
    direct = kernel_from_map(p, lambda x: (x[0] & x[1], x[2] ^ x[3]))
    pd, qd, lossd, _ = transfer_check(p, q, direct)
    for y in pd:
        close(p2[y], pd[y])
        close(q2[y], qd[y])
    close(lossd, loss1 + loss2)
    # Zero probability support: strict parity and full-support product baseline.
    p = parity(4, 1)
    q = {x: 1 / 16 for x in p}
    transfer_check(p, q, kernel_from_map(p, lambda x: (x[0] & x[1], x[2] & x[3])))
    return {"positive_laws": 20, "local_channel_cases": 40,
            "max_rectangle_field_error_nats": max_error,
            "tower_loss_nats": lossd, "support_zero_case": "passed"}


def selection_checks(rng):
    max_error = 0.0
    for _ in range(20):
        p, q = random_law(4, rng), random_law(4, rng)
        k = kernel_from_map(p, lambda x: (x[0] ^ x[1], x[2] & x[3]))
        py, qy = push(p, k), push(q, k)
        event = {x: .05 + .9 * rng.random() for x in p}
        pe = sum(p[x] * event[x] for x in p)
        qe = sum(q[x] * event[x] for x in p)
        psel, qsel = norm({x: p[x] * event[x] for x in p}), norm(
            {x: q[x] * event[x] for x in p})
        ptrue, qtrue = push(psel, k), push(qsel, k)
        raw = push({x: p[x] * event[x] for x in p}, k)
        rawq = push({x: q[x] * event[x] for x in p}, k)
        naive = {y: py[y] * rawq[y] / qy[y] for y in py}
        for y in py:
            cross = sum(q[x] * k[x].get(y, 0) * event[x] * p[x] / q[x]
                        for x in p) / qy[y]
            eb = rawq[y] / qy[y]
            rb = py[y] / qy[y]
            covariance = cross - eb * rb
            close(raw[y] - naive[y], qy[y] * covariance)
            predicted = cross / eb * qe / pe
            err = abs(ptrue[y] / qtrue[y] - predicted)
            max_error = max(max_error, err)
            close(ptrue[y] / qtrue[y], predicted)
        # Context measurable from Y commutes with reducing, for both laws.
        ey = {y: .2 + .5 * y[0] for y in py}
        ef = {x: next(ey[y] for y in k[x]) for x in p}
        true = push(norm({x: p[x] * ef[x] for x in p}), k)
        other = norm({y: py[y] * ey[y] for y in py})
        for y in py:
            close(true[y], other[y])
    return {"laws": 20, "max_conditioned_ratio_error": max_error}


def maxent(p, subsets, tolerance=2e-13):
    """IPF from uniform for finite positive marginal constraints."""
    targets = [(idx, marginal(p, idx)) for idx in subsets]
    q = {x: 1 / len(p) for x in p}
    for sweep in range(20000):
        for idx, target in targets:
            current = marginal(q, idx)
            q = {x: v * target[tuple(x[i] for i in idx)]
                 / current[tuple(x[i] for i in idx)] for x, v in q.items()}
        error = max(abs(marginal(q, idx)[z] - val)
                    for idx, target in targets for z, val in target.items())
        if error < tolerance:
            return q, sweep + 1
    raise AssertionError(("IPF did not converge", error))


def order_hierarchy(p):
    n = len(next(iter(p)))
    projections = [glue(p, [0], list(range(1, n - 1)), [n - 1])]
    sweeps = 0
    for order in range(2, n):
        subsets = [list(range(n - 1)), list(range(1, n))]
        subsets += [[0] + list(interior) + [n - 1]
                    for interior in itertools.combinations(range(1, n - 1), order - 2)]
        q, count = maxent(p, subsets)
        projections.append(q)
        sweeps += count
    projections.append(p)
    increments = [kl(b, a) for a, b in zip(projections, projections[1:])]
    for a, b, inc in zip(projections, projections[1:], increments):
        close(inc, entropy(a) - entropy(b))
        close(inc, sum(p[x] * math.log(b[x] / a[x]) for x in p))
    for x in p:
        close(sum(math.log(b[x] / a[x]) for a, b in
                  zip(projections, projections[1:])), math.log(p[x] / projections[0][x]))
    close(sum(increments), kl(p, projections[0]))
    return increments, projections, sweeps


def order_checks(rng):
    sweeps = 0
    for _ in range(8):
        p = random_law(4, rng)
        inc, projections, count = order_hierarchy(p)
        sweeps += count
        assert min(inc) >= -1e-12
        # Transport the original hierarchy; do not equate it with a refitted one.
        k = kernel_from_map(p, lambda x: (x[0] & x[1], x[2] & x[3]))
        images = [push(q, k) for q in projections]
        for q0, q1, y0, y1 in zip(projections, projections[1:], images, images[1:]):
            _, _, loss, _ = transfer_check(q1, q0, k)
            close(kl(y1, y0) + loss, kl(q1, q0))
        for y in images[0]:
            close(sum(math.log(b[y] / a[y]) for a, b in zip(images, images[1:])),
                  math.log(images[-1][y] / images[0][y]))
    pure = {}
    for name, participants in [("pair", [0, 3]), ("triple", [0, 1, 3]),
                               ("four", [0, 1, 2, 3])]:
        inc, _, count = order_hierarchy(parity(4, .8, participants))
        sweeps += count
        pure[name] = [x / math.log(2) for x in inc]
        for q, value in enumerate(inc, 2):
            if q != len(participants):
                close(value, 0)
    # Conditioning one member of a four-way constraint gives pure order three.
    pc = conditional(parity(4, .8), [1], (0,))
    inc, _, count = order_hierarchy(pc)
    close(inc[0], 0)
    close(inc[1] / math.log(2), pure["four"][-1])
    # Pairwise latent star: eliminating the center creates a fourth-order term.
    leaf = norm({x: math.cosh(.7 * sum(2 * z - 1 for z in x))
                 for x in itertools.product((0, 1), repeat=4)})
    leaf_inc, _, count2 = order_hierarchy(leaf)
    assert leaf_inc[-1] > .004
    # Once transported, source-order shares averaged under the final law may be negative.
    p = random_law(4, random.Random(628))
    _, proj, count3 = order_hierarchy(p)
    kernel = kernel_from_map(p, lambda x: (x[0] & x[1], x[2] & x[3]))
    images = [push(z, kernel) for z in proj]
    signed_shares = [sum(images[-1][y] * math.log(b[y] / a[y]) for y in images[-1])
                     for a, b in zip(images, images[1:])]
    assert signed_shares[0] < -.004
    close(sum(signed_shares), kl(images[-1], images[0]))
    return {"random_laws": 8, "IPF_sweeps": sweeps + count,
            "pure_order_bits": pure, "conditioned_order_bits":
            [x / math.log(2) for x in inc],
            "latent_star_marginal_order_bits": [x / math.log(2) for x in leaf_inc],
            "transported_signed_source_order_shares_nats": signed_shares,
            "extra_example_IPF_sweeps": count2 + count3}


def examples():
    outputs = []
    laws = [parity(4, eta) for eta in [.8, -.8]]
    for mask in range(16):
        indices = [i for i in range(4) if mask & (1 << i)]
        close(entropy(marginal(laws[0], indices)), entropy(marginal(laws[1], indices)))
    for eta, p in zip([.8, -.8], laws):
        q = {x: 1 / 16 for x in p}
        k = kernel_from_map(p, lambda x: (x[0] & x[1], x[2] & x[3]))
        py, qy, loss, var = transfer_check(p, q, k)
        inc, projections, _ = order_hierarchy(p)
        image_increments = [push(z, k) for z in projections]
        for y in py:
            parity_given = lambda bit: 1 if bit else -1 / 3
            close(py[y] / qy[y], 1 + eta * parity_given(y[0]) * parity_given(y[1]))
        kp = kernel_from_map(p, lambda x: (x[0] ^ x[1], x[2] ^ x[3]))
        _, _, exact_loss, exact_var = transfer_check(p, q, kp)
        close(exact_loss, 0)
        close(exact_var, 0)
        outputs.append({"eta": eta, "input_bits": kl(p, q) / math.log(2),
                        "AND_output_bits": kl(py, qy) / math.log(2),
                        "AND_lost_bits": loss / math.log(2),
                        "AND_fiber_variance": var,
                        "parity_summary_loss_nats": exact_loss,
                        "source_order_bits": [z / math.log(2) for z in inc],
                        "source_order_output_increments_bits":
                        [kl(b, a) / math.log(2) for a, b in
                         zip(image_increments, image_increments[1:])]})
    # Conditional independence can become dependence when context is erased.
    p = {(a, m, b): .5 * (.9 if a == m else .1) * (.9 if b == m else .1)
         for a, m, b in itertools.product((0, 1), repeat=3)}
    q = glue(p, [0], [1], [2])
    close(kl(p, q), 0)
    k = kernel_from_map(p, lambda x: (x[0], x[2]))
    py, qy, loss, _ = transfer_check(p, q, k)
    base = glue(py, [0], [], [1])
    induced = kl(py, base)
    assert induced > .2
    close(loss, 0)
    input_bits = kl(p, q) / math.log(2)
    # Identical coarse P,Q can conceal different responses to later conditioning.
    p = norm({(0,): .8, (1,): .2})
    q = {(0,): .5, (1,): .5}
    e = {(0,): .9, (1,): .1}
    assert abs(sum(p[x] * e[x] for x in p) - sum(q[x] * e[x] for x in p)) > .2
    return {"opposite_parities": outputs,
            "erasing_context_created_bits": induced / math.log(2),
            "erasing_context_input_bits": input_bits}


def character(x, subset):
    return math.prod(2 * x[i] - 1 for i in subset)


def rank(rows):
    a = [list(row) for row in rows]
    pivot_row = 0
    for col in range(len(a[0])):
        pivot = next((i for i in range(pivot_row, len(a)) if abs(a[i][col]) > 1e-11), None)
        if pivot is None:
            continue
        a[pivot_row], a[pivot] = a[pivot], a[pivot_row]
        scale = a[pivot_row][col]
        a[pivot_row] = [v / scale for v in a[pivot_row]]
        for i in range(len(a)):
            if i != pivot_row:
                scale = a[i][col]
                a[i] = [u - scale * v for u, v in zip(a[i], a[pivot_row])]
        pivot_row += 1
        if pivot_row == len(a):
            break
    return pivot_row


def signed_basis_checks(rng):
    n = 4
    subsets = [tuple(i for i in range(n) if mask & (1 << i)) for mask in range(2**n)]
    blocks = [(0, 1), (2, 3)]
    for _ in range(15):
        p = random_law(n, rng)
        theta = {s: sum(v * character(x, s) for x, v in p.items()) for s in subsets}
        for x, value in p.items():
            close(sum(theta[s] * character(x, s) for s in subsets), value * 16)
        local = []
        for g in range(2):
            kg = {}
            for x in itertools.product((0, 1), repeat=2):
                rate = .1 + .8 * rng.random()
                kg[x] = {0: 1 - rate, 1: rate}
            local.append(kg)
        kernel = {x: {y: math.prod(local[g][tuple(x[i] for i in blocks[g])][y[g]]
                                   for g in range(2))
                      for y in itertools.product((0, 1), repeat=2)} for x in p}
        py = push(p, kernel)
        ref = {x: 1 / 16 for x in p}
        qy = push(ref, kernel)
        for y in py:
            predicted = 0.0
            for s in subsets:
                product = 1.0
                for g, block in enumerate(blocks):
                    weights = [(z, .25 * local[g][z][y[g]])
                               for z in itertools.product((0, 1), repeat=2)]
                    numerator = sum(v * math.prod(2 * z[k] - 1 for k, i in enumerate(block) if i in s)
                                    for z, v in weights)
                    product *= numerator / sum(v for z, v in weights)
                predicted += theta[s] * product
            close(predicted, py[y] / qy[y])
        # Exact rational update of signed coefficients on conditioning two bits.
        fixed, remaining = (1, 3), (0, 2)
        values = (0, 1)
        pc = conditional(p, list(fixed), values)
        fixed_subsets = [tuple(fixed[i] for i in range(2) if mask & (1 << i)) for mask in range(4)]
        fixed_sign = lambda u: math.prod(2 * values[fixed.index(i)] - 1 for i in u)
        denominator = sum(theta[u] * fixed_sign(u) for u in fixed_subsets)
        for mask in range(4):
            t = tuple(remaining[i] for i in range(2) if mask & (1 << i))
            numerator = sum(theta[tuple(sorted(t + u))] * fixed_sign(u) for u in fixed_subsets)
            actual = sum(v * character(x, [remaining.index(i) for i in t]) for x, v in pc.items())
            close(actual, numerator / denominator)
    # A four-output reduction has only three free output-law coordinates.
    ref = {x: 1 / 16 for x in itertools.product((0, 1), repeat=4)}
    kernel = kernel_from_map(ref, lambda x: (x[0] & x[1], x[2] & x[3]))
    qy = push(ref, kernel)
    fibers = {y: [x for x in ref if y in kernel[x]] for y in qy}
    mean_sign = {y: sum(ref[x] * (2 * x[0] - 1) for x in fibers[y]) / qy[y] for y in qy}
    p = {x: ref[x] * (1 + .2 * ((2 * x[0] - 1) - mean_sign[next(iter(kernel[x]))]))
         for x in ref}
    py = push(p, kernel)
    for y in qy:
        close(py[y], qy[y])
    rows = [[kernel[x].get(y, 0) for x in ref] for y in qy]
    enriched = [[kernel[x].get(y, 0) * (x[0] == c) for x in ref]
                for y in qy for c in (0, 1)]
    assert rank(rows) == 4
    assert rank(enriched) == 6
    selected_p = push({x: p[x] * (x[0] == 1) for x in p}, kernel)
    selected_q = push({x: ref[x] * (x[0] == 1) for x in ref}, kernel)
    gap = max(abs(selected_p[y] - selected_q[y]) for y in qy)
    assert gap > .04
    return {"positive_laws": 15, "reduction_menu_rank": rank(rows),
            "context_enriched_menu_rank": rank(enriched),
            "previously_invisible_selected_mass_difference": gap}


def main():
    rng = random.Random(20311117)
    result = {"status": "passed", "units": "nats unless named bits",
              "conditioning": conditioning_checks(rng), "blocks": block_checks(rng),
              "selection": selection_checks(rng), "orders": order_checks(rng),
              "examples": examples(), "signed_basis": signed_basis_checks(rng)}
    Path(__file__).with_name("information-map-transforms-results.json").write_text(
        json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
