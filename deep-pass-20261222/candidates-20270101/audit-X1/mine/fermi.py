# Independent implementation (auditor): explicit Majorana matrices, Gaussian states as ground states
# of random quadratic Hamiltonians, replica contraction by explicit index sums (not realignment).
import numpy as np
from functools import reduce
I2 = np.eye(2); X = np.array([[0,1],[1,0]],complex); Y = np.array([[0,-1j],[1j,0]]); Zp = np.diag([1.,-1.]).astype(complex)
def kron(*ms): return reduce(np.kron, ms)
def majoranas(M):
    g = []
    for j in range(M):
        pre = [Zp]*j; post = [I2]*(M-j-1)
        g.append(kron(*(pre+[X]+post)) if M>1 else X.copy())
        g.append(kron(*(pre+[Y]+post)) if M>1 else Y.copy())
    return g
def parity_op(M):
    return kron(*([Zp]*M)) if M>1 else Zp.copy()
def gaussian_ground(M, rng, parity=None, h=None):
    g = majoranas(M)
    if h is None:
        h = rng.normal(size=(2*M,2*M)); h = h - h.T
    H = sum(1j/4*h[a,b]*g[a]@g[b] for a in range(2*M) for b in range(2*M) if a!=b)
    H = (H + H.conj().T)/2
    P = parity_op(M)
    if parity is None:
        w, V = np.linalg.eigh(H); return V[:,0]
    # restrict to parity sector (+1 even = Z...Z eigenvalue +1)
    s = 1 if parity==0 else -1
    idx = np.where(np.isclose(np.diag(P).real, s))[0]
    Hs = H[np.ix_(idx,idx)]; w, V = np.linalg.eigh(Hs)
    psi = np.zeros(2**M, complex); psi[idx] = V[:,0]; return psi
def covariance(psi, M):
    g = majoranas(M); G = np.zeros((2*M,2*M))
    for a in range(2*M):
        for b in range(2*M):
            if a!=b: G[a,b] = np.real(1j*np.vdot(psi, g[a]@g[b]@psi))
    return G
def rho_sub(psi, dims, keep):
    # reduced density matrix on the listed (contiguous-index) factors, in the order given by keep
    T = psi.reshape(dims); n = len(dims)
    tr = [i for i in range(n) if i not in keep]
    A = np.tensordot(T, T.conj(), axes=(tr, tr))  # indices: keep (ket) then keep (bra)
    dk = int(np.prod([dims[i] for i in keep]))
    return A.reshape(dk, dk)
def Z_explicit(psi, dA, dB, dC):
    T = psi.reshape(dA, dB, dC)
    R = np.einsum('abc,xyc->abxy', T, T.conj())   # R[a,b,a',b'] = rho_{ab}^{a'b'}
    # r1 = R[a1,b1,a2,b3], r2 = R[a2,b2,a1,b4], r3 = R[a3,b3,a4,b1], r4 = R[a4,b4,a3,b2]
    return np.einsum('ijkl,kmin,olpj,pnom->', R, R, R, R)
def purities(psi, dA, dB, dC):
    T = psi.reshape(dA, dB, dC)
    rA = np.einsum('abc,xbc->ax', T, T.conj()); rB = np.einsum('abc,ayc->by', T, T.conj()); rC = np.einsum('abc,abz->cz', T, T.conj())
    return [np.real(np.trace(r@r)) for r in (rA, rB, rC)]
def ratio_thm1(G, mA, mB):
    N = 2*(mA+mB); PA = np.diag([1.0]*(2*mA)+[0.0]*(2*mB)); PB = np.eye(N)-PA
    Gab = G[:N,:N]
    Q = np.block([[np.eye(N)-PA@Gab, -PB@Gab], [-PB@Gab, np.eye(N)+PA@Gab]])
    Z = 2.0**(-2*(mA+mB))*np.linalg.det(Q)
    GA = Gab[:2*mA,:2*mA]; GB = Gab[2*mA:,2*mA:]
    EA = 2.0**(-mA)*np.sqrt(np.linalg.det(np.eye(2*mA)-GA@GA)); EB = 2.0**(-mB)*np.sqrt(np.linalg.det(np.eye(2*mB)-GB@GB))
    EC = 2.0**(-(mA+mB))*np.sqrt(np.linalg.det(np.eye(N)-Gab@Gab))
    return Z, (EA, EB, EC), Z/(EA*EB*EC)
def ratio_thmA(Gab, mA, mB):
    a = 2*mA; Xm = Gab[:a,:a]; Ym = Gab[:a,a:]; Wm = Gab[a:,a:]; I = np.eye(2*mB)
    K = Ym.T @ np.linalg.solve(np.eye(a)-Xm, Ym); U = Wm - K
    return np.linalg.det(I+U@U.T)/(np.sqrt(np.linalg.det(I+Wm@Wm.T))*abs(np.linalg.det(I-U)))
