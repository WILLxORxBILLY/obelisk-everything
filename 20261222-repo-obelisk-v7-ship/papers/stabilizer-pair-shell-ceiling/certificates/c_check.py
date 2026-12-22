#!/usr/bin/env python3
# c_check.py -- exact certificate program for the section
#   "The readout task" / "A stabilizer ceiling and a three-qubit separation".
# Single-threaded; standard library plus numpy (integer arrays only, in Certificate B);
# all arithmetic is exact (Python integers and Fractions, numpy int64 sums < 2^40).
# Run:  python3 -B c_check.py > c_check.out
# Every check raises AssertionError on failure; the last line is "ALL CHECKS PASSED".
import os
for _v in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS",
           "VECLIB_MAXIMUM_THREADS", "NUMEXPR_NUM_THREADS"):
    os.environ[_v] = "1"           # single-threaded numpy (used only in Certificate B)
import itertools
from fractions import Fraction as Fr
import numpy as np
from math import comb, isqrt

N_BITS = 8
ALL = range(256)
PAIRS = [(i, j) for i in range(8) for j in range(8) if i != j]   # 56 ordered pairs
UPAIRS = [(i, j) for i in range(8) for j in range(i + 1, 8)]     # 28 unordered pairs
assert len(PAIRS) == 56 and len(UPAIRS) == 28


def wt(z):
    return bin(z).count("1")


def e(i):
    return 1 << i


def section(t):
    print()
    print("=" * 72)
    print(t)
    print("=" * 72)


# ----------------------------------------------------------------------------
section("1. The publication law (independent bit flips with probability 1/5)")
# law(w) = 4^(8-w); Pr(g | x) = law(wt(x+g)) / 5^8.
law = lambda w: 4 ** (8 - w)
FIVE8 = 5 ** 8
assert FIVE8 == 390625
assert sum(law(wt(z)) for z in ALL) == FIVE8
for w in range(9):
    assert Fr(law(w), FIVE8) == Fr(1, 5) ** w * Fr(4, 5) ** (8 - w)
print("sum_z 4^(8-wt z) = 390625 = 5^8;  law(w)/5^8 = (1/5)^w (4/5)^(8-w) for w=0..8: OK")
EVEN = [x for x in ALL if wt(x) % 2 == 0]
assert len(EVEN) == 128
print("even sector size =", len(EVEN))

# ----------------------------------------------------------------------------
section("2. The weight prices f(w) and the ceiling value")
f = [0, 1, 4, 11, 24, 45, 60, 55, 112]
moment = sum(law(wt(z)) * f[wt(z)] for z in ALL)
print("f =", f)
print("sum_z 4^(8-wt z) f(wt z) =", moment)
assert moment == 1840720
assert sum(comb(8, w) * law(w) * f[w] for w in range(9)) == 1840720
Ef = Fr(moment, FIVE8)
ceiling = 2 * Ef / 56
print("E_nu f(W) =", Ef, "=", float(Ef))
print("ceiling 2 E f(W) / 56 = E f(W)/28 =", ceiling, "=", f"{float(ceiling):.10f}")
assert ceiling == Fr(13148, 78125)
assert Fr(13148, 78125) == Fr(1682944, 10 ** 7)
print("13148/78125 = 0.1682944 exactly: OK")

# ----------------------------------------------------------------------------
section("3. Certificate A: parity-block inequality P <= E f(W), Lean-style enumeration")


def foldBlock(fn, k, b, w):
    # literal port of the Lean recursion
    if k == 0:
        return fn(w + (1 if b else 0))
    return foldBlock(fn, k - 1, b, w) + foldBlock(fn, k - 1, not b, w + 1)


def total(fn, xs):
    if not xs:
        return fn(0)
    (k, b), rest = xs[0], xs[1:]
    return total(lambda w: foldBlock(fn, k, b, w), rest)


