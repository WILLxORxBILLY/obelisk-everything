"""Rest states of Join 1 and of the repaired Join 2 from the rest equations themselves (no time stepping). Scratch, candidate only.

At rest the amounts solve a linear problem once the reply is known, and the reply depends on the amounts only through n band numbers.
So every rest state is a root of n equations in n unknowns:
  Join 1: unknown x_k = arrivals at band k.   x = W q(x),            q_c = tau a_c gamma b_c/(1+b_c)
  Join 2: unknown z_k = amount in surface place k.  z + Gss (d(z) z) = Gsc q(z),  d_k = (1 - r_k) alpha
with W, Gss, Gsc rows of the inverse of K = mu + [tau on the core, Join 1] - (medium), found by n transposed banded solves.
The branch of rest states is followed in amplitude (so it passes the fold and runs on to the unstable middle states).
Physical rates are held fixed under refinement: per unit m, tau = 36/n^2, lam = 27/n^2, mu = 4/n^2;
Join 1 kappa = 36/n^2;  repaired Join 2: kappa = 1 (a pure number), alpha = 6*alpha6/n, reply factor n^2/36."""
import math, sys, json
from joins2 import Lat

# ---------- banded LU without pivoting (K is a column-dominant M-matrix) ----------
def lu(ab, w):
    N = len(ab)
    for k in range(N):
        rowk = ab[k]; piv = rowk[w]; m = min(k+w, N-1) - k
        if m <= 0: continue
        seg = rowk[w+1:w+1+m]
        for r in range(k+1, k+m+1):
            rowr = ab[r]; pos = k - r + w; f = rowr[pos]
            if f == 0.0: continue
            f /= piv; rowr[pos] = f; s = pos + 1
            rowr[s:s+m] = [x - f*y for x, y in zip(rowr[s:s+m], seg)]

def solve(ab, w, b):            # K x = b
    N = len(ab); x = list(b)
    for k in range(N):
        xk = x[k]
        if xk != 0.0:
            for r in range(k+1, min(k+w, N-1)+1):
                f = ab[r][k-r+w]
                if f != 0.0: x[r] -= f*xk
    for k in range(N-1, -1, -1):
        rowk = ab[k]; m = min(k+w, N-1) - k; s = x[k]
        for c in range(1, m+1): s -= rowk[w+c]*x[k+c]
        x[k] = s/rowk[w]
    return x

def solveT(ab, w, b):           # K^T v = b
    N = len(ab); y = list(b)
    for c in range(N):          # U^T y = b
        rowc = ab[c]; yc = y[c]/rowc[w]; y[c] = yc
        if yc != 0.0:
            m = min(c+w, N-1) - c
            for d in range(1, m+1): y[c+d] -= rowc[w+d]*yc
    for c in range(N-1, -1, -1):  # L^T v = y
        vc = y[c]
        if vc != 0.0:
            rowc = ab[c]
            for r in range(max(0, c-w), c):
                f = rowc[r-c+w]
                if f != 0.0: y[r] -= f*vc
    return y

def gauss(A, b):                # small dense solve, partial pivoting
    n = len(b); A = [row[:] for row in A]; b = b[:]
    for k in range(n):
        p = max(range(k, n), key=lambda r: abs(A[r][k]))
        if p != k: A[k], A[p] = A[p], A[k]; b[k], b[p] = b[p], b[k]
        piv = A[k][k]
        for r in range(k+1, n):
            f = A[r][k]/piv
            if f != 0.0:
                Ar = A[r]; Ak = A[k]
                for c in range(k, n): Ar[c] -= f*Ak[c]
                b[r] -= f*b[k]
    x = [0.0]*n
    for k in range(n-1, -1, -1):
        s = b[k] - sum(A[k][c]*x[c] for c in range(k+1, n)); x[k] = s/A[k][k]
    return x

