from fractions import Fraction as F
import random
random.seed(11)
def places(n): return [(i,j) for i in range(n) for j in range(i+1)]          # (down cell i, across cell j), j <= i
def tri(z): return F(1) if z[1] < z[0] else F(1,2)                           # coneA: surface places are half cells
def mid(n,k): return (F(k)+F(1,2))/n
def volP(n,z): return tri(z)*mid(n,z[0])/n**2
def dep(n,z): return F(z[0]-z[1], n)                                         # departure of a place
def wall(pD,qD,pA,qA):                                                       # TheWall.wallRate, as defined on file
    def k(x,y):
        (i,j),(i2,j2) = x,y; r = F(0)
        if j == j2:
            if i2 == i+1: r += pD(i)
            if i == i2+1: r += qD(i2)
        if i == i2:
            if j2 == j+1: r += pA(j)
            if j == j2+1: r += qA(j2)
        return r
    return k
def half4(pD,qD,pA,qA):
    w = wall(pD,qD,pA,qA); return lambda x,y: w(x,y)/tri(x)                  # halfRate4 = wallRate / coneA(source)
def netflow(k,u,P): return {x: sum(k(y,x)*u[y] - k(x,y)*u[x] for y in P) for x in P}
rnd = lambda: F(random.randint(1,9), random.randint(1,9))
def prof(n):
    t = [rnd() for _ in range(n+2)]; return lambda i: t[i]

print("1. dG/dm for G = sum dep*u under halfRate4 with arbitrary profiles: direct, against surface-band links + interior links")
for n in (2,3,5):
    P = places(n); pD,qD,pA,qA = prof(n),prof(n),prof(n),prof(n); k = half4(pD,qD,pA,qA)
    u = {x: rnd() for x in P}; nf = netflow(k,u,P)
    direct = sum(dep(n,x)*nf[x] for x in P)
    band = sum(2*pD(kk)*u[(kk,kk)] - qD(kk)*u[(kk+1,kk)] for kk in range(n-1)) \
         + sum(2*qA(kk-1)*u[(kk,kk)] - pA(kk-1)*u[(kk,kk-1)] for kk in range(1,n))
    inner = sum(pD(i)*u[(i,j)] - qD(i)*u[(i+1,j)] for (i,j) in P if j < i and i+1 < n) \
          + sum(qA(j)*u[(i,j+1)] - pA(j)*u[(i,j)] for (i,j) in P if j+1 < i)
    total = sum(nf.values())
    print(f"   n={n}: direct={float(direct):+.6f}  band/n={float(band/n):+.6f}  interior/n={float(inner/n):+.6f}  sum={float((band+inner)/n):+.6f}  exact match={direct==(band+inner)/n}  total amount rate={total}")

print("\n2. General identity: sum_x g(x) netFlow(x) = sum_{x,y} k(x,y) u(x) (g(y)-g(x)), any weight g")
n=4; P=places(n); k=half4(prof(n),prof(n),prof(n),prof(n)); u={x:rnd() for x in P}; g={x:rnd() for x in P}; nf=netflow(k,u,P)
print("   exact match:", sum(g[x]*nf[x] for x in P) == sum(k(x,y)*u[x]*(g[y]-g[x]) for x in P for y in P))

print("\n3. Ring medium (ringP, ringQ, flat across): balance against the count of places, link conductances, gradient form")
ringP = lambda i: F(2*(i+1), 2*i+1); ringQ = lambda i: F(2*(i+1), 2*i+3); one = lambda i: F(1)
for n in (2,3,6):
    P = places(n); k = half4(ringP,ringQ,one,one); pi = {x: volP(n,x) for x in P}
    bal = all(k(x,y)*pi[x] == k(y,x)*pi[y] for x in P for y in P)
    cd = all(k(x,(x[0]+1,x[1]))*pi[x] == F(x[0]+1, n**3) for x in P if x[0]+1 < n)
    ca = all(k(x,(x[0],x[1]+1))*pi[x] == (F(x[0])+F(1,2))/n**3 for x in P if x[1]+1 <= x[0])
    u = {x: rnd() for x in P}; nf = netflow(k,u,P); phi = {x: u[x]/pi[x] for x in P}
    direct = sum(dep(n,x)*nf[x] for x in P)
    form = F(1,n)*( sum(F(x[0]+1,n**3)*(phi[x]-phi[(x[0]+1,x[1])]) for x in P if x[0]+1 < n)
                  + sum(((F(x[0])+F(1,2))/n**3)*(phi[(x[0],x[1]+1)]-phi[x]) for x in P if x[1]+1 <= x[0]) )
    rest = all(v == 0 for v in netflow(k,pi,P).values())
    print(f"   n={n}: balanced against volP={bal}  rests at volP={rest}  down conductance (i+1)/n^3={cd}  across conductance (i+1/2)/n^3={ca}  gradient form exact={direct==form}")

