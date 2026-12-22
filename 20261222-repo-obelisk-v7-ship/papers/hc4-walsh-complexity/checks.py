#!/usr/bin/env python3
"""Standalone checks for "2-adic Walsh divisibility and the multiplicative
complexity of small cycle polynomials".

Single-threaded; needs only Python 3 and numpy.  Run:

    python3 -B checks.py > checks.out

Every assertion is an exact integer or F_2 computation.  The script stops at
the first failed assertion; "ALL CHECKS PASSED" is printed only at the end.
"""
import sys
import time
from itertools import combinations, permutations

import numpy as np

T0 = time.time()


def section(title):
    print()
    print("=" * 72)
    print(title)
    print("=" * 72)


# ----------------------------------------------------------------------
# generic tools
# ----------------------------------------------------------------------
def arcs(m):
    """Non-loop arcs of the complete digraph on m vertices, lexicographic."""
    return [(i, j) for i in range(m) for j in range(m) if i != j]


def cycle_masks(m):
    """One bit mask per directed Hamiltonian cycle through vertex 0."""
    idx = {a: k for k, a in enumerate(arcs(m))}
    out = []
    for perm in permutations(range(1, m)):
        order = (0,) + perm + (0,)
        out.append(sum(1 << idx[(order[i], order[i + 1])] for i in range(m)))
    return out


def truth_table(masks, n):
    """XOR of the monomials given by the masks, as a uint8 array of 2^n bits."""
    x = np.arange(1 << n, dtype=np.uint32)
    f = np.zeros(1 << n, dtype=np.uint8)
    for mk in masks:
        f ^= ((x & np.uint32(mk)) == np.uint32(mk)).astype(np.uint8)
    return f


def walsh(f):
    """W(t) = sum_x (-1)^(f(x) + t.x), exact, by the fast transform."""
    a = 1 - 2 * f.astype(np.int64)
    n = a.size.bit_length() - 1
    h = 1
    for _ in range(n):
        a = a.reshape(-1, 2, h)
        a = np.stack((a[:, 0, :] + a[:, 1, :], a[:, 0, :] - a[:, 1, :]), axis=1)
        h *= 2
    return a.reshape(-1)


def valuation(v):
    v = np.abs(v.astype(np.int64))
    assert (v != 0).all()
    out = np.zeros(v.shape, dtype=np.int64)
    while True:
        even = (v & 1) == 0
        if not even.any():
            return out
        out[even] += 1
        v = np.where(even, v >> 1, v)


def anf(bits):
    """Moebius transform over F_2 (algebraic normal form coefficients)."""
    a = np.array(bits, dtype=np.uint8).copy()
    n = a.size.bit_length() - 1
    h = 1
    for _ in range(n):
        a = a.reshape(-1, 2, h)
        a[:, 1, :] ^= a[:, 0, :]
        a = a.reshape(-1)
        h *= 2
    return a


def rank_f2(rows):
    """Rank over F_2 of a list of Python-int row vectors."""
    basis = {}
    r = 0
    for v in rows:
        while v:
            p = v.bit_length() - 1
            if p in basis:
                v ^= basis[p]
            else:
                basis[p] = v
                r += 1
                break
    return r


def popcount(v):
    return bin(v).count("1")


def digits(W, shift):
    """D = W / 2^shift (odd); return (D, delta, H) with D = (-1)^delta + 4H mod 8."""
    D = W >> shift
    assert ((D << shift) == W).all() and (D & 1).all()
    delta = ((D & 3) == 3).astype(np.uint8)
    H = (((D - (1 - 2 * delta.astype(np.int64))) >> 2) & 1).astype(np.uint8)
    return D, delta, H


def polar_matrix(g, n):
    """Rows of the polar form pol(g)(e_i, e_j) = g(e_i+e_j)+g(e_i)+g(e_j)+g(0)."""
    rows = []
    for i in range(n):
        r = 0
        for j in range(n):
            if i != j:
                b = int(g[(1 << i) | (1 << j)]) ^ int(g[1 << i]) ^ int(g[1 << j]) ^ int(g[0])
                r |= b << j
        rows.append(r)
    return rows


def kernel_f2(rows, n):
    """Basis of {x : every row . x = 0} over F_2 (rows are ints on n bits)."""
    pivots = {}
    for v in rows:
        while v:
            p = v.bit_length() - 1
            if p in pivots:
                v ^= pivots[p]
            else:
                pivots[p] = v
                break
    # reduce to row echelon with unique pivots
    plist = sorted(pivots, reverse=True)
    for p in plist:
        for q in plist:
            if q != p and (pivots[q] >> p) & 1:
                pivots[q] ^= pivots[p]
    free = [i for i in range(n) if i not in pivots]
    basis = []
    for fcol in free:
        x = 1 << fcol
        for p in plist:
            if (pivots[p] >> fcol) & 1:
                x |= 1 << p
        basis.append(x)
    for x in basis:
        for v in rows:
            assert popcount(v & x) % 2 == 0
    return basis


