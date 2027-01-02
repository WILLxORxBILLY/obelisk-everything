"""Exact polarized collision and self Taylor controls, plus a failed unblended test."""
import sympy as s
from itertools import product
if not __debug__:raise RuntimeError
q=s.Rational
I=s.I
A=[s.Matrix([[0,1],[1,0]]),s.Matrix([[0,-I],[I,0]]),s.diag(1,-1)]
O=s.zeros(2)
J=s.eye(2)
U=s.diag(1,1,-1,-1)
def block(X,Y,Z,W):
    return X.row_join(Y).col_join(Z.row_join(W))
def tr(X):return X.trace()/4
def pair(X,Y):return tr(X*Y)
def clean(x):return s.simplify(s.expand(x))
def zero(X):
    if isinstance(X,s.MatrixBase):return all(clean(x)==0 for x in X)
    return clean(X)==0
def check(r,t,m):
    n=s.sqrt(1-m*m)
    c=(1+m)/2
    B=(s.sqrt(c)*J).col_join(s.sqrt(1-c)*J)
    V=2*B*B.T-s.eye(4)
    X=s.eye(4)+r*U;Y=s.eye(4)+t*V
    h=1+r*t*m
    wp=t*t-1
    u=(r*r-1)*wp
    z=s.sqrt(u)
    assert zero(pair(X,Y)-h)
    assert zero(tr(X*Y*X*Y)-2*h*h+u)
    contact=zero(z-h)
    if contact:
        inv=(t*V-s.eye(4))/wp
        pen=X-z*inv
        fac=1+z/wp
        P=s.eye(4)-pen/(2*fac)
        assert zero(P*P-P) and zero(P*pen) and zero(P.trace()-2)
    def k(L):return block(L,O,O,L)
    for i,j in product(range(3),repeat=2):
        Z=block(A[i],O,O,O)
        W=B*A[j]*B.T
        assert zero(pair(Z,W)-c*int(i==j)/2)
        assert zero(tr(Z*W*U*V)-(2*m-1)*pair(Z,W))
        pure=q(86,100)*tr(Z*Y*Z*Y)-q(72,100)*pair(Z,Y)**2
        assert zero(pure-q(43,100)*(1+t*m)**2)
        mix=q(172,100)*(tr(Z*W*X*Y)+tr(Z*Y*X*W))-q(144,100)*(h*pair(Z,W)+pair(Z,Y)*pair(X,W))
        assert zero(mix-(q(344,100)*(1+r+t+r*t*(2*m-1))-q(144,100)*h)*c*int(i==j)/2)
        if not contact or i!=j:continue
        dx=(1+t*m-z/(1+r))/2
        dy=(1+r*m-z/(1+t))/2
        S=z/(wp*fac)
        assert zero(P*(Z-S*dx*k(A[i]))*P)
        assert zero(P*(z*inv*W*inv-S*dy*k(A[j]))*P)
        dV=block(A[i],-m*A[i]/n,-m*A[i]/n,-A[i])
        assert zero(P*(-z*t*dV/wp-S*r*t*k(A[i]))*P)
        diff=q(172,100)*tr(Z*t*dV*X*Y+Z*Y*X*t*dV)-q(144,100)*h*tr(Z*t*dV)
        assert zero(diff-t*(q(172,100)*(1+r+2*r*t*m)-q(72,100)*h))
        assert not zero(P*(Z+S*dx*k(A[i]))*P)
    print('exact',r,t,m,'nine Pauli pairs','and pencil' if contact else 'self')
for r,t in [(s.sqrt(2),s.sqrt(2)),(q(3,2),q(3,2)),(s.sqrt(q(5,2)),s.sqrt(q(5,2))),(q(5,3),q(17,15))]:
    m=(s.sqrt((r*r-1)*(t*t-1))-1)/(r*t)
    check(r,t,m)
check(q(3,2),q(3,2),s.Integer(1))
r=s.sqrt(q(5,2))
floor=q(24,100)*q(625,1000)-(q(322,10000)+q(7,100)*(r-1)/(r+1))*q(3,2)
x=(1+r/5-q(3,2)/(r+1))/2
assert floor-2*q(456,1000)*x*x < -q(4,100)
print('D aligned cancellation floor-only deficit > .04 per split square, wrong pencil sign rejected')
