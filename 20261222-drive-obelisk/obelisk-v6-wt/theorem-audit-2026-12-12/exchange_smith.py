"""Independent exact comparison of signed return, continuation and overlap data."""
from itertools import product
from sympy import Matrix, symbols, ZZ, expand, eye
from sympy.matrices.normalforms import smith_normal_form

a,b,s,t=eye(4).columnspace()
H=Matrix.hstack(s+t,s-t,-a-b,-a+b)
P=Matrix.hstack(b,-a,t,-s)
B=Matrix.hstack(a,H*a,s,H*s)
assert H*H==-2*eye(4) and abs(B.det())==1
def count(z,v):
    return 2*(P*z).dot(v)**2 + (H*P*z).dot(v)**2
def frame(z,v):
    return Matrix.hstack(z,H*z,v,H*v)
def pair(z,v):
    x,y,h,j=B.inv()*z
    m,n,k,l=B.inv()*v
    return x*k-2*y*l-h*m+2*j*n,x*l+y*k-h*n-j*m
z=Matrix(symbols('z:4'))
u=Matrix(symbols('u:4'))
c,d=pair(z,u)
assert expand(count(z,u)-c**2-2*d**2)==0
assert expand(frame(z,u).det()**2-count(z,u)**2)==0
assert expand(count(z,u)+count(z,P*u)-2*z.dot(z)*u.dot(u))==0
v,w=3*s,s-2*H*s
assert v.dot(v)==w.dot(w)==9
assert expand(count(z,v)-count(z,w))==0
assert expand(count(v,z)-count(w,z))==0
print("Exact symbolic identities hold for arbitrary signed z,u, including every count against 3s and s-2Hs.")
for h,g,k,expect,n in [(a,2*H*s,8,[2,4],2),(H*a,2*s,8,[2,2,2],2),(a,v,9,[3,3],3),(a,w,9,[9],3)]:
    M=frame(h,g)
    diag=[abs(int(i)) for i in smith_normal_form(M, domain=ZZ).diagonal() if abs(i)>1]
    assert diag==expect and count(h,g)==abs(M.det())==k
    outcomes=list(product(*(range(q) for q in diag)))
    checks=sum(all((n*x)%q==0 for x,q in zip(xs,diag)) for xs in outcomes)
    print(list(h),list(g),'count',k,'invariants',diag,'classes killed by',n,checks)
