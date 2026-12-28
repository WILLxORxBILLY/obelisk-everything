import math, time, sys
ringP = lambda i: 2.0*(i+1)/(2*i+1)
ringQ = lambda i: 2.0*(i+1)/(2*i+3)
def build(n, imax, mode):
    places = [(i,j) for i in range(imax) for j in range(min(i,n-1)+1)]
    idx = {p:t for t,p in enumerate(places)}
    def share(i,j):
        if j < i: return 1.0
        return 0.5 if mode == 'file' else 0.5 + 1.0/(12.0*(i+0.5))
    count = [share(i,j)*(i+0.5)/n**3 for (i,j) in places]
    dep = [(i-j)/float(n) for (i,j) in places]
    links = []
    for (i,j) in places:
        a = idx[(i,j)]
        if (i+1,j) in idx: links.append((a, idx[(i+1,j)], ringP(i)/share(i,j), ringQ(i)/share(i+1,j)))
        if (i,j+1) in idx: links.append((a, idx[(i,j+1)], 1.0/share(i,j), 1.0/share(i,j+1)))
    return places, idx, count, dep, links
def run(n, Rmax, tf, dt, mode, reports):
    imax = Rmax*n
    places, idx, count, dep, links = build(n, imax, mode)
    N = len(places)
    core = [t for t,(i,j) in enumerate(places) if i < n]
    far  = [t for t,(i,j) in enumerate(places) if i >= int(0.9*imax)]
    face = [(idx[(n-1,j)], idx[(n,j)]) for j in range(n)]
    rate = {}
    for a,b,rab,rba in links: rate[(a,b)] = rab; rate[(b,a)] = rba
    tot = sum(count[t] for t in core)
    u = [0.0]*N
    for t in core: u[t] = count[t]/tot
    steps = int(round(tf*n*n/dt)); rep = sorted(set(int(round(r*n*n/dt)) for r in reports))
    out = []
    for s in range(steps+1):
        if s in rep:
            U = sum(u); Uc = sum(u[t] for t in core); G = sum(dep[t]*u[t] for t in range(N)); Gc = sum(dep[t]*u[t] for t in core)
            Lam = sum(rate[(a,b)]*u[a] - rate[(b,a)]*u[b] for a,b in face)
            out.append((s*dt/(n*n), Uc, U, G, G/U, Gc/Uc, Lam, Lam*n*n, sum(u[t] for t in far)))
        if s == steps: break
        du = [0.0]*N
        for a,b,rab,rba in links:
            f = rab*u[a] - rba*u[b]
            du[a] -= f; du[b] += f
        u = [x + dt*y for x,y in zip(u,du)]
    return N, len(links), out
if __name__ == '__main__':
    reports = [0.25, 0.5, 1, 2, 5, 10, 20, 30]
    for n, Rmax, tf in ((4, 36, 30), (6, 36, 30)):
        for mode in ('file', 'round'):
            t0 = time.time()
            N, L, out = run(n, Rmax, tf, 0.05, mode, [r for r in reports if r <= tf])
            print(f"\n=== open baseline, n={n}, diagonal share: {'1/2 (file)' if mode=='file' else '1/2 + cell/(12 r)'}; places={N}, links={L}, outer cut at distance {Rmax} (no flow through it); {time.time()-t0:.0f}s")
            print("   t=m/n^2   core total   total      G(all)     M=G/U     M_core    face flux/m   face flux/t   6t*core   G/sqrt(pi t)   beyond 0.9 cut")
            for (t,Uc,U,G,M,Mc,Lam,Phi,farU) in out:
                print(f"   {t:6.2f}   {Uc:9.6f}   {U:8.6f}   {G:8.4f}   {M:8.4f}   {Mc:7.4f}   {Lam:11.3e}   {Phi:10.5f}   {6*t*Uc:7.4f}   {G/math.sqrt(math.pi*t):9.4f}   {farU:9.2e}")
            sys.stdout.flush()
