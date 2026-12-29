"""Construct and check one exactly balanced epoch, then audit finite shell replays.

A joint value is (left mask, right mask). An ordered type is (first value,
second value). This checks a witness to existence. Neither run gains a rule.
"""
from collections import Counter
from itertools import product
from math import isqrt
from pathlib import Path
from runpy import run_path

rank = run_path(str(Path(__file__).resolve().with_name("rank.py")))
c = rank["c"]
hit, start = c["hit"], c["START"]
values = list(product(c["ALL"], repeat=2))
types = [p for p in values if hit(*p)]  # One world's ordered positive pairs.


def fuse(x, y):
    return (x[0] ^ y[0], x[1] ^ y[1])


def transpose(x, y):
    return ((x[0], y[0]), (x[1], y[1]))


def recipe215():
    """Preserve all 44 acts, then take the remaining targets in derive() order."""
    seq, bank, _ = rank["prefix"]()
    out = [(bank[i], bank[j]) for i, j in seq]
    assert len(out) == 44 and len(set(bank)) == 54
    assert start + [fuse(*p) for p in out] == bank
    counts = list(map(Counter, zip(*(transpose(*p) for p in out))))
    assert all(max(t.values()) == 3 and len(t) < 120 for t in counts)
    seen = set(bank)
    for x, y in c["derive"]():
        z = fuse(x, y)
        if z in seen:
            continue
        assert x in seen and y in seen
        # Prefer the original operands. If needed, reverse or substitute
        # another available decomposition to keep both marginal counts ≤ 3.
        for a, b in [(x, y), (y, x)] + [(a, fuse(a, z)) for a in bank]:
            left, right = transpose(a, b)
            if (b in seen and hit(*left) and hit(*right) and
                    counts[0][left] < 3 and counts[1][right] < 3):
                out.append((a, b))
                counts[0][left] += 1
                counts[1][right] += 1
                bank.append(z)
                seen.add(z)
                break
        else:
            raise AssertionError(("missing decomposition", z))
    assert len(out) == len(set(out)) == 215 and seen == set(values)
    return out


def epoch():
    """Complete degree three in K(120,120), then split its complement into matchings."""
    used = [transpose(*p) for p in recipe215()]
    left, right = map(Counter, zip(*used))
    for i in sorted(types, key=left.__getitem__):
        for j in sorted(types, key=right.__getitem__):
            if left[i] < 3 and right[j] < 3 and (i, j) not in used:
                used.append((i, j))
                left[i] += 1
                right[j] += 1
    assert left == right == Counter({t: 3 for t in types})
    assert len(set(used)) == len(used) == 360
    todo = {i: list(types) for i in types}
    for i, j in used:
        todo[i].remove(j)

    def augment(i, visited):
        for j in todo[i]:
            if j not in match:
                match[j] = i
                return True
        for j in todo[i]:
            if j not in visited:
                visited.add(j)
                if augment(match[j], visited):
                    match[j] = i
                    return True
        return False

    for _ in range(117):
        match = {}
        for i in types:
            if not augment(i, set()):
                raise AssertionError("incomplete matching")
        assert set(match) == set(match.values()) == set(types)
        for j, i in match.items():
            used.append((i, j))
            todo[i].remove(j)
    assert len(used) == 14400 and set(used) == set(product(types, repeat=2))
    return [transpose(*p) for p in used]


