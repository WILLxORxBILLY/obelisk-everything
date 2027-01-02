"""Independent symbolic and exact rational controls, Report 174."""
from itertools import product
from fractions import Fraction as F
import sympy as s
import math,csv
assert __debug__
I=s.I
z=(-5+12*I)/13
g=[0,3,s.Rational(3,2),0]
K=s.Matrix([[0,0,-z,0],[0,0,-1,0],[z.conjugate(),1,0,0],[0]*4])
def clean(A):return A.applyfunc(s.expand)
E=s.eye(4)
U=clean((64*E+K)*(64*E-K).inv())
assert clean(U*U.H)==E
T=clean(U*s.Matrix([[0,1,0,0],[1,0,0,0],[0]*4,[0]*4])*U.H)
X=clean(s.Matrix(4,4,lambda i,j:T[i,j]/(1+I*(g[i]-g[j]))))
assert clean(X+I*(s.diag(*g)*X-X*s.diag(*g)))==T
S,J=s.expand((X*X).trace()),s.expand((T*T*X).trace())
c=s.Rational(5,2)*(S**2+J**2)
d=s.simplify((c*E-X*X).det())
assert d<0
print('Cayley determinant',d)
x,y,t,s0=s.symbols("x y t s")
assert s.expand(x*y*(1+(x+y)**2)-(2*x+y)*(x+2*y)-(x+y)**2*(x*y-2))==0
B=s0/(1+t)*((1+t)/(1-t)-(1-t)/(2*t)*s0)**2
L=(2*(1+t)*s0+s0**2)/(4*(1-t)**2)
assert s.cancel(B-2*L+s0**2*(1/t+1/(2*(1-t)**2))-s0**3*(1-t)**2/(4*(1+t)*t**2))==0
assert s.cancel((x*(1-y)*(t-y)-y*(1-x)*(t-x))/(x-y)-(t-x*y))==0
u=x-s.Rational(5,3)
assert s.cancel(25*x*(2*(x*x-x+2/x)-s.Rational(16,25)*(x+1)**2)-34*x*u**2-s.Rational(94,3)*u**2+6*u-s.Rational(80,27))==0
assert 4*s.Rational(94,3)*s.Rational(80,27)>36
assert F(43,50)*F(16,25)+F(7,50)==4*F(863,5000)
print('Tail algebra, Hessian and diagonal charge verified')
sx=s.Matrix([[0,1],[1,0]])
sy=s.Matrix([[0,-I],[I,0]])
sz=s.diag(1,-1)
C=[s.kronecker_product(a,b)for a,b in [(sx,s.eye(2)),(sy,s.eye(2)),(sz,sx),(sz,sy),(sz,sz)]]
for i,A in enumerate(C):
    assert A*A==E and A.H==A and A.trace()==0
    for H in C[:i]:assert H*A+A*H==s.zeros(4)
u=E[:,0]
v=E[:,3]
w=(u+I*C[0]*u)/s.sqrt(2)
T=u*u.H-v*v.H
def read(M,T,w):
    X=clean((6*T+2*M*T*M-I*(M*T-T*M))/11)
    assert clean(X+I*(M*X-X*M))==T
    return s.simplify((w.H*X*w)[0])
def bisector(a):
    B=(C[a]+C[a+1])/s.sqrt(2)
    W=(E+B)/2
    l=clean(W*u)
    l=clean(l/s.sqrt(s.expand((l.H*l)[0])))
    T=(2*l*l.H-W).applyfunc(s.simplify).applyfunc(s.expand)
    assert clean(T*T)==W and clean(W*W)==W and s.simplify(T.trace())==0
    return T,l
TB,b=bisector(1)
TC,c=bisector(3)
signs=list(product([-1,1],repeat=5))
par=lambda t:math.prod(t)
rows=[]
for e in signs:
    M=sum([k*A/s.sqrt(2) for k,A in zip(e,C)],s.zeros(4))
    r=read(M,T,w)
    l=read(M,TB,b)
    j=read(M,TC,c)
    assert s.simplify(l-(7+e[1]*e[2])/s.Integer(11))==0
    assert s.simplify(j-(7+e[3]*e[4])/s.Integer(11))==0
    assert s.simplify(r+read(-M,T,w)-2*s.expand((w.H*(6*T+2*M*T*M)*w)[0]/11))==0
    assert s.simplify(r-read(-M,T,w)+s.sqrt(2)*e[0]/11)==0
    rows.append((r,l,j))
for p in [1,-1]:
    vals=[r*(l-s.Rational(7,11))*(j-s.Rational(7,11)) for e,(r,l,j) in zip(signs,rows) if par(e)==p]
    assert s.simplify(sum(vals)/16+p/(1331*s.sqrt(2)))==0
for depth in (1,2):
    for indices in product(range(3),repeat=depth):
        assert s.simplify(sum(par(e)*math.prod(r[i] for i in indices)for e,r in zip(signs,rows)))==0
print('32 actual Clifford sites, three response slopes and common vs fresh parity controls verified')
def cost(e,f):
    ang=1+sum(x*y for x,y in zip(e,f))/F(2)
    return F(7,50)*F(9,4)+max(0,ang**2-F(9,4))
with open('parity.csv','w') as f:
    writer=csv.writer(f,lineterminator='\n')
    writer.writerow(['p','mark','tripleScaled','price'])
    for k in range(101):
        p=F(k,100);m=2*p-1
        weights=[(1+m*par(e))/32 for e in signs]
        price=sum(t1*t2*cost(e1,e2) for t1,e1 in zip(weights,signs) for t2,e2 in zip(weights,signs))
        assert price==F(47,50)+F(5,16)*(1-m*m)
        writer.writerow([p,m,-m,price])
print('101 parity mixtures, all 1024 ordered terms per price verified')
with open('levels.csv','w') as f:
    writer=csv.writer(f,lineterminator='\n')
    writer.writerow(['x','margin','excess'])
    for i in range(151):
        x=F(i,50)
        margin=x*(3-x)-2
        assert (margin>0)==(50<i<100)
        writer.writerow([x,margin,int(margin>0)])
