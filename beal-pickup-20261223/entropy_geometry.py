"""The entropy part of the Beal record (B06, with the Fork identity), replayed from the F8/F18
definitions, and joined to the arithmetic results.  Exact counting; floats only for logs
and for the operator checks (error below 1e-9).

Frame: cases with equal weight.  A yes/no reading is a sign X = +-1.  A record R splits the
cases into fibres.  With m_r = mean of X on fibre r:
    d = |mean X|   (bias),   V = Var(m_r)   (visible),   U = mean(1 - m_r^2)   (unresolved),
    d^2 + U + V = 1.
"""
from fractions import Fraction as Fr
from itertools import product
from math import log2
import numpy as np, random

h2 = lambda p: 0.0 if p in (0, 1) else -p * log2(p) - (1 - p) * log2(1 - p)
dot = lambda a, b: bin(a & b).count("1") & 1

def triangle(cases, X, R):
    """exact (d^2, U, V, H(X|R)) for equal-weight cases."""
    n = len(cases); fib = {}
    for c in cases: fib.setdefault(R(c), []).append(X(c))
    mean = Fr(sum(X(c) for c in cases), n)
    U = sum(Fr(len(v), n) * (1 - Fr(sum(v), len(v)) ** 2) for v in fib.values())
    V = sum(Fr(len(v), n) * Fr(sum(v), len(v)) ** 2 for v in fib.values()) - mean ** 2
    H = sum(len(v) / n * h2((1 + sum(v) / len(v)) / 2) for v in fib.values())
    return mean ** 2, U, V, H

print("== 1. One F18 turn on m positive pairs: profile (Y,U), actor (A,C), L = A.U + C.Y, O = Y + L A")
for m in (1, 2, 3):
    q = 1 << m
    cases = list(product(range(q), repeat=4))                       # (Y, U, A, C)
    O = lambda c: c[0] ^ ((dot(c[2], c[1]) ^ dot(c[3], c[0])) * c[2])
    assert all(c[0] in (O(c), O(c) ^ c[2]) for c in cases)
    # entropy of the whole original half Y given (O, A, C), and given O alone
    def cond_entropy(key):
        fib = {}
        for c in cases: fib.setdefault(key(c), {}).setdefault(c[0], 0); fib[key(c)][c[0]] += 1
        tot = len(cases)
        return sum(sum(v.values()) / tot * -sum(x / sum(v.values()) * log2(x / sum(v.values())) for x in v.values()) for v in fib.values())
    Hk = cond_entropy(lambda c: (O(c), c[2], c[3])); Hh = cond_entropy(O)
    formula = 1 + m / 2 - (q + 1) / (2 * q) * log2(1 + 1 / q) - m / (2 * q)
    same = Fr(sum(1 for c in cases if c[0] == O(c)), len(cases))
    print(f" m={m}: Y is O or O+A in every case; H(Y | O, actor) = {Hk:.6f} (record: {1 - 2**-m:.6f}); "
          f"Pr(Y = O) = {same} (record: {Fr(q + 1, 2 * q)}); H(Y | O) = {Hh:.6f} (record formula: {formula:.6f})")
    # the triangle for one parity question s.Y under three retentions
    s = 1
    X = lambda c: 1 - 2 * dot(s, c[0])
    for name, R, p in (("actor hidden", lambda c: O(c), Fr(1, 2)),
                       ("actor kept", lambda c: (O(c), c[2], c[3]), None)):
        d2, U, V, H = triangle(cases, X, R)
        extra = f"record: U = 1 - p^2 = {1 - p**2}, V = p^2 = {p**2}, H = {h2(float((1 - p) / 2)):.6f}" if p else "each fibre is forced or balanced"
        print(f"      question s.Y, {name}: d^2 = {d2}, U = {U}, V = {V}, H = {H:.6f}   ({extra})")

