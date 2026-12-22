import math
L=2.0; N=20000; h=L/N
J=lambda x: math.sin(3*x)+0.4*x*x-0.7
dJ=lambda x: 3*math.cos(3*x)+0.8*x
f=lambda x: 1+0.3*math.cos(x); l=lambda x: 0.5*x
def integ(F): return sum(F((i+0.5)*h) for i in range(N))*h
for name,g,dg in [("g=1",lambda x:1.0,lambda x:0.0),("g=xi",lambda x:x,lambda x:1.0),("g=2+xi^2",lambda x:2+x*x,lambda x:2*x)]:
    lhs=-integ(lambda x:g(x)*(-dJ(x)+f(x)-l(x)))   # -dG/dm
    # cone at xi=0, n=+xi; J.n = j_out - j_in at xi=0 -> j_in - j_out = -J(0)
    surf=g(0)*(-J(0)); grad=integ(lambda x:J(x)*dg(x)); src=integ(lambda x:g(x)*(l(x)-f(x)))
    leak=g(L)*J(L)   # nu=+xi at xi=L
    print(name, lhs, surf-grad+src+leak, lhs-(surf-grad+src+leak))
