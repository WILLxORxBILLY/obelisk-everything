"""Exact period certificate for the normalized slow readings. See PERIOD.md."""
import numpy as np
from wedge import slow, smith
from math import comb

def panels(n,prec=3,with_generator=False):
    mod=2**(prec+1)
    def sheet(flip):
        r=np.arange(n)*2+1
        k=np.arange(1,n)
        if flip:r=r[::-1];k=k[::-1]
        E=np.eye(n,dtype='int64')
        diff=E[1:]-E[:-1]
        H=(-diff.T*(2*k)@diff)*np.array([pow(int(z),-1,mod) for z in r])[:,None]%mod
        P=np.zeros_like(E)
        for turn in range(prec+2):
            A=E
            M=np.zeros_like(E);F=np.zeros_like(E);S=np.zeros_like(E)
            for l in range(prec+1):
                c=np.array([comb(j+l,2*l)%mod for j in range(n)])
                b=c.cumsum()%mod
                M+=(r*(2*b-c))[:,None]*A
                F-=(diff.T*(k*b[:-1]))@(A[1:]-A[:-1])
                S+=(np.diag(r*b)+np.triu(c[:,None]*r,1))@A
                A=(A@(4*P)-H@A)%mod
            P=(P+F-M@P)%mod
        assert not np.any((F-M@P)%mod)
        if flip:S=S[::-1,::-1];P=P[::-1,::-1]
        T=S@P%mod
        assert not np.any(T%2)
        return S%(mod//2),T//2,P
    S,T,P=sheet(False)
    U,V,Q=sheet(True)
    if with_generator:return np.hstack([S,U]),np.hstack([T,V]),4*np.block([[P,0*P],[0*P,Q]])
    return np.hstack([S,U]),np.hstack([T,V])

def howell(rows,m):
    # Keep the multiple killing each nonunit pivot. It can constrain later columns.
    piv={}
    for vec in rows:
        while True:
            i=next((i for i,x in enumerate(vec) if x),None)
            if i is None:break
            a=vec[i];q=a&-a
            if i in piv and piv[i][i]<=q:
                f=a//piv[i][i]
                vec=tuple((x-f*y)%m for x,y in zip(vec,piv[i]))
            else:
                z=pow(a//q,-1,m)
                b=tuple(z*x%m for x in vec)
                old=piv.get(i)
                piv[i]=b
                if old:vec=old
                elif q>1:vec=tuple((m//q*x)%m for x in b)
                else:break
    out=[]
    for i in sorted(piv,reverse=True):
        b=piv[i]
        for j in sorted(piv):
            if j>i and b[j]>=piv[j][j]:
                f=b[j]//piv[j][j]
                b=tuple((x-f*y)%m for x,y in zip(b,piv[j]))
        piv[i]=b
        out.append(b)
    return tuple(reversed(out))

def generators(n,r):
    # First 2*(2*w+v+1) slots are moving, last 2*v are fixed boundary slots.
    S,T=panels(n,r)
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

def run(gen,r,mod):
    # Project out two expired coordinates. The remaining basis generates
    # the conditional subgroup for both expired coordinates fixed to zero.
    w=r+1;v=2*r+1
    h=()
    a=0
    for u in gen:
        b=howell(list(h)+[tuple(x%mod for x in y) for y in u],mod)
        h=[]
        for row in b:
            i=next(i for i,x in enumerate(row) if x)
            if i<2:
                a+=(mod//row[i]).bit_length()-1
            else:h.append(row[2:-2*v]+(0,0)+row[-2*v:])
        h=tuple(h)
        yield h,a,a+sum((mod//next(x for x in row if x)).bit_length()-1 for row in h)

def loss(n):
    assert n>=3 and n%2
    return (n+1)//8 if n!=7 else 0

def verify():
    for n in range(3,113,2):
        g=list(generators(n,3))
        r8,r4=[list(run(g,3,m)) for m in (8,4)]
        assert r8[-1][2]-r4[-1][2]==2*n-1-loss(n)
        if n>=81:
            # At 25 processed rings loop back after 32, identically for every
            # extension n+32k by the locality and periodicity proof.
            assert g[25:25+min(n-57-13,32)]==g[57:57+min(n-57-13,32)]
            for seq,delta in [(r8,152),(r4,92)]:
                assert seq[24][0]==seq[56][0]
                assert seq[56][1]-seq[24][1]==delta
        if n<=23:
            S,T=panels(n)
            B,G=slow(n,9)
            A=np.vstack([S,T])
            C=np.vstack([B,B@G//8])
            assert smith(np.hstack([A,C]),8)==smith(A,8)==smith(C,8)
            for seq,m in [(r4,4),(r8,8)]:
                assert seq[-1][-1]==sum(m.bit_length()-1-v for v in smith(C,m))
    print('Order n+1 slow test: complete 32-ring loop, log increments 152 and 92')

if __name__=='__main__':verify()
