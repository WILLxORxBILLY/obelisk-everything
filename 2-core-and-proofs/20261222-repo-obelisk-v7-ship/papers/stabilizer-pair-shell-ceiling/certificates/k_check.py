"""Exact and numerical checks for the section on real Hermitian shells.

Single-threaded. Python 3 standard library plus numpy. Exact work uses
Python integers and fractions.Fraction; numpy is used only for eigenvalues
of explicit real symmetric matrices, and every floating comparison is
reported with its tolerance.

Run:  python3 -B k_check.py > k_check.out
"""
import os
os.environ.setdefault("OMP_NUM_THREADS", "1")
os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
os.environ.setdefault("MKL_NUM_THREADS", "1")
os.environ.setdefault("VECLIB_MAXIMUM_THREADS", "1")
import itertools
import random
from fractions import Fraction
from math import comb, isqrt, sqrt
import numpy as np

random.seed(20261217)
FAIL = []


def check(cond, msg):
    if not cond:
        FAIL.append(msg)
        print("FAIL", msg)


# ---------------------------------------------------------------------------
# Part A. Signed word counts (recursive definition, arc crossings, subset DP)
# ---------------------------------------------------------------------------
def cross(adj, i, w):
    """(-1)^{# neighbours of i strictly before the first occurrence of i in w}."""
    s = 1
    for j in w:
        if j == i:
            return s
        if adj[i][j]:
            s = -s
    return s


def tally(adj, w):
    """Recursive signed tally, as in the formal definition (fuel = len w)."""
    if not w:
        return 1
    i, rest = w[0], list(w[1:])
    if i not in rest:
        return 0
    c = cross(adj, i, rest)
    rest.remove(i)  # erase first occurrence
    return c * tally(adj, rest)


def tally_arcs(adj, w):
    """Closed form: 0 if some letter is odd, else (-1)^{# crossing arcs with adjacent labels}."""
    pos = {}
    for t, i in enumerate(w):
        pos.setdefault(i, []).append(t)
    arcs = []
    for i, ps in pos.items():
        if len(ps) % 2:
            return 0
        for u in range(0, len(ps), 2):
            arcs.append((ps[u], ps[u + 1], i))
    c = 0
    for (a, b, i), (x, y, j) in itertools.combinations(arcs, 2):
        if adj[i][j] and ((a < x < b < y) or (x < a < y < b)):
            c += 1
    return -1 if c % 2 else 1


def words_dp(adj, a, L):
    """Signed weighted count C_L(B,a) before absolute value, via ordered products."""
    m = len(a)
    d = {0: 1}
    for _ in range(L):
        nd = {}
        for state, v in d.items():
            for i in range(m):
                if a[i] == 0:
                    continue
                low = sum(1 << j for j in range(i) if adj[i][j])
                sgn = -1 if bin(low & state).count("1") % 2 else 1
                key = state ^ (1 << i)
                nd[key] = nd.get(key, 0) + sgn * v * a[i]
        d = nd
    return d.get(0, 0)


def words_brute(adj, a, L):
    m = len(a)
    tot = 0
    for w in itertools.product(range(m), repeat=L):
        pr = 1
        for i in w:
            pr *= a[i]
        if pr:
            tot += pr * tally(adj, list(w))
    return tot


def graph_from_edges(m, edges):
    adj = [[0] * m for _ in range(m)]
    for i, j in edges:
        adj[i][j] = adj[j][i] = 1
    return adj


def all_graphs(m):
    pairs = list(itertools.combinations(range(m), 2))
    for mask in range(1 << len(pairs)):
        yield graph_from_edges(m, [pairs[t] for t in range(len(pairs)) if mask >> t & 1])


print("== Part A: signed word counts ==")
nwords = 0
for adj in all_graphs(4):
    for L in (2, 4, 6):
        for w in itertools.product(range(4), repeat=L):
            w = list(w)
            t1, t2 = tally(adj, w), tally_arcs(adj, w)
            check(t1 == t2, "tally vs arcs %s %s" % (adj, w))
            nwords += 1
print("recursive tally = arc-crossing formula on all 64 labelled 4-vertex graphs, lengths 2,4,6:",
      nwords, "words")
