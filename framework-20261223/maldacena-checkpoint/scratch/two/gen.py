# general construction: any number of uses of x; memoized readings; every gate checked
import random, sys
sys.setrecursionlimit(10000)
from circ import Reg
class W:
    def __init__(self, m):
        self.m, self.D, self.N = m, 2*m, 1 << (2*m); self.full = (1 << self.N) - 1
        self.inputs = [self.tt(lambda x, i=i: x >> i & 1) for i in range(self.D)]
    def B(self, u, v):
        sw = ((v & 0x55555555) << 1) | ((v >> 1) & 0x55555555); return bin(u & sw).count("1") & 1
    def turn(self, s, t): return t ^ s if self.B(s, t) else t
    def tt(self, fn): return sum(1 << x for x in range(self.N) if fn(x))
    def I(self): return tuple(1 << i for i in range(self.D))
    def apply(self, K, v):
        r = 0
        for i in range(self.D):
            if v >> i & 1: r ^= K[i]
        return r
    def comp(self, K, L): return tuple(self.apply(K, c) for c in L)       # K after L
    def T(self, s): return tuple(self.turn(s, 1 << i) for i in range(self.D))   # the transvection as a matrix
    def inv(self, K):
        # K is a product of transvections, so an isometry; invert by brute force on basis (solve)
        N = self.D; rows = list(K); inv = [0]*N
        # Gaussian elimination: find, for each basis vector e_i, v with K v = e_i
        cols = [(K[j], 1 << j) for j in range(N)]
        piv = []
        for c, tag in cols:
            for pc, pt in piv:
                if c ^ pc < c: c ^= pc; tag ^= pt
            if c: piv.append((c, tag))
        piv.sort(key=lambda t: -t[0])
        def solve(e):
            t = 0; r = e
            for pc, pt in sorted(piv, key=lambda t: -t[0]):
                if r ^ pc < r: r ^= pc; t ^= pt
            assert r == 0; return t
        return tuple(solve(1 << i) for i in range(N))
def nx(tr): return 1 if tr == "x" else (0 if tr[0] == "f" else nx(tr[1]) + nx(tr[2]))
def nturns(tr): return 0 if tr == "x" or tr[0] == "f" else nturns(tr[1]) + nturns(tr[2]) + 1
def ev(w, tr, x):
    if tr == "x": return x
    if tr[0] == "f": return tr[1]
    return w.turn(ev(w, tr[1], x), ev(w, tr[2], x))
class Gen:
    def __init__(self, w):
        self.w = w; self.reg = Reg(w.N, w.inputs); self.rmemo = {}; self.pmemo = {}; self.seg = {}
    def const(self, b): return self.w.full if b else 0
    def norm(self, tr):
        """('X',) | ('M', s, t) | ('S', base, steps) | ('C', value)"""
        w = self.w
        if nx(tr) == 0: return ("C", ev(w, tr, 0))
        if tr == "x": return ("X",)
        s, t = tr[1], tr[2]
        if nx(s) and nx(t): return ("M", s, t)
        steps = []; cur = tr
        while cur != "x" and not (nx(cur[1]) and nx(cur[2])):
            s, t = cur[1], cur[2]
            if nx(t): steps.append(("by", ev(w, s, 0))); cur = t
            else: steps.append(("turns", ev(w, t, 0))); cur = s
        return ("S", cur, tuple(reversed(steps)))
    def segment(self, base, steps):
        key = (id(base), base if isinstance(base, str) else None, steps)
        key = (repr(base), steps)
        if key in self.seg: return self.seg[key]
        w = self.w; F = w.I(); alpha = 0; conds, consts = [], []
        for idx, (k, s) in enumerate(steps):
            if k == "by": F = w.comp(w.T(s), F); alpha = w.turn(s, alpha)
            else:
                Fi = w.inv(F)
                conds.append(self.read(base, w.apply(Fi, s)) ^ self.const(w.B(alpha, s)))
                c = s
                for k2, s2 in steps[idx + 1:]: c = w.turn(s2, c) if k2 == "by" else w.turn(c, s2)
                consts.append(c); alpha ^= s
        info = {"F": F, "alpha": alpha, "conds": conds, "consts": consts, "ind": None}
        self.seg[key] = info; return info
    def indicators(self, info):
        if info["ind"] is None:
            rho = [self.w.full]
            for j, b in enumerate(info["conds"]): rho.append(b if j == 0 else self.reg.AND(rho[-1], b))
            info["ind"] = (rho[-1], [rho[j] ^ rho[j + 1] for j in range(len(info["conds"]))])
        return info["ind"]
    def mul(self, a, b):
        full = self.w.full
        if a in (0, full) or b in (0, full): return a & b
        return self.reg.AND(a, b)
    def read(self, tr, h):
        """B(tr(x), h) as a wire"""
        key = (repr(tr), h)
        if key in self.rmemo: return self.rmemo[key]
        w = self.w; n = self.norm(tr)
        if n[0] == "C": r = self.const(w.B(n[1], h))
        elif n[0] == "X": r = w.tt(lambda x: w.B(x, h))
        elif n[0] == "M":
            s, t = n[1], n[2]; beta = self.pair(s, t, w.I())
            r = self.read(t, h) ^ self.mul(beta, self.read(s, h))
        else:
            base, steps = n[1], n[2]; info = self.segment(base, steps)
            r = 0
            if info["conds"]:
                none, fail = self.indicators(info)
                for j, c in enumerate(info["consts"]):
                    if w.B(c, h): r ^= fail[j]
            else: none = w.full
            inner = self.read(base, w.apply(w.inv(info["F"]), h)) ^ self.const(w.B(info["alpha"], h))
            r ^= self.mul(none, inner)
        self.rmemo[key] = r; return r
    def pair(self, a, b, K):
        """B(a(x), K b(x)) as a wire"""
        key = (repr(a), repr(b), K)
        if key in self.pmemo: return self.pmemo[key]
        w = self.w; na, nb = self.norm(a), self.norm(b)
        Ki = w.inv(K)
        if na[0] == "C": r = self.read(b, w.apply(Ki, na[1]))
        elif nb[0] == "C": r = self.read(a, w.apply(K, nb[1]))
        elif na[0] == "M":
            s, t = na[1], na[2]; beta = self.pair(s, t, w.I())
            r = self.pair(t, b, K) ^ self.mul(beta, self.pair(s, b, K))
        elif na[0] == "S":
            base, steps = na[1], na[2]; info = self.segment(base, steps)
            G = [self.read(b, w.apply(Ki, c)) for c in info["consts"]]
            Fi = w.inv(info["F"])
            gn = self.pair(base, b, w.comp(Fi, K)) ^ self.read(b, w.apply(Ki, info["alpha"]))
            if not info["conds"]: r = gn
            else:
                H = G[-1] ^ gn
                for j in range(len(info["conds"]) - 1, 0, -1): H = G[j - 1] ^ G[j] ^ self.mul(info["conds"][j], H)
                r = G[0] ^ self.mul(info["conds"][0], H)
        else:   # a is x
            if nb[0] == "X":
                r = quad(w, self.reg, w.tt(lambda x: w.B(x, w.apply(K, x))))
            else:
                r = self.pair(b, "x", Ki)
        self.pmemo[key] = r; return r
