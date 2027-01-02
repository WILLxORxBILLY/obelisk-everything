"""Every native chart, classified: the quantum power of coherent contacts is decided by the Arf invariant of the signed
structure (my code, Jan 2 2027). Usage: python3 -I native_charts.py
Native data: a chart is a nondegenerate comparison B on the grades V = F2^n (n = 2m), read from rows as in the language
lane (B(x, y) = x^T J y). A signed structure is a refinement q: q(x + a) = q(x) + q(a) + B(x, a). The real charge algebra
has g_v g_w = +-g_(v+w), g_v^2 = (-1)^q(v), g_v g_w = (-1)^B(v, w) g_w g_v (REALTURNS, step 37). A contact (a, b) with
B(a, b) = 1 has a real unitary lift u = (g_a + g_b)/sqrt2 exactly when q(a) = q(b). 'Complete' contacts: all such pairs.
'Live' contacts: those with q(a) = q(b) = 1, so all three charges a, b, a + b are odd and both own turns are real.
Gates: the routing Hadamard, the contacts' lifts, and their two-sector controls.
A. Reality and its type, for every nondegenerate chart. An antiunitary Theta fixes every g_v: the conjugate representation
   has the same real relations, and the irreducible representation with central -1 acting as -1 is unique. Theta^2 is
   +1 or -1 (Schur). In the basis c (x) g_v, the Theta-fixed Lie algebra has the labels with (c not Y, q(v) = 1) or
   (c = Y, q(v) = 0). Their number is 2*4^m - (-1)^Arf(q) 2^m, because the sum of (-1)^q(v) is (-1)^Arf(q) 2^m. That number
   is dim so(2^(m+1)) exactly when Arf(q) = 0 and dim usp(2^(m+1)) when Arf(q) = 1. So Theta^2 = (-1)^Arf(q).
B. Base, rank 4, every signed structure, on two different charts: infinite group (exact), and an adjoint commutant of
   exactly 2 (or 1 with the phase S) by the modular rank bound of universality.py. So the closure is Aut(Theta) n SU.
C. Every rank. Every nonzero grade lies in a nondegenerate 4-dimensional subspace W. The gates of W are gates of V, and
   sigma_W is a *-isomorphism compatible with Theta. So the closure's Lie algebra holds every allowed label, and the
   closure is exactly SO(2^(m+1)) when Arf(q) = 0 and USp(2^(m+1)) when Arf(q) = 1, for complete and for live contacts.
   With S it is SU(2^(m+1)).
D. The actual charts. J8 (Origin Report 57; Blueprint 16's cube chart): 136 of its 256 signed structures give SO(32),
   120 give USp(32). The declared charge, the 64 with the square's actors odd, and the 32 where R's own turn is live are
   located exactly. J6: 36 give SO(16), 28 give USp(16). Direct cross-check on J6."""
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
# ================= A. reality type = Arf, every nondegenerate chart =================
A_ok = True; cnt = 0; cases = []
charts_small = {'H+H': [2, 1, 8, 4], 'K4': [14, 13, 11, 7]}
for k6 in range(18):                                      # random nondegenerate rank-6 and rank-8 charts
    nn = 6 if k6 < 12 else 8
    while True:
        M = [[0] * nn for _ in range(nn)]
        for i in range(nn):
            for j in range(i + 1, nn): M[i][j] = M[j][i] = rng.randrange(2)
        Jr = [sum(M[i][j] << j for j in range(nn)) for i in range(nn)]
        if nondegenerate(Jr, nn): break
    charts_small[f'random{nn}_{k6}'] = Jr
charts_small['J6'] = [36, 20, 11, 4, 2, 1]; charts_small['J8'] = [22, 41, 73, 134, 97, 146, 148, 104]
for name, Jr in charts_small.items():
    nn = len(Jr); assert nondegenerate(Jr, nn)
    S = structures(Jr, nn); cs = range(1 << nn) if nn <= 6 else rng.sample(range(1 << nn), 24)
    if name == 'J8': cs = list(cs) + [255]
    for c in cs:
        qv = S[c]; B = Bf(Jr)
        assert all(qv[a ^ b] == (qv[a] + qv[b] + B(a, b)) % 2 for a in range(0, 1 << nn, 7) for b in range(1 << nn))
        g, m = real_generators(Jr, nn, qv)
        rel = all(np.allclose(g[v] @ g[v], (-1) ** qv[v] * np.eye(2 ** m)) for v in range(1 << nn))
        J, sign, null = theta_J(g, nn, m)
        fix = all(np.allclose(J @ g[v].conj() @ np.linalg.inv(J), g[v]) for v in range(1 << nn))
        nall = sum(1 for cc in range(4) for v in range(1 << nn) if (cc != 3 and qv[v] == 1) or (cc == 3 and qv[v] == 0))
        d = 2 ** (m + 1); want = d * (d - 1) // 2 if arf(qv, nn) == 0 else d * (d + 1) // 2
        A_ok &= rel and null == 1 and fix and sign == (-1) ** arf(qv, nn) and nall == want; cnt += 1
