"""Wider check of the d_T formula (my own script; reads nothing from the collection).
Source: 3-studies/computation/hc4-residual-audit/README.md, lines 20 to 26: for a three-element frequency mask T,
d_T is the alternating sum of W_f(u) - W_H(u) over u inside T with sign (-1)^(3-|u|), and for f = H + q with q of
degree at most two,  d_T / 64 mod 2 = sum_U q_U * #{unordered distinct cycles A,B : T u U u A u B = all 12 bits} mod 2.
Earlier check (index_replays.py item 29): 25 random residuals x 40 masks. Here: all 220 masks, q = every single
monomial (79, including the constant), every pair of monomials (3,081; this tests the claimed linearity mod 2 at
weight two), and 1,000 random residuals. Direct Walsh sums by a fast transform; exact integers."""
import itertools, random
import numpy as np
N = 12; ALL = (1 << N) - 1; mons = [785, 2145, 674, 1290, 1108, 2188]
X = np.arange(1 << N)
def mono(m): return ((X & m) == m).astype(np.int64)
H = np.zeros(1 << N, dtype=np.int64)
for m in mons: H ^= mono(m)
def wht(f):
    W = (1 - 2 * f).astype(np.int64)
    h = 1
    while h < (1 << N):
        W = W.reshape(-1, 2, h)
        W = np.stack([W[:, 0] + W[:, 1], W[:, 0] - W[:, 1]], axis=1).reshape(-1)
        h *= 2
    return W
WH = wht(H)
U = [0] + [1 << i for i in range(N)] + [1 << i | 1 << j for i, j in itertools.combinations(range(N), 2)]
MON = {u: mono(u) for u in U}
pairs = list(itertools.combinations(mons, 2))
Ts = [1 << a | 1 << b | 1 << c for a, b, c in itertools.combinations(range(N), 3)]
C = np.array([[sum(1 for A, B in pairs if (T | u | A | B) == ALL) % 2 for u in U] for T in Ts], dtype=np.int64)
subs = [[u for u in range(1 << N) if (u & T) == u] for T in Ts]
sgn = [[(-1) ** (3 - bin(u).count('1')) for u in s] for s in subs]
def check(qset):
    q = np.zeros(1 << N, dtype=np.int64)
    for u in qset: q ^= MON[u]
    D = wht(H ^ q) - WH
    vec = np.zeros(len(U), dtype=np.int64)
    for u in qset: vec[U.index(u)] ^= 1
    pred = (C @ vec) % 2
    for k in range(len(Ts)):
        dT = int(sum(int(D[u]) * s for u, s in zip(subs[k], sgn[k])))
        if dT % 64 != 0 or (dT // 64) % 2 != pred[k]: return False
    return True
singles = all(check([u]) for u in U)
pairs_ok = all(check([u, v]) for u, v in itertools.combinations(U, 2))
random.seed(11)
rand_ok = all(check([u for u in U if random.random() < random.choice([.1, .3, .5, .7])]) for _ in range(1000))
print(f"d_T/64 formula against direct Walsh sums, all 220 masks: every single monomial (79): {singles} | every pair (3,081): {pairs_ok} | 1,000 random residuals: {rand_ok}")
# Control: with one coefficient of the formula flipped, the same check must fail.
C[0, 13] ^= 1
ctrl = not all(check([u]) for u in U)
C[0, 13] ^= 1
print("control: one flipped coefficient is caught:", ctrl, "| restored:", all(check([u]) for u in U))
print("PASS" if singles and pairs_ok and rand_ok and ctrl else "FAIL")
