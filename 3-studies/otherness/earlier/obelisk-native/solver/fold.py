"""Exact three-color incidence fold. Python 3.9+, standard library only."""

from dataclasses import dataclass


def _reduce(pivots, v):
    """Return zero exactly for membership in the binary span."""
    while v:
        p = v.bit_length() - 1
        if p not in pivots:
            break
        v ^= pivots[p]
    return v


def _add(pivots, v):
    v = _reduce(pivots, v)
    if v:
        pivots[v.bit_length() - 1] = v
    return bool(v)


def _union(a, b):
    if len(a) < len(b):
        a, b = b, a
    out = a.copy()
    for v in b.values():
        _add(out, v)
    return out


def balanced(order):
    """A binary fold with the specified left-to-right order of labels."""
    order = tuple(order)
    if not order:
        raise ValueError("empty label order")
    if len(order) == 1:
        return order[0]
    mid = len(order) // 2
    return balanced(order[:mid]), balanced(order[mid:])


@dataclass
class _Node:
    basis: dict
    rows: int
    mask: int
    children: tuple = ()


def _build(tree, columns):
    if type(tree) is int:
        if not 0 <= tree < len(columns):
            raise ValueError("label outside the specified range")
        v = columns[tree]
        return _Node({v.bit_length() - 1: v}, v, 1 << tree)
    if not isinstance(tree, (list, tuple)) or len(tree) != 2:
        raise ValueError("expected one label or a pair of subtrees")
    a, b = (_build(t, columns) for t in tree)
    if a.mask & b.mask:
        raise ValueError("a label appears twice in the fold")
    return _Node(_union(a.basis, b.basis), a.rows | b.rows, a.mask | b.mask, (a, b))


class _Fiber:
    """An exact count and an affine basis made of actual partial colorings."""

    def __init__(self, first):
        self.count = 0
        self.first = first
        self.others = []
        self.pivots = {}

    def include(self, sample):
        if _add(self.pivots, sample ^ self.first):
            self.others.append(sample)

    def product(self, a, b):
        # Bits for the two child label sets are disjoint. Keep one base pair
        # and vary one child at a time. Never multiply the two sample lists.
        self.count += a.count * b.count
        self.include(a.first | b.first)
        for u in a.others:
            self.include(u | b.first)
        for v in b.others:
            self.include(a.first | v)


@dataclass
class Result:
    n: int
    rank: int
    width: int
    max_crossing: int
    max_states: int
    count: int
    samples: tuple
    span: tuple

    def colors(self, sample):
        """Decode an actual packed coloring to labels in {1,2,3}."""
        return tuple(((sample >> i) & 1) + 2 * ((sample >> (i + self.n)) & 1)
                     for i in range(self.n))

    def witness(self, i, j):
        """Return a separating coloring, or None if the labels must agree."""
        if not self.count:
            raise ValueError("no successful code")
        if not (0 <= i < self.n and 0 <= j < self.n):
            raise ValueError("unknown label")
        for s in self.samples:
            if ((s >> i) ^ (s >> j)) & (1 | (1 << self.n)):
                return self.colors(s)
        return None

    def classes(self):
        """Return the partition by equality across all successful codes."""
        if not self.count:
            raise ValueError("no successful code")
        signatures = [0] * self.n
        for j, v in enumerate(self.span):
            while v:
                low = v & -v
                signatures[low.bit_length() - 1] |= 1 << j
                v ^= low
        groups = {}
        for i, signature in enumerate(signatures):
            groups.setdefault(signature, []).append(i)
        return list(groups.values())


def solve(n, triples, tree=None):
    """Use binary column cuts of H. A tree is a label or a pair of trees."""
    if type(n) is not int or n < 3:
        raise ValueError("expected at least three labels")
    columns = [0] * n
    for e, row in enumerate(triples):
        if (len(row) != 3 or len(set(row)) != 3
                or any(type(i) is not int or not 0 <= i < n for i in row)):
            raise ValueError("each row must have three distinct valid labels")
        for i in row:
            columns[i] |= 1 << e
    if not all(columns):
        raise ValueError("each label must occur")
    root = _build(balanced(range(n)) if tree is None else tree, columns)
    if root.mask != (1 << n) - 1:
        raise ValueError("the fold does not cover all labels")
    rank = len(root.basis)
    width = max_crossing = max_states = 0

    def visit(node, outside, outer_rows):
        nonlocal width, max_crossing, max_states
        cross = node.rows & outer_rows
        width = max(width, len(node.basis) + len(outside) - rank)
        max_crossing = max(max_crossing, bin(cross).count("1"))
        table = {}
        if not node.children:
            # A nonzero color must return through the complementary columns.
            v, x = node.rows, node.mask
            if v == cross and not _reduce(outside, v):
                for key, sample in [((v, 0), x), ((0, v), x << n),
                                    ((v, v), x | (x << n))]:
                    f = table[key] = _Fiber(sample)
                    f.count = 1
        else:
            a, b = node.children
            left = visit(a, _union(outside, b.basis), outer_rows | b.rows)
            right = visit(b, _union(outside, a.basis), outer_rows | a.rows)
            for (u, v), first in left.items():
                for (s, t), second in right.items():
                    x, y = u ^ s, v ^ t
                    if (x | y) != cross:
                        continue
                    if _reduce(outside, x) or _reduce(outside, y):
                        continue
                    if (x, y) not in table:
                        table[x, y] = _Fiber(first.first | second.first)
                    table[x, y].product(first, second)
        max_states = max(max_states, len(table))
        return table

    answer = visit(root, {}, 0).get((0, 0))
    samples = (answer.first, *answer.others) if answer else ()
    span = {}
    for s in samples:
        _add(span, s & root.mask)
        _add(span, s >> n)
    return Result(n, rank, width, max_crossing, max_states, answer.count if answer else 0,
                  samples, tuple(span.values()))


if __name__ == "__main__":
    import json
    import sys

    data = json.load(sys.stdin)
    result = solve(data["n"], data["triples"], data.get("tree"))
    output = dict(count=result.count, binary_rank=result.rank, width=result.width,
                  max_crossing=result.max_crossing, max_states=result.max_states,
                  covering_span_rank=len(result.span))
    if result.count:
        output.update(classes=result.classes(), example=result.colors(result.samples[0]))
        if "pair" in data:
            output["separating_witness"] = result.witness(*data["pair"])
    print(json.dumps(output))
