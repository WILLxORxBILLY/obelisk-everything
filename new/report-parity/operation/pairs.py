"""Synchronized positive products in the six-site presentation of K5.

Each call uses two fixed assignments to the same named positions. A single
syntax tree must succeed on both sides. There is no silent branch, extra
observation, or requirement on the order in which trees are attempted.
Run python3 -IB pairs.py from this directory.
"""
from collections import Counter
from functools import reduce
from itertools import combinations, combinations_with_replacement, permutations, product
from operator import xor

EDGES = tuple(1 << i | 1 << j for i, j in combinations(range(6), 2))
CONTACTS = {(x, y) for x in EDGES for y in EDGES if (x & y).bit_count() == 1}
assert len(CONTACTS) == 120


def roster(names):
    return tuple((1 << int(i)) | (1 << int(j)) for i, j in names.split())


def text(edges):
    return " ".join("".join(str(i) for i in range(6) if e >> i & 1) for e in edges)


def connected(seq):
    seen = {seq[0]}
    while True:
        new = seen | {v for v in seq if any((v, x) in CONTACTS for x in seen)}
        if seen == new:
            return len(set(seq)) == len(seen)
        seen = new


def differences(left, right):
    return [(i, j) for i, j in combinations(range(len(left)), 2)
            if ((left[i], left[j]) in CONTACTS) != ((right[i], right[j]) in CONTACTS)]


def closure(left, right):
    # Append each new pair of literal edge values once. Test every unordered
    # pair of reached states exactly once, as its later member is processed.
    queue = list(dict.fromkeys(zip(left, right, strict=True)))
    states = set(queue)
    for i, (u, v) in enumerate(queue):
        for a, b in queue[:i]:
            if (u, a) in CONTACTS and (v, b) in CONTACTS:
                s = u ^ a, v ^ b
                if s not in states:
                    states.add(s)
                    queue.append(s)
    return states


def coverage(states):
    left, right = set(), set()
    for (u, v), (a, b) in combinations(states, 2):
        if (u, a) in CONTACTS and (v, b) in CONTACTS:
            left.update(((u, a), (a, u)))
            right.update(((v, b), (b, v)))
    return (len(states), len({u for u, v in states}), len({v for u, v in states}),
            len(left), len(right))


def example(label, left, right, expected, additions=(), distinct=True):
    x, y = roster(left), roster(right)
    assert connected(x) and connected(y)
    assert reduce(xor, x) == 63 and reduce(xor, y) == 0
    if additions:
        x += roster(additions[0])
        y += roster(additions[1])
    if distinct:
        assert len(set(x)) == len(x) and len(set(y)) == len(y)
    states = closure(x, y)
    c = coverage(states)
    diff = differences(x, y)
    changed = [i for i in range(len(x)) if x[i] != y[i]]
    assert (len(diff), *c) == expected, (label, len(diff), c)
    print(label)
    print("  L", left, "+ " + additions[0] if additions else "(whole relation)")
    print("  R", right, "+ " + additions[1] if additions else "(whole relation)")
    print("  changed roles", changed, "changed contacts", len(diff), diff)
    print("  states, meanings L R, ordered contacts L R", *c)
    if len(states) == 225:
        assert states == set(product(EDGES, repeat=2))
        same = total = 0
        for u, v in states:
            partners = {(a, b) for a, b in states if (u, a) in CONTACTS and (v, b) in CONTACTS}
            same_here = {a for a, b in partners if a == b}
            assert len(partners) == 64
            assert same_here == {z for z in EDGES if (u, z) in CONTACTS and (v, z) in CONTACTS}
            same += len(same_here)
            total += len(partners)
        assert total == 14400 and same == 960
        print("  simultaneous ordered contact pairs", total, "with identical partner", same)


def representatives(n, bit):
    """All connected relations up to site and role permutations, repeats allowed."""
    rels = {tuple(sorted(r)) for r in combinations_with_replacement(EDGES, n)
            if reduce(xor, r) == 63*bit and connected(r)}
    maps = [{e: sum(1 << p[i] for i in range(6) if e >> i & 1) for e in EDGES}
            for p in permutations(range(6))]
    while rels:
        r = min(rels)
        yield r
        for g in maps:
            rels.discard(tuple(sorted(g[e] for e in r)))


