"""Exact two-sign marginal and purification checks. Decimal only at the chart."""
from fractions import Fraction as F
from decimal import Decimal as D, getcontext
if not __debug__:raise RuntimeError('enable assertions')
def circle(l):
    return (1-l*l)/(1+l*l),2*l/(1+l*l)
n=0
for i in range(1,27):
    b,h=circle(F(i,26))
    p,q=(1+b)/2,(1-b)/2
    for j in range(27):
        u,w=circle(F(j,26))
        t,c=h*u,h*w
        assert b*b+c*c+t*t==1
        x=c*c/(4*(1+t))
        assert 0<=x<=p*q
        # sqrt(rho) times sqrt(1+t). Its two signed off-diagonals are ±c/2.
        a,d=p+t/2,q+t/2
        assert a*d>=c*c/4
        assert (a*a+c*c/4)/(1+t)==p and (d*d+c*c/4)/(1+t)==q
        assert (a+d)*(c/2)/(1+t)==c/2
        # For both conditional purifications the off-diagonal signs cancel.
        assert a*a==(p-x)*(1+t) and d*d==(q-x)*(1+t)
        assert c*c==4*x*(a+d)**2/(1+t)
        transverse=(p*a*a+q*d*d+h*a*d)/(1+t)
        axial=(1+b*b+h*t)/2
        assert 0<transverse<=axial<=1
        assert (transverse==axial)==(b*c==0)
        assert (axial==1)==(c==0)
        n+=1
print(n,'rational square roots, returned marginals, leakage, strict gap and endpoints passed')
getcontext().prec=55
p,q=D(13)/14,D(1)/14
v=D(4)/147
t=(4*p*q-v).sqrt()
x=v/(4*(1+t))
perp=((p*(p-x)).sqrt()+(q*(q-x)).sqrt())**2
axial=1-2*p*q+(p*q).sqrt()*t
assert (str(axial)[:14],str(perp)[:14])==('0.993013287087','0.990796287922')
print('Counted chart x %.12f diameter %.12f transverse %.12f'%(x,axial,perp))
print('PASS')
