import math, time, sys
ringP = lambda i: 2.0*(i+1)/(2*i+1)
ringQ = lambda i: 2.0*(i+1)/(2*i+3)
def wc(n, i, beta):                      # horizon factor at the centre of radius band i, capped at 1
    return 1.0 if beta == 0 else min(1.0, abs(1.0 - (i+0.5)/n)**beta)
def hmean(a, b): return 0.0 if a == 0 or b == 0 else 2.0*a*b/(a+b)
def build2d(n, imax, version, beta):
    places = [(i,j) for i in range(imax) for j in range(min(i,n-1)+1)]
    idx = {p:t for t,p in enumerate(places)}
    share = lambda i,j: 1.0 if j < i else 0.5
    count = [share(i,j)*(i+0.5)/n**3 for (i,j) in places]
    links = []
    for (i,j) in places:
        a = idx[(i,j)]
        if (i+1,j) in idx:
            if version == 'links':  w1 = w2 = hmean(wc(n,i,beta), wc(n,i+1,beta))
            elif version == 'places': w1, w2 = wc(n,i,beta), wc(n,i+1,beta)
            else: w1 = w2 = 1.0
            links.append((a, idx[(i+1,j)], w1*ringP(i)/share(i,j), w2*ringQ(i)/share(i+1,j)))
        if (i,j+1) in idx:
            w = wc(n,i,beta) if version == 'places' else 1.0
            links.append((a, idx[(i,j+1)], w/share(i,j), w/share(i,j+1)))
    return places, idx, count, links
def build1d(n, imax, version, beta):
    count = [(i+0.5)/n**2 for i in range(imax)]
    links = []
    for i in range(imax-1):
        if version == 'links':  w1 = w2 = hmean(wc(n,i,beta), wc(n,i+1,beta))
        elif version == 'places': w1, w2 = wc(n,i,beta), wc(n,i+1,beta)
        else: w1 = w2 = 1.0
        links.append((i, i+1, w1*ringP(i), w2*ringQ(i)))
    return count, links
def step(u, links, dt, steps):
    N = len(u)
    for _ in range(steps):
        du = [0.0]*N
        for a,b,rab,rba in links:
            f = rab*u[a] - rba*u[b]
            du[a] -= f; du[b] += f
        u = [x + dt*y for x,y in zip(u,du)]
    return u
def run2d(n, version, beta, tf=0.25, dt=0.1, Rmax=3):
    places, idx, count, links = build2d(n, Rmax*n, version, beta)
    core = [t for t,(i,j) in enumerate(places) if i < n]; tot = sum(count[t] for t in core)
    u = [0.0]*len(places)
    for t in core: u[t] = count[t]/tot
    u = step(u, links, dt, int(round(tf*n*n/dt)))
    rate = {}
    for a,b,rab,rba in links: rate[(a,b)] = rab; rate[(b,a)] = rba
    Lam = sum(rate[(idx[(n-1,j)],idx[(n,j)])]*u[idx[(n-1,j)]] - rate[(idx[(n,j)],idx[(n-1,j)])]*u[idx[(n,j)]] for j in range(n))
    crossed = sum(u[t] for t,(i,j) in enumerate(places) if i >= n)
    last = sum(u[t] for t,(i,j) in enumerate(places) if i == n-1)
    return crossed, Lam*n*n, last
def run1d(n, version, beta, tf=0.25, dt=0.1, Rmax=3):
    count, links = build1d(n, Rmax*n, version, beta)
    tot = sum(count[:n]); u = [count[i]/tot if i < n else 0.0 for i in range(Rmax*n)]
    u = step(u, links, dt, int(round(tf*n*n/dt)))
    rab, rba = links[n-1][2], links[n-1][3]
    return sum(u[n:]), (rab*u[n-1] - rba*u[n])*n*n, u[n-1]
if __name__ == '__main__':
    versions = [('open', 0), ('links', 1), ('links', 2), ('places', 1), ('places', 2)]
    name = {('open',0): 'open baseline', ('links',1): 'links weakened, beta=1', ('links',2): 'links weakened, beta=2', ('places',1): 'places slowed, beta=1', ('places',2): 'places slowed, beta=2'}
    t0 = time.time()
    print("FULL LATTICE (radius bands and depth rows), start = core count, read at t = m/n^2 = 0.25; outer cut at distance 3")
    print("   crossed = amount beyond distance 1; flux = net flow through the face per unit t; last = amount in the last core band")
    for v in versions:
        row = []
        for n in (4, 8, 16, 32):
            c, phi, last = run2d(n, v[0], v[1]); row.append(f"n={n}: crossed={c:.5f} flux={phi:.5f} last={last:.4f}")
        print(f"   {name[v]:<26} " + " | ".join(row)); sys.stdout.flush()
    print(f"   ({time.time()-t0:.0f}s)")
    t0 = time.time()
    print("\nRADIUS LINE ONLY (ring weights, no depth rows), same start and reading time")
    for v in versions:
        row = []
        for n in (8, 16, 32, 64, 128):
            c, phi, last = run1d(n, v[0], v[1]); row.append(f"n={n}: {c:.5f} / {phi:.5f}")
        print(f"   {name[v]:<26} crossed / flux:  " + " | ".join(row)); sys.stdout.flush()
    print(f"   ({time.time()-t0:.0f}s)")