# ----------------------------------------------------------------------
# normal-form circuits
# ----------------------------------------------------------------------
class Circuit:
    """XOR-AND circuit in normal form.  An affine form is a dict
    {'c': 0/1, 'x': set of input indices, 'y': set of earlier gate indices}."""

    def __init__(self, n):
        self.n = n
        self.gates = []

    def form(self, c=0, x=(), y=()):
        return {"c": c, "x": frozenset(x), "y": frozenset(y)}

    def AND(self, a, b):
        i = len(self.gates)
        for f in (a, b):
            assert all(j < i for j in f["y"])
        self.gates.append((a, b))
        return i

    def eval_all(self, out):
        n = self.n
        x = np.arange(1 << n, dtype=np.uint32)
        xs = [((x >> k) & 1).astype(np.uint8) for k in range(n)]
        ys = []

        def ev(f):
            v = np.full(1 << n, f["c"], dtype=np.uint8)
            for k in f["x"]:
                v ^= xs[k]
            for j in f["y"]:
                v ^= ys[j]
            return v

        for a, b in self.gates:
            ys.append(ev(a) & ev(b))
        return ev(out)


# ======================================================================
section("1. HC_4: truth table, Walsh spectrum, 2-adic digits")
# ======================================================================
A4 = arcs(4)
assert len(A4) == 12
M4 = cycle_masks(4)
assert sorted(M4) == sorted([785, 2145, 674, 1290, 1108, 2188])
assert all(popcount(a & b) <= 1 for a, b in combinations(M4, 2))
f4 = truth_table(M4, 12)
a4 = anf(f4)
assert sorted(np.nonzero(a4)[0].tolist()) == sorted(M4)
print("HC_4: 12 arcs, 6 cycles, degree 4; two distinct cycles share at most one arc")
W4 = walsh(f4)
assert int((W4.astype(object) ** 2).sum()) == 4096 * 4096  # Parseval
v4 = valuation(W4)
assert (v4 == 4).all()
vals4 = sorted(set(W4.tolist()))
print("HC_4: all 4096 Walsh coefficients have 2-adic valuation exactly 4")
print("      distinct values: %d, min %d, max %d, W(0) = %d"
      % (len(vals4), vals4[0], vals4[-1], int(W4[0])))
assert len(vals4) == 15
D4, delta4, H4 = digits(W4, 4)
ad4, aH4 = anf(delta4), anf(H4)
deg = lambda a: max(popcount(i) for i in np.nonzero(a)[0])
assert deg(ad4) == 2 and deg(aH4) == 4
print("      D = W/16 = (-1)^delta + 4H (mod 8): deg delta = 2 (%d terms), deg H = 4 (%d terms)"
      % (int(ad4.sum()), int(aH4.sum())))

# closed formulas for delta and H (blocks of frequency coordinates)
BLOCKS = [(2, 9, 4, 7), (0, 3, 8, 11), (1, 6, 5, 10)]
t = np.arange(4096, dtype=np.uint32)
tb = [((t >> k) & 1).astype(np.uint8) for k in range(12)]
Pj = []
quart = np.zeros(4096, dtype=np.uint8)
for (a, b, c, d) in BLOCKS:
    u, v = tb[a] ^ tb[b], tb[c] ^ tb[d]
    Pj.append(u ^ v ^ (u & v))
    quart ^= 1 ^ (tb[a] & tb[b] & tb[c] & tb[d])
wt = np.zeros(4096, dtype=np.uint8)
for k in range(12):
    wt ^= tb[k]
delta_model = 1 ^ Pj[0] ^ Pj[1] ^ Pj[2] ^ wt
assert (delta_model == delta4).all()
print("      delta = 1 + P_1 + P_2 + P_3 + |t| with P_j = (a+b)+(c+d)+(a+b)(c+d): verified at all t")
Hpart = 1 ^ Pj[0] ^ Pj[1] ^ Pj[2] ^ (Pj[0] & Pj[1]) ^ (Pj[0] & Pj[2]) ^ (Pj[1] & Pj[2]) ^ quart
cub = H4 ^ Hpart
acub = anf(cub)
assert deg(acub) <= 3
TRI = [(0, 5, 9), (0, 4, 6), (1, 8, 9), (4, 8, 10), (5, 7, 11), (2, 6, 11), (1, 3, 7), (2, 3, 10)]
cub_model = np.zeros(4096, dtype=np.uint8)
for a, b, c in TRI:
    cub_model ^= (1 ^ tb[a]) & (1 ^ tb[b]) & (1 ^ tb[c])
