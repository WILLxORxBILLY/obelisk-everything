"""Checks of the Beal session's last stretch, Dec 21, UI 9:52 to 10:47 AM (my own script; reads nothing from the
collection). Source: 5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!
01-previous/Beal-arc.md, sections B14 to B16, and !05-sprint30-completion/Beal-morning-supplement.md (cited by line;
reconstructions from screen recordings)."""
import itertools, math
from fractions import Fraction as Fr
import numpy as np
ok_all = True
def report(name, ok):
    global ok_all; ok_all &= ok; print(f"{name}: {ok}")
# ---- B14, line 623: exact periods N = 2^a, binary dimension q and real dimension r ----
def f2rank(vecs):
    basis = []
    for v in vecs:
        for b in basis: v = min(v, v ^ b)
        if v: basis.append(v)
    return len(basis)
res = {}
for N in (2, 4, 8, 16):
    exact = both = rev = 0; same = True; minq = minr = N
    for x in range(2**N):
        bits = [(x >> t) & 1 for t in range(N)]
        if min(d for d in range(1, N + 1) if N % d == 0 and all(bits[t] == bits[(t + d) % N] for t in range(N))) != N: continue
        exact += 1
        shifts = [sum(bits[(t + j) % N] << t for t in range(N)) for j in range(N)]
        q = f2rank(shifts + [(1 << N) - 1]) - 1          # XOR and constants, counted modulo the constant
        r = int(np.linalg.matrix_rank(np.array([[1 - 2 * bits[(t + j) % N] for t in range(N)] for j in range(N)], dtype=float)))
        minq, minr = min(minq, q), min(minr, r)
        hr = all(bits[(t + N // 2) % N] == 1 - bits[t] for t in range(N))
        b = (q == N // 2 and r == N // 2)
        both += b; rev += hr; same &= (b == hr)
    res[N] = (exact, both, minq, minr, same)
report("B14 line 623: exact-period counts 2, 12, 240, 65,280 (total 65,534); q = r = N/2 is the minimum and is reached by 2, 4, 16, 256 sequences (total 278), exactly the half-period reversals",
       [res[N][:2] for N in (2, 4, 8, 16)] == [(2, 2), (12, 4), (240, 16), (65280, 256)] and all(res[N][2] == res[N][3] == N // 2 and res[N][4] for N in res)
       and 2 + 12 + 240 + 65280 == 65534 and 2 + 4 + 16 + 256 == 278)
report("B14 line 630: guaranteed reversal 2m/(2m+e) at m = 4: 100, 88.89, 80, 66.67, 50, 33.33 percent",
       [f"{8 / (8 + e) * 100:.2f}" for e in (0, 1, 2, 4, 8, 16)] == ["100.00", "88.89", "80.00", "66.67", "50.00", "33.33"])
# line 632: stored predictive bits for three processes with runs of length at least 2 and mean 4
H = lambda ps: -sum(p * math.log2(p) for p in ps if p > 0)
report("B14 line 632: stored bits 2 (deterministic 0011), 1.8113 (random runs >= 2 with mean 4), 2 (random even runs with mean 4)",
       f"{H([1/4] * 4):.4f}" == "2.0000" and f"{H([1/8, 3/8, 1/8, 3/8]):.4f}" == "1.8113" and f"{H([1/4] * 4):.4f}" == "2.0000")
phi = (1 + 5**0.5) / 2
ps = (3 - 5**0.5) / 2
report("B14 line 634: the surprise crossover p = (1 - p)^2 is p* = (3 - sqrt 5)/2 = 1/phi^2", abs(ps - (1 - ps)**2) < 1e-15 and abs(ps - 1 / phi**2) < 1e-15)
# ---- B15, line 642: growth factor and entropy-maximizing change probability for minimum run length m ----
rows = {1: (2.0, 0.5), 2: (1.618034, 0.381966), 3: (1.465571, 0.317672), 4: (1.380278, 0.275508), 5: (1.324718, 0.245122)}
def growth(m):   # largest root of x^m = x^(m-1) + 1: binary words whose runs all have length >= m
    lo, hi = 1.0, 2.0
    for _ in range(200):
        mid = (lo + hi) / 2
        if mid**m - mid**(m - 1) - 1 > 0: hi = mid
        else: lo = mid
    return lo
def count_words(m, n):   # direct count of binary words of length n, all runs >= m (last run may be cut short)
    from functools import lru_cache
    @lru_cache(None)
    def f(i, run):
        if i == n: return 1
        tot = f(i + 1, run + 1)
        if run >= m: tot += f(i + 1, 1)
        return tot
    return 2 * f(1, 1)
grow_ok = all(f"{growth(m):.6f}" == f"{lam:.6f}" and f"{growth(m)**-m:.6f}" == f"{p:.6f}" for m, (lam, p) in rows.items())
ratio_ok = all(abs(count_words(m, 400) / count_words(m, 399) - growth(m)) < 1e-6 for m in rows)
plastic = 1.324717957244746
report("B15 line 642: (m, lambda, p) = (1,2,.5), (2,1.618034,.381966), ..., (5,1.324718,.245122): lambda from x^m = x^(m-1) + 1 and from direct word counts, p = lambda^-m; golden ratio at m = 2, plastic constant at m = 5",
       grow_ok and ratio_ok and abs(growth(2) - phi) < 1e-12 and abs(growth(5) - plastic) < 1e-12)
U, W = (1, 4, 4, 6), (2, 3, 2, 8)
A, B = (1, 4), (3, 2)
pw = lambda L, j: sum(x**j for x in L)
report("B15 line 649: U = (1,4,4,6), W = (2,3,2,8): product 96, sum 15, squares 69 and 81, cubes 345 and 555; U = A + 2B, W = B + 2A with the stated (1 - 2^j) identity",
       math.prod(U) == math.prod(W) == 96 and pw(U, 1) == pw(W, 1) == 15 and (pw(U, 2), pw(W, 2), pw(U, 3), pw(W, 3)) == (69, 81, 345, 555)
       and sorted(A + tuple(2 * b for b in B)) == sorted(U) and sorted(B + tuple(2 * a for a in A)) == sorted(W)
       and all(pw(U, j) - pw(W, j) == (1 - 2**j) * (pw(A, j) - pw(B, j)) for j in range(1, 12)))
# line 654 and G00177: the real construction with n = k + 1 entries
real_ok = True
for n in range(2, 12):
    P = np.poly(np.arange(1, n + 1, dtype=float))
    Q = P.copy(); Q[-2] += 1 / (2**n * (n + 1))
    roots = np.roots(Q)
    real = np.all(np.abs(roots.imag) < 1e-7)
    rs = np.sort(roots.real)
    inside = real and all(i + 0.5 - 1 < rs[i - 1] < i + 0.5 for i in range(1, n + 1))
    # exact: power sums 1..n-2 equal (they depend on e_1..e_{n-2} only), product equal, power n-1 differs
    real_ok &= bool(inside)
report("B15 line 654: Q(t) = P(t) + t/(2^n (n+1)) with P = prod (t - i) has n positive real roots, one in each (i - 1/2, i + 1/2), for n = 2 to 11",
       real_ok)
report("B15 lines 656 and 660: k(k-1) + 2 = 58, 74, 92, 112, 134 for k = 8 to 12 (the earlier upper bounds); the witnesses 12, 15, 18, 21, 20 lie between k + 1 and these",
       [k * (k - 1) + 2 for k in range(8, 13)] == [58, 74, 92, 112, 134] and all(k + 1 <= w <= k * (k - 1) + 2 for k, w in zip(range(8, 13), (12, 15, 18, 21, 20))))
# ---- B16 ----
MR = lambda k: 2 * (k // 2) + 3
report("B16 line 679: M_R(k) = 2 floor(k/2) + 3 gives 23, 27, 35, 39 at k = 2p - 2 and 2p - 1 for p = 11, 13, 17, 19; M_R(3) = 5",
       all(MR(2 * p - 2) == MR(2 * p - 1) == v for p, v in zip((11, 13, 17, 19), (23, 27, 35, 39))) and MR(3) == 5)
report("B16 line 692: the largest m with 0 < m < p(p-1)/2 and p not dividing m is 9, 20, 54, 77, 135, 170 for p = 5, 7, 11, 13, 17, 19",
       [max(m for m in range(1, p * (p - 1) // 2) if m % p) for p in (5, 7, 11, 13, 17, 19)] == [9, 20, 54, 77, 135, 170])
Ap, Bp = (1, 2, 3, 4, 5, 6, 7), (1, 1, 2, 2, 2, 4, 4, 4, 4, 4, 6, 6, 6, 7, 7)
mean = lambda L, j: Fr(sum(x**j for x in L), len(L))
report("B16 lines 696 and 710: A = 1..7 and B (15 entries) have mean powers 4, 20, 112, 668, 4144, and sixth means 184820/7 and 26396, difference 48/7",
       [mean(Ap, j) for j in range(1, 6)] == [mean(Bp, j) for j in range(1, 6)] == [4, 20, 112, 668, 4144]
       and mean(Ap, 6) == Fr(184820, 7) and mean(Bp, 6) == 26396 and mean(Ap, 6) - mean(Bp, 6) == Fr(48, 7))
# the prime theorem (line 683) for p = 5, by bounded search: lists of length 5 and m (0 < m < 10, m != 5) with entries 1..12
def moments(L, p): return tuple(Fr(sum(x**j for x in L), len(L)) for j in range(1, p))
p, top = 5, 12
five = {}
for L in itertools.combinations_with_replacement(range(1, top + 1), p):
    five.setdefault(moments(L, p), []).append(L)
bad = []
for m in range(1, p * (p - 1) // 2):
    if m % p == 0: continue
    for L in itertools.combinations_with_replacement(range(1, top + 1), m):
        for a in five.get(moments(L, p), []):
            if len(set(a) | set(L)) > 1: bad.append((a, L))
report("B16 line 683, p = 5: no list of length 5 and list of length m (m = 1 to 9 except 5, entries 1 to 12) share mean powers 1 to 4 unless all entries are equal",
       bad == [])
# control: with only three powers matched, the same search does find non-constant pairs (so four are needed)
five3 = {}
mom3 = lambda L: tuple(Fr(sum(x**j for x in L), len(L)) for j in range(1, 4))
for L in itertools.combinations_with_replacement(range(1, top + 1), p):
    five3.setdefault(mom3(L), []).append(L)
near = [m for m in (2, 4, 6, 7, 8, 9) if any(len(set(a) | set(L)) > 1 for L in itertools.combinations_with_replacement(range(1, top + 1), m) for a in five3.get(mom3(L), []))]
report("control: with only mean powers 1 to 3 matched, the same search finds non-constant pairs at m = 2, 4, 6, 7, 8, 9 (e.g. (1,3,4,5,7) and (2,6))",
       near == [2, 4, 6, 7, 8, 9] and mom3((1, 3, 4, 5, 7)) == mom3((2, 6)))
# Beal morning supplement, G00224 (05-sprint30-completion/Beal-morning-supplement.md, lines 440 to 484):
# k consecutive readings, reversible shift x -> (x_2..x_k, x_1 + g(x_2..x_k)); complete cycles and half-period reversal
def db_stats(k):
    N = 1 << k; m = k - 1; complete = 0; reversal = 0; gs = []
    for g in range(1 << (1 << m)):
        def step(s):
            oldest = s & 1; rest = s >> 1
            return rest | ((oldest ^ (g >> rest & 1)) << m)
        s, L = 0, 0
        while True:
            s = step(s); L += 1
            if s == 0: break
        if L != N: continue
        complete += 1; gs.append(g)
        s = 0
        for _ in range(N // 2): s = step(s)
        rev_ok = True
        x = 0
        for _ in range(N):
            y = x
            for _ in range(N // 2): y = step(y)
            if y != (x ^ (N - 1)): rev_ok = False; break
            x = step(x)
        reversal += rev_ok
    return complete, reversal, gs
stats = {k: db_stats(k) for k in (2, 3, 4, 5)}
report("Beal 9:58 AM supplement, lines 440 to 446: complete binary-window cycles number 1, 2, 16, 2,048 for k = 2 to 5, and exact half-period reversal holds only at k = 2",
       [stats[k][0] for k in (2, 3, 4, 5)] == [1, 2, 16, 2048] and [stats[k][1] for k in (2, 3, 4, 5)] == [1, 0, 0, 0])
odd = all(bin(g).count('1') % 2 == 1 for k in (3, 4, 5) for g in stats[k][2])
# a complete cycle whose feedback is AND of all k-1 inputs plus an affine part costs at most k-2 ANDs; odd weight forces
# full degree k-1, so at least k-2 (the degree bound). Look for such a feedback at each k.
def has_and_plus_affine(k):
    m = k - 1; full_and = 1 << ((1 << m) - 1)          # truth table of x_1...x_m: only the all-ones input
    affines = set()
    for mask in range(1 << m):
        for c in (0, 1):
            tt = 0
            for u in range(1 << m):
                if (bin(u & mask).count('1') + c) % 2: tt |= 1 << u
            affines.add(tt)
    return any((full_and ^ a) in set(stats[k][2]) for a in affines)
report("lines 470 to 484: every complete-cycle feedback has odd weight (so full degree k - 1 and at least k - 2 paid ANDs), and for k = 3, 4, 5 one feedback is AND of all inputs plus an affine part, so C_min(k) = k - 2 there",
       odd and all(has_and_plus_affine(k) for k in (3, 4, 5)))
print("PASS" if ok_all else "FAIL")
