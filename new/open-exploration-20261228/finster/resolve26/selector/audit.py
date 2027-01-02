"""Recompute 172 price differences directly from all ordered pairs of actual sites."""
from fractions import Fraction as Q
from itertools import product
from math import prod
assert __debug__
def dot(u,v):return Q(sum(a*b for a,b in zip(u,v)),2)
W=[tuple(s*2*(i==j)for i in range(5)) for j in range(5) for s in [1,-1]]
D=[s for s in product([1,-1],repeat=5) if prod(s)==1]
c=Q(47,50)
def cost(U,t,p):
    assert sum(x*y for x,y in zip(t,p))==1
    E=Q()
    for i,u in enumerate(U):
        for j,v in enumerate(U):
            det=(dot(u,u)-1)*(dot(v,v)-1)
            pair=Q(7,50)*det+max(0,(1+dot(u,v))**2-det)
            E+=pair*p[i]*p[j]*t[i]**2*t[j]**2
    return E
for h in range(15,19):
    N=7**h
    rows=[]
    for U in [W,D]:
        k=len(U)
        alpha=4*dot(U[0],U[0])
        b,r=divmod((N-1)//3,k)
        p=[Q(3*b+1,N)]+[Q(3*b+3*(j<r),N) for j in range(k-1)]
        V=sum(x*x for x in p)-Q(1,k)
        fixed=N*N*(cost(U,[1]*k,p)-c)
        assert fixed==N*N*alpha*V
        t=[1-alpha*(x-Q(1,k)-V)/(c+2*alpha/k) for x in p]
        var=N*N*(cost(U,t,p)-c)
        assert abs(var-fixed*c/(c+2*alpha/k))<Q(10**9,N)
        assert 0<var<fixed
        rows.append((fixed,var))
    assert (rows[0][0]>rows[1][0])==(h in [15,18])
    assert (rows[0][1]>rows[1][1])==(h==18)
    assert min(abs(a-b)for a,b in zip(*rows))>1
print('Direct ordered products, fixed and trial mean traces verified at lengths 15 to 18')
