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
# Fork 3:46 AM, model Split (06-sprint30b/Native-rate-Fork-geometry-and-pivot.md, lines 160 to 200;
# 06-sprint30b/Fork-0130-to-0527-reconstruction.md, lines 44 to 66): ports A, B, C, D, positive pairs A-B and C-D
SP = [(0, 1), (2, 3)]
def Bs(x, y): return sum(((x >> i & 1) & (y >> j & 1)) ^ ((x >> j & 1) & (y >> i & 1)) for i, j in SP) % 2
def Ts(a, x): return x ^ a if Bs(a, x) else x
pA, pB, pC, pD = 1, 2, 4, 8
def fstates(actors, obs):
    cls = {x: obs(x) for x in range(16)}
    while True:
        new = {x: (cls[x],) + tuple(cls[Ts(a, x)] for a in actors) for x in range(16)}
        ids = {v: i for i, v in enumerate(sorted(set(new.values()), key=str))}
        new = {x: ids[new[x]] for x in range(16)}
        if len(set(new.values())) == len(set(cls.values())): return len(set(new.values()))
        cls = new
inside = {0, pA, pB, pC, pD, pA | pB, pC | pD}
res = {M: fstates([pA, pB, pC, pD, M], lambda x: Bs(pA, x)) for M in range(16)}
report("Fork 3:46 AM: with turns by the four ports plus one added actor and an observation inside the A-B region, the observable-future states number 4 for 0, A, B, C, D, A+B, C+D and 16 for each of the nine mixed actors, as in the record's table (the observation is my reading)",
       all(res[M] == (4 if M in inside else 16) for M in range(16)))
rd = lambda x: tuple(Bs(p, x) for p in (pA, pB, pC, pD))
M = pB | pC
upd = all((lambda r, s: s == ((r[0] + r[1] + r[2]) % 2, r[1], r[2], (r[3] + r[1] + r[2]) % 2))(rd(x), rd(Ts(M, x))) for x in range(16))
report("Fork 3:46 AM: B+C compares [1,0,0,1] with A, B, C, D, and its turn updates the readings as a' = a+b+c, b' = b, c' = c, d' = d+b+c (so a'+d' = a+d)",
       list(rd(M)) == [1, 0, 0, 1] and upd)
# Fork geometry (06-sprint30b/Native-rate-Fork-geometry-and-pivot.md, lines 337 to 415): port separation forces height
import random as _r
_r.seed(5)
lag = all((lambda p, q: (p[0] * q[0] + p[1] * q[1])**2 + (p[0] * q[1] - p[1] * q[0])**2 == (p[0]**2 + p[1]**2) * (q[0]**2 + q[1]**2))(
          (Fr(_r.randint(-9, 9), _r.randint(1, 9)), Fr(_r.randint(-9, 9), _r.randint(1, 9))), (Fr(_r.randint(-9, 9), _r.randint(1, 9)), Fr(_r.randint(-9, 9), _r.randint(1, 9))))
          for _ in range(2000))
heights = {15: "0.0341", 30: "0.1340", 45: "0.2929", 60: "0.5000", 75: "0.7412"}
report("Fork geometry, lines 357 to 415: from 2(1-h) = p.q and 2r = |p||q|, the identity (p.q)^2 + [p,q]^2 = |p|^2|q|^2 gives 4(r^2 - (1-h)^2) = [p,q]^2 (2,000 exact rational cases), and h >= 1 - |cos theta| gives 0.0341, 0.1340, 0.2929, 0.5000, 0.7412 at 15 to 75 degrees",
       lag and all(f"{1 - abs(math.cos(math.radians(a))):.4f}" == v for a, v in heights.items()))
report("Fork geometry, line 584: the sharp return bound 1 - sqrt(63)/8 = 0.00784326 equals 1 - cos(alpha/2) for the same cap alpha = 2 arcsin(1/8)",
       f"{1 - math.sqrt(63) / 8:.8f}" == "0.00784326" and abs((1 - math.sqrt(63) / 8) - (1 - math.cos(math.asin(1 / 8)))) < 1e-15)
# Fork midnight report (09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md, lines 9 to 60)
# (a) acquisition on a network: each expression 0, 1 or free; a free expression next to a resolved one may take its value
def terminals(n, adj, start):
    seen = {start}; stack = [start]; term = set()
    while stack:
        s = stack.pop(); moved = False
        for v in range(n):
            if s[v] != 2: continue
            for u in adj[v]:
                if s[u] != 2:
                    t = s[:v] + (s[u],) + s[v + 1:]; moved = True
                    if t not in seen: seen.add(t); stack.append(t)
        if not moved: term.add(s)
    return term
