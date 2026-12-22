"""Gravity 03. Evolve the full port and check its four coefficient matrices."""
import sys
from pathlib import Path
import numpy as np
import scipy.linalg as la
import sympy as sy

here = Path(__file__).resolve().parent
sys.path.insert(0,str(here/'upstream'))
from clock import flag,isolated_clock
import emit

def mm(a,b,*rest):
    # Explicit complex BLAS avoids floating-point flag warnings from the
    # platform NumPy matmul path. Test every result for finiteness.
    c=la.blas.zgemm(1,a,b)
    assert np.all(np.isfinite(c))
    return mm(c,*rest) if rest else c

def power(a,m):
    out=np.eye(len(a),dtype=complex)
    while m:
        if m%2: out=mm(out,a)
        m//=2
        if m: a=mm(a,a)
    return out

def tick(K):
    assert np.array_equal(K.imag,np.zeros(K.shape))
    ev,U=la.eigh(K.real)
    return mm(U*np.exp(-1j*np.pi*ev),U.T)

def arr(x):
    return np.array(x.tolist(),dtype=complex)
def norm(x):
    return float(la.norm(x,2))
def close(x,y,scale=1):
    error=norm(x-y)/max(1,float(scale))
    assert error<1e-9,error
    return error

def construct(ops):
    # Generate D from measured odd contrasts. Independently build K from
    # the eigenspaces of the permutations, using the prior clock code.
    d=ops[0].rows
    G=[(sy.eye(d)-u)/2 for u in ops]
    K=sum(map(isolated_clock,ops),sy.zeros(d))
    C=sy.Matrix.vstack(*G)
    assert C.T*C==K
    L=C*C.T
    assert L*C==C*K
    assert all(P*P==P for P in G)
    return list(map(arr,G)),arr(K),arr(C),arr(L)

def build(d,C,K,L):
    aux=C.shape[0]
    size=d+aux
    Q=np.zeros((size,size),complex)
    Q[d:,:d]=C
    Q[:d,d:]=C.conj().T
    assert np.array_equal(mm(Q,Q),la.block_diag(K,L))
    U=tick(K)
    V=tick(L)
    D=la.block_diag(U,V)
    N=arr(sy.Matrix(emit.N))
    I=np.eye(2*size)
    W=I+np.kron(N,Q)
    Wminus=I-np.kron(N,Q)
    basis=[np.array([[a,p-1j*q],[p+1j*q,b]],complex) for a,b,p,q in emit.initial]
    return Q,U,V,D,W,Wminus,basis

def projected(total,H,d):
    size=total.shape[0]//2
    idx=list(range(d))+list(range(size,size+d))
    columns=total[idx,:]
    return mm(columns,np.kron(H,np.eye(size)),columns.conj().T)

def symbol_gain(total,d):
    return projected(total,np.diag([0.,1.]),d)[:d,:d]

def trial(ops,counts,label):
    d=ops[0].rows
    G,K,C,L=construct(ops)
    Q,U,V,D,W,Wminus,basis=build(d,C,K,L)
    step=mm(np.kron(np.eye(2),D),W)
    reverse=mm(np.kron(np.eye(2),D),Wminus)
    frozen=mm(np.kron(np.eye(2),la.block_diag(U,np.eye(L.shape[0]))),W)
    close(mm(V,C),mm(C,U))
    eig,T=la.eigh(K)
    print(label,'source dim',d,'auxiliary dim',L.shape[0],'active rank',np.linalg.matrix_rank(C))
    print('m | relative error all symbols | refresh | midpoint reversal | idle register mismatch | sign efficiencies on the two odd levels')
    rows=[]
    for m in counts:
        scale=max(1,m*m*norm(K))
        full=power(step,m)
        err=0
        for H in basis:
            actual=projected(full,H,d)
            expected=np.kron(H,np.eye(d))
            expected[:d,:d]+=m*m*H[1,1]*K
            err=max(err,close(actual,expected,scale))
        z=None
        if m%2==0:
            echo=mm(power(reverse,m//2),power(step,m//2))
            z=close(symbol_gain(echo,d),np.zeros_like(K),scale)
            close(echo,np.kron(np.eye(2),power(D,m)),m)
        idle=symbol_gain(power(frozen,m),d)
        idle_err=norm(idle-m*m*K)/scale
        # Independent sign columns from source to source. Their covariance
        # kills cross terms. In one version reuse them across time.
        accum=[np.zeros_like(K) for _ in G]
        fresh=np.zeros_like(K)
        for i in range(m):
            V0=power(U,i)
            for j,P in enumerate(G):
                y=mm(V0.conj().T,P,V0)
                accum[j]+=y
                fresh+=mm(y,y)
        f=close(fresh,m*K,m*norm(K))
        same=sum((mm(a,a) for a in accum),np.zeros_like(K))
        assert la.eigvalsh(m*m*K-same)[0]>-1e-9*scale
        ratios=[]
        if label=='four flags':
            for k in [1-1/np.sqrt(2),1+1/np.sqrt(2)]:
                v=T[:,np.argmin(abs(eig-k))]
                r=float((np.vdot(v,np.einsum("ij,j->i",same,v))).real/(m*m*k))
                sinc=(np.sin(m*np.pi/np.sqrt(2))/(m*np.sin(np.pi/np.sqrt(2))))**2
                expect=k/2+(1-k/2)*sinc
                assert abs(r-expect)<1e-11
                ratios.append(round(r,9))
        print(f"{m:2d} | {err:.2g} | {f:.2g} | {str(None if z is None else round(z,14))} | {idle_err:.6g} |",ratios)
        rows.append(dict(m=m,symbol_error=err,refresh_error=f,echo_error=z,
                         idle_relative_error=idle_err,reused_sign_efficiencies=ratios))
    return K,C,rows

def test():
    X,Z=flag((0,1,0)),flag((0,0,1))
    I=sy.eye(4)
    K,C,a=trial([X,Z],[1,2,4,8,16],'four flags')
    t=sy.kronecker_product
    five=[t(X,I),t(Z,I),t(I,X),t(I,Z),t(X,Z)]
    _,_,b=trial(five,[3,7,12],'reserved coupled flags')
    # In a second clock let the first primitive cover three half-turns.
    P=(np.eye(4)-arr(X))/2
    K3=K+2*P
    close(tick(3*P),arr(X))
    assert np.isclose(norm(K3-mm(C.conj().T,C)),2)
    _,_,c=trial([X,Z,X,X],[5,11],'record each half-turn')
    _,Kr,Cr,_=construct([X,Z,X,X])
    close(Kr,K3)
    close(mm(Cr.conj().T,Cr),K3)
    print('Odd winding control, endpoint error on energy operator:',norm(K3-K),
          'counted-path error:',norm(mm(Cr.conj().T,Cr)-K3))
    # All states checked by equality of compressed matrices, not sampling.
    return dict(flags=a,reserved=b,winding=c)

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Enable assertions')
    test()