assert (cub_model == cub).all()
print("      H = 1 + sum P_j + sum_{j<k} P_j P_k + sum_j (1 + a_j b_j c_j d_j) + Cub, where"
      " Cub = sum over the 8 directed triangles of (1+t_a)(1+t_b)(1+t_c) has degree %d and %d"
      " monomials: verified" % (deg(acub), int(acub.sum())))

# ======================================================================
section("2. HC_4: quartic part of H, contraction ranks")
# ======================================================================
quartic = {int(i) for i in np.nonzero(aH4)[0] if popcount(int(i)) == 4}
pairs = [(1 << i) | (1 << j) for i, j in combinations(range(12), 2)]
assert len(pairs) == 66
rows22 = []
for p in pairs:
    r = 0
    for c, q in enumerate(pairs):
        if p & q == 0 and (p | q) in quartic:
            r |= 1 << c
    rows22.append(r)
r22 = rank_f2(rows22)
triples = [sum(1 << i for i in s) for s in combinations(range(12), 3)]
rows13 = []
for i in range(12):
    r = 0
    for c, q in enumerate(triples):
        if not (q >> i) & 1 and ((1 << i) | q) in quartic:
            r |= 1 << c
    rows13.append(r)
r13 = rank_f2(rows13)
print("quartic part of H: %d monomials" % len(quartic))
print("66 x 66 disjoint-pair contraction matrix over F_2: rank %d" % r22)
print("12 x 220 one-versus-three contraction matrix:      rank %d" % r13)
assert r22 == 30 and r13 == 12
print("30 > 28 = C(8,2)")

# ======================================================================
section("3. HC_4: polar radical of delta and its detection by H")
# ======================================================================
pol4 = polar_matrix(delta4, 12)
assert rank_f2(pol4) == 6
rad4 = kernel_f2(pol4, 12)
assert len(rad4) == 6
print("rank pol(delta) = 6, radical of dimension 6")


def fourth_difference(g, a, b, c, d):
    s = 0
    for m in range(16):
        x = 0
        for k, vct in enumerate((a, b, c, d)):
            if (m >> k) & 1:
                x ^= vct
        s ^= int(g[x])
    return s


basis12 = [1 << k for k in range(12)]
detected = 0
for mask in range(1, 64):
    h = 0
    for k in range(6):
        if (mask >> k) & 1:
            h ^= rad4[k]
    ok = any(fourth_difference(H4, h, a, b, c)
             for a, b, c in combinations(basis12, 3))
    detected += ok
print("nonzero radical directions h with some nonzero fourth difference"
      " of H in (h, e_i, e_j, e_k): %d of 63" % detected)
assert detected == 63
print("dimension count for 8 gates: 12 + 6 = 18 > 16")

# ======================================================================
section("4. HC_4: the 15-AND circuit")
# ======================================================================
idx4 = {a: k for k, a in enumerate(A4)}
C15 = Circuit(12)
tops = []
for a in (1, 2, 3):
    b, c = [v for v in (1, 2, 3) if v != a]
    X = lambda i, j: C15.form(x=[idx4[(i, j)]])
    g1 = C15.AND(X(a, b), X(b, c))
    g2 = C15.AND(C15.form(y=[g1]), X(c, 0))          # path a -> b -> c -> 0
    g3 = C15.AND(X(a, c), X(c, b))
    g4 = C15.AND(C15.form(y=[g3]), X(b, 0))          # path a -> c -> b -> 0
    g5 = C15.AND(X(0, a), C15.form(y=[g2, g4]))
    tops.append(g5)
out15 = C15.eval_all(C15.form(y=tops))
assert len(C15.gates) == 15 and (out15 == f4).all()
print("sum over a of x_{0a} (x_{ab} x_{bc} x_{c0} + x_{ac} x_{cb} x_{b0}):"
      " 15 AND gates, equal to HC_4 on all 4096 inputs")

