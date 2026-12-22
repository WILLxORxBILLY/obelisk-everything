"""Exact checks for local reversal and the intrinsic mismatch fraction."""
import sympy as s
if not __debug__:
    raise RuntimeError("Enable assertions")
print("SymPy",s.__version__)
M=s.Matrix
T=M([[1,1,1,1],[1,1,-1,-1],[1,-1,1,-1],[1,-1,-1,1]])
D=s.ones(4)-s.eye(4)
B=s.diag(0,s.Rational(1,3),s.Rational(1,3),s.Rational(1,3),0)
B[0,4]=B[4,0]=-s.Rational(1,2)
def zero(m):
    assert all(s.cancel(v)==0 for v in m)
def F(p):
    t,x,y,z=T*p
    return M([1,x,y,z,(x*x+y*y+z*z)/3-t*t])/t
def rate(p):
    return p.dot(D*p)/sum(p)**2
def K(p,q):
    return 1+2*(p-q).dot(D*(p-q))/(3*sum(p)*sum(q))
def pair(p,q):
    return p.dot(B*q)
p=M([12,4,1,1])
q=M([30,4,1,1])
r=M([6,4,1,1])
P=F(p)
R=2*P*P.T*B-s.eye(5)
zero(R*R-s.eye(5))
zero(R.T*B*R-B)
zero(R*F(q)-F(r))
assert all(K(x,y)==1 for x in (p,q,r) for y in (p,q,r))
assert [rate(x) for x in (p,q,r)]==[s.Rational(1,2),s.Rational(7,24),s.Rational(5,8)]
for x in [p,q,r]:
    n=sum(x)
    print(list(x), 'mismatch pairs:',x.dot(D*x),'of',n*n,'rate',rate(x))
d=s.symbols('d',real=True)
def nearby(delta):
    return M([1/(s.Rational(1,18)+delta)-6,4,1,1])
zero(R*F(nearby(-d))-F(nearby(d)))
assert s.cancel(rate(nearby(d))-s.Rational(1,2)-6*d+54*d*d)==0
print('All local displacements on the selected ray reflect as d -> -d.')
v=M(s.symbols('a:4',positive=True))
c=s.symbols('c',positive=True)
assert s.cancel(K(v,c*v)-1-2*(1-c)**2*rate(v)/(3*c))==0
Y=F(v)
H=M([Y[0],0,0,0,Y[4]])
f=4*rate(v)/3
assert s.cancel(pair(H,H)-f)==0
W=Y-H/f
zero(Y.jacobian(v).T*B*W+M([f.diff(x)/(2*f) for x in v]))
print('Replication score and W = -grad(log f)/2 verified in four coordinates.')
V=M([-P[0],0,0,0,P[4]])
W0=W.subs(dict(zip(v,p)))
def acceleration(U):
    return pair(U,U)*W0-pair(U,W0)*U
zero(R*P-P)
zero(R*V+V)
zero(R*W0+W0)
defect=acceleration(R*V)-R*acceleration(V)
assert defect[1]==-s.Rational(28,27)
assert pair(defect,defect)==s.Rational(8,9)
print('Tangent acceleration defect for lambda=1:',list(defect),'squared norm',pair(defect,defect))