print("== 2. The operators: P = mean over fibres, T = multiply by the sign, J = 2P - I")
m = 2; q = 1 << m
cases = list(product(range(q), repeat=4)); n = len(cases)
Of = lambda c: c[0] ^ ((dot(c[2], c[1]) ^ dot(c[3], c[0])) * c[2])
def ops(cases, X, R):
    n = len(cases); idx = {}
    for i, c in enumerate(cases): idx.setdefault(R(c), []).append(i)
    P = np.zeros((n, n))
    for v in idx.values(): P[np.ix_(v, v)] = 1 / len(v)
    T = np.diag([float(X(c)) for c in cases])
    return P, T, idx
X = lambda c: 1 - 2 * dot(1, c[0])
P, T, idx = ops(cases, X, lambda c: Of(c))
I = np.eye(n); D = P @ T @ T @ P - (P @ T @ P) @ (P @ T @ P); Lop = (I - P) @ T @ P
one = np.ones(n) / np.sqrt(n)
mr = {r: np.mean([X(cases[i]) for i in v]) for r, v in idx.items()}
diag_ok = all(abs((D @ np.isin(np.arange(n), v).astype(float))[v[0]] - (1 - mr[r] ** 2)) < 1e-9 for r, v in idx.items())
print(f" Fork identity D = P T^2 P - (P T P)^2 = L*L with L = (I-P) T P: max error {np.abs(D - Lop.T @ Lop).max():.1e}")
print(f" D multiplies each fibre by its own unresolved variance 1 - m_r^2: {diag_ok};  <1, D 1> = {one @ D @ one:.6f} = U (3/4)")
# quarter turn: admit only actors with s.A = 1
adm = [c for c in cases if dot(1, c[2]) == 1]
P, T, idx = ops(adm, X, lambda c: (Of(c), c[2], c[3]))
na = len(adm); J = 2 * P - np.eye(na)
basis = []
for v in idx.values():
    e = np.zeros(na); e[v] = 1; basis += [e, T @ e]
Bm = np.linalg.qr(np.array(basis).T)[0][:, :np.linalg.matrix_rank(np.array(basis))]
JT = Bm.T @ J @ T @ Bm
print(f" actors with s.A = 1 only: every fibre is balanced; |P T P| = {np.abs(P @ T @ P).max():.1e}; on the space made by the "
      f"record functions and their signed copies: |JT + TJ| = {np.abs(Bm.T @ (J @ T + T @ J) @ Bm).max():.1e}, "
      f"|(JT)^2 + I| = {np.abs(JT @ JT + np.eye(JT.shape[0])).max():.1e}")
P2, T2, _ = ops(cases, X, lambda c: (Of(c), c[2], c[3]))
print(f" all actors: some fibres are forced, and P T P is not zero: |P T P| = {np.abs(P2 @ T2 @ P2).max():.2f}")

print("== 3. Known compositions: missing answers = m - j, j = dim(gR meet R)")
def Bf(x, y, m):
    s = 0
    for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
    return s
rng = random.Random(1); ok = True; seen = {}
for m in (2, 3):
    N = 1 << (2 * m); Rb = [1 << (2 * i) for i in range(m)]
    span = lambda vs: {sum((b for k, b in enumerate(vs) if (t >> k) & 1), 0) if False else __import__('functools').reduce(lambda a, b: a ^ b, [b for k, b in enumerate(vs) if (t >> k) & 1], 0) for t in range(1 << len(vs))}
    Rset = span(Rb)
    for _ in range(300):
        g = list(range(N))
        for _ in range(rng.randint(0, 7)):
            v = rng.randrange(N); g = [x ^ (v if Bf(v, x, m) else 0) for x in g]
        gR = {g[r] for r in Rset}; j = len(gR & Rset).bit_length() - 1
        # record = answers of g x to the R questions; target = answers of x to the R questions
        fib = {}
        for x in range(N):
            fib.setdefault(tuple(Bf(r, g[x], m) for r in Rb), set()).add(tuple(Bf(r, x, m) for r in Rb))
        sizes = {len(v) for v in fib.values()}
        ok &= sizes == {1 << (m - j)}
        seen[(m, j)] = seen.get((m, j), 0) + 1
