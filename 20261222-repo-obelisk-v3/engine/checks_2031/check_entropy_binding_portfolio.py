"""Finite witnesses for entropy-binding-portfolio.md; stdlib only.

Exact rational probability arithmetic; floating logarithms. Exhaustive
partitions and query trees check the examples independently of the proofs.
These are population/model-known examples, not learned-policy experiments.
"""

from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product
from math import isclose, log2


def close(a, b):
    assert isclose(float(a), float(b), rel_tol=1e-10, abs_tol=1e-10), (a, b)


def entropy(law):
    return -sum(float(p) * log2(float(p)) for p in law.values() if p)


def kl(p, q):
    return sum(float(v) * log2(float(v / q[x])) for x, v in p.items() if v)


def tv(p, q):
    return sum(abs(p.get(x, F(0)) - q.get(x, F(0)))
               for x in p.keys() | q.keys()) / 2


def push(law, mapping):
    out = {}
    for x, p in law.items():
        z = mapping(x)
        out[z] = out.get(z, F(0)) + p
    return out


def conditional_entropy(law, target, observation):
    return (entropy(push(law, lambda x: (target(x), observation(x))))
            - entropy(push(law, observation)))


def binary(p):
    return {0: 1 - p, 1: p}


def partitions(items):
    if not items:
        yield ()
        return
    first, *rest = items
    for part in partitions(rest):
        yield ((first,),) + part
        for i, block in enumerate(part):
            yield part[:i] + ((first,) + block,) + part[i + 1:]


def labels(part):
    return {x: i for i, block in enumerate(part) for x in block}


def entropy_blindness():
    states = tuple(product((0, 1), repeat=3))
    a = F(3, 4)
    p = {x: (1 + a * (-1) ** sum(x)) / 8 for x in states}
    q = {x: (1 - a * (-1) ** sum(x)) / 8 for x in states}
    assert sum(p.values()) == sum(q.values()) == 1
    for k in range(4):
        for subset in combinations(range(3), k):
            projection = lambda x: tuple(x[i] for i in subset)
            pm, qm = push(p, projection), push(q, projection)
            # Equal multisets prove equality of every symmetric entropy
            # functional, stronger than testing a few Renyi parameters.
            assert sorted(pm.values()) == sorted(qm.values())
            close(entropy(pm), entropy(qm))
            if k < 3:
                assert pm == qm
                assert set(pm.values()) == {F(1, 2 ** k)}
    assert sum(p[x] * (-1) ** sum(x) for x in states) == a
    assert sum(q[x] * (-1) ** sum(x) for x in states) == -a
    assert tv(p, q) == a
    return "8 subset profiles identical; oriented parity differs; TV=3/4"