# ======================================================================
section("5. HC_5: 2^20-point Walsh transform")
# ======================================================================
A5 = arcs(5)
M5 = cycle_masks(5)
assert len(A5) == 20 and len(M5) == 24
f5 = truth_table(M5, 20)
W5 = walsh(f5)
assert W5.size == 1048576
assert int((W5.astype(object) ** 2).sum()) == (1 << 40)  # Parseval, exact
assert (W5 != 0).all()
v5 = valuation(W5)
assert (v5 == 5).all()
vals5 = np.unique(W5)
print("HC_5: 20 arcs, 24 cycles, degree 5")
print("all 1,048,576 Walsh coefficients are nonzero with 2-adic valuation exactly 5")
print("distinct values: %d, min %d, max %d, W(0) = %d"
      % (vals5.size, int(vals5[0]), int(vals5[-1]), int(W5[0])))
assert vals5.size == 162 and int(vals5[0]) == -13024 and int(vals5[-1]) == 472928
print("=> J_1(HC_5) >= 20 - 5 = 15")
D5, delta5, H5 = digits(W5, 5)
pol5 = polar_matrix(delta5, 20)
assert rank_f2(pol5) == 6
rad5 = kernel_f2(pol5, 20)
assert len(rad5) == 14
print("D = W/32: rank pol(delta) = 6, radical of dimension 14")


# ======================================================================
section("6. HC_5: derivatives of the second digit along the radical")
# ======================================================================
from math import comb

# (a) the cubic part of Delta_h H is linear in h (deg H = 4); check that it
#     vanishes for the 14 basis vectors of the radical: its coefficient at
#     x_a x_b x_c is the third difference in e_a, e_b, e_c of Delta_h H at 0.
aH5 = anf(H5)
assert deg(aH5) == 4
idx20 = np.arange(1 << 20, dtype=np.int64)


def third_diffs_zero(g, h):
    for a, b, c in combinations(range(20), 3):
        s = 0
        for m in range(8):
            x = (((m & 1) << a) | (((m >> 1) & 1) << b) | (((m >> 2) & 1) << c))
            s ^= int(g[x ^ h]) ^ int(g[x])
        if s:
            return False
    return True


assert all(third_diffs_zero(H5, h) for h in rad5)
print("deg Delta_h H <= 2 for the 14 basis vectors of the radical (1140 cubic"
      " coefficients each), hence for all 16384 radical directions")

# (b) polar matrix of Delta_h H at 0 for every radical direction, and its rank
hs = np.zeros(1 << 14, dtype=np.int64)
for k, b in enumerate(rad5):
    hs[((np.arange(1 << 14) >> k) & 1).astype(bool)] ^= b
Hs = H5.astype(np.uint8)
rows = np.zeros((1 << 14, 20), dtype=np.uint32)
for i in range(20):
    for j in range(20):
        if i == j:
            continue
        ei, ej = 1 << i, 1 << j
        v = (Hs[hs ^ ei ^ ej] ^ Hs[hs ^ ei] ^ Hs[hs ^ ej] ^ Hs[hs]
             ^ Hs[ei ^ ej] ^ Hs[ei] ^ Hs[ej] ^ Hs[0])
        rows[:, i] |= (v.astype(np.uint32) << np.uint32(j))
# vectorized rank over F_2
R = rows.copy()
used = np.zeros(R.shape, dtype=bool)
rank = np.zeros(R.shape[0], dtype=np.int64)
ar = np.arange(R.shape[0])
for c in range(20):
    bit = ((R >> np.uint32(c)) & 1).astype(bool) & ~used
    has = bit.any(axis=1)
    piv = np.argmax(bit, axis=1)
    prow = R[ar, piv]
    hit = ((R >> np.uint32(c)) & 1).astype(bool)
    hit[ar, piv] = False
    upd = hit & has[:, None]
    R = np.where(upd, R ^ prow[:, None], R)
    used[ar[has], piv[has]] = True
    rank += has
pop = {}
for r in rank.tolist():
    pop[r] = pop.get(r, 0) + 1
