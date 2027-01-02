"""Independent determinant computation in v6 site order for all two-ring hosts."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from arena import H, E, exact, custom
import sympy as s
from fractions import Fraction as Q

x,g,t,z=s.symbols('x g t z')
a=(g-1)*(g+2)*(g**3-2*g**2+2*g+4)
b=-2*g**4+3*g**3-18*g**2+64*g-32
c=32*g*(2*g**2-7*g+8)
P=a*t*t+b*t+c
assert s.expand(s.discriminant(P,t)+(7*g*g+8*g-16)*(6*g**3-17*g**2+18*g+8)**2)==0
T=s.Poly(s.cancel((1+z)**5*P.subs(g,z/(1+z))),z)
coeff=T.all_coeffs()[::-1]
for q,endpoint in zip(coeff[1:-1],[1,2,4,7]):
    assert q.subs(t,endpoint)>0 and q.subs(t,endpoint+1)<0
assert s.factor(P.subs(t,s.Rational(4,3))*9/4)==4*g**5-10*g**4+145*g**3-518*g**2+768*g-128
assert P.subs({t:s.Rational(4,3),g:s.Rational('0.18965452455')})<0
assert P.subs({t:s.Rational(4,3),g:s.Rational('0.18965452456')})>0
# Rebuild generators symbolically in host order, including partner exchange.
h=H.Cone3D(2)
V=[(x if i else 1)*s.Rational(1,1+(i==j)) for _,i,j in h.sites]
K=s.zeros(6)
for u,v in h.links:
    i,j=h.sites.index(u),h.sites.index(v)
    K[i,j]=K[j,i]=(1+x)/2 if u[1]!=v[1] else (x if u[1] else 1)
for i,key in enumerate(h.sites):
    j=h.sites.index(h.partner[key])
    K[i,j]=g*(V[i]+V[j])/2
L=(K-s.diag(*[sum(K[:,j]) for j in range(6)]))*s.diag(*[1/v for v in V])
R=s.Matrix(E.fine_pooled(h))
for ratio in [Q(3),Q(9,7),Q(5)]:
    for setting in [Q(0),Q(1,4),Q(1),Q(4)]:
        assert L.subs({x:ratio,g:setting})==s.Matrix(E.generator(custom([Q(1),ratio]),setting))
W=R[:1,:];Y=R
for _ in range(4):
    W=(W*L).applyfunc(s.cancel)
    Y=Y.col_join(W)
# reorder to E00 E10 E11 I00 I01 I11
ix=[h.sites.index(k) for k in [('E',0,0),('E',1,0),('E',1,1),('I',0,0),('I',0,1),('I',1,1)]]
assert s.cancel(Y[:,ix].det(method='domain-ge')+(x-1)**8*(x+1)**2*P.subs(t,(x-1)**2/x)/(512*x**5))==0
print('symbolic determinant, discriminant, thresholds and 12 independent arena substitutions passed')
print('ascending coefficients after interval transform:',coeff)
A=L.subs(g,0)
B=L.diff(g)
repair=Y[:5,:].col_join((R*A*B)[:1,:])
assert s.cancel(repair.det(method='domain-ge')+
    (x-1)**8*(x+1)**2*((3*g*g-5*g+2)*(x-1)**2+16*x)/(512*x**6))==0
print('single scalar repair determinant passed')
