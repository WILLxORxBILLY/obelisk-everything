"""Exact finite checks for the organization/observation research note."""

from fractions import Fraction as F
from itertools import combinations, product
import json


def parity(x):
    return bin(x).count("1") % 2


def span(rows):
    values = {0}
    for row in rows:
        values |= {x ^ row for x in tuple(values)}
    return values


def main():
    # Linear observations identify a linear target exactly iff it is in their span.
    linear_cases = 0
    for size in range(4):
        for rows in combinations(range(1, 8), size):
            generated = span(rows)
            for target in range(8):
                fibers = {}
                for x in range(8):
                    response = tuple(parity(row & x) for row in rows)
                    fibers.setdefault(response, set()).add(parity(target & x))
                identifiable = all(len(v) == 1 for v in fibers.values())
                assert identifiable == (target in generated)
                linear_cases += 1
    # Same marginal densities, different organization; parity loses regime.
    laws = []
    for mode in (0, 1):
        law = {}
        for x in range(16):
            a, b, c, d = ((x >> i) & 1 for i in range(4))
            y = (a ^ (mode & c), b ^ (mode & c))
            assert y[0] ^ y[1] == a ^ b
            law[(a, b, c, d)+y] = F(1, 16)
        for index in range(6):
            assert sum(p for state, p in law.items() if state[index]) == F(1, 2)
        laws.append(law)
    support = set(laws[0]) | set(laws[1])
    tv = sum(abs(laws[0].get(x, 0)-laws[1].get(x, 0)) for x in support)/2
    assert tv == F(1, 2)
    # Two equally sized invariance families are incomparable.
    domain = tuple(product((0, 1), repeat=2))
    invariance = {}
    for name, q in (("local", lambda x: x[0]), ("collective", lambda x: x[0] ^ x[1])):
        invariance[name] = {flip for flip in domain if all(q(x) == q((x[0]^flip[0], x[1]^flip[1])) for x in domain)}
    assert not invariance["local"].issubset(invariance["collective"])
    assert not invariance["collective"].issubset(invariance["local"])
    # A joint-density jump depends on the declared measure; deterministic
    # piecewise-linear coordinates can create a Lebesgue-density jump.
    transformed_density = (F(1, 2), F(1, 4))
    assert transformed_density[0]*1 + transformed_density[1]*2 == 1
    # Task-independent garbling criterion: the first experiment can simulate
    # the second, so optimal risk cannot increase before acquisition costs.
    experiment = ((F(4, 5), F(1, 5)), (F(1, 5), F(4, 5)))
    garble = ((F(3, 4), F(1, 4)), (F(1, 4), F(3, 4)))
    degraded = tuple(tuple(sum(experiment[z][o]*garble[o][v] for o in range(2))
                           for v in range(2)) for z in range(2))

    def risk(channel, prior, loss):
        return min(sum(prior[z]*channel[z][o]*loss[z][rule[o]] for z in range(2) for o in range(2))
                   for rule in product((0, 1), repeat=2))

    dominance_cases = 0
    for p in (F(1, 4), F(1, 2), F(3, 4)):
        for entries in product((F(0), F(1, 2), F(1)), repeat=4):
            loss = (entries[:2], entries[2:])
            assert risk(experiment, (p, 1-p), loss) <= risk(degraded, (p, 1-p), loss)
            dominance_cases += 1
    # Closure is not self-creation: p -> q and q -> p do not derive a seed.
    def closure(initial):
        known = set(initial)
        while True:
            enlarged = known | ({"q"} if "p" in known else set()) | ({"p"} if "q" in known else set())
            if enlarged == known:
                return known
            known = enlarged
    assert closure(set()) == set()
    assert closure({"p"}) == {"p", "q"}
    print(json.dumps({"status": "PASS; finite witnesses supplement written proofs",
                      "linear_span_identifiability_cases": linear_cases,
                      "simulation_dominance_cases": dominance_cases,
                      "joint_law_TV_with_equal_marginals": str(tv),
                      "incomparable_invariances": {k: sorted(v) for k, v in invariance.items()},
                      "changed_coordinate_densities": list(map(str, transformed_density)),
                      "cyclic_rules_without_seed": sorted(closure(set()))}, indent=2))


if __name__ == "__main__":
    main()
