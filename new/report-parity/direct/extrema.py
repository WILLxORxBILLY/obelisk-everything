"""Two direct equalities, with no carrying premise. Run python3 -IB extrema.py."""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import permutations, product
from math import comb

M = range(3)
PATTERNS = ("PP", "FP", "PF", "FF")
SIGMA = tuple(permutations(M))


def summary(counts):
    return tuple(counts[k] for k in PATTERNS)


def universe(shape):
    meaning = tuple(i for i in M for _ in range(shape[i]))
    choices = {(x, y): tuple(z for z in range(len(meaning)) if meaning[z] == 3 - i - j)
               for x, i in enumerate(meaning) for y, j in enumerate(meaning) if i != j}
    return meaning, choices


def tag(t, x, y):
    a, b = t[x, y], t[y, x]
    return ("P" if a == t[x, t[x, b]] else "F") + ("P" if b == t[y, t[y, a]] else "F")


def closure(t, x, y):
    seen = {x, y}
    while True:
        extra = {z for (a, b), z in t.items() if a in seen and b in seen} - seen
        if not extra:
            return seen
        seen |= extra


def arbitrary(shape):
    a, b, c = shape
    raw = a**(2*b*c) * b**(2*c*a) * c**(2*a*b)
    f = Fraction((b-1)*(c-1), b*c)
    g = Fraction((a-1)*(c-1), a*c)
    freq = (raw*(1-f)*(1-g), raw*f*(1-g), raw*(1-f)*g, raw*f*g)
    assert all(v.denominator == 1 for v in freq)
    return Counter(dict(zip(PATTERNS, map(int, freq))))


@lru_cache(None)
def generated(shape):
    # Subtract tables with smaller exact closures, choosing the included
    # labels and filling all cells outside the subtable freely.
    a, b, c = shape
    counts = arbitrary(shape)
    for small in product(*(range(1, n+1) for n in shape)):
        if small == shape:
            continue
        i, j, k = small
        choices = comb(a-1, i-1) * comb(b-1, j-1) * comb(c, k)
        outside = a**(2*(b*c-j*k)) * b**(2*(c*a-k*i)) * c**(2*(a*b-i*j))
        for key, n in generated(small).items():
            counts[key] -= choices * outside * n
    assert min(counts.values()) >= 0
    return counts


def small_tables():
    total = Counter()
    for n in range(3, 7):
        for a in range(1, n-1):
            for b in range(1, n-a):
                shape = a, b, n-a-b
                if n <= 5:
                    raw, reached = Counter(), Counter()
                    _, choices = universe(shape)
                    for row in product(*choices.values()):
                        t = dict(zip(choices, row))
                        key = tag(t, 0, a)
                        raw[key] += 1
                        if len(closure(t, 0, a)) == n:
                            reached[key] += 1
                    assert raw == arbitrary(shape) and reached == generated(shape)
                    total.update(reached)
                print("generated", shape, summary(generated(shape)))
    assert sum(total.values()) == 613
    print("through size 5, literal enumeration matches recurrence", summary(total))


def symmetric(t, f):
    return all(t[f[x], f[y]] == f[z] for (x, y), z in t.items())


def lifts(q, sigma):
    return [tuple(q*sigma[i] + local[i][a] for i in M for a in range(q))
            for local in product(permutations(range(q)), repeat=3)]


def squares(q, condition):
    # Return P and Q in the same argument order. For a cyclic pair i,j,
    # P[u,v] gives i_u * j_v and Q[u,v] gives j_v * i_u.
    indices = tuple(range(q))
    perms = tuple(permutations(indices))
    latin = [a for a in product(perms, repeat=q)
             if all(len(set(col)) == q for col in zip(*a))]
    if condition == "order":
        assert q == 2
        return [(a, tuple(tuple(1-v for v in row) for row in a))
                for a in product(product(indices, repeat=q), repeat=q)]
    if condition in ("first", "second"):
        assert q == 2
        pairs = [(a, tuple(zip(*b))) for a, b in product(product(perms, repeat=2), repeat=2)]
        return pairs if condition == "second" else [(b, a) for a, b in pairs]
    return [(a, b) for a, b in product(latin, repeat=2)
            if condition == "latin" or all(x != y for r, s in zip(a, b) for x, y in zip(r, s))]


def census(q, condition):
    rot, swap = lifts(q, (1, 2, 0)), lifts(q, (1, 0, 2))
    pairs = squares(q, condition)
    all_generated, full, switched = Counter(), Counter(), Counter()
    for blocks in product(pairs, repeat=3):
        t = {}
        for i, (p, r) in enumerate(blocks):
            j, k = (i+1) % 3, (i+2) % 3
            for u, v in product(range(q), repeat=2):
                x, y = i*q+u, j*q+v
                t[x, y], t[y, x] = k*q+p[u][v], k*q+r[u][v]
        if len(closure(t, 0, q)) != 3*q:
            continue
        code = tag(t, 0, q)
        all_generated[code] += 1
        if any(symmetric(t, f) for f in rot) and any(symmetric(t, f) for f in swap):
            full[code] += 1
            if any(f[0] == q and f[q] == 0 and symmetric(t, f) for f in swap):
                switched[code] += 1
    assert not switched["FP"] and not switched["PF"]
    print("fibre", q, condition, "raw", len(pairs)**3,
          "generated", summary(all_generated), "S3", summary(full), "S3+swap", summary(switched))
    return summary(all_generated), summary(full)


def example(q, operation):
    return {(i*q+a, j*q+b): (3-i-j)*q+operation(i, j, a, b, int(j != (i+1) % 3))
            for i, j in permutations(M, 2) for a, b in product(range(q), repeat=2)}


