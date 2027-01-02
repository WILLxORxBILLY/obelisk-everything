"""Section 50, failed routes: the 2-adic dominance test.  det[mu | u^S] = sum_i a_i 2^(-n i) D(S + {i}); checks whether one term
has the least 2-adic valuation (plain), and whether the tied group sums strictly below the next level (refined).  m = 2..7."""
import itertools, math, sys
from fractions import Fraction as Fr
def v2(x):
    if x == 0: return 10**9
    x = Fr(x); a, b = x.numerator, x.denominator; v = 0
    while a % 2 == 0: a //= 2; v += 1
    while b % 2 == 0: b //= 2; v -= 1
    return v
def bareiss(M):
    M = [row[:] for row in M]; n = len(M); prev = 1; sgn = 1
    for c in range(n - 1):
        piv = next((r for r in range(c, n) if M[r][c] != 0), None)
        if piv is None: return 0
        if piv != c: M[c], M[piv] = M[piv], M[c]; sgn = -sgn
        for r in range(c + 1, n):
            for k in range(c + 1, n): M[r][k] = (M[r][k] * M[c][c] - M[r][c] * M[c][k]) // prev
        prev = M[c][c]
    return sgn * M[n - 1][n - 1]
def polymul(a, b):
    out = [Fr(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): out[i + j] += x * y
    return out
for m in range(2, 8):
    n = m + 1
    L = [Fr(1, 2 ** s) - Fr(2 ** s - 1, 2 ** n) for s in range(m + 1)]
    u = [2 ** (n - s) - 2 ** s + 1 for s in range(m + 1)]
    # A(x) = sum_i 2^(i(i+3)/2) p_i(x), p_i(x) = prod_{s=0}^{i-1} (x - L_{m-s})
    A = [Fr(0)] * (m + 1); p = [Fr(1)]
    for i in range(m + 1):
        for k, c in enumerate(p): A[k] += 2 ** (i * (i + 3) // 2) * c
        p = polymul(p, [-L[m - i], Fr(1)])
    # sanity: A(K) applied to delta_m gives tau?  check via eigen-values: W = A/A(1) should satisfy the matching system
    from f18_process import laws_int
    Lw = laws_int(m, m)
    Pt = [[Fr(Lw[t][j], 2 ** ((m + 1) * t)) for j in range(m + 1)] for t in range(m + 1)]
    Aone = sum(A)
    mix = [sum(A[t] / Aone * Pt[t][j] for t in range(m + 1)) for j in range(m + 1)]
    tau = [Fr(math.prod(2 ** i - 1 for i in range(j + 1, m + 1))) for j in range(m + 1)]; s = sum(tau); tau = [x / s for x in tau]
    ok = mix == tau
    uniq = 0; tot = 0; ties = []
    for S in itertools.combinations(range(2 * m + 1), m):
        vals = []
        for i in range(m + 1):
            if i in S or A[i] == 0: continue
            T = [i] + list(S)
            D = bareiss([[u[r] ** t for t in T] for r in range(m + 1)])
            vals.append((v2(A[i]) - n * i + v2(D), i))
        vals.sort(); tot += 1
        if not vals: ties.append((S, "all terms vanish")); continue
        if len(vals) == 1 or vals[0][0] < vals[1][0]: uniq += 1
        else: ties.append((S, vals[:3]))
    print(f"m={m}: W = A/A(1) reproduces tau: {ok} | v2 of A's coefficients: {[v2(a) for a in A]} | unique least-valuation term in {uniq}/{tot} sets; first ties: {ties[:2]}", flush=True)

print("--- refined: tie groups, the valuation of their sum, and the next valuation level ---")
import collections
for m in range(3, 8):
    n = m + 1
    L = [Fr(1, 2 ** s) - Fr(2 ** s - 1, 2 ** n) for s in range(m + 1)]
    u = [2 ** (n - s) - 2 ** s + 1 for s in range(m + 1)]
    A = [Fr(0)] * (m + 1); p = [Fr(1)]
    for i in range(m + 1):
        for k, c in enumerate(p): A[k] += 2 ** (i * (i + 3) // 2) * c
        p = polymul(p, [-L[m - i], Fr(1)])
    stat = collections.Counter(); fail = []
    for S in itertools.combinations(range(2 * m + 1), m):
        terms = []
        for i in range(m + 1):
            if i in S or A[i] == 0: continue
            T = [i] + list(S)
            D = bareiss([[u[r] ** t for t in T] for r in range(m + 1)])
            terms.append(A[i] * Fr(1, 2 ** (n * i)) * D)
        vs = sorted(v2(t) for t in terms); mn = vs[0]
        grp = [t for t in terms if v2(t) == mn]; nxt = next((v for v in vs if v > mn), 10 ** 9)
        vg = v2(sum(grp)); tot = v2(sum(terms))
        stat[(len(grp), vg - mn, min(nxt - mn, 9), tot - mn)] += 1
        if vg >= nxt: fail.append(S)
    print(f"m={m}: (group size, v(group sum)-min, next-min capped at 9, v(total)-min): {dict(sorted(stat.items()))} | group sum not strictly below next level in {len(fail)} sets")