print("rank of pol(Delta_h H) over the 2^14 radical directions:", dict(sorted(pop.items())))
assert pop == {0: 1, 6: 35, 8: 1, 10: 27, 12: 600, 14: 7320, 16: 8400}
assert rank[0] == 0  # h = 0 is the only direction of rank 0
N = {r // 2: c for r, c in pop.items()}
N[0] -= 1  # nonzero directions only

# (c) the counting inequality for n=20, s=15, beta=3 and every 0<=k<=u<=10
n5, s5, beta = 20, 15, 3
print(" u  first failing k   left   right")
for u in range(0, 2 * s5 - n5 + 1):
    first = None
    for k in range(u + 1):
        nu = max(0, n5 - s5 + u - beta - 2 * (u - k))
        left = comb(u, k) * (2 ** nu - 1)
        right = sum(N.get(j, 0) * comb(u - j, k - j) for j in range(k + 1))
        if left > right and first is None:
            first = (k, left, right)
    assert first is not None
    print("%2d  %8d       %6d  %6d" % (u, first[0], first[1], first[2]))
print("every u in 0..10 violates the inequality => J_1(HC_5) >= 16, J_2(HC_5) >= 15")


# ======================================================================
section("7. HC_4: two nine-gate functions that pass the modulus-8 test")
# ======================================================================
x12 = np.arange(4096, dtype=np.uint32)


def par(mask):
    v = np.zeros(4096, dtype=np.uint8)
    for k in range(12):
        if (mask >> k) & 1:
            v ^= ((x12 >> k) & 1).astype(np.uint8)
    return v


Z = [par(m) for m in (512, 128, 8, 2048, 64, 1024)]
Rr = [par(m) for m in (516, 144, 9, 2304, 66, 1056)]
base = (Z[0] & Z[1]) ^ (Z[2] & Z[3]) ^ (Z[4] & Z[5])
prod6 = np.ones(4096, dtype=np.uint8)
for r in Rr:
    prod6 &= 1 ^ r
for name, E in (("r1 r4", Rr[0] & Rr[3]), ("(z1 z2) r5", (Z[0] & Z[1]) & Rr[4])):
    g = base ^ prod6 ^ E
    Wg = walsh(g)
    assert (Wg % 8 == 0).all()
    m64 = int(((Wg - W4) % 64 == 0).sum())
    m128 = int(((Wg - W4) % 128 == 0).sum())
    print("E = %-11s: W/8 agrees with HC_4 mod 8 at %d/4096, mod 16 at %d/4096"
          % (name, m64, m128))
    assert m64 == 4096 and m128 == 2460


# ======================================================================
section("8. Width: disjoint cubics F_m")
# ======================================================================
def curve(m, w):
    if w <= 3 * m - 2:
        return 2 * m - (2 * (w - 1)) // 3
    return 1 if w == 3 * m - 1 else 0


for m in range(1, 6):
    n = 3 * m
    masks = [7 << (3 * i) for i in range(m)]
    Fm = truth_table(masks, n)
    WF = walsh(Fm)
    assert int(WF[0]) == 6 ** m and (valuation(WF) >= m).all()
    D = WF >> m
    tt = np.arange(1 << n)
    wt_t = np.array([popcount(int(v)) for v in tt])
    assert (D & 1).all() and ((D - (1 - 2 * ((m + wt_t) % 2))) % 4 == 0).all()
print("F_m, m = 1..5: W(0) = 6^m, W/2^m odd, W/2^m = (-1)^(m+|t|) mod 4 at every t"
      " => J_1(F_m) >= 2m")

# explicit panels of the upper bound, all inputs, m = 1..4, every width w
for m in range(1, 5):
    n = 3 * m
    x = np.arange(1 << n, dtype=np.uint32)
    bit = lambda k: ((x >> k) & 1).astype(np.uint8)
    a = [bit(3 * i) for i in range(m)]
    b = [bit(3 * i + 1) for i in range(m)]
    c = [bit(3 * i + 2) for i in range(m)]
    target = np.zeros(1 << n, dtype=np.uint8)
    for i in range(m):
        target ^= a[i] & b[i] & c[i]
    got = []
    for w in range(1, 3 * m + 1):
        if w == 3 * m:
            sent, gates, out = 3 * m, 0, target  # transmit all inputs
        elif w == 3 * m - 1:
            gates = 1
            sent = 3 * (m - 1) + 2
            out = (a[m - 1] & b[m - 1]) & c[m - 1]
            for i in range(m - 1):
                out ^= a[i] & b[i] & c[i]
        else:
            q, rho = divmod(w - 1, 3)
            pair = rho == 2
            rest = list(range(q + (1 if pair else 0), m))
            acc = np.zeros(1 << n, dtype=np.uint8)
            for i in rest:
                acc ^= (a[i] & b[i]) & c[i]          # 2 gates per block
            gates = 2 * len(rest) + (1 if pair else 0)
            sent = 3 * q + 1 + (2 if pair else 0)
            out = acc.copy()
            for i in range(q):
                out ^= a[i] & b[i] & c[i]            # decoder: transmitted triples
            if pair:
                out ^= (a[q] & b[q]) & c[q]          # decoder: pair product times c
        assert sent <= w and (out == target).all()
        got.append(gates)
    assert got == [curve(m, w) for w in range(1, 3 * m + 1)]
    print("F_%d: panels with gate counts %s for w = 1..%d, checked on all %d inputs"
          % (m, got, 3 * m, 1 << n))

print()
print("ALL CHECKS PASSED in %.1f s" % (time.time() - T0))
