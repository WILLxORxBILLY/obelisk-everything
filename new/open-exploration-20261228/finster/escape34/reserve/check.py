import sys
from pathlib import Path
assert __debug__
import sympy as s
from itertools import combinations_with_replacement
v,w,u=s.symbols('v w u')
P=lambda t:s.Poly(t,u,v,w,domain=s.QQ)
f=P(1+v+w)
p=P(2*v);q=P(2*w);h=q+P(u)
# Homogenized h=q+u
R=h+f
z=[(R+f+p)**2,(R+f-p)**2,(h+q)**2,(h-q)**2]
M=sum(z).mul_ground(s.Rational(1,4)); Q=sum(t*t for t in z).mul_ground(s.Rational(1,4))
g2=(R+f+p)*(R+f-p)*(h+q)*(h-q)
V=Q-M*M
F=86*V+14*(M*M-g2)
A=78*V-26*(M*M-g2)
H=sum(z[i]*z[j]*z[k] for i,j,k in combinations_with_replacement(range(4),3))
e2=8*M*M-2*Q
L=(f*f-P(v+w)**2)**2
J=(R+f)*(h-q)
g0=(R+f)*(h-q.mul_ground(s.Rational(1,2)))
g3=(3*g2-g0*g0)*g0
def pieces(b):
    loss=(8400*f*f+5300*J*b)*L
    T=53*F*f*f-loss
    B=5300*(H-10*g3)*f*f-24*M*T
    return 53*A*f*f-loss,T,B
b=s.Rational(11773056,10**7)
U,T,B=pieces(b)
def cut(B):return s.Poly.from_dict({k:n for k,n in B.as_dict().items() if n>0},B.gens,domain=s.QQ)
N=841*e2*T*T-4*cut(B)**2
bad=[k for k,n in N.as_dict().items() if n<0]
assert len(bad)==5
assert all(min(x.as_dict().values())>=0 for x in [U,T,J,L,e2])
beta=4-168/(24+s.Rational(29,2)*s.sqrt(6))
assert s.Rational(11773,10000)<beta<b
t0=cut(pieces(1)[2])
assert t0+cut(B)==cut(pieces(1)[2]+B)
slope=(cut(B)-t0).mul_ground(1/(b-1))
def value(x):
    _,t,r=pieces(x)
    return 841*e2*t*t-4*(t0+(x-1)*slope)**2
polys=[value(x) for x in (0,1,2)]
for k in bad:
    a,c,d=[p.coeff_monomial(k) for p in polys]
    assert s.simplify(a+(c-a)*beta+(d-2*c+a)*beta*(beta-1)/2)==0
print('Exact radical exceptions',bad)
out='u,v,w,square,T,B,Bpositive,N\n'
keys=sorted(set().union(*(p.as_dict() for p in [U,T,B,N])))
positive=cut(B)
for k in keys:
    out+=','.join(map(str,(*k,*(p.coeff_monomial(k) for p in [U,T,B,positive,N]))))+'\n'
if '--write' in sys.argv:Path('polars.csv').write_text(out)
assert out==Path('polars.csv').read_text()
print(len(keys),'distinct monomials, complete coefficient ledger PASS')
x=s.symbols('x',positive=True)
D=24*(x+1)+s.Rational(29,2)*s.sqrt(6*(1+x)**2-8*x)
gap=4*x-(168*x*x+48*x+40)/D
assert gap.subs(x,1)==s.Rational(84,53) and s.simplify(s.limit(gap/x,x,s.oo)-beta)==0
for m,c in [(1,0),(2,s.Rational(1,2)),(3,s.Rational(4,3))]:
    assert s.Rational(84,53)+beta*c>m*s.Rational(25,24)
print('Sharp constants and one-, two-, three-plane thresholds PASS')
for count,ratio,inv in [(1,0,160),(2,s.Rational(1,9),1000),(3,s.Rational(11,50),2000)]:
    price=s.Rational(84,53)+s.Rational(11773,10000)*4*ratio/(1-ratio)**2
    floor=s.Rational(157,150)-s.Rational(16,3*inv)-count/(9*price)
    assert floor>s.Rational(47,50)
    print(count,'blocks with tail. Rational lower bound',floor)