report("A: for every signed structure of the rank-4 charts H+H and K4, every structure of J6 and of 12 random rank-6 charts, and 24 structures (plus the declared charge) of J8 and of 6 random rank-8 charts: the real generators obey g_v^2 = (-1)^q(v); the antiunitary Theta = J K fixing every g_v is unique up to scale; Theta^2 = (-1)^Arf(q); and the allowed labels number exactly dim so or dim usp accordingly. In general: the count 2*4^m - (-1)^Arf(q) 2^m forces Theta^2 = (-1)^Arf(q) for every nondegenerate chart",
       A_ok, f"{cnt} (chart, structure) cases")
# ================= B. base: rank 4 =================
paul3 = traceless_paulis_modp(3, p, wp)
def classify(Jr, nn, c, live, with_S, limit=None):
    qv = structures(Jr, nn)[c]
    gates, g, m, pairs = gate_set(Jr, nn, qv, live=live, with_S=with_S, limit=limit, seed=c)
    if not pairs: return None, None, None, 0
    paul = paul3 if m == 2 else traceless_paulis_modp(m + 1, p, wp)
    ads = [adjoint_modp(gt, paul, p, wp) for gt in gates.values()]
    cb = commutant_upper_bound(ads, p, rng)
    dets = all(abs(np.linalg.det(gt.numeric()) - 1) < 1e-8 for gt in gates.values())
    return cb, dets, gates, len(pairs)
def infinite(gates, d):
    names = [k for k in gates if k != 'H' and k != 'S']
    cs = [k for k in names if k[0] == 'c']; us = [k for k in names if k[0] == 'u']
    for c_ in cs[:6]:
        for u_ in us[:8]:
            if not charpoly_integral(gates['H'] @ gates[c_] @ gates[u_], d): return True
    return False
base = {}; txtB = []
for cname in ('H+H', 'K4'):
    Jr = charts_small[cname]
    for c in range(16):
        qv = structures(Jr, 4)[c]; a_ = arf(qv, 4)
        for live in (False, True):
            cb, dets, gates, npairs = classify(Jr, 4, c, live, False)
            if cb is None: base[(cname, c, live)] = ('no contacts', a_); continue
            inf = infinite(gates, 8)
            cbS, _, _, _ = classify(Jr, 4, c, live, True)
            base[(cname, c, live)] = (cb, cbS, inf, dets, a_, npairs)
ok_complete = all(v[0] == 2 and v[1] == 1 and v[2] and v[3] for (cn, c, live), v in base.items() if not live)
live_rows = {k: v for k, v in base.items() if k[2]}
ok_live = all(v[0] == 2 and v[1] == 1 and v[2] and v[3] for v in live_rows.values() if v[0] != 'no contacts')
arf_live = sorted({(v[4], v[0] if v[0] == 'no contacts' else 'universal' if (v[0] == 2 and v[2]) else f'commutant {v[0]}') for v in live_rows.values()})
report("B1: base, complete contacts. On both rank-4 charts (H+H and K4) and for all 16 signed structures each, the gates are in SU(8), the group is infinite (exact characteristic polynomial), the adjoint commutant is exactly 2 (and 1 with S); so the closure is Aut(Theta) n SU(8): SO(8) for the structures with Arf 0 and USp(8) for Arf 1, and SU(8) with S",
       ok_complete, f"{sum(1 for k in base if not k[2])} cases")
