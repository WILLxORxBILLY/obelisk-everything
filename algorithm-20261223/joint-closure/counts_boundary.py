"""The count boundary: equal counts are classical, unequal counts are universal (my code, Jan 2 2027).
Usage: python3 -I counts_boundary.py
The native real turn of REALTURNS (step 37) is conjugation by 1 + g, with g odd: the coherent sum of leaving a word alone
once and acting on it once, with equal counts. The Pusey session's step 458 uses (1 + 2w)/sqrt5, with counts 1 and 2.
A. For integer counts a, b (not both 0), (a + b i)/sqrt(a^2 + b^2) is a root of unity exactly when ab = 0 or |a| = |b|.
B. Equal counts: (1 + g)/sqrt2 acts on the lifts as the native F18 turn T_g, a Clifford map. The real turns generate a
   finite group.
C. Unequal nonzero counts on a single odd word w give exp(theta w) with theta/pi irrational. At rank >= 6, with the
   real turns, they generate a dense subgroup of exactly SO(2^m) or USp(2^m) by the Arf invariant of q (U(2^m) on a
   sector of an odd silent charge). At rank 4 the same holds for Arf 1; for Arf 0 the odd grades form two orbits, and
   one unequal sum is needed in each. There is no control qubit.
So the boundary between classical and universal coherent sums of native acts is the equality of their counts."""
import sys; sys.dont_write_bytecode = True
import itertools, random
from fractions import Fraction as Fr
import numpy as np
ok_all = True
def report(name, cond, extra=""):
    global ok_all
    ok_all &= bool(cond); print(f"{'PASS' if cond else 'FAIL'}  {name}{(': ' + extra) if extra else ''}")
rng = random.Random(20270102)
# ---------- exact Z[omega][1/2] matrices (as in universality.py) ----------
class QW:
    def __init__(s, comps, den=0): s.c = [np.array(x, dtype=object) for x in comps]; s.den = den
    @staticmethod
    def from_gauss(M):
        re = np.rint(M.real).astype(int); im = np.rint(M.imag).astype(int); assert np.allclose(M, re + 1j * im)
        z = np.zeros_like(re); return QW([re, z, im, z], 0)
    def __matmul__(s, o):
        out = [np.zeros((s.c[0].shape[0], o.c[0].shape[1]), dtype=object) for _ in range(4)]
        for a in range(4):
            for b in range(4):
                k = a + b; sg = 1 if k < 4 else -1
                out[k % 4] = out[k % 4] + sg * s.c[a].dot(o.c[b])
        return QW(out, s.den + o.den)
    def times_inv_sqrt2(s):
        out = [np.zeros_like(s.c[0]) for _ in range(4)]
        for a in range(4):
            for sh, sg in ((1, 1), (3, -1)):
                k = a + sh; s2 = sg * (1 if k < 4 else -1); out[k % 4] = out[k % 4] + s2 * s.c[a]
        return QW(out, s.den + 1)
    def plus(s, o):
        e = max(s.den, o.den); return QW([x * 2 ** (e - s.den) + y * 2 ** (e - o.den) for x, y in zip(s.c, o.c)], e)
    def numeric(s): return sum(s.c[k].astype(float) * np.exp(1j * np.pi / 4 * k) for k in range(4)) / 2 ** s.den
    def modp(s, p, wp, conj=False):
        w = pow(wp, p - 2, p) if conj else wp; inv2 = pow(2, p - 2, p)
        tot = np.zeros(s.c[0].shape, dtype=object)
        for k in range(4): tot = tot + s.c[k] * pow(w, k, p)
        return np.array((tot * pow(inv2, s.den, p)) % p, dtype=np.int64)
def charpoly_integral(Mq, n):
    def mul(A, B):
        out = [np.zeros((n, n), dtype=object) for _ in range(4)]
        for a in range(4):
            for b in range(4):
                kk = a + b; sg = 1 if kk < 4 else -1; out[kk % 4] = out[kk % 4] + sg * A[a].dot(B[b])
        return out
    A = [np.array([[Fr(int(v), 2 ** Mq.den) for v in row] for row in x], dtype=object) for x in Mq.c]
    Mk = [np.array([[Fr(0)] * n for _ in range(n)], dtype=object) for _ in range(4)]; cprev = [Fr(1), Fr(0), Fr(0), Fr(0)]
    ok = True
    for kk in range(1, n + 1):
        AM = mul(A, Mk); Mk = [AM[t] + np.eye(n, dtype=object) * cprev[t] for t in range(4)]
        AMk = mul(A, Mk); cprev = [-sum(AMk[t][i, i] for i in range(n)) / kk for t in range(4)]
        ok &= all(x.denominator == 1 for x in cprev)
    return ok
