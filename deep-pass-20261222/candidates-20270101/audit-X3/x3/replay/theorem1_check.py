# Paper 03, Theorem 1 (the four-replica contraction of a pure fermionic Gaussian state): checks of each step
# of the proof in ../THEOREM-1-PROOF.md. Own code; runs nothing from the collection.
# Step 1 (reduction): Z = 4^-(nA+nB) ||C C^T||_F^2 with C[S_A,S_B] = Pf(G[S_A u S_B]) (A indices first).
# Step 2 (gluing):    (C C^T)[S_A,S'_A] = kappa * (-1)^{|S'_A|(|S'_A|-1)/2} * Pf(K_BB) * Pf(M[S_A u S'_A]),
#                     K = [[G, PB], [-PB, -G]], M = Schur complement onto (theta_A, eta_A).
# Step 3 (sum):       ||C C^T||_F^2 = det(K_BB) det(I + M) = det K',  K' = [[PA + G, PB], [-PB, PA - G]].
# Step 4 (paper):     det K' = det Q,  Q = [[I - PA G, -PB G], [-PB G, I + PA G]].
# Conventions: both parity sectors; every order of the three contiguous party blocks; non-contiguous parties
# under the fermionic convention (relabel modes into party order, then Jordan-Wigner). Control: Jordan-Wigner in
# an interleaved mode order, with qubits then grouped by party, is a different quantity.
import itertools, numpy as np
from fastgauss import build, rotate
from detform import covariance
rng = np.random.default_rng(2027)
J = np.array([[0.0, 1.0], [-1.0, 0.0]])
def pf(M):
    n = M.shape[0]
    if n == 0: return 1.0
    if n % 2: return 0.0
    tot = 0.0
    for j in range(1, n):
        if M[0, j] == 0: continue
        idx = [k for k in range(1, n) if k != j]
        tot += (-1) ** (j + 1) * M[0, j] * pf(M[np.ix_(idx, idx)])
    return tot
def subsets(idx):
    for r in range(len(idx) + 1):
        for c in itertools.combinations(idx, r): yield c
def Zstate(psi, dims, order):
    # qubit registers: dims = qubits per party in JW order; order = which parties are A, B (indices into dims)
    T = psi.reshape([2**d for d in dims])
    a, b = order; c = [k for k in range(3) if k not in order][0]
    T = np.transpose(T, (a, b, c))
    rAB = np.einsum('abc,xyc->abxy', T, T.conj()); R = rAB.transpose(0, 2, 1, 3).reshape(T.shape[0]**2, T.shape[1]**2)
    Mm = R @ R.conj().T; return np.real(np.vdot(Mm, Mm))
def Kprime(G, nA, nB):
    N = 2 * (nA + nB); PA = np.diag([1.0] * (2 * nA) + [0.0] * (2 * nB)); PB = np.eye(N) - PA
    return np.block([[PA + G, PB], [-PB, PA - G]])
def Qpaper(G, nA, nB):
    N = 2 * (nA + nB); PA = np.diag([1.0] * (2 * nA) + [0.0] * (2 * nB)); PB = np.eye(N) - PA
    return np.block([[np.eye(N) - PA @ G, -PB @ G], [-PB @ G, np.eye(N) + PA @ G]])
def rand_pure(M_, parity):
    maj, pairs, pp, apply = build(M_)
    v = np.zeros(2**M_, complex); v[0 if parity == 0 else 2**(M_ - 1)] = 1
    psi = rotate(v, rng.uniform(-np.pi, np.pi, len(pairs)), pp)
    return psi, covariance(psi, maj, M_), maj
def state_from_cov(G, maj, M_):
    H = np.zeros((2**M_, 2**M_), complex)
    mats = []
    for a in range(2 * M_):
        perm, ph = maj[a]; Mx = np.zeros((2**M_, 2**M_), complex); Mx[perm, np.arange(2**M_)] = ph; mats.append(Mx)
    for a in range(2 * M_):
        for b in range(a + 1, 2 * M_):
            if G[a, b] != 0: H += G[a, b] * 1j * mats[a] @ mats[b]
    w, V = np.linalg.eigh(H); return V[:, -1]
