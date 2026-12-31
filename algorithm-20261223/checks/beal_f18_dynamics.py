"""Checks of the Beal session's F18 dynamics, Dec 21, UI 6:44 to 7:43 AM (my own script; reads nothing from the collection).
Source: 5-conversations/20261222-codex-recovery-additions/new-in-1.69GB-version.zip!11-sprint30g/
Beal-F18-stopping-and-growth.md (a manual transcription of the S08 screen recording; cited by line).
Model (lines 7 to 11): pick a profile v uniformly among all 2^(2m) vectors (neutral included), apply the turn
T_v(x) = x + B(v,x) v to the subspace W, and read J = dim(W n R), where R is the starting maximal silent space."""
import itertools, math
from fractions import Fraction as Fr
ok_all = True
def report(name, ok):
    global ok_all; ok_all &= ok; print(f"{name}: {ok}")
# ---- (a) the transition law from the model itself, m = 1 to 4 ----
def B(x, y, m):   # standard alternating form on F2^(2m): pairs (i, i+m)
    lo, hi = (1 << m) - 1, m
    return bin((x & lo) & (y >> hi) ^ (x >> hi) & (y & lo)).count('1') & 1
def span(gens):
    S = {0}
    for g in gens: S |= {s ^ g for s in S}
    return frozenset(S)
def lagrangians(m):
    N = 1 << (2 * m); found = set(); out = []
    def grow(S, last):
        if len(S) == 1 << m:
            if S not in found: found.add(S); out.append(S)
            return
        for v in range(last + 1, N):
            if v in S or any(B(v, s, m) for s in S): continue
            grow(span(list(S) + [v]), v)
    grow(frozenset({0}), 0)
    return out
law = lambda j, m: {j - 1: 1 - Fr(1, 2**j), j: (Fr(1, 2**j) + Fr(1, 2**m)) / 2, j + 1: (Fr(1, 2**j) - Fr(1, 2**m)) / 2}
model_ok = True; nL = []
for m in range(1, 5):
    L = lagrangians(m); nL.append(len(L))
    R = frozenset(v for v in range(1 << (2 * m)) if v >> m == 0)       # the span of the first m coordinates
    dimc = lambda S: (len(S & R)).bit_length() - 1
    for W in L:
        j = dimc(W); cnt = {}
        for v in range(1 << (2 * m)):
            W2 = frozenset((x ^ v) if B(v, x, m) else x for x in W)
            cnt[dimc(W2)] = cnt.get(dimc(W2), 0) + 1
        got = {k: Fr(c, 1 << (2 * m)) for k, c in cnt.items()}
        want = {k: p for k, p in law(j, m).items() if p != 0}
        model_ok &= got == want
report(f"lines 13 to 17: the stated transition law holds for every maximal silent space and every turn, m = 1 to 4 ({sum(nL)} spaces: {nL})", model_ok)
# ---- (b) the m = 8 table ----
pct = lambda x: f"{float(x) * 100:.3f}%"
t8 = {8: ("99.609%", "0.391%", "0%"), 7: ("99.219%", "0.586%", "0.195%"), 4: ("93.750%", "3.320%", "2.930%"), 1: ("50.000%", "25.195%", "24.805%"), 0: ("0%", "50.195%", "49.805%")}
def row(j, m=8):
    p = law(j, m); return (pct(p[j - 1]) if j else "0%", pct(p[j]), pct(p[j + 1]) if j < m else "0%")
report("lines 21 to 31: the m = 8 table from the law (rows 8, 7, 4, 1, 0)", all(row(j) == v for j, v in t8.items()))
# ---- (c) stationary law = coefficients of F_m(z) = prod (2^r + z)/(2^r + 1) ----
def matrix(m):
    P = [[Fr(0)] * (m + 1) for _ in range(m + 1)]
    for j in range(m + 1):
        for k, p in law(j, m).items():
            if 0 <= k <= m: P[j][k] += p
    return P
def Fcoef(m):
    c = [Fr(1)]
    for r in range(1, m + 1):
        c = [(c[i] if i < len(c) else 0) * 2**r + (c[i - 1] if i else 0) for i in range(len(c) + 1)]
    tot = sum(c); return [x / tot for x in c]
stat_ok = True
for m in range(1, 17):
    P, pi = matrix(m), Fcoef(m)
    stat_ok &= all(sum(pi[j] * P[j][k] for j in range(m + 1)) == pi[k] for k in range(m + 1)) and all(sum(P[j]) == 1 for j in range(m + 1))
report("lines 33 to 35: F_m's coefficients are stationary for the law, m = 1 to 16 (exact)", stat_ok)
# ---- (d) spectrum lambda_i = 2^-i - (2^i - 1)/2^(m+1) ----
def singular(A):
    A = [r[:] for r in A]; n = len(A)
    for c in range(n):
        p = next((r for r in range(c, n) if A[r][c] != 0), None)
        if p is None: return True
        A[c], A[p] = A[p], A[c]
        for r in range(c + 1, n):
            f = A[r][c] / A[c][c]
            A[r] = [a - f * b for a, b in zip(A[r], A[c])]
    return False
spec_ok = True
for m in range(1, 11):
    P = matrix(m); lam = [Fr(1, 2**i) - Fr(2**i - 1, 2**(m + 1)) for i in range(m + 1)]
    spec_ok &= len(set(lam)) == m + 1 and all(singular([[P[a][b] - (l if a == b else 0) for b in range(m + 1)] for a in range(m + 1)]) for l in lam)
