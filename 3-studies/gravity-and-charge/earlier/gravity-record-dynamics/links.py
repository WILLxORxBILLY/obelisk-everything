"""No integration of field equations here. Exact tests on noncommuting complex links."""
import sympy as s
from itertools import product
I=s.I
X=s.Matrix([[0,1],[1,0]])
Z=s.diag(1,-1)
J=X*Z
V=s.Matrix([0,1,-1,0])
def C(U):
    return (U/U.det()).applyfunc(s.cancel)
def check(A,B):
    assert all(s.simplify(t)==0 for t in A-B),(A,B)
def star(U,H):
    return U*H*U.H
def blade(U):
    return s.kronecker_product(U,U)*V

a,b,c,d=s.symbols('a b c d')
T=s.Matrix([[a,b],[c,d]])
check(C(T),J*T.inv().T*J.inv())
check(blade(T),T.det()*V)
check(C(C(T)),T)
check(X*J*X,-J)
p,q=s.symbols('p q',real=True)
check(X*(p*s.eye(2)+q*J)*X,p*s.eye(2)-q*J)
i,j,k,l=s.symbols('i j k l',real=True)
H=s.Matrix([[i,j+I*k],[j-I*k,l]])
check(s.Matrix([[1,b],[0,1]])*s.Matrix([[1,0],[c,1]])*
      s.Matrix([[1,-b/(1+b*c)],[0,1]])*
      s.Matrix([[1,0],[-c*(1+b*c),1]]),s.diag(1+b*c,1/(1+b*c)))
# Two noncommuting proper spin transports, each dressed by a rational phase.
A=s.Matrix([[1,1+I],[0,1]])*((3+4*I)/5)
B=s.Matrix([[1,0],[2-I,1]])*((5-12*I)/13)
assert A*B!=B*A
for U,W in product([A,B,A.inv(),B.inv()],repeat=2):
    check(C(U*W),C(U)*C(W))
    check(star(C(U*W),H),star(U*W,H))
    check(blade(U*W),s.conjugate(C(U*W).det())*V)
    check(blade(U*W),blade(W*U))
check(star(A*B,H),star(C(A)*C(B),H))
assert star(A*B,s.eye(2))!=star(B*A,s.eye(2))
phase=s.expand((A*B).det())
assert s.expand(phase*s.conjugate(phase))==1 and s.im(phase)!=0
print('Symbolic duality, alternating pair, exchange, phase reversal passed')
print('16 ordered link pairs passed. AB and BA give distinct Hermitian actions.')
print('det(AB) = det(BA) =',phase)
print('Odd quadrature after conjugation:',s.im(s.conjugate(phase)))
# Solving [D, E_ij]=0 for i,j=1,2 suffices by complex linearity.
eqs=[]
for pos in range(4):
    E=s.zeros(2)
    E[pos]=1
    eqs.extend(T*E-E*T)
assert s.linsolve(eqs,(a,b,c,d))==s.FiniteSet((d,0,0,d))
print('Centralizer of all matrix units consists of scalars')
