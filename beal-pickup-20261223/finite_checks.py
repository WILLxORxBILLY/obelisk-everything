"""Replay of the finite and exact claims of the Beal record that can be rebuilt from the
written definitions.  Each line prints the claim, then what this run found.
Exact integer / rational arithmetic only.
"""
from fractions import Fraction as Fr
from itertools import product, combinations, permutations
from math import comb, log2, gcd
import sys

def rank2(rows):
    """GF(2) rank of integer bit-rows."""
    rows = list(rows); r = 0
    while rows:
        p = rows.pop()
        if p:
            r += 1; lb = p & -p
            rows = [x ^ p if x & lb else x for x in rows]
    return r

def gram_form(pairs, n):
    G = [[0] * n for _ in range(n)]
    for i, j in pairs:
        G[i][j] = G[j][i] = 1
    def B(x, y):
        s = 0
        for i in range(n):
            if (x >> i) & 1:
                for j in range(n):
                    if G[i][j] and (y >> j) & 1: s ^= 1
        return s
    return B

def section(t): print("\n== " + t)

# ---------------------------------------------------------------- B00 / B01
section("B00/B01  turns on a positive pair")
B = gram_form([(0, 1)], 2)
T = lambda a: tuple(x ^ (a if B(a, x) else 0) for x in range(4))
comp = lambda f, g: tuple(f[g[x]] for x in range(4))
A_, B_ = T(1), T(2); I_ = tuple(range(4))
AB = comp(A_, B_)
order = lambda f: next(k for k in range(1, 20) if __import__('functools').reduce(comp, [f] * k) == I_)
print(" claim: each turn has order 2, the product has order 3 | found:", order(A_), order(B_), order(AB))
print(" claim: ABA = BAB | found:", comp(A_, comp(B_, A_)) == comp(B_, comp(A_, B_)))
def words(n):
    out = set()
    for w in product([A_, B_], repeat=n):
        f = I_
        for g in w: f = comp(g, f)
        out.add(f)
    return out
print(" claim: even words give 3 maps, odd words give 3 maps | found:",
      [len(words(n)) for n in range(1, 9)])
Bs = gram_form([(0, 1), (2, 3)], 4)        # a=e0, b=e2 silent to each other
Ts = lambda a: tuple(x ^ (a if Bs(a, x) else 0) for x in range(16))
comp16 = lambda f, g: tuple(f[g[x]] for x in range(16))
def maxmerge(Ta, Tb, n, size):
    I = tuple(range(size)); maps = set()
    for w in product([Ta, Tb], repeat=n):
        f = I
        for g in w: f = tuple(g[f[x]] for x in range(size))
        maps.add(f)
    return max(len({f.index(y) for f in maps}) for y in range(size))
print(" claim: with a fixed request count, at most 2 initial profiles share a final one when D(a,b)=0, 3 when D(a,b)=1 | found:",
      [maxmerge(Ts(1), Ts(4), n, 16) for n in (2, 3, 4, 5)], [maxmerge(Ts(1), Ts(2), n, 16) for n in (2, 3, 4, 5)])

# ---------------------------------------------------------------- B02
section("B02  all comparison-preserving maps in dimension four")
B4 = gram_form([(0, 1), (2, 3)], 4)
def is_sp(img, Bf, n):
    return all(Bf(img[i], img[j]) == Bf(1 << i, 1 << j) for i in range(n) for j in range(i + 1, n))
def lin(img, n):
    f = []
    for x in range(1 << n):
        y = 0
        for i in range(n):
            if (x >> i) & 1: y ^= img[i]
        f.append(y)
    return tuple(f)
Sp = [lin(img, 4) for img in product(range(1, 16), repeat=4) if rank2(img) == 4 and is_sp(img, B4, 4)]
print(" claim: 720 maps | found:", len(Sp))
trans = [tuple(x ^ (v if B4(v, x) else 0) for x in range(16)) for v in range(1, 16)]
I16 = tuple(range(16)); dist = {I16: 0}; frontier = [I16]; d = 0
while frontier:
    d += 1; nxt = []
    for f in frontier:
        for t in trans:
            g = tuple(t[f[x]] for x in range(16))
            if g not in dist: dist[g] = d; nxt.append(g)
    frontier = nxt
tab = {}
for f in Sp:
    rk = rank2([x ^ f[x] for x in (1, 2, 4, 8)])
    pos = any(B4(x, f[x]) for x in range(16))
    tab.setdefault((rk, pos), []).append(dist[f])
