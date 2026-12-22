from fractions import Fraction as F
import math, random
random.seed(5)
rnd = lambda: F(random.randint(1,9), random.randint(1,9))
ringP = lambda i: F(2*(i+1), 2*i+1); ringQ = lambda i: F(2*(i+1), 2*i+3); one = lambda i: F(1)
def places(n, m=None):                       # (i, j): radius band i, depth band j; j <= i, j < n; i < m (m = n is the coupled core)
    m = n if m is None else m
    return [(i,j) for i in range(m) for j in range(min(i,n-1)+1)]
tri = lambda z: F(1) if z[1] < z[0] else F(1,2)
dep = lambda n,z: F(z[0]-z[1], n)
count = lambda n,z: tri(z)*(F(z[0])+F(1,2))/n**3
def law(pD,qD,pA,qA,wlink=None,wplace=None):
    def k(x,y):
        (i,j),(i2,j2) = x,y; r = F(0)
        if j == j2:
            if i2 == i+1: r += pD(i)*(wlink(i) if wlink else 1)
            if i == i2+1: r += qD(i2)*(wlink(i2) if wlink else 1)
        if i == i2:
            if j2 == j+1: r += pA(j)
            if j == j2+1: r += qA(j2)
        return r/tri(x)*(wplace(x) if wplace else 1)
    return k
def netflow(k,u,P):
    S = set(P)
    nb = lambda x: [y for y in ((x[0]+1,x[1]),(x[0]-1,x[1]),(x[0],x[1]+1),(x[0],x[1]-1)) if y in S]
    return {x: sum(k(y,x)*u[y] - k(x,y)*u[x] for y in nb(x)) for x in P}
def drift(k,n,P):
    S = set(P)
    nb = lambda x: [y for y in ((x[0]+1,x[1]),(x[0]-1,x[1]),(x[0],x[1]+1),(x[0],x[1]-1)) if y in S]
    return {x: sum(k(x,y)*(dep(n,y)-dep(n,x)) for y in nb(x)) for x in P}

print("1. Along distance 1 from the centre line, at heights 0.1, 0.5, 0.9:")
for h in (0.1,0.5,0.9):
    r=1.0; D=1-h
    print(f"   h={h}: departure d={r-D:.2f}   tilt ratio q={(r-D)/(r+D):.3f}   r^2-(1-h)^2={r*r-D*D:.2f}   landing height of the arm down = 1-r = {1-r:.1f}")
print("   (the first three change along the edge; only the landing height is constant there)")

print("\n2. Round the axis: share of the diagonal cell's ring volume that lies outside the cone")
for kk in range(4):
    frac = (F(kk,2)+F(1,3))/(F(kk)+F(1,2))
    print(f"   cell {kk}: share = {frac} = 1/2 + {frac-F(1,2)}   (cell size)/(12 x centre radius) = {F(1,12)/(F(kk)+F(1,2))}   match={frac-F(1,2)==F(1,12)/(F(kk)+F(1,2))}   on-file weight uses 1/2")

print("\n3. Drift of departure at a place with all four links (rate at which one unit there gains departure)")
n=6; P=places(n); S=set(P)
full = [x for x in P if all(y in S for y in ((x[0]+1,x[1]),(x[0]-1,x[1]),(x[0],x[1]+1),(x[0],x[1]-1)))]
cr = drift(law(ringP,ringQ,one,one),n,P); cf = drift(law(one,one,one,one),n,P)
print("   ring medium: c = 1/(n^2 r) at every such place:", all(cr[x] == 1/(n*(F(x[0])+F(1,2))) for x in full), "; flat medium (all rates 1): c = 0:", all(cf[x]==0 for x in full), "; places tested:", len(full))