ncmp = 0
for adj in all_graphs(4):
    for L in (2, 4, 6):
        for _ in range(3):
            a = [random.randint(0, 3) for _ in range(4)]
            check(words_dp(adj, a, L) == words_brute(adj, a, L), "dp vs brute")
            ncmp += 1
print("subset-DP weighted count = brute-force sum of tallies:", ncmp, "cases (64 graphs x 3 lengths x 3 weights)")


# Real Pauli realisation: U_i = X_i prod_{j<i, j~i} Z_j on m qubits.
def pauli_realisation(adj):
    m = len(adj)
    X = np.array([[0, 1], [1, 0]], dtype=np.int64)
    Z = np.array([[1, 0], [0, -1]], dtype=np.int64)
    I2 = np.eye(2, dtype=np.int64)
    Us = []
    for i in range(m):
        M = np.array([[1]], dtype=np.int64)
        for q in range(m):
            f = X if q == i else (Z if (q < i and adj[i][q]) else I2)
            M = np.kron(M, f)
        Us.append(M)
    return Us


def check_realisation(adj, Us):
    m = len(adj)
    dim = Us[0].shape[0]
    I = np.eye(dim, dtype=np.int64)
    for i in range(m):
        if not (np.array_equal(Us[i], Us[i].T) and np.array_equal(Us[i] @ Us[i], I)):
            return False
        for j in range(m):
            sgn = -1 if adj[i][j] else 1
            if not np.array_equal(Us[i] @ Us[j], sgn * (Us[j] @ Us[i])):
                return False
    return True


def matpow_obj(M, L):
    R = np.eye(M.shape[0], dtype=object)
    for _ in range(L):
        R = R.dot(M)
    return R


def H_of(Us, a, s):
    M = np.zeros_like(Us[0])
    for i in range(len(Us)):
        M = M + (-a[i] if s[i] else a[i]) * Us[i]
    return M


tests = [
    ("path P3", graph_from_edges(3, [(0, 1), (1, 2)])),
    ("triangle K3", graph_from_edges(3, [(0, 1), (1, 2), (0, 2)])),
    ("4-cycle C4", graph_from_edges(4, [(0, 1), (1, 2), (2, 3), (3, 0)])),
    ("star K13", graph_from_edges(4, [(0, 1), (0, 2), (0, 3)])),
    ("5-cycle C5", graph_from_edges(5, [(i, (i + 1) % 5) for i in range(5)])),
    ("2K2+K1", graph_from_edges(5, [(0, 1), (2, 3)])),
]
print("-- exact identity sum_s H(a,s)^L = 2^m C_L(a) I in the real Pauli realisation --")
for name, adj in tests:
    m = len(adj)
    Us = pauli_realisation(adj)
    check(check_realisation(adj, Us), "realisation " + name)
    for a in ([1] * m, [random.randint(0, 3) for _ in range(m)]):
        for L in (2, 4, 8):
            S = np.zeros(Us[0].shape, dtype=object)
            for s in itertools.product((0, 1), repeat=m):
                S = S + matpow_obj(H_of(Us, a, s).astype(object), L)
            C = words_dp(adj, a, L)
            ok = all(S[i, j] == (2 ** m * C if i == j else 0)
                     for i in range(S.shape[0]) for j in range(S.shape[1]))
            check(ok, "identity %s a=%s L=%d" % (name, a, L))
            check(C >= 0, "signed count nonnegative")
    print("%-12s realisation verified (real symmetric, square 1, graph exact);"
          " identity exact for a=1 and a random, L=2,4,8" % name)

print("-- closed threshold: C_L <= R(a)^L <= 2^m C_L and C_L^(1/L) -> R(a) --")
for name, adj in tests:
    m = len(adj)
    Us = pauli_realisation(adj)
    a = [1] * m
    R = max(np.max(np.abs(np.linalg.eigvalsh(H_of(Us, a, s).astype(float))))
            for s in itertools.product((0, 1), repeat=m))
    row = []
    for n in range(0, 5):
        L = 2 ** (n + 1)
        C = words_dp(adj, a, L)
        check(C <= R ** L * (1 + 1e-9) and R ** L <= 2 ** m * C * (1 + 1e-9), "sandwich " + name)
        row.append("%.6f" % (C ** (1.0 / L)))
    print("%-12s R(1)=%.6f  C_L^(1/L), L=2..32: %s" % (name, R, " ".join(row)))

