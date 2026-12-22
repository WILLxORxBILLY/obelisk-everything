"""Finite witnesses for the proofs in observation-strategy-lens/NOTE.md."""

from fractions import Fraction as F
from itertools import product
import json
import math


def entropy(p):
    return -sum(x*math.log2(x) for x in (p, 1-p) if x)


def main():
    geometry_cases = 0
    for D, r in product((F(i, 10) for i in range(1, 11)), repeat=2):
        for c in (F(1, 2), F(1, 3)):
            assert c*r/(c*D) == r/D
            assert c*r-c*D == c*(r-D)
            assert max(c*r, c*D) == c*max(r, D)
            assert min(c*r, c*D) == c*min(r, D)
            assert F(1)/(r/D) == D/r
            geometry_cases += 1
    # New Euclidean vertical coordinate H=1-D^2 does not keep equal arms.
    D, r = F(1, 4), F(1, 2)
    radial, vertical = r-D, r*r-D*D
    assert radial != vertical
    # A weighted cone r=kD has equal arms only after vertical metric weighting.
    k = F(2)
    D, r = F(1, 4), F(3, 4)
    assert r-k*D == k*(r/k-D)
    margin_cases = 0
    delta, epsilon = F(1, 20), F(1, 10)
    for values in product((F(i, 4) for i in range(5)), repeat=2):
        for estimation in product((-delta, F(0), delta), repeat=2):
            chosen = min(range(2), key=lambda i: values[i]+estimation[i])
            for deviation in product((-epsilon, F(0), epsilon), repeat=2):
                for scale in (F(1, 4), F(1), F(2)):
                    target = [scale*values[i]+F(7, 10)+deviation[i] for i in range(2)]
                    regret = target[chosen]-min(target)
                    assert regret <= 2*scale*delta+2*epsilon
                    gap = abs(values[0]-values[1])
                    if scale*gap > 2*scale*delta+2*epsilon:
                        assert target[chosen] == min(target)
                    margin_cases += 1
    # Same geometry, fixed costs: contraction can change the best query.
    def utility(scale):
        return [scale*F(2, 5)-F(1, 10), scale*F(1, 5)-F(1, 40), F(0)]
    assert max(range(3), key=lambda i: utility(F(1))[i]) == 0
    assert max(range(3), key=lambda i: utility(F(3, 10))[i]) == 1
    assert max(range(3), key=lambda i: utility(F(1, 10))[i]) == 2
    # A surprising but legal observation raises realized answer entropy.
    prior = F(9, 10)
    event_probability = prior*F(1, 9)+(1-prior)
    posterior = prior*F(1, 9)/event_probability
    assert posterior == F(1, 2)
    assert entropy(float(posterior)) > entropy(float(prior))
    # False binding survival under n fair, paired calibration episodes.
    survival = {}
    for n in range(1, 6):
        equal = sum(all(a == b for a, b in zip(v[:n], v[n:]))
                    for v in product((0, 1), repeat=2*n))
        actual = F(equal, 2**(2*n))
        assert actual == F(1, 2**n)
        survival[str(n)] = str(actual)
    # Simple exact same-first-action/different-continuation example.
    # q0 observes a free branch; q1 or q2 then supplies the answer according
    # to the environment's observed branch-to-source relationship.
    branch_routes = ({0: 1, 1: 2}, {0: 2, 1: 1})
    assert branch_routes[0] != branch_routes[1]
    output = {
        "status": "PASS; finite witnesses supplement the written proofs",
        "contraction_cases": geometry_cases,
        "approximate_reuse_bound_cases": margin_cases,
        "nonlinear_height_arms": {"radial": str(radial), "vertical": str(vertical)},
        "fixed_cost_counterexample": {str(c): [str(x) for x in utility(c)]
                                      for c in (F(1), F(3, 10), F(1, 10))},
        "entropy_counterexample": {"prior_bits": entropy(float(prior)),
                                   "posterior_bits": entropy(float(posterior)),
                                   "event_probability": str(event_probability)},
        "false_binding_survival": survival,
    }
    print(json.dumps(output, indent=2))


if __name__ == "__main__":
    main()
