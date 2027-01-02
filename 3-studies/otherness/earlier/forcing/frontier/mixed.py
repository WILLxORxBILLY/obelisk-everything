"""Exact certificates for two tests on equivariant additive maps.

Use generators.py's family T = pI + S(e,f,d) on signed records. The
integer p is invisible to the generated subgroup. Each query takes two
words. A letter occurrence costs one, with no sharing between queries.

The Six-Letter Theorem. For nonscalar T, the infinite-index answer on
(as, ABst) forces T = pI + fH with f nonzero. This selects the rational
direction and hence all zero tests. If scalar maps are admitted, the same
answer allows f=0. An active answer on (a,s) suffices to rule out that
case. Here uppercase means reversal.

The Eight-Letter Theorem. Allow the joint observation of whether the
generated subgroup has infinite index, index one, or other finite index.
The six-letter query above and the index-one answer on (a,s) force
T = pI ± H, with no nonscalar premise required.

Both bounds are sharp even along the target branch of an adaptive test.
They apply to the specified observations, not tests of an exact index or
the cost of a program with shared subexpressions.
"""

from collections import Counter
from math import comb

from generators import S, bag, coefficients, literal, pairs


TARGET = (-1, 1, 0)
# The first rival has nonzero d and is not a scalar shift of any fH.
DIRECTION_RIVAL = (-2, 2, 1)
# These witnesses differ from pI ± H. Their exclusion costs add to eight.
RIVALS = ((-1, 1, -2), (-1, 1, 2), (-2, 2, 0))
WEIGHTS = (3, 3, 2)


def joint(det):
    """0 means infinite index, 1 means full generation, 2 means neither."""
    return min(abs(det), 2)


def sufficient():
    x, y = bag("as"), bag("ABst")
    a, s = bag("a"), bag("s")
    assert y == S(x, *TARGET)
    assert sum(abs(n) for v in (x, y) for n in v) == 6
    assert sum(abs(n) for v in (a, s) for n in v) == 2

    # The determinant is homogeneous quadratic in e,f,d since precisely
    # two columns depend on these parameters. Coefficient order is
    # e², f², d², ef, ed, fd. Thus these identities cover all integers.
    assert coefficients(x, y) == (2, 2, 1, 4, 0, 0)
    assert coefficients(a, s) == (0, 0, 0, -1, 0, 0)
    # 2(e+f)² + d² = 0 iff e=-f and d=0. Substitution in -ef gives f².
    # A nonscalar map then has f≠0. Index one instead gives f=±1.
    assert literal(x, y, 0, 0, 0) == literal(a, s, 0, 0, 0) == 0
    for f in (-1, 1):
        assert literal(x, y, -f, f, 0) == 0
        assert literal(a, s, -f, f, 0) == 1
    assert literal(x, y, *DIRECTION_RIVAL) == 1
    assert [literal(x, y, *r) for r in RIVALS] == [4, 4, 0]
    assert [literal(a, s, *r) for r in RIVALS] == [1, 1, 4]
    print("as × ABst gives 2(e+f)²+d².   a × s gives −ef.")


def vector_count(n):
    """Choose occupied slots, relative signs and positive multiplicities."""
    return sum(comb(4, k) * 2**(k-1) * comb(n-1, k-1)
               for k in range(1, min(n, 4) + 1))


def pair_count(n):
    total = 0
    for i in range(1, n//2 + 1):
        a, b = vector_count(i), vector_count(n-i)
        total += a*b if 2*i < n else a*(a+1)//2
    return total


def signed_det(z, v, triple):
    """Check the orientation against an independent polynomial expansion."""
    e, f, d = triple
    assert e == -f and f != 0
    a, b, s, t = z
    x, y, h, j = v
    u, q = a*y-b*x, s*j-t*h
    beta = (a-b)*h - (a+b)*j - s*(x-y) + t*(x+y)
    value = literal(z, v, *triple)
    assert value == (2*f*f*(u+q)**2 + f*f*beta**2
                     + f*d*beta*(u-q) - d*d*u*q)
    return value


def necessary():
    # Cancel signed pairs first. An empty net word always yields zero.
    # Negating either nonempty word or exchanging the two words preserves
    # the determinant by paired column operations. Count canonical pairs
    # independently to check completeness of this finite enumeration.
    seen, counts, cheapest = set(), Counter(), {}
    for cost, z, v in pairs(7):
        nz, nv = sum(map(abs, z)), sum(map(abs, v))
        assert 1 <= nz <= nv and nz + nv == cost <= 7
        assert nz != nv or z <= v
        assert all(next(n for n in word if n) > 0 for word in (z, v))
        assert (z, v) not in seen
        seen.add((z, v))
        counts[cost] += 1
        target = signed_det(z, v, TARGET)
        assert target >= 0
        if cost <= 5:
            rival = signed_det(z, v, DIRECTION_RIVAL)
            assert (target == 0) == (rival == 0)

        # Grant both answers for the price of one query. A query must
        # pay at least the combined weights of the rivals it eliminates.
        mask = sum(1 << i for i, r in enumerate(RIVALS)
                   if joint(target) != joint(signed_det(z, v, r)))
        lower = sum(w for i, w in enumerate(WEIGHTS) if mask & (1 << i))
        assert lower <= cost
        if mask:
            cheapest[mask] = min(cost, cheapest.get(mask, cost))
    assert counts == {n: pair_count(n) for n in range(2, 8)}
    assert cheapest == {1: 3, 2: 3, 3: 6, 4: 2, 5: 5, 6: 5}
    assert sum(WEIGHTS) == 8
    # A successful branch must exclude every rival at least once.
    small = sum(counts[n] for n in range(2, 6))
    print(f"Silence alone through five letters: {small} pairs, no separation.")
    print(f"Joint answers through seven letters: {len(seen)} pairs.")
    print(f"Cheapest nonempty masks: {dict(sorted(cheapest.items()))}")
    print("Sharp costs: 6 for nonscalar direction, 8 for integral closure.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O so all checks are active.")
    sufficient()
    necessary()
