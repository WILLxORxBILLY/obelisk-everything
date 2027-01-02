"""A two-block certificate at prime sizes. No fast Krylov stacks are constructed."""
from pathlib import Path
import sys,json
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
from arena import H,exact,s
import numpy as np
from scipy.sparse import csr_matrix
def smith(M,mod):
    # Partial Smith valuations over Z/(2^p), omitting zero elementary divisors.
    M=M.copy()%mod
    ans=[]
    while M.size and np.any(M):
        f=M&-M
        f[f==0]=mod
        i,j=np.unravel_index(f.argmin(),M.shape)
        q=int(f[i,j])
        ans.append(q.bit_length()-1)
        M[[i,0]]=M[[0,i]]
        M[:,[j,0]]=M[:,[0,j]]
        a=pow(int(M[0,0]//q),-1,mod)
        M=(M[1:,1:]-(M[1:,:1]//q*a%mod)@M[:1,1:])%mod
    return ans

def slow(n,p,fixture=False):
    mod=2**(p+2)
    host=H.Cone3D(n)
    # Use only the original rational host links. Order diagonal first.
    diag=[k for k in host.sites if k[1]==k[2]]
    offs=[k for k in host.sites if k[1]!=k[2]]
    sites=diag+offs
    ix={v:i for i,v in enumerate(sites)}
    d=2*n;N=len(sites)
    assert 4*N*mod**2<2**62
    rows=[];cols=[];values=[]
    for (u,v),g in host.links.items():
        for a,b in ((u,v),(v,u)):
            t=g/host.vol[a]
            rate=t.numerator*pow(t.denominator,-1,mod)%mod
            rows.extend([ix[a],ix[a]])
            cols.extend([ix[b],ix[a]])
            values.extend([rate,-rate])
    M=csr_matrix((np.array(values,dtype='int64'),(rows,cols)),shape=(N,N))
    U=M[:d,:d].toarray();V=M[:d,d:];W=M[d:,:d].toarray();C=M[d:,d:]
    Y=np.zeros((n,N),dtype='int64')
    for k,(_,i,j) in enumerate(sites):
        r=4*n*host.vol[sites[k]]
        assert r.denominator==1
        Y[i,k]+=int(r);Y[j,k]+=int(r)
    assert not np.any(Y%2)
    Y//=2
    if n<=7:
        A,R=exact(host)
        perm=[host.sites.index(t) for t in sites]
        D=s.diag(*[s.Rational(4*n*host.vol[t]) for t in sites])
        B=D.inv()*A.extract(perm,perm)*D
        assert s.Matrix(Y)==R[:,perm]*D
        assert (s.Matrix(M.toarray())-B).applyfunc(lambda t:t.p%mod)==s.zeros(N)
    ii=[];jj=[];vv=[]
    for side,i,_ in diag:
        row=[ix[side,i,j]-d for j in (range(i) if side=='E' else range(i+1,n))]
        for k in row:
            for l in row:
                ii.append(k);jj.append(l)
                vv.append(-min(abs(i-offs[k][2]),abs(i-offs[l][2])))
    D=csr_matrix((np.array(vv,dtype='int64'),(ii,jj)),shape=C.shape)
    X=np.zeros_like(W)
    for _ in range(p+2):
        G=(U+V@X)%mod
        X=(X+D@((X@G-W-C@X)%mod))%mod
    G=(U+V@X)%mod
    assert not np.any((X@G-W-C@X)%mod)
    B=(Y[:,:d]+Y[:,d:]@X)%mod
    assert not np.any(G%2)
    if fixture:return B,G,X,sites
    return B,G

def test(n,p=14):
    B,G=slow(n,p)
    mod=2**p
    T=B[:-1]@G%(2*mod)
    L=np.vstack([B,T])
    a=smith(L,mod)
    for _ in range(n):
        T=T@G%(2*mod)
        if not np.any(T):break
        L=np.vstack([L,T//2])
    b=smith(L,mod)
    ok=len(a)==2*n-1 and a==b[:len(a)]
    print(n,ok,a[-3:],b[-4:],flush=True)
    return dict(n=n,precision=p,low=a,enlarged=b,passes=ok)
if __name__=='__main__':
    out=[test(n) for n in s.primerange(3,54)]
    assert [a["n"] for a in out if not a["passes"]]==[41,43]
    (here/'wedge.json').write_text(json.dumps(out,indent=1)+'\n')
