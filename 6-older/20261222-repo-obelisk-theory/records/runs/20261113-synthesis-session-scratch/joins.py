import math
ringP = lambda i: 2.0*(i+1)/(2*i+1)
ringQ = lambda i: 2.0*(i+1)/(2*i+3)
class Lat:
    def __init__(self, n, Rmax, share_mode='file'):
        self.n = n; imax = int(round(Rmax*n))
        P = [(i,j) for i in range(imax) for j in range(min(i,n-1)+1)]
        self.places = P; self.idx = {p:t for t,p in enumerate(P)}; self.N = len(P)
        def share(i,j):
            if j < i: return 1.0
            return 0.5 if share_mode == 'file' else 0.5 + 1.0/(12.0*(i+0.5))
        self.a = [share(i,j)*(i+0.5)/n**3 for (i,j) in P]
        self.dep = [(i-j)/float(n) for (i,j) in P]
        self.iscore = [i < n for (i,j) in P]
        self.core = [t for t in range(self.N) if self.iscore[t]]
        self.links = []          # (A, B, rate A->B, rate B->A, kind): kind 0 radius link (B is further out), kind 1 depth link (B is lower, nearer the surface)
        for (i,j) in P:
            A = self.idx[(i,j)]
            if (i+1,j) in self.idx: self.links.append((A, self.idx[(i+1,j)], ringP(i)/share(i,j), ringQ(i)/share(i+1,j), 0))
            if (i,j+1) in self.idx: self.links.append((A, self.idx[(i,j+1)], 1.0/share(i,j), 1.0/share(i,j+1), 1))
        self.surf = [self.idx[(k,k)] for k in range(n)]
        self.omega = [(k+0.5)/n**2 for k in range(n)]
        self.M = {}
        for t in self.core:
            i,j = P[t]; self.M[t] = ((i,1.0),) if i == j else ((i,0.5),(j,0.5))
        self.reach = [0.0]*n
        for t in self.core:
            for k,w in self.M[t]: self.reach[k] += self.a[t]*w
        self.face = [(self.idx[(n-1,j)], self.idx[(n,j)]) for j in range(n)] if imax > n else []
        self.rate = {}
        for A,B,rab,rba,kind in self.links: self.rate[(A,B)] = rab; self.rate[(B,A)] = rba
        self.band = {}
        for t,(i,j) in enumerate(P): self.band.setdefault(i, []).append(t)
def simulate(L, join, par, E0, m_end, dt, medium=True, reports=None):
    """join 1: amount is the sending; join 2: taking at the surface, gain in the core; join 3: inward pull. Rates are per unit m."""
    n, N, a = L.n, L.N, L.a
    tau, kap, lam, mu, gam = par['tau'], par['kappa'], par['lam'], par['mu'], par['gamma']
    alpha = par.get('alpha', 0.0); theta = par.get('theta', 0.0)
    u = [0.0]*N
    for t in L.core: u[t] = E0*a[t]
    sig = [0.0]*n
    steps = int(round(m_end/dt)); rep = set(int(round(r/dt)) for r in (reports or [m_end]))
    out = []; core = L.core; M = L.M; omega = L.omega; reach = L.reach; surf = L.surf; links = L.links; iscore = L.iscore
    gb = [0.0]*N
    for s in range(steps+1):
        if join == 2: arr = [alpha*u[surf[k]]/omega[k] for k in range(n)]
        else:
            arr = [0.0]*n
            for t in core:
                ut = u[t]
                for k,w in M[t]: arr[k] += w*ut
            arr = [arr[k]/omega[k] for k in range(n)]
        rs = [min(1.0, max(0.0, sig[k])) for k in range(n)]
        sent = [rs[k]*arr[k]*omega[k]/reach[k] for k in range(n)]
        for t in core:
            b = 0.0
            for k,w in M[t]: b += w*sent[k]
            gb[t] = gam*b/(1.0+b) if b > 0 else 0.0
        if s in rep:
            U = sum(u); Uc = sum(u[t] for t in core); G = sum(L.dep[t]*u[t] for t in range(N)); Gc = sum(L.dep[t]*u[t] for t in core)
            Lam = sum(L.rate[(A,B)]*u[A] - L.rate[(B,A)]*u[B] for A,B in L.face) if medium else 0.0
            take = sum((1.0-rs[k])*alpha*u[surf[k]] for k in range(n)) if join == 2 else 0.0
            made = sum(tau*a[t]*gb[t] for t in core) if join in (1,2) else 0.0
            # tail: amount per unit of count in the radius bands beyond the core
            phi = []
            for i in range(n, max(L.band)+1):
                tot = sum(u[t] for t in L.band[i]); cnt = sum(a[t] for t in L.band[i]); phi.append(tot/cnt)
            ell = None
            if len(phi) > 12 and phi[10] > 1e-300:
                sl = [math.log(phi[q]/phi[q+1]) for q in range(2, 10)]; ell = 1.0/(sum(sl)/len(sl))
            out.append(dict(m=s*dt, U=U, Uc=Uc, G=G, M=(G/U if U > 0 else 0.0), Mc=(Gc/Uc if Uc > 0 else 0.0), Lam=Lam, take=take, made=made,
                            sig=(min(sig), max(sig)), ell=ell, emean=(Uc/sum(a[t] for t in core))))
        if s == steps: break
        du = [-mu*x for x in u]
        if medium:
            if join == 3 and theta != 0.0:
                for A,B,rab,rba,kind in links:
                    if kind == 0:
                        if iscore[B]: rba = rba*(1.0 + theta*gb[B])
                    else:
                        if iscore[A]: rab = rab*(1.0 + theta*gb[A])
                    f = rab*u[A] - rba*u[B]; du[A] -= f; du[B] += f
            else:
                for A,B,rab,rba,kind in links:
                    f = rab*u[A] - rba*u[B]; du[A] -= f; du[B] += f
        if join == 1:
            for t in core: du[t] += tau*(a[t]*gb[t] - u[t])
        elif join == 2:
            for t in core: du[t] += tau*a[t]*gb[t]
            for k in range(n): du[surf[k]] -= (1.0-rs[k])*alpha*u[surf[k]]
        dsig = [kap*(1.0-rs[k])*arr[k] - lam*sig[k] for k in range(n)]
        u = [x + dt*y for x,y in zip(u,du)]
        sig = [x + dt*y for x,y in zip(sig,dsig)]
    return out
