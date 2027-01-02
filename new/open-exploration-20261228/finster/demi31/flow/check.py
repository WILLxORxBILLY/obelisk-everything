"""Exact radial construction and capacity controls."""
from itertools import combinations,product
from fractions import Fraction as Q
import sympy as s
assert __debug__
r=s.Symbol('a')
beta=s.Rational(7,50)
target=s.Rational(47,50)
for name,D in [('W',list(range(10))),('D',[i for i in range(32) if i.bit_count()%2==0])]:
    n=len(D)
    def edge(i,j):return (i^j).bit_count()==2 if n==16 else i//2!=j//2
    degree=10 if n==16 else 8
    for k in range(1,6):
        cl=[B for B in combinations(D,k) if all(edge(i,j) for i,j in combinations(B,2))]
        freq=lambda i,j:Q(sum(i in b and j in b for b in cl)*n,k*len(cl))
        assert all(freq(i,i)==1 for i in D)
        assert all(freq(i,j)==Q(k-1,degree)*int(edge(i,j)) for i,j in combinations(D,2))
        print(name,k,'cliques',len(cl))
    ai=s.Rational(2) if n==10 else s.Rational(5,2)
    for k in range(1,1+(4 if n==16 else 3)):
        delta=beta*(r-1)**2+4*k*r/n-target
        assert s.diff(delta,r).subs(r,1)>0
        if delta.subs(r,1)<0:
            assert s.Poly(delta,r).count_roots(1,ai)==1
            print(name,'sign starts k',k,s.factor(delta))
        else:print(name,'sign k',k,'entire')
    for l,h in ([(1,s.Rational(5,4)),(s.Rational(5,4),ai)] if n==16 else [(1,ai)]):
        u=(s.Rational(24,25) if n==16 else 1)*r*(ai-r)
        v=s.Rational(16,25)*r*(h-r) if h==s.Rational(5,4) else 0*r
        row=4*r+degree*u+(n-1-degree)*v
        price=beta*(r-1)**2+row/n
        for x in [l,h]:
            assert 0<=v.subs(r,x)<=u.subs(r,x)
            assert 4*x<=row.subs(r,x)<=4*x*5
            assert price.subs(r,x)>=target
            assert (price.subs(r,x)==target)==(x==ai)
        assert s.diff(price,r,2)<0 and s.diff(s.cancel(row/r),r,2)==0
        print(name,'exact ratio',l,h,s.factor(row/(4*r)))
V=list(product(range(5),range(2),range(2)))
blocks=[[(i,b,0),(i,b,1),y] for i in range(5) for b in range(2) for y in V if y[0]!=i]
for i,j in product(V,repeat=2):
    count=sum(i in b and j in b for b in blocks)
    assert count==(24 if i==j else 16 if i[:2]==j[:2] else 2 if i[0]!=j[0] else 0)
print('twins plus outsider',len(blocks),'diagonal 24, twin 16, cross 2')
print('radial coverage and rank-one block arithmetic PASS')
