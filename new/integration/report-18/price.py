"""Exact dimension law, independently checked construction and joint references."""
from fractions import Fraction as Q
from functools import lru_cache
from math import ceil,floor
from echo import save
import sympy as sp
from sympy import eye,zeros,sqrt,Rational as R
@lru_cache(None)
def cover(N,b,h):
    assert N%2==0 and 1<=h<=N*b//2
    if h<=b:return Q(N)
    c=h-b;k=N*c
    if k<=h:return Q(N-1)
    if k>=2*h:return Q(N*b,h)
    a=cover(N,c,k-h)
    return N-a/(a-1)
def widths(m,b,e):
    assert 0<=e<=Q(1,2)
    if e==Q(1,2):return [m*b]*3
    h=max([0]+[h for h in range(1,m*b+1)if e*cover(2*m,b,h)>=1])
    k=1//(2-4*e)
    clean=(4*b if k==0 else 2*b+(b+k-1)//k) if m==2 else None
    return [2*m*b,2*m*b-h,clean]
def build(N,b,h):
    # Return N blocks of b columns summing in outer product to I_h,
    # with block norm squared bounded by 1/A. No floating point.
    e=R(1)/R(cover(N,b,h))
    if h<=b:
        z=eye(h).row_join(zeros(h,b-h))/sqrt(N)
        blocks=[z]*N
    else:
        c=h-b;k=N*c
        if k<=h:
            R0=[eye(h)[:,j*c:(j+1)*c] for j in range(N)]
        elif k<2*h:
            U=sp.Matrix.hstack(*build(N,c,k-h))
            J=eye(k)-U.T*U
            # Work inside the range of J via an orthonormal chart.
            H=sp.Matrix.hstack(*sp.GramSchmidt(J.columnspace(),True))
            R0=[H.T[:,j*c:(j+1)*c] for j in range(N)]
        else:
            cols=[];w=[R(k,h)]*h
            for i in range(h):
                while w[i]>=1:
                    cols.append(eye(h)[:,i]);w[i]-=1
                if w[i]:
                    f=w[i]/2
                    for sign in (1,-1):cols.append(sqrt(f)*eye(h)[:,i]+sign*sqrt(1-f)*eye(h)[:,i+1])
                    w[i+1]-=2-w[i]
            assert len(cols)==k
            R0=[sp.Matrix.hstack(*cols[j::N]) for j in range(N)]
        P=[eye(h)-X*(X.T*X).inv()*X.T for X in R0]
        S=sum(P,zeros(h))
        # Whitening by triangular congruence
        Z=S.cholesky().inv()
        blocks=[(Z*sp.Matrix.hstack(*sp.GramSchmidt(x.columnspace(),True))).applyfunc(sp.simplify) for x in P]
    assert sum((x*x.T for x in blocks),zeros(h)).applyfunc(sp.simplify)==eye(h)
    assert all(x.shape==(h,b) and (e*eye(b)-x.T*x).applyfunc(sp.simplify).is_positive_semidefinite for x in blocks)
    return blocks

def testdevice(V,E,b,e,clean):
    # V[sign][command] embeds arbitrary payload, E is wrong for plus
    d=E.rows
    assert E.is_diagonal() and all(0<=v<=1 for v in E.diagonal())
    for s,t in enumerate(V):
        X=t[0].row_join(t[1])
        assert X.T*X==eye(2*b)
        for U in t:
            assert U.T*(eye(d)-E if s else E)*U==e*eye(b)
    Z=sum(V[0]+V[1],zeros(d,b))/4
    A=Z.T*Z
    assert (A==eye(b)/2)==clean
    return [[str(a) for a in row]for row in A.tolist()]
def small():
    V=[];q=eye(8)
    for j in [0,1]:
        base=2*j
        p=2-base
        sector=[]
        for k in [0,1]:
            cols=[q[:,base+1-k]]+[(q[:,p+i]+(-1)**k*q[:,4+base+i])/sqrt(2)for i in [0,1]]
            sector.append(sp.Matrix.hstack(*cols))
        V.append(sector)
    E=sp.diag(R(1,3),R(1,3),R(2,3),R(2,3),0,0,1,1)
    return testdevice(V,E,3,R(1,3),False)
def link(b):
    q=eye(2*b+1);Z=q[:,:b]
    # private minus, b-1 links, private plus
    W=[q[:,b+1:],q[:,b:b+b]]
    E=sp.diag(*([R(2*i+1,2*b)for i in range(b)]+[1-R(i,b)for i in range(b+1)]))
    V=[[(Z+y*w)/sqrt(2)for y in (1,-1)]for w in W]
    return testdevice(V,E,b,R(1,2)-R(1,4*b),True)

def audit():
    cases=[(2,1,1),(4,3,4),(4,3,5),(4,3,6),(4,5,6),(4,5,8),(4,5,9),(6,2,5),(6,2,6),(8,1,3)]
    for args in cases:build(*args)
    print('Exact Gram constructions passed',cases,flush=True)
    assert widths(2,3,Q(1,3))==[12,8,9]
    assert widths(2,3,Q(1,6))==[12,12,12]
    A=small()
    for b in range(1,13):link(b)
    print('8-dimensional residual survival matrix',A,'and 12 interlacing chains verified')
    prices=[];count=0
    for m in range(1,9):
        for b in range(1,25):
            row=[1/cover(2*m,b,h) for h in range(1,m*b+1)]
            assert sorted(row)==row and row[0]==Q(1,2*m)
            if b==1:assert row==[Q(h,2*m) for h in range(1,m+1)]
            assert all(e>=Q(h,2*m*b) for h,e in enumerate(row,1))
            count+=len(row)
            if m==2:
                for e in set(row)|{Q(1,2)-Q(1,4*k)for k in range(1,b+1)}:
                    c,d,z=widths(m,b,e);assert d<=z<=c
                    if e<Q(1,2):
                        r=z-2*b
                        assert Q(1,2)-Q(1,4*ceil(b/r))<=e
                        if r>1:assert Q(1,2)-Q(1,4*ceil(b/(r-1)))>e
            prices.append([m,b,list(map(str,row))])
    print('Rational saving thresholds',count)
    return dict(prices=prices,explicit=cases,small=A)
if __name__=='__main__':save('price',audit())
