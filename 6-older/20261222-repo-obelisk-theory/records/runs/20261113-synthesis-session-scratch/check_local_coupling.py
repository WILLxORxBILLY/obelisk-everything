from fractions import Fraction as F
import random
random.seed(23)
def places(n): return [(i,j) for i in range(n) for j in range(i+1)]
def tri(z): return F(1) if z[1] < z[0] else F(1,2)
def volP(n,z): return tri(z)*(F(z[0])+F(1,2))/n**3
def dep(n,z): return F(z[0]-z[1], n)
def half4(pD,qD,pA,qA):
    def k(x,y):
        (i,j),(i2,j2) = x,y; r = F(0)
        if j == j2:
            if i2 == i+1: r += pD(i)
            if i == i2+1: r += qD(i2)
        if i == i2:
            if j2 == j+1: r += pA(j)
            if j == j2+1: r += qA(j2)
        return r/tri(x)
    return k
def netflow(k,u,P): return {x: sum(k(y,x)*u[y] - k(x,y)*u[x] for y in P) for x in P}
rnd = lambda: F(random.randint(1,9), random.randint(1,9))
def prof(n):
    t = [rnd() for _ in range(n+3)]; return lambda i: t[i+1]
ringP = lambda i: F(2*(i+1), 2*i+1); ringQ = lambda i: F(2*(i+1), 2*i+3); one = lambda i: F(1)

def solve(A,b):                      # exact Gaussian elimination
    n=len(b); M=[row[:]+[b[r]] for r,row in enumerate(A)]
    for c in range(n):
        p=next(r for r in range(c,n) if M[r][c]!=0); M[c],M[p]=M[p],M[c]
        pv=M[c][c]; M[c]=[v/pv for v in M[c]]
        for r in range(n):
            if r!=c and M[r][c]!=0:
                f=M[r][c]; M[r]=[a-f*bv for a,bv in zip(M[r],M[c])]
    return [M[r][n] for r in range(n)]

print("A. Local coupling: stores act on surface places only; arrival = a_k * (amount on the surface place)")
for n,(pD,qD,pA,qA),name in ((4,(prof(4),prof(4),prof(4),prof(4)),"arbitrary rates"),(5,(ringP,ringQ,one,one),"ring medium")):
    P = places(n); k = half4(pD,qD,pA,qA); u = {x: rnd() for x in P}
    a = [rnd() for _ in range(n)]; rho = [F(random.randint(0,8),9) for _ in range(n)]; own = [rnd()/7 for _ in range(n)]
    Y = [(1-rho[kk])*a[kk]*u[(kk,kk)] - own[kk] for kk in range(n)]                    # net intake of band kk's store
    nf = netflow(k,u,P); ud = {x: nf[x] - (Y[x[0]] if x[0]==x[1] else 0) for x in P}   # composite local law
    dG = sum(dep(n,x)*ud[x] for x in P); dGmed = sum(dep(n,x)*nf[x] for x in P)
    # level currents
    lev = lambda x: x[0]-x[1]
    Fl = {l: sum(k(x,y)*u[x] - k(y,x)*u[y] for x in P for y in P if lev(x)==l and lev(y)==l-1) for l in range(1,n)}
    Ud = {l: sum(ud[x] for x in P if lev(x)==l) for l in range(n)}
    ok1 = (dG == dGmed); ok2 = (-dG == F(1,n)*sum(Fl.values()))
    ok3 = all(Fl[l] == sum(Y) + sum(Ud[m] for m in range(l)) for l in range(1,n))
    # second derivative: c(x) = sum_y k(x,y)(d(y)-d(x))
    c = {x: sum(k(x,y)*(dep(n,y)-dep(n,x)) for y in P) for x in P}
    d2 = sum(c[x]*ud[x] for x in P); d2med = sum(c[x]*nf[x] for x in P)
    cb = lambda kk: F(2,n)*((pD(kk) if kk+1<n else 0) + (qA(kk-1) if kk>0 else 0))
    ok4 = all(c[(kk,kk)] == cb(kk) for kk in range(n)) and (d2 == d2med - sum(cb(kk)*Y[kk] for kk in range(n)))
    ok5 = (sum(ud.values()) == -sum(Y))
    print(f"   {name}, n={n}: no direct store term in dG/dm={ok1}; -dG/dm = (1/n) sum of level currents={ok2}; F_l = intake + pile-up below level l={ok3}; second-derivative formula={ok4}; outside total falls by net intake={ok5}")