def shell(k):
    """The zero-based k-th operand-rank pair, alternating each pair and its reverse."""
    h = isqrt(k)
    t = k - h*h
    return (h, t//2) if t % 2 else (t//2, h)


def report(n, bank):
    """Count ordered, currently enabled contacts and those revealing immediately."""
    size = {a: len(bank[a]) for a in values}
    totals = Counter()
    possible = []
    for a, m in size.items():
        row = Counter()
        for b, k in size.items():
            row[hit(a[0], b[0]), hit(a[1], b[1])] += k
        possible.append((row[1, 0], row[0, 1]))
        for p, count in row.items():
            totals[p] += m * count
    assert sum(size.values()) == 10 + n and sum(totals.values()) == (10+n)**2
    both = totals[1, 1] - n  # Every previous product consumes one shared ordered pair.
    l, r = totals[1, 0], totals[0, 1]
    minima = tuple(map(min, zip(*possible)))
    if n >= 44:
        assert min(minima) >= 7
    if n % 14400 == 0:
        q = 64 * (n//14400)
        assert all(size[a] == q + int(a in start) for a in values)
        assert l == 225*56*q*q + 20*56*q + 10
        assert r == l + 2 and both == 225*64*q*q + 20*64*q + 40 - n
    print(f"{n:6} {both:12} {l:12} {r:12} {both+l:12} {both+r:12} {minima[0]:4} {minima[1]:4}")


def replay(rounds=9):
    block = epoch()
    all_pairs = {(x, y) for x in values for y in values
                 if hit(x[0], y[0]) and hit(x[1], y[1])}
    assert len(all_pairs) == len(block) == 14400 and set(block) == all_pairs
    assert Counter(fuse(*p) for p in block) == Counter({x: 64 for x in values})
    assert Counter(x for x, _ in block) == Counter(y for _, y in block) == Counter({x: 64 for x in values})
    seq = rank["prefix"]()[0]
    bank = {a: [] for a in values}
    for i, x in enumerate(start):
        bank[x].append(i)
    spent, use, hist = set(), Counter(), {}
    print("44-act prefix, 215 distinct new values, 360-act degree-three completion, 117 matchings")
    print("14400 distinct ordered joint types, each value 64 times in each slot and as output")
    print("Ordered counts after n acts. Minima over all 225 joint values, including future actors.")
    print("     n       shared       L-only       R-only      L-ready      R-ready minL minR")
    tail = [transpose(types[i], types[(i+j)%120]) for j in range(120) for i in range(120)]
    assert len(tail)==14400 and set(tail)==all_pairs
    for k in range(rounds):
        i, j = shell(k)
        marginal = [Counter(), Counter()]
        for offset, (x, y) in enumerate(tail if k else block, 1):
            n = k * len(block) + offset
            # Each key is the exact ordered pair of individual birth indices.
            a, b = bank[x][i], bank[y][j]
            assert (a, b) not in spent
            spent.add((a, b))
            if n <= len(seq):
                assert (a, b) == seq[n-1]
            z = fuse(x, y)
            if n <= 215:
                assert not bank[z]
            bank[z].append(9+n)
            for d, t in enumerate(transpose(x, y)):
                marginal[d][t] += 1
                if not k and offset <= 360:
                    assert marginal[d][t] <= 3
                else:
                    # At each boundary both sides have exactly the same count.
                    assert marginal[d][t] == (offset + 119)//120
            # Only these two actors change. Each has 64 partner values in each order.
            for actor, role, partner in ((a, 0, y), (b, 1, x)):
                key = actor, role, partner
                old = use[key]
                use[key] += 1
                if actor not in hist:
                    hist[actor] = {0: 128}
                h = hist[actor]
                h[old] -= 1
                if h[old] == 0:
                    del h[old]
                h[old+1] = h.get(old+1, 0) + 1
                assert max(h)-min(h) <= 1
            if n in (44, 215, 360, 14400, 57600, 129600):
                report(n, bank)
        assert all(t == Counter({p: 120 for p in types}) for t in marginal)
        if isqrt(k+1)**2 == k+1:
            h = isqrt(k+1)
            assert len(hist) == 225*h
            assert all(t == {h: 128} for t in hist.values())
    print(f"{len(spent)} fresh ordered products. Joint type spread ≤1, projected spread ≤3.")
    print("Per individual, spread across all 128 ordered partner classes ≤1 at every checked prefix.")
    print("PASS")


if __name__ == "__main__":
    replay()
