"""Candidate joins of the Trunk's feedback to an amount carried by the ring medium. Scratch code, candidate only."""
import math

def ringP(i): return 2.0*(i+1)/(2*i+1)
def ringQ(i): return 2.0*(i+1)/(2*i+3)

class Lat:
    """Places (i, j): i = radius band, j = depth band below A, j <= min(i, n-1). Core = i < n. Open out to radius Rmax."""
    def __init__(self, n, Rmax, share_mode='file', split='even'):
        self.n = n; self.Rmax = Rmax
        imax = int(round(Rmax*n)); self.imax = imax
        P = [(i, j) for i in range(imax) for j in range(min(i, n-1)+1)]
        self.places = P; self.idx = dict((p, t) for t, p in enumerate(P)); self.N = len(P)
        def share(i, j):
            if j < i: return 1.0
            return 0.5 if share_mode == 'file' else 0.5 + 1.0/(12.0*(i+0.5))
        self.a = [share(i, j)*(i+0.5)/n**3 for (i, j) in P]          # count of the place (ring volume)
        self.dep = [(i-j)/float(n) for (i, j) in P]                   # departure d
        self.iscore = [i < n for (i, j) in P]
        self.core = [t for t in range(self.N) if self.iscore[t]]
        self.acore = sum(self.a[t] for t in self.core)
        self.links = []     # (A, B, rate A->B, rate B->A, kind); kind 0: radius link, B further out; kind 1: depth link, B nearer the surface
        for (i, j) in P:
            A = self.idx[(i, j)]
            B = self.idx.get((i+1, j))
            if B is not None: self.links.append((A, B, ringP(i)/share(i, j), ringQ(i)/share(i+1, j), 0))
            B = self.idx.get((i, j+1))
            if B is not None: self.links.append((A, B, 1.0/share(i, j), 1.0/share(i, j+1), 1))
        self.surf = [self.idx[(k, k)] for k in range(n)]
        self.omega = [(k+0.5)/n**2 for k in range(n)]
        wd, wa = {'even': (0.5, 0.5), 'down': (1.0, 0.0), 'across': (0.0, 1.0)}[split]
        self.Mcore = []     # (place, count, ((band, weight), ...)): down arm lands on band i, across arm on band j
        for t in self.core:
            i, j = P[t]
            ms = ((i, 1.0),) if i == j else tuple((k, w) for k, w in ((i, wd), (j, wa)) if w > 0.0)
            self.Mcore.append((t, self.a[t], ms))
        self.reach = [0.0]*n
        for t, at, ms in self.Mcore:
            for k, w in ms: self.reach[k] += at*w
        self.face = []
        if imax > n:
            for j in range(n):
                self.face.append((self.idx[(n-1, j)], self.idx[(n, j)], ringP(n-1)/share(n-1, j), ringQ(n-1)/share(n, j)))
        self.band = [[] for _ in range(imax)]
        for t, (i, j) in enumerate(P): self.band[i].append(t)