print("\n4. Open baseline: the same ring rates continued past distance 1 (radius bands up to 3n)")
n=4; m=3*n; P=places(n,m); k=law(ringP,ringQ,one,one); u={x:rnd() for x in P}; nf=netflow(k,u,P); c=drift(k,n,P)
core=[x for x in P if x[0]<n]
print("   total conserved:", sum(nf.values())==0, "; dG/dm = sum c u over all cells:", sum(dep(n,x)*nf[x] for x in P)==sum(c[x]*u[x] for x in P))
print("   former edge places now drift outward like the rest:", all(c[(n-1,j)] == 1/(n*(F(n-1)+F(1,2))) for j in range(1,n-1)))
Lam = {j: k((n-1,j),(n,j))*u[(n-1,j)] - k((n,j),(n-1,j))*u[(n,j)] for j in range(n)}
kc = lambda x,y: k(x,y) if (x[0]<n and y[0]<n) else F(0)
inside = sum(dep(n,x)*v for x,v in netflow(kc,{x:u[x] for x in core},core).items())
print("   core: d(total)/dm = -leak:", sum(nf[x] for x in core)==-sum(Lam.values()), "; dG_core/dm = links inside - sum d(n-1,j) x leak_j:", sum(dep(n,x)*nf[x] for x in core)==inside-sum(dep(n,(n-1,j))*Lam[j] for j in range(n)))

print("\n5. Route A, two lattice versions (beta = 2)")
n=6; P=places(n); beta=2
wl = lambda i: F(n-1-i, n)**beta                       # link between radius bands i and i+1, face at (i+1)/n
kA1 = law(ringP,ringQ,one,one,wlink=wl); pi = {x: count(n,x) for x in P}
print("   A1 links weakened toward the face: balanced against the count:", all(kA1(x,y)*pi[x]==kA1(y,x)*pi[y] for x in P for y in P if abs(x[0]-y[0])+abs(x[1]-y[1])==1), "; face link rate:", wl(n-1))
cA1 = drift(kA1,n,P); print("      drift of departure at (i,1): ", [f"{float(cA1[(i,1)]):+.4f}" for i in range(2,n)])
wp = lambda x: (1 - (F(x[0])+F(1,2))/n)**beta           # place slowed by its own landing height
kA2 = law(ringP,ringQ,one,one,wplace=wp); pi2 = {x: count(n,x)/wp(x) for x in P}
print("   A2 places slowed by their own landing height: balanced against count/slowing:", all(kA2(x,y)*pi2[x]==kA2(y,x)*pi2[y] for x in P for y in P if abs(x[0]-y[0])+abs(x[1]-y[1])==1))
print("      share of the resting pattern in the last radius band, n = 6, 12, 24:", [f"{float(sum(count(N,x)/((1-(F(x[0])+F(1,2))/N)**beta) for x in places(N) if x[0]==N-1)/sum(count(N,x)/((1-(F(x[0])+F(1,2))/N)**beta) for x in places(N))):.3f}" for N in (6,12,24)])
print("   mean time to reach the last cell of a line, links weakened as (1-r)^beta, finer and finer cells:")
for b in (0.5,1,2):
    row=[]
    for N in (10,100,1000,10000):
        l=1.0/N; row.append(sum(l*l*(i+1)/((1-(i+1)*l)**b) for i in range(N-1)))
    print(f"      beta={b}: ", ["%.3f"%v for v in row])

print("\n6. Route C: uniform loss everywhere")
n=5; m=2*n; P=places(n,m); k=law(ringP,ringQ,one,one); u={x:rnd() for x in P}; nf=netflow(k,u,P)
def dM(lam):
    ud={x:nf[x]-lam*u[x] for x in P}; G=sum(dep(n,x)*u[x] for x in P); U=sum(u.values())
    return (sum(dep(n,x)*ud[x] for x in P) - (G/U)*sum(ud.values()))/U
print("   rate of change of G/total with loss 0 and with loss 7/10:", dM(F(0))==dM(F(7,10)), " (uniform loss leaves the mean departure alone)")
for lam in (0.1,0.01,0.001):
    kk=1.0; rho = 1 + lam/(2*kk) - math.sqrt((lam/(2*kk))**2 + lam/kk)
    print(f"   line of cells, rate 1 per link, loss {lam}: decay length in cells = {-1/math.log(rho):.3f}   sqrt(rate/loss) = {math.sqrt(kk/lam):.3f}")
