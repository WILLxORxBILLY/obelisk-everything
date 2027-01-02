"""Continuation across the zero depth. Finite identities from MIRROR.md."""
from scipy.sparse import csr_matrix
from slowbasis import advanced,panels,np,comb
def bar(n,p=6,t=None):
    if t==None:t=n
    mod=2**(p+1)
    r=np.arange(n)*2+1
    k=np.arange(1,n)
    E=np.eye(n,dtype='int64')
    diff=E[1:]-E[:-1]
    H=(-diff.T*(2*k)@diff)*np.array([pow(int(z),-1,mod) for z in r])[:,None]%mod
    H=csr_matrix(H)
    P=np.zeros_like(E)
    def bin(x,k):return comb(x,k) if x>=0 else (-1)**k*comb(k-x-1,k)
    for turn in range(p+2):
        G=csr_matrix(4*P)
        A=E
        M=np.zeros_like(E);F=np.zeros_like(E);S=np.zeros_like(E)
        for l in range(p+1):
            c=np.array([bin(j+l-t,2*l)%mod for j in range(n)])
            b=np.array([bin(j+l+1-t,2*l+1)%mod for j in range(n)])
            M+=(r*(2*b-c))[:,None]*A
            u=(k*b[:-1])[:,None]*(A[1:]-A[:-1])
            F[:-1]+=u
            F[1:]-=u
            w=r[:,None]*A
            S+=b[:,None]*w
            S[:-1]+=c[:-1,None]*np.cumsum(w[:0:-1],axis=0)[::-1]
            A=(A@G-H@A)%mod
        P=(P+F-csr_matrix(M)@P)%mod
    assert not np.any((F-M@P)%mod)
    T=S@P%mod
    return S%mod,T,P

def stencil(n):
    L=np.zeros((n,n),dtype='int64')
    for i in range(0,n,8):
        b=min(8,n-i)
        M=np.array([list(map(int,row)) for row in
            ['30000000','33320000','21310000','00232000',
             '00023200','00001312','00002333','00000003']])
        if b==4:M[3,3]=1
        L[i:i+b,i:i+b]=M[:b,:b]
    return L

def verify(n):
    L=stencil(n)
    S,T=advanced(n)
    assert not np.any((T[:,:n]-L@S[:,:n])%4)
    t=n%16 or 16
    a=(t&-t).bit_length()-1
    U,V,Q=bar(n,a+2,t)
    S,T,P=bar(n,a+2,0)
    assert not np.any((U-S)%2**a) and not np.any((V-T)%2**a)
    W=((V-T)//2**a-2*L@((U-S)//2**a))*pow(t//(t&-t),-1,8)%8
    J=np.eye(n//2,dtype='int64')
    assert np.array_equal(W%2,J.repeat(2,0).repeat(2,1))
    W[:,1::2]=(W[:,1::2]-W[:,::2])%8
    W[1::2]=(W[1::2]-W[::2])%8
    assert not np.any(W[::2,1::2]%4)
    assert np.array_equal(W[1::2,1::2],4*J[np.arange(n//2)^1])
    if n<=32:
        # Compare the full depth contribution against the original panel.
        h=(n&-n).bit_length()+3
        U,V,Q=bar(n,h,n)
        Y,B,G=panels(n,h,True)
        m=2**h
        assert not np.any((G[n:,n:]-4*Q)%m)
        u=2*np.arange(n)+1
        Z=np.zeros_like(U)
        for l in range(h):
            c=np.array([comb(n-1-j+l,2*l)%m for j in range(n)])
            Z+=c[:,None]*u
            u=(u@(4*Q))%m
        assert not np.any((U+Y[:,n:]-Z)%m)

if __name__=='__main__':
    for n in range(4,265,4):
        verify(n)
        if n%32==0:print(n,flush=True)
    print('All local stencil, paired difference and completion identities passed')
