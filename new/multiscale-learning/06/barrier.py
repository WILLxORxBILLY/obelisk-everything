"""Reconstruct archived generator and force, then bound first exit for any drive."""
import json
from pathlib import Path
import numpy as np
from engine.coherent_bridge import conditional_relationship_protocol as cp
from scipy.integrate import solve_ivp
data=json.loads(Path('matrices.json').read_text())
U,H=(np.array(data[n]) for n in ['U','H'])
I=np.eye(18)
C=U@np.kron(np.eye(3),np.array([[1,1],[1,-1]])/np.sqrt(2))
A=6*I+1j*(H-510*I)
G=C.T@np.linalg.solve(A,C)
L,R=U[:,::2],U[:,1::2]
def dyad(w,t):
    return L@(t*(R.T@w))+R@(t*(L.T@w))
def force(w,z):
    t=np.tanh(z)
    return z-z**3+(1-t*t)*(2*t[[1,2,0]]*t[[2,0,1]]+((L.T@w)*(R.T@w).conj()).real)
def verify():
    s=cp.ConstitutiveMemorySystem("A",cp._cells(),cp.PAIRS,k0=6.,memory_coupling=1.,
        port_basis="native",roughness_scale="none",reference=cp.declared_reference(window=12),
        z0=0.,loop_coupling=2.,excitation_capacity=256.)
    assert np.max(abs(cp._hamiltonian(s)-H))<1e-9
    assert np.max(abs(np.stack([s.port_vector(i) for i in range(6)],axis=1)-U))<1e-9
    rng=np.random.default_rng(501)
    for _ in range(32):
        z=rng.uniform(-4,4,3)
        w=rng.normal(size=18)+1j*rng.normal(size=18)
        assert max(abs(s.generator(z)@w-6*w+dyad(w,np.tanh(z))))<1e-8
        assert max(abs(s.constitutive_force(z,np.outer(w,w.conj()))-force(w,z)))<1e-9
verify()
from flint import arb as Real,arb_mat,ctx
ctx.prec=160
u,h=(arb_mat(data[k]) for k in ['U','H'])
assert h==h.transpose()
gram=u.transpose()*u
assert all(sum(abs(gram[i,j]) for j in range(6))<Real('1.8') for i in range(6))
for i in [0,2,4]:
    assert sum((u[j,i]-u[j,i+1])**2 for j in range(18))/2 < Real('0.209')
z=Real('0.84')
S=2*z.tanh()**2+(z-z**3)*z.cosh()**2
assert S>Real('1.407')
w2=2*S/Real('0.209')
assert w2.sqrt()*Real('4.2')>Real('15.4')
assert 2*Real('4.2')*w2>113
print('v3 generator and force checked. Necessary peak > 15.4 and integrated square > 113.')
