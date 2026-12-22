import math
L=2.0
# cone at xi=0, n=+xi (from cone into outside). Region Omega=[0,L]; other edge xi=L with nu=+xi.
def u(x,m): return 1+0.5*math.sin(x+m)+0.2*x*x*math.cos(m)
def J(x,m): return 0.3*math.cos(2*x-m)+0.1*x*m
def f_minus_l(x,m): # chosen so du/dm = -dJ/dx + (f-l)
    h=1e-6
    dudm=(u(x,m+h)-u(x,m-h))/(2*h); dJ=(J(x+h,m)-J(x-h,m))/(2*h)
    return dudm+dJ
def integ(F,a,b,N=4000):
    s=0;hh=(b-a)/N
    for i in range(N+1):
        w=1 if i in(0,N) else (4 if i%2 else 2)
        s+=w*F(a+i*hh)
    return s*hh/3
m=0.7
for name,g,dg in [("g=1",lambda x:1.0,lambda x:0.0),("g=xi",lambda x:x,lambda x:1.0)]:
    G=lambda mm: integ(lambda x:g(x)*u(x,mm),0,L)
    h=1e-5; lhs=-(G(m+h)-G(m-h))/(2*h)
    Jn=J(0,m)            # J.n at cone, = j_out - j_in
    surf=g(0)*(-Jn)      # g (j_in - j_out)
    transport=-integ(lambda x:J(x,m)*dg(x),0,L)
    vol=integ(lambda x:g(x)*(-f_minus_l(x,m)),0,L)   # g(l-f)
    leak=g(L)*J(L,m)
    print(name,"lhs",lhs,"rhs",surf+transport+vol+leak)
