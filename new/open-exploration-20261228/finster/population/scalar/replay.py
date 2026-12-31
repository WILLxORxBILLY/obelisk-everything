"""Read all prices from actual compact Pauli matrices and test the anchored matrix."""
import sympy as s
from fractions import Fraction as Q
assert __debug__
X=s.Matrix([[0,1],[1,0]])
Y=s.Matrix([[0,-s.I],[s.I,0]])
Z=s.diag(1,-1)
T=s.kronecker_product
g=[T(a,b) for a,b in [(Z,Z),(Z,X),(Z,Y),(X,s.eye(2)),(Y,s.eye(2))]]
A=[(s.eye(4)+j*s.sqrt(2)*a)/s.sqrt(3)for a in g for j in [1,-1]]+[s.diag(2,0,0,0)]
def price(u,v):
    h=(u*v).applyfunc(s.expand)
    a=[]
    for x,n in h.eigenvals().items():
        a+=n*[s.sqrt(s.simplify(x*s.conjugate(x))).simplify()]
    return s.expand((215*sum(x*x for x in a)-45*sum(a)**2)/1000-s.Rational(47,50)*(s.trace(u)*s.trace(v)/16)**2).simplify()
k=s.Matrix([[price(u,v) for u in A] for v in A])
H=s.Matrix([[k[i,j]-k[i,10]-k[j,10]+k[10,10] for j in range(10)]for i in range(10)])
for i in range(1,11):assert s.simplify(H[:i,:i].det(method='domain-ge')).is_positive
assert s.simplify(H.det(method='domain-ge')/(10*s.Rational(8,9)**9))==s.Rational(88853,100000)
def D(z):
    t=s.trace(z)/4
    return (s.trace(((z-s.eye(4)*t)**2-(1-t*t)*s.eye(4))**2)/4+((1-3*t*t)*(2-7*t*t))**2).simplify()
assert all(D(z)==0 for z in A[:-1]) and D(A[-1])==s.Rational(193,256)
e=Q(1,10**1028)
for n in range(1,7):
    w=[(1-2*e)/min(10,2*n-1) if i<2*n-1 else 0 for i in range(10)]+[2*e]
    L=(s.Matrix(w).T*k*s.Matrix(w))[0].simplify()
    assert L.is_positive and (L-(Q(68,25*n) if n<=5 else e)).is_negative
print('121 products reconstructed. Every leading anchored determinant positive. Low orders and full contamination price passed.')
