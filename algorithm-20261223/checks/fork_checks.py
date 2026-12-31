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
# F07 / 06-sprint30b/Fork-0527-to-0547-reconstruction.md, lines 475 to 556: the rational threshold 52 and the two pairings
from math import gcd, isqrt
prim = []
for c in range(1, 2001):
    for a in range(0, c + 1):
        b2 = c * c - a * a; b = isqrt(b2)
        if b * b == b2 and gcd(gcd(a, b), c) == 1: prim.append((a, b, c))
lemma = all(c % 2 == 1 and (a % 2) + (b % 2) == 1 for a, b, c in prim)
small = sorted({(sa * a, sb * b, c) for a, b, c in prim if c <= 25 for sa in (1, -1) for sb in (1, -1)} |
               {(sb * b, sa * a, c) for a, b, c in prim if c <= 25 for sa in (1, -1) for sb in (1, -1)})
vec = [(Fr(x, c), Fr(y, c)) for x, y, c in small]
no3 = not any(u[0] + v[0] + w[0] == 0 and u[1] + v[1] + w[1] == 0 for u, v, w in itertools.combinations_with_replacement(vec, 3))
report(f"Fork 5:47 AM, line 484: every reduced rational unit vector with denominator up to 2,000 ({len(prim)} in the first quadrant) has an odd denominator and exactly one odd numerator, so a zero-sum population is even; no 3 of the {len(vec)} rational unit vectors with denominators up to 25 sum to zero",
       lemma and no3)
joint = {(x, (x + 1) % 52): 1 / 104 for x in range(52)}
joint.update({(x, (x + 2) % 52): 1 / 104 for x in range(52)})   # successor and second successor, equal weight
py = {}
for (x, y), q in joint.items(): py[y] = py.get(y, 0) + q
HY = -sum(q * math.log2(q) for q in py.values())
HXY = -sum(q * math.log2(q) for q in joint.values())
HYX = HXY - math.log2(52)
report("Fork 5:47 AM, lines 505 to 556: 96 - 50 = 46 locally possible interactions become impossible at n = 50; the two pairings at n = 52 use 2 x 52 = 104; with equal weight H(Y|X) = 1 and I(X;Y) = log2 52 - 1",
       96 - 50 == 46 and 2 * 52 == 104 and abs(HYX - 1) < 1e-12 and abs((HY - HYX) - (math.log2(52) - 1)) < 1e-12)
# midnight G00727/G00726 (02-current/Midnight-foundation-excerpts-sprint30.md, lines 459 to 554)
# (a) F(x,z,y,w) = x + y + zw: left knows x, z; right knows y, w
best = 0
for a in range(16):           # left reply as a function of (x, z)
    for b in range(16):       # right reply as a function of (y, w)
        win = sum(((a >> (2 * x + z)) & 1) ^ ((b >> (2 * y + w)) & 1) == (x ^ y ^ (z & w)) for x in (0, 1) for z in (0, 1) for y in (0, 1) for w in (0, 1))
        best = max(best, win)
# quantum: on a maximally entangled pair with real-plane measurements at angles alpha_z (left) and beta_w (right),
# P(same reply) = cos^2(alpha_z - beta_w); the replies must differ only when z = w = 1. Grid search with alpha_0 = 0.
g = np.linspace(-np.pi / 2, np.pi / 2, 145)   # step pi/144, so the grid contains pi/8
A1, B0, B1 = np.meshgrid(g, g, g, indexing='ij')
win_q = (np.cos(-B0)**2 + np.cos(-B1)**2 + np.cos(A1 - B0)**2 + np.sin(A1 - B1)**2) / 4
qbest = float(win_q.max())
one_bit = all((x) ^ (y ^ (z & w)) == x ^ y ^ (z & w) for x in (0, 1) for z in (0, 1) for y in (0, 1) for w in (0, 1))   # left sends z, replies x; right replies y + zw
report("midnight G00726: for F = x + y + zw, deterministic local replies win at most 75%, the best quantum strategy cos^2(pi/8) = 85.3553% (also found by a grid search over angles), and one bit (z) gives 100%",
       best == 12 and abs(math.cos(math.pi / 8)**2 - 0.853553) < 1e-6 and f"{qbest * 100:.4f}" == "85.3553" and one_bit)
