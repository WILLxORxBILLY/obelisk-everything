"""Class 2 (places answer only the surface): statements S7 and S8, exactly.  tracker #226.

Agent-written 2026-11-14.  Candidate mathematics about stated encodings; adopts nothing.

S7: the surface summary obeys a law of its own only if every place answers by a straight-line
    rule in its own sending, with one pace on each component of the landing.
S8: at unequal paces, one summary per pace is the smallest state; how much stays hidden for ever.

The S8 checks integrate the records' trunk law as exact rational power series in time, so that
"same future" and "different future" are decided on exact Taylor coefficients, not on floats.

Run:  python -B check_answer_only.py [nmax]     (exit code 0 only if all pass)
"""
import random
import sys
from fractions import Fraction as F

from exact import nullspace, rank, matvec
from lattice import places, two_points, flat_shadow, Tally

NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 6
random.seed(20261114)


# ---------------------------------------------------------------- components of a landing

def components(K, P):
    """Components of the landing K (rows = bands, columns = places): places tied by circuits.
    The rref null-space basis consists of fundamental circuits, whose supports generate the ties."""
    ker = nullspace(K, P)
    parent = list(range(P))

    def find(a):
        while parent[a] != a:
            parent[a] = parent[parent[a]]
            a = parent[a]
        return a
    for v in ker:
        supp = [t for t in range(P) if v[t] != 0]
        for t in supp[1:]:
            parent[find(t)] = find(supp[0])
    comp = {}
    for t in range(P):
        comp.setdefault(find(t), []).append(t)
    return list(comp.values()), ker


def is_single_circuit(K, comp):
    """A component is the support of a single circuit when the kernel restricted to it has dimension one
    and its vector has full support there."""
    sub = [[row[t] for t in comp] for row in K]
    ker = nullspace(sub, len(comp))
    return len(ker) == 1 and all(x != 0 for x in ker[0])


def keeps_kernel(K, P, d, ker):
    return all(all(x == 0 for x in matvec(K, [d[t] * v[t] for t in range(P)])) for v in ker)


def band_even_shadow(n):
    """A conserving Shadow: each place spreads its sending evenly over the bands of its stretch."""
    return [[F(1, i - j + 1) if j <= k <= i else F(0) for (i, j) in places(n)] for k in range(n)]


# ---------------------------------------------------------------- S7

def s7(T):
    print("S7  rigidity")
    ok = True
    for trial in range(400):
        m, P = random.randint(1, 4), random.randint(2, 9)
        K = [[F(random.choice([0, 0, 1, 2, -1, 3])) for _ in range(P)] for _ in range(m)]
        comps, ker = components(K, P)
        in_circuit = set(t for v in ker for t in range(P) if v[t] != 0)
        d = [F(random.randint(1, 9)) for _ in range(P)]
        for c in comps:
            if c[0] in in_circuit:
                for t in c:
                    d[t] = d[c[0]]
        ok &= keeps_kernel(K, P, d, ker)                              # constant on components => keeps the kernel
        big = [c for c in comps if len(c) >= 2]
        if big:
            c = random.choice(big)
            d2 = list(d)
            d2[c[0]] += 1
            ok &= not keeps_kernel(K, P, d2, ker)                     # not constant on a component => does not
    T.check("S7 lemma: a diagonal map keeps ker K exactly when it is constant on components (400 random landings)", ok)

    for n in range(2, NMAX + 1):
        P = len(places(n))
        for name, K in (("Two points, even split", two_points(n)), ("Two points, split 1/3", two_points(n, F(1, 3))),
                        ("flat Shadow", flat_shadow(n)), ("band-even Shadow", band_even_shadow(n))):
            comps, ker = components(K, P)
            one = len(comps) == 1
            single = is_single_circuit(K, comps[0]) if one else False
            want_single = (n == 2)
            T.check(f"S7 n={n} {name}: one component; a single circuit exactly when n=2", one and single == want_single)

    # a closed summary with a place that does NOT answer by a straight line: possible on a single circuit (n = 2)
    K = two_points(2)                                                  # places (0,0), (1,0), (1,1)

    def rate_n2(e):
        y = matvec(K, e)
        f = [-2 * (y[0] - e[0]) ** 2, e[1] ** 2, -2 * (y[1] - e[2]) ** 2]
        return matvec(K, f)
    ok = True
    for _ in range(50):
        e = [F(random.randint(1, 20), random.randint(1, 9)) for _ in range(3)]
        ok &= all(x == 0 for x in rate_n2(e))
    T.check("S7 n=2 (single circuit): a closed summary with a place answering by the square of its sending exists", ok)

    # on a rich component: any curvature in one place's answer, or any difference of pace, breaks closure
    for n in range(3, min(NMAX, 5) + 1):
        P = len(places(n))
        for name, K in (("Two points", two_points(n)), ("flat Shadow", flat_shadow(n)), ("band-even Shadow", band_even_shadow(n))):
            ker = nullspace(K, P)
            e = [F(random.randint(5, 20)) for _ in range(P)]

            def summary_rate(e, curve_at=None, pace=None):
                y = matvec(K, e)
                g = [F(1) + sum(y) * (x + 1) / 7 for x in range(P)]     # any function of the summary
                tau = [F(1) + sum(y) / 5] * P if pace is None else pace
                f = [g[x] - tau[x] * e[x] + (e[x] ** 2 / 3 if x == curve_at else 0) for x in range(P)]
                return matvec(K, f)
            straight = True
            curved = False
            paced = False
            for v in ker:
                for s in (F(1, 2), F(-1, 3)):
                    e2 = [a + s * b for a, b in zip(e, v)]
                    straight &= summary_rate(e) == summary_rate(e2)
                    for x in range(P):
                        if summary_rate(e, curve_at=x) != summary_rate(e2, curve_at=x):
                            curved = True
                    pace = [F(1)] * P
                    pace[0] = F(2)
                    if summary_rate(e, pace=pace) != summary_rate(e2, pace=pace):
                        paced = True
            T.check(f"S7 n={n} {name}: straight-line answers at one pace close; one curved answer does not; one odd pace does not",
                    straight and curved and paced)
            # every single place: curving only that place breaks closure (so every place is constrained)
            every = True
            for x in range(P):
                broke = False
                for v in ker:
                    e2 = [a + F(1, 2) * b for a, b in zip(e, v)]
                    if summary_rate(e, curve_at=x) != summary_rate(e2, curve_at=x):
                        broke = True
                every &= broke
            T.check(f"S7 n={n} {name}: curving the answer of any one place breaks closure", every)
    K = two_points(3)
    P = 6
    ker = nullspace(K, P)
    e = [F(random.randint(5, 20)) for _ in range(P)]
    f_two = lambda ee: matvec(K, [F(1) - (F(2) if x == 0 else F(1)) * ee[x] for x in range(P)])
    T.planted("S7 with the claim 'paces may differ between places and the summary still closes' (n=3)",
              all(f_two(e) == f_two([a + b for a, b in zip(e, v)]) for v in ker))