def optimal_representatives():
    states = tuple(range(5))
    mass = {x: F(x + 1, 15) for x in states}
    kernels = ((F(1, 4), F(1, 4), F(3, 4), F(3, 4), F(1, 4)),
               (F(1, 3), F(1, 3), F(1, 3), F(2, 3), F(2, 3)))
    exact = []
    all_parts = list(partitions(states))
    assert len(all_parts) == 52
    for part in all_parts:
        zero_all = True
        for ps in kernels:
            total = 0.
            for block in part:
                m = sum(mass[x] for x in block)
                pbar = sum(mass[x] * ps[x] for x in block) / m
                residual = sum(float(mass[x]) * kl(binary(ps[x]), binary(pbar))
                               for x in block)
                total += residual
                for reconstruction in (F(1, 10), F(2, 5), F(4, 5)):
                    direct = sum(float(mass[x]) * kl(binary(ps[x]), binary(reconstruction))
                                 for x in block)
                    close(direct, residual + float(m) * kl(binary(pbar), binary(reconstruction)))
            constant_on_fibers = all(len({ps[x] for x in block}) == 1 for block in part)
            assert (abs(total) < 1e-10) == constant_on_fibers
            zero_all &= constant_on_fibers
        if zero_all:
            exact.append(part)
    smallest = [p for p in exact if len(p) == min(map(len, exact))]
    assert len(smallest) == 1 and len(smallest[0]) == 4
    assert {frozenset(b) for b in smallest[0]} == {
        frozenset((0, 1)), frozenset((2,)), frozenset((3,)), frozenset((4,))}
    # Joint-law density+branch reconstruction is not sample identification.
    reference = {x: F(1, 5) for x in states}
    reconstructed_mass, reconstructed_joint = {}, {}
    source_joint = {(x, t): mass[x] * binary(kernels[0][x])[t]
                    for x in states for t in (0, 1)}
    branch_loss = 0.
    for block in ((0, 1), (2, 3, 4)):
        m = sum(mass[x] for x in block)
        v = sum(reference[x] for x in block)
        mean = sum(mass[x] * kernels[0][x] for x in block) / m
        for x in block:
            reconstructed_mass[x] = m * reference[x] / v
            for t in (0, 1):
                reconstructed_joint[x, t] = reconstructed_mass[x] * binary(mean)[t]
            branch_loss += float(mass[x]) * kl(binary(kernels[0][x]), binary(mean))
    close(kl(source_joint, reconstructed_joint), kl(mass, reconstructed_mass) + branch_loss)
    close(kl(reference, reference), 0)
    assert conditional_entropy(reference, lambda x: x, lambda x: 0) > 2
    return "52 partitions: sufficient classes and KL decompositions; density != sample identity"


def incompatible_targets():
    states = tuple(product((0, 1), repeat=2))
    law = {x: F(1, 4) for x in states}
    log_losses, decision_losses = [], []
    count = 0
    for part in partitions(states):
        if len(part) > 2:
            continue
        count += 1
        mapping = labels(part)
        hu = conditional_entropy(law, lambda x: x[0], mapping.__getitem__)
        hv = conditional_entropy(law, lambda x: x[1], mapping.__getitem__)
        assert hu + hv >= 1 - 1e-10
        log_losses.append((hu + hv) / 2)
        risk = F(0)
        for coordinate in (0, 1):
            for block in part:
                risk += min(sum(law[x] for x in block if x[coordinate] == bit)
                            for bit in (0, 1)) / 2
        decision_losses.append(risk)
    assert count == 8
    close(min(log_losses), .5)
    assert min(decision_losses) == F(1, 4)
    # Target index is known to both encoder and decoder before compression.
    contextual = {(x, c): F(1, 8) for x in states for c in (0, 1)}
    close(conditional_entropy(contextual, lambda s: s[0][s[1]],
                              lambda s: (s[1], s[0][s[1]])), 0)
    return "all 8 <=2-grain partitions: >=1/2 bit or >=1/4 prediction error; contextual loss=0"


def portfolio_gap():
    cases = [(((F(0), F(1)), (F(1), F(0))), F(1, 2)),
             (((F(0), F(0)), (F(1), F(1))), F(0)),
             (((F(0), F(1)), (F(0), F(1))), F(0))]
    for risks, wanted in cases:
        fixed = min(sum(row) / 2 for row in risks)
        oracle = sum(min(row[w] for row in risks) for w in (0, 1)) / 2
        assert fixed - oracle == wanted
        common = any(all(row[w] == min(r[w] for r in risks) for w in (0, 1))
                     for row in risks)
        assert (wanted == 0) == common
        for overhead in (F(0), F(1, 4), F(3, 4)):
            assert fixed - (oracle + overhead) == wanted - overhead
    return "oracle gain iff no common minimizer; overhead can reverse it"


