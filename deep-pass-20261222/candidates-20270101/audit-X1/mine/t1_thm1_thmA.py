import numpy as np, sys
from fermi import *
rng = np.random.default_rng(20270101)
worst1 = 0; worstA = 0; worstS = 0; worstR = 0; worstE = 0; cnt = 0
for (mA, mB, mC) in [(1,1,1),(2,1,1),(1,2,1),(1,1,2),(2,2,1),(2,1,2),(1,2,2),(2,2,2),(3,1,2),(1,3,2),(3,2,1),(2,3,1)]:
    M = mA+mB+mC
    for t in range(12):
        par = t % 2
        psi = gaussian_ground(M, rng, parity=par)
        G = covariance(psi, M)
        assert np.allclose(G@G, -np.eye(2*M), atol=1e-8), 'not pure Gaussian'
        dA, dB, dC = 2**mA, 2**mB, 2**mC
        Zx = np.real(Z_explicit(psi, dA, dB, dC)); E = purities(psi, dA, dB, dC)
        r_direct = Zx/(E[0]*E[1]*E[2])
        Z1, E1, r1 = ratio_thm1(G, mA, mB)
        N = 2*(mA+mB); rA = ratio_thmA(G[:N,:N], mA, mB)
        worst1 = max(worst1, abs(np.log(r1)-np.log(r_direct)))
        worstA = max(worstA, abs(np.log(rA)-np.log(r_direct)))
        worstE = max(worstE, max(abs(E1[i]-E[i]) for i in range(3)), abs(Z1-Zx))
        # realignment cross-check of Z
        T = psi.reshape(dA,dB,dC); R = np.einsum('abc,xyc->axby', T, T.conj()).reshape(dA*dA, dB*dB)
        worstR = max(worstR, abs(np.real(np.trace((R@R.conj().T)@(R@R.conj().T))) - Zx))
        cnt += 1
print('states %d; max|log ratio thm1 - explicit| %.2e; max|log ratio thmA - explicit| %.2e; max|Z,E thm1 - explicit| %.2e; max|realign Z - explicit Z| %.2e' % (cnt, worst1, worstA, worstE, worstR))
