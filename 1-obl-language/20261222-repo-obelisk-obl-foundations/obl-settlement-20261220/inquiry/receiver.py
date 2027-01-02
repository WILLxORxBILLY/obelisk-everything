"""Independent receiver and finite verifier for adjacent F19 requests."""

import argparse
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, product
import json
from pathlib import Path


EDGES = tuple(combinations(range(5), 2))
TARGET = EDGES.index((0, 3))
ADJACENT = tuple(EDGES.index((i, i + 1)) for i in range(4))
BASIS = (1, 2, 4, 8, 16)
CAP = 5
ACTIONS = tuple(range(4))
PARITY = tuple(bin(x).count("1") % 2 for x in range(32))


def target(world):
    # This is used by the offline judge, never by the receiving interpreter.
    return (world >> TARGET) & 1


def adjacent(world):
    return tuple((world >> i) & 1 for i in ADJACENT)


@lru_cache(maxsize=1024)
def original_rows(world):
    rows = [0] * 5
    for n, (a, b) in enumerate(EDGES):
        if (world >> n) & 1:
            rows[a] |= 1 << b
            rows[b] |= 1 << a
    return tuple(rows)


@lru_cache(maxsize=1024 * 32 * 32)
def pairing(world, x, y):
    """Evaluate the fixed original comparison on the current basis vectors."""
    rows = original_rows(world)
    row = 0
    while x:
        bit = x & -x
        row ^= rows[bit.bit_length() - 1]
        x ^= bit
    return PARITY[row & y]


def cross(basis, i):
    x, y = basis[i:i + 2]
    return basis[:i] + (x ^ y, x) + basis[i + 2:]


class Boundary:
    def __init__(self, world, active=True):
        self.world = world
        self.basis = BASIS
        self.active = active

    def request(self, i):
        bit = pairing(self.world, *self.basis[i:i + 2])
        if bit and self.active:
            self.basis = cross(self.basis, i)
        return bit


def receive(tree, request):
    """Run the serialized policy after disconnecting from all case metadata."""
    trace = []
    while type(tree) is list:
        i, no, yes = tree
        bit = request(i)
        trace.append((i, bit))
        tree = yes if bit else no
    return tree, tuple(trace)


def valid_tree(tree, depth=0):
    if type(tree) is int:
        return tree in (0, 1)
    return (
        depth < CAP and type(tree) is list and len(tree) == 3
        and type(tree[0]) is int and tree[0] in ACTIONS
        and valid_tree(tree[1], depth + 1) and valid_tree(tree[2], depth + 1)
    )


def given_worlds(worlds):
    assert type(worlds) is list and len(worlds) == 8
    assert all(type(w) is int and 0 <= w < 1024 for w in worlds)
    assert len(set(worlds)) == 8
    assert len({adjacent(w) for w in worlds}) == 1
    assert sum(target(w) for w in worlds) == 4
    return tuple(sorted(worlds))


def run_word(word, world, active=True):
    boundary = Boundary(world, active)
    return tuple(boundary.request(i) for i in word)


def transcript_code(trace):
    code = 0
    for reply in trace:
        code = (code << 1) | reply
    return str(code)


def fixed_policy_valid(word, decoder, worlds):
    if type(word) is not list or len(word) != CAP or any(type(i) is not int or i not in ACTIONS for i in word):
        return False
    if type(decoder) is not dict or any(type(bit) is not int or bit not in (0, 1) for bit in decoder.values()):
        return False
    observed = {w: transcript_code(run_word(word, w)) for w in worlds}
    return set(decoder) == set(observed.values()) and all(decoder[c] == target(w) for w, c in observed.items())


def fixed_word_covers(word, worlds, active=True):
    fibres = defaultdict(set)
    for w in worlds:
        fibres[run_word(word, w, active)].add(target(w))
    return all(len(answers) == 1 for answers in fibres.values())


def split(worlds, basis, i):
    sides = [[], []]
    for world in worlds:
        sides[pairing(world, *basis[i:i + 2])].append(world)
    return tuple(sides[0]), tuple(sides[1])


