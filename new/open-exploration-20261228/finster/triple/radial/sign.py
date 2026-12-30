"""W angular directions at and outside the D contact. Exact signs on the whole interval."""
import sympy as s
if not __debug__:raise SystemExit("requires assertions")
i,z=s.symbols("i z")
P=(10+10*i*i-27*i)/100
T=s.Rational(1,5)-P
M=i+P
N=T+i*M
F=s.cancel((T-M*i)/P)
u=s.Rational(477847,10**6)*9/25
assert u>s.Rational(4,10)**2
assert s.Rational(3620337,10**6)<2*s.Rational(4,10)*5
assert 50*s.Rational(11,50)**2*s.Rational(1,50)**2/10000 < s.Rational(1,10**7)
def nonnegative(name,t):
    f=s.cancel(t.subs(i,(10+11*z)/(50+50*z)))
    a,b=s.fraction(f)
    assert min(s.Poly(a,z).all_coeffs())>=0
    assert min(s.Poly(b,z).all_coeffs())>0
    print(name,f)
nonnegative('P',P)
nonnegative('F',F)
for n in [2,10]:
    D=s.factor((-F/n+T)**2-i*(F/n-M)**2-((1-i)/n-P)*(F**2/n-N))
    price=2*(1-i)/n-2*P
    nonnegative('minus D/U - 1/250',-D-s.Rational(1,250))
    nonnegative('price - 3/50',price-s.Rational(3,50))
    for a in [s.Rational(1,5),s.Rational(11,50)]:
        print(n,'mark',a,'D/U',D.subs(i,a),'J-G',price.subs(i,a))
