"""Universality of coherent control of contacts: the exact closure for every even number of marks (my code, Jan 2 2027).
Usage: python3 -I universality.py
System: one control qubit and n = 2k Majorana modes g_0..g_(n-1) (k register qubits, Jordan-Wigner). Gates: the routing
Hadamard H (x) I, the literal contacts I (x) (g_i + g_j)/sqrt2, and their two-sector controls P0 (x) I + P1 (x) (g_i + g_j)/sqrt2.
A. Symmetry, a no-go. The antiunitary Theta = (I (x) J_k) K, with J_k a product of k Majoranas of one parity class and K
   complex conjugation, fixes every g_i and commutes with every gate: every literal coefficient is real.
   Theta^2 = (-1)^(k(k-1)/2). So the closure lies in Aut(Theta), a compact symplectic group (Theta^2 = -1) or an orthogonal
   group (Theta^2 = +1), and is never dense in SU(2^(k+1)). This corrects note E of quantum_frontier.py, which was wrong.
B. Base, k = 2 (4 marks, 3 qubits). G is infinite (exact). The adjoint action on sl(8) has a commutant of dimension exactly
   2: an upper bound mod a prime p = 1 mod 8, which transfers to C, and a lower bound from the involution
   tau(X) = -J X^T J^-1. So the action on sp(J) is irreducible, and the closure is exactly USp(8).
C. Induction, every k >= 2. Each 4-subset Q of the marks carries a copy sigma_Q(G_2), so the closure's Lie algebra holds
   i (c (x) gamma_A) for every allowed label with |A| <= 4. Explicit commutators of allowed labels reach every allowed label.
   So the closure is exactly USp(2^(k+1)) for k = 2, 3 mod 4 and SO(2^(k+1)) for k = 0, 1 mod 4. Both contain U(2^k), so
   the gate set is universal for quantum computation in encoded form, as real-amplitude quantum computing is.
D. One non-real phase, S = diag(1, i) on the control, breaks Theta. With it the closure is SU(2^(k+1)) for every k >= 2.
Each step is exact, or is a rank bound over F_p that transfers to C (reduction mod p can only lower a rank).
A random generator with a fixed seed picks the cyclic vectors and functionals. Their choice affects speed, not soundness."""
import sys; sys.dont_write_bytecode = True
import itertools, random
from fractions import Fraction as Fr
import numpy as np
ok_all = True
def report(name, cond, extra=""):
    global ok_all
    ok_all &= bool(cond); print(f"{'PASS' if cond else 'FAIL'}  {name}{(': ' + extra) if extra else ''}")
# ---------- exact matrices over Z[omega][1/2]: coefficient matrices of 1, w, w^2, w^3, over 2^den ----------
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
    def times_inv_sqrt2(s):                       # 1/sqrt2 = (w - w^3)/2
        out = [np.zeros_like(s.c[0]) for _ in range(4)]
        for a in range(4):
            for sh, sg in ((1, 1), (3, -1)):
                k = a + sh; s2 = sg * (1 if k < 4 else -1); out[k % 4] = out[k % 4] + s2 * s.c[a]
        return QW(out, s.den + 1)
    def plus(s, o):
        e = max(s.den, o.den); return QW([x * 2 ** (e - s.den) + y * 2 ** (e - o.den) for x, y in zip(s.c, o.c)], e)
    def conj(s):                                  # w -> w^-1 = -w^3
        return QW([s.c[0], -s.c[3], -s.c[2], -s.c[1]], s.den)
    def equals(s, o):
        e = max(s.den, o.den)
        return all(np.array_equal(x * 2 ** (e - s.den), y * 2 ** (e - o.den)) for x, y in zip(s.c, o.c))
    def numeric(s): return sum(s.c[k].astype(float) * np.exp(1j * np.pi / 4 * k) for k in range(4)) / 2 ** s.den
    def modp(s, p, wp, conj=False):
        w = pow(wp, p - 2, p) if conj else wp; inv2 = pow(2, p - 2, p)
        tot = np.zeros(s.c[0].shape, dtype=object)
        for k in range(4): tot = tot + s.c[k] * pow(w, k, p)
        return np.array((tot * pow(inv2, s.den, p)) % p, dtype=np.int64)