class Rest:
    def __init__(self, n, join, Rmax=6.0, share_mode='file', split='even', alpha6=1.0, mu_t=4.0, tau_t=36.0, kap_t=36.0, lam_t=27.0, verbose=False):
        self.n = n; self.join = join
        L = Lat(n, Rmax, share_mode, split); self.L = L
        self.tau = tau_t/n**2; self.lam = lam_t/n**2; self.mu = mu_t/n**2
        if join == 1: self.kap = kap_t/n**2; self.alpha = 0.0; self.rsc = 1.0
        else: self.kap = kap_t/36.0; self.alpha = 6.0*alpha6/n; self.rsc = n*n/36.0
        N = L.N; w = max(abs(A-B) for A, B, _, _, _ in L.links); self.w = w
        ab = [[0.0]*(2*w+1) for _ in range(N)]
        for t in range(N): ab[t][w] = self.mu + (self.tau if (join == 1 and L.iscore[t]) else 0.0)
        for A, B, rab, rba, kind in L.links:
            ab[A][w] += rab; ab[B][A-B+w] -= rab
            ab[B][w] += rba; ab[A][B-A+w] -= rba
        lu(ab, w); self.ab = ab
        self.core = L.core; self.ncore = len(L.core)
        self.cidx = dict((t, c) for c, t in enumerate(L.core))
        self.ac = [L.a[t] for t in L.core]
        self.land = [ms for (t, at, ms) in L.Mcore]            # per core place: ((band, weight), ...)
        self.om = L.omega; self.reach = L.reach
        if join == 1:
            self.W = []
            for k in range(n):
                rhs = [0.0]*N
                for (t, at, ms) in L.Mcore:
                    for kk, wgt in ms:
                        if kk == k: rhs[t] += wgt/L.omega[k]
                v = solveT(ab, w, rhs); self.W.append([v[t] for t in L.core])
        else:
            self.Gsc = []; self.Gss = []
            for k in range(n):
                rhs = [0.0]*N; rhs[L.surf[k]] = 1.0
                v = solveT(ab, w, rhs)
                self.Gsc.append([v[t] for t in L.core]); self.Gss.append([v[L.surf[l]] for l in range(n)])
        self.wamp = list(L.omega) if join == 1 else [1.0]*n

    # ---- band algebra ----
    def reply(self, x):
        """returns s_k and ds_k/dx_k, d_k x_k and its derivative (Join 2)"""
        n = self.n; kap = self.kap; lam = self.lam; s = [0.0]*n; ds = [0.0]*n; dz = [0.0]*n; ddz = [0.0]*n
        for k in range(n):
            if self.join == 1:
                arr = x[k]; darr = 1.0
            else:
                arr = self.alpha*x[k]/self.om[k]; darr = self.alpha/self.om[k]
            den = kap*arr + lam; f = self.rsc*self.om[k]/self.reach[k]
            s[k] = f*kap*arr*arr/den; ds[k] = f*kap*arr*(kap*arr + 2.0*lam)/(den*den)*darr
            if self.join == 2:
                dz[k] = self.alpha*lam*x[k]/den; ddz[k] = self.alpha*lam*lam/(den*den)
        return s, ds, dz, ddz
    def source(self, x, gam):
        s, ds, dz, ddz = self.reply(x); tau = self.tau
        q = [0.0]*self.ncore; dq = [None]*self.ncore
        for c in range(self.ncore):
            b = 0.0
            for k, wgt in self.land[c]: b += wgt*s[k]
            h = b/(1.0+b); hp = 1.0/((1.0+b)*(1.0+b)); f = tau*self.ac[c]*gam
            q[c] = f*h; dq[c] = tuple((k, f*hp*wgt*ds[k]) for k, wgt in self.land[c])
        return q, dq, dz, ddz
    def resid(self, x, gam, jac=True):
        n = self.n; q, dq, dz, ddz = self.source(x, gam)
        A = self.W if self.join == 1 else self.Gsc
        R = [0.0]*n; J = [[0.0]*(n+1) for _ in range(n)] if jac else None
        for k in range(n):
            Ak = A[k]; acc = 0.0
            for c in range(self.ncore): acc += Ak[c]*q[c]
            if self.join == 1: R[k] = x[k] - acc
            else:
                g = 0.0; Gk = self.Gss[k]
                for l in range(n): g += Gk[l]*dz[l]
                R[k] = x[k] + g - acc
            if jac:
                Jk = J[k]
                for c in range(self.ncore):
                    a = Ak[c]
                    for l, d in dq[c]: Jk[l] -= a*d
                Jk[k] += 1.0
                if self.join == 2:
                    Gk = self.Gss[k]
                    for l in range(n): Jk[l] += Gk[l]*ddz[l]
                Jk[n] = -acc/gam
        return R, J
    def amp(self, x): return sum(wk*xk for wk, xk in zip(self.wamp, x))
    def newton_amp(self, x, gam, amp, itmax=60, tol=1e-12):
        """solve R(x, gam) = 0 with sum w x = amp for (x, gam)"""
        n = self.n
        for it in range(itmax):
            R, J = self.resid(x, gam)
            rhs = [-r for r in R] + [amp - self.amp(x)]
            A = J + [self.wamp + [0.0]]
            d = gauss(A, rhs)
            lamb = 1.0
            while any(x[k] + lamb*d[k] <= 0.0 for k in range(n)) or gam + lamb*d[n] <= 0.0: lamb *= 0.5
            x = [x[k] + lamb*d[k] for k in range(n)]; gam += lamb*d[n]
            scale = max(abs(v) for v in x)
            if max(abs(v) for v in d[:n]) <= tol*scale and abs(d[n]) <= tol*gam and lamb == 1.0: return x, gam, True
        return x, gam, False
    def newton_gam(self, x, gam, itmax=80, tol=1e-12):
        n = self.n
        for it in range(itmax):
            R, J = self.resid(x, gam)
            d = gauss([row[:n] for row in J], [-r for r in R])
            lamb = 1.0
            while any(x[k] + lamb*d[k] <= 0.0 for k in range(n)): lamb *= 0.5
            x = [x[k] + lamb*d[k] for k in range(n)]
            if max(abs(v) for v in d) <= tol*max(abs(v) for v in x) and lamb == 1.0: return x, True
        return x, False
    def fmap(self, x, gam):
        """the monotone map whose fixed points are the rest states (Join 1 only): x -> W q(x)"""
        R, _ = self.resid(x, gam, jac=False)
        return [x[k] - R[k] for k in range(self.n)]
    def top(self, gam):
        L = self.L; n = self.n
        if self.join == 1: return [gam*L.reach[k]/L.omega[k] for k in range(n)]
        E = self.tau*gam/self.mu
        return [E*L.a[L.surf[k]] for k in range(n)]
    def lit_from_top(self, gam, itmax=20000):
        x = self.top(gam)
        if self.join == 1:
            for it in range(itmax):
                xn = self.fmap(x, gam); d = max(abs(a-b) for a, b in zip(x, xn)); x = xn
                if d <= 1e-10*max(x): break
            x, ok = self.newton_gam(x, gam)
            return x, ok
        # Join 2: damped Newton from the top state
        x, ok = self.newton_gam(x, gam)
        return x, ok
    # ---- full state and measures ----
    def state(self, x, gam):
        L = self.L; N = L.N; n = self.n
        q, dq, dz, ddz = self.source(x, gam)
        rhs = [0.0]*N
        for c, t in enumerate(self.core): rhs[t] = q[c]
        if self.join == 2:
            for k in range(n): rhs[L.surf[k]] -= dz[k]
        u = solve(self.ab, self.w, rhs)
        if self.join == 1: arr = list(x)
        else: arr = [self.alpha*x[k]/self.om[k] for k in range(n)]
        r = [self.kap*a/(self.kap*a + self.lam) for a in arr]
        return u, arr, r, q, dz
    def measures(self, x, gam):
        L = self.L; n = self.n; n2 = n*n
        u, arr, r, q, dz = self.state(x, gam)
        U = sum(u); Uc = sum(u[t] for t in L.core)
        G = sum(d*v for d, v in zip(L.dep, u)); Gc = sum(L.dep[t]*u[t] for t in L.core)
        Lam = sum(rab*u[A] - rba*u[B] for A, B, rab, rba in L.face)
        made = sum(q); take = sum(dz) if self.join == 2 else 0.0; relax = self.tau*Uc if self.join == 1 else 0.0
        phi = []
        for i in range(n, min(L.imax, 3*n)):
            phi.append(sum(u[t] for t in L.band[i])/sum(L.a[t] for t in L.band[i]))
        # self-consistency of the reduced unknown
        if self.join == 1:
            acc = [0.0]*n
            for t, at, ms in L.Mcore:
                for k, wgt in ms: acc[k] += wgt*u[t]
            chk = max(abs(acc[k]/L.omega[k] - x[k]) for k in range(n))/max(x)
        else:
            chk = max(abs(u[L.surf[k]] - x[k]) for k in range(n))/max(x)
        tail_len = None
        if len(phi) > n + 2:      # e-folding distance between one and two base radii out, in distance units
            tail_len = (1.0)/math.log(phi[0]/phi[n]) if phi[n] > 0 else None
        return dict(gam=gam, U=U, Uc=Uc, M=G/U, Mc=Gc/Uc, Lam_t=Lam*n2, made_t=made*n2, take_t=take*n2, relax_t=relax*n2, loss_t=self.mu*U*n2,
                    budget=(made - take - relax - self.mu*U)/made, faceid=(Lam - self.mu*(U-Uc))/Lam, rmin=min(r), rmax=max(r), chk=chk,
                    dens_core=Uc/L.acore, phi_face=phi[0], tail_len=tail_len, gbar=made/(self.tau*gam*L.acore))

    # ---- branch ----
    def branch(self, gam_hi, shrink=0.92, amp_floor=1e-4, verbose=False):
        x, ok = self.lit_from_top(gam_hi)
        if not ok: raise RuntimeError("no lit state at gam_hi")
        pts = [(self.amp(x), gam_hi, x)]
        gam = gam_hi; a0 = self.amp(x)
        while True:
            a_new = pts[-1][0]*shrink
            if a_new < amp_floor*a0: break
            xg = [v*shrink for v in pts[-1][2]]
            if len(pts) >= 2:
                gg = pts[-1][1] + (pts[-1][1] - pts[-2][1])
                if gg <= 0: gg = pts[-1][1]
            else: gg = pts[-1][1]
            x2, g2, ok = self.newton_amp(xg, gg, a_new)
            if not ok:
                if verbose: print("  newton failed at amp", a_new)
                break
            pts.append((a_new, g2, x2))
            if g2 > 3.0*gam_hi and len(pts) > 5: break
        return pts
    def fold(self, pts):
        i = min(range(len(pts)), key=lambda t: pts[t][1])
        if i == 0 or i == len(pts)-1: return None
        lo, hi = pts[i+1][0], pts[i-1][0]      # amplitude bracket
        xg, gg = pts[i][2], pts[i][1]
        def f(a):
            sc = a/self.amp(xg); x2, g2, ok = self.newton_amp([v*sc for v in xg], gg, a)
            return g2, x2
        phi = (math.sqrt(5.0)-1.0)/2.0
        a, b = lo, hi; c = b - phi*(b-a); d = a + phi*(b-a); fc = f(c); fd = f(d)
        for _ in range(70):
            if fc[0] < fd[0]: b, d, fd = d, c, fc; c = b - phi*(b-a); fc = f(c)
            else: a, c, fc = c, d, fd; d = a + phi*(b-a); fd = f(d)
            if (b-a) <= 1e-9*b: break
        best = fc if fc[0] < fd[0] else fd
        return best[0], best[1]
    def at_gain(self, pts, gam):
        """the lit and the middle rest states at this gain, from the nearest branch points"""
        i = min(range(len(pts)), key=lambda t: pts[t][1]); out = {}
        for name, rng in (('lit', range(i, -1, -1)), ('mid', range(i, len(pts)))):
            best = None
            for t in rng:
                if pts[t][1] >= gam: best = t; break
            if best is None: out[name] = None; continue
            x, ok = self.newton_gam(list(pts[best][2]), gam)
            out[name] = x if ok else None
        return out