print(f" 600 random compositions: on every fibre the original answers take exactly 2^(m-j) values, all equally often: {ok}; cases seen (m, j): {dict(sorted(seen.items()))}")

print("== 4. The return law as a coordinate: a question that was forced, after n known turns")
for m in (2, 3, 6):
    q = 1 << m
    Fn = [Fr(1, q + 1) + Fr(q, q + 1) * Fr(q - 1, 2 * q) ** n for n in range(0, 6)]
    print(f" m={m}: share of forced (V) = F_n = {[str(x) for x in Fn]}; share of balanced (U) = 1 - F_n; mean missing entropy = 1 - F_n bit")
print(" one turn (n = 1), actor kept: V = 1/2. Actor hidden: V = 1/4. Keeping the actor moves the point from p^2 to p.")

print("== 5. Join with the arithmetic results")
a = [0, 0, 5, 5, 10]; b = [-1, -1, 1, 1, 3, 3, 3, 4, 7, 8, 10, 10]
for J in (4, 5):
    rec = lambda L: tuple(Fr(sum(x**j for x in L), len(L)) for j in range(1, J + 1))
    cases2 = [("a", rec(a)), ("b", rec(b))]
    d2, U, V, H = triangle(cases2, lambda c: 1 if c[0] == "a" else -1, lambda c: c[1])
    print(f" the pair of lengths 5 and 12, equal weight, record = {J} means, question = which length: U = {U}, V = {V}, H = {H:.0f} bit")
x = [3, 8, 9, 14, 20, 21, 27, 30, 31, 44, 52, 57, 60, 71, 90]
E = sum(1 if v % 2 == 0 else -1 for v in x); L = len(x)
print(f" a list of {L} entries: the parity sign of a random entry has d = |E|/L = {Fr(abs(E), L)}, so d^2 = {Fr(E*E, L*L)} and "
      f"H = h2((1+d)/2) = {h2((1 + abs(E) / L) / 2):.6f} bit; four means of the list force this number (NEW-RESULTS 2e)")

print("== 6. The angle on each fibre: J T turns the plane of (record function, its signed copy) by a, with cos a = m_r")
for name, cs, Rk in (("one turn, m = 2, actor hidden", cases, lambda c: Of(c)),
                     ("one turn, m = 2, actor kept", cases, lambda c: (Of(c), c[2], c[3]))):
    Pk, Tk, idxk = ops(cs, X, Rk); Jk = 2 * Pk - np.eye(len(cs)); worst = 0.0; angles = set()
    for r, v in idxk.items():
        mr_ = float(np.mean([X(cs[i]) for i in v]))
        e = np.zeros(len(cs)); e[v] = 1
        if abs(abs(mr_) - 1) < 1e-12: angles.add(round(float(np.degrees(np.arccos(mr_))), 6)); continue
        Q = np.linalg.qr(np.array([e, Tk @ e]).T)[0]
        M = Q.T @ Jk @ Tk @ Q                       # 2 x 2
        worst = max(worst, abs(np.trace(M) / 2 - mr_), abs(np.linalg.det(M) - 1))
        angles.add(round(float(np.degrees(np.arccos(mr_))), 6))
    print(f" {name}: J T is a rotation on every such plane (largest error {worst:.1e}); angles in degrees: {sorted(angles)}")
ts = np.linspace(1e-6, 1 - 1e-6, 20001); f = np.array([h2((1 + t ** 0.5) / 2) for t in ts])
print(f" entropy as a function of cos^2 a is concave (largest second difference {np.diff(f, 2).max():.1e}), and h2((1+m)/2) >= 1 - m^2 "
      f"(least gap {min(h2((1 + mm) / 2) - (1 - mm * mm) for mm in np.linspace(-1, 1, 4001)):.1e}); so U <= H(X|R) <= h2((1 + sqrt(1-U))/2)")
