"""Checkerboard coordinates on the slow exterior sheet."""
import numpy as np
from math import comb
from period import panels,run,smith,slow

def advanced(n):
    S,T,G=panels(n,3,True)
    E=S[:,:n].copy()
    r=1+2*np.arange(n);d=np.diff(np.eye(n,dtype='int64'),axis=0)
    H=(-d.T*(2*np.arange(1,n))@d)*np.array([pow(int(x),-1,16) for x in r])[:,None]%16
    A=np.eye(n,dtype='int64')
    X=np.zeros((n,n,n),dtype='int64')
    for l in range(4):
        c=np.array([comb(j+l,2*l)%16 for j in range(n)])
        X+=c[:,None,None]*A[None,:,:]
        A=(A@G[:n,:n]-H@A)%16
    X%=16
    M=np.zeros((n,n),dtype='int64')
    for j in range(n):
        V=X[j,j:,:];u=r[j:]*2;u[0]//=2
        M+=(V.T*u)@V
    M%=8
    R=np.eye(n,dtype='int64')
    for _ in range(2):R=(R@(2*np.eye(n,dtype='int64')-M@R))%8
    assert not np.any((M@R-np.eye(n,dtype='int64'))%8)
    for k in range(2,n+1,2):
        j=np.arange(k)
        t=r[:k]*(-1)**(k-1-j)
        w=t@(X[:k,k-1]+(X[:k,k] if k<n else 0))
        assert not np.any(w%2)
        V=R@(w//2)%8
        Y=np.zeros(n,dtype='int64');Y[:k]=t
        # Fast inverse modulo four for the two off-diagonal constant sources.
        def reflect(i,f):
            return -np.cumsum(np.cumsum(f)[::-1])[::-1]
        g={i:reflect(i,np.ones(i,dtype='int64'))%2 for i in range(k-1,min(k+1,n))}
        for i in range(max(0,k-2),min(n,k+2)):
            if i==0:continue
            u=np.zeros(i,dtype='int64')
            if i in g:u[:]=-int(r[i])
            v=g.get(i,0)
            p=i-1 if i%2 else i+1
            if p in g:
                h=np.zeros(i,dtype='int64');h[:min(p,i)]=g[p][:i]
            else:h=0
            if p<n:u-=2*(h-v)
            diagonal=-2*int(np.sum(v))
            x=reflect(i,u)+diagonal
            Y[:i]-=2*r[i]*x
            Y[i]-=2*r[i]*(sum(x)+diagonal)
        if k==n:
            Y=2*Y-t
            V=2*V
        S[:,k-1]=Y%8
        T[:,k-1]=(E@V-Y)%8
    return S,T

def generate(n,r):
    # First 2*(2*w+v+1) slots are moving, last 2*v are fixed boundary slots.
    S,T=advanced(n)
    v=2*r+1; w=r+1
    Y=np.stack([S,T],axis=1)
    X=np.diff(Y,n=v,axis=0)%2**r
    A=np.zeros((n+2*w+v,2,2*n),dtype='int64')
    A[w+v:n+w]=X
    for i in range(n):
        U=[]
        for j in [i,i+n]:
            assert not np.any(A[:i,:,j]) and not np.any(A[i+2*w+v+1:,:,j])
            U.append(tuple(map(int,np.r_[A[i:i+2*w+v+1,:,j].ravel(),Y[:v,:,j].ravel()])))
        yield U

def inverse(W,m):
    A=W.copy()%m
    R=np.eye(len(W),dtype='int64')
    for i in range(len(W)):
        j=np.flatnonzero(A[i:,i]%2)[0]+i
        for X in (A,R):X[[i,j]]=X[[j,i]]
        q=pow(int(A[i,i]),-1,m)
        v=A[:,i:i+1].copy();v[i]=0
        for X in (A,R):
            X[i]=X[i]*q%m
            X[:]=(X-v@X[i:i+1])%m
    assert np.array_equal(A,np.eye(len(W)))
    return R

def host(n):
    a=n.bit_length()-1
    m=8<<a
    S,T=advanced(n)
    Y,G=slow(n,a+6)
    D=Y[:,::2]%m;U=S[:,:n]
    def cuts(X):
        return np.vstack([np.diff(X,axis=0),X[-1:]])
    k=np.arange(1,n+1)[:,None]
    weights=k&-k
    assert not np.any(cuts(D)%weights)
    L=inverse(cuts(D)//weights,m)
    # D Z = 2^a U. Use enough digits to check the divided output.
    Z=L@((2**a)*cuts(U)//weights)%m
    assert not np.any((D@Z-2**a*U)%m)
    f=Y@G
    assert not np.any(f%8) and not np.any(f@G%64)
    assert not np.any((f[:,::2]//8@Z-2**a*T[:,:n])%m)
    assert len(smith(U,2))==n
    # Different coordinates on I. Compare the augmented modules.
    A=np.vstack([S,T]);B=np.vstack([Y[:,1::2],f[:,1::2]//8])
    assert smith(A,8)==smith(np.hstack([A,B]),8)

def verify():
    for n in range(3,112):
        if n%4==0:continue
        g=list(generate(n,3))
        r8,r4=[list(run(g,3,m)) for m in (8,4)]
        assert r8[-1][2]-r4[-1][2]==2*n-1
        if n>=81:
            for seq,delta in [(r8,176 if n%2 else 160),(r4,112 if n%2 else 96)]:
                assert seq[24][0]==seq[56][0]
                assert seq[56][1]-seq[24][1]==delta
            print(n,r8[-1][2],r4[-1][2],flush=True)
        if n<=25:host(n)
    print('Odd and twice-odd slow basis, full rank loop and direct host comparison passed')
if __name__=='__main__':verify()