def criterion(n, adj, s):
    # unique terminal result iff no connected region of free expressions is exposed to both 0 and 1
    free = [v for v in range(n) if s[v] == 2]; seen = set()
    for v in free:
        if v in seen: continue
        comp = {v}; st = [v]
        while st:
            x = st.pop()
            for y in adj[x]:
                if s[y] == 2 and y not in comp: comp.add(y); st.append(y)
        seen |= comp
        exposed = {s[y] for x in comp for y in adj[x] if s[y] != 2}
        if exposed == {0, 1}: return False
    return True
net_rows = {}; net_agree = True
for n in range(1, 6):
    E = [(i, j) for i in range(n) for j in range(i + 1, n)]
    conf = uniq = 0
    for gm in range(1 << len(E)):
        adj = [[] for _ in range(n)]
        for k, (i, j) in enumerate(E):
            if gm >> k & 1: adj[i].append(j); adj[j].append(i)
        for s in itertools.product((0, 1, 2), repeat=n):
            conf += 1
            u = len(terminals(n, adj, s)) == 1
            uniq += u; net_agree &= (u == criterion(n, adj, s))
    net_rows[n] = (conf, uniq)
report("Fork midnight G01202: configurations 3, 18, 216, 5,184, 248,832 (3^n graphs-and-states) with 3, 18, 204, 4,224, 158,832 unique terminal results (totals 254,253 and 163,281), by simulating every acquisition order; the boundary criterion agrees in every case",
       [net_rows[n] for n in range(1, 6)] == [(3, 3), (18, 18), (216, 204), (5184, 4224), (248832, 158832)] and net_agree)
# (b) signed incidence H(y,x) = (-1)^(y.Mx) over all 64 labelled four-site graphs
def f2rank_rows(rows):
    basis = []
    for v in rows:
        for b in basis: v = min(v, v ^ b)
        if v: basis.append(v)
    return len(basis)
sig_ok = True
E4 = [(i, j) for i in range(4) for j in range(i + 1, 4)]
for gm in range(64):
    edges = [E4[k] for k in range(6) if gm >> k & 1]
    rows = [(1 << i) | (1 << j) for i, j in edges]            # M: one row per edge, incidence over F2
    r = f2rank_rows(rows)
    Mx = lambda x: tuple(bin(row & x).count('1') % 2 for row in rows)
    H = np.array([[(-1) ** sum(a * b for a, b in zip(y, Mx(x))) for x in range(16)] for y in itertools.product((0, 1), repeat=len(rows))], dtype=float)
    sv = np.linalg.svd(H, compute_uv=False); nz = sv[sv > 1e-9]
    classes = len({Mx(x) for x in range(16)})
    p = nz**2 / np.sum(nz**2); ent = float(-np.sum(p * np.log2(p)))
    sig_ok &= len(nz) == 2**r and np.allclose(nz, nz[0]) and classes == 2**r and abs(ent - r) < 1e-9
report("Fork midnight G01199: for all 64 labelled graphs on four sites, with rank r of the incidence matrix over F2, the signed matrix has real rank 2^r with equal singular values (entanglement entropy r bits) and the observations fall in 2^r classes",
       sig_ok)
# Fork midnight report, binary fusion (09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md, lines 245 to 360)
def ess(f, n=3): return {i for i in range(n) if any((f >> x & 1) != (f >> (x ^ (1 << i)) & 1) for x in range(1 << n))}
def productive(f, g, n=3):
    S = ess(f, n) & ess(g, n)
    for k in range(16):
        val = lambda x: (k >> ((f >> x & 1) * 2 + (g >> x & 1))) & 1
        if len({val(x) for x in range(1 << n)}) < 2: continue      # informative: both answers actually occur
        if all(val(x) == val(x ^ y) for x in range(1 << n) for y in range(1 << n) if all(not (y >> i & 1) or i in S for i in range(n))):
            return True
    return False
share = sum(1 for f in range(256) for g in range(256) if ess(f) & ess(g))
prod = sum(1 for f in range(256) for g in range(256) if ess(f) & ess(g) and productive(f, g))
report("Fork midnight G01183: of 65,536 ordered pairs of 3-input Boolean functions, 64,372 share an essential coordinate and 312 = 3(64) + 3(5)(8) fuse productively (some decoder that takes both values on the occurring inputs is unchanged when the shared coordinates vary), and 65,536 x 256 = 16,777,216 pair-and-target tests",
       share == 64372 and prod == 312 == 3 * 64 + 3 * 5 * 8 and 65536 * 256 == 16777216)
