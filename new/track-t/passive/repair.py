"""Cross-check the new finite windows, scaled exterior cuts and sharp binary witness."""
from wedge import H,slow,smith,np
from period import panels
from scipy.sparse import csr_matrix
from math import gcd,isqrt
from pathlib import Path
import json
here=Path(__file__).resolve().parent

def params(n):
    a=(n&-n).bit_length()-1
    s=[gcd(2*i+1,n)//2 for i in range(n)]
    odd=n>>a
    h=(n.bit_length()-1)//2+1
    if n%2:
        parts=[d for d in range(1,isqrt(n)+1) if n%d==0 and gcd(d,n//d)==1]
        j=max(parts)//2
        prime=sum(s)==n//2
        r=0 if prime else 1 if j==0 else j+2
        order=n+2+r
        assert j<=(isqrt(n)-1)//2
    else:
        j=max(min(s[i^1],s[(i+1)^1]) for i in range(n-1))
        r=min(2+(odd//2)*((a+5)//3),max(8,j+4))
        q=1 if a==1 else next(s for s in range(a+6) if 2*s+(s+1)//2>=a+5)
        order=n+1+r+q
        assert j<=isqrt(3*n)//2
    return dict(fast=n-1+r,extra=r,h=h,short=order,pair=j)

def slowcuts(n):
    r=n.bit_length()+1
    S=panels(n,r)[0][:,:n]
    W=np.vstack([np.diff(S,axis=0),S[-1]])
    X=np.vstack([np.eye(n,dtype='int64'),np.zeros(n,dtype='int64')])
    J=X.copy()
    for i in range(0,n-1,2):J[[i,i+1]]=X[[i+1,i]]
    for k in range(1,n+1):
        R=X if k%2 else J
        assert not np.any((W[k-1]-k*(R[k-1]+R[k]))%(2*(k&-k)))
    v=sorted((k&-k).bit_length()-1 for k in range(1,n+1))
    assert smith(S,2**r)==v
    if n<=17:
        B,_=slow(n,r+1)
        assert smith(B[:,::2],2**r)==v

def raw(n):
    a=(n&-n).bit_length()-1
    mod=2**(a+3);h=H.Cone3D(n)
    N=len(h.sites)
    C=np.zeros((N,N),dtype='int64');Y=np.zeros((n,N),dtype='int64')
    idx={v:i for i,v in enumerate(h.sites)}
    offs=[j for j,(_,i,k) in enumerate(h.sites) if i!=k]
    for u,i in idx.items():
        for b in u[1:]:Y[b,i]+=int(4*n*h.vol[u])
    assert not np.any(Y%2)
    Y//=2
    for (u,v),f in h.links.items():
        for x,y in [(u,v),(v,u)]:
            z=f/h.vol[x];p=z.numerator*pow(z.denominator,-1,mod)%mod
            C[idx[x],idx[y]]+=p
            C[idx[x],idx[x]]-=p
    C=csr_matrix(C%mod)
    P=np.eye(N,dtype='int64')[:,offs]
    for _ in range(a+3):P=C@P%mod
    return C,Y,P,mod

def host(n):
    C,Y,P,mod=raw(n)
    N=n*(n-1)
    t=sum(gcd(2*i+1,n)//2 for i in range(n))
    b=n//(n&-n)
    F=params(n)['fast']
    rows=[]
    for j in range(F+1):
        rows.append((Y@P)%mod)
        P=C@P%mod
    W=np.vstack(rows)
    values=smith(W,mod)
    assert len(values)==N
    assert values.count(0)==N-t+b//2
    if n%2:assert all(v in (0,2) for v in values)
    if n==25:assert len(smith(W[:-n],8))==N-1
    if b==1:assert len(smith(W[:-n],2))<N
    # One more block cannot lower the row-lattice index.
    if n<=16:assert smith(np.vstack([W,Y@P%mod]),mod)==values
    print(n,'fast through',F,'nonunits',[i for i in values if i],flush=True)

def binary_witness(n):
    # Construct each row on its two paths by the first K prescribed sums.
    from lift import paths,obs,solve
    K=n-1
    data=np.zeros((n,n),dtype='int64')
    for i in range(n):
        u=solve(obs(paths(n,i),K))[:,0]
        data[i,:i]=u[:i];data[i,i+1:]=u[i:][::-1]
    assert np.all(data.sum(axis=0)%2==1)
    assert np.all(data.sum(axis=1)%2==1)
    for k in range(n+2):
        y=(data.sum(axis=0)+data.sum(axis=1))%2
        assert bool(y.any())==(k==n+1)
        data=(np.c_[data[:,0],data[:,:-1]]+np.c_[data[:,1:],data[:,-1]])%2
        np.fill_diagonal(data,0)

if __name__=='__main__':
    for n in range(3,55):slowcuts(n)
    for n in [4,8,16,32,64]:binary_witness(n)
    for n in [4,6,8,9,10,12,14,15,16,21,25,27]:host(n)
    print('Scaled cuts, binary last witnesses and host windows verified')