def split(t, q, flip):
    for s in SIGMA:
        odd = s[1] != (s[0]+1) % 3
        f = tuple(q*s[i] + (flip(a) if odd else a) for i in M for a in range(q))
        assert symmetric(t, f)


def distinguishing(t):
    return all(t[y, x] != v for (x, y), v in t.items())


def recovers(t, second):
    return len({(a if second else b, v) for (a, b), v in t.items()}) == len(t)


def small_examples():
    for c in range(2):
        t = example(2, lambda i, j, u, v, e: c ^ e ^ int(u == e and v != e))
        split(t, 2, lambda u: u ^ 1)
        assert distinguishing(t) and not recovers(t, True) and not recovers(t, False)
        assert all(len(closure(t, x, y)) == 6 for x, y in t)
        print("binary nonlinear", c, "seeds 00 01 10 11", *(tag(t, x, y+2)
              for x, y in product(range(2), repeat=2)))
    # Nonuniform binary orientation realizes each failure pattern.
    for bits in product(range(2), repeat=3):
        t = example(2, lambda i, j, u, v, e: e ^ u ^ v ^ bits[j if e else i])
        assert recovers(t, True) and recovers(t, False) and distinguishing(t)
        assert len(closure(t, 0, 2)) == 6
        assert tag(t, 0, 2) == (("P" if bits[0] == bits[2] else "F") +
                                ("P" if bits[0] == bits[1] else "F"))
    t = example(2, lambda i, j, u, v, e: v)
    split(t, 2, lambda u: u ^ 1)
    assert recovers(t, True) and len(closure(t, 0, 3)) == 6 and tag(t, 0, 3) == "FF"
    t = example(3, lambda i, j, u, v, e: (u+v+j-i) % 3)
    split(t, 3, lambda u: -u % 3)
    assert distinguishing(t) and recovers(t, True) and recovers(t, False)
    for u, v in product(range(3), repeat=2):
        assert len(closure(t, u, v+3)) == 9
        assert tag(t, u, v+3) == ("P" if u == 1 else "F") + ("P" if v == 2 else "F")
    print("ternary addition: all nine seed pairs reach nine, X passes iff u=1, Y iff v=2")
    # The affine minus class with delta = 1 has no successful starting pair.
    t = example(3, lambda i,j,u,v,e: (3-i-j - u-v+j-i) % 3)
    assert all(tag(t,x,y) == "FF" and len(closure(t,x,y)) == 9 for x,y in t)
    aut = [f for s in SIGMA for f in lifts(3, s) if symmetric(t, f)]
    assert len(aut) == 54 and {(f[0], f[3]) for f in aut} == set(t)
    print("ternary minus: all 54 active starts fail both, one orbit")


def marked_sign(keep_x, keep_y):
    # Retain the sign and a leaf marker for each selected seed. A marked
    # second input names a special product when the first has positive sign.
    x, y = (0, 0, keep_x), (1, 0, keep_y)
    def op(s, t):
        i, u, _ = s
        j, v, leaf = t
        k = 3-i-j
        return k, u ^ v ^ int(i == (j+1) % 3), k == 2 and u == 0 and leaf
    seen = {x, y}
    while True:
        table = {(a,b): op(a,b) for a in seen for b in seen if a[0] != b[0]}
        new = set(table.values()) - seen
        if not new:
            break
        seen.update(new)
    assert len(seen) == 6 + 2*keep_x + 2*keep_y
    assert tag(table, x, y) == ("F" if keep_y else "P") + ("F" if keep_x else "P")
    assert distinguishing(table)
    print("marked sign", keep_x, keep_y, tag(table, x, y), "reached", len(seen))


def twelve():
    def cell(i, j, p, r, e):
        u, a = divmod(p, 2)
        v, b = divmod(r, 2)
        return 2*(u ^ v ^ e) + (a ^ b ^ u ^ v)
    t = example(4, cell)
    split(t, 4, lambda p: p ^ 2)
    assert recovers(t, True) and recovers(t, False)
    for a, b in product(range(2), repeat=2):
        shifts = (a, b, a ^ b)
        assert symmetric(t, tuple(i ^ shifts[i//4] for i in range(12)))
    for (x, y), w in t.items():
        assert t[y, x] == w ^ 2
        assert len(closure(t, x, y)) == 12
        v = (y // 2) % 2
        e = int(y // 4 != (x // 4+1) % 3)
        for left in (False, True):
            def turn(s):
                return t[y, s] if left else t[s, y]
            assert turn(turn(x)) == x ^ 2 ^ v ^ e ^ left
            assert turn(turn(turn(turn(x)))) == x
    for u, v in product(range(2), repeat=2):
        x, y = 2*u, 4+2*v
        offsets = (u, v, u ^ v)
        def sign(z):
            return (z // 2) % 2 ^ offsets[z // 4]
        assert sign(x) == sign(y) == 0
        for (s, r), w in t.items():
            assert sign(w) == sign(s) ^ sign(r) ^ int(r // 4 != (s // 4+1) % 3)
        assert tag(t, x, y) == ("F" if u == 0 else "P") + ("F" if v == 1 else "P")
        values = t[x, y], t[x, t[x, t[y, x]]], t[y, x], t[y, t[y, t[x, y]]]
        print("twelve", u, v, tag(t, x, y), *(f"Z{w%4:02b}" for w in values))
    print("all 96 active starts generate, all reversals flip the same bit, both periods four")


if __name__ == "__main__":
    print("Counts by pattern PP FP PF FF (F means failed)")
    small_tables()
    for condition in ("first", "second", "latin", "order", "latin_order"):
        census(2, condition)
    census(3, "latin_order")
    small_examples()
    for flags in product(range(2), repeat=2):
        marked_sign(*flags)
    twelve()