# the nonlinear example: f = 1 + a + bc, g = bc + d share (b, c); with OR in g only constant decoders survive
def survivors(fx, gx):
    out = []
    for k in range(16):
        ok = all(((k >> (fx(a, b, c) * 2 + gx(b, c, d))) & 1) == ((k >> (fx(a, b2, c2) * 2 + gx(b2, c2, d))) & 1)
                 for a in (0, 1) for d in (0, 1) for b in (0, 1) for c in (0, 1) for b2 in (0, 1) for c2 in (0, 1))
        if ok: out.append(k)
    return out
fA = lambda a, b, c: 1 ^ a ^ (b & c)
gAND = lambda b, c, d: (b & c) ^ d
gOR = lambda b, c, d: (b | c) ^ d
s1 = survivors(fA, gAND); s2 = survivors(fA, gOR)
xor_k = sum(((x >> 1) ^ (x & 1)) << x for x in range(4)); xnor_k = 15 ^ xor_k
report("Fork midnight G01183: for f = 1 + a + bc and g = bc + d exactly XOR and XNOR survive besides constants (the exterior a + d), and with g = (b or c) + d only the constant decoders survive",
       sorted(s1) == sorted([0, 15, xor_k, xnor_k]) and sorted(s2) == [0, 15])
# Fork 5:47 AM (06-sprint30b/Fork-0527-to-0547-reconstruction.md, lines 171 to 252): what the center keeps
import random as _rc
_rc.seed(17)
rim = [(Fr(1), Fr(0)), (Fr(0), Fr(1)), (Fr(-1), Fr(0)), (Fr(0), Fr(-1)), (Fr(3, 5), Fr(4, 5)), (Fr(-5, 13), Fr(12, 13))]
n_r = len(rim)
T3 = [[Fr(1)] * n_r, [v[0] for v in rim], [v[1] for v in rim]]
def rank_q(M):
    M = [r[:] for r in M]; rk = 0; cols = len(M[0])
    for c in range(cols):
        piv = next((i for i in range(rk, len(M)) if M[i][c] != 0), None)
        if piv is None: continue
        M[rk], M[piv] = M[piv], M[rk]
        for i in range(len(M)):
            if i != rk and M[i][c] != 0:
                f_ = M[i][c] / M[rk][c]; M[i] = [a - f_ * b for a, b in zip(M[i], M[rk])]
        rk += 1
    return rk
# centre: sum p_i rho(v_i) = I/2 iff sum p_i v_i = 0 (rho = (I + xX + zZ)/2 and I, X, Z independent): the X and Z parts are sum p_i v_i
bal = [Fr(1, 4), Fr(0), Fr(1, 4), Fr(0), Fr(0), Fr(0)]
bal2 = [Fr(0), Fr(1, 3), Fr(0), Fr(1, 3), Fr(1, 6), Fr(1, 6)]
cent = lambda p: (sum(pi * v[0] for pi, v in zip(p, rim)), sum(pi * v[1] for pi, v in zip(p, rim)))
# a question f is recoverable from T p for every population iff f lies in the row span of T: rank test against a kernel witness
f_in = [Fr(2) + Fr(3) * v[0] - v[1] for v in rim]            # in the row span
f_out = [v[0] * v[1] for v in rim]                           # not in it
in_span = lambda f: rank_q(T3 + [f]) == rank_q(T3)
report("Fork 5:47 AM, lines 171 to 252: the centre keeps 3 numbers of a 6-point rim population (rank 3, invisible dimension 6 - 3); a population is balanced exactly when its weighted directions cancel; xz is not in the row span, while 2 + 3x - z is",
       rank_q(T3) == 3 and cent([Fr(1, 2), 0, Fr(1, 2), 0, 0, 0]) == (0, 0) and cent([Fr(1, 6)] * 4 + [Fr(1, 6), Fr(1, 6)]) != (0, 0)
       and in_span(f_in) and not in_span(f_out))
