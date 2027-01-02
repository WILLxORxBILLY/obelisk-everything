"""Exact small calculations for the overlap note. Python 3.9+, no packages."""
from itertools import product
from math import comb
from fractions import Fraction
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
import sys

if not __debug__:
    raise RuntimeError("Run without -O. All checks must be enabled.")


# Coefficients in the integral basis 1,z,z²,z³ with Phi_5(z)=0.
def c(n):
    return (n, 0, 0, 0)


zero, one, z = c(0), c(1), (0, 1, 0, 0)


def add(*xs):
    return tuple(map(sum, zip(*xs)))


def neg(x):
    return tuple(-t for t in x)


def mul(x, y):
    v = [0] * 5
    for i, u in enumerate(x):
        for j, t in enumerate(y):
            v[(i + j) % 5] += u * t
    return tuple(t - v[4] for t in v[:4])


def power(x, n):
    y = one
    for _ in range(n):
        y = mul(y, x)
    return y


def divide_e(x):
    # Solve (z-1)y=x by coefficient comparison, refusing any remainder.
    assert sum(x) % 5 == 0
    d = -sum(x) // 5
    h = x[3] + 2*d
    b = x[2] + h + d
    y = (-x[0]-d, b, h, d)
    assert mul(y, add(z, neg(one))) == x
    return y


def digit(x, n):
    for _ in range(n):
        x = divide_e(x)
    return sum(x) % 5


a = add(z, power(z, 4))
r = neg(power(z, 4))
assert power(z, 5) == one and add(a, mul(a, a)) == one
assert power(r, 5) == neg(one) and digit(a, 0) == 2


def product_matrix(A, B):
    return [[add(*(mul(x, y) for x, y in zip(row, col))) for col in zip(*B)] for row in A]


def identity(d):
    return [[c(int(i == j)) for j in range(d)] for i in range(d)]


def residue(A):
    return [[digit(x, 0) for x in row] for row in A]


# Left path x_i = output after i anyons. 0 denotes vacuum and 1 denotes tau.
# In the gauge with amplitudes divided by sqrt(a)^#zeros, the vacuum projector
# on a mixed two-path space has equal rows (a²,a).
def paths(n, out):
    return [p for mid in product(range(2), repeat=n-1) for p in [(0, *mid, out)]
            if all(u or v for u, v in zip(p, p[1:]))]


def projector(basis, i):
    def entry(p, q):
        if p[:i] != q[:i] or p[i+1:] != q[i+1:] or p[i-1] != p[i+1]:
            return zero
        if p[i-1] == 0:
            return one
        return a if q[i] else mul(a, a)
    return [[entry(p, q) for q in basis] for p in basis]


def exchange(P, phase):
    return [[add(c(int(i == j)), mul(add(phase, c(-1)), x))
             for j, x in enumerate(row)] for i, row in enumerate(P)]


def trace(A):
    return add(*(row[i] for i, row in enumerate(A)))


def compose(*ms):
    t = identity(len(ms[0]))
    for m in ms:
        t = product_matrix(t, m)
    return t


def local():
    for out, expected in [(0, [4, 2]), (1, [4, 4, 3])]:
        basis = paths(4, out)
        p, middle, q = [projector(basis, i) for i in range(1, 4)]
        s = exchange(p, r)
        top = compose(s, middle, exchange(p, power(r, 9)))
        assert compose(top, top) == top and trace(top) == one
        cols = []
        for x, y in product(range(2), repeat=2):
            W = compose(exchange(p, zero) if x else p, exchange(q, zero) if y else q)
            if trace(W) == one:
                cols.append(W)
            else:
                assert not any(v != zero for row in W for v in row)
        t = [digit(trace(compose(W, top)), 0) for W in cols]
        assert t == expected
        for W, V in product(cols, repeat=2):
            assert any(any(row) for row in residue(compose(W, top, V)))
        print(f"four strands total={out}, trace overlaps {t}, all {len(cols)**2} blocks nonzero")


def finite_graph():
    # Enumerate actual support patterns and the moves with spectator gates.
    cases = 0
    f = [1, 0]
    for _ in range(24):
        f.append(f[-2] + f[-1])
    for L in range(2, 13):
        for w in range(2, L+1):
            h = L-w
            nodes = {s for s in range(1 << w) if f[h+bin(s).count("1")]}
            assert sum(f[h+bin(s).count("1")] for s in nodes) == f[L+w]
            def move(s, t):
                if t not in nodes:
                    return False
                both = bin(s & t).count("1")
                diff = bin(s ^ t).count("1")
                if diff == 2:
                    return h+both > 0 if (s & ~t and t & ~s) else f[h+both] > 0
                return diff == 1 and h > 0 and both == 1
            todo = set(nodes)
            sizes = []
            while todo:
                stack = [todo.pop()]
                component = set(stack)
                while stack:
                    s = stack.pop()
                    for i in range(w):
                        for j in range(i, w):
                            t = s ^ ((1 << i) | (1 << j))
                            if t in todo and move(s, t):
                                stack.append(t)
                                component.add(t)
                                todo.remove(t)
                sizes.append(sum(f[h+bin(s).count("1")] for s in component))
                fixed = (1 << w)-1
                for s in component:
                    fixed &= s
                assert fixed == (7 if (L == w == 3 and component == {7}) else 0)
            ev = sum(comb(L, t)*f[t] for t in range(0, L+1, 2))
            od = f[2*L]-ev
            assert ev-od == f[L+2]
            assert sorted(sizes) == ([f[L+w]] if h else sorted(t for t in (ev, od) if t))
            if L >= 4:
                assert Fraction(f[2*L], od) < 4 <= Fraction(L*f[L+1], f[L])
            cases += 1
    print(f"graphs L=2..12, 2≤w≤L: {cases} sizes and supports checked")


