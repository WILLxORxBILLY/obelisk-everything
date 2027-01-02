"""Sharp exposure bound witness and exact charge reversal on one Bell pair."""
import sympy as s
import numpy as np
I=s.eye(2)
X=s.Matrix([[0,1],[1,0]])
Y=s.Matrix([[0,-s.I],[s.I,0]])
Z=s.diag(1,-1)
P=[X,Y,Z]
H=[s.kronecker_product(P[(j+1)%3],P[(j+2)%3].T) for j in range(3)]
v=s.Matrix([1,0,0,1])/s.sqrt(2)
Q=s.kronecker_product(Z,Z)
assert Q*v==v
for j in range(3):
    assert H[j].H==H[j] and H[j]**2==s.eye(4)
    assert H[j]*H[(j+1)%3]==H[(j+2)%3]
    assert -s.I*H[j]*v==s.kronecker_product(P[j],I)*v
    assert Q*H[j]*Q==(-1 if j<2 else 1)*H[j]
    assert H[j].trace()==0
# Heisenberg expectation on the input Bell pair. c_i,s_i are cos and sin
# of twice each angle. Commuting terms leave the operator unchanged.
C=s.symbols('c0:3',real=True)
S=s.symbols('s0:3',real=True)
for j in range(3):
    op=s.kronecker_product(P[j],I)
    for i,H_i in enumerate(H):
        if H_i*op==op*H_i: continue
        assert (H_i*op+op*H_i).applyfunc(s.expand)==s.zeros(4)
        op=C[i]*op+s.I*S[i]*H_i*op
    assert s.expand((v.H*op*v)[0])==S[j]*C[(j+1)%3]
print('Three commuting Pauli generators, balanced spectra and exact slopes passed')
print('Exact Bloch law r_i = sin(2 theta_i) cos(2 theta_(i+1)). Conjugation is Z ⊗ Z.')
# Direct 4x4 calculation on 1000 deterministic angle triples.
rng=np.random.default_rng(117)
g=np.array(H,dtype=complex)
for theta in rng.uniform(-3.,3.,size=(1000,3)):
    psi=np.array(v,dtype=complex).flatten()
    for angle,h in zip(theta,g):
        psi=(np.cos(angle)*np.eye(4)-1j*np.sin(angle)*h)@psi
    M=psi.reshape(2,2)
    rho=M@M.conj().T
    bloch=np.array([np.trace(rho@np.array(p,dtype=complex)).real for p in P])
    assert np.max(abs(bloch-np.sin(2*theta)*np.cos(2*np.roll(theta,-1))))<1e-13
print('1000 finite unitary state tests passed')
