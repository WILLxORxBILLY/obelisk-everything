"""Exact checks in dimensions 2 through 10. Python 3.10+, no packages."""
from collections import Counter
from fractions import Fraction as F
from math import prod


def count(w, sign):
    return w**2 * (w - sign) * (w - 2 * sign) // 48


def charge(x, k):
    return sum(bool((x >> (2 * i)) & 3) for i in range(k)) % 2


def classes(plane):
    """Class relative to the first coordinate plane, whose points are 1,2,3."""
    s = sum(x < 4 for x in plane)
    r = sum(x % 4 == 0 for x in plane)
    return {(3, 0): 0, (0, 3): 1, (0, 1): 2, (1, 0): 3, (0, 0): 4}[s, r]


def expected_spectrum(w, sign, size, degree):
    n = w * (w - sign) // 2
    t = w * (w + 4 * sign) // 32  # planes through a point in the complement
    m = F(n * (w - 2 * sign), 3 * w)
    b = w**2 // 64
    plus = (size - n - F(4 * degree + t * (n - sign * w // 2), 4 * b)) / 3
    result = Counter()
    for value, mult in [(degree, 1), (-sign * w * t // 4, m),
                        (sign * w * t // 8, n - 1 - m),
                        (2 * b, plus), (-b, size - n - plus)]:
        assert int(mult) == mult and mult > 0
        result[value] += int(mult)
    return result


def shifted(matrix, v, root=0):
    return [sum(a * b for a, b in zip(row, v)) - root * y
            for row, y in zip(matrix, v)]


def support_audit(k):
    """Exhaust every family of initial odd supports, with all singles."""
    odd = [x for x in range(1, 2**k) if x.bit_count() % 2]
    singles = [1 << i for i in range(k)]
    extra = sorted(set(odd) - set(singles))
    products = {(a, b): [(a ^ b) | c for c in odd if c & (a & b) == c]
                for a in odd for b in odd}
    for mask in range(2**len(extra)):
        seeds = singles + [x for i, x in enumerate(extra) if mask >> i & 1]
        components = singles.copy()
        for x in seeds:
            joined = x
            for y in components:
                if x & y:
                    joined |= y
            components = [y for y in components if not y & x] + [joined]
        reached = set(seeds)
        while True:
            new = {c for a in reached for b in reached for c in products[a, b]}
            if new <= reached:
                break
            reached.update(new)
        assert reached == {x for x in odd if any(x & y == x for y in components)}
    return 2**len(extra)


def turn_audit(q, points):
    """Send (1,2) to every ordered charged pair, with at most four turns."""
    count_pairs = 0
    for x in points:
        path = []
        if x != 1:
            if q[x ^ 1]:
                path = [x ^ 1]
            else:
                z = next(z for z in points if q[z ^ 1] and q[z ^ x])
                path = [z ^ 1, z ^ x]
        u = 2
        for a in path:
            u ^= a * q[u ^ a]
        for v in points:
            if not q[x ^ v]:
                continue
            second = [] if u == v else ([u ^ v] if q[u ^ v] else [x, u ^ x ^ v])
            assert len(path + second) <= 4
            p, r = 1, 2
            for a in path + second:
                assert q[a]
                p ^= a * q[p ^ a]
                r ^= a * q[r ^ a]
            assert (p, r) == (x, v)
            count_pairs += 1
    return count_pairs


def audit(k):
    w, sign = 2**k, (-1)**k
    q = [charge(x, k) for x in range(w**2)]
    points = [x for x, bit in enumerate(q) if bit]
    planes = [(a, b, a ^ b) for a in points for b in points
              if a < b < (a ^ b) and q[a ^ b]]
    size = len(planes)
    degree = count(w // 2, -sign)
    assert size == count(w, sign) and len(points) == w * (w - sign) // 2
    assert planes[0] == (1, 2, 3)

    # One bit per plane. A point is orthogonal to a plane iff no point
    # of that plane pairs positively with it. For q(x)=q(y)=1, B(x,y)=q(x+y).
    rows = [0] * w**2
    masks = [0] * (5 if k >= 3 else k)
    types = []
    for i, plane in enumerate(planes):
        types.append(classes(plane))
        masks[types[-1]] |= 1 << i
        for a in plane:
            rows[a] |= 1 << i
    assert {rows[a].bit_count() for a in points} == {w * (w - 2 * sign) // 8}
    all_bits = (1 << size) - 1
    perp = {}
    for a in points:
        bad = 0
        for b in points:
            if q[a ^ b]:
                bad |= rows[b]
        perp[a] = all_bits ^ bad

    # Check each class count at EVERY plane, without presuming that
    # the first plane's stabilizer is transitive on any class.
    matrix = [None] * len(masks)
    for t, (a, b, _) in zip(types, planes):
        adj = perp[a] & perp[b]
        assert adj.bit_count() == degree
        counts = [(adj & mask).bit_count() for mask in masks]
        if matrix[t] is None:
            matrix[t] = counts
        assert matrix[t] == counts
    print(f"k={k}  planes={size}  degree={degree}  class sizes="
          f"{[m.bit_count() for m in masks]}")
    families = support_audit(k)
    print(f"  joining-support families={families}")
    if k < 3:
        assert matrix == ([[0]] if k == 1 else [[0, 1], [1, 0]])
        print(f"  one frame; ambiguity={k-1}")
        return

    pairs = turn_audit(q, points)
    assert pairs == 6 * size
    print(f"  ordered pairs reached from (1,2) in at most 4 turns={pairs}")
    delta = [1, 0, 0, 0, 0]
    X = count(w // 4, sign)
    Y = count(w // 4, -sign)
    Z = 16 * count(w // 8, -sign)
    assert shifted(matrix, shifted(matrix, delta)) == [degree, X, Y, 4 * Y, Z]
    spec = expected_spectrum(w, sign, size, degree)
    # Test an annihilating polynomial on a single column. By transitivity
    # it vanishes on every column. Read off exact spectral multiplicities
    # using the diagonal of each Lagrange projector.
    def polynomial(roots):
        v = delta
        for root in roots:
            v = shifted(matrix, v, root)
        return v
    assert polynomial(spec) == [0] * 5
    for root, mult in spec.items():
        others = [x for x in spec if x != root]
        numer = size * polynomial(others)[0]
        assert numer == mult * prod(root - x for x in others)
    ambiguity = spec[-F(degree, k - 1)]
    rho = F(6, w + 2) if k % 2 == 0 else F(3, w - 2)
    assert min(spec) == -rho * degree
    print("  eigenvalue: multiplicity", dict(sorted(spec.items())))
    print(f"  ambiguity={ambiguity}  sharp squared bound={k*(1-(k-1)*rho)}")
    if k == 4:
        h = [27, -9, -1, 11, 3]
        assert shifted(matrix, h, -40) == [0] * 5
        for factor in [F(1, 36), -F(1, 108)]:
            law = [F(1, 4) + factor * x for x in h]
            assert all(0 <= x <= 1 for x in law)
            print("  endpoint values", " ".join(map(str, law)))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O so the assertions execute.")
    for dimension in range(1, 6):
        audit(dimension)
    print("All exact checks passed.")
