"""Checks of the Beal session's results, Dec 21 morning (my own script; reads nothing from the collection).
Source: 5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/
Beal-middle-native-rate-reconstruction.md (cited by line). Part 1 recomputes the transcript's tables from its own
formulas. Part 2 tests the exact shared cost MC(AY) = sum over used blocks of max(m_i - 1, 0) (line 520) and the
single-point theorem C(g) - C(f) = n - 2 (line 314) by exhaustive search over circuits with s AND gates (each gate
ANDs two affine functions of the inputs and earlier gates; outputs are affine; XOR and constants are free)."""
import itertools, math
from fractions import Fraction as Fr
ok_all = True
def report(name, ok):
    global ok_all; ok_all &= ok; print(f"{name}: {ok}")
# ---------- Part 1: the tables ----------
k = 10
GM = lambda s, k: Fr(1, 2) + Fr(2**s, 2**(k + 1))
GP = lambda s, k: 1 - Fr(1, 2**(k + 1)) if s < k else Fr(1)
tab = ["50.0488", "50.0977", "50.1953", "50.3906", "50.7813", "51.5625", "53.1250", "56.2500", "62.5000", "75.0000"]
from decimal import Decimal, ROUND_HALF_UP
pct = lambda x: str((Decimal(x.numerator) / Decimal(x.denominator) * 100).quantize(Decimal("0.0001"), rounding=ROUND_HALF_UP))
report("line 159 table (k = 10): G_M(s) = 1/2 + 2^(s-k-1) and G_P(s) = 1 - 2^(-k-1) give every row (exact values, rounded half up)",
       all(pct(GM(s, k)) == tab[s] and pct(GP(s, k)) == "99.9512" for s in range(10))
       and GM(10, 10) == 1 and GP(10, 10) == 1)
report("line 185: error ratio (1 - G_M)/(1 - G_P) = 2^k - 2^s for every k <= 12, s < k",
       all((1 - GM(s, kk)) / (1 - GP(s, kk)) == 2**kk - 2**s for kk in range(1, 13) for s in range(kk)))
rows7 = [127, 126, 124, 120, 112, 96, 64]
report("line 193 table (k = 7): ratios 127, 126, ..., 64 and factors 2^s (2^(7-s) - 1)",
       all(2**7 - 2**s == rows7[s] == 2**s * (2**(7 - s) - 1) for s in range(7)))
h2 = lambda p: -p * math.log2(p) - (1 - p) * math.log2(1 - p)
ent = {2: (1.5, "0.543564"), 3: (2.0, "0.337290"), 5: (3.0, "0.116115"), 10: (5.5, "0.006075")}
report("line 461 table: H_min(M) = (k+1)/2 and H_min(P) = h2(2^(-k-1)) for k = 2, 3, 5, 10",
       all((kk + 1) / 2 == a and f"{h2(2**-(kk + 1)):.6f}" == b for kk, (a, b) in ent.items())
       and f"{h2(2**-21):.7f}" == "0.0000107")
errs = {2: ("37.5", "12.5", 3), 3: ("43.75", "6.25", 7), 4: ("46.875", "3.125", 15), 5: ("48.4375", "1.5625", 31),
        7: ("49.609375", "0.390625", 127)}
report("line 472 table: selector error 1/2 - 2^(-k-1), reversal error 2^(-k-1), ratio 2^k - 1",
       all(str(float(Fr(1, 2) - Fr(1, 2**(kk + 1))) * 100).rstrip('0').rstrip('.') == a and
           str(float(Fr(1, 2**(kk + 1))) * 100).rstrip('0').rstrip('.') == b and 2**kk - 1 == c for kk, (a, b, c) in errs.items()))