none_live = sum(1 for v in live_rows.values() if v[0] == 'no contacts')
report("B2: base, live contacts (both charges odd, so all three charges odd): every one of the 32 rank-4 (chart, structure) cases has live contacts, and they alone give the same closure (commutant 2, 1 with S, infinite)", ok_live and none_live == 0, "; ".join(f"Arf {a}: {s}" for a, s in arf_live))
# ================= C. every rank =================
def nondeg_4_containing(Jr, nn, x):
    B = Bf(Jr)
    y = next(v for v in range(1, 1 << nn) if B(x, v))
    perp = [v for v in range(1, 1 << nn) if not B(v, x) and not B(v, y)]
    for z in perp:
        w = next((v for v in perp if B(z, v)), None)
        if w is not None:
            span = set()
            for bits in range(16):
                s_ = 0
                for t, vec in enumerate((x, y, z, w)):
                    if bits >> t & 1: s_ ^= vec
                span.add(s_)
            Bm = [[B(a, b) for b in (x, y, z, w)] for a in (x, y, z, w)]
            if len(span) == 16 and nondegenerate([sum(Bm[i][j] << j for j in range(4)) for i in range(4)], 4): return (x, y, z, w)
    return None
cov = True
for name in ('J6', 'J8', 'random6_0', 'random8_12'):
    Jr = charts_small[name]; nn = len(Jr)
    cov &= all(nondeg_4_containing(Jr, nn, x) is not None for x in range(1, 1 << nn))
report("C1: every nonzero grade lies in a nondegenerate 4-dimensional subspace (x with a partner y, then a hyperbolic or anisotropic pair inside their orthogonal complement); checked for every grade of J6, J8 and two random charts", cov)
report("C2: THEOREM (every nondegenerate native chart, every signed structure, rank 2m >= 4). Coherent two-sector control of the real contacts (complete, or live where live contacts exist on the rank-4 windows) has closure exactly SO(2^(m+1)) when Arf(q) = 0 and USp(2^(m+1)) when Arf(q) = 1; with S it is SU(2^(m+1)). Proof: the closure lies in Aut(Theta) n SU (A); for each allowed label (c, x) pick W from C1; the gates of W are gates of V and sigma_W carries the closure of W, Aut(Theta_W) n SU(8) by B, into the closure of V; so the Lie algebra holds every allowed label, which span Lie(Aut(Theta))",
       A_ok and ok_complete and cov)
# ================= D. the actual charts =================
J8 = charts_small['J8']; S8 = structures(J8, 8); ar8 = {c: arf(S8[c], 8) for c in range(256)}
real = [c for c in range(256) if S8[c][32] and S8[c][64]]; turning = [c for c in real if S8[c][35]]
n0 = sum(1 for c in ar8 if ar8[c] == 0)
counts_ok = n0 == 136 and len(real) == 64 and len(turning) == 32
def split(cs): a0 = sum(1 for c in cs if ar8[c] == 0); return f"{a0} SO(32), {len(cs) - a0} USp(32)"
report(f"D1: the actual chart J8 (Origin Report 57; Blueprint 16's cube chart): of its 256 signed structures, {n0} have Arf 0 (coherent contacts give exactly SO(32)) and {256 - n0} have Arf 1 (exactly USp(32)); the declared charge (every axis odd, c = 255) has Arf {ar8[255]} -> {'SO(32)' if ar8[255] == 0 else 'USp(32)'}; the 64 structures with the square's actors odd: {split(real)}; the 32 where R's own turn is live: {split(turning)}",
       counts_ok)
J6 = charts_small['J6']; S6 = structures(J6, 6); ar6 = {c: arf(S6[c], 6) for c in range(64)}
n06 = sum(1 for c in ar6 if ar6[c] == 0)
c_decl6 = 63; c_other = next(c for c in range(64) if ar6[c] != ar6[c_decl6])
cbJ6 = {}
for c in (c_decl6, c_other):
    cb, dets, gates, npairs = classify(J6, 6, c, False, False, limit=40)
    cbS, _, _, _ = classify(J6, 6, c, False, True, limit=40)
    cbJ6[c] = (cb, cbS, dets)
report(f"D2: the actual chart J6: {n06} of 64 structures have Arf 0 (SO(16)), {64 - n06} Arf 1 (USp(16)); direct cross-check with 40 random contacts (255 adjoint dimensions): the all-odd structure (Arf {ar6[c_decl6]}) and structure {c_other} (Arf {ar6[c_other]}) both have commutant bound 2, and 1 with S",
       n06 == 36 and all(v[0] == 2 and v[1] == 1 and v[2] for v in cbJ6.values()), str({c: v[:2] for c, v in cbJ6.items()}))
print("PASS" if ok_all else "FAIL")