def quad(w, reg, f):
    a = [(f >> x) & 1 for x in range(w.N)]
    for i in range(w.D):
        for x in range(w.N):
            if x >> i & 1: a[x] ^= a[x ^ (1 << i)]
    mons = [x for x in range(w.N) if a[x]]
    assert all(bin(x).count("1") <= 2 for x in mons)
    Q = {x for x in mons if bin(x).count("1") == 2}; wire = 0
    for x in mons:
        if bin(x).count("1") < 2: wire ^= (w.full if x == 0 else w.tt(lambda y, x=x: (y & x) != 0))
    while Q:
        mon = min(Q); i, j = [k for k in range(w.D) if mon >> k & 1]
        Li = {k for k in range(w.D) if k not in (i, j) and ((1 << i) | (1 << k)) in Q}
        Lj = {k for k in range(w.D) if k not in (i, j) and ((1 << j) | (1 << k)) in Q}
        u = w.tt(lambda y: ((y >> i) & 1) ^ (sum((y >> k) & 1 for k in Lj) & 1))
        v = w.tt(lambda y: ((y >> j) & 1) ^ (sum((y >> k) & 1 for k in Li) & 1))
        wire ^= reg.AND(u, v)
        for k in Li: Q ^= {(1 << i) | (1 << k)}
        for k in Lj: Q ^= {(1 << j) | (1 << k)}
        Q ^= {mon}
        for k in Li:
            for l in Lj:
                if k != l: Q ^= {(1 << k) | (1 << l)}
                else: wire ^= w.tt(lambda y, k=k: (y >> k) & 1)
    return wire
def rand_tree(w, rng, k, u):
    items = ["x"] * u + [("f", rng.randrange(1, w.N)) for _ in range(max(k, 1 - u))]
    while len(items) > 1:
        i, j = rng.sample(range(len(items)), 2); a, b = items[i], items[j]
        items = [it for q, it in enumerate(items) if q not in (i, j)] + [("t", a, b)]
    return items[0]
if __name__ == "__main__":
    m = int(sys.argv[1]); trials = int(sys.argv[2]); umax = int(sys.argv[3]); kmax = int(sys.argv[4])
    w = W(m); rng = random.Random(int(sys.argv[5]) if len(sys.argv) > 5 else 1)
    stats = {}
    for _ in range(trials):
        u = rng.randint(2, umax); ua = rng.randint(0, u); a = rand_tree(w, rng, rng.randint(0, kmax), ua); b = rand_tree(w, rng, rng.randint(0, kmax), u - ua)
        g = Gen(w); out = g.pair(a, b, w.I())
        truth = w.tt(lambda x: w.B(ev(w, a, x), ev(w, b, x)))
        assert g.reg.inspan(out) and out == truth, "wrong"
        t = nturns(a) + nturns(b); n = g.reg.ands
        s = stats.setdefault(u, [0, 0.0, 0, 0]); s[0] += 1; s[1] = max(s[1], n / max(t, 1)); s[2] = max(s[2], n - 2 * t); s[3] = max(s[3], n - t)
    for u in sorted(stats): print(f"uses {u}: {stats[u][0]} comparings; max products/turns {stats[u][1]:.2f}; max products - 2 turns {stats[u][2]}; max products - turns {stats[u][3]}")