report("lines 41 to 43: the m + 1 distinct numbers 2^-i - (2^i - 1)/2^(m+1) are exactly the eigenvalues, m = 1 to 10", spec_ok)
# ---- (e) the drift identities for Y = 2^J and Z = (-2)^J ----
drift = all(sum(p * 2**k for k, p in law(j, m).items() if 0 <= k <= m) == (1 - Fr(1, 2**m)) / 2 * 2**j + 1 and
            sum(p * (-2)**k for k, p in law(j, m).items() if 0 <= k <= m) == (-2)**j * (Fr(-1, 2) + Fr(3, 2**(m + 1)))
            for m in range(1, 17) for j in range(m + 1))
report("lines 45 to 53: E[2^J'] = (1 - 2^-m)/2 * 2^J + 1 and E[(-2)^J'] = (-1/2 + 3/2^(m+1)) (-2)^J, every j, m = 1 to 16", drift)
# ---- (f) the best fixed length and the three-length mixture ----
# The record's target is the limiting law pi_j = C / prod_{r<=j} (2^r - 1) (m -> infinity), from the start W = R
# (J = m): with it, every row of the "Exact finite checks" table (1.69 GB set, 12-sprint30h/Beal-native-rate-fill-ins.md,
# lines 38 to 52) comes out exactly. (Against the finite-m stationary law instead, the claims below do not hold:
# my first reading, corrected.)
from decimal import Decimal, getcontext
getcontext().prec = 250
CD = Decimal(1)
for r in range(1, 900): CD /= 1 + Decimal(2) ** -r            # 250 digits: the distances reach 4^-32
def pinf(j): return CD / math.prod(2**r - 1 for r in range(1, j + 1))
dec = lambda f: Decimal(f.numerator) / Decimal(f.denominator)
def dist_after(m, t):
    P = matrix(m); d = [Fr(0)] * (m + 1); d[m] = Fr(1); out = {}
    for s in range(t + 1):
        out[s] = d
        d = [sum(d[j] * P[j][k] for j in range(m + 1)) for k in range(m + 1)]
    return out
def tvinf(d):
    m = len(d) - 1
    return (sum(abs(dec(d[j]) - pinf(j)) for j in range(m + 1)) + 1 - sum(pinf(j) for j in range(m + 1))) / 2
table = {1: (1, "0.322310"), 2: (3, "0.253995"), 3: (5, "0.192472"), 4: (7, "0.184638"), 5: (9, "0.173187"), 6: (11, "0.187882"),
         7: (13, "0.257955"), 8: (15, "0.275645"), 9: (18, "0.279834"), 10: (20, "0.279691"), 16: (32, "0.279615")}
best, tab_ok, mix_ok = {}, True, True
for m in list(range(1, 25)) + [32]:
    D = dist_after(m, 2 * m)
    errs = {t: tvinf(D[t]) for t in range(2 * m + 1)}
    tb = min(errs, key=errs.get); best[m] = tb
    if m in table: tab_ok &= (tb, f"{float(errs[tb] * 2**m):.6f}") == table[m]
    mix = [Fr(1, 6) * x + Fr(1, 2) * y + Fr(1, 3) * z for x, y, z in zip(D[max(2 * m - 2, 0)], D[2 * m - 1], D[2 * m])]
    if m >= 2: mix_ok &= tvinf(mix) * 4**m / m < 1 and (tvinf(mix) < errs[tb] or m == 3)
    if m == 3: m3 = (float(tvinf(mix)), float(errs[tb]))
report("fill-ins lines 38 to 52: the best fixed request count and its error times 2^m, exactly, for m = 1 to 10 and 16", tab_ok)
report("line 57 and fill-ins line 54: the best fixed count is 2m - 1 for m <= 8 and 2m from m = 9 (checked to m = 24 and at 32)",
       all(best[m] == 2 * m - 1 for m in range(1, 9)) and all(best[m] == 2 * m for m in list(range(9, 25)) + [32]))
report("lines 63 to 69: the mixture 1/6, 1/2, 1/3 of lengths 2m-2, 2m-1, 2m stays below m 4^-m for m = 2 to 24 and 32, and beats the best single length except at m = 3", mix_ok)
print(f"  (at m = 3 the mixture gives {m3[0]:.4e} against {m3[1]:.4e} for the best single length; the record claims only the order)")
# ---- (g) the limit constant and the moments ----
pi60 = Fcoef(60)
report("line 39: C = prod 1/(1 + 2^-r) = 0.4194224417951076..., and pi_j -> C / prod_{r<=j} (2^r - 1) (m = 60, j <= 5)",
       abs(float(CD) - 0.4194224417951076) < 1e-15 and f"{CD:.16f}" == "0.4194224417951076" and
       all(abs(float(pi60[j]) - float(pinf(j))) < 1e-12 for j in range(6)))
Mi = lambda i: 2**(3 * math.comb(i, 2)) * math.prod(2**j + 1 for j in range(i))
report("line 126: M_(i+1)/M_i = 16^i (1 + 2^-i) for i = 0 to 20", all(Fr(Mi(i + 1), Mi(i)) == 16**i * (1 + Fr(1, 2**i)) for i in range(21)))
report("line 142: 1 + log2 3 = 2.585 bits", f"{1 + math.log2(3):.3f}" == "2.585")
report("line 175: the six-pair table, remaining 64, 32, ..., 1 and supplement 1, 2, ..., 64", [2**(6 - d) for d in range(7)] == [64, 32, 16, 8, 4, 2, 1] and [2**d for d in range(7)] == [1, 2, 4, 8, 16, 32, 64])
print("PASS" if ok_all else "FAIL")
