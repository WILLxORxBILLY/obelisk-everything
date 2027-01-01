"""The literal relative sign in polynomial time (my code, Jan 1 2027). Usage: python3 -I pfaffian_sign.py
For contact words U, V over marks with pairwise anticommuting involutions g_i, when V = s U with s = +-1 (same signed
action), s is the scalar U^-1 V = u_k ... u_1 v_1 ... v_l. By Wick's theorem for the Clifford algebra, the scalar part of a
product of vectors w_1 ... w_2m equals the Pfaffian of the skew matrix with entries w_a . w_b above the diagonal. With
w = a e_i + b e_j for u = (a g_i + b g_j)/sqrt2, s = Pf / 2^(m). Pfaffians are computed exactly with integers/fractions in
O(k^3). Checked against exact charge-word arithmetic on small charts and, at scale, against the known values of
inserted relators (u u = 1; disjoint u_e u_f u_e u_f = -1; incident (u_e u_f)^3 = -1 with equal and +1 with unequal
shared coefficient). No Hilbert space is used. A random generator with a fixed seed picks the test words."""
import sys; sys.dont_write_bytecode = True
import os, random, itertools, time
from fractions import Fraction as Fr
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import numpy as np
import clifford as c
ok_all = True
def report(name, cond, extra=""):
    global ok_all
    ok_all &= bool(cond); print(f"{'PASS' if cond else 'FAIL'}  {name}{(': ' + extra) if extra else ''}")
def pfaffian(A):
    A = [[Fr(x) for x in row] for row in A]; n = len(A)
    if n % 2: return Fr(0)
    pf = Fr(1)
    for k in range(0, n - 1, 2):
        j = next((j for j in range(k + 1, n) if A[k][j] != 0), None)
        if j is None: return Fr(0)
        if j != k + 1:
            A[k + 1], A[j] = A[j], A[k + 1]
            for r in A: r[k + 1], r[j] = r[j], r[k + 1]
            pf = -pf
        pf *= A[k][k + 1]
        for i in range(k + 2, n):
            f = A[k][i] / A[k][k + 1]
            if f:
                for r in range(n): A[r][i] -= f * A[r][k + 1]
                for cc in range(n): A[i][cc] -= f * A[k + 1][cc]
            g = A[k + 1][i] / A[k + 1][k]
            if g:
                for r in range(n): A[r][i] -= g * A[r][k]
                for cc in range(n): A[i][cc] -= g * A[k][cc]
    return pf
def pf_brute(A):
    n = len(A)
    if n == 0: return 1
    tot = 0
    for j in range(1, n):
        rest = [k for k in range(1, n) if k != j]
        sub = [[A[r][cc] for cc in rest] for r in rest]
        tot += (-1) ** (j - 1) * A[0][j] * pf_brute(sub)
    return tot
rng = random.Random(20270101)
mats = []
for n in (2, 4, 6, 8):
    for _ in range(20):
        A = [[0] * n for _ in range(n)]
        for i in range(n):
            for j in range(i + 1, n): v = rng.randint(-3, 3); A[i][j] = v; A[j][i] = -v
        mats.append(A)
report("the Pfaffian by elimination agrees with the pairing expansion on 80 random integer skew matrices of sizes 2 to 8", all(pfaffian(A) == pf_brute(A) for A in mats))
def sign_pf(U, V):
    """s with V = s U, from the Pfaffian of the reversed U followed by V; contacts as (i, j, a, b)"""
    ws = [w for w in reversed(U)] + list(V)
    k = len(ws)
    if k % 2: return None
    def dot(p, q):
        (i, j, a, b), (i2, j2, a2, b2) = p, q
        s_ = 0
        for x, cx in ((i, a), (j, b)):
            for y, cy in ((i2, a2), (j2, b2)):
                if x == y: s_ += cx * cy
        return s_
    A = [[(dot(ws[r], ws[cc]) if r < cc else -dot(ws[cc], ws[r]) if r > cc else 0) for cc in range(k)] for r in range(k)]
    return pfaffian(A) / 2 ** (k // 2)
def relator(n, rng):
    """a word with a known scalar value over contacts on n marks"""
    kind = rng.choice(('square', 'disjoint', 'incident'))
    def contact(i, j): return (i, j, rng.choice((1, -1)), rng.choice((1, -1)))
    if kind == 'square':
        i, j = rng.sample(range(n), 2); e = contact(i, j); return [e, e], 1
    if kind == 'disjoint':
        i, j, k, l = rng.sample(range(n), 4); e, f = contact(i, j), contact(k, l); return [e, f, e, f], -1
    i, j, k = rng.sample(range(n), 3); e, f = contact(i, j), contact(i, k)
    same = e[2] == f[2]                       # coefficient of the shared mark i
    return [e, f] * 3, (-1 if same else 1)
def with_relators(U, n, rng, count):
    V = list(U); s = 1
    for _ in range(count):
        R, val = relator(n, rng); p = rng.randint(0, len(V)); V = V[:p] + R + V[p:]; s *= val
    return V, s
# exact check on small charts against charge-word arithmetic
def lit(ch, word):
    A = ch.mono(0); e = 0
    for (i, j, a, b) in word: A = ch.mul(A, c.lift_vec(ch, i, j, a, b)); e += 1
    while e >= 2 and np.all(A % 2 == 0): A = A // 2; e -= 2
    return e, tuple(int(x) for x in A)
small_ok = True; trials = 0
for n in (4, 6):
    ch = c.Chart(n)
    for _ in range(60):
        U = [(lambda i, j: (i, j, rng.choice((1, -1)), rng.choice((1, -1))))(*rng.sample(range(n), 2)) for _ in range(rng.randint(1, 6))]
        V, s_rel = with_relators(U, n, rng, rng.randint(1, 3))
        eU, AU = lit(ch, U); eV, AV = lit(ch, V)
        s_exact = 1 if (eU, AU) == (eV, AV) else -1 if (eU, tuple(-x for x in AU)) == (eV, AV) else None
        s_p = sign_pf(U, V)
        small_ok &= s_exact == s_rel == s_p; trials += 1
report("on 4 and 6 marks, for 120 random word pairs V = s U built by inserting relators, the Pfaffian formula, exact charge-word arithmetic and the relator values give the same s",
       small_ok, f"{trials} pairs")
big_ok = True; t0 = time.time(); sizes = []
for n, L, R in ((20, 60, 8), (40, 100, 10), (64, 140, 12)):
    for _ in range(3):
        U = [(lambda i, j: (i, j, rng.choice((1, -1)), rng.choice((1, -1))))(*rng.sample(range(n), 2)) for _ in range(L)]
        V, s_rel = with_relators(U, n, rng, R)
        big_ok &= sign_pf(U, V) == s_rel; sizes.append(len(U) + len(V))
report("at scale (20, 40 and 64 marks, words of 60 to 140 contacts with 8 to 12 inserted relators, up to about 340 factors), the Pfaffian formula returns the known s every time, where the exact algebra would need 2^64 coordinates",
       big_ok, f"largest product {max(sizes)} factors")
print("PASS" if ok_all else "FAIL")
