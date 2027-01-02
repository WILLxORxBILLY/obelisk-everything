import numpy as np, itertools
from fermi import Z_explicit, purities, kron
rng = np.random.default_rng(5)
P1 = [np.eye(2), np.array([[0,1],[1,0]],complex), np.array([[0,-1j],[1j,0]]), np.diag([1.,-1.]).astype(complex)]
H = np.array([[1,1],[1,-1]])/np.sqrt(2); S = np.diag([1,1j])
def apply1(psi, U, q, n):
    T = psi.reshape([2]*n); T = np.moveaxis(np.tensordot(U, T, axes=(1,q)), 0, q); return T.reshape(-1)
def cnot(psi, c, t, n):
    T = psi.reshape([2]*n).copy(); idx = [slice(None)]*n; idx[c] = 1
    sub = T[tuple(idx)]; ax = t if t < c else t-1
    T[tuple(idx)] = np.flip(sub, axis=ax); return T.reshape(-1)
def rand_stab(n):
    psi = np.zeros(2**n, complex); psi[0] = 1
    for _ in range(6*n*n):
        r = rng.integers(3)
        if r==0: psi = apply1(psi, H, rng.integers(n), n)
        elif r==1: psi = apply1(psi, S, rng.integers(n), n)
        else:
            c, t = rng.choice(n, 2, replace=False); psi = cnot(psi, c, t, n)
    return psi
def paulis(k):
    return [kron(*[P1[i] for i in idx]) if k>1 else P1[idx[0]] for idx in itertools.product(range(4), repeat=k)]
worstZ = 0; worstR = 0; sign_ok = True; count_ok = True; cnt = 0
for n, (nA, nB, nC) in [(3,(1,1,1)),(4,(2,1,1)),(4,(1,2,1)),(4,(1,1,2)),(5,(2,2,1)),(5,(1,2,2)),(5,(2,1,2)),(6,(2,2,2)),(6,(3,1,2)),(6,(1,2,3))]:
    PA = paulis(nA); PB = paulis(nB); IC = np.eye(2**nC)
    for t in range(15):
        psi = rand_stab(n)
        Cm = np.array([[np.real(np.vdot(psi, np.kron(np.kron(pa, pb), IC) @ psi)) for pb in PB] for pa in PA])
        assert np.allclose(np.abs(Cm)*(np.abs(Cm)-1), 0, atol=1e-9)
        Zp = 4.0**(-(nA+nB)) * np.sum((Cm@Cm.T)**2)
        Zx = np.real(Z_explicit(psi, 2**nA, 2**nB, 2**nC)); E = purities(psi, 2**nA, 2**nB, 2**nC)
        worstZ = max(worstZ, abs(Zp-Zx)); worstR = max(worstR, abs(Zx/(E[0]*E[1]*E[2]) - 1))
        # sign of C[a1,b]C[a2,b] independent of b among b with both nonzero
        nz = np.abs(Cm) > 0.5
        for a1 in range(len(PA)):
            for a2 in range(len(PA)):
                bs = np.where(nz[a1] & nz[a2])[0]
                if len(bs) > 1:
                    sg = np.sign(Cm[a1,bs]*Cm[a2,bs])
                    if not np.all(sg == sg[0]): sign_ok = False
        GAB = nz.sum(); GA = nz[:,0].sum(); GB = nz[0,:].sum()
        if not np.isclose(np.sum((Cm@Cm.T)**2), GAB*GA*GB): count_ok = False
        cnt += 1
print('stabilizer states %d: max|Z_Pauli - Z_explicit| %.2e; max|ratio-1| %.2e; sign claim holds: %s; ||CC^T||_F^2 = |G_AB||G_A||G_B| holds: %s' % (cnt, worstZ, worstR, sign_ok, count_ok))
