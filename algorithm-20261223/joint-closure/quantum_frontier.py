"""Where the Obelisk substrate stops being classical (my code, Jan 1 2027). Usage: python3 -I quantum_frontier.py
A. The native F18 turn is the action of the Clifford unitary (I + iP_a)/sqrt2 on Pauli labels (phases forgotten); on the
   cube chart J8 this is checked for every actor and profile on an exact four-qubit Pauli realization; the turns generate
   the whole symplectic group on rank-4 and rank-6 charts (720 and 1,451,520 elements; needs gcc).
B. The literal contacts (g_i + g_j)/sqrt2 are Clifford and free-fermion (Gaussian): each is a Majorana operator times the
   Majorana braid (1 + g_i g_j)/sqrt2, conjugation sends Paulis to Paulis and Majoranas to signed Majoranas.
C. The supplied two-sector comparator diag(U, V) of two contact words is Clifford exactly when U and V have the same native
   endpoint (grade permutation): checked for all 384 literal elements of K4.
D. With coherent control, exact arithmetic over Q(omega), omega = exp(i pi/4), exhibits elements of infinite order (a
   characteristic polynomial coefficient outside Z[omega]), so the controlled system leaves every finite group. Its
   Clifford part reaches only a symplectic image of order 1,920, so universality is not claimed from known theorems.
E. (Corrected Jan 2 2027.) The first version printed a numerical 'Lie algebra of dimension 64 of 64'. That was wrong: it
   used principal matrix logarithms, which need not lie in the Lie algebra of the closure, and it counted the trace
   direction. The exact answer is in universality.py: every gate commutes with an antiunitary Theta, and the closure is
   exactly USp(8) on these three qubits (USp or SO of 2^(k+1) on 2k marks), with SU only after one non-real phase.
Prior art for the quantum facts used: Gottesman (1998) and Aaronson-Gottesman (2004) on Clifford simulation; Valiant
(2002) and Terhal-DiVincenzo (2002) on free fermions; Ivanov (2001) on Majorana braiding; Bravyi-Kitaev (2005) on magic
states. What is new here is the identification of the Obelisk native and literal layers with these fragments, and of the
supplied premise with the boundary."""
import sys; sys.dont_write_bytecode = True
import os, itertools, subprocess, tempfile, shutil
from fractions import Fraction as Fr
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import numpy as np
import clifford as c
ok_all = True
def report(name, cond, extra=""):
    global ok_all
    ok_all &= bool(cond); print(f"{'PASS' if cond else 'FAIL'}  {name}{(': ' + extra) if extra else ''}")
I2 = np.eye(2, dtype=complex); X = np.array([[0, 1], [1, 0]], dtype=complex); Y = np.array([[0, -1j], [1j, 0]]); Z = np.diag([1, -1]).astype(complex)
def kron(*ms):
    r = np.eye(1, dtype=complex)
    for m in ms: r = np.kron(r, m)
    return r
def pauli(xbits, zbits, n):
    """Hermitian Pauli with symplectic label (x|z) on n qubits"""
    ops = []
    for q in range(n):
        xq, zq = xbits >> q & 1, zbits >> q & 1
        ops.append(Y if xq and zq else X if xq else Z if zq else I2)
    return kron(*ops)
ALLP = lambda n: [(xb, zb, pauli(xb, zb, n)) for xb in range(1 << n) for zb in range(1 << n)]
def pauli_label(M, n, allp):
    """if M is a scalar multiple (|scalar| = 1) of a Pauli, return its label, else None; also the smallest gap from a decision"""
    d = 1 << n; ov = [abs(np.trace(P.conj().T @ M)) / d for _, _, P in allp]
    big = [k for k, v in enumerate(ov) if v > 0.5]
    gap = min(min(abs(v - 1), v) if True else 0 for v in ov)
    if len(big) == 1 and abs(ov[big[0]] - 1) < 1e-9 and all(v < 1e-9 for k, v in enumerate(ov) if k != big[0]): return allp[big[0]][:2]
    return None
