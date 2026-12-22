"""Recompute the 62 migration optima by enumerating recipient answer partitions."""

import ast
from collections import Counter, defaultdict
from itertools import combinations, product
import json
from math import prod
from pathlib import Path

HERE = Path(__file__).resolve().parent
PROOF = HERE.parent / "obl-reconciliation-20261220" / "proof"


def load(path):
    return json.loads(path.read_text())


def rank(values):
    labels = {}
    return tuple(labels.setdefault(value, len(labels)) for value in values)


def width(column):
    return len(set(column))


def largest_fiber(key, target):
    counts = Counter(k for k, _ in set(zip(key, target)))
    return max(counts.values())


def column(card, expr):
    fields = ast.parse(expr, mode="eval").body
    names = fields.elts if isinstance(fields, ast.List) else [fields]
    columns = [values for node in names for values in card["values"][node.id]]
    return rank(zip(*columns, strict=True))


def release_options(prior, answer, answer_by_joint, upper):
    # Two answers conflict exactly when some prior is attained with both.
    priors_by_answer = defaultdict(set)
    for r, q in zip(prior, answer, strict=True):
        priors_by_answer[q].add(r)
    size = len(priors_by_answer)
    if size > upper and all(
        priors_by_answer[a] & priors_by_answer[b]
        for a, b in combinations(range(size), 2)
    ):
        return set()
    labels = []

    def visit(colors):
        a = len(labels)
        if a == size:
            yield rank(labels[q] for q in answer_by_joint)
            return
        forbidden = {
            labels[b] for b in range(a)
            if priors_by_answer[a] & priors_by_answer[b]
        }
        for label in range(min(colors + 1, upper)):
            if label not in forbidden:
                labels.append(label)
                yield from visit(max(colors, label + 1))
                labels.pop()

    return set(visit(0))


def optimum(demands, joint, upper):
    count = width(joint)
    if any(width(r) == 1 and width(q) == count for r, q in demands):
        return count, 1
    representative = [joint.index(q) for q in range(count)]
    options = [
        release_options(prior, answer, [answer[r] for r in representative], upper)
        for prior, answer in demands
    ]
    reachable = {(0,) * count}
    for choices in sorted(options, key=len):
        reachable = {
            merged
            for partial, release in product(reachable, choices)
            if width(merged := rank(zip(partial, release))) <= upper
        }
    return min((width(z), max(Counter(z).values())) for z in reachable)


def main():
    cards = load(PROOF / "cards.json")
    privacy = load(PROOF / "privacy.json")["studies"]
    storage = load(PROOF / "storage.json")
    receipt = load(HERE / "migrate.json")
    prior_return = load(HERE.parent / "Grand150" / "return.json")
    totals = defaultdict(list)
    outcomes = Counter()
    joint_fiber_histogram = Counter({1: 1})
    for bank, (card, menu, old, claimed, returned) in enumerate(
        zip(cards, privacy, storage, receipt, prior_return, strict=True), 1
    ):
        assert bank == menu["study"] == old["study"] == claimed["i"] == returned["i"]
        demands = [(column(card, r), column(card, q)) for r, q in menu["demands"]]
        joint = rank(zip(*(q for _, q in demands), strict=True))
        w = tuple(old["store"])
        assert tuple(claimed["legacy"]) == w and width(joint) == returned["q"]
        first_min, later_min = optimum(demands, joint, claimed["stable"])
        first, later, aux = map(tuple, (claimed["first"], claimed["later"], claimed["aux"]))
        assert largest_fiber(first, joint) == later_min and width(first) == first_min
        assert largest_fiber(joint, first) == 1
        assert largest_fiber(tuple(zip(first, later)), joint) == 1
        assert largest_fiber(tuple(zip(w, aux)), joint) == 1
        assert width(later) == later_min and width(aux) == largest_fiber(w, joint)
        # Count distinct Q tuples per first code, then multiply independent banks.
        histogram = Counter(Counter(z for z, _ in set(zip(first, joint))).values())
        merged_histogram = Counter()
        for (old_size, old_count), (size, count) in product(
            joint_fiber_histogram.items(), histogram.items()
        ):
            merged_histogram[old_size * size] += old_count * count
        joint_fiber_histogram = merged_histogram
        new_releases = claimed["releases"]
        assert largest_fiber(tuple(zip(*new_releases)), first) == 1
        unsafe = []
        for j, ((r, q), new_release) in enumerate(zip(demands, new_releases, strict=True)):
            assert largest_fiber(first, new_release) == largest_fiber(q, new_release) == 1
            assert largest_fiber(tuple(zip(r, new_release)), q) == 1
            old_release, = (x["label"] for x in old["release"] if j in x["readers"])
            assert largest_fiber(w, old_release) == 1
            assert largest_fiber(tuple(zip(r, q)), old_release) == 1
            assert largest_fiber(tuple(zip(r, old_release)), q) == 1
            outcome = largest_fiber(old_release, q) == 1, largest_fiber(q, old_release) == 1
            assert list(outcome) == returned["demands"][j]
            outcomes[outcome] += 1
            if not outcome[1]:
                unsafe.append(j)
        assert claimed["unsafe"] == unsafe
        measured = dict(
            old=width(w), stable=first_min, full=width(joint),
            patch=largest_fiber(w, joint), future=later_min,
            pairs=len(set(zip(w, joint))),
        )
        for key, value in measured.items():
            assert claimed[key] == value
            totals[key].append(value)
    assert len(receipt) == 62
    print("Return outcomes", dict(sorted(outcomes.items())))
    for key, counts in totals.items():
        states = prod(counts)
        print(key, states, (states - 1).bit_length())
    assert sum(joint_fiber_histogram.values()) == prod(totals["stable"])
    assert sum(size * count for size, count in joint_fiber_histogram.items()) == prod(totals["full"])
    split_first = sum((size + 15) // 16 * count for size, count in joint_fiber_histogram.items())
    assert split_first <= 2**98 and prod(totals["full"]) > 2**101
    print("First symbols after splitting Q fibers at capacity 16", split_first)


if __name__ == "__main__":
    main()
