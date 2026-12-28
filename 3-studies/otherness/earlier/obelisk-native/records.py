"""Solve overlapping Obelisk endpoint records. All depths are exact rationals.
Input is a list of [a, b, x, y, z] with string names and rational strings.
The radial multiset is a,a,b and the vertical multiset is a,b,b.
"""
import json
import sys
from fractions import Fraction as Q
from collections import defaultdict
from solver.fold import solve


def pair_to_point(pair):
    return {"r": str(pair[1]), "h": str(1 - pair[0])}


def corners(a, b):
    return ((a, a), (b, b), (a, b))


def matches(a, b, triple, exterior=True):
    return (sorted(x for x, y in triple) == [a, a, b]
            and sorted(y for x, y in triple) == [a, b, b]
            and all(0 < x <= 1 and 0 < y <= 1 and (not exterior or x <= y)
                    for x, y in triple))


def reconstruct(records):
    """Exact count, a witness and all forced cell equalities. No SAT oracle."""
    if not records:
        raise ValueError("Supply at least one record.")
    domain = {}
    groups = defaultdict(list)
    for aa, bb, *row in records:
        if isinstance(aa, float) or isinstance(bb, float):
            raise ValueError("Use fractions or decimal strings for the depths.")
        a, b = Q(aa), Q(bb)
        if not (0 < a < b <= 1 and len(row) == 3 and
                all(isinstance(i, str) and i for i in row)):
            raise ValueError("Each row needs 0 < a < b <= 1 and three names.")
        group = (a, b)
        groups[group].append(row)
        for name in row:
            domain.setdefault(name, set(corners(a, b))).intersection_update(corners(a, b))
    if any(not d for d in domain.values()):
        return {"count": 0}
    count, peak = 1, 0
    solution, signatures = {}, defaultdict(set)
    for (a, b), rows in groups.items():
        # Every name occurring across different seeds has a forced location.
        # Use a fresh triangle as a reference frame. Divide out all six
        # permutations, even if the frame is disconnected from the data.
        offsets = corners(a, b)
        names = sorted({x for row in rows for x in row})
        free = [x for x in names if len(domain[x]) > 1]
        idx = {x: i + 3 for i, x in enumerate(free)}
        for name in names:
            if name not in idx:
                idx[name] = offsets.index(next(iter(domain[name])))
        triples = [(0, 1, 2)] + [tuple(idx[x] for x in row) for row in rows]
        if any(len(set(row)) != 3 for row in triples):
            return {"count": 0}
        answer = solve(3 + len(free), triples)
        if not answer.count:
            return {"count": 0}
        assert answer.count % 6 == 0
        count *= answer.count // 6
        peak = max(peak, answer.max_states)
        sample = answer.colors(answer.samples[0])
        inverse = dict(zip(sample[:3], offsets))
        label = {j: min(g) for g in answer.classes() for j in g}
        for name, i in idx.items():
            pair = inverse[sample[i]]
            assert pair in domain[name]
            if name in solution:
                assert solution[name] == pair
            solution[name] = pair
            # An anchor in a class means that the cell itself is constant.
            # Otherwise, different seed groups may vary independently.
            key = ("fixed", offsets[label[i]]) if label[i] < 3 else ("free", a, b, label[i])
            signatures[key].add(name)
        assert all(matches(a, b, [solution[v] for v in row]) for row in rows)
    blocks = sorted(sorted(s) for s in signatures.values())
    assert sum(map(len, blocks)) == len(domain)
    return {"count": count, "forced_classes": blocks,
            "witness_r_h": {x: pair_to_point(p) for x, p in sorted(solution.items())},
            "seeds": len(groups), "peak_signatures": peak}


if __name__ == "__main__":
    print(json.dumps(reconstruct(json.load(sys.stdin)), indent=2))
