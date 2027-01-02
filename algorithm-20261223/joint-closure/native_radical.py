"""The native imaginary unit: an odd silent charge (my code, Jan 2 2027). Usage: python3 -I native_radical.py
Follows native_charts.py, which covers nondegenerate charts. Here the chart may be degenerate. Its radical R (the grades
silent to every grade) carries a linear q. A radical grade r commutes with every lift.
A. If q(r) = 1, then g_r squares to -1 and commutes with everything. In an irreducible representation it is +-i, so no
   antiunitary fixes the lifts: the reality of native_charts.py is gone. If q vanishes on R, the radical acts as signs,
   and each sector is the nondegenerate quotient chart with the induced structure, whose type is Arf(q bar).
B. Base, rank 4 plus a one-grade radical, all 32 structures on each of two charts: with an odd radical grade the group is
   infinite and the adjoint commutant is 1, so the closure is SU(8) with no supplied phase; with an even one it is 2,
   giving SO(8) or USp(8) by the Arf invariant of the quotient.
C. Every rank: each grade outside R lies in W + R with W nondegenerate of rank 4. So an odd radical grade gives
   SU(2^(m+1)) on each sector (m = half the rank of V/R), and an even radical gives the type of the quotient.
D. Inside the actual chart J8, for every signed structure and every odd grade h, the grades silent to h form a sub-chart
   with radical {h}. There g_h is a native imaginary unit, and coherent contacts are strictly universal on each of its
   two sectors, which Theta swaps. The actual square: its plane (receipts 7, 39, 103, 71) has radical {96}, the silent
   pair's h. Because q(96) = q(32) + q(64), h is odd exactly when the square's actors have opposite parity (128 of 256
   structures). It is never odd in REALTURNS' 64 structures where both actors' turns are real. Under the declared charge,
   the actor 32 is odd, so it is a native i for every charge silent to it. Direct checks on J8 sub-charts."""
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

# ================= degenerate charts: the radical =================
def span_of(vs):
    S = {0}
    for v in vs: S |= {s ^ v for s in S}
    return S
def radical_of(U, B): return [r for r in U if r and all(B(r, s) == 0 for s in U)]
def basis_of(vs):
    out = []; ech = []
    for v in vs:
        w = v
        for e in ech:
            if w ^ e < w: w ^= e
        if w:
            out.append(v); ech.append(w); ech.sort(reverse=True)
    return out
def degenerate_rep(U_basis, B, qfun, sector=1):
    """irreducible representation of the charge algebra of span(U_basis): radical generators act as scalars
    (i^q(r) times the sector sign), a nondegenerate complement by Pauli words; returns g_v for every v in the span, m"""
    U = span_of(U_basis); rad = basis_of(radical_of(U, B))
    # a complement of the radical inside U, reduced to a symplectic basis
    comp = []
    for v in U_basis:
        if len(basis_of(rad + comp + [v])) > len(rad) + len(comp): comp.append(v)
    rest = list(comp); pairs = []
    while rest:
        e = rest.pop(0); f = next(v for v in rest if B(e, v)); rest.remove(f)
        rest = [v ^ (B(v, f) * e) ^ (B(v, e) * f) for v in rest]; rest = [v for v in rest if v and (v not in span_of(rad) or False)]
        rest = [v for v in rest if any(B(v, w) for w in U)]
        pairs.append((e, f))
    m = len(pairs)
    gens = []                                             # (grade, matrix)
    for k, (e, f) in enumerate(pairs):
        for vec, (x, z) in ((e, (1, 0)), (f, (0, 1))):
            a = [0] * m; b_ = [0] * m
            if x: a[k] = 1
            if z: b_[k] = 1
            P = pauli(a, b_)
            gens.append((vec, P if qfun(vec) == 0 else 1j * P))
    for r in rad:
        gens.append((r, (1j if qfun(r) else 1) * sector * np.eye(2 ** m, dtype=complex)))
    # every grade of U as an ordered product of the generators (the generators' grades form a basis of U)
    gb = [gv for gv, _ in gens]; g = {}
    for sel in range(1 << len(gens)):
        v = 0; M = np.eye(2 ** m, dtype=complex)
        for t in range(len(gens)):
            if sel >> t & 1: v ^= gens[t][0]; M = M @ gens[t][1]
        g[v] = M
    return g, m, rad
