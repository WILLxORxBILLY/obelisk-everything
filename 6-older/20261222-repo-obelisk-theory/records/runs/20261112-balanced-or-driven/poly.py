# Copied into the run folder for reproducibility; run with python3 -I.
# tracker #164: tiny polynomial arithmetic to find linear_combination coefficients (s^2 = 3).
from fractions import Fraction as F
from collections import defaultdict
V = ['s', 't', 'a', 'b']

class P:
    def __init__(self, d=None):
        self.d = {k: v for k, v in (d or {}).items() if v != 0}
    @staticmethod
    def c(x): return P({(0, 0, 0, 0): F(x)})
    @staticmethod
    def v(name):
        e = [0]*4; e[V.index(name)] = 1; return P({tuple(e): F(1)})
    def __add__(self, o):
        o = o if isinstance(o, P) else P.c(o); d = defaultdict(F);
        for k, v in self.d.items(): d[k] += v
        for k, v in o.d.items(): d[k] += v
        return P(d)
    __radd__ = __add__
    def __neg__(self): return P({k: -v for k, v in self.d.items()})
    def __sub__(self, o): return self + (-(o if isinstance(o, P) else P.c(o)))
    def __rsub__(self, o): return P.c(o) - self
    def __mul__(self, o):
        o = o if isinstance(o, P) else P.c(o); d = defaultdict(F)
        for k1, v1 in self.d.items():
            for k2, v2 in o.d.items():
                d[tuple(x+y for x, y in zip(k1, k2))] += v1*v2
        return P(d)
    __rmul__ = __mul__
    def __pow__(self, n):
        r = P.c(1)
        for _ in range(n): r = r*self
        return r
    def lean(self, names):
        terms = []
        for k, v in sorted(self.d.items()):
            mon = '*'.join(f'{names[i]}^{e}' if e > 1 else names[i] for i, e in enumerate(k) if e)
            coef = f'({v.numerator}/{v.denominator})' if v.denominator != 1 else f'({v.numerator})'
            terms.append(coef + ('*' + mon if mon else ''))
        return ' + '.join(terms) if terms else '0'

def div_s2m3(p):
    # p = (s^2-3) q + r, division in s
    q = P(); r = P(dict(p.d))
    while True:
        top = max((k[0] for k in r.d), default=-1)
        if top < 2: break
        lead = P({k: v for k, v in r.d.items() if k[0] == top})
        m = P({(k[0]-2,)+k[1:]: v for k, v in lead.d.items()})
        q = q + m
        r = r - m*(P.v('s')**2 - 3)
    return q, r

s, t, a, b = (P.v(x) for x in V)

def case(bw, rho, x3, x3n, gap):
    e = [a, b, -a-b]
    # Q for line with rates 1 (0-1) and bw (1-2)
    Qe = [e[1]-e[0], e[0] + bw*e[2] - (1+bw)*e[1], bw*e[1] - bw*e[2]]
    Pe = [e[i] + t*Qe[i] for i in range(3)]
    N = lambda u: sum((ui**2 for ui in u), P())
    w = sum((x3[i]*e[i] for i in range(3)), P())
    D = x3n*(rho**2*N(e) - N(Pe)) - gap*w**2
    return D

DA = case(1, 1 - t, [1, -2, 1], 6, 4*t*(1-2*t))
print("case A residual (should be 0):", DA.d)
DB = case(2, 1 - (3 - s)*t, [P.c(1), -2 - s, 1 + s], 12 + 6*s, 4*s*t*(1 - 3*t))
q, r = div_s2m3(DB)
print("case B remainder (should be 0):", r.d)
print("q =", q.lean(['s', 'τ', 'e 0', 'e 1']))

# triangle rotation check and eigenvector for line12 slow pattern
x = [P.c(1), s - 2, 1 - s]
Qx = [x[1]-x[0], x[0] + 2*x[2] - 3*x[1], 2*x[1] - 2*x[2]]
for i in range(3):
    dd = Qx[i] - (s - 3)*x[i]
    qq, rr = div_s2m3(dd)
    print("slow eig comp", i, "rem", rr.d, "q", qq.lean(['s', 'τ', 'e 0', 'e 1']))