for key in sorted(tab):
    L = tab[key]; rk, pos = key
    print(f"   displacement rank {rk}, some x compares positively with its image: {pos}: {len(L)} maps, "
          f"least number of turns {sorted(set(L))}, equal to rank: {sum(1 for x in L if x == rk)}")
posmaps = [(rk, x) for (rk, pos), L in tab.items() if pos for x in L]
print(" claim: 704 positive maps, 494 with turns = rank, by rank 15/15, 85/85, 210/300, 184/304 | found:",
      len(posmaps), sum(1 for rk, x in posmaps if rk == x),
      [(sum(1 for rk, x in posmaps if rk == r and x == r), sum(1 for rk, x in posmaps if rk == r)) for r in (1, 2, 3, 4)])
print(" claim (Callan 1976): every exception needs exactly one extra turn | found extra turns:",
      sorted({x - rk for rk, x in posmaps}))

# dimension-six counterexample (supplement 12)
section("B02  dimension-six counterexample to 'some minimum-rank extension is reached in rank-many turns'")
B6 = gram_form([(0, 1), (0, 2), (2, 4), (3, 5)], 6)
gram = [sum(B6(1 << i, 1 << j) << j for j in range(6)) for i in range(6)]
print(" comparison table is non-degenerate:", rank2(gram) == 6)
presc = {1: 9, 2: 12, 4: 10, 8: 8, 48: 50}
ext = []
for y16 in range(64):
    y32 = 50 ^ y16                     # 48 -> 50
    img = (9, 12, 10, 8, y16, y32)
    if rank2(img) == 6 and is_sp(img, B6, 6):
        ext.append(img)
rk = lambda img: rank2([(1 << i) ^ img[i] for i in range(6)])
minr = min(rk(e) for e in ext)
mins = [e for e in ext if rk(e) == minr]
print(" claim: least displacement rank 4, two such extensions with images (9,12,10,8,25,43) and (9,12,10,8,23,37) | found:",
      len(ext), "extensions, least rank", minr, sorted(mins))
t6 = {v: tuple(x ^ (v if B6(v, x) else 0) for x in range(64)) for v in range(1, 64)}
I64 = tuple(range(64))
two = {}
for a in t6:
    for b in t6:
        two.setdefault(tuple(t6[a][t6[b][x]] for x in range(64)), (a, b))
two[I64] = (); 
for a in t6: two.setdefault(t6[a], (a,))
inv = lambda f: tuple(sorted(range(64), key=lambda x: f[x]))
def in_four(g):                         # g = p1 . p2 with p1, p2 products of at most two turns
    for p1 in two:
        h = tuple(inv(p1)[g[x]] for x in range(64))
        if h in two: return True
    return False
res4 = [in_four(lin(e, 6)) for e in mins]
f = I64
for v in (13, 7, 6, 2, 1):
    f = tuple(t6[v][f[x]] for x in range(64))
g = I64
for v in (1, 2, 6, 7, 13):
    g = tuple(t6[v][g[x]] for x in range(64))
print(" claim: neither is a product of four (or fewer) turns | found reachable in <=4:", res4)
print(" claim: five turns with actors 13,7,6,2,1 reach one | found:", f in [lin(e, 6) for e in mins] or g in [lin(e, 6) for e in mins])

# ---------------------------------------------------------------- B03 / B04
section("B03/B04  the reduced family P(m,a,u) from the three-branch recurrence")
def fam(M):
    Fm = {(0, 0, 0): [Fr(1)]}
    def solve(m, G):                    # F(2z)-F(z) = z G(z), F(1) = 1
        f = [Fr(0)] + [G[i - 1] / (2**i - 1) for i in range(1, len(G) + 1)]
        f[0] = 1 - sum(f); return f + [Fr(0)] * (m + 1 - len(f))
    # a = 0 : fully silent chain
    P = [Fr(1)]
    for m in range(1, M + 1):
        Q = [Fr(0)] * (m + 1)
        for i, x in enumerate(P):
            if i: Q[i - 1] += x * (1 - Fr(1, 2**i))
            Q[i] += x * Fr(1, 2**(i + 1)); Q[i + 1] += x * Fr(1, 2**(i + 1))
        P = Q; Fm[(m, 0, 0)] = P
    for m in range(1, M + 1):
        for a in range(1, m + 1):
            for u in range(0, a + 1):
                if 2 * a > m + u: continue
                den = 2**m * (1 - Fr(1, 4**a))
                w = [(1 - Fr(2**(2*a - u), 2**m), (m - 1, a, u)),
                     ((Fr(2**(2*a - u)) - 2**u) / den, (m - 1, a - 1, u)),
                     ((2**u - 1) * (1 - Fr(1, 2**u)) / den, (m - 1, a - 1, u - 1))]
                G = [Fr(0)] * m
                for wt, ch in w:
                    if wt:
                        for i, x in enumerate(Fm[ch]): G[i] += wt * x
                Fm[(m, a, u)] = solve(m, G)
    return Fm