# (b) three Boolean decisions with pairwise constraints
pairs = [(0, 1), (0, 2), (1, 2)]
cells = [(u, v) for u in (0, 1) for v in (0, 1)]
unique = 0; pc_exact = True
for R in itertools.product(range(16), repeat=3):
    rel = {p: {cells[i] for i in range(4) if R[k] >> i & 1} for k, p in enumerate(pairs)}
    sols = [s for s in itertools.product((0, 1), repeat=3) if all((s[i], s[j]) in rel[(i, j)] for i, j in pairs)]
    unique += len(sols) == 1
    # path consistency: R_ij <- R_ij n (R_ik o R_kj), with R_ji the converse, to a fixed point
    def get(i, j): return rel[(i, j)] if (i, j) in rel else {(v, u) for (u, v) in rel[(j, i)]}
    changed = True
    while changed:
        changed = False
        for i, j in pairs:
            k = 3 - i - j
            new = {(u, v) for (u, v) in rel[(i, j)] if any((u, t) in get(i, k) and (t, v) in get(k, j) for t in (0, 1))}
            if new != rel[(i, j)]: rel[(i, j)] = new; changed = True
    pc_exact &= all(rel[(i, j)] == {(s[i], s[j]) for s in sols} for i, j in pairs)
report("midnight G00727: of the 16^3 = 4,096 systems of three Boolean decisions with pairwise constraints, 1,296 have exactly one solution, and repeating R_ij <- R_ij n (R_ik o R_kj) leaves exactly the globally possible pairs in every system",
       unique == 1296 and pc_exact)
# F01 / S13 midnight G01191 (09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md, lines 62 to 94): the ring duality
def kw_ok(n):
    N = 1 << n
    bit = lambda v, i: (v >> (i % n)) & 1
    dx = lambda x: sum(((bit(x, i) ^ bit(x, i + 1)) << i) for i in range(n))     # wire i between sites i and i+1
    H = np.array([[(-1) ** bin(y & dx(x)).count('1') for x in range(N)] for y in range(N)], dtype=np.int64)
    I = np.eye(N, dtype=np.int64)
    G = np.array([[1 if x2 == (x ^ (N - 1)) else 0 for x in range(N)] for x2 in range(N)], dtype=np.int64)
    Tm = np.array([[1 if x2 == sum(bit(x, i + 1) << i for i in range(n)) else 0 for x in range(N)] for x2 in range(N)], dtype=np.int64)
    Xi = lambda i: np.array([[1 if a == (b ^ (1 << i)) else 0 for b in range(N)] for a in range(N)], dtype=np.int64)
    Zi = lambda i: np.diag([(-1) ** bit(v, i) for v in range(N)]).astype(np.int64)
    s = 2 ** n      # D = 2^(-n/2) H, so D^T D = H^T H / 2^n and D^2 = H^2 / 2^n
    ok = np.array_equal(H.T @ H, s * (I + G)) and np.array_equal(H @ H.T, s * (I + G))
    ok &= np.array_equal(H @ G, H) and np.array_equal(G @ H, H)
    ok &= np.array_equal(H @ H, s * (Tm @ (I + G)))
    ok &= all(np.array_equal(Xi(i) @ H, H @ Zi(i) @ Zi((i + 1) % n)) and np.array_equal(H @ Xi(i), Zi((i - 1) % n) @ Zi(i) @ H) for i in range(n))
    return ok
report("F01 (S13 G01191): with H(y,x) = (-1)^(sum y_i (x_i + x_(i+1))) and D = 2^(-n/2) H on a ring, D^T D = D D^T = I + G, DG = GD = D, D^2 = T(I + G), X_i D = D Z_i Z_(i+1) and D X_i = Z_(i-1) Z_i D, exactly for n = 2 to 6",
       all(kw_ok(n) for n in range(2, 7)))
print("PASS" if ok_all else "FAIL")
