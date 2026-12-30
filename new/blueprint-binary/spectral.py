"""Exact right-hand envelope certificate. python -B spectral.py [controller.json]"""
import json
from fractions import Fraction
from pathlib import Path
import sys
from sympy import Matrix, Poly, ZZ, Rational, symbols

x = symbols("x")
ROOT = Path(__file__).resolve().parent


def rows(g, r):
    n = g["states"]
    assert n >= 1 and type(r) is int and r > 0
    out = [[tuple(r * int(i == j) for j in range(n))] for i in range(n)]
    used = set()
    for a, i, sources in g["rows"]:
        assert 0 <= i < n and sources
        for j in sources:
            assert 0 <= j < n and (a, j) not in used
            used.add((a, j))
        out[i].append(tuple(int(j in sources) for j in range(n)))
    return out


def lp(menu, q):
    """Dual simplex tableau in standard max form, primal slack-column prices."""
    a, b = q.numerator, q.denominator
    n = len(menu)
    cols = [(i, p) for i, options in enumerate(menu) for p in options]
    m = len(cols)
    tab = [[a * (i == j) - b*p[j] for i, p in cols] +
           [int(k == j) for k in range(n)] + [1] for j in range(n)]
    tab.append([-b]*m + [0]*(n+1))
    basis = list(range(m, m+n))
    den = 1
    pivots = 0
    while True:
        h = next((j for j, v in enumerate(tab[-1][:-1]) if v < 0), None)
        if h is None:
            break
        cand = [i for i in range(n) if tab[i][h] > 0]
        if not cand:
            return None, pivots
        i = min(cand, key=lambda j: (Fraction(tab[j][-1], tab[j][h]), basis[j]))
        z = tab[i][h]
        for j, row in enumerate(tab):
            if j != i:
                nums = [z*t - row[h]*w for t, w in zip(row, tab[i])]
                assert all(t % den == 0 for t in nums)
                tab[j] = [t//den for t in nums]
        basis[i] = h
        den = z
        pivots += 1
    v = tab[-1][m:-1]
    assert min(v) > 0 and sum(v) == tab[-1][-1]
    pol = []
    for i, options in enumerate(menu):
        slack = [a*v[i] - b*sum(c*t for c, t in zip(p, v)) - b*den for p in options]
        assert min(slack) == 0
        pol.append(slack.index(0))
    return tuple(pol), pivots


def polynomials(menu, pol):
    n = len(menu)
    assert len(pol) == n and all(0 <= j < len(o) for j, o in zip(pol, menu))
    p = Matrix([o[j] for j, o in zip(pol, menu)])
    coeff = p.charpoly().all_coeffs()
    det = Poly.from_list(coeff, x, domain=ZZ)
    ones = Matrix.ones(n, 1)
    col = ones
    seq = [col]
    for c in coeff[1:-1]:
        col = p*col + c*ones
        seq.append(col)
    num = [Poly.from_list([u[i] for u in seq], x, domain=ZZ) for i in range(n)]
    slacks = []
    for i, options in enumerate(menu):
        for j, row in enumerate(options):
            slack = num[i].mul(Poly(x, x, domain=ZZ)) - det
            for k, v in enumerate(row):
                if v:
                    slack -= num[k].mul_ground(v)
            if j == pol[i]:
                assert slack.is_zero
            if not slack.is_zero:
                slacks.append(slack)
    return det, num, slacks


def right_sign(f, det, lo, hi):
    """Return vanishing order and sign immediately to right, or request refinement."""
    assert not f.is_zero
    k = 0
    if lo == hi:
        while f.eval(lo) == 0:
            k += 1
            f = f.diff()
    else:
        while f.gcd(det).count_roots(lo, hi):
            k += 1
            f = f.diff()
        if f.count_roots(lo, hi):
            return None
    return k, int(bool(f.eval(hi) > 0))


def certify(menu, r, pol):
    det, num, slacks = polynomials(menu, pol)
    bits = 16
    while True:
        (a, b), mult = det.intervals(eps=Rational(1, 2**bits))[-1]
        if b < r:
            return None
        if a >= r:
            signs = [right_sign(f, det, a, b) for f in num + slacks]
            if None not in signs:
                if any(sig == 0 for _, sig in signs):
                    return None
                break
        bits *= 2
    orders = [k for k, _ in signs[:len(menu)]]
    d = int(mult)-min(orders)-1
    assert d >= 0
    return dict(policy=list(pol), det=list(map(int, det.all_coeffs())),
                beta=[str(a), str(b)], radix=r, lambda_interval=[str(a/r), str(b/r)],
                mult=int(mult), orders=orders, d=d, nonzero_slacks=len(slacks))


def solve(g, r):
    menu = rows(g, r)
    low = Fraction(r)
    high = Fraction(max(r, len(menu))+1)
    tried = set()
    calls = pivots = 0
    while True:
        q = high if calls == 0 else (low+high)/2
        pol, steps = lp(menu, q)
        pivots += steps
        calls += 1
        if pol is None:
            low = q
            continue
        high = q
        if pol not in tried:
            tried.add(pol)
            cert = certify(menu, r, pol)
            if cert is not None:
                return dict(graph=g, certificate=cert, lp_calls=calls,
                            pivots=pivots, candidates=len(tried))


def verify(entry):
    c = entry["certificate"]
    r = c["radix"]
    assert certify(rows(entry["graph"], r), r, c["policy"]) == c


def cases():
    for line in (ROOT.parent/"blueprint-cyclic/evidence/controllers.jsonl").read_text().splitlines():
        src = json.loads(line)
        g = src['growth']
        yield src['name'], g['graph'], g['radix']
    for k in (1, 2, 3):
        # k linked Fibonacci blocks. Distinct inputs for distinct rows.
        edges = []
        for j in range(0, 2*k, 2):
            edges += [[j, j, [j, j+1] + ([j-1] if j else [])], [j+1, j+1, [j]]]
        yield "phi."+str(k), dict(states=2*k, rows=edges), 1
    for name, n, dest, r in [('free',4,range(4),4), ('sync',4,(0,3),2),
                             ('sync.spare',4,(0,3),3), ('diagonal',2,(0,1),2)]:
        yield name, dict(states=n, rows=[[i, i, list(range(n))] for i in dest]), r
    yield 'switch', dict(states=6, rows=[[4, 0, [1,2,3,4,5]]] + [[i, i, [0,1,2,3]] for i in range(4)]), 1
    yield 'shift', dict(states=4, rows=[[0,0,[0,1,2,3]],[1,1,[0]],[1,2,[1]],[1,3,[2,3]]]), 2


if __name__ == "__main__":
    if len(sys.argv) == 2:
        controller = json.loads(Path(sys.argv[1]).read_text())
        result = solve(controller, controller["radix"])
        verify(result)
        print(json.dumps(result))
    else:
        for name, graph, radix in cases():
            result = solve(graph, radix)
            verify(result)
            print(json.dumps(dict(name=name, **result), separators=(',', ':')), flush=True)
