"""Mixed bracket on the entire jet space. Python integers throughout."""
from itertools import product, permutations
import numpy as np
from test_radial import jets
from pivot import coefficient


def check(bits, n, fault=0):
    d=len(bits)-2
    indices=list(jets(d,n))
    addr={v:k for k,v in enumerate(indices)}
    sites=range(d+1)
    I=np.eye(len(indices),dtype=object)
    E=[]
    for i in sites:
        E.append(np.diag(np.array([1+bits[i+1]-bits[i]+5*(m[i+1]-m[i])
                                   for m in ((0,*v,0) for v in indices)],dtype=object)))
    R={}
    for i,j in permutations(sites,2):
        l,h=sorted((i,j))
        r=I.copy() if i>j else 0*I
        for a,v in enumerate(indices):
            for p in range(1,1+(n-sum(v))//(h-l)):
                k=addr[v[:l]+tuple(x+p for x in v[l:h])+v[h:]]
                r[k,a]=1 if i>j else -1
        R[i,j]=r
    A,C=[],[]
    for j in sites:
        a=E[j]@E[j]-3*E[j]+2*I
        c=-a
        for k in sites:
            if k==j:continue
            r=R[j,k]
            a=a+2*r@r-2*r@E[k]
            c=c+r@E[k]@E[j]-r@r@E[j]-(2+fault)*r@r@r+(r+r@r)@E[k]
        A.append(a)
        C.append(c)
    for i,j in permutations(sites,2):
        r,s=R[i,j],R[j,i]
        rhs=30*(r@r-r)@C[j]+(10*(s@s-s)@E[j]+20*s@s@s-10*(s+s@s))@A[i]-30*r@r@s@A[j]
        if not np.array_equal(A[i]@C[j]-C[j]@A[i],rhs):return False
    if not bits[0] and not bits[-1] and not any(x*y for x,y in zip(bits,bits[1:])):
        S=frozenset(i for i,b in enumerate(bits[1:-1]) if b)
        f=np.array([coefficient(S,m) for m in indices],dtype=object)
        assert all(not (a@f).any() for a in A+C)
        assert all(sum(a[k,k]!=0 for a in A)>=2 for k in range(1,len(indices)))
    return True


if __name__=='__main__':
    assert not check((0,0,0,0),2,1)
    for b in product(range(2),repeat=5):assert check(b,3)
    for b in product(range(2),repeat=8):assert check(b,1)
    print('Mixed Euler bracket on 32 degree-three and 256 degree-one jet spaces, all ordered pairs. Bad cubic pole rejected.')