print("-- Test(B,n,k) for complete graphs K_m (C_L = (sum a_i^2)^(L/2)) --")
for m in range(1, 5):
    adj = graph_from_edges(m, list(itertools.combinations(range(m), 2)))
    n = 0
    while 2 ** (n + 1) < m:
        n += 1
    L = 2 ** (n + 1)
    for a in itertools.product(range(4), repeat=m):
        check(words_dp(adj, list(a), L) == sum(x * x for x in a) ** (L // 2), "K_m count formula")
    best = 0
    for k in range(1, 4):
        ok = False
        for a in itertools.product(range((2 * k + 1) * m + 1), repeat=m):
            D = sum(a)
            # closed form C_L = (sum a_i^2)^(L/2), verified exactly just above
            if 0 < D <= (2 * k + 1) * m and k ** L * sum(x * x for x in a) ** (L // 2) <= D ** L:
                ok = True
                break
        if ok:
            best = k
    check(best == isqrt(m), "K_m largest k")
    print("K_%d: L=%d, largest k with Test passing = %d = floor(sqrt(m)); G(K_m)=1/sqrt(m)=%.4f"
          % (m, L, best, 1 / sqrt(m)))

# ---------------------------------------------------------------------------
# Part E. Rank and clique number do not determine G (C5 versus 2K2+K1)
# ---------------------------------------------------------------------------
print("== Part E: five-cycle versus two edges and an isolated vertex ==")


def rank_mod2(rows):
    rows = [r for r in rows]
    rk = 0
    for bit in range(64):
        piv = next((r for r in rows if r >> bit & 1), None)
        if piv is None:
            continue
        rows.remove(piv)
        rows = [r ^ piv if r >> bit & 1 else r for r in rows]
        rk += 1
    return rk


def clique_number(adj):
    m = len(adj)
    best = 1
    for k in range(2, m + 1):
        for S in itertools.combinations(range(m), k):
            if all(adj[i][j] for i, j in itertools.combinations(S, 2)):
                best = k
    return best


C5 = tests[4][1]
SP = tests[5][1]
for name, adj in (("C5", C5), ("2K2+K1", SP)):
    rows = [sum(adj[i][j] << j for j in range(5)) for i in range(5)]
    print("%-7s F2-rank %d, clique number %d, uniform fourth count C_4 = %d"
          % (name, rank_mod2(rows), clique_number(adj), words_dp(adj, [1] * 5, 4)))
check(words_dp(C5, [1] * 5, 4) == 45 and words_dp(SP, [1] * 5, 4) == 57, "fourth tallies")
Us = pauli_realisation(C5)
P = [Us[i] @ Us[(i + 2) % 5] for i in range(5)]
I32 = np.eye(32, dtype=np.int64)
ok = all(np.array_equal(P[i] @ P[i], I32) and np.array_equal(P[i], P[i].T) for i in range(5))
ok = ok and all(np.array_equal(P[i] @ P[j], -(P[j] @ P[i])) for i in range(5) for j in range(5) if i != j)
check(ok, "C5 nonedge products")
print("C5: the five non-edge products U_i U_{i+2} are symmetric involutions and pairwise anticommute:", ok)
vals = []
for s in itertools.product((0, 1), repeat=5):
    vals.append(np.max(np.abs(np.linalg.eigvalsh(H_of(Us, [1] * 5, s).astype(float)))))
target = sqrt(5 + 2 * sqrt(5))
check(max(abs(v - target) for v in vals) < 1e-9, "C5 norm")
print("C5: ||sum_i s_i U_i|| = sqrt(5+2 sqrt 5) = %.9f for all 32 signings (max dev %.1e);"
      " G(C5) = %.9f" % (target, max(abs(v - target) for v in vals), target / 5))
UsS = pauli_realisation(SP)
dev = 0.0
for _ in range(200):
    p = [random.random() for _ in range(5)]
    tot = sum(p)
    p = [x / tot for x in p]
    R = max(np.max(np.abs(np.linalg.eigvalsh(sum((-p[i] if s[i] else p[i]) * UsS[i].astype(float)
                                                  for i in range(5)))))
            for s in itertools.product((0, 1), repeat=5))
    formula = sqrt(p[0] ** 2 + p[1] ** 2) + sqrt(p[2] ** 2 + p[3] ** 2) + p[4]
    dev = max(dev, abs(R - formula))
check(dev < 1e-9, "split formula")
print("2K2+K1: max_s ||H(p,s)|| = |(p1,p2)| + |(p3,p4)| + p5 on 200 random p (max dev %.1e);"
      " G = 1/sqrt 2 = %.9f" % (dev, 1 / sqrt(2)))

# ---------------------------------------------------------------------------
# Part D. Finite separation
# ---------------------------------------------------------------------------
print("== Part D: separation ==")


def is_prime(n):
    return n >= 2 and all(n % q for q in range(2, isqrt(n) + 1))


def b_of(p):
    return sum(comb(3 * p, j) for j in range(p))


print("-- largest k with 6k 27^p <= 32^p (sufficient condition of the threshold theorem), p = 3..60 --")
first = {}
for p in range(3, 61):
    k = 32 ** p // (6 * 27 ** p)
    check(6 * k * 27 ** p <= 32 ** p < 6 * (k + 1) * 27 ** p, "k table")
    if is_prime(p) and p % 2:
        first.setdefault(k, p)
    print("p=%2d%s  kmax=%d" % (p, " (odd prime)" if is_prime(p) and p % 2 else "", k))
print("first odd prime admitting k>=1:", min(p for p in range(3, 61) if is_prime(p) and p % 2
                                              and 32 ** p >= 6 * 27 ** p),
      "; first odd prime admitting k>=2:", min(p for p in range(3, 61) if is_prime(p) and p % 2
                                              and 32 ** p >= 12 * 27 ** p))
print("-- odd primes: b = sum_{j<p} C(3p,j), m = 8^p, b 4^p <= 27^p, 6b/m <= 6(27/32)^p,"
      " sharper k = floor(m/(6b)) --")
for p in [q for q in range(3, 61) if is_prime(q) and q % 2]:
    b, m = b_of(p), 8 ** p
    check(b * 4 ** p <= 27 ** p, "tail bound")
    check(Fraction(6 * b, m) <= 6 * Fraction(27, 32) ** p, "6b/m bound")
    kreg = 32 ** p // (6 * 27 ** p)
    ksharp = m // (6 * b)
    check(kreg <= ksharp, "condition k <= k from 6b/m")
    print("p=%2d  b=%d  6b/m=%.7g  6(27/32)^p=%.7g  k_condition=%d  k_from_6b/m=%d"
          % (p, b, 6 * b / m, 6 * (27 / 32) ** p, kreg, ksharp))
b11 = b_of(11)
print("p=11 exact: b=%d, 8^11=%d, 54b=%d <= 8^11: %s, 60b=%d > 8^11: %s"
      % (b11, 8 ** 11, 54 * b11, 54 * b11 <= 8 ** 11, 60 * b11, 60 * b11 > 8 ** 11))


def dist(x, y):
    return bin(x ^ y).count("1")


print("-- host graph Q_{3p} with distance-2p edges, p = 3 --")
p = 3
n = 3 * p
V = list(range(1 << n))
# distances inside a weight-parity class are even; no nonzero even multiple of p other than 2p is <= 3p
check(all(dist(x, y) % 2 == 0 for x in V for y in V if bin(x).count("1") % 2 == bin(y).count("1") % 2),
      "parity of distances")
for q in [q for q in range(3, 200) if is_prime(q)]:
    mult = [t for t in range(1, 3 * q + 1) if t % q == 0 and t % 2 == 0]
    check(mult == [2 * q], "even multiples")
print("within a parity class all distances are even; for odd primes p < 200 the only even multiple"
      " of p in [1,3p] is 2p")
ball = [x for x in V if bin(x).count("1") < p]
check(all(dist(x, y) != 2 * p for x in ball for y in ball), "ball independent")
print("Hamming ball of radius p-1 about 0 is independent: alpha >= b = %d; proved bound alpha <= 2b = %d"
      % (len(ball), 2 * b_of(p)))


def rank_mod(M, q):
    M = [row[:] for row in M]
    rk, cols = 0, len(M[0])
    r = 0
    for c in range(cols):
        piv = next((i for i in range(r, len(M)) if M[i][c] % q), None)
        if piv is None:
            continue
        M[r], M[piv] = M[piv], M[r]
        inv = pow(M[r][c], q - 2, q)
        M[r] = [(v * inv) % q for v in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] % q:
                f = M[i][c]
                M[i] = [(vi - f * vr) % q for vi, vr in zip(M[i], M[r])]
        r += 1
        if r == len(M):
            break
    return r


F = [[(1 - pow(dist(x, y), p - 1, p)) % p for y in V] for x in V]
rk = rank_mod(F, p)
check(rk <= b_of(p), "rank lemma")
print("rank over F_3 of the 512 x 512 matrix [1 - dist(x,y)^(p-1)] = %d <= b = %d;"
      " hence every independent set in one parity class has at most this many elements" % (rk, b_of(p)))
# greedy independent set in each parity class; on it the matrix restricts to the identity
for par in (0, 1):
    cls = [x for x in V if bin(x).count("1") % 2 == par]
    random.shuffle(cls)
    T = []
    for x in cls:
        if all(dist(x, y) != 2 * p for y in T):
            T.append(x)
    ident = all(F[x][y] == (1 if x == y else 0) for x in T for y in T)
    check(ident and len(T) <= b_of(p), "restriction identity")
    print("parity %d: greedy independent set of size %d; matrix restricted to it is the identity: %s"
          % (par, len(T), ident))

print("-- vector floor: u_x = (1/2, (-1)^{x_i}/(2 sqrt p)) --")
for p in (3,):
    n = 3 * p
    ok = True
    for x in range(1 << n):
        for y in range(1 << n):
            # 4p <u_x,u_y> = p + sum_i (-1)^{x_i+y_i}; compare with 4p (1 - dist/(2p))
            ip4p = p + sum((-1) ** ((x >> i & 1) + (y >> i & 1)) for i in range(n))
            if ip4p != 4 * p - 2 * dist(x, y):
                ok = False
    check(ok, "floor gram")
    print("p=3: <u_x,u_y> = 1 - dist(x,y)/(2p) exactly for all 512^2 pairs:", ok)
for p in (3, 5, 7, 11):
    pats = ["000", "011", "101", "110"]
    ws = [int("".join(ch * p for ch in pat), 2) for pat in pats]
    ok = all(dist(u, v) == 2 * p for u, v in itertools.combinations(ws, 2))
    check(ok, "four clique")
    print("p=%d: the four chunk words 000,011,101,110 are pairwise at distance 2p: %s" % (p, ok))

print("-- block estimate ||(sum U_a)(sum V_c)||^2 <= N^3 for U_a V_c = (-1)^{a.c} V_c U_a --")
Xm = np.array([[0, 1], [1, 0]], dtype=float)
Zm = np.array([[1, 0], [0, -1]], dtype=float)


def pauli_string(bits, r, M):
    out = np.array([[1.0]])
    for q in range(r):
        out = np.kron(out, M if bits >> q & 1 else np.eye(2))
    return out


for r in (1, 2, 3):
    N = 2 ** r
    Xs = [pauli_string(a, r, Xm) for a in range(N)]
    Zs = [pauli_string(c, r, Zm) for c in range(N)]
    ok = all(np.allclose(Xs[a] @ Zs[c], (-1) ** bin(a & c).count("1") * (Zs[c] @ Xs[a]))
             for a in range(N) for c in range(N))
    worst = 0.0
    for su in itertools.product((1, -1), repeat=N):
        A = sum(su[a] * Xs[a] for a in range(N))
        for sv in itertools.product((1, -1), repeat=N):
            Bm = sum(sv[c] * Zs[c] for c in range(N))
            nrm = np.linalg.norm(A @ Bm, 2)
            worst = max(worst, nrm ** 2 / N ** 3)
    A = sum(Xs)
    Bm = sum(Zs)
    eq = np.linalg.norm(A @ Bm, 2) ** 2 / N ** 3
    check(ok and worst <= 1 + 1e-9 and abs(eq - 1) < 1e-9, "block")
    print("N=%d: relations exact %s; max over all %d sign pairs of ||.||^2/N^3 = %.12f;"
          " all-plus value %.12f" % (N, ok, 4 ** N, worst, eq))

print("-- small lift: host C5, N=2 labels, edge (x,a)~(y,c) iff x~y and a=c=1 --")
# Pauli strings are monomial matrices: P|y> = (-1)^{z.y} |y xor x>.  All products
# below are computed exactly on this monomial representation (integer arithmetic);
# only the final spectral norms use floating point.
host = [[1 if (j - i) % 5 in (1, 4) else 0 for j in range(5)] for i in range(5)]
Hs = [[1, 1], [1, -1]]
verts = [(x, a) for x in range(5) for a in range(2)]
nq = len(verts)
dim = 1 << nq
ladj = [[1 if host[x][y] and Hs[a][c] == -1 else 0 for (y, c) in verts] for (x, a) in verts]
Ys = np.arange(dim, dtype=np.int64)


def mono(i):
    xb = 1 << i
    zb = sum(1 << j for j in range(i) if ladj[i][j])
    sign = np.array([-1 if bin(zb & int(y)).count("1") % 2 else 1 for y in range(dim)], dtype=np.int64)
    return (Ys ^ xb, sign)


def mono_mul(A, B):
    # (A B)|y> = sB(y) sA(pB(y)) |pA(pB(y))>
    pA, sA = A
    pB, sB = B
    return (pA[pB], sB * sA[pB])


def dense(terms):
    M = np.zeros((dim, dim), dtype=np.int64)
    for c, (pm, sg) in terms:
        np.add.at(M, (pm, Ys), c * sg)
    return M


Um = [mono(i) for i in range(nq)]
I_mono = (Ys.copy(), np.ones(dim, dtype=np.int64))
ok = True
for i in range(nq):
    sq = mono_mul(Um[i], Um[i])
    ok = ok and np.array_equal(sq[0], Ys) and np.all(sq[1] == 1)
    D = dense([(1, Um[i])])
    ok = ok and np.array_equal(D, D.T)
    for j in range(nq):
        ab, ba = mono_mul(Um[i], Um[j]), mono_mul(Um[j], Um[i])
        sgn = -1 if ladj[i][j] else 1
        ok = ok and np.array_equal(ab[0], ba[0]) and np.array_equal(ab[1], sgn * ba[1])
check(ok, "lift realisation")
print("10-qubit realisation of the lifted graph verified exactly (symmetric, square 1, graph exact):", ok)
worst_delta = 0.0
worst_ratio = 0.0
ntrial = 5
for trial in range(ntrial):
    s = [random.choice((1, -1)) for _ in verts]
    # 2 X_x as a list of (coefficient, monomial)
    X2 = [[(s[2 * x], Um[2 * x]), (s[2 * x + 1], Um[2 * x + 1])] for x in range(5)]

    def prod4(x, y):  # 4 X_x X_y as an exact integer matrix
        return dense([(c1 * c2, mono_mul(m1, m2)) for c1, m1 in X2[x] for c2, m2 in X2[y]])

    delta = 0.0
    for x in range(5):
        for y in range(5):
            P4 = prod4(x, y)
            if host[x][y]:
                delta = max(delta, np.linalg.norm(P4.astype(float), 2) / 4)
            elif not np.array_equal(P4, prod4(y, x)):
                check(False, "lift commute")
    worst_delta = max(worst_delta, delta)
    S2 = dense([t for x in range(5) for t in X2[x]])  # 2 S
    Snorm = np.max(np.abs(np.linalg.eigvalsh(S2.astype(float)))) / 2
    for rr in range(0, 4):
        L = 2 ** rr
        rhs = 5 ** L * delta + 2 ** 5 * 2 ** L
        worst_ratio = max(worst_ratio, Snorm ** L / rhs)
check(worst_delta <= 1 / sqrt(2) + 1e-9 and worst_ratio <= 1 + 1e-9, "lift bound")
print("%d random signings: non-adjacent blocks commute exactly; max ||X_x X_y|| on host edges = %.6f"
      " <= 1/sqrt(2); max of ||S||^L / (M^L delta + 2^M alpha^L), M=5, alpha=2, L=1,2,4,8: %.6f <= 1"
      % (ntrial, worst_delta, worst_ratio))

# ---------------------------------------------------------------------------
# Part C. The Walsh shell
# ---------------------------------------------------------------------------
print("== Part C: Walsh comparison on mixed requests and on the full shell ==")


def sylvester(r):
    N = 2 ** r
    return [[(-1) ** bin(a & c).count("1") for c in range(N)] for a in range(N)]


for r in (1, 2, 3, 4):
    N = 2 ** r
    H = sylvester(r)
    lab = [(a, b) for a in range(N) for b in range(N)]
    K = np.array([[H[a][e] * H[c][b] for (c, e) in lab] for (a, b) in lab], dtype=np.int64)
    q = N * N - 1
    o = 0
    ok = np.array_equal(K, K.T) and all(K[i, i] == 1 for i in range(N * N))
    ok = ok and np.array_equal(K @ K, N * N * np.eye(N * N, dtype=np.int64))
    ok = ok and all(K[o, j] == 1 for j in range(N * N))
    ok = ok and all(K[i].sum() == 0 for i in range(1, N * N))
    K0 = K[1:, 1:]
    J0 = np.ones((q, q), dtype=np.int64)
    ok = ok and np.array_equal(K0 @ np.ones(q, dtype=np.int64), -np.ones(q, dtype=np.int64))
    ok = ok and np.array_equal(K0 @ K0, N * N * np.eye(q, dtype=np.int64) - J0)
    Zc = (N - 1) * (N * np.eye(q) - K0) - J0  # (N-1) times the certificate
    mineig_Z = np.linalg.eigvalsh(Zc.astype(float)).min()
    Gm = (np.ones((N * N, N * N), dtype=np.int64) + K + N * np.eye(N * N, dtype=np.int64))
    diag_ok = all(Gm[i, i] == N + 2 for i in range(N * N))
    zero_ok = all(Gm[i, j] == 0 for i in range(N * N) for j in range(N * N) if K[i, j] == -1)
    mineig_G = np.linalg.eigvalsh(Gm.astype(float)).min()
    G0 = Gm[1:, 1:]
    rows_const = all(G0[i].sum() == (N - 1) * (N + 2) for i in range(q))
    mean_sq = Fraction(int(G0.sum()), (N + 2) * q * q)
    check(ok and diag_ok and zero_ok and rows_const and mean_sq == Fraction(1, N + 1)
          and mineig_Z > -1e-7 and mineig_G > -1e-7, "walsh shell N=%d" % N)
    print("N=%2d: K symmetric, diag 1, K^2=N^2 I, origin row ones, other row sums 0, K0 1=-1,"
          " K0^2=N^2 I-J0: %s; min eig of (N-1)(N I-K0)-J0 = %.2e; Gram (J+K+NI)/(N+2): unit diag %s,"
          " zeros on anticommuting pairs %s, min eig %.2e, constant off-origin row sum N-1 %s,"
          " squared mean over nonzero labels = %s"
          % (N, ok, mineig_Z, diag_ok, zero_ok, mineig_G / (N + 2), rows_const, mean_sq))

print("-- full weight-d shell over two Walsh blocks plus n0 neutral coordinates --")
for r in (1, 2):
    N = 2 ** r
    H = sylvester(r)
    for n0 in (0, 1, 2):
        coords = [("A", a) for a in range(N)] + [("B", c) for c in range(N)] + [("O", t) for t in range(n0)]

        def S(u, v):
            if u[0] == "A" and v[0] == "B":
                return H[u[1]][v[1]]
            if u[0] == "B" and v[0] == "A":
                return H[v[1]][u[1]]
            return 1

        for d in range(2, n0 + 3):
            reqs = list(itertools.combinations(range(len(coords)), d))

            def phi(s):
                xa = xb = 0
                for t in s:
                    if coords[t][0] == "A":
                        xa ^= coords[t][1]
                    elif coords[t][0] == "B":
                        xb ^= coords[t][1]
                return (xa, xb)

            ok = True
            for s in reqs:
                for t in reqs:
                    cst = 1
                    for u in s:
                        for v in t:
                            cst *= S(coords[u], coords[v])
                    (a, b), (c, e) = phi(s), phi(t)
                    if cst != H[a][e] * H[c][b]:
                        ok = False
            labels = {phi(s) for s in reqs}
            allok = len(labels) == N * N
            check(ok and allok, "full shell factorisation")
            print("N=%d n0=%d d=%d: %d requests; comparison factors through the label map: %s;"
                  " all %d labels attained: %s" % (N, n0, d, len(reqs), ok, N * N, allok))

print()
print("TOTAL FAILURES:", len(FAIL))
