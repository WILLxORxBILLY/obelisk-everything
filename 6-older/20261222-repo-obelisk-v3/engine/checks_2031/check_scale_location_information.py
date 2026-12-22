"""Deterministic stdlib checks for scale-location-information.md.

Continuous laws: exact bin integrals and convergent midpoint quadrature.
No empirical transfer claim, random data, or external dependencies.
"""

import json
import math


def close(actual, expected, tolerance=1e-11):
    if abs(actual - expected) > tolerance:
        raise AssertionError((actual, expected, tolerance))


def kl(p, q):
    return math.fsum(x * math.log(x / y) for x, y in zip(p, q) if x)


def piecewise_check():
    # mu/q is constant in each product bin. Within-bin laws stay continuous.
    edges = (0.0, 0.3, 1.0, 2.0, math.inf)
    qe, moments = [], []
    for a, b in zip(edges, edges[1:]):
        ea, eb = math.exp(-a), math.exp(-b)
        qe.append(ea - eb)
        moments.append(((a + 1) * ea - (0 if math.isinf(b) else (b + 1) * eb))
                       / (ea - eb))
    radii = (0.0, 0.3, 0.7, 1.0)
    qy = [(b ** 3 - a ** 3) / 4
          for a, b in zip(radii, radii[1:]) for _ in range(4)]
    worst = 0.0
    for strength in (0.0, 0.2, 0.7):
        q = [x * y for x in qe for y in qy]
        raw = [qe[i] * qy[j] * (1 + strength * (i + 1) * (j + 1) / 12)
               for i in range(4) for j in range(12)]
        total = math.fsum(raw)
        p = [v / total for v in raw]
        pl = [math.fsum(p[i * 12:(i + 1) * 12]) for i in range(4)]
        py = [math.fsum(p[i * 12 + j] for i in range(4)) for j in range(12)]
        mean = math.fsum(x * y for x, y in zip(pl, moments))
        shift = mean - 1 - math.log(mean)
        # Integrate log(dmu_ell / dExp(1/mean)) on the unbounded bins.
        shape = math.fsum(pl[i] * (math.log(pl[i] / qe[i]) + math.log(mean)
                          + (1 / mean - 1) * moments[i]) for i in range(4))
        spatial = kl(py, qy)
        mutual = kl(p, [x * y for x in pl for y in py])
        divergence = kl(p, q)
        error = abs(divergence - shift - shape - spatial - mutual)
        worst = max(worst, error)
        close(divergence, shift + shape + spatial + mutual)
        if min(shift, shape, spatial, mutual) < -1e-12:
            raise AssertionError("negative decomposition term")
        if strength and min(shift, shape, spatial, mutual) <= 1e-8:
            raise AssertionError("nontrivial check did not exercise all terms")
        # Reflected q_I pulled back has density 2 exp(-ell) relative to q_E.
        reflected = math.fsum(p[i * 12 + j] * (
            math.log(p[i * 12 + j] / q[i * 12 + j]) - math.log(2) + moments[i])
            for i in range(4) for j in range(12))
        close(reflected, divergence + mean - math.log(2))
    return worst


def smooth_check(n, epsilon, beta):
    # q is uniform in u,theta; radius factors out. Boundaries are never sampled.
    cosines = [math.cos(2 * math.pi * (j + 0.5) / n) for j in range(n)]
    divergence = witness = risk = irrelevant_risk = shuffled_risk = 0.0
    max_marginal_error = 0.0
    columns = [0.0] * n
    for i in range(n):
        f = 2 * (i + 0.5) / n - 1
        row = 0.0
        for j, g in enumerate(cosines):
            x = f * g
            density = 1 + epsilon * x
            row += density / n
            columns[j] += density / n
            divergence += density * math.log(density) / n ** 2
            witness += density * x / n ** 2
            prediction = beta * epsilon * x
            # Enumerate latent signs and response outcomes independently.
            for z in (-1, 1):
                observation_weight = 0.5 * (1 + z * epsilon * x) / n ** 2
                for b in (-1, 1):
                    mass = observation_weight * (1 + b * beta * z) / 2
                    risk += mass * (b - prediction) ** 2
                    irrelevant_risk += observation_weight * 0.5 * b ** 2
                    # After independently replacing angle, O no longer sees z.
                    shuffled_mass = 0.5 / n ** 2 * (1 + b * beta * z) / 2
                    shuffled_risk += shuffled_mass * b ** 2
        max_marginal_error = max(max_marginal_error, abs(row - 1))
    max_marginal_error = max(max_marginal_error, *(abs(v - 1) for v in columns))
    close(max_marginal_error, 0, 1e-12)
    # Midpoint E[f²]=(1-1/n²)/3 and angular quadrature E[cos²]=1/2.
    close(witness, epsilon * (1 - 1 / n ** 2) / 6)
    close(risk, 1 - (beta * epsilon) ** 2 * (1 - 1 / n ** 2) / 6)
    close(irrelevant_risk, 1)
    close(shuffled_risk, 1)
    return {"kl_nats": divergence, "witness": witness,
            "paired_risk": risk, "marginal_error": max_marginal_error}


def main():
    result = {"piecewise_identity_max_error": piecewise_check()}
    epsilon, beta = 0.8, 0.75
    coarse = smooth_check(80, epsilon, beta)
    fine = smooth_check(160, epsilon, beta)
    reverse = smooth_check(160, -epsilon, beta)
    null = smooth_check(80, 0, beta)
    irrelevant = smooth_check(80, epsilon, 0)
    close(fine["kl_nats"], reverse["kl_nats"])
    close(fine["witness"], -reverse["witness"])
    close(null["kl_nats"], 0)
    close(irrelevant["paired_risk"], 1)
    close(coarse["kl_nats"], fine["kl_nats"], 1e-5)
    exact_risk = 1 - (beta * epsilon) ** 2 / 6
    close(fine["paired_risk"], exact_risk, 3e-6)
    if fine["kl_nats"] <= 0:
        raise AssertionError("nonzero association must have positive KL")
    result.update({"epsilon": epsilon, "beta": beta, "quadrature_160": fine,
                   "exact_paired_risk": exact_risk, "baseline_risk": 1,
                   "status": "PASS: mathematical controls, not cross-rule transfer"})
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
