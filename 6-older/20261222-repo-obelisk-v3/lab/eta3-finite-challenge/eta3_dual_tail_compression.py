"""Exact finite-gap exclusion; run python3 without -O, requires sympy.
C is the negative-port Riccati cost, NOT the full-pair objective.
"""
import sympy as sp
from fractions import Fraction as F
r=sp.symbols('r'); h2=sp.Rational(9,4); R=r*(1+r); x=1+2*r
M=sp.Rational('3.163881'); w0=sp.Rational('3.16227')
A=2+1/r; S=(h2-R)/A; B=x+(1+r)*S
# C>w0 implies S_actual >=(w0-x)/(1+r) if x<=w0. Tail rank <=2.
L=(1+r)*(1+2*R/(A*r**3)+1/(1+S))
def pos(expr,l,u):
 n,d=sp.fraction(sp.cancel(expr)); assert n.subs(r,(l+u)/2)*d.subs(r,(l+u)/2)>0
 for p in (n,d):
  assert sp.Poly(p,r).count_roots(l,u)==0
pos(w0+L*((w0-x)/(1+r))**2/2-B,sp.Rational('.001'),sp.Rational('1.032'))
# r<.001: C<=1+2r+(1+r)h²/A <1.01.
# For every remaining r establish F>0 by a mesh bounding the integral formula.
for i in range(103200,108114):
 l=F(i,100000); u=l+F(1,100000); Rl=l*(1+l); Ru=u*(1+u)
 S=(F(9,4)-Rl)/(2+1/u)
 if S<=0:continue
 z=(S+S*S/2)/(1-S*S/4)
 def f(k):return k*(1+k)*(1+Ru/(l-k)**2)
 def fp(k):return (1+2*k)*(1+Ru/(l-k)**2)+2*Ru*k*(1+k)/(l-k)**3
 def fpp(k):return 2*(1+Ru/(l-k)**2)+4*Ru*(1+2*k)/(l-k)**3+6*Ru*k*(1+k)/(l-k)**4
 loss=(Ru+f(z))*((fpp(S)+fpp(0))/2+fp(z)*(2+S)/(1-S*S/4))
 assert 1+Rl/u**2>S*(loss+Ru*(2+S*S/(l-S)**2)/(l-S)**2),i
# Compression: H=R+f(z)<=h² for equal cost three-dimensional model.
# Thus C<M: implied z at C=M makes H too large.
z=(M-x)/(1+r-(M-x)); H=R+z*(1+z)*(1+R/(r-z)**2)
pos(H-h2,sp.Rational('1.032'),sp.Rational('1.08114'))
# Exclude response-basis anchor |G_{+,-}|<=1.456 for EVERY score > Q0.
Q0=sp.Rational('10.001174053854020'); y0=sp.Rational('1.456'); v=sp.Rational('.02995')
ell=(1+r*r)/2; coeff=(1+v)**2+(r+v)**2
pos(Q0*ell**2-ell-(1+r)**2*y0**2-coeff*(h2-y0**2)-h2*sp.Rational('.001794'),sp.Rational('.97555'),1)
print('C <', M, '; F4 <= C_*² <',float(M**2), '; competing anchor > 1.456')
