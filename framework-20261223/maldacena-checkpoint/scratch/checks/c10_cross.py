import numpy as np
from itertools import combinations
X=np.array([[0,1],[1,0]],complex);Z=np.diag([1,-1]).astype(complex);Y=1j*X@Z;I=np.eye(2)
def kr(*a):
    m=np.eye(1)
    for x in a: m=np.kron(m,x)
    return m
def maj(n):
    out=[]
    for k in range(n):
        for P in(X,Y): out.append(kr(*([Z]*k+[P]+[I]*(n-k-1))))
    return out
N=6; g=maj(N); L=g[0::2]; R=g[1::2]          # 6 left, 6 right Majoranas, all mutually other
Hint=sum(1j*L[j]@R[j] for j in range(N))     # Maldacena-Qi eq. (3.21), mu=1
w,v=np.linalg.eigh(Hint); Iket=v[:,0]; print("ground state unique:",w[1]-w[0]>1e-9)
def word(M,S):
    m=np.eye(2**N,dtype=complex)
    for j in S: m=m@M[j]
    return m
ok=all(np.allclose(word(L,S)@Iket,(-1)**(k//2)*word(R,S)@Iket) for k in(2,4,6) for S in combinations(range(N),k))
print("L-word S on |I> = (-1)^(|S|/2) R-word S on |I>, all even S of 6 Majoranas:",ok)
# entropy of L in |I>: rank count via word state: N words i L_j R_j, none on L alone -> N/2 bits
# TFD at finite temperature is not flat
rng=np.random.default_rng(1)
H=sum(rng.normal()*word(L,S) for S in combinations(range(N),4)); H=(H+H.conj().T)/2
import scipy.linalg as sl
for beta in(0,1.0):
    psi=sl.expm(-beta/2*H)@Iket; psi/=np.linalg.norm(psi)
    # reduced state on L-algebra: expectation of all even/odd L words
    rho=sum((np.vdot(psi,word(L,S).conj().T@psi))*word(L,S) for k in range(N+1) for S in combinations(range(N),k))/2**N
    ev=np.linalg.eigvalsh(rho); ev=ev[ev>1e-12]
    print("beta",beta,"distinct nonzero eigenvalues of the left state (up to rounding):",len(np.unique(np.round(ev,8))))