def degenerate_gates(U_basis, B, qfun, with_S=False, limit=None, seed=0):
    g, m, rad = degenerate_rep(U_basis, B, qfun)
    U = sorted(span_of(U_basis)); d = 2 ** m
    pairs = [(a, b) for i_, a in enumerate(U) for b in U[i_ + 1:] if a and B(a, b) and qfun(a) == qfun(b)]
    if limit and len(pairs) > limit: pairs = random.Random(seed).sample(pairs, limit)
    gates = {'H': QW.from_gauss(np.kron(np.array([[1, 1], [1, -1]]), np.eye(d))).times_inv_sqrt2()}
    P0 = np.kron(np.diag([1, 0]), np.eye(d)); P1 = np.kron(np.diag([0, 1]), np.eye(d)); p0 = np.rint(P0.real).astype(int); z = np.zeros_like(p0)
    for a, b in pairs:
        S_ = g[a] + g[b]
        gates[('u', a, b)] = QW.from_gauss(np.kron(I2, S_)).times_inv_sqrt2()
        gates[('c', a, b)] = QW.from_gauss(P1 @ np.kron(I2, S_)).plus(QW([z, p0, z, -p0], 0)).times_inv_sqrt2()
    if with_S: gates['S'] = QW.from_gauss(np.kron(np.diag([1, 1j]), np.eye(d)))
    return gates, g, m, rad, pairs
def antiunitary_count(g, m):
    """dimension of the space of J with J conj(g_v) = g_v J for all v (0: no antiunitary fixes the lifts)"""
    d = 2 ** m; rows = [np.kron(G.conj().T, np.eye(d)) - np.kron(np.eye(d), G) for G in g.values()]
    s = np.linalg.svd(np.vstack(rows), compute_uv=False); return int((s < 1e-9).sum())

p = find_prime(1 << 20); wp = primitive_8th_root(p)
paul3 = traceless_paulis_modp(3, p, wp)
def infinite(gates, d):
    names = [k for k in gates if k not in ('H', 'S')]
    cs = [k for k in names if k[0] == 'c']; us = [k for k in names if k[0] == 'u']
    for c_ in cs[:6]:
        for u_ in us[:8]:
            if not charpoly_integral(gates['H'] @ gates[c_] @ gates[u_], d): return True
    return False
def arf_quotient(U_basis, B, qfun):
    """Arf of the induced structure on the quotient by the radical (q must vanish on the radical)"""
    U = span_of(U_basis); rad = set(span_of(radical_of(U, B)))
    reps = {}
    for v in sorted(U):
        key = min(v ^ r for r in rad)
        reps.setdefault(key, v)
    s = sum((-1) ** qfun(v) for v in reps.values()); m2 = len(reps)
    return 0 if s > 0 else 1
# ================= A and B =================
A_ok = True; B_ok = True; rows = []
for cname, Jr in (('H+H+0', [2, 1, 8, 4, 0]), ('K4+0', [14, 13, 11, 7, 0])):
    Bq = Bf(Jr); S5 = structures(Jr, 5)
    for c in range(32):
        qv = S5[c]; qf = lambda v, qv=qv: qv[v]
        gates, g, m, rad, pairs = degenerate_gates([1, 2, 4, 8, 16], Bq, qf)
        odd = qv[16] == 1; na = antiunitary_count(g, m)
        rel = all(np.allclose(g[v] @ g[v], (-1) ** qv[v] * np.eye(2 ** m)) for v in g) and all(np.allclose(g[16] @ g[v], g[v] @ g[16]) for v in g)
        ads = [adjoint_modp(gt, paul3, p, wp) for gt in gates.values()]
        cb = commutant_upper_bound(ads, p, rng); inf = infinite(gates, 8)
        dets = all(abs(np.linalg.det(gt.numeric()) - 1) < 1e-8 for gt in gates.values())
        if odd:
            A_ok &= rel and na == 0; B_ok &= cb == 1 and inf and dets
        else:
            A_ok &= rel and na == 1; B_ok &= cb == 2 and inf and dets
        rows.append((cname, c, odd, na, cb))