class Model:
    """join 1: amount is the sending (source tau*(a*g(b) - u) in the core)
       join 2: taking at the surface, gain in the core (no relaxation term)
       join 3: inward pull: rates that lower the departure, out of core places, times (1 + theta*g(b)); makes no amount.
       All rates per unit m."""
    def __init__(self, L, join, par, medium=True, pull='both'):
        self.L = L; self.join = join; self.medium = medium
        self.tau = par['tau']; self.kap = par['kappa']; self.lam = par['lam']; self.mu = par['mu']; self.gam = par['gamma']
        self.alpha = par.get('alpha', 0.0); self.theta = par.get('theta', 0.0)
        self.reply_scale = par.get('reply_scale', 1.0)     # Join 2 only: converts the surface arrival into the reply's units
        self.gb = [0.0]*L.N
        self.const_pull = par.get('const_pull', None)      # if set: the pull is always on, with g held at this value at every core place
        self.plain = []; self.pullR = []; self.pullD = []
        for A, B, rab, rba, kind in L.links:
            if kind == 0 and L.iscore[B] and pull in ('both', 'radius'): self.pullR.append((A, B, rab, rba))
            elif kind == 1 and L.iscore[A] and pull in ('both', 'depth'): self.pullD.append((A, B, rab, rba))
            else: self.plain.append((A, B, rab, rba))
    def fields(self, u, sig):
        L = self.L; n = L.n; omega = L.omega; reach = L.reach
        if self.join == 2:
            al = self.alpha; surf = L.surf
            arr = [al*u[surf[k]]/omega[k] for k in range(n)]
        else:
            acc = [0.0]*n
            for t, at, ms in L.Mcore:
                ut = u[t]
                for k, w in ms: acc[k] += w*ut
            arr = [acc[k]/omega[k] for k in range(n)]
        rs = [0.0 if s <= 0.0 else (1.0 if s >= 1.0 else s) for s in sig]
        rsc = self.reply_scale if self.join == 2 else 1.0
        sent = [rsc*rs[k]*arr[k]*omega[k]/reach[k] for k in range(n)]
        gb = self.gb; gam = self.gam
        for t, at, ms in L.Mcore:
            b = 0.0
            for k, w in ms: b += w*sent[k]
            gb[t] = gam*b/(1.0+b) if b > 0.0 else 0.0
        return arr, rs, gb
    def deriv(self, u, sig):
        L = self.L; n = L.n; mu = self.mu
        arr, rs, gb = self.fields(u, sig)
        self.arr_last = arr
        du = [-mu*x for x in u]
        if self.medium:
            if self.join == 3 and self.theta != 0.0:
                th = self.theta
                if self.const_pull is not None: gb = [self.const_pull]*L.N
                for A, B, rab, rba in self.plain:
                    f = rab*u[A] - rba*u[B]; du[A] -= f; du[B] += f
                for A, B, rab, rba in self.pullR:
                    f = rab*u[A] - rba*(1.0+th*gb[B])*u[B]; du[A] -= f; du[B] += f
                for A, B, rab, rba in self.pullD:
                    f = rab*(1.0+th*gb[A])*u[A] - rba*u[B]; du[A] -= f; du[B] += f
            else:
                for A, B, rab, rba, kind in L.links:
                    f = rab*u[A] - rba*u[B]; du[A] -= f; du[B] += f
        if self.join == 1:
            tau = self.tau
            for t, at, ms in L.Mcore: du[t] += tau*(at*gb[t] - u[t])
        elif self.join == 2:
            tau = self.tau; al = self.alpha; surf = L.surf
            for t, at, ms in L.Mcore: du[t] += tau*at*gb[t]
            for k in range(n): du[surf[k]] -= (1.0-rs[k])*al*u[surf[k]]
        kap = self.kap; lam = self.lam
        dsig = [kap*(1.0-rs[k])*arr[k] - lam*sig[k] for k in range(n)]
        return du, dsig
    def maxrate(self):
        L = self.L; out = [self.mu]*L.N
        mult = 1.0 + (self.theta*self.gam if self.join == 3 else 0.0)
        if self.medium:
            for A, B, rab, rba in self.plain: out[A] += rab; out[B] += rba
            for A, B, rab, rba in self.pullR: out[A] += rab; out[B] += rba*mult
            for A, B, rab, rba in self.pullD: out[A] += rab*mult; out[B] += rba
        if self.join == 1:
            for t in L.core: out[t] += self.tau
        if self.join == 2:
            for k in range(L.n): out[L.surf[k]] += self.alpha
        return max(out)
    def advance(self, u, sig, m, dt):
        steps = max(1, int(math.ceil(m/dt - 1e-9))); h = m/steps
        kap = self.kap; lam = self.lam; ex = math.exp
        for _ in range(steps):
            du, dsig = self.deriv(u, sig)
            u = [x + h*y for x, y in zip(u, du)]
            # store law d(sig)/dm = kap*(1-sig)*arr - lam*sig is linear in sig for 0 <= sig <= 1: stepped exactly with the arrivals held over the step
            arr = self.arr_last
            new = []
            for k, x in enumerate(sig):
                rate = kap*arr[k] + lam; rest = kap*arr[k]/rate
                new.append(rest + (min(1.0, max(0.0, x)) - rest)*ex(-rate*h))
            sig = new
        return u, sig
    def settle(self, u, sig, dt, chunk=25.0, tol=1e-10, m_max=6000.0, floor=1e-6):
        """Run to rest. Returns (u, sig, 'lit' | 'silent' | 'slow', m used)."""
        L = self.L; m = 0.0; Uold = sum(u)
        while m < m_max:
            u, sig = self.advance(u, sig, chunk, dt); m += chunk
            U = sum(u); Uc = sum(u[t] for t in L.core)
            if Uc/L.acore < floor: return u, sig, 'silent', m
            if abs(U - Uold) <= tol*U: return u, sig, 'lit', m
            Uold = U
        return u, sig, 'slow', m
    def measure(self, u, sig):
        L = self.L; n = L.n
        arr, rs, gb = self.fields(u, sig)
        U = sum(u); Uc = sum(u[t] for t in L.core)
        G = sum(d*x for d, x in zip(L.dep, u)); Gc = sum(L.dep[t]*u[t] for t in L.core)
        Lam = sum(rab*u[A] - rba*u[B] for A, B, rab, rba in L.face) if self.medium else 0.0
        take = sum((1.0-rs[k])*self.alpha*u[L.surf[k]] for k in range(n)) if self.join == 2 else 0.0
        made = sum(self.tau*at*gb[t] for t, at, ms in L.Mcore) if self.join in (1, 2) else 0.0
        relax = self.tau*Uc if self.join == 1 else 0.0
        phi = []
        for i in range(n, L.imax):
            phi.append(sum(u[t] for t in L.band[i])/sum(L.a[t] for t in L.band[i]))
        return dict(U=U, Uc=Uc, Uout=U-Uc, G=G, Gc=Gc, M=(G/U if U > 0 else float('nan')), Mc=(Gc/Uc if Uc > 0 else float('nan')),
                    Lam=Lam, take=take, made=made, relax=relax, loss=self.mu*U, resid=made-relax-take-self.mu*U,
                    smin=min(sig), smax=max(sig), sig=list(sig), phi=phi, emean=Uc/L.acore,
                    esurf=[u[L.surf[k]]/L.a[L.surf[k]] for k in range(n)])

