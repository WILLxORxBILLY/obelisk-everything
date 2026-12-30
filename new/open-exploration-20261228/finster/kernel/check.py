#!/usr/bin/env python3
"""Exact Finster kernel audit. Requires python-flint. No originating modules."""
from dataclasses import dataclass
from fractions import Fraction as Q
from itertools import product
from collections import defaultdict
from math import lcm, isqrt
from hashlib import sha256
from pathlib import Path
import json
import sys
import subprocess
from flint import fmpz_mat, fmpq_mat

if not __debug__:
    raise RuntimeError("assertions required")

PIN = "af428fa80610b086ee44f6834c107fb2fcb6ddfc"
DIGEST = "3ae8b9b4d034a4c3d174c65d71a193d951b7bd9bf43351764cf707252391144d"


# Linear combination syntax (field, coefficient, power of w). The same maps
# are used first in homogeneous angular tests and then with tr X^2 = 1.
def maps():
    scalar = {
        "D": [("I", 1, 0), ("I", 5, 2)],
        "E": [("I", -1, 0), ("I", 3, 2)],
        "A": [("I", 9, 1), ("I", 15, 3), ("T", 2, 0)],
        "B": [("I", -3, 1), ("I", 15, 3), ("T", -2, 0)],
        "C": [("I", -3, 1), ("I", 3, 3), ("T", 2, 0)],
    }
    # (field,weight,power) terms are scaled by 2 for quadratic
    # and 6 for cubic scalar channels, by 4 for cubic adjoints.
    for k, den in zip("DEABC", [40, 24, 720, 720, 144]):
        yield k, 0, Q(1, den), scalar[k], scalar[k]
    c = [
        [("X", 3, 0), ("X", 21, 2), ("E", 14, 1), ("J", 4, 0)],
        [("X", -1, 0), ("X", 1, 2), ("E", -2, 1), ("J", 4, 0)],
        [("X", 2, 0), ("X", 10, 2)],
        [("X", 24, 2), ("E", 8, 1)],
        [("X", 1, 0), ("X", 11, 2), ("E", 14, 1), ("J", 4, 0)],
    ]
    for key, i, num, den in [("A", 0, 1, 21), ("B", 0, -1, 21), ("C", 1, 1, 1)]:
        yield key, 15, Q(num, 16*den), c[i], c[i]
    gram = [[428, -126, 8], [-126, 147, -84], [8, -84, 176]]
    for i, j in product(range(3), repeat=2):
        yield "B", 15, Q(gram[i][j], 16*1344), c[i+2], c[j+2]
    for key, den, n, sign in [("D", 6, 3, 1), ("E", 2, 1, -1)]:
        a = [("X", n, 1), ("E", sign, 0)]
        yield key, 15, Q(1, den), a, a
    for key, lev, base, p, coef in [
        ("G", 0, "I", 0, 1), ("F", 15, "X", 0, 1), ("R", 15, "E", 0, 1),
        ("E", 20, "W", 0, 1), ("B", 20, "W", 1, Q(3, 2)),
        ("D", 84, "U", 0, 1), ("A", 300, "Y", 0, 1), ("B", 265, "Z", 0, 1)
    ]:
        f = [(base, 1, p)]
        yield key, lev, Q(coef), f, f
    for key, a in [("A", [("U", 2, 1), ("V", 1, 0)]),
                   ("B", [("U", 1, 1), ("V", -1, 0)])]:
        yield key, 84, Q(1, 2), a, a


def clean(d):
    return {k: v for k, v in d.items() if v}


def add(d, part, scale=1):
    for k, v in part.items():
        d[k] = d.get(k, 0) + scale*v


# Pauli tensor basis {I, X, Y, Z}^{tensor 2} / 2.
# Unscaled factors multiply to i^phase times the bitwise XOR index.
def phase(a, b):
    if not a or not b or a == b:
        return 0
    return 1 if (b-a) % 3 == 1 else -1


