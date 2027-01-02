"""S2 and S3: both directions of the 'if and only if', near misses, detailed balance (tracker #226)."""
import random
from fractions import Fraction as F
from lib import *

def medium_S2(n, pd, pa, qd, qa, al, be):
    r = {}
    for (i, j) in places(n):
        x = (i, j)
        for y in moves(x, n):
            if i == j:
                k = i
                if y == (k + 1, k): r[('r', x, y)] = al * pd[k]
                elif y == (k, k - 1): r[('r', x, y)] = be * qa[k]
            else:
                if y == (i + 1, j): r[('r', x, y)] = pd[i]
                elif y == (i - 1, j): r[('r', x, y)] = qd[i]
                elif y == (i, j + 1): r[('r', x, y)] = pa[j]
                elif y == (i, j - 1): r[('r', x, y)] = qa[j]
    return r

def is_state(n, r, w):
    return law_matrix(read_T(n, w), generator(n, r))[1]

def detailed_balance_exists(n, r):
    """Exact: positive pi with pi(x) r(x->y) = pi(y) r(y->x) on every link. All rates here positive,
    so the link graph is connected and pi is fixed up to scale by a spanning tree; check every link."""
    P = places(n); pi = {(0, 0): F(1)}
    stack = [(0, 0)]
    while stack:
        x = stack.pop()
        for y in moves(x, n):
            if y not in pi:
                pi[y] = pi[x] * r[('r', x, y)] / r[('r', y, x)]
                stack.append(y)
    return all(pi[x] * r[('r', x, y)] == pi[y] * r[('r', y, x)] for x in P for y in moves(x, n))

def rnd(rng): return F(rng.randint(1, 20), rng.randint(1, 6))

if __name__ == '__main__':
    rng = random.Random(3)
    out = []
    for n in range(2, 7):
        for trial in range(6):
            w = F(rng.randint(1, 9), 10)
            pd = {k: rnd(rng) for k in range(n)}; qd = {k: rnd(rng) for k in range(n + 1)}
            # (1) the stated conditions hold -> must be a state
            r = medium_S2(n, pd, dict(pd), qd, dict(qd), 1 / w, 1 / (1 - w))
            s_yes = is_state(n, r, w)
            # (2) near misses
            res = {}
            k = rng.randrange(n - 1)
            pa = dict(pd); pa[k] += F(1, 1000); res['pa_k off'] = is_state(n, medium_S2(n, pd, pa, qd, dict(qd), 1 / w, 1 / (1 - w)), w)
            k = rng.randrange(1, n)
            qa = dict(qd); qa[k] += F(1, 1000); res['qa_k off'] = is_state(n, medium_S2(n, pd, dict(pd), qd, qa, 1 / w, 1 / (1 - w)), w)
            res['alpha off'] = is_state(n, medium_S2(n, pd, dict(pd), qd, dict(qd), 1 / w + F(1, 1000), 1 / (1 - w)), w)
            res['beta off'] = is_state(n, medium_S2(n, pd, dict(pd), qd, dict(qd), 1 / w, 1 / (1 - w) + F(1, 1000)), w)
            res['w off'] = is_state(n, r, w + F(1, 1000))
            # last-index perturbations specifically (the place the theta freedom lives)
            pa = dict(pd); pa[n - 2] += F(1, 1000); res['pa_{n-2} off'] = is_state(n, medium_S2(n, pd, pa, qd, dict(qd), 1 / w, 1 / (1 - w)), w)
            pa = dict(pd); pa[0] += F(1, 1000); res['pa_0 off'] = is_state(n, medium_S2(n, pd, pa, qd, dict(qd), 1 / w, 1 / (1 - w)), w)
            qa = dict(qd); qa[1] += F(1, 1000); res['qa_1 off'] = is_state(n, medium_S2(n, pd, dict(pd), qd, qa, 1 / w, 1 / (1 - w)), w)
            qa = dict(qd); qa[n - 1] += F(1, 1000); res['qa_{n-1} off'] = is_state(n, medium_S2(n, pd, dict(pd), qd, qa, 1 / w, 1 / (1 - w)), w)
            # (3) random fully independent parameters: state?
            pa = {k: rnd(rng) for k in range(n)}; qa = {k: rnd(rng) for k in range(n + 1)}
            al, be = rnd(rng), rnd(rng)
            res['random'] = is_state(n, medium_S2(n, pd, pa, qd, qa, al, be), w)
            # detailed balance: random alpha=beta vs alpha != beta
            db_eq = detailed_balance_exists(n, medium_S2(n, pd, pa, qd, qa, al, al))
            db_ne = detailed_balance_exists(n, medium_S2(n, pd, pa, qd, qa, al, al + F(1, 1000)))
            print('S2 n=%d w=%s stated->state:%s near-misses state?:%s | DB(alpha=beta):%s DB(alpha!=beta):%s'
                  % (n, w, s_yes, {k: v for k, v in res.items()}, db_eq, db_ne))
    # whole cells / half cells
    for n in range(3, 7):
        pd = {k: F(1) for k in range(n)}; qd = {k: F(1) for k in range(n + 1)}
        whole = [w for w in [F(a, 20) for a in range(1, 20)] if is_state(n, medium_S2(n, pd, pd, qd, qd, F(1), F(1)), w)]
        half = [w for w in [F(a, 20) for a in range(1, 20)] if is_state(n, medium_S2(n, pd, pd, qd, qd, F(2), F(2)), w)]
        print('S2 n=%d whole cells: splits on grid 1/20..19/20 giving a state: %s; half cells: %s' % (n, whole, [str(h) for h in half]))
    # S3
    for n in range(2, 7):
        res = {}
        for s in [F(1), F(1, 2), F(2), F(999, 1000), F(1001, 1000), F(7, 3)]:
            pd = {k: F(1) for k in range(n)}; qd = {k: F(1) for k in range(n + 1)}
            pa = {k: s for k in range(n)}; qa = {k: s for k in range(n + 1)}
            res[str(s)] = is_state(n, medium_S2(n, pd, pa, qd, qa, F(2), F(2)), F(1, 2))
        print('S3 n=%d state for s=' % n, res)
