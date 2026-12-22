"""Population checks for geometric-dynamics-investigation.md §15.

Finite synthetic laws, exact rational weights, floating information costs.
Exhaustive enumeration independently verifies the contiguous-partition DP.
"""

from fractions import Fraction as F
from itertools import combinations
from math import cos, inf, log, log2, pi, sin, sqrt

from check_cell_quantum_structure import close
from check_small_mass_folds import binary_entropy


def bernoulli_kl(p, q):
    total = 0.
    for a, b in ((p, q), (1 - p, 1 - q)):
        if a:
            if not b:
                return inf
            total += float(a) * log2(float(a / b))
    return total


def prefix(values):
    out = [0]
    for value in values:
        out.append(out[-1] + value)
    return out


def branch_costs(weights, ps):
    mass = prefix(weights)
    first = prefix([w * p for w, p in zip(weights, ps)])
    ent = prefix([float(w) * binary_entropy(p) for w, p in zip(weights, ps)])

    def cost(i, j):
        m = mass[j] - mass[i]
        pbar = (first[j] - first[i]) / m
        return max(0., float(m) * binary_entropy(pbar) - (ent[j] - ent[i]))

    return cost


def optimal_contiguous(cost, n, k):
    assert 1 <= k <= n
    dp = [[inf] * (n + 1) for _ in range(k + 1)]
    previous = [[None] * (n + 1) for _ in range(k + 1)]
    dp[0][0] = 0.
    for groups in range(1, k + 1):
        for end in range(groups, n + 1):
            for start in range(groups - 1, end):
                candidate = dp[groups - 1][start] + cost(start, end)
                if candidate < dp[groups][end]:
                    dp[groups][end] = candidate
                    previous[groups][end] = start
    bounds = [n]
    end = n
    for groups in range(k, 0, -1):
        end = previous[groups][end]
        bounds.append(end)
    return dp[k][n], tuple(reversed(bounds))


def reference_costs(weights, reference):
    mass, refmass = prefix(weights), prefix(reference)
    divergence = prefix([float(w) * log2(float(w / q)) for w, q in zip(weights, reference)])

    def cost(i, j):
        m, q = mass[j] - mass[i], refmass[j] - refmass[i]
        return max(0., divergence[j] - divergence[i] - float(m) * log2(float(m / q)))

    return cost


def exhaustive(cost, n, k):
    best, count = inf, 0
    for cuts in combinations(range(1, n), k - 1):
        bounds = (0,) + cuts + (n,)
        value = sum(cost(i, j) for i, j in zip(bounds, bounds[1:]))
        best = min(best, value)
        count += 1
    return best, count


def branch_checks():
    weights = [F(x, 48) for x in ([10] * 4 + [1] * 8)]
    ps = [F(1, 10)] * 8 + [F(9, 10)] * 4
    cost = branch_costs(weights, ps)
    m = sum(weights)
    pbar = sum(w * p for w, p in zip(weights, ps)) / m
    for q in (F(1, 10), F(1, 4), F(1, 2), F(9, 10)):
        actual = sum(float(w) * bernoulli_kl(p, q) for w, p in zip(weights, ps))
        close(actual, cost(0, 12) + float(m) * bernoulli_kl(pbar, q))
    close(cost(0, 12), sum(float(w) * bernoulli_kl(p, pbar)
                           for w, p in zip(weights, ps)))
    total = 0
    last = inf
    for k in range(1, 13):
        optimum, bounds = optimal_contiguous(cost, 12, k)
        brute, count = exhaustive(cost, 12, k)
        close(optimum, brute)
        assert optimum <= last + 1e-12
        assert len(bounds) == k + 1 and bounds[0] == 0 and bounds[-1] == 12
        last = optimum
        total += count
    best, bounds = optimal_contiguous(cost, 12, 2)
    assert bounds == (0, 8, 12)
    close(best, 0)
    equal_width = cost(0, 6) + cost(6, 12)
    nearest_equal_mass = min(range(1, 12), key=lambda i: abs(sum(weights[:i]) - F(1, 2)))
    assert nearest_equal_mass == 2
    equal_mass = cost(0, 2) + cost(2, 12)
    assert equal_width > 0 and equal_mass > 0
    for cut in range(1, 12):
        gain = cost(0, 12) - cost(0, cut) - cost(cut, 12)
        assert gain >= -1e-12
    # Maximal uncertainty everywhere does not create any branch-resolution loss.
    fair = branch_costs(weights, [F(1, 2)] * 12)
    close(fair(0, 12), 0)
    reference = [F(1, 12)] * 12
    spatial = reference_costs(weights, reference)
    density_best, density_bounds = optimal_contiguous(spatial, 12, 2)
    assert density_bounds == (0, 4, 12)
    close(density_best, 0)
    joint_cost = lambda i, j: spatial(i, j) + cost(i, j)
    for groups in (1, 2, 3, 4):
        value, _ = optimal_contiguous(joint_cost, 12, groups)
        brute, _ = exhaustive(joint_cost, 12, groups)
        close(value, brute)
    joint_best, joint_bounds = optimal_contiguous(joint_cost, 12, 3)
    assert joint_bounds == (0, 4, 8, 12)
    close(joint_best, 0)
    # Direct joint-distribution KL independently checks the density + branch sum.
    direct = 0.
    for i, j in ((0, 6), (6, 12)):
        m, qmass = sum(weights[i:j]), sum(reference[i:j])
        avg = sum(weights[t] * ps[t] for t in range(i, j)) / m
        for t in range(i, j):
            reconstructed_weight = m * reference[t] / qmass
            for p, q in ((ps[t], avg), (1 - ps[t], 1 - avg)):
                actual = weights[t] * p
                reconstructed = reconstructed_weight * q
                direct += float(actual) * log2(float(actual / reconstructed))
    close(direct, joint_cost(0, 6) + joint_cost(6, 12))
    return {"exhaustive_partitions": total, "optimal_cut": bounds[1],
            "equal_width_loss_bits": equal_width, "equal_mass_loss_bits": equal_mass,
            "density_cut": density_bounds[1], "joint_cuts": joint_bounds[1:-1]}


