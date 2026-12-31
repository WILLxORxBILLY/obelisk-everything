"""Checks of the Fork session (T04), Dec 21, 12:19 to 8:17 AM (my own script; reads nothing from the collection).
Source: 5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!
01-previous/Fork-Blueprint-arc.md (a reconstruction from screen recordings; cited by section)."""
import itertools, math
from fractions import Fraction as Fr
import numpy as np
ok_all = True
def report(name, ok):
    global ok_all; ok_all &= ok; print(f"{name}: {ok}")
# F02: Boolean functions with at most two essential coordinates number 2 + 2n + 10 C(n, 2)
def essential(f, n):
    return sum(1 for i in range(n) if any(f >> x & 1 != f >> (x ^ (1 << i)) & 1 for x in range(1 << n)))
cnt = {n: sum(1 for f in range(1 << (1 << n)) if essential(f, n) <= 2) for n in (1, 2, 3, 4)}
report("F02: Boolean functions of n inputs with at most two essential coordinates number 2 + 2n + 10 C(n,2), n = 1 to 4 (all 65,536 at n = 4)",
       all(cnt[n] == 2 + 2 * n + 10 * math.comb(n, 2) for n in cnt))
# F05: F = abc; every pairwise mixed test vanishes at 0 while the triple one does not
F = lambda a, b, c: a & b & c
D = lambda f, i: (lambda *v: f(*v) ^ f(*[x ^ (1 if j == i else 0) for j, x in enumerate(v)]))
pts = list(itertools.product((0, 1), repeat=3))
report("F05: F = abc has D_aD_bF = c, D_aD_cF = b, D_bD_cF = a, D_aD_bD_cF = 1, so at 0 every pairwise test is 0 while the triple effect is present",
       all(D(D(F, 0), 1)(*v) == v[2] and D(D(F, 0), 2)(*v) == v[1] and D(D(F, 1), 2)(*v) == v[0] and D(D(D(F, 0), 1), 2)(*v) == 1 for v in pts))
# F01: signed involutions U_u V_v realized by Pauli matrices on F2^2: UVUV = (-1)^beta I, ten +I and six -I
I2 = np.eye(2); X = np.array([[0, 1], [1, 0]]); Z = np.array([[1, 0], [0, -1]]); Y = 1j * X @ Z   # Hermitian, Y @ Y = I
P = {(0, 0): I2, (1, 0): X, (0, 1): Z, (1, 1): Y}
beta = lambda u, v: (u[0] * v[1] + u[1] * v[0]) % 2
signs = [round(np.trace(P[u] @ P[v] @ P[u] @ P[v]).real / 2) for u in P for v in P]
report("F01: with Pauli words for the 4 vectors of F2^2, UVUV = (-1)^beta(u,v) I on all 16 pairs: ten +I and six -I",
       signs.count(1) == 10 and signs.count(-1) == 6 and all(round(np.trace(P[u] @ P[v] @ P[u] @ P[v]).real / 2) == (-1)**beta(u, v) for u in P for v in P))
# F06/F07: Bloch disk entropy and cone exterior fractions
h2 = lambda p: 0.0 if p in (0, 1) else -p * math.log2(p) - (1 - p) * math.log2(1 - p)
report("F07: S = H2((1 + r)/2) is 1 bit at the center, 0.811 halfway and 0 at the rim; cone exterior 0, 43.75, 75, 93.75, 100 percent at heights 0, .25, .5, .75, 1",
       h2(0.5) == 1 and f"{h2(0.75):.3f}" == "0.811" and h2(1.0) == 0 and [100 * (1 - (1 - h)**2) for h in (0, .25, .5, .75, 1)] == [0, 43.75, 75, 93.75, 100])
alpha = 2 * math.asin(1 / 8)
report("F07: with alpha = 2 arcsin(1/8), a gap 2 pi/n above alpha (n <= 25) makes a balanced oriented interaction impossible, a double gap above alpha (n <= 50) forces the successor pairing, and from 51 several are possible",
       max(n for n in range(3, 200) if 2 * math.pi / n > alpha) == 25 and max(n for n in range(3, 200) if 4 * math.pi / n > alpha) == 50)