def find_prime(limit):
    p = limit - 1
    while True:
        if p % 8 == 1 and all(p % q for q in range(3, int(p ** 0.5) + 1, 2)): return p
        p -= 2
def primitive_8th_root(p):
    for g in range(2, 1000):
        w = pow(g, (p - 1) // 8, p)
        if pow(w, 4, p) == p - 1: return w
def rref_rank(M, p):
    M = np.array(M, dtype=np.int64) % p; r = 0; nrows, ncols = M.shape
    for cidx in range(ncols):
        if r == nrows: break
        nz = np.nonzero(M[r:, cidx])[0]
        if nz.size == 0: continue
        piv = r + int(nz[0]); M[[r, piv]] = M[[piv, r]]
        M[r] = M[r] * pow(int(M[r, cidx]), p - 2, p) % p
        oth = np.nonzero(M[:, cidx])[0]; oth = oth[oth != r]
        if oth.size: M[oth] = (M[oth] - np.outer(M[oth, cidx], M[r])) % p
        r += 1
    return r
def inverse_modp(B, p):
    n = B.shape[0]; aug = np.concatenate([B % p, np.eye(n, dtype=np.int64)], axis=1)
    for cidx in range(n):
        piv = cidx + int(np.nonzero(aug[cidx:, cidx])[0][0]); aug[[cidx, piv]] = aug[[piv, cidx]]
        aug[cidx] = aug[cidx] * pow(int(aug[cidx, cidx]), p - 2, p) % p
        oth = np.nonzero(aug[:, cidx])[0]; oth = oth[oth != cidx]
        if oth.size: aug[oth] = (aug[oth] - np.outer(aug[oth, cidx], aug[cidx])) % p
    return aug[:, n:]
def traceless_paulis_modp(nq, p, wp):
    i_p = pow(wp, 2, p)
    basis = {0: np.array([[1, 0], [0, 1]]), 1: np.array([[0, 1], [1, 0]]), 2: np.array([[1, 0], [0, p - 1]]), 3: np.array([[0, p - i_p], [i_p, 0]])}
    out = []
    for labels in itertools.product(range(4), repeat=nq):
        if not any(labels): continue
        M = np.ones((1, 1), dtype=np.int64)
        for l in labels: M = np.kron(M, basis[l]) % p
        out.append(M.astype(np.int64))
    return out
def adjoint_modp(gate, paulis, p, wp):
    d = paulis[0].shape[0]; n = len(paulis); invd = pow(d, p - 2, p)
    g = gate.modp(p, wp); gdag = gate.modp(p, wp, conj=True).T
    Pst = np.array([P.T.reshape(d * d) for P in paulis], dtype=np.int64)
    A = np.zeros((n, n), dtype=np.int64)
    for qi, Q in enumerate(paulis):
        M = (g.dot(Q) % p).dot(gdag) % p
        A[:, qi] = Pst.dot(M.reshape(d * d)) % p * invd % p
    return A
def commutant_upper_bound(mats, p, rng, extra=40):
    n = mats[0].shape[0]
    for attempt in range(4):
        v = np.array([rng.randrange(p) for _ in range(n)], dtype=np.int64)
        Ws, vecs, ech = [np.eye(n, dtype=np.int64)], [v], {}
        def reduce(w):
            w = w % p
            for pc, row in ech.items():
                if w[pc]: w = (w - w[pc] * row) % p
            return w
        def add(w):
            pc = int(np.nonzero(w)[0][0]); w = w * pow(int(w[pc]), p - 2, p) % p
            for q_ in list(ech):
                if ech[q_][pc]: ech[q_] = (ech[q_] - ech[q_][pc] * w) % p
            ech[pc] = w
        add(v % p); qi = 0
        while qi < len(vecs) and len(vecs) < n:
            for A in mats:
                w = A.dot(vecs[qi]) % p; r = reduce(w)
                if r.any(): add(r); vecs.append(w); Ws.append(A.dot(Ws[qi]) % p)
                if len(vecs) == n: break
            qi += 1
        if len(vecs) == n: break
    else:
        return None
    B = np.array(vecs, dtype=np.int64).T; Binv = inverse_modp(B, p)
    Wt = np.array(Ws, dtype=np.int64).reshape(n * n, n)
    coords = [Binv.dot(A.dot(B) % p) % p for A in mats]
    rows = []
    for t in range(n + extra):
        g = t % len(mats); R = np.array([[rng.randrange(p) for _ in range(n)] for _ in range(n)], dtype=np.int64)
        Q = (mats[g].T.dot(R) - R.dot(coords[g].T)) % p
        rows.append(Q.T.reshape(n * n).dot(Wt) % p)
    return n - rref_rank(np.array(rows), p)
# ---------- native charts ----------
def Bf(J):
    def B(x, y):
        acc = 0
        for i in range(len(J)):
            if x >> i & 1: acc ^= J[i]
        return bin(acc & y).count('1') % 2
    return B
def quad(J, n):                                           # the language lane's base refinement Q
    Jm = [[J[j] >> i & 1 for j in range(n)] for i in range(n)]
    return [sum(Jm[i][j] for i in range(n) for j in range(i) if p_ >> i & 1 and p_ >> j & 1) % 2 for p_ in range(1 << n)]
def structures(J, n):
    Q = quad(J, n)
    return {c: [(bin(c & v).count('1') + Q[v]) % 2 for v in range(1 << n)] for c in range(1 << n)}
def arf(qv, n): s = sum((-1) ** x for x in qv); m = n // 2; assert abs(s) == 2 ** m; return 0 if s > 0 else 1
def nondegenerate(J, n):
    rows = list(J); rk = 0
    for bit in range(n):
        piv = next((r for r in rows if r >> bit & 1), None)
        if piv is None: continue
        rows = [r ^ piv if r >> bit & 1 else r for r in rows if r != piv]; rk += 1
    return rk == n
def symplectic_labels(J, n):
    """images of the basis grades as Pauli symplectic vectors (x | z) on n/2 qubits keeping B"""
    B = Bf(J); rest = [1 << i for i in range(n)]; pairs = []
    while rest:
        e = rest.pop(0); f = next(v for v in rest if B(e, v)); rest.remove(f)
        rest = [v ^ (B(v, f) * e) ^ (B(v, e) * f) for v in rest]; rest = [v for v in rest if v]
        pairs.append((e, f))
    m = n // 2; lab = {}
    def coords(v):                                        # v = sum a_k e_k + b_k f_k -> Pauli (x = a, z = b) in the symplectic basis
        a = [B(v, f) for (e, f) in pairs]; b = [B(e, v) for (e, f) in pairs]; return a, b
    return coords, m
I2 = np.eye(2, dtype=complex); PX = np.array([[0, 1], [1, 0]], dtype=complex); PZ = np.diag([1, -1]).astype(complex)
def pauli(a, b):
    M = np.eye(1, dtype=complex)
    for x, z in zip(a, b):
        P = I2
        if x and z: P = PX @ PZ
        elif x: P = PX
        elif z: P = PZ
        M = np.kron(M, P)
    return M
def real_generators(J, n, qv):
    """g_v for every grade v: ordered products of basis generators g_i = (1 or i) * Pauli, real relations"""
    coords, m = symplectic_labels(J, n)
    base = []
    for i in range(n):
        a, b = coords(1 << i); P = pauli(a, b)
        if not np.allclose(P @ P, np.eye(2 ** m)): P = 1j * P        # make it square to +1 first (XZ squares to -1)
        base.append(P if qv[1 << i] == 0 else 1j * P)
    g = {}
    for v in range(1 << n):
        M = np.eye(2 ** m, dtype=complex)
        for i in range(n):
            if v >> i & 1: M = M @ base[i]
        g[v] = M
    return g, m
def gate_set(J, n, qv, live=False, with_S=False, limit=None, seed=0):
    B = Bf(J); g, m = real_generators(J, n, qv); d = 2 ** m
    pairs = [(a, b) for a in range(1, 1 << n) for b in range(a + 1, 1 << n) if B(a, b) and qv[a] == qv[b] and (not live or qv[a] == 1)]
    if limit and len(pairs) > limit: pairs = random.Random(seed).sample(pairs, limit)
    gates = {'H': QW.from_gauss(np.kron(np.array([[1, 1], [1, -1]]), np.eye(d))).times_inv_sqrt2()}
    P0 = np.kron(np.diag([1, 0]), np.eye(d)); P1 = np.kron(np.diag([0, 1]), np.eye(d)); p0 = np.rint(P0.real).astype(int); z = np.zeros_like(p0)
    for a, b in pairs:
        S_ = g[a] + g[b]
        gates[('u', a, b)] = QW.from_gauss(np.kron(I2, S_)).times_inv_sqrt2()
        gates[('c', a, b)] = QW.from_gauss(P1 @ np.kron(I2, S_)).plus(QW([z, p0, z, -p0], 0)).times_inv_sqrt2()
    if with_S: gates['S'] = QW.from_gauss(np.kron(np.diag([1, 1j]), np.eye(d)))
    return gates, g, m, pairs
def theta_J(g, n, m):
    """solve J conj(g_i) = g_i J for the basis generators; return J and Theta^2 sign"""
    d = 2 ** m; rows = []
    for i in range(n):
        G = g[1 << i]
        rows.append(np.kron(G.conj().T, np.eye(d)) - np.kron(np.eye(d), G))   # vec(J conj(G) - G J) with column-major vec: (conj(G)^T (x) I - I (x) G) vec J
    A = np.vstack(rows); u, s, vh = np.linalg.svd(A); null = int((s < 1e-9).sum())
    J = vh[-1].conj().reshape(d, d, order='F'); J = J / np.sqrt(abs(np.linalg.det(J)) ** (1 / d))
    sq = J @ J.conj(); lam = sq[0, 0]
    sign = 1 if np.allclose(sq, np.eye(d) * lam) and lam.real > 0 else -1 if np.allclose(sq, np.eye(d) * lam) and lam.real < 0 else 0
    return J, sign, null
p = find_prime(1 << 20); wp = primitive_8th_root(p)
# ================= A. the Gaussian-integer lemma =================
def gpow(z, n):
    r = (1, 0)
    for _ in range(n): r = (r[0] * z[0] - r[1] * z[1], r[0] * z[1] + r[1] * z[0])
    return r
lemA = all(((gpow((a, b), 8)[1] == 0) == (a * b == 0 or abs(a) == abs(b))) for a in range(-60, 61) for b in range(-60, 61) if (a, b) != (0, 0))
report("A: for integer counts a, b (not both 0), u = (a + b i)/sqrt(a^2 + b^2) is a root of unity exactly when ab = 0 or |a| = |b|. Proof: u^2 = z/conj(z) lies in Q(i), whose roots of unity are +-1, +-i; so u is a root of unity iff z/conj(z) is one of them iff z is real, imaginary or on a diagonal. Equivalently z^8 is real; checked exactly for all |a|, |b| <= 60",
       lemA)
# ================= B. equal counts are the native real turns, and they stay finite =================
B_ok = True; sizes = []
for cname, Jr in (('H+H', [2, 1, 8, 4]), ('K4', [14, 13, 11, 7])):
    nn = 4; S = structures(Jr, nn); Bq = Bf(Jr)
    for c in (0, 3):
        qv = S[c]; g, m = real_generators(Jr, nn, qv); d = 2 ** m
        odd = [v for v in range(1, 16) if qv[v] == 1]
        turns = {v: (np.eye(d) + g[v]) / np.sqrt(2) for v in odd}
        # conjugation by (1 + g_a)/sqrt2 sends g_x to +-g_(T_a x), T_a x = x + B(a, x) a (the native turn)
        for a_ in odd:
            U = turns[a_]
            for x in range(1, 16):
                img = U @ g[x] @ U.conj().T; y = x ^ (a_ if Bq(a_, x) else 0)
                B_ok &= np.allclose(img, g[y]) or np.allclose(img, -g[y])
        # the group they generate is finite: breadth-first search on exact rounded matrices
        key = lambda M: tuple(np.round(M.real * 2 ** (m + 2)).astype(int).ravel().tolist()) + tuple(np.round(M.imag * 2 ** (m + 2)).astype(int).ravel().tolist())
        seen = {key(np.eye(d, dtype=complex)): np.eye(d, dtype=complex)}; todo = [np.eye(d, dtype=complex)]
        while todo and len(seen) < 100000:
            M = todo.pop()
            for U in turns.values():
                N = U @ M; kk = key(N)
                if kk not in seen: seen[kk] = N; todo.append(N)
        sizes.append((cname, c, len(seen))); B_ok &= len(seen) < 100000
report("B: equal counts are REALTURNS' real turns: for every odd actor g, conjugation by (1 + g)/sqrt2 sends each lift g_x to +-g_(T_g x), the native F18 turn (checked on two rank-4 charts and two structures each); the group the equal-count sums generate is finite (Clifford), so they alone stay classical",
       B_ok, ", ".join(f"{c0}/{c1}: {s} elements" for c0, c1, s in sizes))
# ================= C. one unequal sum on one odd word suffices =================
def odd_orbits(Jr, nn, qv):
    Bq = Bf(Jr); odd = [v for v in range(1, 1 << nn) if qv[v] == 1]; left = set(odd); orbs = []
    while left:
        start = min(left); seen = {start}; todo = [start]
        while todo:
            x = todo.pop()
            for a_ in odd:
                y = x ^ (a_ if Bq(a_, x) else 0)
                if y not in seen: seen.add(y); todo.append(y)
        orbs.append(sorted(seen)); left -= seen
    return orbs
orb_ok = True; txt1 = []
for cname, Jr in (('H+H', [2, 1, 8, 4]), ('K4', [14, 13, 11, 7]), ('J6', [36, 20, 11, 4, 2, 1]), ('J8', [22, 41, 73, 134, 97, 146, 148, 104])):
    nn = len(Jr); S = structures(Jr, nn); pattern = {}
    for c in range(1 << nn):
        sizes_ = tuple(sorted(len(o) for o in odd_orbits(Jr, nn, S[c]))); pattern.setdefault((arf(S[c], nn), sizes_), 0); pattern[(arf(S[c], nn), sizes_)] += 1
    if nn == 4: orb_ok &= set(pattern) == {(0, (3, 3)), (1, (10,))}
    else: orb_ok &= all(len(sz) == 1 for (_, sz) in pattern)
    txt1.append(f"{cname}: " + "; ".join(f"Arf {a0}, orbits {list(sz)} x{k}" for (a0, sz), k in sorted(pattern.items())))
report("C1: the native real turns (odd transvections T_g) act transitively on the odd grades for every signed structure of J6 and J8 (rank 6 and 8, both Arf invariants); at rank 4 they do so for Arf 1, and for Arf 0 the six odd grades split into two orbits of three (so(4) = su(2) + su(2) is not simple)",
       orb_ok, " | ".join(txt1))
C2 = True; txt = []
vec = lambda A: np.concatenate([A.real.ravel(), A.imag.ravel()])
for cname, Jr, cs in (('H+H', [2, 1, 8, 4], (0, 3)), ('K4', [14, 13, 11, 7], (0, 3)), ('J6', [36, 20, 11, 4, 2, 1], (0, 63))):
    nn = len(Jr); S = structures(Jr, nn)
    for c in cs:
        qv = S[c]; g, m = real_generators(Jr, nn, qv); d = 2 ** m
        odd = [v for v in range(1, 1 << nn) if qv[v] == 1]; turns = [(np.eye(d) + g[v]) / np.sqrt(2) for v in odd]
        reps_ = [o[0] for o in odd_orbits(Jr, nn, qv)]
        def orbit_span(ws):
            orbit = [g[w] for w in ws]; keys = {tuple(np.round(x, 6).ravel()) for x in orbit}; i_ = 0
            while i_ < len(orbit):
                for U in turns:
                    N = U @ orbit[i_] @ U.conj().T; kk = tuple(np.round(N, 6).ravel())
                    if kk not in keys: keys.add(kk); orbit.append(N)
                i_ += 1
            return np.linalg.matrix_rank(np.array([vec(x) for x in orbit]))
        want = d * (d - 1) // 2 if arf(qv, nn) == 0 else d * (d + 1) // 2
        one = orbit_span(reps_[:1]); allr = orbit_span(reps_)
        ok_here = allr == want and ((one == want) == (len(reps_) == 1))
        C2 &= ok_here; txt.append(f"{cname}/{c}: one word {one}, one per orbit {allr}, of {want}")
report("C2: direct check: the conjugates under the real turns of one odd word per orbit span the whole Lie algebra of Aut(Theta) on the register; one word suffices exactly when there is one orbit", C2, "; ".join(txt))
J8r = [22, 41, 73, 134, 97, 146, 148, 104]; B8 = Bf(J8r); T8 = [[B8(x, y) for y in range(256)] for x in range(256)]
def span_(vs):
    S_ = {0}
    for v in vs: S_ |= {t ^ v for t in S_}
    return S_
def nondeg(vs):
    S_ = span_(vs); return len(S_) == 2 ** len(vs) and not any(r and all(T8[r][t] == 0 for t in S_) for r in S_)
def common6(w, v):
    if T8[w][v]: base = [w, v]
    else:
        y = next(t for t in range(1, 256) if T8[w][t] and not T8[v][t]); y2 = next(t for t in range(1, 256) if T8[v][t] and not T8[w][t])
        if T8[y][y2]: y2 ^= w
        base = [w, y, v, y2]
    while len(base) < 6:
        perp = [t for t in range(1, 256) if all(T8[t][b] == 0 for b in base)]
        z = perp[0]; z2 = next(t for t in perp if T8[z][t]); base += [z, z2]
    return base if nondeg(base) else None
pairs_ok = all(common6(w, v) is not None for w in range(1, 256) for v in range(1, 256) if v != w)
report("C3: every two distinct nonzero grades of J8 lie in a common nondegenerate rank-6 subspace (all 64,770 ordered pairs, by the construction: if B(w, v) = 0, partners y, y' with B(w, y) = B(v, y') = 1, B(v, y) = B(w, y') = 0, B(y, y') = 0 after y' + w, then a hyperbolic pair in the orthogonal complement); the same construction works in any nondegenerate chart of rank >= 6. With C1 at rank 6, the real turns of that subspace carry w to v, so at every rank >= 6 one odd word reaches every odd word", pairs_ok)
report("C4: THEOREM (the count boundary). On a nondegenerate chart, let (a + b w)/sqrt(a^2 + b^2) act on the register, for integer counts a, b and an odd word w. If ab = 0 or |a| = |b| it has finite order; |a| = |b| is the native real turn (Clifford), and the real turns together stay finite and classical (A, B). If ab != 0 and |a| != |b|, it is exp(theta w) with theta/pi irrational, so its closure is the whole circle exp(t w) (A). At rank >= 6, one such sum on a single odd word, with the native real turns, generates a dense subgroup of exactly SO(2^m) (Arf 0) or USp(2^m) (Arf 1): the Lie algebra holds every odd word (C1, C3), and their span is Lie(Aut(Theta)) (C2, native_charts.py M14). At rank 4 the same holds for Arf 1, and for Arf 0 it needs one such sum in each of the two orbits. With an odd silent charge the group is U(2^m) on its sector",
       lemA and B_ok and orb_ok and C2 and pairs_ok)
# ================= D. cross-check with the quaternionic-descent lane =================
# QUATERNIONIC-FOUNDATIONS-20270102.md (branch frontier/quaternionic-descent, commit 93fe36cb) splits J8 under the declared
# charge as A + C with "A basis masks (1,2,6,33); C basis masks (9,18,97,134)" and lists A's nonzero even grades as 6, 33, 38, 37, 36.
S8d = structures(J8r, 8)[255]
A_ = span_([1, 2, 6, 33]); C_ = span_([9, 18, 97, 134])
orthAC = all(T8[a][c] == 0 for a in A_ for c in C_) and len({a ^ c for a in A_ for c in C_}) == 256 and nondeg([1, 2, 6, 33]) and nondeg([9, 18, 97, 134])
def arf_set(S_): return 0 if sum((-1) ** S8d[v] for v in S_) > 0 else 1
evenA = sorted(v for v in A_ if v and S8d[v] == 0)
report("D: cross-check with the quaternionic-descent lane: its blocks A = span(1, 2, 6, 33) and C = span(9, 18, 97, 134) are orthogonal, nondegenerate and fill J8; under the declared charge each has Arf 1 (a quaternionic cell, USp type) while J8 has Arf 0 (real, SO type), because Arf invariants add (1 + 1 = 0), as H (x) H is the real algebra M_4(R); A's nonzero even grades are 6, 33, 36, 37, 38, as that lane lists",
       orthAC and arf_set(A_) == 1 and arf_set(C_) == 1 and arf_set(range(256)) == 0 and evenA == [6, 33, 36, 37, 38])
print("PASS" if ok_all else "FAIL")
