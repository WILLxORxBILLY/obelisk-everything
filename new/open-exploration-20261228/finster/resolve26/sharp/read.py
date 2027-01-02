"""Exact controls for Report 173. No product root solver or numerical optimizer."""
from itertools import product
from fractions import Fraction as Q
from sympy import I,eye,Matrix,kronecker_product
import csv
assert __debug__
b=Q(7,50)
c=1-b
def mean(a):return sum(a)/Q(len(a))
def check(r,ph,D):
    m=mean(r)
    h=mean([a*x for a,x in zip(r,ph)])
    if h<0:ph=[-x for x in ph]; h=-h
    A=mean(ph)
    V=mean([(x-m)**2 for x in r])
    p=mean([(x*x+D)*y-2*h*x for x,y in zip(r,ph)])
    assert V-h*h+2*m*h*A==mean([(x-m-h*y)**2+h*h*(1-y*y)for x,y in zip(r,ph)])
    assert V-h*h+D-p-D*(1-A)-A*(m-h)**2==mean([(1-y)*(x-(m-h))**2 for x,y in zip(r,ph)])
    assert V>=h*h-D-max(0,-p)
    return m,h,V,p
for a in product(range(4),repeat=4):
    r=[Q(x*x)for x in a];D=Q(a[0]*a[1]*a[2]*a[3])
    for ph in product([-1,1],repeat=4):
        m,h,V,p=check(r,ph,D)
        assert 3*V>=m*m-D
for x,y in product(range(1,6),repeat=2):
    for s,t in product([Q(-1),Q(-3,5),Q(0),Q(5,13),Q(1)],repeat=2):
        check(list(map(Q,[x,x,y,y])),[s,s,t,t],Q(x*y))
print('Two square decompositions, 4096 signed and 625 conjugate checks')
with open('pencil.csv','w')as f:
    o=csv.writer(f,lineterminator='\n')
    o.writerow(['ratio','cap','payment','true'])
    for i in range(101):
        z=Q(i,100)
        a=4/(2-z)
        lam=[a,a,-a*z,Q(0)]
        assert sum(lam)==4
        r=[x*x for x in lam]
        m,h,V,p=check(r,[1,1,1,0],0)
        E=mean([abs(x*x-2*h*x)for x in r])
        assert E==-p and E==a**4*z*z*(4-z*z)/8
        C=b*m*m+c*V
        assert C==h*h-c*E
        assert (E*3==2*h*h)==(i==100)
        o.writerow([z,E/(h*h),C/(h*h),C])
print('101 exact singular self products and matching scalar envelope')
# Literal signed two-qubit operators. Verify all traces and commutation classes.
pa=[eye(2),Matrix([[0,1],[1,0]]), Matrix([[0,-I],[I,0]]),Matrix.diag(1,-1)]
F=[t*kronecker_product(i,j)for i in pa for j in pa for t in [1,-1] if (i,j)!=(pa[0],pa[0])]
assert len(F)==30
T=Q();L=Q();counts=[0]*4
for u in F:
    assert u.H==u and u*u==eye(4) and u.trace()==0
    row=[0]*4
    for v in F:
        if u==v:k=0
        elif u==-v:k=1
        else:
            assert (u*v).trace()==0
            k=2 if u*v==-v*u else 3
            if k==3:assert u*v==v*u
        row[k]+=1;counts[k]+=1
        # The moduli have means 3,1,1,2 and second moments 17,1,1,9.
        T+=c*[17,1,1,9][k]-(c-b)*[3,1,1,2][k]**2
        L+=b+[8,0,0,0][k]
    assert row==[1,1,16,12]
assert L/900<Q(47,50)<T/900 and L/900==Q(61,150)
print('Ordered products',counts,'envelope',L/900,'true',T/900)
from itertools import combinations_with_replacement
n=0
for a in combinations_with_replacement(range(1,16),4):
    r=[Q(i*i) for i in a]
    D=Q(a[0]*a[1]*a[2]*a[3])
    m=mean(r)
    V=mean([(x-m)**2 for x in r])
    for signs in [(1,1,1,1),(-1,1,1,1),(-1,-1,1,1)]:
        h=mean([x*y for x,y in zip(r,signs)])
        L=h*h-D
        if L<=V:continue
        alpha=r[0]/r[-1]
        assert alpha>=D**2/(4*(3*h*h-2*D)**2)
        U=mean([max(0,2*h*x-D-x*x) for x in r])
        W=mean([max(0,x*x+D-2*h*x) for x in r])
        assert W>=alpha*U
        e=mean([abs(x*x+D-2*h*x*y) for x,y in zip(r,signs)])
        t=min(1,L/D)
        if L>D:alpha=D**2/(4*(3*h*h-2*D)**2)
        assert L-V<=(1-2*alpha/((1+alpha)*(1+t)))*e
        n+=1
assert n>100
print('Positive determinant loss tests',n)