print("\nB. Outer edges open: what steps past r = 1 or above A's level is gone")
n=5; P=places(n); pD,qD,pA,qA = prof(n),prof(n),prof(n),prof(n); k=half4(pD,qD,pA,qA); u={x:rnd() for x in P}
Er, Eh = rnd(), rnd()
lam = {x: ((Er/tri(x))*u[x] if x[0]==n-1 else 0) + ((Eh/tri(x))*u[x] if x[1]==0 else 0) for x in P}   # exit flow, half cells doubled
nf = netflow(k,u,P); ud = {x: nf[x]-lam[x] for x in P}
print("   outside total falls by the leak:", sum(ud.values()) == -sum(lam.values()),
      "; dG/dm = link part - sum of (departure x exit flow):", sum(dep(n,x)*ud[x] for x in P) == sum(dep(n,x)*nf[x] for x in P) - sum(dep(n,x)*lam[x] for x in P),
      "; share of the leak that lowers G:", float(sum(dep(n,x)*lam[x] for x in P)/sum(lam.values())))
print("   closed edges: total on places conserved by the medium:", sum(nf.values()) == 0)

print("\nC. Steady stream: ring medium, closed outer edges, supply far out, stores taking at the surface (own = 0)")
for n in (3,4):
    P = places(n); idx = {x:t for t,x in enumerate(P)}; k = half4(ringP,ringQ,one,one)
    alpha = [rnd() for _ in range(n)]                       # (1 - rho_k) a_k
    supply = {x: (rnd() if x[0]-x[1] >= n-2 else F(0)) for x in P}
    A = [[F(0)]*len(P) for _ in P]; b = [-supply[x] for x in P]
    for x in P:
        for y in P:
            if x != y:
                A[idx[x]][idx[y]] += k(y,x); A[idx[x]][idx[x]] -= k(x,y)
        if x[0]==x[1]: A[idx[x]][idx[x]] -= alpha[x[0]]
    sol = solve(A,b); u = {x: sol[idx[x]] for x in P}
    Ytot = sum(alpha[kk]*u[(kk,kk)] for kk in range(n)); S = sum(supply.values())
    lev = lambda x: x[0]-x[1]
    Fl = {l: sum(k(x,y)*u[x] - k(y,x)*u[y] for x in P for y in P if lev(x)==l and lev(y)==l-1) for l in range(1,n)}
    Ds = sum(dep(n,x)*supply[x] for x in P)/S
    print(f"   n={n}: all amounts positive={all(v>0 for v in u.values())}; intake = supply={Ytot==S}; link transport lowers G at rate {float(F(1,n)*sum(Fl.values())):.6f} = intake x mean departure of the supply {float(S*Ds):.6f}: {F(1,n)*sum(Fl.values())==S*Ds}; innermost level current = intake: {Fl[1]==Ytot}")

print("\nD. Rest: every store in balance with its surface place; the pattern is then a multiple of the count")
for n in (2,3,4,6,12,40,200):
    P = places(n); num = sum(dep(n,x)*volP(n,x) for x in P); den = sum(volP(n,x) for x in P)
    print(f"   n={n:<4} mean departure of the count = {str(num/den):<14} = {float(num/den):.6f}")
n=4; P=places(n); k=half4(ringP,ringQ,one,one); phi=F(7,3); u={x:phi*volP(n,x) for x in P}
alpha=[rnd() for _ in range(n)]; own=[alpha[kk]*u[(kk,kk)] for kk in range(n)]
nf=netflow(k,u,P); ud={x: nf[x]-((alpha[x[0]]*u[x]-own[x[0]]) if x[0]==x[1] else 0) for x in P}
print("   pattern = level x count, own = taking at each band: at rest:", all(v==0 for v in ud.values()), "; G = level x (count's own G):", sum(dep(n,x)*u[x] for x in P) == phi*sum(dep(n,x)*volP(n,x) for x in P))
print("   continuum value of the mean departure of the count: 3/8 =", 3/8)
