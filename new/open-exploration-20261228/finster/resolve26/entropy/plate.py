import numpy as np
from itertools import product,combinations
F=np.array([x for x in product((0,1,-1),repeat=5)if sum(z*z for z in x)==3])
d=abs(F[None,:,:]-F[:,None,:]);d=sum(np.maximum(d[:,:,i],d[:,:,j]) for i,j in combinations(range(5),2))
import sympy as s
x=s.Symbol('x')
p=x**4-62*x**3+808*x*x-3168*x+2432
n=s.Poly(x**3+268*x**2-6160*x+28224,x,domain=s.QQ)
b=s.Poly(4*(7*x*x-140*x+608),x,domain=s.QQ)
p=s.Poly(p,x,domain=s.QQ)
t=n*b.invert(p)%p
def op(f):
 return s.Matrix([[(f*s.Poly(x**j,x,domain=s.QQ)%p).nth(i)for j in range(4)]for i in range(4)])
K=F[:,:4].sum(1)>0
N=s.Matrix(d[K][:,K]);V=s.Matrix(F[K]);L=op(s.Poly(x,x,domain=s.QQ))
J=s.kronecker_product
W=J(N+2*V*V.T,s.eye(4))+J(s.eye(28),L)-J(s.ones(28),op(t))
A=J(2*V,s.Matrix([1,0,0,0]))
Z=W.inv(method='DM')*A
from math import lcm
v=lcm(*(int(a.q) for a in Z))
open('plate.txt','w').write(str(v)+'\n'+'\n'.join(' '.join(str(int(k*v)) for k in Z[i,:])for i in range(4*28))+'\n')