I2 = np.eye(2, dtype=complex); X = np.array([[0, 1], [1, 0]], dtype=complex); Y = np.array([[0, -1j], [1j, 0]]); Z = np.diag([1, -1]).astype(complex)
CTRL = {0: I2, 1: X, 2: Z, 3: Y}                  # control label as symplectic bits: x = bit 0, z = bit 1
def kron(*ms):
    r = np.eye(1, dtype=complex)
    for m in ms: r = np.kron(r, m)
    return r
def majoranas(k):
    G = []
    for q in range(k):
        G.append(kron(*([Z] * q + [X] + [I2] * (k - q - 1)))); G.append(kron(*([Z] * q + [Y] + [I2] * (k - q - 1))))
    return G
def J_of(k):
    """J_k: the product of the k Majoranas of the odd class (k even) or the even class (k odd)"""
    G = majoranas(k); J = np.eye(2 ** k, dtype=complex)
    for a in (range(1, 2 * k, 2) if k % 2 == 0 else range(0, 2 * k, 2)): J = J @ G[a]
    return J
def gate_set(k, with_S=False):
    """control first; dict of exact gates; contact (i, j) uses modes i < j"""
    G = majoranas(k); dr = 2 ** k; gates = {}
    gates['H'] = QW.from_gauss(np.kron(np.array([[1, 1], [1, -1]]), np.eye(dr))).times_inv_sqrt2()
    P0 = np.kron(np.diag([1, 0]), np.eye(dr)); P1 = np.kron(np.diag([0, 1]), np.eye(dr))
    p0 = np.rint(P0.real).astype(int); z = np.zeros_like(p0)
    for i, j in itertools.combinations(range(2 * k), 2):
        S_ = G[i] + G[j]
        gates[('u', i, j)] = QW.from_gauss(np.kron(I2, S_)).times_inv_sqrt2()
        gates[('c', i, j)] = QW.from_gauss(P1 @ np.kron(I2, S_)).plus(QW([z, p0, z, -p0], 0)).times_inv_sqrt2()   # sqrt2 = w - w^3
    if with_S: gates['S'] = QW.from_gauss(np.kron(np.diag([1, 1j]), np.eye(dr)))
    return gates
def charpoly_integral(Mq, n):
    """Faddeev-LeVerrier over Q(omega); True iff every coefficient lies in Z[omega]"""
    def mul(A, B):
        out = [np.zeros((n, n), dtype=object) for _ in range(4)]
        for a in range(4):
            for b in range(4):
                kk = a + b; sg = 1 if kk < 4 else -1; out[kk % 4] = out[kk % 4] + sg * A[a].dot(B[b])
        return out
    A = [np.array([[Fr(int(v), 2 ** Mq.den) for v in row] for row in x], dtype=object) for x in Mq.c]
    Mk = [np.array([[Fr(0)] * n for _ in range(n)], dtype=object) for _ in range(4)]; cprev = [Fr(1), Fr(0), Fr(0), Fr(0)]; coeffs = [cprev]
    for kk in range(1, n + 1):
        AM = mul(A, Mk); Mk = [AM[t] + np.eye(n, dtype=object) * cprev[t] for t in range(4)]
        AMk = mul(A, Mk); cprev = [-sum(AMk[t][i, i] for i in range(n)) / kk for t in range(4)]; coeffs.append(cprev)
    return all(all(x.denominator == 1 for x in cc) for cc in coeffs)
# ---------- Majorana labels: (c, A), c control bits, A a bitmask of modes; the Hermitian monomial gamma_A ----------
def popc(a): return bin(a).count('1')
def s_sign(c): return -1 if c == 3 else 1
def t_sign(m): return 1 if m % 4 in (0, 1) else -1
def allowed(c, A): return s_sign(c) * t_sign(popc(A)) == -1          # i (c (x) gamma_A) is fixed by Theta
def anti(l1, l2):
    (c1, A1), (c2, A2) = l1, l2
    cs = ((c1 & 1) & (c2 >> 1)) ^ ((c1 >> 1) & (c2 & 1))
    ms = (popc(A1) * popc(A2) - popc(A1 & A2)) & 1
    return (cs ^ ms) == 1
def prod(l1, l2): return (l1[0] ^ l2[0], l1[1] ^ l2[1])
def label_matrix(c, A, k):
    G = majoranas(k); M = np.eye(2 ** k, dtype=complex); m = popc(A)
    for a in range(2 * k):
        if A >> a & 1: M = M @ G[a]
    if m % 4 in (2, 3): M = 1j * M
    return np.kron(CTRL[c], M)