# ---------------------------------------------------------------- exact power series in time

class Series:
    """A truncated power series in t with Fraction coefficients."""
    N = 7

    def __init__(self, c):
        self.c = (list(c) + [F(0)] * (Series.N + 1))[:Series.N + 1]

    @staticmethod
    def const(x):
        return Series([F(x)])

    def __add__(self, o):
        o = o if isinstance(o, Series) else Series.const(o)
        return Series([a + b for a, b in zip(self.c, o.c)])
    __radd__ = __add__

    def __sub__(self, o):
        o = o if isinstance(o, Series) else Series.const(o)
        return Series([a - b for a, b in zip(self.c, o.c)])

    def __rsub__(self, o):
        return Series.const(o) - self

    def __mul__(self, o):
        if not isinstance(o, Series):
            return Series([a * o for a in self.c])
        out = [F(0)] * (Series.N + 1)
        for i, a in enumerate(self.c):
            if a == 0:
                continue
            for j in range(Series.N + 1 - i):
                out[i + j] += a * o.c[j]
        return Series(out)
    __rmul__ = __mul__

    def inv(self):
        b = [F(0)] * (Series.N + 1)
        b[0] = 1 / self.c[0]
        for m in range(1, Series.N + 1):
            b[m] = -sum(self.c[k] * b[m - k] for k in range(1, m + 1)) * b[0]
        return Series(b)


def trunk_series(K, a, area, tau, gamma, kappa, lam, e0, s0):
    """Exact Taylor coefficients, to order Series.N, of the records' trunk law
         de_x/dt = tau_x (gamma b_x/(1+b_x) - e_x),  ds_k/dt = kappa (1 - s_k) A_k/area_k - lam s_k,
         A_k = sum_x a_x K_xk e_x,  b_x = sum_k K_xk s_k A_k / feed_k.
       K is given as rows = bands, columns = places.  Returns (e series, store series, A series)."""
    n, P = len(K), len(K[0])
    feed = [sum(a[x] * K[k][x] for x in range(P)) for k in range(n)]
    e = [[e0[x]] for x in range(P)]
    s = [[s0[k]] for k in range(n)]
    for m in range(Series.N):
        E = [Series(c) for c in e]
        S = [Series(c) for c in s]
        A = [sum((E[x] * (a[x] * K[k][x]) for x in range(P) if K[k][x] != 0), Series.const(0)) for k in range(n)]
        back = [S[k] * A[k] * (1 / feed[k]) for k in range(n)]
        for x in range(P):
            b = sum((back[k] * K[k][x] for k in range(n) if K[k][x] != 0), Series.const(0))
            ans = (b * gamma) * (b + 1).inv()
            de = (ans - E[x]) * tau[x]
            e[x].append(de.c[m] / (m + 1))
        for k in range(n):
            ds = (1 - S[k]) * A[k] * (kappa / area[k]) - S[k] * lam
            s[k].append(ds.c[m] / (m + 1))
    E = [Series(c) for c in e]
    A = [sum((E[x] * (a[x] * K[k][x]) for x in range(P)), Series.const(0)) for k in range(n)]
    return e, s, [Ak.c for Ak in A]


