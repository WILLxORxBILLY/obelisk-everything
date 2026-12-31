"""Finite independent replays, run from this directory."""
from math import factorial as fac, prod, comb, perm
from fractions import Fraction as F
from itertools import combinations,permutations,product
from pathlib import Path
from collections import Counter
import json
import numpy as np
import sympy as sy
assert __debug__
# Recurrence and directed windows against exact fractions.
cert=json.loads(Path('window.json').read_text())
for n in [64,128,256]:
    c=F(cert['c'][0])
    a=b=F(0)
    for j in range(n+1):
        q=sum((-1)**k*comb(j,k)*perm(n-j+k,k)*n**(j-k) for k in range(j+1))
        v=F(perm(n,j)*q,perm(2*n,j))**2*c**(2*j)/(fac(j)*n**j)
        if 10*j<3*n:a+=v
        else:b+=v
    z=cert['cases'][str(n)]['samples']['0']
    for name,k in [('low',a),('high',b)]:
        assert F(z[name][0])<=k<=F(z[name][1])
    for name,k in [('endpoint',1/(a+b)),('low_cos',a/(a+b))]:
        assert F(z[name][0])**2<=k<=F(z[name][1])**2
print('direct alternating rational windows 64,128,256 at lower c bracket')
def partitions(n,m):
    if not n:
        yield ()
    for i in range(min(m,n),0,-1):
        for tail in partitions(n-i,i): yield (i,)+tail
# Slot filters via cycle moments. Lists of all movement-bounded conjugacy classes.
for r in range(1,7):
    n=2*r+3
    rows=[Counter(p) for j in range(r+1) for p in partitions(j,j)]
    goal=sy.Matrix([sy.Rational(1,prod(i**a for i,a in v.items())) for v in rows])
    for k in (2*r-1,2*r):
        nodes=[Counter(p)for p in partitions(n,n) if n-p.count(1)<=k]
        A=sy.Matrix([[prod(perm(c[i],a)for i,a in v.items())for c in nodes]for v in rows])
        assert (A.rank()==A.row_join(goal).rank())==(k==2*r)
        if k==2*r:assert A.rank()==len(rows)
    print('filter',r,'minimum movement',2*r,'moment rows',len(rows))
for n in range(2,17):
    for j in range(1,n+1):
        for s in range(1,j+1):
            a,q=divmod(j,s)
            denom=fac(a)**s*(a+1)**q
            assert denom==min(prod(map(fac,p)) for p in partitions(j,j)if len(p)==s)
            assert F(comb(n-s,n-j),comb(n,j))==F(perm(j,s),perm(n,s))
print('all occupation minima and survival ratios through N=16')
# For each alternating square, 2W is its symmetric lift. Scale step by 4.
for n in range(3,17):
    squares=list(combinations(range(1,n),2))
    A=np.zeros((len(squares),n,n),np.int64)
    for i,(a,b) in enumerate(squares):
        A[i,a-1:a+1,b-1:b+1]=[[1,-1],[-1,1]]
    W=A+A.transpose(0,2,1)
    D=np.diag([-1]+[-2]*(n-2)+[-1])+np.eye(n,k=1,dtype=np.int64)+np.eye(n,k=-1,dtype=np.int64)
    for t in range(n-1):
        y=W.cumsum(1).cumsum(2).diagonal(axis1=1,axis2=2)
        for i,(a,b) in enumerate(squares):
            if b-a>t: assert not y[i].any()
            if b-a==t:
                assert list(y[i])==[2*comb(t,k-a) if a<=k<=b else 0 for k in range(1,n+1)]
        W=4*W+D@W+W@D
print('all first-arrival traces n=3..16')
# Re-evaluate native tick bits from full nonnegative preparations.
out=[]
for a,k in [(1,0),(1,1),(0,0),(0,1)]:
    V=np.zeros((4,4),np.int64)
    V[a:a+2,2:]=[[1-k,k],[k,1-k]]
    W=V+V.T
    D=np.diag([-1,-2,-2,-1])+np.eye(4,k=1,dtype=np.int64)+np.eye(4,k=-1,dtype=np.int64)
    W=4*W+D@W+W@D
    bit1=int(W[:2,:2].sum()>0)
    W=4*W+D@W+W@D
    out.append((a,bit1,int(W[0,0]>0),1-k))
for name,values in zip(['row','tick1','tick2','aligned'],zip(*out)):
    assert 'read '+name+' = '+str(list(values)).replace(' ','') in Path('Delay.obl').read_text()
print('native data recomputed from tick law')
# Two-mode complex integer inputs in the Wilson identity, exact in Z[i].
for n in range(1,5):
    A=[[complex((i*j+i+1)%4-1,(i+j)%3-1)for j in range(n)]for i in range(n)]
    E=range(n)
    for j in range(n+1):
        sigma=sum(prod(A[i][k]for i,k in zip(I,J))for I in combinations(E,j)for J in permutations(E,j))
        # Constant term of S^j D_j before division by j!
        moment=0j
        for edges in product(list(product(E,E)),repeat=j):
            if len(set(i for i,k in edges))==len(set(k for i,k in edges))==j:
                moment+=prod(A[i][k]for i,k in edges)
        assert moment==fac(j)*sigma
print('Wilson constant terms all orders n=1..4')
# Independent periodic trapezoid quadrature, two-by-two bigon array.
N=64
u=np.exp(2j*np.pi*np.arange(N)/N)
x,y,z=u[:,None,None],u[None,:,None],u[None,None,:]
A=np.array([[1+1j,-1],[2,1j]],complex)
S=x*(A[0,0]*z.conj()+A[0,1])+y*(A[1,0]*z.conj()+A[1,1])
for s in (.25,.5,1):
    p=np.exp(2*s*S.real);Z=p.mean()
    D=1+(x.conj()+y.conj())*(z+1)/(4*s)+(x*y).conj()*z/(12*s*s)
    K=1+4/(4*s)**2+1/(12*s*s)**2
    W=Z*np.exp(-s*S.conj())*D
    target=1+A.sum()/4+(A[0,0]*A[1,1]+A[0,1]*A[1,0])/12
    assert abs((p*W).mean()/Z-target)<1.e-10
    assert abs((p*abs(W)**2).mean()/Z-Z*K)<1.e-9
print('Wilson complex mean and second moment, numerical 64^3 phase grids at three couplings')