report("F07: at n = 52 the second-successor pairing splits into gcd(2,52) = 2 cycles of 26, the successor pairing is one 52-cycle", math.gcd(2, 52) == 2 and 52 // 2 == 26)
# F09: I - W^2 = (1 - m^2)/2 [[1,-1],[-1,1]] for W = [[1-p, p],[p, 1-p]], m = 1 - 2p (exact, many p)
def chk(p):
    W = [[1 - p, p], [p, 1 - p]]
    W2 = [[sum(W[i][k] * W[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
    m = 1 - 2 * p
    return all((1 if i == j else 0) - W2[i][j] == (1 - m * m) / 2 * (1 if i == j else -1) for i in range(2) for j in range(2))
report("F09: I - W^2 = (1 - m^2)/2 [[1,-1],[-1,1]], exactly for p = 0, 1/100, ..., 1", all(chk(Fr(i, 100)) for i in range(101)))
# F11: the independent-selector law's example and its rigid case
E = lambda s, w, k, m: k - min(k, w, (s + w) // m)
k, m, w = 8, 8, 4
seq = sorted({k - E(s, w, k, m) for s in range(0, 60)})
report("F11: E(s,w) = k - min(k, w, floor((s+w)/m)) at k = m = 8, w = 4 recovers 0, 1, 2, 3, 4, 4 (worst remaining 8, 7, 6, 5, 4, 4) as the budget grows, and E = k - w first at s = w(m - 1) = 28",
       seq == [0, 1, 2, 3, 4] and [E(s, w, k, m) for s in (0, 4, 12, 20, 28, 36)] == [8, 7, 6, 5, 4, 4] and min(s for s in range(60) if E(s, w, k, m) == k - w) == w * (m - 1))
# P00 (Blueprint answer 8233): exactly three ordered factorizations preserve W = T_a T_x when B(a,x) = 1
def Bf(u, v, n):
    lo = (1 << n) - 1
    return bin((u & lo) & (v >> n) ^ (u >> n) & (v & lo)).count('1') & 1
def T(a, x, n): return x ^ a if Bf(a, x, n) else x
fact_ok = True; desc_ok = True
for n in (2, 3):
    N = 1 << (2 * n)
    for a in range(1, N):
        for x in range(1, N):
            if not Bf(a, x, n): continue
            Wm = [T(a, T(x, v, n), n) for v in range(N)]
            facts = {(u, v) for u in range(N) for v in range(N) if all(T(u, T(v, z, n), n) == Wm[z] for z in range(N))}
            c = a ^ x
            fact_ok &= facts == {(a, x), (c, a), (x, c)}
    if n == 2:   # F05 / F0131: the turn by a respects the cosets of a subspace K exactly when a is in K or silent to K
        subspaces = set()
        for gens in itertools.combinations(range(1, N), 2):
            S = {0}
            for g in gens: S |= {s ^ g for s in S}
            subspaces.add(frozenset(S))
        for gens in itertools.combinations(range(1, N), 1):
            subspaces.add(frozenset({0, gens[0]}))
        subspaces |= {frozenset({0}), frozenset(range(N))}
        for g3 in itertools.combinations(range(1, N), 3):
            S = {0}
            for g in g3: S |= {s ^ g for s in S}
            subspaces.add(frozenset(S))
        for K in subspaces:
            for a in range(N):
                respects = all((T(a, x ^ kk, n) ^ T(a, x, n)) in K for x in range(N) for kk in K)
                desc_ok &= respects == (a in K or all(Bf(a, kk, n) == 0 for kk in K))
report("P00: for every a, x with B(a,x) = 1 in F2^4 and F2^6, exactly the three ordered pairs (a,x), (c,a), (x,c), c = a + x, give T_u T_v = T_a T_x", fact_ok)
report("F05 (F0131): in F2^4, for every subspace K and every a, the turn by a respects the cosets of K exactly when a is in K or silent to K (also proved in Lean, 1.19 row 98)", desc_ok)
# F04 (06-sprint30b/Fork-0118-to-0124-contact-permission.md, lines 402 to 487): expressions generate their own interactions
Pp = range(4)
Ed = [(x, y) for x in Pp for y in Pp if x != y]
def closure(S):
    S = set(S)
    while True:
        new = {(x, z) for (x, y) in S for (y2, z) in S if y == y2 and x != z} - S
        if not new: return frozenset(S)
        S |= new
def comp(L, R): return (L[0], R[1]) if L[1] == R[0] and L[0] != R[1] else None
def classes(lines, rights=(), lefts=(), result=False):
    f = (lambda Xx: Xx) if result else (lambda Xx: Xx is not None)
    return len({(tuple(f(comp(L, R)) for R in rights), tuple(f(comp(Xx, L)) for Xx in lefts)) for L in lines})
A_, B_, C_, D_ = 0, 1, 2, 3
orig = [(A_, B_), (B_, A_), (A_, C_), (C_, D_)]
Fc = sorted(closure(orig))
report("F04: AB, BA, AC, CD generate exactly AD, BC, BD; with observations that record whether a composition is defined, the classes are 3, 4, 4, 7 as stated",
       sorted(set(Fc) - set(orig)) == [(A_, D_), (B_, C_), (B_, D_)] and (classes(Fc, orig), classes(Fc, Fc), classes(Fc, (), Fc), classes(Fc, Fc, Fc)) == (3, 4, 4, 7))
fams = set(); lose = 0
for mm in range(1 << len(Ed)):
    S = [Ed[i] for i in range(len(Ed)) if mm >> i & 1]
    Fm = sorted(closure(S)); fams.add(frozenset(Fm))
    if S and classes(Fm, S, (), True) < classes(Fm, Fm, (), True): lose += 1
report("F04: over all 4,096 directed graphs on four ports there are 355 composition-closed families (the labelled preorders on 4 points), and 1,646 graphs whose starting operands lose distinctions when an observation records the composed line",
       len(fams) == 355 and lose == 1646)
print("  (the example's 3, 4, 4, 7 holds when observations record definedness, the count 1,646 when they record the composed line; I found no one reading giving both)")
print("PASS" if ok_all else "FAIL")