# ---------------------------------------------------------------- S8

def hidden_dim(K, P, tau):
    """Dimension of the largest subspace of ker K carried into itself by diag(tau)."""
    rows = [list(r) for r in K]
    cur = [list(r) for r in K]
    last = P - rank(rows, P)
    for _ in range(P):
        cur = [[c[t] * tau[t] for t in range(P)] for c in cur]
        rows = rows + cur
        d = P - rank(rows, P)
        if d == last:
            break
        last = d
    return last


def class_nullity(K, P, tau):
    tot = 0
    for val in set(tau):
        idx = [t for t in range(P) if tau[t] == val]
        tot += len(idx) - rank([[row[t] for t in idx] for row in K], len(idx))
    return tot


def loops_formula(n, tau, error=None):
    """flat Shadow: sum over pace classes of the number of independent loops of the class's arrow graph."""
    Pl = places(n)
    tot = 0
    for val in set(tau):
        edges = [(Pl[t][1], Pl[t][0] + 1) for t in range(len(Pl)) if tau[t] == val]
        verts = sorted(set(v for ed in edges for v in ed))
        par = {v: v for v in verts}

        def find(u):
            while par[u] != u:
                par[u] = par[par[u]]
                u = par[u]
            return u
        for u, v in edges:
            par[find(u)] = find(v)
        parts = len(set(find(v) for v in verts))
        tot += len(edges) - len(verts) + (1 if error == 'one_part' else parts)
    return tot


def bands_formula(n, tau, error=None):
    """Two points: sum over classes of (#places - #bands touched + #parts with no loop and no odd cycle)."""
    Pl = places(n)
    tot = 0
    for val in set(tau):
        edges = [Pl[t] for t in range(len(Pl)) if tau[t] == val]
        verts = sorted(set(v for ed in edges for v in ed))
        adj = {v: [] for v in verts}
        for i, j in edges:
            adj[i].append(j)
            adj[j].append(i)
        colour = {}
        even_parts = 0
        all_parts = 0
        for s0 in verts:
            if s0 in colour:
                continue
            colour[s0] = 0
            stack = [s0]
            even = True
            while stack:
                u = stack.pop()
                for v in adj[u]:
                    if v not in colour:
                        colour[v] = 1 - colour[u]
                        stack.append(v)
                    elif colour[v] == colour[u]:
                        even = False                                   # a loop (u == v) or an odd cycle
            even_parts += even
            all_parts += 1
        tot += len(edges) - len(verts) + (all_parts if error == 'all_parts' else even_parts)
    return tot