mul = [[phase(i//4, j//4)+phase(i%4, j%4) for j in range(16)] for i in range(16)]


def traces(k):
    """Polynomial tr((PQ)^k). The last index is determined by trace."""
    out, imag = defaultdict(int), defaultdict(int)
    for word in product(range(16), repeat=2*k-1):
        p = idx = 0
        for j in word:
            p += mul[idx][j]
            idx ^= j
        u, v = tuple(sorted(word[::2])), tuple(sorted(word[1::2]+(idx,)))
        (imag if p % 2 else out)[u, v] += (-1 if p & 2 else 1)
    assert not clean(imag)
    return {k0: Q(v, 4**(k-1)) for k0, v in clean(out).items()}


def times(t, b):
    out = defaultdict(int)
    for (i, j), c in t.items():
        for (u, v), d in b.items():
            out[tuple(sorted(i+u)), tuple(sorted(j+v))] += c*d
    return clean(out)


def fields():
    """Return polynomials of scalar and Pauli components on a single side."""
    f = {"I": {(): 1}}
    for n, name in enumerate("XEJ", 1):
        out, imag = defaultdict(int), defaultdict(int)
        for word in product(range(1, 16), repeat=n):
            idx = p = 0
            for j in word:
                p += mul[idx][j]
                idx ^= j
            (imag if p % 2 else out)[tuple(sorted(word))] += (-1 if p & 2 else 1)
        assert not clean(imag)
        f[name], scal = {}, {}
        for mon, val in clean(out).items():
            idx = 0
            for j in mon:
                idx ^= j
            if idx:
                f[name][mon] = Q(val, 2**(n-1))
            else:
                scal[mon] = Q(4*val, 2**n)
        f["T" if n == 3 else "H"] = scal
    assert f["H"] == {(i, i): 1 for i in range(1, 16)}
    for (i,), x in f["X"].items():
        for m in f["H"]:
            add(f["J"], {tuple(sorted((i,)+m)): -Q(1, 4)})
    f["J"] = clean(f["J"])
    return f


def char(u):
    a = 0
    for i in u:
        a ^= i
    return a


def vector(f, terms, deg):
    out = defaultdict(int)
    for field, scale, wp in terms:
        for m, val in f[field].items():
            miss = deg-len(m)-wp
            assert miss in (0, 2)
            for h, d in (f["H"] if miss else {(): 1}).items():
                out[tuple(sorted((0,)*wp + m + h))] += scale*val*d
    return clean(out)


def outer(v, w):
    return {(a, b): x*y for a, x in v.items() for b, y in w.items() if char(a) == char(b)}


def rank_psd(label, gram, expected):
    gram = clean(gram)
    groups = defaultdict(set)
    for (a, b), x in gram.items():
        assert 0 not in a+b and gram[b, a] == x and char(a) == char(b)
        groups[char(a)].add(a)
    r = 0
    for labels in groups.values():
        ix = sorted(labels)
        den = lcm(*(gram.get((i, j), 0).denominator for i in ix for j in ix))
        a = fmpz_mat([[int(-gram.get((i, j), 0)*den) for j in ix] for i in ix])
        coeff = a.charpoly().coeffs()   # det(tI + Gram)
        assert min(coeff) >= 0
        r += len(ix) - next(i for i, x in enumerate(coeff) if x)
    print(label, "PSD rank", r)
    assert r == expected


def complete(uu, uv):
    """Construct V inside span(U) from <U,V> via principal exact solves."""
    vv = {}
    for tag in range(16):
        x = sorted({i for i, j in uu if char(i) == tag})
        y = sorted({j for i, j in uv if char(i) == tag})
        if not y:
            continue
        def matrix(g, rows, cols):
            return fmpq_mat([[str(g.get((i, j), 0)) for j in cols] for i in rows])
        rr, r = matrix(uu, x, x).rref()
        piv = [x[next(j for j in range(len(x)) if rr[i, j])] for i in range(r)]
        c = matrix(uu, piv, piv).solve(matrix(uv, piv, y))
        assert matrix(uu, x, piv)*c == matrix(uv, x, y)
        m = c.transpose()*matrix(uv, piv, y)
        for i, u in enumerate(y):
            for j, v in enumerate(y):
                if m[i, j]:
                    vv[u, v] = Q(str(m[i, j]))
    return vv


def angular():
    t, t2, t3 = [traces(i) for i in (1, 2, 3)]
    tt = times(t, t)
    prod = [tt, t2, times(t, tt), times(t, t2), t3]
    schur = {
        "D": (1, 1, 0, 0, 0, 2), "E": (1, -1, 0, 0, 0, 2),
        "A": (0, 0, 1, 3, 2, 6), "B": (0, 0, 1, 0, -1, 3),
        "C": (0, 0, 1, -3, 2, 6),
    }
    f = fields()
    res = {k: {} for k in schur}
    for k, weights in schur.items():
        for p, n in zip(prod, weights):
            if n:
                add(res[k], p, Q(n, weights[-1]))
    for k, lev, val, left, right in maps():
        if k in res and lev <= 15:
            deg = 2 if k in "DE" else 3
            add(res[k], outer(vector(f, left, deg), vector(f, right, deg)), -val)
    assert not clean(res["C"])
    uu, ww = clean(res["D"]), clean(res["E"])
    rank_psd("UU", uu, 84)
    rank_psd("WW", ww, 20)
    uv = {(a[1:], b): x for (a, b), x in clean(res["A"]).items()
          if a.count(0) == 1 and 0 not in b}
    vv = complete(uu, uv)
    vu = {(b, a): x for (a, b), x in uv.items()}
    joint = {**uu, **uv, **vu, **vv}
    rank_psd("UV joint", joint, 84)
    known = {"UU": uu, "UV": uv, "VU": vu, "VV": vv, "WW": ww}
    for k, lev, val, left, right in maps():
        if lev not in (20, 84):
            continue
        for a, x, i in left:
            for b, y, j in right:
                p = {((0,)*i+u, (0,)*j+v): c for (u, v), c in known[a+b].items()}
                add(res[k], p, -val*x*y)
    assert not clean(res["D"]) and not clean(res["E"])
    rank_psd("YY", res["A"], 300)
    rank_psd("ZZ", res["B"], 265)


# Q[sqrt(2)] and directional first jets. Coefficients stay rational.


@dataclass(frozen=True)
class Radical:
    a: Q = Q(0)
    b: Q = Q(0)

    def __add__(self, z):
        if isinstance(z, Radical):
            return Radical(self.a + z.a, self.b + z.b)
        if isinstance(z, (int, Q)):
            return Radical(self.a + z, self.b)
        return NotImplemented

    def __neg__(self):
        return Radical(-self.a, -self.b)

    def __sub__(self, z):
        return self + (-z)

    def __rsub__(self, z):
        return z + (-self)

    def __mul__(self, z):
        if isinstance(z, Radical):
            return Radical(self.a*z.a + 2*self.b*z.b, self.a*z.b + self.b*z.a)
        if isinstance(z, (int, Q)):
            return Radical(self.a*z, self.b*z)
        return NotImplemented

    def __pow__(self, n):
        assert n >= 0
        return self*self**(n-1) if n else Radical(Q(1))

    __radd__ = __add__
    __rmul__ = __mul__


ZERO, ONE, W = Radical(), Radical(Q(1)), Radical(Q(0), Q(1, 2))


def inputs():
    raw = (Path(sys.argv[1]).read_bytes() if len(sys.argv) > 1 else
           subprocess.check_output(["git", "show", PIN+":finster-20261230/eleven/kernel_all.json"]))
    assert sha256(raw).hexdigest() == DIGEST
    d = json.loads(raw)
    assert d["kappa"] == "1/8" and d["V"] == "34/5" and d["family"] == "all"
    assert sorted(d["K"]) == list("ABCDEFGR")
    tables = {}
    for k, (fs, packed) in d["K"].items():
        fs = list(map(tuple, fs))
        assert len(set(fs)) == len(fs)
        assert all(len(a) == 3 and all(type(j) == int and j >= 0 for j in a) for a in fs)
        table = {}
        for i, j, a, b in packed:
            assert 0 <= i <= j < len(fs) and (fs[i], fs[j]) not in table
            table[fs[i], fs[j]] = table[fs[j], fs[i]] = Radical(Q(a), Q(b))
        assert len(table) == len(fs)**2
        tables[k] = table
    print("pinned JSON", DIGEST)
    return tables


def blocks(tables):
    def extend(f, p):
        a, b, j = p
        for name, c, e in f:
            if name == "T":  # tr(X^3) = (3/2) (2 xi) delta
                yield ("I", a+1, b+1, j+e), Q(3*c, 2)
            else:
                yield (name, a, b, j+e), c

    out = defaultdict(lambda: defaultdict(Radical))
    for key, lev, val, left, right in maps():
        for (i, j), entry in tables[key].items():
            for u, x in extend(left, i):
                for v, y in extend(right, j):
                    out[lev][u, v] += entry * (x*y*val)
    anchor = ("I", 0, 0, 2)
    out[0][anchor, anchor] -= Q(34, 5*16)
    return out


def positive(lev, g):
    """Prove both rational endpoints PD on a complement of any null line."""
    g = {k: v for k, v in g.items() if v != ZERO}
    assert all(g[j, i] == x for (i, j), x in g.items())
    rows = sorted(set(i for i, j in g))
    n = len(rows)
    if lev == 0:
        q = {("I", 0, 0, 0): ONE*Q(1, 2), ("I", 0, 0, 1): -2*W,
             ("I", 0, 0, 2): ONE, ("I", 2, 0, 0): ONE, ("I", 0, 2, 0): ONE}
        assert set(q).issubset(rows)
        assert sum((z * W**i[3] for i, z in q.items() if not i[1] and not i[2]), ZERO) == ZERO
        for i, j in product(q, repeat=2):
            g[i, j] = g.get((i, j), ZERO) - q[i]*q[j]*Q(1, 10**6)
        print("scalar reserve 1/1000000")
    if lev in (0, 20):
        v = {i: W**i[3] for i in rows if i[1:3] == (0, 0)}
        for i in rows:
            assert sum((g.get((i, j), ZERO)*x for j, x in v.items()), ZERO) == ZERO
        rows.remove(next(iter(v)))
    den = lcm(*(v.a.denominator for v in g.values()), *(v.b.denominator for v in g.values()))
    base = 1 << 96
    lo = isqrt(2*base**2)
    assert lo**2 < 2*base**2 < (lo+1)**2
    for bound in [lo, lo+1]:
        values = {k: int(v.a*den)*base + int(v.b*den)*bound for k, v in g.items()}
        mat = fmpz_mat([[-values.get((i, j), 0) for j in rows] for i in rows])
        assert min(mat.charpoly().coeffs()) > 0
    print(f"level {lev:3} dimension {n:3} rank {len(rows):3} endpoint PD x 2", flush=True)


@dataclass(frozen=True)
class Jet:
    x: Radical = ZERO
    dx: Radical = ZERO

    def __add__(self, z):
        if isinstance(z, Jet):
            return Jet(self.x+z.x, self.dx+z.dx)
        return Jet(self.x+z, self.dx)

    def __neg__(self):
        return Jet(-self.x, -self.dx)

    def __sub__(self, z):
        return self + (-z)

    def __rsub__(self, z):
        return z + (-self)

    def __mul__(self, z):
        if isinstance(z, Jet):
            return Jet(self.x*z.x, self.x*z.dx+self.dx*z.x)
        return Jet(self.x*z, self.dx*z)

    def __pow__(self, n):
        assert n >= 0
        return self*self**(n-1) if n else Jet(ONE)

    def root(self, n, value):
        assert value > 0 and self.x == Radical(value**n)
        return Jet(Radical(value), self.dx*(Q(1, n)/value**(n-1)))

    __radd__ = __add__
    __rmul__ = __mul__


def contact(tables, axis, shift=Q(0)):
    # The right side is fixed at a word. Exchange symmetry gives the
    # three remaining derivatives. R vanishes on this whole slice.
    w, xi, d = [Jet(x, ONE if axis == i else ZERO) for i, x in enumerate([W, ZERO, ZERO])]
    def basis(a, b, i):
        return (2*xi)**a * d**b * w**i
    c = {}
    for k, table in tables.items():
        c[k] = sum((entry * W**p * basis(*i)
                    for (i, (a, b, p)), entry in table.items() if not a and not b), Jet())
    t = ((1-w**2)*Q(1, 2)-d**2)
    j = xi-w*d
    m, n = (t+j)*Q(1, 2), (t-j)*Q(1, 2)
    r = (m*n*Q(1, 64)).root(4, Q(1, 8))
    high = ((1+w**2)*Q(3, 2)).root(2, Q(3, 2))
    products = (m+n)*Q(1, 8)
    for name, S, p2, p3, sign, target in [
        ("same", high, high**2*Q(1, 4)+products, high*products*Q(1, 2), 1, 50),
        ("opposite", 4*r, 6*r**2, 4*r**3, -1, 2),
        ("other", 4*r, 6*r**2, 4*r**3, 1, 2),
    ]:
        inv = dict(A=sign*(S**3-2*S*p2+p3), B=sign*(S*p2-p3), C=sign*p3,
                   D=S**2-p2, E=p2, F=sign*S-w*W, G=1)
        L = (Q(7, 8)+shift)*S**2 - 2*p2
        K = sum(c[k]*v for k, v in inv.items())
        assert K == L and L.x*64 == Radical(target+shift*(144 if name=="same" else 16))


def word_pairs(tables, short=False):
    """Exact lower slack certificate on two involutions with arbitrary angles."""
    c = {k: sum(v*W**(i+j) for ((a, b, i), (aa, bb, j)), v in mat.items()
                if a+b+aa+bb == 0) for k, mat in tables.items()}

    def gap(x, y):
        t, p = (x+y)/4, (1+2*x*y)/32
        h = t/64
        u, v = max(Q(1), x), max(Q(1), y)
        cost = 4*(u*u + v*v) - 4 - (u+v)**2/2
        inv = dict(A=t**3-2*t*p+h, B=t*p-h, C=h, D=t**2-p, E=p, F=t-Q(1, 2), G=1)
        if short:
            c1, c2 = (x-1)/2, (y-1)/2
            s = (c1+c2)/2
            s2 = (c1**2+c2**2-1)/4
            s3 = (4*c1**3+4*c2**3-3*c1-3*c2)/32
            h3 = (s**3+3*s*s2+2*s3)/6
            H = 6 + Q(71, 4)*s + 16*(s**2+s2) + 20*h3
            return Radical(cost-H-2*(u-v)**2)
        return cost - 64*sum(c[k]*z for k, z in inv.items()) - 2*(u-v)**2

    # Cubic Bernstein coefficients in two variables by exact interpolation.
    nodes = [Q(i, 3) for i in range(4)]
    mat = fmpq_mat([[str(y) for y in ((1-x)**3, 3*x*(1-x)**2, 3*x*x*(1-x), x**3)]
                    for x in nodes]).inv()
    inv = [[Q(str(mat[i, j])) for j in range(4)] for i in range(4)]

    def transform(a):
        return [[sum(x*y for x, y in zip(u, v)) for v in a] for u in inv]

    for a, b in product((-1, 1), repeat=2):
        data = [[gap(a+2*x, b+2*y) for y in nodes] for x in nodes]
        coeff = transform(transform(data))
        for i, j in product(range(4), repeat=2):
            v = coeff[i][j]
            if i in (0, 3) and j in (0, 3) and a+2*nodes[i] == b+2*nodes[j]:
                assert v == ZERO
            elif short:
                assert v.b == 0 and v.a >= Q(1, 2)
            else:
                # A lower dyadic enclosure of the exact coefficient.
                assert v.a + v.b*Q(isqrt(2 << 96) + (v.b < 0), 1 << 48) > Q(1, 36)
    print("short rational bound: 58 Bernstein coefficients >= 1/2, 6 contact zeros"
          if short else "word spectra improved slack: 58 Bernstein coefficients > 1/36, 6 contact zeros")


if __name__ == "__main__":
    tables = inputs()
    angular()
    word_pairs(tables)
    word_pairs({}, short=True)
    for i in range(3):
        contact(tables, i)
    print("three exact values times 64 = 50, 2, 2 and first-order contact")
    for level, block in sorted(blocks(tables).items()):
        positive(level, block)
