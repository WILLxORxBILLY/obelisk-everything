"""S16 lattice cases from the statement sheet alone; own code (tracker #226, closing wording review)."""
import random
from fractions import Fraction as Fr
from mylin import kernel, rank, mv
random.seed(7)
H = Fr(1, 2)

def places(n): return [(i, j) for i in range(n) for j in range(i + 1)]
def moves(n, x):
    i, j = x; out = []
    if i <= n - 2: out.append(('i+', (i + 1, j)))
    if i - 1 >= j: out.append(('i-', (i - 1, j)))
    if j + 1 <= i: out.append(('j+', (i, j + 1)))
    if j >= 1: out.append(('j-', (i, j - 1)))
    return out
def shadow(n):
    P = places(n); return [[Fr(1) if j <= k <= i else Fr(0) for (i, j) in P] for k in range(n)]
def twop(n, w=H):
    P = places(n)
    return [[(w if i == k else 0) + ((1 - w) if j == k else 0) for (i, j) in P] for k in range(n)]
def gen(n, rate, kappa=lambda x: 0):
    P = places(n); idx = {x: t for t, x in enumerate(P)}
    A = [[Fr(0)] * len(P) for _ in P]
    for x in P:
        for lab, y in moves(n, x):
            r = Fr(rate(x, lab))
            A[idx[y]][idx[x]] += r; A[idx[x]][idx[x]] -= r
        A[idx[x]][idx[x]] -= Fr(kappa(x))
    return A
def rq(lo=1, hi=9): return Fr(random.randint(lo, hi), random.randint(1, 4))

def s4_rate(P, Q, th):
    def rate(x, lab):
        i, j = x
        if lab == 'i+': return P[i + 1]
        if lab == 'j-': return Q[j]
        if i >= j + 2: return Q[i + 1] if lab == 'i-' else P[j]
        # i == j+1
        return (Q[j + 2] + th[j]) if lab == 'i-' else (P[j] + th[j])
    return rate
def s4_tau(P, Q, th, k0, variant=None, odd=None):
    def tau(x):
        i, j = x
        if x == odd: return k0 + Fr(1, 3)
        if i == j:
            if variant == 'one': return k0
            if variant == 'Qj': return k0 + P[j] + (Q[j] if j else 0)
            return k0 + P[j] + Q[j + 1]
        if i == j + 1: return k0 if variant == 'nothetatau' else k0 - th[j]
        return k0
    return tau

def rhs(n, K, rate_of_y, tau_of_y, g_of_y, e, curve=None):
    P = places(n); y = mv(K, e)
    A = gen(n, rate_of_y(y))
    tau = tau_of_y(y)
    f = [g_of_y[t](y) - tau(x) * e[t] + (curve[t] * e[t] ** 2 if curve else 0) for t, x in enumerate(P)]
    return mv(K, [a + b for a, b in zip(mv(A, e), f)]), y

def closed(n, K, rate_of_y, tau_of_y, g, curve=None, trials=4):
    P = places(n); N = kernel(K, len(P))
    for _ in range(trials):
        e = [rq() for _ in P]
        base, y = rhs(n, K, rate_of_y, tau_of_y, g, e, curve)
        for _ in range(3):
            co = [Fr(random.randint(-3, 3), 2) for _ in N]
            c = [sum((a * v[t] for a, v in zip(co, N)), Fr(0)) for t in range(len(P))]
            if rhs(n, K, rate_of_y, tau_of_y, g, [a + b for a, b in zip(e, c)], curve)[0] != base:
                return False
    return True

def answers(n):
    out = []
    for _ in places(n):
        a, b, c = rq(), rq(), rq()
        out.append(lambda y, a=a, b=b, c=c: a + b * y[0] * y[-1] + c * y[1] ** 3 / (1 + y[0] ** 2))
    return out

log = []
def rep(s): print(s, flush=True); log.append(s)

for n in range(3, 6 + 1):
    K = shadow(n); g = answers(n); Pl = places(n)
    P0 = [rq() for _ in range(n)]; Q0 = [None] + [rq() for _ in range(n)]; k00 = rq()
    for label, th in (('theta=0', [Fr(0)] * (n - 1)), ('theta!=0', [Fr(random.randint(-3, 3), 5) for _ in range(n - 1)])):
        # trade and paces depending on the reading (allowed by the sheet: Q(y,z,t))
        scale = lambda y: 1 + y[0] ** 2
        Pof = lambda y: [p * scale(y) for p in P0]
        Qof = lambda y: [None] + [q * scale(y) for q in Q0[1:]]
        k0of = lambda y: k00 + y[-1] ** 2
        rate_y = lambda y, th=th: s4_rate(Pof(y), Qof(y), th)
        tau_y = lambda y, th=th: s4_tau(Pof(y), Qof(y), th, k0of(y))
        ok = closed(n, K, rate_y, tau_y, g)
        # conserving trade? (kappa = 0 in gen) and the stated closed law
        e = [rq() for _ in Pl]; val, y = rhs(n, K, rate_y, tau_y, g, e)
        Pp, Qq, k0 = Pof(y), Qof(y), k0of(y)
        S = y + [0]
        want = [Pp[a] * ((S[a - 1] if a else 0) - S[a]) + Qq[a + 1] * ((S[a + 1] if a + 1 < n else 0) - S[a]) - k0 * S[a]
                + sum(g[t](y) * K[a][t] for t in range(len(Pl))) for a in range(n)]
        rep(f"n={n} Shadow {label}, conserving S4 trade + stated paces, rates and paces depending on y: closed={ok}; law as stated={val == want}")
        for variant in ('one', 'Qj', 'nothetatau') if label == 'theta!=0' else ('one', 'Qj'):
            bad = closed(n, K, rate_y, lambda y, th=th, v=variant: s4_tau(Pof(y), Qof(y), th, k0of(y), v), g)
            rep(f"   near miss paces '{variant}': closed={bad}")
        bad = closed(n, K, rate_y, lambda y, th=th: s4_tau(Pof(y), Qof(y), th, k0of(y), odd=(n - 1, 0)), g)
        rep(f"   near miss: one off-surface place (n-1,0) a pace 1/3 faster: closed={bad}")
        curve = [Fr(0)] * len(Pl); curve[1] = Fr(1, 5)
        rep(f"   near miss: answer curved at one place: closed={closed(n, K, rate_y, tau_y, g, curve)}")
    # Two points, even split: S1 rates with theta, conserving, one pace
    K = twop(n)
    p = [rq() for _ in range(n - 1)]; q = [None] + [rq() for _ in range(n - 1)]; th = [Fr(random.randint(-2, 2), 7) for _ in range(n - 1)]
    def s1_rate(x, lab, p=p, q=q, th=th):
        i, j = x
        if i == j: return 2 * p[i] if lab == 'i+' else 2 * q[j]
        if lab == 'i+': return p[i]
        if lab == 'j-': return q[j]
        if i >= j + 2: return q[i] if lab == 'i-' else p[j]
        return (q[j + 1] + H * th[j]) if lab == 'i-' else (p[j] + H * th[j])
    t0 = rq()
    ok = closed(n, K, lambda y: s1_rate, lambda y: (lambda x: t0 + y[0] ** 2), g)
    odd = closed(n, K, lambda y: s1_rate, lambda y: (lambda x: t0 + (1 if x == (n - 1, 1) else 0)), g)
    rep(f"n={n} Two points w=1/2: S1 trade + one pace (pace depending on y): closed={ok}; second pace at (n-1,1): closed={odd}")

open('s16_output.txt', 'w').write('\n'.join(log) + '\n')