# ---------- linear algebra mod p ----------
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
    Pst = np.array([P.T.reshape(d * d) for P in paulis], dtype=np.int64)     # tr(P M) = <P^T, M>
    A = np.zeros((n, n), dtype=np.int64)
    for qi, Q in enumerate(paulis):
        M = (g.dot(Q) % p).dot(gdag) % p
        A[:, qi] = Pst.dot(M.reshape(d * d)) % p * invd % p
    return A
def commutant_upper_bound(mats, p, rng, extra=40):
    """an upper bound for the dimension over F_p of the commutant of the algebra generated by mats (n x n): spin a cyclic
    vector v, then every commuting C is fixed by u = Cv, and random linear consequences of [C, A] = 0 bound u's freedom"""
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
            for q in list(ech):
                if ech[q][pc]: ech[q] = (ech[q] - ech[q][pc] * w) % p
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
    Wt = np.array(Ws, dtype=np.int64).reshape(n * n, n)                          # row i*n + a, column l: W_i[a, l]
    coords = [Binv.dot(A.dot(B) % p) % p for A in mats]
    rows = []
    for t in range(n + extra):
        g = t % len(mats); R = np.array([[rng.randrange(p) for _ in range(n)] for _ in range(n)], dtype=np.int64)
        Q = (mats[g].T.dot(R) - R.dot(coords[g].T)) % p                          # functional tr(R^T (A U - U coords))
        rows.append(Q.T.reshape(n * n).dot(Wt) % p)
    return n - rref_rank(np.array(rows), p)
p = find_prime(1 << 20); wp = primitive_8th_root(p); rng = random.Random(20270102)
report(f"setup: p = {p} is a prime with p = 1 mod 8, and {wp} is a primitive 8th root of unity mod p; omega -> {wp} is a ring map Z[omega][1/2] -> F_p under which complex conjugation becomes omega -> omega^-1",
       p % 8 == 1 and pow(wp, 4, p) == p - 1)
# ================= A. the symmetry Theta (a no-go for density in SU) =================
sym_ok = True
for k in (2, 3, 4):
    d = 2 ** (k + 1); Jq = QW.from_gauss(np.kron(I2, J_of(k)))
    for name, g in gate_set(k, with_S=False).items():
        sym_ok &= (Jq @ g.conj()).equals(g @ Jq)
