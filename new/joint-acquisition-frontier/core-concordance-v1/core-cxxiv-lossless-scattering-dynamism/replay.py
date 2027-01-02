import sympy as S
from fractions import Fraction as F
from math import log,exp,isclose,sqrt
I=S.I;Z=S.diag(1,-1);X=S.Matrix([[0,1],[1,0]]);Y=S.Matrix([[0,-I],[I,0]])
ts=sorted({S.Rational(a,b) for a in range(1,17) for b in range(1,17) if a>=b})
for t in ts:
 a=(t+1/t)/2;c=(t-1/t)/2;T=1/a**2;W=[S.Matrix([[a,c],[c,a]]),S.Matrix([[a,-I*c],[I*c,a]])]
 r=2*a*c/(a*a+c*c)
 assert S.simplify(r*r-4*(1-T)/(2-T)**2)==0
 for j,w in enumerate(W):
  assert S.simplify(w.det())==1 and S.simplify(w.conjugate().T*Z*w)==Z
  M=w*w.conjugate().T;rho=S.simplify(M/S.trace(M))
  assert S.simplify(rho-(S.eye(2)+r*[X,Y][j])/2)==S.zeros(2)
  d=(rho+X*rho*X)/2
  assert S.simplify(d-(rho if j==0 else S.eye(2)/2))==S.zeros(2)
print('rational lossless transfer pairs and exact dephasing',len(ts))