MF = 32
Fm = fam(MF)
ev = lambda f, z: sum(c * z**i for i, c in enumerate(f))
cnt = lambda M: sum(1 for (m, a, u) in Fm if 1 <= m <= M)
print(" record counts of admissible triples: 945 through m=20, 1,221 through m=22, 1,522 rivals through m=24 | found:",
      cnt(20), cnt(22), cnt(24) - 24)
ok_prob = all(all(c >= 0 for c in f) and sum(f) == 1 for f in Fm.values())
ok_roots = all(all(ev(f, -2**r) == 0 for r in range(1, a + 1)) and
               all((-1)**m * ev(f, -2**r) > 0 for r in range(a + 1, a + 4))
               for (m, a, u), f in Fm.items() if m >= 1)
ok_F2 = all(ev(f, 2) == 2 - Fr(2, 2**m) * (1 - Fr(1, 2**u)) / (1 - Fr(1, 4**a)) for (m, a, u), f in Fm.items() if a > 0)
ok_sign = all(ev(f, -2) == (Fr(-1, 2)**m if a == 0 else 0) for (m, a, u), f in Fm.items())
from f18_process import pi_bounds, poly_Fm
lo, hi = pi_bounds(MF + 2); pim = [(x + y) / 2 for x, y in zip(lo, hi)]
def tvf(f): return sum(max(pim[j] - f[j], 0) for j in range(len(f))) + (1 - sum(pim[:len(f)]))
ok_mmm = all(Fm[(m, m, m)] == poly_Fm(m) for m in range(1, MF + 1))
uniq = True; mingap = None
for m in range(1, MF + 1):
    ds = sorted(((tvf(f), k) for k, f in Fm.items() if k[0] == m), reverse=True)
    uniq &= ds[0][1] == (m, m, m)
    if len(ds) > 1:
        gap = float((ds[0][0] - ds[1][0]) / ds[0][0]); mingap = gap if mingap is None else min(mingap, gap)
print(f" every law is a probability law (m<={MF}):", ok_prob)
print(" claim: F(-2)=...=F(-2^a)=0 and (-1)^m F(-2^r)>0 for r>a | found:", ok_roots)
print(" claim: F(2) = 2 - 2^(1-m)(1-2^-u)/(1-4^-a) | found:", ok_F2)
print(" claim: E[(-2)^J] = 0 if a>0, (-1/2)^m if a=0 | found:", ok_sign)
print(" claim: the law at (m,m,m) is prod (2^r+z)/(2^r+1) | found:", ok_mmm)
print(f" claim: (m,m,m) is the unique farthest law from pi (record: m<=24) | found for m<={MF}:", uniq,
      "| least relative gap to the runner-up: %.3e" % mingap)
C = float(pim[0])
print(" claim: 2^m dTV -> C for the worst case and (2/3)C for (m,0,0) | found at m=%d:" % MF,
      round(float(tvf(Fm[(MF, MF, MF)]) * 2**MF) / C, 9), round(float(tvf(Fm[(MF, 0, 0)]) * 2**MF) / C, 9), "(in units of C)")

# ---------------------------------------------------------------- B08
section("B08  the seven-point obstruction")
def min_odd(dim, maxsize):
    vecs = list(range(1, 1 << dim)); found = {}
    for size in range(1, maxsize + 1):
        n = 0
        for S in combinations(vecs, size):
            ok = True
            for i in range(dim):
                for j in range(i, dim):
                    if sum(((v >> i) & 1) & ((v >> j) & 1) for v in S) & 1: ok = False; break
                if not ok: break
            if ok: n += 1
        found[size] = n
    return found
f4 = min_odd(4, 8); f5 = min_odd(5, 7)
print(" C has nonzero rows and C^T C = 0.  Rows that occur an odd number of times form a set S of distinct")
print(" nonzero words with sum of v v^T = 0.  Number of such sets by size, words of 4 bits:", f4)
print(" words of 5 bits:", f5)
print(" claim: an odd number of rows needs at least 7, and 7 forces the seven nonzero words of a 3-bit space | found:",
      "least odd size", min(s for s in f5 if s % 2 and f5[s]), "; sets of size 7 in 4 bits:", f4[7],
      "= number of 3-dim subspaces of a 4-bit space (15)")
