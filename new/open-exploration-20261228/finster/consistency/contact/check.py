"""Exact sign configurations, algebraic interval and mixed winner exclusions."""
from sympy import Matrix, eye, I, kronecker_product, symbols, Rational as Q
import csv
from itertools import product
i=eye(2)
s=[i,Matrix([[0,1],[1,0]]),Matrix([[0,I],[-I,0]]),Matrix.diag(1,-1)]
p=[kronecker_product(a,b) for a,b in product(s,repeat=2)]
m=sum((a*b for a,b in zip((1,1,1,1,1,1,-1,1,1,1,-1,1,-1,-1,1),p[1:])),0*eye(4))
X=[a*m*a for a in p]
assert len(X)==16
for j,x in enumerate(X):
    assert x==x.H and x.charpoly().all_coeffs()==[1,0,-30,-8,165]
    for k,y in enumerate(X): assert (x*y).trace().expand()==64*(j==k)-4
print('16 Pauli translates, 256 signs and all spectra checked.')
t=symbols('t')
assert ((t**2+2*t-11)*(t+3)*(t-5)).expand()==m.charpoly(t).as_expr()
print(m.charpoly(t).as_expr().factor())
T=Q('.4234');B=Q('3.25');lo=Q('8.29468');hi=Q('8.29469')
a=Q('.2');h=Q('.4')
assert a*a*hi<T and a*h*B<T<a*h*lo and h*h*B>T
w=T/(a*h)-B
with open("mixed.csv","w") as file:
    out=csv.writer(file,lineterminator='\n')
    out.writerow("p,reserve,undiscounted_upper,old_floor_lower,new_floor_lower".split(","))
    for j in range(1,501):
        u=Q(j,1000)
        l=u*a*a
        assert (hi-B)*l<15*w*u*h*h
        R=Q('.0003')+Q('.05')*u*(a*a+h*h-(h-Q('.226'))**2)
        U=hi*l*l+T*u*u*(h*h+2*a*h)
        out.writerow([u,R,U,R-U+(lo-B)*l*l/16,R-U+(lo-B)*l*l/15])
for u in [Q('.08194'),Q('.08195')]:
    l=u*a*a
    R=Q('.0003')+Q('.05')*u*(a*a+h*h-(h-Q('.226'))**2)
    U=lambda k:k*l*l+T*u*u*(h*h+2*a*h)
    assert R-U(lo)+(hi-B)*l*l/16<0
    assert R-U(hi)+(lo-B)*l*l/15>Q(18,10**9)
    G=u*(a+h);F=(R-Q('.0003'))*20
    assert R<min(T*G**2,Q('7.9794')*(l+u*h*h)**2,Q('1.875')*G*F)
    print(u,'certified excess >=',R-U(hi)+(lo-B)*l*l/15)
print('Uniform exclusion by concavity from 0 to 1639/20000.')
