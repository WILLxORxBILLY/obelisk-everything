"""Independent operator check. Entries are Gaussian integers until normalization.
No tolerance, sampling, BLAS matmul or floating-point optimization."""
from pathlib import Path
from itertools import product
from functools import lru_cache
import json
import numpy as np

@lru_cache(None)
def pauli(a):
    single=[np.eye(2),np.array([[0,1],[1,0]]),np.diag([1,-1]),np.array([[0,-1j],[1j,0]])]
    return np.kron(np.kron(single[a//16],single[a//4%4]),single[a%4]).astype(complex)
def mult(A,B):return np.einsum('ij,jk->ik',A,B,optimize=False)
def pair(x,d):return sum(((x>>(i^1))&1)*((d>>i)&1) for i in range(6))%2
def operator_check():
    data=json.loads(Path('witness.json').read_text())
    m=data['triples']; f=data['permutation']; s=data['minus']
    assert len(m)==len(set(map(tuple,m)))==26
    assert sorted(f)==list(range(64)) and f[0]==0 and 0 not in s
    U=[pauli(x) for x in range(64)]
    S=[(-1 if x in s else 1)*U[f[x]] for x in range(64)]
    I=np.eye(8); Z=I*0
    C=np.array([np.block([[a,Z],[Z,b]]) for a,b in zip(S,U)])
    A=C.transpose(0,2,1)
    for a in [*C,*A]:
        assert np.array_equal(a,a.conj().T)
        assert np.array_equal(mult(a,a),np.eye(16))
    assert np.array_equal(A[0],np.eye(16))
    print('128 fixed 16-dimensional Hermitian involutions. Neutral detectors are identities.')
    assert f[1]^f[4]!=f[5]
    H={d:t for d,t in product(range(64),repeat=2) if all(pair(x,d)==pair(f[x],t) for x in range(64))}
    assert len(H)==16
    print('Offsets also implementable in the first sector:',sorted(H))
    for d in range(64):
        # (I tensor U_d)|Phi> has coefficient matrix U_d^T / sqrt(8).
        psi=np.zeros((16,16),complex)
        j=8 if d else 0
        psi[j:j+8,j:j+8]=U[d].T
        assert np.vdot(psi,psi)==8
        left=np.einsum('xij,jk->xik',A,psi,optimize=False)
        right=np.einsum('ij,ykj->yik',psi,C,optimize=False)
        gram=np.einsum('xij,yij->xy',left.conj(),right,optimize=False)
        expected=8*np.diag([(-1)**pair(x,d) for x in range(64)])
        assert np.array_equal(gram,expected),d
    print('262144/262144 Bell correlations exactly equal, including the neutral row and column.')
    for a,b,c in m:
        assert 0<a<b<c<64 and a^b==c and pair(a,b)==0
        for x,y,z in [(a,b,c),(b,c,a),(a,c,b)]:
            assert np.array_equal(mult(S[x],S[y]),S[z])
            # Four times the joint effect on the first 8D block of Alice.
            effects=[]
            for i,j in product([-1,1],repeat=2):
                E=mult(I+i*S[x].T,I+j*S[y].T)
                assert np.array_equal(E,E.conj().T) and np.array_equal(mult(E,E),4*E)
                for label,sign in [(x,i),(y,j),(z,i*j)]:
                    assert np.array_equal(mult(E,S[label].T),sign*E)
                effects.append(E)
            assert np.array_equal(sum(effects),4*I)
    print('26 triples, 78 pair choices, 312 scaled projectors and 936 challenge identities passed.')
if __name__=='__main__':
    assert __debug__
    operator_check()