def vector_entropy(v):
    radius = min(1., sqrt(sum(x * x for x in v)))
    return binary_entropy((1 + radius) / 2)


def quantum_relative(v, target):
    radius = sqrt(sum(x * x for x in target))
    assert radius < 1  # Tests use full-rank reference states.
    if radius == 0:
        return 1 - vector_entropy(v)
    lp, lm = (1 + radius) / 2, (1 - radius) / 2
    a, b = (log2(lp) + log2(lm)) / 2, (log2(lp) - log2(lm)) / 2
    overlap = sum(x * y for x, y in zip(v, target)) / radius
    return -vector_entropy(v) - a - b * overlap


def quantum_costs(weights, vectors):
    mass = prefix(weights)
    moments = [prefix([float(w) * v[axis] for w, v in zip(weights, vectors)])
               for axis in range(3)]
    ent = prefix([float(w) * vector_entropy(v) for w, v in zip(weights, vectors)])

    def cost(i, j):
        m = float(mass[j] - mass[i])
        mean = tuple((moments[axis][j] - moments[axis][i]) / m for axis in range(3))
        return max(0., m * vector_entropy(mean) - (ent[j] - ent[i]))

    return cost


def quantum_checks():
    weights = [F(1, 8)] * 8
    vectors = [(.8 * cos(theta), .8 * sin(theta), .6)
               for theta in ([0.] * 4 + [pi] * 4)]
    qcost = quantum_costs(weights, vectors)
    bcost = branch_costs(weights, [F(4, 5)] * 8)
    close(bcost(0, 8), 0)
    close(qcost(0, 8), binary_entropy(.8))
    optimum, bounds = optimal_contiguous(qcost, 8, 2)
    assert bounds == (0, 4, 8)
    close(optimum, 0)
    brute, count = exhaustive(qcost, 8, 2)
    close(brute, optimum)
    mean = tuple(sum(float(w) * v[axis] for w, v in zip(weights, vectors))
                 for axis in range(3))
    for target in ((0., 0., 0.), (.2, .1, .4), (0., 0., .8)):
        cost = sum(float(w) * quantum_relative(v, target) for w, v in zip(weights, vectors))
        close(cost, qcost(0, 8) + quantum_relative(mean, target))
    fine_coherence = sum(float(w) * (binary_entropy((1 + v[2]) / 2) - vector_entropy(v))
                         for w, v in zip(weights, vectors))
    coarse_coherence = binary_entropy((1 + mean[2]) / 2) - vector_entropy(mean)
    close(qcost(0, 8), bcost(0, 8) + fine_coherence - coarse_coherence)
    return {"phase_only_loss_bits": qcost(0, 8), "phase_split": bounds[1],
            "exhaustive_quantum_partitions": count}


def high_resolution_checks():
    # Midpoint quadrature, with widths shrinking at a fixed interior point.
    samples = 4096
    branch_coefficient = .4 ** 2 / (24 * log(2) * .35 * .65)
    density_coefficient = .8 ** 2 / (24 * log(2) * .92)
    last_branch = last_density = inf
    for width in (.2, .1, .05):
        points = [-width / 2 + width * (j + .5) / samples for j in range(samples)]
        # w=1, p(t)=.35+.4t. Symmetric interval has pbar=.35.
        branch_loss = width * sum(bernoulli_kl(.35 + .4 * t, .35) for t in points) / samples
        # f(t)=.92+.8t, q=1. Reconstructed within-bin density is .92.
        density_loss = width * sum((.92 + .8 * t) * log2((.92 + .8 * t) / .92)
                                   for t in points) / samples
        branch_error = abs(branch_loss / width ** 3 / branch_coefficient - 1)
        density_error = abs(density_loss / width ** 3 / density_coefficient - 1)
        assert branch_error < last_branch
        assert density_error < last_density
        last_branch, last_density = branch_error, density_error
    assert last_branch < .001 and last_density < .001
    # Euler-Lagrange allocation solves a discrete analogue of ∫ A/ν².
    coefficients = [1., 8., 27.]
    budget = 12.
    root_sum = sum(a ** (1 / 3) for a in coefficients)
    allocation = [budget * a ** (1 / 3) / root_sum for a in coefficients]
    costs = [a / n ** 2 for a, n in zip(coefficients, allocation)]
    close(sum(costs), root_sum ** 3 / budget ** 2)
    for i in range(2):
        trial = allocation[:]
        trial[i] += .1
        trial[i + 1] -= .1
        assert sum(a / n ** 2 for a, n in zip(coefficients, trial)) > sum(costs)
    return {"branch_relative_error": last_branch, "density_relative_error": last_density}


if __name__ == "__main__":
    print("PASS:", {**branch_checks(), **quantum_checks(), **high_resolution_checks()})
