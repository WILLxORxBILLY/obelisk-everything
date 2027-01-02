"""Direct matrix calculation over rational complex numbers, no root solver."""
import itertools as it
from sympy import Matrix as Mat, Rational as R, eye, I, zeros, kronecker_product as kron
from functools import reduce
from operator import mul
T=lambda A: A.trace()/4
def dot(A,B): return T(A*B)
def n2(A): return (A.T*A).trace()
P=[Mat([[0,1],[1,0]]),Mat([[0,-I],[I,0]]),Mat.diag(1,-1)]
G=[kron(P[0],x) for x in P]+[kron(x,eye(2)) for x in P[1:]]
edges=list(it.combinations(range(5),2))
B=[-I*G[i]*G[j] for i,j in edges]
W=Mat(5,100,lambda i,j:T(reduce(mul,[G[l] for l in (*edges[j//10],*edges[j%10],i)])))
assert W*W.T==6*eye(5)
assert Mat(15,15,lambda i,j:dot((G+B)[i],(G+B)[j])) ==eye(15)
def expectation(xs):
    xs=list(xs)
    return sum(xs,xs[0]*0)/len(xs)
def gamma(v): return sum((a*b for a,b in zip(v,G)),zeros(4))
def zeta(Z): return Mat([dot(Z,A) for A in B])
def point(v,i,j,r,p):
    U=gamma(v); U=U.expand()
    assert (U*U).expand()==eye(4)
    A=(eye(4)+U)/2
    Z=(p*A*(-I*G[i]*G[j])*A).expand()
    y=T(Z*Z).expand()
    assert (Z*Z).expand()==(y*(eye(4)+U)).expand() and 2*y==p**2 and 0<p<=1+r
    z=zeta(Z).expand()
    assert W*kron(z,z) in [y*v,-y*v]
    F=zeros(5)
    for (i,j),x in zip(edges,z): F[i,j],F[j,i]=x,-x
    assert F*F.T==y*(eye(5)-v*v.T)/2
    return (v,U,Z,z,y,r,eye(4)+r*U+Z)
laws=[]
for i in range(10):
    l=i%5
    v=eye(5)[:,l]
    if i>=5:v=-(3*v+4*eye(5)[:,(l+1)%5])/5
    r=R(10+i%7,10)
    laws.append(point(v,(l+2)%5,(l+3)%5,r,(1+r)*(1 if i%3==0 else R(i,10))))
E=lambda f:expectation(f(*x) for x in laws)
K,V,d=E(lambda v,U,Z,z,y,r,X:r*r),E(lambda v,U,Z,z,y,r,X:y),E(lambda v,U,Z,z,y,r,X:(r-1)**2)
M,N=E(lambda v,U,Z,z,y,r,X:r*r*v*v.T),E(lambda v,U,Z,z,y,r,X:y*v*v.T)
a,h=E(lambda v,U,Z,z,y,r,X:r*v),E(lambda v,U,Z,z,y,r,X:y*v)
b,c=E(lambda v,U,Z,z,y,r,X:z),E(lambda v,U,Z,z,y,r,X:r*z)
D,C=E(lambda v,U,Z,z,y,r,X:r*v*z.T),E(lambda v,U,Z,z,y,r,X:z*z.T)
assert n2(C)>=V**2/10+n2(N-V*eye(5)/5)/12+n2(h)/6
assert 3*n2(D)>=n2(c)
assert K<=2 and d<R(29,100) and n2(b)>0 and n2(h)>0
P2=expectation(T((x[-1]*y[-1])**2).expand()/2 for x,y in it.product(laws,repeat=2))
pred=R(1,2)+K-K*K/2+V+2*n2(a)+2*a.dot(h)+4*n2(b)-2*n2(c-b)+n2(M)+(M*N).trace()+4*n2(D)+2*n2(C)-(V*V+2*n2(h)+n2(N))/4
assert (P2-pred).expand()==0
assert P2-R(9,25)*((K-1)**2+2*d*V)>=R(47,50)+R(7,625)*V
print('100 ordered products | K,d,V, E P/2, ||EZ||^2 =',K,d,V,P2,n2(b))
print('Gram, contraction and skew identities verified')
# Erasing the uncentered cubic with the wrong sign must fail.
assert a.dot(h)!=0 and n2(c-b)>0
e=R(1,50000)
assert 288*e*(1+e)+R(9,25)*(10*e+24*e**2)<R(7,625)-R(1,200)
print('negative-block perturbation budget and nonvanishing controls passed')