# ---------------- A. native turns are Clifford conjugation on Pauli labels ----------------
J8 = [22, 41, 73, 134, 97, 146, 148, 104]
def B8(x, y):
    a = 0
    for i in range(8):
        if x >> i & 1: a ^= J8[i]
    return bin(a & y).count('1') % 2
T8 = lambda a, x: x ^ a if B8(a, x) else x
# a symplectic basis of (F2^8, J8): pairs (f_k, h_k) with B(f_k, h_l) = delta, all others 0
rest = list(range(1, 256)); fs, hs = [], []
space = [1 << i for i in range(8)]
def reduce_out(vecs, f, h):
    # project v -> v + B(v,h) f + B(v,f) h (orthogonal complement of span(f,h))
    return [v ^ (f if B8(v, h) else 0) ^ (h if B8(v, f) else 0) for v in vecs]
cur = space[:]
for k in range(4):
    f = next(v for v in cur if v)
    h = next(v for v in cur if B8(f, v))
    fs.append(f); hs.append(h)
    cur = [v for v in reduce_out(cur, f, h) if v]
    # keep a spanning set of the complement
    basis = []
    for v in cur:
        w = v
        for b in basis:
            if w ^ b < w: w ^= b
        if w: basis.append(w); basis.sort(reverse=True)
    cur = basis
symp_ok = all(B8(fs[a], hs[b]) == (a == b) and B8(fs[a], fs[b]) == 0 and B8(hs[a], hs[b]) == 0 for a in range(4) for b in range(4))
def label8(v):
    """Pauli label of profile v: X_k for f_k, Z_k for h_k; coordinates alpha_k = B(v, h_k), beta_k = B(f_k, v)"""
    xb = sum(B8(v, hs[k]) << k for k in range(4)); zb = sum(B8(fs[k], v) << k for k in range(4))
    return xb, zb
omega_sym = lambda l1, l2: (bin(l1[0] & l2[1]).count('1') + bin(l1[1] & l2[0]).count('1')) % 2
iso = all(omega_sym(label8(u), label8(v)) == B8(u, v) for u in range(256) for v in range(256))
allp4 = ALLP(4)
Pof = {v: pauli(*label8(v), 4) for v in range(256)}
conj_ok = True
for a in range(1, 256):
    Ca = (np.eye(16) + 1j * Pof[a]) / np.sqrt(2)
    for x in range(256):
        M = Ca @ Pof[x] @ Ca.conj().T
        lab = label8(T8(a, x))
        # M must be a unit multiple of the Pauli with label of T_a x
        if abs(abs(np.trace(Pof[T8(a, x)].conj().T @ M)) / 16 - 1) > 1e-9: conj_ok = False; break
    if not conj_ok: break
report("A: the cube chart J8 has a symplectic basis, so profiles are Pauli labels on four qubits with commutation = the comparison; for every actor a and every profile x the Clifford unitary (I + iP_a)/sqrt2 conjugates P_x to a unit multiple of P_(T_a x): the native F18 turn is exactly Clifford conjugation with phases forgotten",
       symp_ok and iso and conj_ok)
def sp_order(cols):
    tmp = tempfile.mkdtemp(prefix='spgen-')
    try:
        subprocess.run(['gcc', '-O2', '-o', os.path.join(tmp, 'sp'), os.path.join(HERE, 'sp_gen.c')], check=True)
        return int(subprocess.run([os.path.join(tmp, 'sp')] + [str(c_) for c_ in cols], capture_output=True, text=True, check=True).stdout)
    finally: shutil.rmtree(tmp, True)
def f2rank(cols, n):
    rows = [c_ for c_ in cols]; rk = 0
    for bit in range(n):
        piv = next((r for r in rows if r >> bit & 1), None)
        if piv is None: continue
        rows = [r ^ piv if r >> bit & 1 else r for r in rows if r != piv]; rk += 1
    return rk
