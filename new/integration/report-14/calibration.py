"""Exhaustive checks of the stationary signed access model and joint width."""
import numpy as np
from itertools import combinations
from streams import save
def walsh(X):
    a=X.copy()
    s=1
    while s<X.shape[-1]:
        Y=a.reshape((-1,2,s))
        l=Y[:,0,:].copy()
        Y[:,0,:]+=Y[:,1,:]
        Y[:,1,:]=l-Y[:,1,:]
        s*=2
    return a
def audit(m):
    N=m*(m-1)//2
    h=np.arange(1<<N,dtype=np.int64)
    x=np.arange(1<<m,dtype=np.int64)
    coords=sorted(combinations(range(m),2),key=lambda p:(p[1],p[0]))
    mask=lambda z,i:(z>>i)&1
    # Walsh spectrum over linear parts q. Full rank iff its magnitudes equal 2^(m/2).
    H=np.array([mask(h,i) for i in range(N)]).T
    X=np.array([mask(x,i)*mask(x,j) for i,j in coords])
    Q=(H@X)&1
    W=walsh(1-2*Q)
    ix=(abs(W)==1<<(m//2)).all(axis=1)
    laws=h[ix];L=int(ix.sum()); good=(W[ix]==1<<(m//2))
    C=int(good[0].sum())
    assert np.all(good.sum(axis=1)==C)
    pp=np.array([1-2*(u.bit_count()&1) for u in x[np.newaxis,:].ravel()])
    chars=pp[np.bitwise_and(x[:,None],x)]
    zeros=(C+(good.astype(np.int64)@chars)*(1-2*Q[ix]))//2
    F=int(zeros[0,1])
    assert np.all(zeros[:,1:]==F)
    ac=walsh(walsh(ix.astype(np.int64))**2)//len(ix)
    assert ac.min()>0 and 2*C>2**m
    # The odd restriction determines the missing pivot before the last column is touched.
    s=N-(m-1)
    def policy(restr):
        kernel=[u for u in range(1,1<<(m-1)) if all(
            sum(mask(restr,k)*(mask(u,i) if j==v else mask(u,j) if i==v else 0)
            for k,(i,j) in enumerate(coords[:s]))%2==0 for v in range(m-1))]
        assert len(kernel)==1
        return kernel[0]
    cache={};seen=set()
    for u in map(int,laws):
        first=u%2**s
        if first not in cache:cache[first]=policy(first)
        r=cache[first]
        i=(r&-r).bit_length()-1
        assert ((u>>s)&r).bit_count()%2==1
        k=i+s
        addr=u%2**k+((u>>(k+1))<<k)
        assert addr not in seen
        seen.add(addr)
    # Distinct q suffixes are exactly the successful linear parts.
    depth=N-1+m
    assert 2**(depth-1)<2*F*L<=2**depth
    assert 2**(N-2)<L<=2**(N-1)
    assert (1<<(depth+1))-1 <= L*C*(m+10)
    assert (L,C,F)=={4:(28,10,6),6:(13888,36,20)}[m]
    costs={str(k):[k*v for v in [m+10,22 if m==4 else 25,23 if m==4 else 26,2*(m+10)]]
           for k in [1,2,L*C,2*L*C]}
    save('law'+str(m),dict(L=L,C=C,F=F,count=L*C,orderedPairs=coords,distinctOddRestrictions=len(cache),
            minDifferenceCount=int(ac.min()),adaptive=depth,fixed=depth+1,firstRole=2*F*L,
            nodes=2**(depth+1)-1,addresses=len(seen),costs=costs))
    print(m,'law and plus charts',L*C,'adaptive',depth,'fixed',depth+1,'tree fits even at low positive bias')
if __name__=='__main__':
    for m in [4,6]:audit(m)