C1 = lambda w, k: k if w == k else max(0, 2 * k + 1 - w)
C0 = lambda w, k: 2 * k - w if 1 <= w <= k else max(0, 2 * k + 1 - w)
report("line 457: both cost curves give 10,10,9,8,6,4,2,1,0 at widths 10,11,12,13,15,17,19,20,21 (k = 10)",
       [C1(w, 10) for w in (10, 11, 12, 13, 15, 17, 19, 20, 21)] == [10, 10, 9, 8, 6, 4, 2, 1, 0] ==
       [C0(w, 10) for w in (10, 11, 12, 13, 15, 17, 19, 20, 21)])
CE = lambda w, n, d: n - w - 1 if w <= 2 * d else max(0, n - w)
report("line 498: one-event costs 6,5,4,3,3,2,1,0 at widths 1 to 8 (n = 8, d = 2)", [CE(w, 8, 2) for w in range(1, 9)] == [6, 5, 4, 3, 3, 2, 1, 0])
report("line 306: n = 20 changes 2 of 1,048,576 entries, Pr[f != g] = 2^(1-n), cost 0 -> 18",
       2**20 == 1048576 and Fr(2, 2**20) == Fr(1, 2**19) and 20 - 2 == 18)
# line 428: flip bit 0, then XOR each later coordinate with the previous original coordinate
def perm_order(r):
    def P(u): return tuple([1 ^ u[0]] + [u[i] ^ u[i - 1] for i in range(1, r)])
    order = 1
    for start in itertools.product((0, 1), repeat=r):
        x, c = P(start), 1
        while x != start: x, c = P(x), c + 1
        order = math.lcm(order, c)
    return order
cyc = {1: 2, 2: 4, 3: 4, 4: 8, 5: 8, 6: 8, 7: 8, 8: 16, 15: 16, 16: 32}
P2 = lambda u: (1 ^ u[0], u[1] ^ u[0])
orbit = [(0, 0)]
for _ in range(4): orbit.append(P2(orbit[-1]))
report("line 435 table: the map's order is the least power of two above r, for r = 1 to 8, 15, 16; 00 -> 10 -> 01 -> 11 -> 00",
       all(perm_order(r) == c == 2**(r.bit_length()) for r, c in cyc.items()) and orbit == [(0, 0), (1, 0), (0, 1), (1, 1), (0, 0)]
       and all(P2(P2(u)) == (u[0], 1 ^ u[1]) for u in itertools.product((0, 1), repeat=2)))
report("line 424: 2^H - 1 = 0, 1, 3, ..., 127 for 0 to 7 bits", [2**b - 1 for b in range(8)] == [0, 1, 3, 7, 15, 31, 63, 127])
# lines 101 to 131: the sequence 0,0,1,1
s = [0, 0, 1, 1]
comp = lambda j: [s[(c + j) % 4] for c in range(4)]
def cond_H(j):  # H(reading j later | original reading), uniform start
    H = 0.0
    for v in (0, 1):
        outs = [comp(j)[c] for c in range(4) if s[c] == v]
        p = sum(outs) / len(outs)
        H += 0.5 * (0 if p in (0, 1) else h2(p))
    return H
corr = lambda j: sum((1 - 2 * a) * (1 - 2 * b) for a, b in zip(s, comp(j))) / 4
report("lines 107 to 131: the composition table, forced at 2 and 4 compositions, entropy 0,1,0,1,0 and correlation 1,0,-1,0,1",
       comp(1) == [0, 1, 1, 0] and comp(2) == [1, 1, 0, 0] and [cond_H(j) for j in range(5)] == [0, 1, 0, 1, 0]
       and [corr(j) for j in range(5)] == [1, 0, -1, 0, 1])
pairs1 = [(s[c], s[(c + 1) % 4]) for c in range(4)]
triples = [(s[(c - 1) % 4], s[c], s[(c + 1) % 4]) for c in range(4)]
report("line 393: H(X_{i+1} | X_i) = 1 and H(X_{i+1} | X_i, X_{i-1}) = 0 on 0011 with uniform phase",
       all(sorted(b for a, b in pairs1 if a == v) == [0, 1] for v in (0, 1)) and
       len({(a, b): c for a, b, c in triples}) == len({(a, b) for a, b, c in triples}) and
       all(len({c for a, b, c in triples if (a, b) == ab}) == 1 for ab in {(a, b) for a, b, c in triples}))