# Steps 1 to 4 on small systems (brute-force Pfaffian sums), both parities
w1 = w2 = w3 = w4 = 0; signs_ok = True; n1 = 0
for M_, (nA, nB, nC) in ((3, (1, 1, 1)), (4, (2, 1, 1)), (4, (1, 2, 1)), (5, (2, 2, 1)), (5, (1, 1, 3))):
    for t in range(6):
        psi, G, maj = rand_pure(M_, t % 2); a = 2 * nA; N = 2 * (nA + nB); Gab = G[:N, :N]
        z = Zstate(psi, (nA, nB, nC), (0, 1))
        SA = list(subsets(range(a))); SB = list(subsets(range(a, N)))
        C = np.array([[pf(Gab[np.ix_(list(s) + list(u), list(s) + list(u))]) for u in SB] for s in SA])
        P = C @ C.T
        w1 = max(w1, abs(np.sum(P**2) / 4**(nA + nB) / z - 1))
        K = np.block([[Gab, np.diag([0.0] * a + [1.0] * (N - a))], [-np.diag([0.0] * a + [1.0] * (N - a)), -Gab]])
        th = list(range(a)) + list(range(N, N + a)); bb = list(range(a, N)) + list(range(N + a, 2 * N))
        KBB = K[np.ix_(bb, bb)]; Mth = K[np.ix_(th, th)] - K[np.ix_(th, bb)] @ np.linalg.solve(KBB, K[np.ix_(bb, th)])
        pfB = pf(KBB); kap = None
        for i, s in enumerate(SA):
            for j, s2 in enumerate(SA):
                idx = list(s) + [a + k for k in s2]
                rhs = pfB * pf(Mth[np.ix_(idx, idx)]) * (-1) ** (len(s2) * (len(s2) - 1) // 2)
                if abs(rhs) > 1e-9 and abs(P[i, j]) > 1e-9:
                    ratio = P[i, j] / rhs
                    if kap is None: kap = round(ratio)
                    signs_ok &= abs(ratio - kap) < 1e-9 and abs(abs(kap) - 1) < 1e-12
                w2 = max(w2, abs(abs(P[i, j]) - abs(rhs)))
        w3 = max(w3, abs(np.linalg.det(KBB) * np.linalg.det(np.eye(2 * a) + Mth) / np.linalg.det(Kprime(Gab, nA, nB)) - 1))
        w4 = max(w4, abs(np.linalg.det(Kprime(Gab, nA, nB)) / np.linalg.det(Qpaper(Gab, nA, nB)) - 1)); n1 += 1
print('step 1, Z from the Pfaffian coefficient matrix, %d states (both parities): max relative difference %.2e' % (n1, w1))
print('step 2, gluing identity |(CC^T)[S,S\']| = |Pf(K_BB) Pf(M[S u S\'])|: max difference %.2e; one global sign kappa = +-1 with the column sign, in every state: %s' % (w2, signs_ok))
print('step 3, det(K_BB) det(I + M) = det K\': max relative difference %.2e' % w3)
print('step 4, det K\' = det Q (the paper\'s display): max relative difference %.2e' % w4)
# Theorem 1 on larger systems, both parities, every order of the three contiguous blocks
worst = 0; n2 = 0
for M_, dims in ((6, (2, 2, 2)), (6, (3, 1, 2)), (6, (1, 3, 2)), (6, (1, 1, 4)), (7, (3, 2, 2))):
    for t in range(8):
        psi, G, maj = rand_pure(M_, t % 2)
        offs = np.cumsum([0] + [2 * d for d in dims])
        for (pa, pb) in itertools.permutations(range(3), 2):
            idx = list(range(offs[pa], offs[pa + 1])) + list(range(offs[pb], offs[pb + 1]))
            Gab = G[np.ix_(idx, idx)]; nA, nB = dims[pa], dims[pb]
            z = Zstate(psi, dims, (pa, pb))
            worst = max(worst, abs(np.linalg.det(Kprime(Gab, nA, nB)) / 4**(nA + nB) / z - 1)); n2 += 1
print('Theorem 1, %d cases (M up to 7 modes, both parities, all six ordered choices of A and B among the blocks): max relative difference %.2e' % (n2, worst))
# Non-contiguous parties under the fermionic convention, and the interleaved control
worst_f = 0; gap = []; n3 = 0
for t in range(12):
    M_ = 5; psi, G, maj = rand_pure(M_, t % 2)
    perm_modes = list(rng.permutation(M_)); nA, nB = 2, 2
    A_modes, B_modes, C_modes = perm_modes[:2], perm_modes[2:4], perm_modes[4:]
    maj_idx = lambda ms: [2 * m + k for m in ms for k in (0, 1)]
    order = A_modes + B_modes + C_modes; idx = maj_idx(order)
    Gr = G[np.ix_(idx, idx)]                                   # relabel into party order (fermionic convention)
    psi_r = state_from_cov(Gr, maj, M_)
    z_f = Zstate(psi_r, (2, 2, 1), (0, 1))
    Gab = Gr[:8, :8]
    worst_f = max(worst_f, abs(np.linalg.det(Kprime(Gab, nA, nB)) / 4**(nA + nB) / z_f - 1))
    # control: Jordan-Wigner in the original mode order, then qubits grouped by party
    T = psi.reshape([2] * M_); T = np.transpose(T, order).reshape(4, 4, 2)
    z_q = Zstate(T.reshape(-1), (2, 2, 1), (0, 1)); gap.append(abs(z_q / z_f - 1)); n3 += 1
print('non-contiguous parties, fermionic convention, %d states: max relative difference from the formula %.2e' % (n3, worst_f))
print('control, interleaved Jordan-Wigner order with qubits grouped by party: largest relative difference from the fermionic value %.3f (a different quantity in general)' % max(gap))
