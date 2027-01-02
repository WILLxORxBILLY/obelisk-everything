"""Independent algebraic reader, interval constants, moment integration, swaps."""
import sympy as sy
from flint import arb,ctx
from fractions import Fraction as F

assert __debug__
ctx.prec=160
v=(arb(47)/7).sqrt()
k=1/(1+v); b=1-2*k; d=lambda x:3/arb(100)+(arb(4)/5+11/(100*k))*x
p=lambda q:arb(q)/100
r=arb(32)/75
assert d(p(18))>p(28)*p(82) and d(p(35))<2*r*p(65)
assert d(p(89))>2*r
def g(x,y):
    return d(x)*(x+b)-d(x)**2/(4*y)-(y-p(14))*(1-x)**2-p(94)*x*x
for a,h,f in [(0,18,lambda x:g(x,p(14))),(35,89,lambda x:g(x,r)),(89,100,lambda x:g(x,p(60))+p(46)*(1-x)**2),(89,100,lambda x:g(x,r)+(d(x)-2*r)**2/(4*r))]:
    u,w=f(p(a)),f(p(h))
    assert u>p(0) and w>p(0) and f(p((a+h)/2))>(u+w)/2
# Verify the double-contact identity, and the rank-sensitive numerator.
s,t,z,x=sy.symbols('s t z x')
a=sy.Rational
expr=(a(3,100)+(a(4,5)+a(11,100)/t)*s)*(2*s-2*t)+a(7,50)*(1-s)**2-a(47,50)*s*s
assert sy.cancel(expr-(a(4,5)+a(22,100)/t)*(s-t)**2-(7*(1-t)**2-47*t*t)/50)==0
M,Q,P=sy.symbols('M Q P')
assert sy.expand(((4*M)**3-3*4*M*4*Q+8*P)*M-8*(4*M*M-Q)*(2*M*M-Q)-8*(P*M-Q*Q))==0
assert abs(p(14)*v*v-p(94))<arb("1e-40")
print('Arb dual and exact double contact. Cubic power sum identity passed.')
def integral(b,h,u):
    return (1-b)*u**4/2-4*h*u**5/5+h*h*u**6/3
for beta,n in [(b,1028),(p(45),1200)]:
    t0=1-beta.sqrt();I=integral(beta,arb(1),t0)
    assert t0<p(34)
    assert integral(beta,arb(1)/5,arb(1))/2>46*I
    for i in range(660,800):
        u=arb(i)/1000;U=u+arb(1)/1000
        assert integral(beta,1-u,arb(1))/2>I*sum(int(sy.binomial(3+2*j,3))*U**(2*j) for j in range(5))
    for i in range(1,5):
        for j in range(i+1):
            assert sy.binomial(2*i,j*2)*(2*i+1)>=sy.binomial(i,j)*(2*j+1)*(2*i-2*j+1)
    for i in range(20000):
        u=arb(i)/10000
        f=1+u+3*u*u/4
        if i<6400:f+=u**3/2+5*u**4/16
        assert n*I*f>1+u+arb(1)/10000-beta
    print('Integral by intervals. Strict packing below',n)
assert b+arb("2.72")*16/(250000*p(3))<p(45)
# Trace-one test. PSD structure is checked only in this algebraic example.
for m,h in [(10,-F(1,9)),(16,-F(1,15)),(20,-F(19,581))]:
    c=h+(1-h)/m
    assert (c==0)==(m!=20)
    for n in range(2,m):
        e=h+(1-h)/n;T=n*(n-1)/(1-h)
        assert (e-h)**2*T==1-e and (e-c)/(e-h)==F(m-n,m)
        if m==20:
            p0=-h/(1-h)
            assert 1-19*p0==F(239,600)
            assert h+(1-h)*(1-n*p0)/(m-n)>0
        for i in range(n):
            rr=[(e-h)*T/n*(1-(1 if j==i else -F(1,n-1))) for j in range(n)]
            assert sum(rr)==n-1 and rr[i]==0 and sorted(rr)==[0]+[1]*(n-1)
            assert h+(1-h)*(sum(t*t for t in rr)+1)/(1+sum(rr))**2==e
    print('Actual table',m,'c',c,'all proper swaps passed')
print('20 rows fail closure. Omitted positive response detected.')