# ---------- Part 2: exhaustive circuit search ----------
def tables(n):
    full = (1 << (1 << n)) - 1
    xs = [sum(1 << p for p in range(1 << n) if p >> i & 1) for i in range(n)]
    return full, xs
def span_has(basis, v):
    for b in basis: v = min(v, v ^ b)
    return v == 0
def add_basis(basis, v):
    for b in basis: v = min(v, v ^ b)
    return basis + [v] if v else basis
def forms(gens):
    out = [0]
    for g in gens: out = out + [f ^ g for f in out]
    return out
def computable(n, targets, s):
    """Is there a circuit with s AND gates whose outputs' affine span contains every target?"""
    full, xs = tables(n)
    base = [full] + xs
    def rec(gens, basis, left):
        if all(span_has(basis, t) for t in targets): return True
        if left == 0: return False
        F = forms(gens)
        for i in range(len(F)):
            for j in range(i, len(F)):
                g = F[i] & F[j]
                if span_has(basis, g): continue
                if rec(gens + [g], add_basis(basis, g), left - 1): return True
        return False
    b0 = []
    for v in base: b0 = add_basis(b0, v)
    return rec(base, b0, s)
def mc(n, targets, smax):
    for s in range(smax + 1):
        if computable(n, targets, s): return s
    return None
def block_targets(n, blocks, A):
    full, xs = tables(n)
    Y, i = [], 0
    for m in blocks:
        y = full
        for t in range(i, i + m): y &= xs[t]
        Y.append(y if m else full); i += m
    T = []
    for row in A:
        v = 0
        for a, y in zip(row, Y):
            if a: v ^= y
        T.append(v)
    return T
cases = [  # (n, block sizes, output matrix A)
    (2, [2], [[1]]), (3, [3], [[1]]), (3, [2, 1], [[1, 1]]), (4, [2, 2], [[1, 0], [0, 1]]), (4, [2, 2], [[1, 1]]),
    (4, [2, 2], [[1, 0], [1, 1]]), (4, [3, 1], [[1, 1]]), (4, [2, 1, 1], [[1, 1, 0], [0, 1, 1]]), (4, [4], [[1]]),
    (4, [2, 2], [[0, 1]]), (4, [3, 1], [[0, 1]]), (4, [1, 1, 1, 1], [[1, 1, 1, 1]])]
formula = lambda blocks, A: sum(max(m - 1, 0) for i, m in enumerate(blocks) if any(r[i] for r in A))
res = [(n, b, A, mc(n, block_targets(n, b, A), formula(b, A)), formula(b, A)) for n, b, A in cases]
report(f"line 520: MC(AY) = sum of max(m_i - 1, 0) over used blocks, by exhaustive search on {len(cases)} instances (n <= 4, costs 0 to 3)",
       all(got == want for _, _, _, got, want in res))
full3, xs3 = tables(3)
maj = (xs3[0] & xs3[1]) ^ (xs3[0] & xs3[2]) ^ (xs3[1] & xs3[2])
report("control: the search gives majority of three cost 1 ((x1+x2)(x1+x3)+x1) and x1x2x3 cost 2", mc(3, [maj], 3) == 1 and mc(3, [xs3[0] & xs3[1] & xs3[2]], 3) == 2)
def single_point(n):
    full, xs = tables(n)
    H = [p for p in range(1 << n) if not (p & 1)]          # the hyperplane x_0 = 0
    f = sum(1 << p for p in H)
    out = set()
    for p in H:
        for q in range(1 << n):
            if q in H: continue
            g = f ^ (1 << p) ^ (1 << q)
            out.add(mc(n, [g], n - 2))
    return out
report("line 314: moving one point of a hyperplane gives cost exactly n - 2, for every inside and outside point (n = 3, 4)",
       single_point(3) == {1} and single_point(4) == {2})
print("PASS" if ok_all else "FAIL")