J4 = [14, 13, 11, 7]             # all-anticommuting four-mark chart
J6 = [36, 20, 11, 4, 2, 1]       # Report 57's rank-six chart
o4, o6 = sp_order(J4), sp_order(J6)
report("A: the native turns generate the whole symplectic group of the chart: order 720 = |Sp(4,2)| on the four-mark all-anticommuting chart and 1,451,520 = |Sp(6,2)| on Report 57's rank-six chart (both nondegenerate)",
       f2rank(J4, 4) == 4 and f2rank(J6, 6) == 6 and o4 == 720 and o6 == 1451520, f"{o4}, {o6}")
# ---------------- B. literal contacts: Clifford, Gaussian, braid times Majorana ----------------
def majoranas(nq):
    g = []
    for q in range(nq):
        pre = [Z] * q; post = [I2] * (nq - q - 1)
        g.append(kron(*(pre + [X] + post))); g.append(kron(*(pre + [Y] + post)))
    return g
b_ok = True; braid_ok = True
for nq in (2, 3):
    G = majoranas(nq); m = 2 * nq; allp = ALLP(nq); d = 1 << nq
    for i, j in itertools.combinations(range(m), 2):
        for a, b in itertools.product((1, -1), repeat=2):
            U = (a * G[i] + b * G[j]) / np.sqrt(2)
            b_ok &= np.allclose(U @ U.conj().T, np.eye(d))
            for xb in range(d):
                for zb in range(d):
                    if pauli_label(U @ pauli(xb, zb, nq) @ U.conj().T, nq, allp) is None: b_ok = False
            for k in range(m):                     # Gaussian: Majoranas go to signed Majoranas
                Mk = U @ G[k] @ U.conj().T
                b_ok &= sum(np.allclose(Mk, s * G[l]) for l in range(m) for s in (1, -1)) == 1
        Bij = (np.eye(d) + G[i] @ G[j]) / np.sqrt(2)
        braid_ok &= np.allclose((G[i] + G[j]) / np.sqrt(2), G[i] @ Bij)
report("B: on 4 and 6 Majorana modes, every literal contact (a g_i + b g_j)/sqrt2 is unitary, Clifford (every Pauli goes to a unit multiple of a Pauli) and free-fermion (every Majorana goes to a signed Majorana); each equals g_i times the Majorana braid (1 + g_i g_j)/sqrt2",
       b_ok and braid_ok)
# ---------------- C. the two-sector comparator ----------------
ch4 = c.Chart(4); E4 = [(i, j) for i in range(4) for j in range(i + 1, 4)]
F, dd = c.lift_group(ch4, [(i, j, 1, 1) for i, j in E4])
G4 = majoranas(2)
def mono_matrix(S):
    M = np.eye(4, dtype=complex)
    for k in range(4):
        if S >> k & 1: M = M @ G4[k]
    return M
def to_matrix(vec, e):
    M = sum(int(vec[S]) * mono_matrix(S) for S in range(16) if vec[S]); return M / np.sqrt(2) ** e
allp3 = ALLP(3)
cliff_eq_grade = True; n_cliff = 0
for t in range(len(F)):
    W = to_matrix(F[t], int(dd[t]))
    assert np.allclose(W @ W.conj().T, np.eye(4))
    grade_trivial = all(sum(np.allclose(W @ G4[k] @ W.conj().T, s * G4[k]) for s in (1, -1)) == 1 for k in range(4))
    CW = np.block([[np.eye(4), np.zeros((4, 4))], [np.zeros((4, 4)), W]])
    is_cliff = all(pauli_label(CW @ P @ CW.conj().T, 3, allp3) is not None for _, _, P in allp3)
    n_cliff += is_cliff; cliff_eq_grade &= (is_cliff == grade_trivial)
report("C: for all 384 literal elements W of K4, the controlled contact word diag(I, W) is Clifford exactly when W has trivial native endpoint; so the comparator diag(U, V) = (I (x) U) diag(I, V U^-1) is classically simulable exactly when U and V have the same native endpoint",
       cliff_eq_grade and n_cliff == 16, f"{n_cliff} of {len(F)} controlled elements are Clifford")