print("\n4. Circulation does not move the gap: three places in a ring, 3/2 one way and 1 the other, even pattern")
k3 = lambda x,y: {(0,1):F(3,2),(1,2):F(3,2),(2,0):F(3,2),(1,0):F(1),(2,1):F(1),(0,2):F(1)}.get((x,y),F(0))
u3 = {0:F(1,3),1:F(1,3),2:F(1,3)}; g3 = {0:F(2),1:F(7,3),2:F(-5)}
nf3 = {x: sum(k3(y,x)*u3[y]-k3(x,y)*u3[x] for y in range(3)) for x in range(3)}
cur = {(x,y): k3(x,y)*u3[x]-k3(y,x)*u3[y] for (x,y) in ((0,1),(1,2),(2,0))}
print("   net flow at each place:", [str(v) for v in nf3.values()], " link currents:", [str(v) for v in cur.values()], " sum of (difference of g) x current:", sum((g3[y]-g3[x])*c for (x,y),c in cur.items()))

print("\n5. How much one unit sitting on surface place (k,k) adds to dG/dm: should be (2/n)(pD(k) + qA(k-1))")
n=5; P=places(n); pD,qD,pA,qA = prof(n),prof(n),prof(n),prof(n); k=half4(pD,qD,pA,qA)
for kk in range(n):
    u = {x: F(0) for x in P}; u[(kk,kk)] = F(1); nf = netflow(k,u,P)
    got = sum(dep(n,x)*nf[x] for x in P); want = F(2,n)*((pD(kk) if kk+1<n else 0) + (qA(kk-1) if kk>0 else 0))
    print(f"   k={kk}: {got} vs {want}  match={got==want}")

print("\n6. The book on this lattice (sharp casting, even split; reply shared by link): dG/dm from the arms")
for n in (2,4):
    P = places(n); a = {x: volP(n,x) for x in P}
    M = lambda x,kk: (F(1,2) if x[0]==kk else 0) + (F(1,2) if x[1]==kk else 0)
    reach = {kk: sum(a[x]*M(x,kk) for x in P) for kk in range(n)}
    outS = lambda kk,x: a[x]*M(x,kk)/reach[kk]
    cast = {x: rnd() for x in P}; supply = {x: rnd() for x in P}; loss = {x: rnd() for x in P}
    own = {kk: rnd() for kk in range(n)}; rho = {kk: F(random.randint(0,9),9) for kk in range(n)}
    arriving = {kk: sum(M(x,kk)*cast[x] for x in P) for kk in range(n)}
    back = {kk: rho[kk]*arriving[kk] for kk in range(n)}; taken = {kk: arriving[kk]-back[kk] for kk in range(n)}
    returned = {x: sum(outS(kk,x)*(back[kk]+own[kk]) for kk in range(n)) for x in P}
    rate = {x: supply[x]-cast[x]+returned[x]-loss[x] for x in P}
    direct = sum(dep(n,x)*rate[x] for x in P)
    Din  = {kk: sum(M(x,kk)*cast[x]*dep(n,x) for x in P)/arriving[kk] for kk in range(n)}
    Dout = {kk: sum(outS(kk,x)*dep(n,x) for x in P) for kk in range(n)}
    form = -sum(taken[kk]*Din[kk] + back[kk]*(Din[kk]-Dout[kk]) - own[kk]*Dout[kk] for kk in range(n)) + sum(dep(n,x)*(supply[x]-loss[x]) for x in P)
    lands = all(sum(M(x,kk) for kk in range(n)) == 1 for x in P); heard = all(sum(outS(kk,x) for x in P) == 1 for kk in range(n))
    print(f"   n={n}: exact match={direct==form}  every cast lands={lands}  every reply is heard={heard}  mean departure reached by band k's reply: {[str(Dout[kk]) for kk in range(n)]}")
    onlyband = sum(dep(n,x)*(supply[x]-cast[x]+returned[x]-loss[x]) for x in P if x[0]==x[1])
    print(f"         book acting on surface places only contributes: {onlyband}")
