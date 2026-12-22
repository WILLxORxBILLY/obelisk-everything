"""The records' trunk (C-080: n bands round the centre line, even split, arrivals added, stores per unit of surface, reply shared out,
store share equal to the store with uptake kappa and loss lambda, answer gamma*b/(1+b), nothing fed in from outside) with the landing
rule as the only switch. Scratch. Rest states from the rest equations (unknown: arrivals at the n bands), branch followed in amplitude."""
import sys, math, subprocess
sys.path.insert(0, '..')
from rest import Rest, gauss

def lattice(n):
    P = [(i, j) for i in range(n) for j in range(i+1)]
    share = lambda i, j: 1.0 if j < i else 0.5
    a = [share(i, j)*(i+0.5)/n**3 for (i, j) in P]
    om = [(k+0.5)/n**2 for k in range(n)]
    return P, a, om

def weights(n, rule, G=24, R=400):
    P, a, om = lattice(n)
    if rule == 'T':
        M = []
        for (i, j) in P:
            row = [0.0]*n
            if i == j: row[i] = 1.0
            else: row[i] += 0.5; row[j] += 0.5
            M.append(row)
        return P, a, om, M
    out = subprocess.run(["./land", str(n), str(G), str(R)], capture_output=True, text=True).stdout.split("\n")
    M = []
    for line in out:
        f = line.split()
        if len(f) < 3 + 3*n: continue
        v = [float(x) for x in f[3:]]
        M.append({'S': v[:n], 'P': v[n:2*n], 'C': v[2*n:3*n]}[rule])
    assert len(M) == len(P)
    return P, a, om, M

class Trunk(Rest):
    def __init__(self, n, rule, kap=1.0, lam=0.75, G=24, R=400):
        P, a, om, M = weights(n, rule, G, R)
        self.n = n; self.join = 1; self.rule = rule; self.P = P
        self.kap = kap; self.lam = lam; self.tau = 1.0; self.mu = 0.0; self.alpha = 0.0; self.rsc = 1.0
        self.ncore = len(P); self.ac = a; self.om = om; self.M = M
        self.land = [tuple((k, M[c][k]) for k in range(n) if M[c][k] > 0.0) for c in range(self.ncore)]
        self.reach = [sum(a[c]*M[c][k] for c in range(self.ncore)) for k in range(n)]
        self.W = [[M[c][k]/om[k] for c in range(self.ncore)] for k in range(n)]
        self.wamp = list(om)
        self.c = [self.reach[k]/om[k] for k in range(n)]     # arrival per unit of surface when every place sends 1
    def top(self, gam): return [gam*self.c[k] for k in range(self.n)]
    def sending(self, x, gam):
        s, ds, dz, ddz = self.reply(x)
        e = []
        for c in range(self.ncore):
            b = sum(w*s[k] for k, w in self.land[c]); e.append(gam*b/(1.0+b))
        r = [self.kap*v/(self.kap*v + self.lam) for v in x]
        return e, r

def study(n, rule, kap=1.0, lam=0.75, gains=(), verbose=True):
    T = Trunk(n, rule, kap, lam)
    lo_end = 1 + 2*math.sqrt(lam/(kap*max(T.c))); hi_end = 1 + 2*math.sqrt(lam/(kap*min(T.c)))
    pts = T.branch(max(60.0, 4*hi_end) if hi_end < 1e3 else 400.0)
    gf, xf = T.fold(pts)
    res = dict(n=n, rule=rule, cmax=max(T.c), cmin=min(T.c), kmax=max(range(n), key=lambda k: T.c[k]), lo_end=lo_end, hi_end=hi_end, fold=gf, c=T.c)
    for g in gains:
        st = T.at_gain(pts, g)
        if st['lit'] is None: res[g] = None; continue
        e, r = T.sending(st['lit'], g)
        diag = [e[c] for c, (i, j) in enumerate(T.P) if i == j]
        res[g] = dict(emin=min(e), emax=max(e), diag=diag, r=r, kbright=max(range(n), key=lambda k: diag[k]))
    return res

if __name__ == "__main__":
    kap = float(sys.argv[3]) if len(sys.argv) > 3 else 1.0; lam = float(sys.argv[4]) if len(sys.argv) > 4 else 0.75
    ns = [int(v) for v in sys.argv[1].split(",")]; rules = sys.argv[2]
    print(f"uptake {kap:g}, loss {lam:g}: the records' bracket ends are 1+2sqrt(2 lam/(kap n)) and 1+2sqrt(2 lam/kap) = {1+2*math.sqrt(2*lam/kap):.4f}")
    for rule in rules:
        for n in ns:
            g_show = (6.0,)
            r = study(n, rule, kap, lam, g_show)
            line = (f"rule {rule} n={n:3d}: arrival per unit of surface at level sending: largest {r['cmax']:.4f} at band {r['kmax']} of {n}, smallest {r['cmin']:.4f} | "
                    f"bracket by the records' argument [{r['lo_end']:.4f}, {r['hi_end']:.4f}] | least gain found {r['fold']:.5f}")
            d = r.get(6.0)
            if d: line += (f" | lit state at gain 6: sending between {d['emin']:.4f} and {d['emax']:.4f}; brightest surface place at band {d['kbright']}; "
                           f"stores from A to rim: " + " ".join(f"{v:.3f}" for v in (d['r'] if n <= 12 else d['r'][::max(1, n//8)])))
            print(line, flush=True)