print(" hence the lengths that can occur are 2a+7b: missing 1, 3, 5 (N(m,m,0)=3m+1 exactly for m in {1,3,5})")

# ---------------------------------------------------------------- B11
section("B11  affine reversible maps: period against rank")
def affine_maps(d):
    for img in product(range(1, 1 << d), repeat=d):
        if rank2(img) == d:
            for c in range(1 << d):
                yield img, c
def perm_order_and_fixed(f):
    n = len(f); seen = [False] * n; o = 1; cyc = []
    for x in range(n):
        if not seen[x]:
            L = 0; y = x
            while not seen[y]: seen[y] = True; y = f[y]; L += 1
            cyc.append(L); o = o * L // gcd(o, L)
    return o, cyc
best = {}; total = 0
for d in range(1, 5):
    for img, c in affine_maps(d):
        total += 1
        f = tuple(y ^ c for y in lin(img, d))
        o, cyc = perm_order_and_fixed(f)
        r = rank2([(1 << i) ^ img[i] for i in range(d)])
        key = o
        cur = best.get(key)
        if cur is None or (d, r) < cur[:2]:
            best[key] = (d, r, cyc.count(1) > 0)
        # track min rank separately at any dimension
        best[('r', o)] = min(best.get(('r', o), 99), r)
def ordm(a):
    k, x = 1, 2 % a
    while x != 1: x = x * 2 % a; k += 1
    return k