def interval_portfolio():
    ps = (F(1, 5), F(4, 5), F(1, 5), F(4, 5))
    weights = (F(1, 10), F(2, 10), F(3, 10), F(4, 10))
    representatives = (F(1, 4), F(3, 4))
    n, checked = len(ps), 0

    def cost(i, j, binding):
        # A single common target/log-loss objective, with additive type charge.
        return (.01 + sum(float(weights[x]) * kl(binary(ps[x]), binary(representatives[binding]))
                          for x in range(i, j)))

    dp = [[float("inf")] * (n + 1) for _ in range(n + 1)]
    dp[0][0] = 0.
    for k in range(1, n + 1):
        for j in range(k, n + 1):
            dp[k][j] = min(dp[k - 1][i] + cost(i, j, b)
                           for i in range(k - 1, j) for b in (0, 1))
        brute, fixed = float("inf"), float("inf")
        for cuts in combinations(range(1, n), k - 1):
            bounds = (0,) + cuts + (n,)
            intervals = tuple(zip(bounds, bounds[1:]))
            fixed = min(fixed, *(sum(cost(i, j, b) for i, j in intervals) for b in (0, 1)))
            for choices in product((0, 1), repeat=k):
                checked += 1
                value = sum(cost(i, j, b) for (i, j), b in zip(intervals, choices))
                brute = min(brute, value)
        close(dp[k][n], brute)
        assert dp[k][n] <= fixed + 1e-10
        if k == n:
            assert dp[k][n] < fixed - .1
    assert checked == 54
    return "54 interval/type assignments: DP exact; local type selection can strictly help"


