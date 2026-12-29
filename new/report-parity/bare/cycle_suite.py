"""Four ground tests with cyclic return promised. Run python3 -IB cycle_suite.py."""
from itertools import product

LABELS = "xXyYzZ"
NAMED = dict(x="x", y="y", z="[x,y]", Z="[y,x]", X="[[x,y],y]", Y="[x,[x,y]]")
FIXED = ("xyz", "yxZ", "zyX", "xzY")
FREE = ("yZX", "ZxY", "zXY", "ZYX")
POWERS = ("xy", "yx", "yz", "xZ")


def meaning(a):
    return "xyz".index(a.lower())


def signed(a, b):
    i, j = meaning(a), meaning(b)
    assert i != j
    e = a.isupper() ^ b.isupper() ^ (i == (j + 1) % 3)
    return LABELS[2 * (3 - i - j) + e]


def triangles():
    rows = {}
    for s in FIXED + FREE:
        for rotation in range(3):
            a, b, c = s[rotation:] + s[:rotation]
            assert (a, b) not in rows and signed(a, b) == c
            rows[a, b] = 1 << FREE.index(s) if s in FREE else 0
    assert len(rows) == 24
    return rows


BITS = triangles()


def fire(u, v, h):
    a, p = u
    b, q = v
    return signed(a, b), p ^ q ^ bool(BITS[a, b] & h)


def reach(h):
    reached = {("x", 0), ("y", 0)}
    while True:
        new = {fire(a, b, h) for a, b in product(reached, repeat=2)
               if meaning(a[0]) != meaning(b[0])} - reached
        if not new:
            return reached
        reached.update(new)


def check(h):
    states = reach(h)
    assert len(states) == (6 if h == 0 else 12)
    assert all((a, 0) in states for a in LABELS)
    bad_r = bad_l = 0
    for a, b in product(states, repeat=2):
        if meaning(a[0]) == meaning(b[0]):
            continue
        u = fire(a, b, h)
        assert fire(b, u, h) == a and fire(u, a, h) == b and u != fire(b, a, h)
        for c in states:
            def right(s):
                return s if meaning(s[0]) == meaning(c[0]) else fire(s, c, h)

            def left(s):
                return s if meaning(s[0]) == meaning(c[0]) else fire(c, s, h)

            bad_r += right(u) != fire(right(a), right(b), h)
            bad_l += left(u) != fire(left(a), left(b), h)
    assert (bad_r == 0) == (bad_l == 0) == (h == 0)

    mismatches = [fire((a, 0), (b, 0), h) != (c, 0) for a, b, c in FREE]
    assert mismatches == [bool(h & (1 << k)) for k in range(4)]
    powers = []
    for a, b in POWERS:
        t = a, 0
        for _ in range(4):
            t = fire(t, (b, 0), h)
        powers.append(t != (a, 0))
    assert powers[:3] == mismatches[:3]
    assert powers[3] == mismatches[0] ^ mismatches[1] ^ mismatches[3]
    bits = lambda v: "".join(str(int(b)) for b in v)
    print(bits(mismatches), bits(powers), len(states), bad_r, bad_l)
    return bits(powers)


def size(s):
    return s.count("[")


def depth(s):
    d = peak = 0
    for ch in s:
        d += (ch == "[") - (ch == "]")
        peak = max(d, peak)
    return peak


def costs():
    # Check the two leaves and four defining rows, then shortest labels.
    assert (NAMED["x"], NAMED["y"]) == ("x", "y")
    for a, b, c in FIXED:
        assert f"[{NAMED[a]},{NAMED[b]}]" == NAMED[c]
    for a, b in BITS:
        tree = f"[{NAMED[a]},{NAMED[b]}]"
        target = NAMED[signed(a, b)]
        assert size(target) <= size(tree) and depth(target) <= depth(tree)

    costs = []
    for a, b, c in FREE:
        lhs, rhs = f"[{NAMED[a]},{NAMED[b]}]", NAMED[c]
        weights = sorted(size(NAMED[t]) for t in (a, b, c))
        heights = sorted(depth(NAMED[t]) for t in (a, b, c))
        assert size(lhs) == 1 + sum(weights[:2])
        assert depth(lhs) == 1 + heights[1]
        costs.append(size(lhs) + size(rhs))
        print(lhs, "=", rhs, "firings", size(lhs), size(rhs), "depths", depth(lhs), depth(rhs))
    assert costs == [4, 4, 6, 6]
    print("total firings", sum(costs))


if __name__ == "__main__":
    costs()
    print("short failures | fourth-power failures | reached | R failures | L failures")
    outcomes = {check(h) for h in range(16)}
    assert len(outcomes) == 16
