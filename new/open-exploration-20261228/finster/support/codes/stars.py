"""Symbolic checks for the two-star lift and the finite obstructions."""
from itertools import product,permutations
import sympy as s
if not __debug__:raise SystemExit("run with assertions")

p=s.Matrix(s.symbols('p:4'))
a,b,c=s.symbols('a b c')
J=s.Matrix([[0,-a,-b,-c],[a,0,-c,b],[b,c,0,-a],[c,-b,a,0]])
assert J+J.T==s.zeros(4)
assert (J.T*J).expand()==(a*a+b*b+c*c)*s.eye(4)
L=s.Matrix.hstack(p,*[J.diff(t)*p for t in (a,b,c)])
assert (L.T*L).expand()==p.dot(p)*s.eye(4)
print("quaternion frame checked")
M=s.diag(*[s.Matrix([[1,t],[t,1]]) for t in (a,b,c)])
assert s.factor(M.det()-(1-a*a)*(1-b*b)*(1-c*c))==0
print("six-edge Gram determinant checked")

# After assigning the three missing axes the other six projections form
# an alternating cycle of unit vectors in the same real two-space.
hits=0
for z in permutations(range(3)):
    for sig in product([-1,1],repeat=6):
        B=s.zeros(3,3)
        C=s.zeros(3,3)
        k=0
        for i in range(3):
            for t in (1,2):
                j=z[(i+t)%3]
                (B if t==1 else C)[i,j]=sig[k]
                k+=1
        for j in range(3):
            N=B[:,j]*B[:,j].T+C[:,j]*C[:,j].T
            assert N==s.diag(*[int(z[i]!=j) for i in range(3)])
        w=s.Matrix([1,2,4])
        assert abs((B*w)[0]*(B*w)[1]+(C*w)[0]*(C*w)[1])>=2
        hits+=1
print("fourteen-plane projected patterns",hits,"forced absolute overlap at least 2/21")
q0=(s.sqrt(6)-1)/12
q1=s.Rational(47,144)
assert s.simplify(q0/(4-4*q0)-(s.sqrt(6)-1)/(4*(13-s.sqrt(6))))==0
assert q1/(4-4*q1)==s.Rational(47,388)
for w,q in [(s.Matrix([(1+s.sqrt(6))/2,0,0,0,0]),q0),
            (s.Matrix([s.Rational(-5,14)]*5),q1),
            (s.Matrix([s.Rational(1,2)]*5),q0),
            (s.Matrix([s.Rational(1,2)]*5),q1)]:
    hh=[s.simplify((1+w.dot(s.Matrix(e)))**2+s.Rational(3,2)-3*w.dot(w))
         for e in product([1,-1],repeat=5) if s.prod(e)==1]
    slope=s.simplify(3*w.dot(w)-s.Rational(15,4))
    assert s.simplify(sum(h for h in hh if h>0)/16-s.Rational(5,8)+q*slope)==0
    print('demicube q',q,'directional slope',slope)