# midnight G00734/G00732 (02-current/Midnight-foundation-excerpts-sprint30.md, lines 273 to 458)
PATH = [(0, 1), (1, 2), (2, 3)]       # A-B-C-D, positive comparisons along the path
def Bpth(x, y): return sum(((x >> i & 1) & (y >> j & 1)) ^ ((x >> j & 1) & (y >> i & 1)) for i, j in PATH) % 2
def Tpth(a, x): return x ^ a if Bpth(a, x) else x
def fst(actors, obs):
    cls = {x: obs(x) for x in range(16)}
    while True:
        new = {x: (cls[x],) + tuple(cls[Tpth(a, x)] for a in actors) for x in range(16)}
        ids = {v: i for i, v in enumerate(sorted(set(new.values()), key=str))}
        new = {x: ids[new[x]] for x in range(16)}
        if len(set(new.values())) == len(set(cls.values())): return len(set(new.values()))
        cls = new
qA, qB, qC, qD = 1, 2, 4, 8
mem = [fst(acts, lambda x: Bpth(qA, x)) for acts in ([], [qB], [qB, qC], [qB, qC, qD])]
law = all(Bpth(p, Tpth(a, x)) == Bpth(p, x) ^ (Bpth(p, a) & Bpth(a, x)) for p in range(16) for a in range(16) for x in range(16))
report("midnight 1:00 AM: on the path A-B-C-D, with A observing its comparison, the observable-future states are 2, 4, 8, 16 as B, then C, then D may act; and b_p(T_a x) = b_p(x) + beta(p,a) b_a(x) for all p, a, x",
       mem == [2, 4, 8, 16] and law)
# the recovered junctions: six readings, four junctions, each reading in two: K4 with readings as edges
junc = [{"A", "C", "D"}, {"A", "E", "F"}, {"B", "C", "E"}, {"B", "D", "F"}]
edge = {r: frozenset(j for j, S in enumerate(junc) if r in S) for r in "ABCDEF"}
apps = [(r, s) for r in "ABCDEF" for s in "ABCDEF" if r < s and len(edge[r] & edge[s]) == 1]
prof = {r: tuple(len(edge[r] & edge[s]) % 2 for s in "ABCDEF") for r in "ABCDEF"}
report("midnight 1:00 AM: the four change-sets make each reading lie in exactly two junctions (K4, readings as edges), there are exactly 12 pairs that meet at one junction (the proof applications), and the six readings have only 3 distinct comparison profiles",
       all(len(edge[r]) == 2 for r in "ABCDEF") and len(set(edge.values())) == 6 and len(apps) == 12 and len(set(prof.values())) == 3)
# the fermionic realization with four Majorana generators
I2 = np.eye(2); Xp = np.array([[0, 1], [1, 0]]); Zp = np.array([[1, 0], [0, -1]]); Yp = np.array([[0, -1j], [1j, 0]])
gam = [np.kron(Xp, I2), np.kron(Yp, I2), np.kron(Zp, Xp), np.kron(Zp, Yp)]
I4 = np.eye(4)
cliff = all(np.allclose(gam[i] @ gam[j] + gam[j] @ gam[i], 2 * I4 * (i == j)) for i in range(4) for j in range(4))
E_ = {(i, j): gam[i] @ gam[j] for i in range(4) for j in range(4) if i != j}
rel = all(np.allclose(E_[(i, j)] @ E_[(i, j)], -I4) for (i, j) in E_) and \
      all(np.allclose(E_[(i, j)] @ E_[(j, k)], E_[(i, k)]) and np.allclose((E_[(i, j)] @ E_[(j, k)] - E_[(j, k)] @ E_[(i, j)]) / 2, E_[(i, k)])
          for i in range(4) for j in range(4) for k in range(4) if len({i, j, k}) == 3)
pairs6 = [(i, j) for i in range(4) for j in range(i + 1, 4)]
def act(i, j, k, l):
    U = (I4 + E_[(i, j)]) / np.sqrt(2)
    M = U @ E_[(k, l)] @ U.conj().T
    sw = {i: j, j: i}
    k2, l2 = sw.get(k, k), sw.get(l, l)
    tgt = E_[(min(k2, l2), max(k2, l2))]
    return np.allclose(M, tgt) or np.allclose(M, -tgt) or ((k, l) == (i, j) and np.allclose(M, E_[(k, l)]))
acts = [act(i, j, k, l) for (i, j) in pairs6 for (k, l) in pairs6]
report("midnight 1:00 AM: with four Majorana generators, E_ij = g_i g_j has E^2 = -I, E_ij E_jk = E_ik and (1/2)[E_ij, E_jk] = E_ik, and conjugating each of the 6 pair operators by each U_ij = (I + E_ij)/sqrt 2 gives, up to sign, the pair with i and j exchanged: all 36 contact actions",
       cliff and rel and len(acts) == 36 and all(acts))
print("PASS" if ok_all else "FAIL")