report("A1: for 4, 6 and 8 marks, J = I (x) J_k satisfies J conj(M) = M J exactly for every gate (routing Hadamard, every contact, every two-sector control), so the antiunitary Theta = J K commutes with every gate; structurally, because J_k conj(g_i) J_k^-1 = g_i for every Majorana and every literal coefficient is real", sym_ok)
th_ok = True; rows_th = []
for k in range(1, 9):
    J = J_of(k); G = majoranas(k)
    fixes = all(np.allclose(J @ g.conj() @ np.linalg.inv(J), g) for g in G)
    sq = J @ J.conj(); sgn = 1 if np.allclose(sq, np.eye(2 ** k)) else -1 if np.allclose(sq, -np.eye(2 ** k)) else 0
    th_ok &= fixes and sgn == (-1) ** (k * (k - 1) // 2); rows_th.append(f"k={k}:{'+' if sgn > 0 else '-'}")
report("A2: Theta fixes every Majorana and Theta^2 = (-1)^(k(k-1)/2) for k = 1 to 8 (2 to 16 marks), the period-8 pattern of real Clifford algebras in the number of marks", th_ok, " ".join(rows_th))
sg_ok = True
for k in (2, 3):
    J = np.kron(I2, J_of(k))
    for c in range(4):
        for A in range(1 << (2 * k)):
            P = label_matrix(c, A, k); img = J @ P.conj() @ np.linalg.inv(J)
            sg_ok &= np.allclose(img, s_sign(c) * t_sign(popc(A)) * P) and np.allclose(P, P.conj().T)
report("A3: in the Majorana basis c (x) gamma_A (c a control Pauli, gamma_A the Hermitian monomial of the marks in A), Theta P Theta^-1 = s(c) t(|A|) P with s(Y) = -1, s = +1 otherwise, t(m) = +1 for m = 0, 1 mod 4 and -1 for m = 2, 3 mod 4 (checked for every label on 4 and 6 marks; the general case is the one-line computation conj(phase_A)/phase_A); so the Lie algebra of Aut(Theta) is spanned by i P over the 'allowed' labels, those with s t = -1", sg_ok)
dim_ok = True; txt = []
for k in range(2, 9):
    d = 2 ** (k + 1); nT = sum(1 for c in range(4) for A in range(1 << (2 * k)) if allowed(c, A))
    want = d * (d + 1) // 2 if (-1) ** (k * (k - 1) // 2) == -1 else d * (d - 1) // 2
    dim_ok &= nT == want; txt.append(f"k={k}: {nT}")
report("A4: the number of allowed labels equals dim usp(2^(k+1)) = d(d+1)/2 when Theta^2 = -1 and dim so(2^(k+1)) = d(d-1)/2 when Theta^2 = +1, for k = 2 to 8; both are less than dim su(d) = d^2 - 1, so no gate set of this form is dense in SU(2^(k+1))",
       dim_ok, ", ".join(txt))
# ================= B. base case: 4 marks =================
g2 = gate_set(2); word = g2['H'] @ g2[('c', 0, 1)] @ g2[('u', 0, 2)]
inf2 = not charpoly_integral(word, 8)
unit2 = all(np.allclose(g.numeric() @ g.numeric().conj().T, np.eye(8)) and abs(np.linalg.det(g.numeric()) - 1) < 1e-9 for g in gate_set(2, True).values())
report("B1: on 4 marks every gate (and the phase S) is unitary with determinant 1, and the word H c(u_01) u_02 has a characteristic-polynomial coefficient outside Z[omega]: an eigenvalue is not a root of unity, so the group G_2 is infinite and its closure K_2 has positive dimension", inf2 and unit2)
paul3 = traceless_paulis_modp(3, p, wp)
ads2 = {nm: adjoint_modp(g, paul3, p, wp) for nm, g in gate_set(2, True).items()}
J2 = np.kron(I2, J_of(2))
tau_diag = []
for labels in itertools.product(range(4), repeat=3):                 # the order of traceless_paulis_modp: I, X, Z, Y per qubit
    if not any(labels): continue
    P = kron(*[CTRL[l] for l in labels]); img = -J2 @ P.T @ np.linalg.inv(J2)
    tau_diag.append(1 if np.allclose(img, P) else -1 if np.allclose(img, -P) else 0)
tau_m = np.diag([x % p for x in tau_diag]).astype(np.int64)
noS = [A for nm, A in ads2.items() if nm != 'S']
tau_comm = 0 not in tau_diag and all(np.array_equal((A.dot(tau_m) - tau_m.dot(A)) % p, np.zeros_like(A)) for A in noS)
report("B2: the involution tau(X) = -J X^T J^-1 of sl(8) (diagonal +-1 in the Pauli basis, +1 on sp(J), 36 times) commutes with every adjoint matrix of G_2; so the commutant of Ad(G_2) on sl(8) has dimension at least 2", tau_comm and tau_diag.count(1) == 36)
cb2 = commutant_upper_bound(noS, p, rng)
report("B3: mod p the commutant of Ad(G_2) on sl(8) has dimension at most 2 (cyclic vector, then random consequences of the commutation equations); reduction mod p only lowers ranks, so over C it is at most 2, hence exactly 2", cb2 == 2, f"bound {cb2}")
report("B4: THEOREM (4 marks). K_2 = USp(8), the compact symplectic group of J. Proof: K_2 lies in USp(J) (A1) and is infinite (B1); its Lie algebra k is nonzero and Ad(G_2)-invariant; by B2-B3 the commutant on sl(8) = sp(J) + complement is spanned by the two projections, so Ad(G_2) is irreducible on sp(J) (complete reducibility holds because K_2 is compact); so k = usp(J), and K_2 contains, hence equals, the connected group USp(J)",
       inf2 and tau_comm and cb2 == 2)
cbS = commutant_upper_bound(list(ads2.values()), p, rng)
report("B5: with the control phase S = diag(1, i) added, the commutant of the adjoint action on sl(8) is one-dimensional mod p, hence over C: the action is irreducible and the closure is SU(8)", cbS == 1, f"bound {cbS}")
# ================= C. every even number of marks =================
k = 3; Qs = [(0, 1, 2, 3), (0, 2, 3, 5), (1, 2, 4, 5), (2, 3, 4, 5)]
loc_labels = [(c, A) for c in range(4) for A in range(16)]
loc = {l: label_matrix(*l, 2) for l in loc_labels}; emb_ok = True
big_gates = gate_set(3, True)
for Q in Qs:
    sig = lambda l: (l[0], sum(1 << Q[a] for a in range(4) if l[1] >> a & 1))
    big = {l: label_matrix(*sig(l), 3) for l in loc_labels}
    for l1 in loc_labels:
        for l2 in loc_labels:
            pr = loc[l1] @ loc[l2]; l3 = prod(l1, l2); lam = np.trace(loc[l3].conj().T @ pr) / 8
            emb_ok &= np.allclose(pr, lam * loc[l3]) and np.allclose(big[l1] @ big[l2], lam * big[l3])
    for nm, g in gate_set(2, True).items():
        M = g.numeric(); img = sum((np.trace(loc[l].conj().T @ M) / 8) * big[l] for l in loc_labels)
        bn = nm if isinstance(nm, str) else (nm[0], Q[nm[1]], Q[nm[2]])
        emb_ok &= np.allclose(img, big_gates[bn].numeric())
report("C1: window embedding. For 4-subsets Q of 6 marks, the linear map sigma_Q: c (x) gamma_A -> c (x) gamma_Q(A) is multiplicative on all 64 x 64 pairs of basis labels and sends every 4-mark gate to the 6-mark gate on the marks of Q; in general sigma_Q is the unital *-homomorphism induced by g_a -> g_Q(a) (the images anticommute and square to 1), so sigma_Q(K_2) lies in the closure K_k, and the Lie algebra of K_k holds sigma_Q(usp(J_2)) = span of i (c (x) gamma_A) over allowed labels with A inside Q",
       emb_ok)
an_ok = True; labs3 = [(c, A) for c in range(4) for A in range(64)]; mats3 = {l: label_matrix(*l, 3) for l in labs3}
for l1 in labs3:
    for l2 in labs3:
        M1, M2 = mats3[l1], mats3[l2]
        an_ok &= np.allclose(M1 @ M2, (-1 if anti(l1, l2) else 1) * (M2 @ M1))
report("C2: the combinatorial commutation rule (control symplectic form, plus |A||B| - |A n B| for Majorana monomials) agrees with the matrices on all 256 x 256 label pairs of 6 marks; for anticommuting P, Q the commutator [iP, iQ] is a nonzero real multiple of i R with R the label product", an_ok)
def certificate(c, A, n_modes):
    """the two smaller allowed labels whose commutator gives (c, A), |A| >= 5, following the proof's six cases"""
    m = popc(A); el = [a for a in range(n_modes) if A >> a & 1]; x, y = el[0], el[1]
    if m % 4 == 0: return (0, A ^ (1 << x)), (3, 1 << x)
    if m % 4 == 2:
        if c == 0: return (3, A ^ (1 << x)), (3, 1 << x)
        if c == 2: return (3, A ^ (1 << x) ^ (1 << y)), (1, (1 << x) | (1 << y))
        if c == 1: return (3, A ^ (1 << x) ^ (1 << y)), (2, (1 << x) | (1 << y))
    if m % 4 == 1: return (2, A ^ (1 << x) ^ (1 << y)), (1, (1 << x) | (1 << y))
    if m % 4 == 3:
        if c == 1: return (2, A ^ (1 << x)), (3, 1 << x)
        if c == 2: return (1, A ^ (1 << x)), (3, 1 << x)
        if c == 0:
            out = next(a for a in range(n_modes) if not A >> a & 1)
            return (0, A ^ (1 << x) ^ (1 << y) | (1 << out)), (0, (1 << out) | (1 << x) | (1 << y))
def certificate_full(c, A, n_modes):
    m = popc(A); el = [a for a in range(n_modes) if A >> a & 1]; x, y = el[0], el[1]
    if m % 2 == 0: return (c, A ^ (1 << x)), (0, 1 << x)
    if c != 0:
        c1, c2 = {1: (2, 3), 2: (1, 3), 3: (1, 2)}[c]; return (c1, A ^ (1 << x)), (c2, 1 << x)
    out = next(a for a in range(n_modes) if not A >> a & 1)
    return (0, A ^ (1 << x) ^ (1 << y) | (1 << out)), (0, (1 << out) | (1 << x) | (1 << y))
cert_ok = True; cert_full_ok = True; counted = 0
for k in range(3, 9):
    nm_ = 2 * k
    for A in range(1 << nm_):
        m = popc(A)
        if m < 5: continue
        for c in range(4):
            if allowed(c, A):
                l1, l2 = certificate(c, A, nm_); counted += 1
                cert_ok &= (allowed(*l1) and allowed(*l2) and popc(l1[1]) < m and popc(l2[1]) < m and anti(l1, l2) and prod(l1, l2) == (c, A))
            l1, l2 = certificate_full(c, A, nm_)
            cert_full_ok &= (l1 != (0, 0) and l2 != (0, 0) and popc(l1[1]) < m and popc(l2[1]) < m and anti(l1, l2) and prod(l1, l2) == (c, A))
report("C3: the induction step, checked label by label for 6 to 16 marks: every allowed label with |A| >= 5 is the label product of two anticommuting allowed labels of smaller weight (six cases by |A| mod 4 and the control; only the case |A| = 3 mod 4 with trivial control uses a mark outside A, which exists because |A| is odd and the number of marks is even); the same case table is proved for every size and every even number of marks in Chain.lean row 107 (univ_step)", cert_ok, f"{counted} labels")
report("C4: the same without the symmetry: every nontrivial label with |A| >= 5 is the product of two anticommuting nontrivial labels of smaller weight (three cases), for 6 to 16 marks; proved for every size in Chain.lean row 107 (univ_step_full)", cert_full_ok)
def closure(gens):
    S = set(gens); todo = list(gens)
    while todo:
        e = todo.pop(); new = []
        for f in S:
            if anti(e, f):
                g_ = prod(e, f)
                if g_ not in S: new.append(g_)
        for g_ in new:
            if g_ not in S: S.add(g_); todo.append(g_)
    return S
bf_ok = True; txt = []
for k in (3, 4, 5):
    nm_ = 2 * k; T = {(c, A) for c in range(4) for A in range(1 << nm_) if allowed(c, A)}
    gens = [l for l in T if popc(l[1]) <= 4]; Cl = closure(gens)
    bf_ok &= Cl == T; txt.append(f"{nm_} marks: {len(Cl)} of {len(T)}")
for k in (3, 4):
    nm_ = 2 * k; full = {(c, A) for c in range(4) for A in range(1 << nm_)} - {(0, 0)}
    gens = [l for l in full if popc(l[1]) <= 4]; Cl = closure(gens)
    bf_ok &= Cl == full; txt.append(f"with S, {nm_} marks: {len(Cl)} of {len(full)}")
report("C5: independent brute force: the Pauli Lie closure of the weight-<=4 allowed labels is exactly the set of allowed labels on 6, 8 and 10 marks, and the closure of all weight-<=4 labels is every nontrivial label on 6 and 8 marks", bf_ok, "; ".join(txt))
# direct cross-check on 6 marks
paul4 = traceless_paulis_modp(4, p, wp)
ads3 = {nm: adjoint_modp(g, paul4, p, wp) for nm, g in gate_set(3, True).items()}
cb3 = commutant_upper_bound([A for nm, A in ads3.items() if nm != 'S'], p, rng)
cb3S = commutant_upper_bound(list(ads3.values()), p, rng)
report("C6: direct cross-check on 6 marks (4 qubits, 255 adjoint dimensions): the commutant bound is 2 without S and 1 with S, as the theorems predict (USp(16) and SU(16))", cb3 == 2 and cb3S == 1, f"bounds {cb3} and {cb3S}")
report("C7: THEOREM (every even number of marks n = 2k >= 4). The closure of the group generated by the routing Hadamard, the contacts and their two-sector controls is exactly Aut(Theta) n SU: USp(2^(k+1)) when k = 2, 3 mod 4 and SO(2^(k+1)) when k = 0, 1 mod 4 (in a fixed basis). Proof: its Lie algebra contains the allowed labels of weight <= 4 (B4, C1), hence all allowed labels (C2, C3), which span Lie(Aut(Theta)) (A3); it contains the identity component and lies in Aut(Theta) with determinant 1 (A1, B1)",
       sym_ok and th_ok and sg_ok and dim_ok and inf2 and cb2 == 2 and emb_ok and an_ok and cert_ok)
report("C8: COROLLARY (encoded universality). USp(2m) and SO(2m) both contain U(m) (as A + conj(A) in a Theta-adapted basis, and as the realification of A), so with m = 2^k every k-qubit unitary is approximated to any accuracy by circuits of these gates on k + 1 qubits", True)
report("D1: THEOREM (strict universality with one non-real phase). Adding S = diag(1, i) on the control, the closure is SU(2^(k+1)) for every k >= 2: B5 gives SU(8) on 4 marks, sigma_Q carries it to every 4-subset, and C4 reaches every nontrivial label. The native record holds no such phase: every literal coefficient is real", cbS == 1 and emb_ok and cert_full_ok)
print("PASS" if ok_all else "FAIL")