def three(exe=None):
    # Use a path enumerator rather than hard-coding the generator blocks.
    basis = paths(6, 0)
    assert [''.join(map(str, p[2:5])) for p in basis] == ['010','011','101','110','111']
    I = identity(5)
    P = {i: projector(basis, i) for i in range(1, 6)}
    G = {i: exchange(P[abs(i)], r if i > 0 else power(r, 9))
         for i in range(-5, 6) if i}
    for i in range(1, 6):
        assert compose(P[i], P[i]) == P[i] and compose(G[i], G[-i]) == I
        for j in range(i+1, 6):
            if j == i+1:
                assert compose(G[i], G[j], G[i]) == compose(G[j], G[i], G[j])
            else:
                assert compose(G[i], G[j]) == compose(G[j], G[i])
    if exe:
        # The second evaluation of g is the first evaluation of -g.
        p, root = 27581, 5898
        def project(v):
            vals = [sum(y * pow(root, i, p) for i, y in enumerate(x)) % p for x in v]
            unit = pow(next(t for t in vals if t), -1, p)
            return [t * unit % p for t in vals]
        expected = [project(row) for g in sorted(G) for mat in (zip(*G[g]), G[g]) for row in mat]
        out = run([exe, "--basis"], check=True, capture_output=True, text=True).stdout
        actual = [list(map(int, line.split())) for line in out.splitlines()]
        assert actual == expected and len(actual) == 100
        print("100 projective generator columns checked including inverses and transposes")
    def amp(U):
        return add(U[2][2], neg(U[4][2]))
    def coeff(U):
        return [digit(add(u, neg(v)), 0) for u, v in zip(U[2], U[4])]
    S = compose(G[4], G[2], G[3])
    assert coeff(S) == [4, 1, 0, 1, 3]
    assert coeff(compose(S, P[3]))[2] == coeff(compose(S, P[2], P[3]))[2] == 2
    for signs in product((-1, 1), repeat=3):
        U = compose(*(G[i*sign] for i, sign in zip((4, 2, 3), signs)))
        assert amp(U) != zero and digit(amp(U), 0) == 0
    print("six strands: braid, inverse, distant and projector identities, 8 signed shuffles")
    print("scaled amplitude of positive shuffle in (1,z,z²,z³)", amp(S))
    # C_{n+1}=[H,C_n]. The words are implicit, their matrices are exact.
    H, Hi = compose(G[2], G[2]), compose(G[-2], G[-2])
    C, Ci = compose(G[3], G[3]), compose(G[-3], G[-3])
    U = S
    digits = []
    for n in range(1, 11):
        assert compose(C, Ci) == I
        change = add(amp(compose(U, C)), neg(amp(U)))
        assert digit(change, n) == 2*(-2)**n % 5
        tests = [U]
        for _ in range(4):
            tests.append(compose(tests[-1], C))
        cand = [digit(amp(V), n) for V in tests]
        assert sorted(cand) == list(range(5))
        digits.append(cand.index(0))
        U = tests[digits[-1]]
        assert amp(U) != zero and digit(amp(U), n) == 0
        C, Ci = compose(H, C, Hi, Ci), compose(C, H, Ci, Hi)
    print("pure correction exponents through epsilon^11", digits, "final amplitude nonzero")


def controls():
    fibers = {}
    for s in product(range(2), repeat=4):
        k = tuple((s[i] + s[i-1]) % 3 for i in range(4))
        fibers.setdefault(k, []).append(s)
    assert sorted(map(len, fibers.values())) == 14*[1]+[2]
    assert [v for v in fibers.values() if len(v) == 2] == [[(0,1,0,1), (1,0,1,0)]]
    print("Z3 cycle: 14 singleton fibers, one doubleton, index 2")


if __name__ == "__main__":
    controls()
    local()
    finite_graph()
    if sys.argv[1:] == ["--search"]:
        sys.stdout.flush()
        with TemporaryDirectory() as d:
            exe = str(Path(d) / "fib3")
            run(["c++", "-std=c++17", "-O3", "fibonacci_three_search.cpp", "-o", exe], check=True)
            three(exe)
            sys.stdout.flush()
            run([exe], check=True)
    elif sys.argv[1:]:
        raise SystemExit("Usage: python3 check.py [--search]")
    else:
        three()