report("A: on the rank-4-plus-radical charts H+H+0 and K4+0, for all 32 signed structures each, the lifts obey g_v^2 = (-1)^q(v) and the radical lift commutes with all; with an odd radical grade no antiunitary fixes the lifts (the solution space is 0), with an even one exactly one does", A_ok, f"{len(rows)} cases")
report("B: base. With an odd radical grade (32 cases) the group is infinite and the adjoint commutant is 1 (modular rank bound), so the closure is SU(8) with no supplied phase; with an even one (32 cases) it is 2, the real or quaternionic type of the quotient chart (native_charts.py M15)", B_ok,
       f"odd: commutant {sorted({r[4] for r in rows if r[2]})}, even: {sorted({r[4] for r in rows if not r[2]})}")
# ================= C =================
J8 = [22, 41, 73, 134, 97, 146, 148, 104]; B8 = Bf(J8); S8 = structures(J8, 8)
def perp(h): return [v for v in range(256) if B8(v, h) == 0]
cov = True
for h in (96, 32, 7):
    U = perp(h); Ub = basis_of(U)
    for x in U:
        if x in (0, h): continue
        found = False
        for trial in range(200):
            y = next((v for v in U if B8(x, v)), None)
            if y is None: break
            cand = [v for v in U if B8(v, x) == 0 and B8(v, y) == 0 and v not in (0, h)]
            for z in cand:
                w = next((v for v in cand if B8(z, v)), None)
                if w is not None:
                    Wsp = span_of([x, y, z, w])
                    if len(Wsp) == 16 and not radical_of(Wsp, B8) and h not in Wsp: found = True; break
            break
        cov &= found
report("C: every grade of a sub-chart h-perp (h = 96, 32, 7 in J8) other than 0 and h lies in W + {0, h} with W nondegenerate of rank 4; so, by B and the window argument of native_charts.py, an odd radical grade gives SU on each sector at every rank, and an even one the quotient's type", cov)
# ================= D =================
real = [c for c in range(256) if S8[c][32] and S8[c][64]]
odd96 = [c for c in range(256) if S8[c][96]]
facts = (radical_of(span_of([7, 39, 103, 71]), B8) == [96] and B8(32, 64) == 0 and all(S8[c][96] == (S8[c][32] + S8[c][64]) % 2 for c in range(256))
         and len(odd96) == 128 and not any(S8[c][96] for c in real) and S8[255][96] == 0 and S8[255][32] == 1)
everyodd = all(sum(S8[c][v] for v in range(1, 256)) in (120, 136) for c in range(256))
report(f"D1: the actual square. Its plane (receipts 7, 39, 103, 71) has radical exactly {{96}}, the silent pair's h; q(96) = q(32) + q(64) for every structure, so h is odd (a native i in the plane) in exactly 128 of 256 structures, those where the actors 32 and 64 have opposite parity; in none of REALTURNS' 64 with both actors odd; not under the declared charge, where instead the actor 32 is odd. Every structure has 120 or 136 odd grades, each a native i for the grades silent to it",
       facts and everyodd)
paul4 = traceless_paulis_modp(4, p, wp)
checks = []
c_mixed = next(c for c in range(256) if S8[c][32] and not S8[c][64])
for (c, h) in ((c_mixed, 96), (255, 96), (255, 32)):
    qf = lambda v, c=c: S8[c][v]
    gates, g, m, rad, pairs = degenerate_gates(basis_of(perp(h)), B8, qf, limit=40, seed=h + c)
    ads = [adjoint_modp(gt, paul4, p, wp) for gt in gates.values()]
    cb = commutant_upper_bound(ads, p, rng)
    checks.append((c, h, S8[c][h], m, cb, antiunitary_count(g, m)))
D2 = all((cb == 1 and na == 0) if oddh else (cb == 2 and na == 1) for (c, h, oddh, m, cb, na) in checks) and all(m == 3 for (_, _, _, m, _, _) in checks)
report("D2: direct checks on sub-charts of J8 (grades silent to h; radical {h}; sector of dimension 16; 40 random contacts, 255 adjoint dimensions): h = 96 under a structure with the actors' parities opposite gives commutant 1 and no antiunitary (SU(16), native i); h = 96 under the declared charge gives 2 (real type); h = 32 under the declared charge gives 1 (SU(16): the actor 32 is a native i)",
       D2, str([(c, h, 'odd' if o else 'even', cb) for (c, h, o, m, cb, na) in checks]))
print("PASS" if ok_all else "FAIL")
