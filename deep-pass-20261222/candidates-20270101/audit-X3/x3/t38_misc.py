# X3-t38 (auditor). Small direct checks of Lemma 1's ingredients and of convention robustness.
#  (1) alpha_{S_A} = gt(S_A) P_A^{|S_A|} (P_A = product of Z on A qubits): proportional to gt(S_A) for even S_A and
#      to gt(A \ S_A) for odd S_A; the 4^{nA} operators are pairwise Hilbert-Schmidt orthogonal (norm 2^{nA}).
#  (2) gamma_b = P_A (x) beta_b for b in B (JW, A first).
#  (3) det K' is invariant under Gamma -> -Gamma and Gamma -> D Gamma D (diagonal signs: Majorana phase
#      conventions), so the statement does not depend on those conventions.
#  (4) 4^{nA+nB} E_A E_B E_C = det(I+X) det(I+W) det(I+Gamma_AB) on states.
import numpy as np, itertools
from flib import *
rng = np.random.default_rng(38)
for (nA, nB) in [(1, 1), (2, 1), (2, 2)]:
    M = nA + nB; maj = majoranas(M); dim = 2 ** M
    Zq = np.diag([1.0, -1.0]); PA = np.eye(1)
    for j in range(M): PA = np.kron(PA, Zq if j < nA else np.eye(2))
    a = 2 * nA; SA = list(subsets(range(a))); alphas = []
    ok_prop = True
    for s in SA:
        al = gamma_tilde(maj, list(s), dim) @ np.linalg.matrix_power(PA, len(s)); alphas.append(al)
        tgt = gamma_tilde(maj, list(s) if len(s) % 2 == 0 else [k for k in range(a) if k not in s], dim)
        c = np.vdot(tgt, al) / np.vdot(tgt, tgt)
        ok_prop &= np.allclose(al, c * tgt) and abs(abs(c) - 1) < 1e-12
    G = np.array([[np.vdot(x, y) for y in alphas] for x in alphas])
    orth = np.allclose(G, np.eye(len(alphas)) * dim)
    # gamma_b = P_A (x) beta_b : gamma_b P_A must act trivially on A, i.e. commute with every A-qubit Pauli
    ok_B = True
    for b in range(a, 2 * M):
        X_ = maj[b] @ PA   # should be I_A (x) beta_b
        for k in range(nA):
            for P1 in (np.array([[0, 1], [1, 0]]), np.diag([1.0, -1.0])):
                Op = np.eye(1)
                for j in range(M): Op = np.kron(Op, P1 if j == k else np.eye(2))
                ok_B &= np.allclose(X_ @ Op, Op @ X_)
    print('(nA,nB)=(%d,%d): alpha proportional to gt(S_A) or gt(complement), unimodular: %s; pairwise orthogonal with norm 2^M: %s; gamma_b = P_A (x) beta_b: %s'
          % (nA, nB, ok_prop, orth, ok_B))
w3 = w4 = 0
for dims in [(1, 1, 1), (2, 1, 2), (1, 2, 2)]:
    M = sum(dims)
    for t in range(4):
        psi = gaussian_ground(M, rng, parity=t % 2); G = covariance(psi, M); nA, nB = dims[0], dims[1]
        N = 2 * (nA + nB); Gab = G[:N, :N]; PA_, PB_ = projs(nA, nB); d0 = np.linalg.det(Kp(Gab, PA_, PB_))
        D = np.diag(rng.choice([-1.0, 1.0], size=N))
        w3 = max(w3, abs(np.linalg.det(Kp(-Gab, PA_, PB_)) / d0 - 1), abs(np.linalg.det(Kp(D @ Gab @ D, PA_, PB_)) / d0 - 1))
        EA, EB, EC = purities_blocks(psi, 2 ** nA, 2 ** nB, 2 ** dims[2])
        X = Gab[:2 * nA, :2 * nA]; W = Gab[2 * nA:, 2 * nA:]
        w4 = max(w4, abs(4 ** (nA + nB) * EA * EB * EC / (np.linalg.det(np.eye(2 * nA) + X) * np.linalg.det(np.eye(2 * nB) + W) * np.linalg.det(np.eye(N) + Gab)) - 1))
print('(3) det K\' under Gamma -> -Gamma and Gamma -> D Gamma D: max rel change %.1e' % w3)
print('(4) 4^{nA+nB} E_A E_B E_C = det(I+X) det(I+W) det(I+Gamma): max rel diff %.1e' % w4)
