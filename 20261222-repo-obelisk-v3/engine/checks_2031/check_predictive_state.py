"""Exact finite checks for predictive-state.md; no external dependencies."""

from fractions import Fraction as F
from itertools import product


STATES = tuple(product((0, 1), repeat=2))
ACTIONS = ("hold", "release")


def partitions(items):
    if not items:
        yield ()
        return
    first, *rest = items
    for partition in partitions(rest):
        yield ((first,),) + partition
        for i, block in enumerate(partition):
            yield partition[:i] + ((first,) + block,) + partition[i + 1:]


def transition(state, action, stochastic=False):
    c, m = state
    if action == "hold":
        return {state: F(1)}
    if stochastic:
        flip = F(m, 4)
        return {(c, m): 1 - flip, (1 - c, m): flip}
    return {(c ^ m, m): F(1)}


def closed(partition, actions):
    for block in partition:
        if len({state[0] for state in block}) != 1:
            return False
        for action in actions:
            rows = {
                tuple(sum(transition(state, action).get(s, F(0)) for s in target)
                      for target in partition)
                for state in block
            }
            if len(rows) != 1:
                return False
    return True


def true_paths(initial, actions):
    law = {(initial, (initial[0],)): F(1)}
    for action in actions:
        updated = {}
        for (state, path), mass in law.items():
            for following, chance in transition(state, action, True).items():
                key = following, path + (following[0],)
                updated[key] = updated.get(key, F(0)) + mass * chance
        law = updated
    result = {}
    for (_, path), mass in law.items():
        result[path] = result.get(path, F(0)) + mass
    return result


def macro_paths(initial, actions):
    law = {(initial[0],): F(1)}
    for action in actions:
        flip = F(0) if action == "hold" else F(1, 8)
        updated = {}
        for path, mass in law.items():
            for following, chance in ((path[-1], 1 - flip), (1 - path[-1], flip)):
                key = path + (following,)
                updated[key] = updated.get(key, F(0)) + mass * chance
        law = updated
    return law


def tv(left, right):
    assert sum(left.values()) == sum(right.values()) == 1
    return sum(abs(left.get(k, F(0)) - right.get(k, F(0)))
               for k in left.keys() | right.keys()) / 2


def main():
    candidates = list(partitions(list(STATES)))
    assert len(candidates) == 15
    for actions, count in ((("hold",), 2), (ACTIONS, 4)):
        admissible = [p for p in candidates if closed(p, actions)]
        minimum = min(map(len, admissible))
        assert minimum == count
        assert sum(len(p) == minimum for p in admissible) == 1
    # Identical current observation, different release target.
    assert STATES[0][0] == STATES[1][0]
    assert next(iter(transition(STATES[0], "release")))[0] == 0
    assert next(iter(transition(STATES[1], "release")))[0] == 1
    for c, m in STATES:
        following = next(iter(transition((c, m), "release")))
        assert c ^ following[0] == m
        for action in ACTIONS:
            true = true_paths((c, m), (action,))
            macro = macro_paths((c, m), (action,))
            assert tv(true, macro) == (F(0) if action == "hold" else F(1, 8))
    checked = 0
    for horizon in range(7):
        for actions in product(ACTIONS, repeat=horizon):
            for initial in STATES:
                error = tv(true_paths(initial, actions), macro_paths(initial, actions))
                assert error <= min(F(1), F(horizon, 8))
                checked += 1
    # Agreement between two predictions puts no upper bound on their error.
    prediction, truth = {0: F(1)}, {1: F(1)}
    assert tv(prediction, prediction) == 0 and tv(prediction, truth) == 1
    # Mean closure does not determine the future law or its variance.
    laws = ({-1: F(1, 2), 1: F(1, 2)}, {-2: F(1, 2), 2: F(1, 2)})
    assert [sum(x * p for x, p in law.items()) for law in laws] == [0, 0]
    assert [sum(x * x * p for x, p in law.items()) for law in laws] == [1, 4]
    assert tv(*laws) == 1
    mixture = {x: p / 2 for law in laws for x, p in law.items()}
    assert all(tv(mixture, law) == F(1, 2) for law in laws)
    print(f"PASS: 15 partitions; acquisition and disagreement counterexamples; "
          f"{checked} exact path-bound checks (horizons 0–6); mean/law separation.")


if __name__ == "__main__":
    main()