def short():
    # Fix one ordering on the left, retain *all* alignments on the right.
    for n in (5, 6):
        left = list(representatives(n, 1))
        right = list(representatives(n, 0))
        print("Length", n, "representative counts L R", len(left), len(right))
        possible = Counter()
        for x, y in product(left, right):
            for r in set(permutations(y)):
                possible[coverage(closure(x, r))] += 1
        both = [v for v in possible if v[1:3] == (15, 15)]
        print("  alignments tested", sum(possible.values()), "best common projection sizes",
              max(min(v[1:3]) for v in possible), max(min(v[3:]) for v in possible))
        print("  entire meaning projections", sorted(both))
        assert not any(v[3:] == (120, 120) for v in possible)
        if n == 5:
            assert not both
        else:
            assert max(min(v[3:]) for v in both) == 72


def augment():
    # The complete-five versus five-cycle example in access/native/FIVE.md.
    x, y = roster("01 02 03 04 05"), roster("01 12 23 34 04")
    one = Counter(coverage(closure(x+(a,), y+(b,))) for a, b in product(EDGES, repeat=2))
    assert sum(one.values()) == 225
    both = [v for v in one if v[1:3] == (15, 15)]
    print("Complete vs cycle, one extra role, all 225 choices, entire projections", sorted(both))
    assert both == [(15, 15, 15, 60, 60)]
    # Right edge at site 5 is necessary to cover its missing site. Exchange
    # the two new roles to put such an edge first, allowing repeated roles.
    checked = 0
    for b in EDGES:
        if not b & 32:
            continue
        for a, c, d in product(EDGES, repeat=3):
            roll = closure(x+(a, c), y+(b, d))
            checked += 1
            if len({u for u, v in roll}) == len({v for u, v in roll}) == 15:
                assert coverage(roll)[3:] != (120, 120)
    print("Complete vs cycle, two extra roles, assignments tested", checked,
          "none cover both contact projections")


if __name__ == "__main__":
    star = "01 02 03 04 05"
    cycle = "01 12 23 34 04"
    example("Complete vs cycle", star, cycle, (5, 10, 10, 10, 30, 30))
    example("Complete vs relabelled cycle, one common new role",
            star, "04 24 25 15 01", (9, 15, 15, 15, 60, 60), ("13", "13"))
    example("Complete vs cycle, three common new roles, repeats",
            star, cycle, (13, 56, 15, 15, 120, 120), ("02 03 05", "02 03 05"), False)
    example("Complete vs cycle, three new roles, distinct",
            star, cycle, (19, 58, 15, 15, 120, 120), ("14 45 34", "24 15 05"))
    five = "01 02 03 14 15", "01 02 23 35 15"
    example("Five", *five, (3, 10, 10, 10, 36, 36))
    example("Five plus one common new role", *five, (3, 15, 15, 15, 72, 72), ("34", "34"))
    six = "01 12 02 03 14 25", "01 24 35 03 14 25"
    example("Six", *six, (3, 15, 15, 15, 72, 72))
    example("Six plus one common new role", *six, (3, 29, 15, 15, 120, 120), ("05", "05"))
    example("Seven", "01 12 23 03 02 14 35", "24 12 23 05 02 14 35",
            (3, 29, 15, 15, 120, 120))
    example("Ten", "03 04 05 12 13 14 23 25 34 35", "03 02 05 12 24 14 23 35 04 34",
            (11, 225, 15, 15, 120, 120))
    example("Eleven, repeats", "03 05 12 13 14 23 25 34 35 05 45",
            "03 05 12 24 14 23 35 04 34 23 03", (11, 225, 15, 15, 120, 120),
            distinct=False)
    distinct11 = "03 04 12 13 14 23 25 34 35 01 15", "03 23 01 04 14 05 25 34 45 13 15"
    example("Eleven, distinct", *distinct11, (11, 225, 15, 15, 120, 120))
    short()
    augment()
    print("PASS")