def fmt(m, keys=('gam', 'U', 'Uc', 'Mc', 'M', 'Lam_t', 'take_t', 'made_t', 'dens_core', 'gbar', 'rmin', 'rmax', 'tail_len', 'budget', 'faceid', 'chk')):
    return " ".join(f"{k}={m[k]:.6g}" if isinstance(m[k], float) else f"{k}={m[k]}" for k in keys)

if __name__ == "__main__":
    join = int(sys.argv[1]); ns = [int(v) for v in sys.argv[2].split(",")]
    share = sys.argv[3] if len(sys.argv) > 3 else 'file'; split = sys.argv[4] if len(sys.argv) > 4 else 'even'
    alpha6 = float(sys.argv[5]) if len(sys.argv) > 5 else 1.0
    gains = [float(v) for v in sys.argv[6].split(",")] if len(sys.argv) > 6 else ([6.0, 12.0] if join == 1 else [12.0, 24.0])
    ghi = float(sys.argv[7]) if len(sys.argv) > 7 else (40.0 if join == 1 else 120.0)
    res = {}
    for n in ns:
        R = Rest(n, join, share_mode=share, split=split, alpha6=alpha6)
        pts = R.branch(ghi)
        gf, xf = R.fold(pts)
        mf = R.measures(xf, gf)
        print(f"join {join} n={n} share={share} split={split} alpha6={alpha6:g}: branch points {len(pts)}, least gain = {gf:.6f}", flush=True)
        print("   at the fold: " + fmt(mf), flush=True)
        res[n] = dict(fold=gf, foldstate=mf, states={})
        for g in gains:
            st = R.at_gain(pts, g)
            for name in ('lit', 'mid'):
                if st[name] is None: print(f"   gain {g:g} {name}: none"); continue
                m = R.measures(st[name], g); res[n]['states'][f"{g:g}:{name}"] = m
                print(f"   gain {g:g} {name}: " + fmt(m), flush=True)
    tag = f"rest_j{join}_{share}_{split}_a{alpha6:g}"
    json.dump(res, open(tag + ".json", "w"))