def determined(worlds):
    return len({target(w) for w in worlds}) < 2


def optimal_adaptive(worlds, *, initial=BASIS, cap=CAP):
    @lru_cache(maxsize=None)
    def solves(cases, basis, remaining):
        if determined(cases):
            return True
        if remaining == 0:
            return False
        for i in ACTIONS:
            left, right = split(cases, basis, i)
            if not right:
                # A universal zero leaves the cases and basis unchanged. Skip it.
                continue
            if solves(left, basis, remaining - 1) and solves(right, cross(basis, i), remaining - 1):
                return True
        return False

    return next((n for n in range(cap + 1) if solves(worlds, initial, n)), None)


def all_fixed_recovery(words, worlds):
    return [w for w in words if fixed_word_covers(w, worlds)]


def describe_tree(tree, worlds, active):
    predicted = {w: receive(tree, Boundary(w, active).request) for w in worlds}
    correct = sum(bit == target(w) for w, (bit, _) in predicted.items())
    depths = Counter(len(trace) for _, trace in predicted.values())
    ones = sum(bit for bit, _ in predicted.values())
    signatures = {trace for _, trace in predicted.values()}
    assert all(len(trace) <= CAP for trace in signatures)
    return {
        "predictions": len(worlds), "correct": correct, "predicted_one": ones,
        "depths": dict(sorted(depths.items())), "distinct_paths": len(signatures),
    }


def check(tasks, policies):
    assert isinstance(tasks, list) and isinstance(policies, list)
    assert len(tasks) == len(policies) == 96
    all_words = list(product(ACTIONS, repeat=CAP))
    tracks = defaultdict(list)
    for world in range(1024):
        tracks[adjacent(world)].append(world)
    rows = []
    for index, (scenario, proposed) in enumerate(zip(tasks, policies)):
        worlds = given_worlds(scenario)
        assert type(proposed) is dict and set(proposed) == {"tree", "fixed", "decoder"}
        tree, word, decoder = proposed["tree"], proposed["fixed"], proposed["decoder"]
        neighbours = tuple(w for w in tracks[adjacent(worlds[0])] if w not in worlds)
        assert len(neighbours) == 56 and sum(target(w) for w in neighbours) == 28
        exact = optimal_adaptive(worlds)
        fixed = all_fixed_recovery(all_words, worlds)
        row = {
            "task_index": index, "minimum_depth": exact,
            "recovering_fixed_words": len(fixed),
            "given_fixed_covers": None if word is None else fixed_policy_valid(word, decoder, worlds),
        }
        assert (tree is None) == (exact is None), (index, tree, exact)
        assert (word is None) == (not fixed), (index, word, len(fixed))
        if word is not None:
            assert row["given_fixed_covers"], (index, word, decoder)
            assert tuple(word) in fixed, (index, word)
            assert not fixed_word_covers(word, worlds, active=False)
        else:
            assert decoder is None
        if tree is None:
            pair_depths = {
                (a, b): optimal_adaptive((a, b))
                for a, b in combinations(worlds, 2)
                if target(a) != target(b)
            }
            row["obstructing_pairs"] = [pair for pair, depth in pair_depths.items() if depth is None]
            if not row["obstructing_pairs"]:
                row["pair_depths"] = dict(sorted(Counter(pair_depths.values()).items()))
                row["first_requests"] = []
                for i in ACTIONS:
                    left, right = split(worlds, BASIS, i)
                    after = [BASIS, cross(BASIS, i)]
                    branches = [
                        {
                            "reply": bit, "worlds": list(side),
                            "target_ones": sum(target(w) for w in side),
                            "minimum_remaining_depth": optimal_adaptive(side, initial=after[bit], cap=CAP - 1),
                        }
                        for bit, side in enumerate((left, right))
                    ]
                    assert any(branch["minimum_remaining_depth"] is None for branch in branches)
                    row["first_requests"].append({"port": i, "branches": branches})
        if tree is not None:
            assert valid_tree(tree), (index, tree)
            row["training"] = describe_tree(tree, worlds, True)
            row["held_out"] = describe_tree(tree, neighbours, True)
            row["passive_training"] = describe_tree(tree, worlds, False)
            row["passive_held_out"] = describe_tree(tree, neighbours, False)
            assert row["training"]["correct"] == 8, (index, row)
            assert row["passive_training"]["correct"] == 4
            assert row["passive_held_out"]["correct"] == 28
            assert row["passive_training"]["distinct_paths"] == row["passive_held_out"]["distinct_paths"] == 1
        rows.append(row)
    verified = [r for r in rows if "held_out" in r]
    totals = {
        label: {
            key: sum(row[label][key] for row in verified)
            for key in ("predictions", "correct", "predicted_one")
        }
        for label in ("training", "held_out", "passive_training", "passive_held_out")
    }
    fixed_tasks = sum(bool(r["recovering_fixed_words"]) for r in rows)
    held_out_union = {
        world
        for row in verified
        for world in tracks[adjacent(tasks[row["task_index"]][0])]
        if world not in tasks[row["task_index"]]
    }
    training_union = {world for row in verified for world in tasks[row["task_index"]]}
    return {
        "distinct_held_out_worlds": len(held_out_union),
        "held_out_worlds_also_in_other_scored_training_sets": len(held_out_union & training_union),
        "tasks": len(rows), "adaptive": len(verified), "fixed": fixed_tasks,
        "adaptive_only": len(verified) - fixed_tasks,
        "unrecovered": len(rows) - len(verified),
        "unrecovered_with_obstructing_pair": sum(bool(r.get("obstructing_pairs")) for r in rows),
        "unrecovered_despite_pairwise_separability": sum(r.get("obstructing_pairs") == [] for r in rows),
        "unrecovered_pair_count_histogram": dict(sorted(Counter(len(r["obstructing_pairs"]) for r in rows if "obstructing_pairs" in r).items())),
        "minimum_depth_histogram": dict(Counter(r["minimum_depth"] if r["minimum_depth"] is not None else "unrecovered" for r in rows)),
        "recovering_fixed_words_histogram": dict(sorted(Counter(r["recovering_fixed_words"] for r in rows).items())),
        "held_out_correct_histogram": dict(sorted(Counter(r["held_out"]["correct"] for r in verified).items())),
        "totals": totals,
        "rows": rows,
    }


