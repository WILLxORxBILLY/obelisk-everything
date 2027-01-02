from fractions import Fraction as F
from itertools import product
import sympy as S
I=S.I
def cadd(a,b):return (a[0]+b[0],a[1]+b[1])
def cmul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def cneg(a):return (-a[0],-a[1])
def N(a):return a[0]*a[0]+a[1]*a[1]
def cdiv(a,b):
 n=N(b);return (F(a[0]*b[0]+a[1]*b[1],n),F(a[1]*b[0]-a[0]*b[1],n))
def T(p,k):u,v=p;return cadd(u,cmul(k,v)),v
def J(p):u,v=p;return cneg(v),u
def word(p):
 u,v=p;steps=[]
 while N(v):
  z=cdiv(u,v);q=tuple(round(t) for t in z)
  u,v=T((u,v),cneg(q));assert N(u)<N(v);steps.append(('T',cneg(q)))
  u,v=J((u,v));steps.append(('J',None))
 # inverse word from infinity generates primitive representative up to Gaussian scalar
 x=((1,0),(0,0))
 for op,k in reversed(steps):x=T(x,cneg(k)) if op=='T' else J(J(J(x)))
 assert cadd(cmul(x[0],p[1]),cneg(cmul(x[1],p[0])))==(0,0)
 return len(steps)
cs=list(product(range(-3,4),repeat=2));cnt=0
for p in product(cs,repeat=2):
 if not any(N(a) for a in p):continue
 word(p);cnt+=1
print('Gaussian integer projective addresses generated',cnt)
U=lambda a:S.Matrix([[1,a],[0,1]])
L=lambda b:S.Matrix([[1,0],[b,1]])
Jm=S.Matrix([[0,-1],[1,0]])
W=lambda a:U(a)*L(-1/a)*U(a)
D=lambda a:W(a)*Jm
def decomp(M):
 a,b,c,d=map(S.simplify,M)
 if a==0:return Jm*decomp(Jm.inv()*M)
 return L(c/a)*D(a)*U(b/a)
rs=[S.Rational(1,2),I,S.Rational(2,3)+I/4,-2+I,-I/3]
cnt=0
for a,b,c in product(rs,repeat=3):
 M=S.simplify(U(a)*L(b)*U(c))
 assert S.simplify(M.det())==1 and S.simplify(M-decomp(M))==S.zeros(2)
 cnt+=1
print('exact generated SL2 Gaussian-rational matrices',cnt)
e=S.symbols('e',real=True);E=S.Matrix([[0,1],[0,0]]);G=E.T;H=S.diag(1,-1)
for u,v in [(1,1),(I,1)]:
 K=S.expand(U(e*u)*L(e*v)*U(-e*u)*L(-e*v))
 assert K.applyfunc(lambda x:S.expand(x).coeff(e,2))==u*v*H
print('real and imaginary Cartan commutator leading coefficients exact')