def start(L, E0, sig0=0.0, everywhere=False):
    u = [0.0]*L.N
    for t in (range(L.N) if everywhere else L.core): u[t] = E0*L.a[t]
    return u, [sig0]*L.n

def tail_exact(mu, i_lo, i_hi, extra=400):
    """Decaying solution of (i+1)(p[i+1]-p[i]) - i(p[i]-p[i-1]) = mu (i+1/2) p[i]: the medium with loss outside the core, band densities."""
    I = i_hi + extra; p = {I+1: 0.0, I: 1.0}
    for i in range(I, i_lo, -1):
        p[i-1] = p[i] + (mu*(i+0.5)*p[i] - (i+1)*(p[i+1]-p[i]))/i
    return p

def fold(L, join, par, medium, g_hi, g_lo, tol=0.01, dt=0.05, verbose=False, m_max=6000.0):
    """Least gain with a lit rest state, by going down in gain from the top state. Returns (lo, hi, state at hi) with silent at lo, lit at hi."""
    top = (par['tau']*g_hi/par['mu']) if (join == 2) else g_hi
    mdl = Model(L, join, dict(par, gamma=g_hi), medium)
    u, sig = start(L, top, 1.0, everywhere=True)
    u, sig, st, m = mdl.settle(u, sig, dt, m_max=m_max)
    if verbose: print(f"      gain {g_hi:.4f}: {st} (m = {m:.0f})")
    if st != 'lit': return None
    lo, hi, keep = g_lo, g_hi, (u, sig); slow = []
    while hi - lo > tol:
        mid = 0.5*(hi+lo)
        mdl = Model(L, join, dict(par, gamma=mid), medium)
        u2, sig2, st, m = mdl.settle(list(keep[0]), list(keep[1]), dt, m_max=m_max)
        if verbose: print(f"      gain {mid:.4f}: {st} (m = {m:.0f})")
        if st == 'lit': hi, keep = mid, (u2, sig2)
        else:
            lo = mid
            if st == 'slow': slow.append(mid)
    return lo, hi, keep, slow