def self_test():
    assert EDGES == (
        (0, 1), (0, 2), (0, 3), (0, 4), (1, 2),
        (1, 3), (1, 4), (2, 3), (2, 4), (3, 4),
    )
    # (0,1) and (2,3) are present; the two worlds differ precisely on (0,3).
    absent, present = 129, 133
    assert target(absent) == 0 and target(present) == 1
    assert adjacent(absent) == adjacent(present) == (1, 0, 1, 0)
    blind = [0, 0, [2, 0, [1, 0, 1]]]
    assert valid_tree(blind)
    for bit, world in enumerate((absent, present)):
        assert receive(blind, Boundary(world).request) == (bit, ((0, 1), (2, 1), (1, bit)))
        assert receive(blind, Boundary(world, active=False).request) == (0, ((0, 1), (2, 1), (1, 0)))
    assert fixed_word_covers([0, 2, 1, 0, 0], (absent, present))
    assert not fixed_word_covers([0, 2, 1, 0, 0], (absent, present), active=False)
    assert optimal_adaptive((absent, present)) == 3
    assert optimal_adaptive((0, 4)) is None
    assert not valid_tree([4, 0, 1])
    assert not valid_tree([0, None, 1])


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--self-test", action="store_true")
    parser.add_argument("--directory", type=Path, default=Path(__file__).parent)
    args = parser.parse_args()
    self_test()
    if args.self_test:
        print("hand-built receiver controls passed")
        return
    report = check(
        json.loads((args.directory / "tasks.json").read_text()),
        json.loads((args.directory / "policies.json").read_text()),
    )
    print(json.dumps(report, ensure_ascii=True, separators=(",", ":")))


if __name__ == "__main__":
    main()
