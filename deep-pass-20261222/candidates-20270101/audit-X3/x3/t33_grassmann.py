# X3-t33 (auditor). Lemma 2 of THEOREM-1-PROOF.md checked with an explicit Grassmann algebra and an
# explicit Berezin integral (no Pfaffian identities assumed on the integral side). Determines the sign
# kappa exactly and tests the sharper statement  kappa * Pf(K_chichi) > 0, i.e.
#   P[S,S'] = det(I - W^2)^(1/2) * (-1)^{|S'|(|S'|-1)/2} * Pf(M_{S u S'}).
import numpy as np, itertools, math
from flib import pf, subsets, gaussian_ground, covariance, projs
rng = np.random.default_rng(33)
def gmul(x, y):
    out = {}
    for mx, cx in x.items():
        for my, cy in y.items():
            if set(mx) & set(my): continue
            seq = list(mx) + list(my)
            # sign of sorting permutation
            s = 1
            for i in range(len(seq)):
                for j in range(i + 1, len(seq)):
                    if seq[i] > seq[j]: s = -s
            key = tuple(sorted(seq)); out[key] = out.get(key, 0.0) + s * cx * cy
    return {k: v for k, v in out.items() if abs(v) > 1e-300}
def gexp(q, ngen):
    res = {(): 1.0}; term = {(): 1.0}
    for k in range(1, ngen // 2 + 1):
        term = gmul(term, q); term = {m: c / k for m, c in term.items()}
        for m, c in term.items(): res[m] = res.get(m, 0.0) + c
    return res
def berezin(F, chi):
    # measure normalised by  int dchi chi_all = 1  with chi_all = chi in increasing generator order;
    # the number of differentials is even, so Theta factors pass through without sign.
    chi = tuple(sorted(chi)); out = {}
    for m, c in F.items():
        if set(chi) <= set(m):
            rest = tuple(x for x in m if x not in chi)
            # monomial is sorted; chi generators are the largest labels, so m = rest + chi exactly
            assert m == rest + chi
            out[rest] = out.get(rest, 0.0) + c
    return out
res = []
for (nA, nB, nC) in [(1, 1, 1), (1, 1, 2), (2, 1, 1), (1, 2, 1)]:
    M_ = nA + nB + nC; a = 2 * nA; b = 2 * nB; N = a + b
    for t in range(3):
        psi = gaussian_ground(M_, rng, parity=t % 2); G = covariance(psi, M_)[:N, :N]
        # generator labels: theta_A 0..a-1, eta_A a..2a-1, theta_B 2a..2a+b-1, eta_B 2a+b..2a+2b-1
        lab_th = list(range(a)) + list(range(2 * a, 2 * a + b)); lab_et = list(range(a, 2 * a)) + list(range(2 * a + b, 2 * a + 2 * b))
        PB = np.diag([0.0] * a + [1.0] * b)
        K = np.block([[G, PB], [-PB, -G]]); lab = lab_th + lab_et
        q = {}
        for i in range(2 * N):
            for j in range(2 * N):
                if i != j and K[i, j] != 0:
                    for m, c in gmul({(lab[i],): 1.0}, {(lab[j],): 1.0}).items(): q[m] = q.get(m, 0.0) + 0.5 * K[i, j] * c
        chi = list(range(2 * a, 2 * a + 2 * b))
        F = berezin(gexp(q, 2 * (a + b)), chi)
        # pairing constant kappa_pair = int dchi prod_b (theta_b eta_b)
        prodp = {(): 1.0}
        for k in range(b): prodp = gmul(prodp, gmul({(2 * a + k,): 1.0}, {(2 * a + b + k,): 1.0}))
        kap_pair = berezin(prodp, chi)[()]
        # P = C C^T from Pfaffians
        SA = list(subsets(range(a))); SB = list(subsets(range(a, N)))
        C = np.array([[pf(G[np.ix_(list(s) + list(u), list(s) + list(u))]) for u in SB] for s in SA]); P = C @ C.T
        # compare coefficient of theta_S eta_S' (sorted monomial) with kappa_pair * (-1)^{|S'|(|S'|-1)/2} * P
        e1 = 0
        for i, s in enumerate(SA):
            for j, s2 in enumerate(SA):
                mono = tuple(sorted(list(s) + [a + k for k in s2]))
                lhs = F.get(mono, 0.0); rhs = kap_pair * (-1) ** (len(s2) * (len(s2) - 1) // 2) * P[i, j]
                e1 = max(e1, abs(lhs - rhs))
        # Gaussian side: Schur complement and Pf(K_chichi) in the order (theta_B, eta_B)
        th = list(range(a)) + list(range(N, N + a)); bb = list(range(a, N)) + list(range(N + a, 2 * N))
        Kcc = K[np.ix_(bb, bb)]; Mth = K[np.ix_(th, th)] - K[np.ix_(th, bb)] @ np.linalg.solve(Kcc, K[np.ix_(bb, th)])
        e2 = 0
        for T in subsets(range(2 * a)):
            lhs = F.get(tuple(T), 0.0); rhs = pf(Kcc) * pf(Mth[np.ix_(list(T), list(T))])
            e2 = max(e2, abs(lhs - rhs))
        kappa_lemma = 1.0 / kap_pair   # P = (s/kap_pair) (-1)^.. Pf(Kcc) Pf(M) with s = +1 here
        res.append((nA, nB, e1, e2, kap_pair, kappa_lemma * pf(Kcc), np.sqrt(np.linalg.det(np.eye(b) - G[a:, a:] @ G[a:, a:]))))
for r in res:
    print('(nA,nB)=(%d,%d): |coef - kappa_pair*sign*P| %.1e; |coef - Pf(Kcc)Pf(M_T)| %.1e; kappa_pair %+d; kappa_lemma*Pf(Kcc) = %.6f vs det(I-W^2)^(1/2) = %.6f'
          % (r[0], r[1], r[2], r[3], r[4], r[5], r[6]))
print('prediction: kappa_pair = (-1)^{nB} in this measure; kappa_lemma*Pf(K_chichi) = +det(I-W^2)^{1/2} > 0 in every case:',
      all(abs(r[5] - r[6]) < 1e-9 and r[4] == (-1) ** r[1] for r in res))