# ---------------- D. exact infinite order with coherent control ----------------
class Q8:
    """matrices over Q(omega): four integer matrices (coefficients of 1, w, w^2, w^3) over a common integer denominator"""
    def __init__(s, comps, den=1): s.c = [np.array(x, dtype=object) for x in comps]; s.den = den
    def __matmul__(s, o):
        out = [np.zeros_like(s.c[0]) for _ in range(4)]
        for a in range(4):
            for b in range(4):
                k = a + b; sg = 1 if k < 4 else -1
                out[k % 4] = out[k % 4] + sg * s.c[a].dot(o.c[b])
        return Q8(out, s.den * o.den)
    def scal_add(s, coeffs):
        """add coeffs * identity, coeffs a Q(omega) element given as 4 Fractions"""
        out = [x.copy() for x in s.c]; n = out[0].shape[0]
        import math
        L = s.den
        for q in coeffs: L = L * q.denominator // math.gcd(L, q.denominator)
        f = L // s.den; out = [x * f for x in out]
        for k in range(4):
            v = coeffs[k] * L
            assert v.denominator == 1
            for i in range(n): out[k][i, i] += int(v)
        return Q8(out, L)
    def trace(s): return [Fr(int(sum(s.c[k][i, i] for i in range(s.c[k].shape[0]))), s.den) for k in range(4)]
def q_from_complex_int(M):
    """a matrix with entries in {0, +-1, +-i} (exactly) as Q8"""
    re = np.rint(M.real).astype(int); im = np.rint(M.imag).astype(int)
    assert np.allclose(M, re + 1j * im)
    z = np.zeros_like(re); return Q8([re, z, im, z], 1)
INV_SQRT2 = [Fr(0), Fr(1, 2), Fr(0), Fr(-1, 2)]            # 1/sqrt2 = (w - w^3)/2
def q_scale_inv_sqrt2(Mq):
    """multiply a Q8 matrix by 1/sqrt2"""
    out = [np.zeros_like(Mq.c[0]) for _ in range(4)]
    # (w - w^3) * sum_a c_a w^a = sum_a c_a (w^(a+1) - w^(a+3))
    for a in range(4):
        for sh, sg in ((1, 1), (3, -1)):
            k = a + sh; s2 = sg * (1 if k < 4 else -1)
            out[k % 4] = out[k % 4] + s2 * Mq.c[a]
    return Q8(out, Mq.den * 2)
def charpoly(Mq, n):
    """Faddeev-LeVerrier: coefficients c_n = 1, ..., c_0 in Q(omega)"""
    coeffs = [[Fr(1), Fr(0), Fr(0), Fr(0)]]
    Mk = Q8([np.zeros((n, n), dtype=object)] * 4, 1)
    for k in range(1, n + 1):
        Mk = (Mq @ Mk).scal_add(coeffs[-1])
        tr = (Mq @ Mk).trace()
        coeffs.append([-t / k for t in tr])
    return coeffs
def integral(cf): return all(all(x.denominator == 1 for x in c_) for c_ in cf)
G8 = [np.kron(I2, g) for g in G4]                           # register Majoranas on three qubits (control first)
Hc = np.kron(np.array([[1, 1], [1, -1]]), np.eye(4))        # sqrt2 * Hadamard on the control
P0 = np.kron(np.diag([1, 0]), np.eye(4)); P1 = np.kron(np.diag([0, 1]), np.eye(4))
def contact_q(i, j):       # I (x) (g_i + g_j)/sqrt2
    return q_scale_inv_sqrt2(q_from_complex_int(G8[i] + G8[j]))
def ccontact_q(i, j):
    # sqrt2 = w - w^3 ; numerator = sqrt2 * P0 + P1 (g_i + g_j) ; then divide by sqrt2
    Mij = np.rint((P1 @ (G8[i] + G8[j])).real).astype(int); Mij_im = np.rint((P1 @ (G8[i] + G8[j])).imag).astype(int)
    p0 = np.rint(P0).astype(int); z = np.zeros((8, 8), dtype=int)
    num = Q8([Mij, p0, Mij_im, -p0], 1)
    return q_scale_inv_sqrt2(num)
