"""Independent product reconstruction in the two Clifford carriers."""
from fractions import Fraction as Q
import csv,sympy as m
assert __debug__
X=m.Matrix([[0,1],[1,0]]);Y=m.Matrix([[0,-m.I],[m.I,0]]);Z=m.diag(1,-1);I=m.eye(2);k=m.kronecker_product
F=[k(X,I),k(Y,I),k(Z,X),k(Z,Y),k(Z,Z)]
F.append(m.I*F[0]*F[1])
E=m.eye(4)
def price(A,B):
 M=(E+m.sqrt(2)*A)*(E+m.sqrt(2)*B)
 h=m.simplify(M.trace()/4)
 z=m.Symbol("r")
 P=m.expand((z*E-M).det(method="berkowitz"))
 if m.expand(P-(z*z-2*h*z+1)**2)==0:
    # Each root occurs twice. The two moduli coincide below the discriminant.
    H=Q(h)
    return Q(7,50)+max(0,H*H-1)
 roots=[3+2*m.sqrt(2),3-2*m.sqrt(2),-1,-1]
 assert m.expand(P-m.prod(z-t for t in roots))==0
 r=[abs(t) for t in roots]
 return Q(m.simplify(m.Rational(43,200)*sum(t*t for t in r)-m.Rational(9,200)*sum(r)**2))
W=[s*f for f in F[:5] for s in [1,-1]]
def cost(U,w):
 A=W+[U]
 return sum((2 if i!=j else 1)*w[i]*w[j]*price(x,y) for i,x in enumerate(A) for j,y in enumerate(A[:i+1]))
a=cost(F[5],[Q(1,11)]*11)
assert a==Q(7,50)+Q(8,11)+Q(12,121)*Q(118,25)
row=list(csv.DictReader(open('loss.csv')))[-1]
z=cost((9999*F[0]+200*F[1])/10001,[Q(1,20)]+[Q(1,10)]*9+[Q(1,20)])
assert z-Q(47,50)==Q(row['actualExcess'])
print('132 exact characteristic polynomials, prices',z,a)
