import cmath, math, random
random.seed(7)
ok = lambda a,b,t=1e-9: abs(a-b) <= t*(1+abs(a)+abs(b))

print("1. WAVE SPLIT, n from the cone into the outside, xi along n, toward the cone = exp(-i k xi)")
k=1.7; A=0.9+0.2j; B=0.3-0.5j
for xi in (0.0, 0.37, 2.1):
    psi  = A*cmath.exp(-1j*k*xi) + B*cmath.exp(1j*k*xi)
    dpsi = -1j*k*A*cmath.exp(-1j*k*xi) + 1j*k*B*cmath.exp(1j*k*xi)
    pin  = 0.5*(psi + (1j/k)*dpsi); pout = 0.5*(psi - (1j/k)*dpsi)
    X, Y = (dpsi/psi).real, (dpsi/psi).imag
    ratio_modes = (abs(A)**2-abs(B)**2)/(abs(A)**2+abs(B)**2)
    ratio_logd  = -2*k*Y/(k*k+X*X+Y*Y)
    Jn = (psi.conjugate()*dpsi).imag            # net flux along +n, up to a positive constant
    print(f"   xi={xi}: psi_in ok={ok(pin, A*cmath.exp(-1j*k*xi))} psi_out ok={ok(pout, B*cmath.exp(1j*k*xi))} "
          f"ratio {ratio_modes:+.6f} vs {ratio_logd:+.6f}  J.n={Jn:+.4f} vs k(|B|^2-|A|^2)={k*(abs(B)**2-abs(A)**2):+.4f}  |psi|^2*Y={abs(psi)**2*Y:+.4f}")
r = B/A
psi0 = A+B; dpsi0 = -1j*k*A + 1j*k*B
print(f"   surface condition: d_n psi/psi = {dpsi0/psi0:.6f}  vs  -ik(1-r)/(1+r) = {-1j*k*(1-r)/(1+r):.6f}")
for rr in (0.0, 0.5, 1.0, 1.4):
    I=1.0; print(f"   real r={rr}: share back={rr*rr:.2f}  (j_in-j_out)/(j_in+j_out)={(1-rr*rr)/(1+rr*rr):+.3f}")

print("\n2. ENDPOINT FORM: (G' - G)/(G' + G) = tanh(half the log difference); consecutive windows compose")
for _ in range(4):
    G0,G1,G2 = [random.uniform(0.05,5) for _ in range(3)]
    f=lambda a,b:(a-b)/(a+b)
    x,y,z = f(G0,G1), f(G1,G2), f(G0,G2)
    print(f"   G={G0:.3f},{G1:.3f},{G2:.3f}: tanh ok={ok(x, math.tanh(0.5*math.log(G0/G1)))}  x={x:+.4f} y={y:+.4f}  direct={z:+.4f}  (x+y)/(1+xy)={(x+y)/(1+x*y):+.4f}  sum={x+y:+.4f}")
G=3.0
for dm in (1.0, 0.1, 0.01):
    rate=-0.8   # d ln G / dm
    G1 = G*math.exp(rate*dm)
    print(f"   window {dm}: reading={(G-G1)/(G+G1):+.6f}   -(1/2) dlnG/dm x window={-0.5*rate*dm:+.6f}")
print("   same endpoints (gap 4 -> 3), turnover 1 vs 9: endpoint form", f"{(4-3)/(4+3):+.4f}", "both times; stream form", f"{(1-0)/(1+0):+.4f}", "vs", f"{(5-4)/(5+4):+.4f}")

print("\n3. THE BOOK ON FILE: outside total, from the SurfaceBook definitions, random non-negative entries")
nx, ns = 5, 4
for trial in range(3):
    inS  = [[random.random() for s in range(ns)] for x in range(nx)]
    for x in range(nx):
        t=sum(inS[x])*random.uniform(1.0,1.6); inS[x]=[v/t for v in inS[x]]          # rows sum <= 1
    outS = [[random.random() for x in range(nx)] for s in range(ns)]
    for s in range(ns):
        t=sum(outS[s])*random.uniform(1.0,1.6); outS[s]=[v/t for v in outS[s]]
    cast=[random.uniform(0,3) for _ in range(nx)]; supply=[random.uniform(0,2) for _ in range(nx)]
    lossP=[random.uniform(0,1) for _ in range(nx)]; lossS=[random.uniform(0,1) for _ in range(ns)]
    own=[random.uniform(0,1) for _ in range(ns)]; rho=[random.random() for _ in range(ns)]
    arriving=[sum(inS[x][s]*cast[x] for x in range(nx)) for s in range(ns)]
    back=[rho[s]*arriving[s] for s in range(ns)]; taken=[(1-rho[s])*arriving[s] for s in range(ns)]   # surface line
    returned=[sum(outS[s][x]*(back[s]+own[s]) for s in range(ns)) for x in range(nx)]
    placeRate=[supply[x]-cast[x]+returned[x]-lossP[x] for x in range(nx)]
    storeRate=[taken[s]-own[s]-lossS[s] for s in range(ns)]
    lostIn=sum((1-sum(inS[x]))*cast[x] for x in range(nx)); lostOut=sum((1-sum(outS[s]))*(back[s]+own[s]) for s in range(ns))
    lhs=-sum(placeRate)
    rhs=sum(taken[s]-own[s] for s in range(ns)) + lostIn + lostOut + sum(lossP) - sum(supply)
    tot=sum(placeRate)+sum(storeRate); losses=lostIn+lostOut+sum(lossP)+sum(lossS)
    print(f"   trial {trial}: -d(outside)/dm={lhs:+.6f}  net intake + transit losses + place losses - supply={rhs:+.6f}  ok={ok(lhs,rhs)} ; whole book: {tot:+.6f} vs supply - losses {sum(supply)-losses:+.6f} ok={ok(tot,sum(supply)-losses)}")

print("\n4. GAP RATE IN ONE DIMENSION: xi in [0, L], surface at 0, n = +xi; supply, loss and an open far edge")
L=2.0; N=200000; h=L/N
J  = lambda x: -1.3*math.exp(-x) + 0.4*math.sin(3*x) + 0.2
dJ = lambda x:  1.3*math.exp(-x) + 1.2*math.cos(3*x)
f  = lambda x: 0.5*math.exp(-2*x); l = lambda x: 0.3 + 0.2*x
for name,g,dg in (("g = 1", lambda x:1.0, lambda x:0.0), ("g = xi", lambda x:x, lambda x:1.0), ("g = xi/(xi+1)", lambda x:x/(x+1), lambda x:1/(x+1)**2)):
    mid=[(i+0.5)*h for i in range(N)]
    dGdm = sum(g(x)*(-dJ(x)+f(x)-l(x)) for x in mid)*h                       # direct
    surface = g(0)*(-J(0))                                                    # g (j_in - j_out), since J.n = j_out - j_in
    transport = -sum(J(x)*dg(x) for x in mid)*h
    netloss = sum(g(x)*(l(x)-f(x)) for x in mid)*h
    leak = g(L)*J(L)
    print(f"   {name:<14} -dG/dm direct={-dGdm:+.6f}   surface {surface:+.4f} + transport {transport:+.4f} + net loss {netloss:+.4f} + leak {leak:+.4f} = {surface+transport+netloss+leak:+.6f}  ok={ok(-dGdm, surface+transport+netloss+leak, 1e-6)}")