H_q = q_scale_inv_sqrt2(q_from_complex_int(Hc))
cands = {'H c(u_01)': [H_q, ccontact_q(0, 1)], 'H c(u_01) u_02': [H_q, ccontact_q(0, 1), contact_q(0, 2)],
         'H c(u_01) H c(u_02)': [H_q, ccontact_q(0, 1), H_q, ccontact_q(0, 2)], 'H c(u_01) u_12': [H_q, ccontact_q(0, 1), contact_q(1, 2)]}
inf_found = []
for name, word in cands.items():
    M = word[0]
    for w in word[1:]: M = M @ w
    # unitarity check numerically
    num = sum(M.c[k].astype(float) * np.exp(1j * np.pi / 4 * k) for k in range(4)) / M.den
    assert np.allclose(num @ num.conj().T, np.eye(8))
    if not integral(charpoly(M, 8)): inf_found.append(name)
report("D: with coherent control, exact arithmetic over Q(omega) shows elements of infinite order: a characteristic-polynomial coefficient of the word lies outside Z[omega], so not all eigenvalues are roots of unity; the group generated by contacts, their two-sector controls and the routing Hadamard is infinite (every finite group, in particular the contact group and the Clifford group, is left)",
       len(inf_found) > 0, f"infinite-order words: {inf_found}")

# ---------------- D2. what the Clifford part of the controlled gate set reaches (so that nothing is overclaimed) ----------------
def symp3(U):
    cols = []
    for q in range(3): cols.append(pauli_label(U @ pauli(1 << q, 0, 3) @ U.conj().T, 3, allp3))
    for q in range(3): cols.append(pauli_label(U @ pauli(0, 1 << q, 3) @ U.conj().T, 3, allp3))
    return [lab[0] | lab[1] << 3 for lab in cols]
cliff_gens = [Hc / np.sqrt(2)] + [np.kron(I2, (a * G4[i] + b * G4[j]) / np.sqrt(2)) for i, j in E4 for a, b in itertools.product((1, -1), repeat=2)]
for t in range(len(F)):
    W = to_matrix(F[t], int(dd[t]))
    if all(sum(np.allclose(W @ G4[k] @ W.conj().T, s_ * G4[k]) for s_ in (1, -1)) == 1 for k in range(4)):
        cliff_gens.append(np.block([[np.eye(4), np.zeros((4, 4))], [np.zeros((4, 4)), W]]))
images = sorted({tuple(symp3(U)) for U in cliff_gens})
tmp = tempfile.mkdtemp(prefix='spw-')
try:
    subprocess.run(['gcc', '-O2', '-o', os.path.join(tmp, 'spw'), os.path.join(HERE, 'sp_words.c')], check=True)
    o_img = int(subprocess.run([os.path.join(tmp, 'spw'), '6'] + [str(v) for m in images for v in m], capture_output=True, text=True, check=True).stdout)
finally: shutil.rmtree(tmp, True)
report("D2 (limit): the Clifford gates of the controlled set (routing Hadamard, contacts, controlled grade-trivial words) reach a symplectic image of order 1,920 only, not all of Sp(6,2) (1,451,520); so the theorem 'Clifford group plus any non-Clifford gate is universal' does not apply here, and universality is not claimed",
       o_img == 1920, f"image order {o_img}")
report("consistency with the record: the Dec 19 Pauli paper's 'full signed group 11520' is |Sp(4,2)| x 16 = 720 x 2^4, the two-qubit Clifford group modulo phases, and its 'four frame bits' are the 2^4 Pauli frame; the 720 is the native turn group of the four-mark chart (section A)",
       720 * 2 ** 4 == 11520 and o4 == 720)

print("NOTE  E (corrected Jan 2 2027): the earlier numerical Lie-algebra note was wrong (principal logarithms need not lie in the Lie algebra of the closure); the exact closure is in universality.py: USp(8) here, SU(8) only with one non-real phase")
print("PASS" if ok_all else "FAIL")