def Dn(n):
    if n == 1: return 0
    bestv = ordm(n)
    for a in range(3, n, 2):
        if n % a == 0 and gcd(a, n // a) == 1:
            bestv = min(bestv, ordm(a) + Dn(n // a))
    return bestv
def formula(n):
    a = 0; m = n
    while m % 2 == 0: m //= 2; a += 1
    L = 0 if a == 0 else 2**(a - 1)
    return Dn(m) + L, Dn(m) + L - (1 if a else 0)
print(" record count: 323,930 affine permutations in dimensions 1-4 | found:", total)
rows = []
for n in sorted(k for k in best if isinstance(k, int) and k > 1):
    dmin, _, _ = best[n]; rmin = best[('r', n)]
    rows.append((n, dmin, rmin, formula(n)))
print(" period, least dimension, least rank(A-I) found | record formula (d_min, extra changes):")
print("  ", rows)
print(" all agree with the record formula:", all((d, r) == f for n, d, r, f in rows))
P12 = lambda x: ((x & 1) ^ 1) | ((((x >> 1) ^ x) & 1) << 1) | (((x >> 3) & 1) << 2) | ((((x >> 2) ^ (x >> 3)) & 1) << 3)
f12 = tuple(P12(x) for x in range(16)); o, cyc = perm_order_and_fixed(f12)
def fixed(f, j):
    g = tuple(range(16))
    for _ in range(j): g = tuple(f[g[x]] for x in range(16))
    return sum(1 for x in range(16) if g[x] == x)
print(" claim: P(a,b,c,d)=(a+1,b+a,d,c+d) has order 12, one 4-cycle and one 12-cycle, fixed counts 0,0,0,4,0,16 | found:",
      o, sorted(cyc), [fixed(f12, j) for j in (1, 2, 3, 4, 6, 12)])
print(" claim: 77 = 7 x 11 needs 13 dimensions, not ord_77(2) = 30 | found:", Dn(77), ordm(77))

# ---------------------------------------------------------------- B14
section("B14  the quarter turn from two consecutive distinctions")
sols = []
for g in product((0, 1), repeat=4):
    Tm = {(a, b): (b, g[2 * a + b]) for a in (0, 1) for b in (0, 1)}
    x = (0, 0); orb = []
    while x not in orb: orb.append(x); x = Tm[x]
    if len(orb) == 4 and x == (0, 0): sols.append(g)
print(" claim: one orbit through all four pairs forces g(a,b) = 1+a | found:", sols, "(g listed as g(00),g(01),g(10),g(11))")
def cycles(k):
    full = half = 0; n = 1 << k; hmask = (1 << (k - 1)) - 1
    for h in range(1 << (1 << (k - 1))):
        nxt = [0] * n
        for u in range(n):
            top = u >> (k - 1); rest = u & hmask
            nxt[u] = (rest << 1) | (top ^ ((h >> rest) & 1))
        x = 0; L = 0; seq = []
        while True:
            seq.append(x >> (k - 1)); x = nxt[x]; L += 1
            if x == 0: break
        if L == n:
            full += 1
            if all(seq[i] != seq[(i + n // 2) % n] for i in range(n)): half += 1
    return full, half
print(" claim: complete cycles for windows k=2,3,4,5: 1,2,16,2048; with exact half-period reversal: 1,0,0,0 | found:",
      [cycles(k) for k in (2, 3, 4, 5)])
def polymult_x1(w, N):                  # multiplicity of (x+1) in f over GF(2), capped at N
    s = 0; f = list(w)
    while s < N and sum(f) % 2 == 0 and any(f):
        q = [0] * len(f); acc = 0       # divide by (x+1) in GF(2)[x]
        for i in range(len(f) - 1, 0, -1):
            acc ^= f[i]; q[i - 1] = acc
        f = q; s += 1
    return s
def real_rank(w, N):
    sg = [1 - 2 * b for b in w]; r = 0
    if sum(sg) != 0: r += 1                              # x - 1
    h = 1
    while h < N:                                        # x^h + 1, degree h
        fold = [0] * h
        for i, c in enumerate(sg):
            fold[i % h] += c if (i // h) % 2 == 0 else -c
        if any(fold): r += h
        h *= 2
    return r
tot = {}; okq = True
for a in (1, 2, 3, 4):
    N = 1 << a; c_all = c_eq = 0
    for w in product((0, 1), repeat=N):
        if w[:N // 2] == w[N // 2:]: continue           # period divides N/2
        c_all += 1
        q = N - polymult_x1(w, N) - 1; r = real_rank(w, N)
        anti = all(w[i] != w[i + N // 2] for i in range(N // 2))
        okq &= (N // 2 <= q <= r) and ((q == N // 2) == anti) and ((r == N // 2) == anti)
        c_eq += anti
    tot[N] = (c_all, c_eq)
print(" claim: exact-period counts 2/2, 12/4, 240/16, 65,280/256; N/2 <= q <= r with equality exactly at half-period reversal | found:",
      tot, okq)
h2 = lambda p: 0 if p in (0, 1) else -p * log2(p) - (1 - p) * log2(1 - p)
st = [Fr(1, 8), Fr(3, 8), Fr(1, 8), Fr(3, 8)]
print(" claim: random runs of length >= 2 with mean 4 store 1.8113 bits, the fixed 0011 cycle stores 2 | found:",
      round(-sum(float(x) * log2(float(x)) for x in st), 4))
print(" phase bound Pr[b(T^m x) = b(x)] <= e/(2m+e): proof in one line: a run of length L has exactly L-m positions")
print("   that agree with the reading m steps later, so agreements = N - m*(number of runs) <= N - 2m = e.")

# ---------------------------------------------------------------- B15
section("B15  arithmetic controls")
def root(m):
    lo_, hi_ = 1.0, 2.0
    for _ in range(200):
        mid = (lo_ + hi_) / 2
        if mid**m - mid**(m - 1) - 1 > 0: hi_ = mid
        else: lo_ = mid
    return lo_
print(" claim: (m, growth, change probability) = (1,2,.5),(2,1.618034,.381966),(3,1.465571,.317672),(4,1.380278,.275508),(5,1.324718,.245122) | found:",
      [(m, round(root(m), 6), round(root(m)**-m, 6)) for m in range(1, 6)])
okroots = True
for n in range(2, 13):
    coef = [Fr(1)]
    for i in range(1, n + 1):
        new = [Fr(0)] * (len(coef) + 1)
        for d, c in enumerate(coef):
            new[d + 1] += c; new[d] -= i * c
        coef = new
    coef[1] += Fr(1, 2**n * (n + 1))
    Q = lambda t: sum(c * t**d for d, c in enumerate(coef))
    okroots &= all(Q(Fr(2 * i - 1, 2)) * Q(Fr(2 * i + 1, 2)) < 0 for i in range(1, n + 1))
print(" claim: Q(t) = prod(t-i) + t/(2^n (n+1)) keeps one root in each (i-1/2, i+1/2) | found for n=2..12:", okroots)
sols = [(a, x, y) for a in range(1, 60) for x in range(-60, 61) for y in range(-60, 61) if 3 * a * a == 2 * (x * x + x * y + y * y)]
print(" claim: 3a^2 = 2(x^2+xy+y^2) has no nonzero rational solution | found integer solutions with 0<a<60, |x|,|y|<=60:", len(sols))
