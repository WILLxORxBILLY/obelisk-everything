"""Exact algebra for the global comparison model and its two histories."""
import sympy as s
if not __debug__:
    raise RuntimeError("Enable assertions")
print('SymPy',s.__version__)
M=s.Matrix
A=M([[1,1,1,1],[1,1,-1,-1],[1,-1,1,-1],[1,-1,-1,1]])
D=s.ones(4)-s.eye(4)
def lift(bag):
    t,x,y,z=A*bag
    return M([1,x,y,z,(x*x+y*y+z*z)/3-t*t])/t
def B(p,q):
    return p[1:4,0].dot(q[1:4,0])/3-(p[0]*q[4]+p[4]*q[0])/2
def score(p,q):
    return 1+2*(p-q).dot(D*(p-q))/(3*sum(p)*sum(q))
def zero(m):
    assert all(s.cancel(a)==0 for a in m)
p=M(s.symbols('p:4'))
P=lift(p)
H=M([P[0],0,0,0,P[4]])
f=s.factor(B(H,H))
assert s.cancel(f-4*p.dot(D*p)/(3*sum(p)**2))==0
assert s.cancel(B(P,P)-1)==0
W=P-H/f
V=M([-P[0],0,0,0,P[4]])
assert s.cancel(B(W,P))==s.cancel(B(W,V))==s.cancel(B(V,V)+f)==0
zero(B(V,V)*W-B(V,W)*V-(H-f*P))
r=s.symbols('r',positive=True)
zero(lift(r*p).diff(r).subs(r,1)-V)
u=s.symbols('u',real=True)
zero(lift(s.exp(u)*p).diff(u,2).subs(u,0)-H)
q=M(s.symbols('q:4'))
assert s.cancel(score(r*p,r*q)-score(p,q))==0
basis=M.hstack(*[lift(M(v)) for v in [(1,1,1,1),(2,2,2,2),(2,1,1,1),(1,2,1,1),(1,1,2,1)]])
assert basis.det()!=0
print('Profile span determinant',basis.det(),'. Replication acceleration and score invariance passed.')
# Variation at fixed central orbit with the launch vector of replication.
e=s.symbols('e')
p=A*M([1,e,0,0])/4
P=lift(p)
H=M([P[0],0,0,0,P[4]])
V=M([-P[0],0,0,0,P[4]])
k=s.sqrt(B(H,H))
G=s.cosh(k*u)*P+s.sinh(k*u)*V/k
L=lift(s.exp(u)*p)
zero(G.subs(u,0)-L.subs(u,0))
zero((G-L).diff(u).subs(u,0))
E=M([0,1,0,0,0])
zero(G.diff(e).subs(e,0)-s.cosh(u)*E)
zero(L.diff(e).subs(e,0)-E)
print('Position and velocity matched. Separation multipliers cosh(u) and 1.')
p=M([15,3,3,3]); q=2*p
geo=M([98,10,10,10]); rep=4*p
a=score(p,q)
zero(2*a*lift(q)-lift(p)-lift(geo))
assert a==score(q,geo)==score(q,rep)==s.Rational(19,16)
assert score(p,geo)==2*a*a-1==s.Rational(233,128)
assert score(p,rep)==s.Rational(59,32)
print('First two records',list(p),list(q))
for z in [geo,rep]:
    print(list(z),'adjacent scores',a,score(q,z),'first to third',score(p,z))
print('Gap',score(p,rep)-score(p,geo))
