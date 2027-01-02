"""Exact connected-interval proof controls and adversaries. No price evaluated by floating point."""
from fractions import Fraction as F
import sympy as s
if not __debug__:raise RuntimeError
B,k,r,x,t,m,N,Q,H,b,h,p,u,A=s.symbols('B k r x t m N Q H b h p u A')
def eq(x): assert s.cancel(x)==0,x
def beta(x):return 4*x/(1+4*x)
def price(q):return (25-30*q)/7
z=F(7,172)
assert list(map(lambda x:price(beta(x)),(F(1,26),z,F(11,76))))==[3,F(104,35),2]
eq((1-b)*Q-(1-2*b)*H-(2*Q+8*H)/12+(s.Rational(5,6)-b)*(2*H-Q))
eq((t**2/(2*B)-t*u+B*u*u/2)-(t-B*u)**2/(2*B))
gap=(B-1)*r*r+2*r-B-9
eq(gap-((B-2+(r+1)/(r-1))*(r*r-1)-12))
eq(gap.subs(r,(B+1)/(B-1))-4*(3-B)/(B-1))
eq(((b*b+h*h+k*k)/(2*k)-m-(B-k)/k*(m-(B+k)/2)).subs(m,(b*b+h*h+B*B)/(2*B)))
v=(t*N-A)/(B/2-1+t*t/(2*B))
eq(s.diff(v,t)*(B*B-2*B+t*t)**2/(2*B)-N*(B*B-2*B-t*t)-2*A*t)
eq((v.subs(t,(A+6)/N)-12*B*N*N/((6+A)**2+B*(B-2)*N*N)))
d=s.symbols('d')
eq(s.fraction(s.cancel(v.subs(t,(A+d)/N)-B*N*N/(A+d)))[0].subs(d**2,A*A+B*(B-2)*N*N))
eq((s.Rational(7,15)*(7-B/2-s.Rational(7,2))).subs(B,price(b))-(s.Rational(4,5)+b))
print('Cap, dual square, threshold factor and both radial branches matched')
assert F(1023,1060)*F(2,15)+F(37,1060)*F(12,37)==F(7,50)
assert F(37,1060)*F(25,148)==F(5,848)
assert F(7,15)*(F(104,70)-1)==F(17,75)
print('Stability weight 5/848, radial coefficient 17/75')
def witness(B,r,p):
    x=r*r-1;N2=1+(r-1)**2*p*p/(x*x)
    z=1+(6+p*p/2)/x
    T=7+p*p/(2*x)
    derivative=(2*T*z-14*B*N2)/30
    gap=(T*T-7*B*N2-49+7*B)/30
    assert (B+1)/(B-1)<r and x>1 and x*(B-1)<6
    assert derivative>0 and gap<0
    assert gap==7*p*p/(30*x)*(1-B*(r-1)/(r+1))+p**4/(120*x*x)
    print('Two-site scalar miss',-gap,'positive derivative',derivative)
witness(F(22,7),F(97,50),F(1,20))
q=F(104,35);p=F(1,5)
case=((7+p*p)**2-7*q*((1+p*p)**2+8*p*p))/30
assert 0<case<F(47,50)
print('Two-sided scalar witness',case,'actual self price at least',F(14,100)*(3+p*p)**2)
assert F(14,100)*(3+p*p)**2>F(47,50)
# At R=3, p=2, n=0, against R=1 with no split, mean R^2 exactly 2.
# The raw scalar estimate fails and the optimized test proves the price.
raw=((7+F(1,4))**2-F(104,5)*(1+F(1,2)**2))/30
assert raw<F(47,50)
v=12*q*80/(16**2+q*(q-2)*80)
assert v<8
print('Raw estimate',raw,'charged guarantee',F(47,50)+F(17,75)*(1-v/8))