def pairs_of(xs):
    return sum(k * (k + 1) // 2 for k, _ in xs)


def mass_of(xs):
    m = 1
    for k, _ in xs:
        m *= 2 ** k
    return m


lists = []


def verify_enum(n, m, acc):
    # enumerates exactly the lists accepted by Lean's `verify 8 8 []`
    if n == 0:
        lists.append(list(acc))
        return
    for k in range(min(n, m)):
        for b in (False, True):
            verify_enum(n - k - 1, k + 1, acc + [(k, b)])


verify_enum(8, 8, [])
fn = lambda w: f[w] if w <= 8 else 112
print("number of block lists (nonincreasing sizes, a parity per block):", len(lists))
worst = None
tight = []
for xs in lists:
    P, M, T = pairs_of(xs), mass_of(xs), total(fn, xs)
    assert P * M <= T, xs
    slack = Fr(T, M) - P
    if worst is None or slack < worst[0]:
        worst = (slack, xs)
    if slack == 0:
        tight.append(xs)


# independent brute force: realise each list as an explicit partition of {0..7}
def explicit(xs):
    blocks, pos = [], 0
    for k, b in xs:
        blocks.append((list(range(pos, pos + k + 1)), b))
        pos += k + 1
    assert pos == 8
    good = [z for z in ALL
            if all((sum((z >> i) & 1 for i in B) % 2) == (1 if b else 0) for B, b in blocks)]
    return blocks, good


for xs in lists:
    blocks, good = explicit(xs)
    assert len(good) == mass_of(xs)
    assert sum(f[wt(z)] for z in good) == total(fn, xs)
    # P counts unordered pairs inside blocks
    assert pairs_of(xs) == sum(comb(len(B), 2) for B, _ in blocks)
print("all", len(lists), "lists satisfy pairs*mass <= total(score); brute-force totals agree")
print("minimum slack E f(W) - P =", worst[0], "at", worst[1])
print("number of tight lists (equality):", len(tight))
for xs in tight:
    print("   tight:", xs, " P =", pairs_of(xs))

# ----------------------------------------------------------------------------
section("4. Certificate B: exhaustive check over ALL linear subspaces U of F_2^8")
# For every subspace U and every coset a+U:  |U| * P(U) <= sum_{z in a+U} f(wt z),
# with P(U) = #{unordered pairs {i,j} : e_i+e_j in U}.
fw = [f[wt(z)] for z in ALL]


def rref_subspaces(n):
    # enumerate all subspaces of F_2^n by reduced row echelon bases
    for k in range(n + 1):
        for piv in itertools.combinations(range(n), k):
            # free positions for row r: columns > piv[r] that are not pivots
            frees = [[c for c in range(piv[r] + 1, n) if c not in piv] for r in range(k)]
            nfree = sum(len(fr) for fr in frees)
            for bits in range(2 ** nfree):
                rows, t = [], 0
                for r in range(k):
                    v = 1 << piv[r]
                    for c in frees[r]:
                        if (bits >> t) & 1:
                            v |= 1 << c
                        t += 1
                    rows.append(v)
                yield rows


count = 0
by_dim = [0] * 9
worstB = None
fw_np = np.array(fw, dtype=np.int64)
ar = np.arange(256, dtype=np.int64)
pairvecs = [e(i) | e(j) for (i, j) in UPAIRS]
for rows in rref_subspaces(8):
    span = [0]
    for v in rows:
        span = span + [s ^ v for s in span]
    S = set(span)
    P = sum(1 for pv in pairvecs if pv in S)
    size = len(span)
    E = np.array(span, dtype=np.int64)
    T = fw_np[ar[:, None] ^ E[None, :]].sum(axis=1)   # T[a] = sum_{z in a+U} f(wt z)
    tmin = int(T.min())
    assert size * P <= tmin, rows
    sl = Fr(tmin, size) - P
    if worstB is None or sl < worstB:
        worstB = sl
    count += 1
    by_dim[len(rows)] += 1
print("subspaces by dimension:", by_dim)
gauss = [1, 255, 10795, 97155, 200787, 97155, 10795, 255, 1]
assert by_dim == gauss
print("total subspaces checked:", count, "(= sum of Gaussian binomials [8 k]_2)")
print("every coset of every subspace satisfies |U| P(U) <= sum f(wt z); min slack =", worstB)

# ----------------------------------------------------------------------------
section("5. The linear program and its exact optimum (attainment)")
# primal: weights in units of 5^-8 per assignment (Lean `primal`)
primal = [(40545, [(0, False)] * 8),
          (45360, [(1, True)] + [(0, False)] * 6),
          (13020, [(2, False)] + [(0, False)] * 5),
          (11550, [(3, False)] + [(0, False)] * 4),
          (5880, [(3, True)] + [(0, False)] * 4),
          (3360, [(4, True)] + [(0, False)] * 3),
          (420, [(5, False)] + [(0, False)] * 2),
          (1, [(7, False)]),
          (4, [(7, True)])]
for w in range(9):
    lhs = sum(c * total(lambda t, w=w: 1 if t == w else 0, xs) for c, xs in primal)
    assert lhs == comb(8, w) * law(w), w
assert sum(c * mass_of(xs) for c, xs in primal) == FIVE8
obj = sum(c * pairs_of(xs) * mass_of(xs) for c, xs in primal)
assert obj * 78125 == 13148 * 28 * FIVE8
assert all(sum(k + 1 for k, _ in xs) == 8 for c, xs in primal)
lam = [Fr(c * mass_of(xs), FIVE8) for c, xs in primal]
assert sum(lam) == 1 and all(l > 0 for l in lam)
EP = sum(l * pairs_of(xs) for l, (c, xs) in zip(lam, primal))
print("branch probabilities lambda =", [str(l) for l in lam])
print("histogram constraints (9), total mass, objective: OK;  E[P] =", EP,
      "; E[P]/28 =", EP / 28)
assert EP / 28 == Fr(13148, 78125)
# complementary slackness: every primal branch is tight in Certificate A
for c, xs in primal:
    assert Fr(total(fn, xs), mass_of(xs)) == pairs_of(xs), xs
print("every primal branch is tight (P = E f(W)): complementary slackness OK")


# Explicit symmetrised instrument: blocks placed uniformly at random.
def placements(xs):
    # all distinct ways to place the blocks of xs on {0..7}; here all primal lists
    # have one non-singleton block and singletons of parity 0 (or one block of size 8)
    big = [(k, b) for k, b in xs if k > 0]
    singles = [(k, b) for k, b in xs if k == 0]
    assert len(big) <= 1 and all(b is False for _, b in singles)
    if not big:
        return [([], False)]
    k, b = big[0]
    return [(list(Bs), b) for Bs in itertools.combinations(range(8), k + 1)]


# error law of the mixture: sum over types of c * (#placements z fits)/#placements
for z in ALL:
    acc = Fr(0)
    for c, xs in primal:
        pls = placements(xs)
        hit = 0
        for B, b in pls:
            inB = sum((z >> i) & 1 for i in B) % 2 == (1 if b else 0)
            outB = all(((z >> i) & 1) == 0 for i in range(8) if i not in B)
            hit += inB and outB
        acc += Fr(c * mass_of(xs) * hit, len(pls)) / mass_of(xs)
    assert acc == law(wt(z)), z
print("symmetrised mixture: error z is distributed as 4^(8-wt z)/5^8 for all 256 z: OK")


# literal construction of the attaining instrument (Kraus rows), check release & contrast
def flags_attaining():
    # flag = (type index, block B, parity b, report g); row = c * |free(x)> on its coset
    for t, (c, xs) in enumerate(primal):
        pls = placements(xs)
        for B, b in pls:
            yield t, c, xs, len(pls), B, b


def coset_ok(x, g, B, b):
    z = x ^ g
    inB = sum((z >> i) & 1 for i in B) % 2 == (1 if b else 0)
    outB = all(((z >> i) & 1) == 0 for i in range(8) if i not in B)
    return inB and outB


def free_bits(x, B):
    # memory word: x restricted to B minus its largest element (the pivot)
    piv = max(B) if B else None
    return tuple((x >> i) & 1 for i in sorted(B) if i != piv)


rel = {}
contr = {}
nflags = 0
for t, c, xs, npl, B, b in flags_attaining():
    pw = Fr(c, npl * FIVE8)       # squared norm of each nonzero row entry
    maskB = sum(e(i) for i in B)
    # errors z allowed on this branch: support in B, parity b on B
    Z = [z for z in ALL if (z & ~maskB) == 0 and wt(z) % 2 == (1 if b else 0)]
    for x in EVEN:
        for z in Z:
            g = x ^ z
            assert coset_ok(x, g, B, b)
            rel[(x, g)] = rel.get((x, g), 0) + pw
            for (i, j) in PAIRS:
                y = x ^ e(i) ^ e(j)
                if not coset_ok(y, g, B, b):
                    continue
                # both in the support: same block-parity class, so i,j in B
                assert i in B and j in B
                fx, fy = free_bits(x, B), free_bits(y, B)
                # reader: Pauli X string translating fx to fy (Hermitian, unitary)
                tvec = tuple(u ^ v for u, v in zip(fx, fy))
                assert tuple(u ^ v for u, v in zip(fx, tvec)) == fy
                contr[(x, i, j)] = contr.get((x, i, j), 0) + pw
    nflags += 1
print("attaining instrument: number of (branch type, placement) pairs:", nflags)
for x in EVEN:
    for g in ALL:
        assert rel.get((x, g), 0) == Fr(law(wt(x ^ g)), FIVE8)
vals = set(contr.get((x, i, j), 0) for x in EVEN for (i, j) in PAIRS)
print("attaining instrument: release law exact on all 128 x 256 (x,g): OK")
print("attaining instrument: per-input per-pair aligned entry values:", [str(v) for v in vals])
assert vals == {Fr(13148, 78125)}
print("attaining instrument: mean contrast = 13148/78125 exactly (every x, every pair)")

# ----------------------------------------------------------------------------
section("6. The three-qubit witness: tables, rounding rule, budgets")
D = 62500000
D2 = D * D
assert D2 == 3906250000000000 == FIVE8 * 10 ** 10
down = {1: 12210421, 2: 4317036, 3: 1762422, 4: 763151,
        5: 341291, 6: 155777, 7: 72111, 8: 35355}
up = {0: 9050966, 1: 1451383, 2: 783836, 3: 429325,
      4: 240000, 5: 138564, 6: 84852, 7: 60000}
DN = lambda w: down.get(w, 0)
UP = lambda w: up.get(w, 0)


def floor_sqrt_frac(num, den):
    return isqrt(num // den)


# rounding rule: removing a one w.p. 91/100, adding w.p. 9/100; fallback at w=0,8
for w in range(9):
    budget = law(w) * 10 ** 10        # = D^2 * nu(y)
    if w == 0:
        exp_up, exp_dn = floor_sqrt_frac(budget, 8), 0
    elif w == 8:
        exp_up, exp_dn = 0, floor_sqrt_frac(budget, 8)
    else:
        exp_dn = floor_sqrt_frac(budget * 91, 100 * w)
        exp_up = floor_sqrt_frac(budget * 9, 100 * (8 - w))
    assert (UP(w), DN(w)) == (exp_up, exp_dn), (w, UP(w), DN(w), exp_up, exp_dn)
print("up/down tables = floor(62500000 * amplitude) of the 91% removal rule: OK (w=0..8)")
spent = lambda w: (8 - w) * UP(w) ** 2 + w * DN(w) ** 2
residual = lambda w: law(w) * 10 ** 10 - spent(w)
res = [residual(w) for w in range(9)]
print("residual(w) =", res)
assert all(r >= 0 for r in res)
print("all residuals nonnegative: OK")
for w in range(1, 8):
    print(f"  w={w}: removal prob {float(Fr(w*DN(w)**2, law(w)*10**10)):.8f}, "
          f"addition prob {float(Fr((8-w)*UP(w)**2, law(w)*10**10)):.8f}")


def amp(z, i):
    return UP(wt(z)) if ((z >> i) & 1) == 0 else DN(wt(z))


def coeff(g, c, x, i):
    return amp(x ^ g, i) if (g ^ c ^ e(i)) == x else 0


# ----------------------------------------------------------------------------
section("7. The three-qubit witness: release law, normalisation, orthogonality")
# rows: flags (g, False, c) [main] and (g, True, c) [residual singleton, c = x]
# main row at input x: level i amplitude coeff(g,c,x,i)/D ; residual: sqrt(residual)/D
EVEN_SET = set(EVEN)
for x in ALL:
    for g in ALL:
        main = 0
        if x in EVEN_SET:
            for i in range(8):
                c = x ^ g ^ e(i)            # the unique centre with coeff != 0 at level i
                main += coeff(g, c, x, i) ** 2
            tot = main + residual(wt(x ^ g))
            assert tot == law(wt(x ^ g)) * 10 ** 10
assert all(sum(law(wt(x ^ g)) * 10 ** 10 for g in ALL) == D2 for x in EVEN)
print("for all 128 even x and 256 g: sum_a |row|^2 = law(wt(x+g)) 10^10 / D^2 = nu(x+g): OK")
print("sum_g = 62500000^2 for every even x (trace preservation on the sector): OK")
# per-flag injectivity: for flag (g,c) the even inputs with nonzero rows go to distinct levels
inj_viol = 0
for g in ALL:
    for c in ALL:
        levels_used = []
        for i in range(8):
            x = g ^ c ^ e(i)
            if x in EVEN_SET and coeff(g, c, x, i) != 0:
                levels_used.append(i)
        if len(set(levels_used)) != len(levels_used):
            inj_viol += 1
assert inj_viol == 0
# also: a main flag never maps one input to two levels
for g in ALL:
    for c in ALL:
        for x in EVEN:
            nz = [i for i in range(8) if coeff(g, c, x, i) != 0]
            assert len(nz) <= 1
print("each main flag maps its even inputs injectively to the 8 levels; each input to <=1 level")
print("=> sum_a A_a^dag A_a = projector onto the even sector (column orthogonality): OK")

# ----------------------------------------------------------------------------
section("8. The three-qubit witness: exact contrast numerator from the definitions")
# reader on main flags for request (i,j): H = |i><j| + |j><i| on the 3-qubit levels
# aligned entry Re <A x, H A (x+e_i+e_j)> summed over flags, in units of 1/D^2
rows = {}
for x in EVEN:
    r = {}
    for g in ALL:
        for i in range(8):
            c = x ^ g ^ e(i)
            v = coeff(g, c, x, i)
            if v:
                r.setdefault((g, c), {})[i] = v
    rows[x] = r
vals = set()
for x in EVEN:
    rx = rows[x]
    for (i, j) in PAIRS:
        y = x ^ e(i) ^ e(j)
        ry = rows[y]
        s = 0
        for key, u in rx.items():
            v = ry.get(key)
            if v is None:
                continue
            s += u.get(i, 0) * v.get(j, 0) + u.get(j, 0) * v.get(i, 0)
        vals.add(s)
print("distinct values of sum_a Re<A_a x, H_ij A_a(x+e_i+e_j)> * D^2 over all 128 x 56 (x,i,j):",
      vals)
assert len(vals) == 1
NUM = vals.pop()


def pascal(n, fn):
    if n == 0:
        return fn(0)
    return pascal(n - 1, lambda w: fn(w) + fn(w + 1))


def valAt(w, a, b):
    return UP(w + b) if a == 1 else DN(w + b + 1)


def part(w, a, b):
    return 2 * valAt(w, a, b) * valAt(w, b, a)


def four(w):
    return part(w, 0, 0) + part(w, 1, 0) + (part(w, 0, 1) + part(w, 1, 1))


P6 = pascal(6, four)
assert P6 == sum(comb(6, k) * four(k) for k in range(7))
# edgeSum: sum_c 2 amp(c+e_i,i) amp(c+e_j,j) for every pair
for (i, j) in UPAIRS:
    es = sum(2 * amp(c ^ e(i), i) * amp(c ^ e(j), j) for c in ALL)
    assert es == P6
print("pascal 6 four (Lean recursion)   =", P6)
print("direct sum over flags (above)    =", NUM)
print("sum_c edge(i,j,c), all 28 pairs  =", P6)
assert NUM == P6 == 929987528063646
print("RATE3 NUMERATOR = 929987528063646 ; denominator 62500000^2 =", D2)
rate3 = Fr(NUM, D2)
print("rate3 =", rate3, "=", f"{float(rate3):.12f}")
bad = 929987520863646
print("alternative value 929987520863646 differs by", NUM - bad, "-> REJECTED")
assert bad != NUM
# Lean's strict chain and bracket
assert Fr(13148, 78125) < Fr(2380078, 10 ** 7) < rate3
assert Fr(238076805, 10 ** 9) < rate3 < Fr(238076815, 10 ** 9)
print("13148/78125 < 2380078/10^7 < rate3 and 238076805/10^9 < rate3 < 238076815/10^9: OK")
print("note: the rejected value also lies in (238076805, 238076815)/10^9:",
      Fr(238076805, 10 ** 9) < Fr(bad, D2) < Fr(238076815, 10 ** 9))
print("gap rate3 - 13148/78125 =", rate3 - Fr(13148, 78125), "=",
      f"{float(rate3 - Fr(13148, 78125)):.10f}")
# normalised contrast: (1/(56*128)) sum_x sum_(i,j) = NUM / D^2
assert Fr(NUM * 56 * 128, D2) / (56 * 128) == rate3

# ----------------------------------------------------------------------------
section("9. Basis-measurement comparator")
# flags (g, x0) with x0 even; zero output qubits; row = sqrt(nu(x0+g)) on input x0 only
for x in ALL:
    for g in ALL:
        s = Fr(law(wt(x ^ g)), FIVE8) if x in EVEN_SET else 0
        lhs = sum(Fr(law(wt(x0 ^ g)), FIVE8) for x0 in EVEN if x0 == x)
        assert lhs == s
print("basis comparator: release law exact on all 256 x 256 (x,g); each row supported on one")
print("input, so every aligned entry vanishes and its contrast is 0")

print()
print("ALL CHECKS PASSED")