def s8(T):
    print("S8  the smallest trace at unequal paces")
    allok = True
    for n in range(3, NMAX + 1):
        P = len(places(n))
        for m in (1, 2, 3, 5, P):
            for trial in range(3):
                tau = [F(random.randint(1, m)) for _ in range(P)] if m < P else [F(t + 1) for t in range(P)]
                a = hidden_dim(two_points(n), P, tau)
                b = hidden_dim(flat_shadow(n), P, tau)
                allok &= (a == class_nullity(two_points(n), P, tau) == bands_formula(n, tau))
                allok &= (b == class_nullity(flat_shadow(n), P, tau) == loops_formula(n, tau))
                if m == 1:
                    allok &= (a == b == n * (n - 1) // 2)
                if m == P:
                    allok &= (a == b == 0)
    T.check("S8(iii): hidden for ever = sum over pace classes of the class nullity = the two graph formulas "
            f"(n=3..{NMAX}; 1, 2, 3, 5 and all-distinct paces); one pace hides the whole kernel, all-distinct hides nothing", allok)
    n = 5
    P = len(places(n))
    caught_l = caught_b = False
    for trial in range(40):
        tau = [F(random.randint(1, 3)) for _ in range(P)]
        if hidden_dim(flat_shadow(n), P, tau) != loops_formula(n, tau, 'one_part'):
            caught_l = True
        if hidden_dim(two_points(n), P, tau) != bands_formula(n, tau, 'all_parts'):
            caught_b = True
    T.planted("S8(iii) loop formula counting one connected part per class", not caught_l)
    T.planted("S8(iii) band formula counting every part as free of odd cycles", not caught_b)

    # (i) and (ii) on the records' trunk, by exact Taylor coefficients in time
    for n, kind in ((3, 'two'), (3, 'shadow'), (4, 'two')):
        Pl = places(n)
        P = len(Pl)
        K = two_points(n) if kind == 'two' else band_even_shadow(n)
        a = [(F(1) if i > j else F(1, 2)) * F(2 * i + 1, 2 * n) / (n * n) for (i, j) in Pl]     # the records' ring weights
        area = [F(2 * k + 1, 2 * n) / n for k in range(n)]
        gamma, kappa, lam = F(3), F(1), F(3, 4)
        tau = [F(1) if (i + j) % 2 == 0 else F(2) for (i, j) in Pl]                                # two pace classes
        classes = sorted(set(tau))
        e0 = [F(random.randint(3, 12), 10) for _ in range(P)]
        s0 = [F(random.randint(1, 8), 10) for _ in range(n)]
        Ka = [[K[k][x] * a[x] for x in range(P)] for k in range(n)]                                # arrivals in amounts
        # a direction hidden for ever: in the kernel of the arrivals class by class
        rows = [[Ka[k][x] if tau[x] == c else F(0) for x in range(P)] for c in classes for k in range(n)]
        hid = nullspace(rows, P)
        # a direction in the kernel of the arrivals that is NOT hidden class by class
        ker = nullspace(Ka, P)
        leak = None
        for v in ker:
            if any(x != 0 for x in matvec(rows, v)):
                leak = v
                break
        base = trunk_series(K, a, area, tau, gamma, kappa, lam, e0, s0)
        if hid:
            v = hid[0]
            scale = F(1, 20) / max(abs(x) for x in v)
            alt = trunk_series(K, a, area, tau, gamma, kappa, lam, [x + scale * y for x, y in zip(e0, v)], s0)
            same = (base[2] == alt[2]) and (base[1] == alt[1])
            T.check(f"S8(ii) n={n} {kind}: two starts with equal stores and equal per-pace arrivals have identical arrivals and stores "
                    f"to order t^{Series.N} (exact)", same)
        else:
            T.check(f"S8(ii) n={n} {kind}: (no direction hidden class by class in this example)", True)
        if leak is not None:
            scale = F(1, 20) / max(abs(x) for x in leak)
            d = [scale * y for y in leak]
            alt = trunk_series(K, a, area, tau, gamma, kappa, lam, [x + y for x, y in zip(e0, d)], s0)
            # first order at which the arrivals differ, and the predicted first difference (-1)^m K T^m d / m!
            first = None
            for mth in range(Series.N + 1):
                if any(base[2][k][mth] != alt[2][k][mth] for k in range(n)):
                    first = mth
                    break
            pred = None
            vec = list(d)
            fact = 1
            for mth in range(Series.N + 1):
                if mth > 0:
                    vec = [-tau[x] * vec[x] for x in range(P)]
                    fact *= mth
                img = matvec(Ka, vec)
                if any(x != 0 for x in img):
                    pred = (mth, [x / fact for x in img])
                    break
            ok = (first is not None and pred is not None and first == pred[0]
                  and all(alt[2][k][first] - base[2][k][first] == pred[1][k] for k in range(n)))
            T.check(f"S8(ii) n={n} {kind}: equal arrivals and stores but unequal per-pace arrivals: the arrivals part at order "
                    f"t^{first}, by exactly (-1)^m K T^m d / m! (exact)", ok)
        # (i): the per-pace arrivals follow their own law: check the first Taylor coefficient against the closed formula
        e, s, A = base
        ok = True
        feed = [sum(a[x] * K[k][x] for x in range(P)) for k in range(n)]
        A0 = [A[k][0] for k in range(n)]
        bvec = [sum(K[k][x] * s0[k] * A0[k] / feed[k] for k in range(n)) for x in range(P)]
        G = [gamma * b / (1 + b) for b in bvec]
        for c in classes:
            for k in range(n):
                yg = sum(Ka[k][x] * e0[x] for x in range(P) if tau[x] == c)
                closed = c * (sum(Ka[k][x] * G[x] for x in range(P) if tau[x] == c) - yg)
                full = sum(Ka[k][x] * e[x][1] for x in range(P) if tau[x] == c)
                ok &= (closed == full)
        T.check(f"S8(i) n={n} {kind}: the per-pace arrivals' rate of change is the closed formula (exact)", ok)


if __name__ == '__main__':
    T = Tally("check_answer_only")
    s7(T)
    s8(T)
    sys.exit(0 if T.summary() else 1)