def telescoping():
    law = {x: F(x + 1, 36) for x in range(8)}
    target = lambda x: x % 3
    chain = (lambda x: x, lambda x: x // 2, lambda x: x // 4, lambda x: 0)
    losses = [conditional_entropy(law, target, z) for z in chain]
    increments = []
    for previous, following in zip(chain, chain[1:]):
        # Compute each conditional MI from four separate marginal entropies.
        inc = (entropy(push(law, lambda x: (target(x), following(x))))
               + entropy(push(law, lambda x: (previous(x), following(x))))
               - entropy(push(law, following))
               - entropy(push(law, lambda x: (target(x), previous(x), following(x)))))
        assert inc >= -1e-10
        increments.append(inc)
    close(sum(increments), losses[-1] - losses[0])
    correlated = {(0, 0): F(1, 2), (1, 1): F(1, 2)}
    independent = {x: F(1, 4) for x in product((0, 1), repeat=2)}
    for c in (0, 1):
        assert push(correlated, lambda x: x[c]) == push(independent, lambda x: x[c])
    close(kl(correlated, independent), 1)
    return "3-stage target loss telescopes; identical marginals still allow 1-bit path loss"


def joint_closure():
    states = tuple(product((0, 1), repeat=3))

    def transition(x):
        return {(w, w ^ x[2], x[2]): F(1, 2) for w in (0, 1)}

    def closed(mapping):
        rows = {}
        for x in states:
            macro_row = push(transition(x), mapping)
            if mapping(x) in rows and rows[mapping(x)] != macro_row:
                return False
            rows[mapping(x)] = macro_row
        return True

    assert closed(lambda x: x[0])
    assert closed(lambda x: x[1])
    assert not closed(lambda x: x[:2])
    assert closed(lambda x: x)
    count, valid = 0, []
    for part in partitions(states):
        count += 1
        if any(len({x[:2] for x in block}) != 1 for block in part):
            continue
        mapping = labels(part)
        if closed(mapping.__getitem__):
            valid.append(part)
    assert count == 4140
    assert len(valid) == 1 and len(valid[0]) == 8
    # Accepting approximate joint closure gives a sharp accumulating path error.
    for n in range(1, 5):
        for hidden in (0, 1):
            true_paths = {tuple((w, w ^ hidden) for w in ws): F(1, 2 ** n)
                          for ws in product((0, 1), repeat=n)}
            approximate_paths = {pairs: F(1, 4 ** n)
                                 for pairs in product(tuple(product((0, 1), repeat=2)), repeat=n)}
            assert tv(true_paths, approximate_paths) == 1 - F(1, 2) ** n
    return "4,140 partitions: joint closure fails; approximate path error attains 1-2^(-n)"


def query_lookahead():
    states = tuple(product((0, 1), repeat=2))
    law = {x: F(1, 4) for x in states}
    target = lambda x: x[0] ^ x[1]
    for c in (0, 1):
        close(conditional_entropy(law, target, lambda x: x[c]), 1)
    close(conditional_entropy(law, target, lambda x: x), 0)

    @lru_cache(None)
    def all_trees(depth):
        out = [("stop", 0), ("stop", 1)]
        if depth:
            for q in (0, 1):
                for left, right in product(all_trees(depth - 1), repeat=2):
                    out.append(("query", q, left, right))
        return tuple(out)

    def tree_loss(tree, x, cost):
        if tree[0] == "stop":
            return F(tree[1] != target(x))
        return cost + tree_loss(tree[2 + x[tree[1]]], x, cost)

    assert len(all_trees(2)) == 202
    for cost in (F(1, 10), F(1, 4), F(3, 10)):
        @lru_cache(None)
        def bellman(support, depth):
            stop = min(F(sum(target(x) != d for x in support), len(support))
                       for d in (0, 1))
            if not depth:
                return stop
            options = [stop]
            for q in (0, 1):
                value = cost
                for y in (0, 1):
                    child = tuple(x for x in support if x[q] == y)
                    if child:
                        value += F(len(child), len(support)) * bellman(child, depth - 1)
                options.append(value)
            return min(options)

        brute = min(sum(law[x] * tree_loss(tree, x, cost) for x in states)
                    for tree in all_trees(2))
        assert bellman(states, 2) == brute == min(2 * cost, F(1, 2))
        assert bellman(states, 1) == F(1, 2)
    return "202 depth-2 decision trees: zero immediate gain hides useful two-query acquisition"


def indistinguishability():
    # Both target laws are point masses. Estimators output a Bernoulli law.
    targets = (binary(F(0)), binary(F(1)))
    for transcripts in ((binary(F(0)), binary(F(0))),
                        (binary(F(1, 5)), binary(F(4, 5)))):
        distance = tv(*transcripts)
        lower = tv(*targets) * (1 - distance) / 2
        attained = []
        for predictions in product((F(k, 4) for k in range(5)), repeat=2):
            risks = [sum(prob * tv(binary(predictions[y]), targets[i])
                         for y, prob in transcripts[i].items()) for i in (0, 1)]
            assert max(risks) >= lower
            attained.append(max(risks))
        assert min(attained) == lower
    # Exact deterministic confidence sets from a known model family.
    models = tuple(product((0, 1), repeat=2))
    for truth in models:
        after_u = [x for x in models if x[0] == truth[0]]
        assert truth in after_u and {x[1] for x in after_u} == {0, 1}
        after_both = [x for x in after_u if x[1] == truth[1]]
        assert after_both == [truth]
    return "two-point TV lower bound attained; refinement certifies only observed distinctions"


def quantum_and_rare_events():
    # |psi+/-><psi+/-| matrices: determinant zero, trace one.
    a, d, b = F(4, 5), F(1, 5), F(2, 5)
    assert a + d == 1 and a * d - b * b == 0
    x_probabilities = (F(1, 2) + b, F(1, 2) - b)
    assert x_probabilities == (F(9, 10), F(1, 10))
    assert ((1 - x_probabilities[0]) + x_probabilities[1]) / 2 == F(1, 10)
    assert tv(binary(x_probabilities[0]), binary(x_probabilities[1])) == F(4, 5)
    close(kl(binary(a), binary(a)), 0)
    quantum_loss = entropy(binary(a))  # mean spectrum (.8,.2), pure components
    close(quantum_loss, .7219280948873623)
    epsilon = F(1, 1000)
    local_loss = {0: F(0), 1: F(1)}
    average = sum(p * local_loss[x] for x, p in binary(epsilon).items())
    assert average == epsilon and average / epsilon == 1
    assert entropy(binary(epsilon)) < .012
    return "phase loss=.721928 bits despite zero branch loss; rare conditional error=1"


def main():
    for check in (entropy_blindness, optimal_representatives, incompatible_targets,
                  portfolio_gap, interval_portfolio, telescoping, joint_closure, query_lookahead,
                  indistinguishability, quantum_and_rare_events):
        print(f"PASS {check.__name__}: {check()}")


if __name__ == "__main__":
    main()
