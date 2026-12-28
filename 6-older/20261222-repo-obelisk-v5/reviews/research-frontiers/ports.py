"""Frozen port identification tests. Standard library, exact arithmetic."""
import argparse
import importlib.util
import json
import sys
from fractions import Fraction as Q
from itertools import combinations
from pathlib import Path
from random import Random

ROOT = Path(__file__).resolve().parents[2]
WALK = ROOT / 'arena' / 'write_reset'
sys.path.insert(0, str(WALK))
from propagation import HOSTS


def fixture(n):
    # A private copy of the frozen constructor: its only mesh globals are N and PAIRS.
    spec = importlib.util.spec_from_file_location('port_fixture', WALK / 'propagation.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    module.N = n
    module.PAIRS = tuple(combinations(range(n), 2))
    return module


def read_rows(model, host):
    walk = model.Walk(host, delayed=False)
    states = []
    for pair in model.PAIRS:
        vector = [0] * walk.size
        vector[walk.cells[0, pair]] = 1
        states.append(vector)
    den = 1
    for _ in range(model.WRITE_TICKS):
        states, den = walk.advance(states, den)
    for state in states:
        assert model.energy(state) == den**2
        state[:walk.exterior_size] = [0] * walk.exterior_size
    receiver = walk.cells[1, (0, 1)]
    rows = []
    for _ in range(model.N):
        states, den = walk.advance(states, den)
        rows.append([Q(state[receiver], den) for state in states])
    return rows


def polarized_gram(rows):
    # Each in-phase double write is normalized by sqrt(2). P(e+f) below
    # is twice that unit-energy reading. Add powers across the specified ticks.
    columns = list(zip(*rows))
    singles = [sum(x*x for x in col) for col in columns]
    out = []
    for a, col in enumerate(columns):
        row = []
        for b, other in enumerate(columns):
            twice_double = sum((x+y)**2 for x,y in zip(col, other))
            row.append((twice_double - singles[a] - singles[b])/2)
        out.append(row)
    return out


def rref(rows):
    a = [[Q(x) for x in row] for row in rows]
    pivots = []
    for j in range(len(a[0])):
        k = len(pivots)
        pivot = next((i for i in range(k, len(a)) if a[i][j]), None)
        if pivot is None:
            continue
        a[k], a[pivot] = a[pivot], a[k]
        p = a[k][j]
        a[k] = [v/p for v in a[k]]
        for i in range(len(a)):
            if i != k and a[i][j]:
                q = a[i][j]
                a[i] = [v-q*w for v,w in zip(a[i], a[k])]
        pivots.append(j)
    return a[:len(pivots)], pivots


def facets(columns):
    """Enumerate supporting hyperplanes through d-1 independent rays."""
    d = len(columns[0])
    found = set()
    for selected in combinations(columns, d-1):
        reduced, piv = rref(selected)
        if len(piv) != d-1:
            continue
        free = next(j for j in range(d) if j not in piv)
        normal = [Q(0)]*d
        normal[free] = 1
        for i,j in enumerate(piv):
            normal[j] = -reduced[i][free]
        scores = [sum(v*w for v,w in zip(col,normal)) for col in columns]
        if min(scores) < 0 < max(scores):
            continue
        found.add(tuple(i for i,s in enumerate(scores) if s == 0))
    return found


def run(n, constructor):
    model = fixture(n)
    pairs = model.PAIRS
    rows = read_rows(model, constructor(n))
    triangle = [pairs.index(p) for p in ((0,1), (0,2), (1,2))]
    tri = polarized_gram([[row[i] for i in triangle] for row in rows[:3]])
    (a,b,c), (_,d,e), (_,_,f) = tri
    det = a*d*f + 2*b*c*e - a*e**2 - d*c**2 - f*b**2
    margin = 4*det/(27*a*d*f) if a*d*f else Q(0)
    order = list(range(len(pairs)))
    Random(20261204).shuffle(order)
    # Arbitrary fixed positive source gains. Reconstruction sees only the Gram.
    blind = [[row[j]*(k+2) for k,j in enumerate(order)] for row in rows]
    coords, pivots = rref(polarized_gram(blind))
    result = {'triangle_rank':len(rref(tri)[1]), 'rank':len(pivots),
              'entry_error_bound_floor_1e15':(margin*10**15).__floor__()}
    if len(pivots) == n:
        faces = facets(list(zip(*coords)))
        stars = {tuple(k for k,j in enumerate(order) if i in pairs[j]) for i in range(n)}
        small = {face for face in faces if len(face) == n-1}
        assert stars <= small
        if n == 5:
            assert small == stars
            assert all(sum(k in s for s in small)==2 for k in range(len(order)))
        elif n == 4:
            assert len(small) == 8
            other = small - stars
            assert other == {tuple(k for k,j in enumerate(order) if i not in pairs[j]) for i in range(n)}
        result['facet_sizes'] = sorted(map(len, faces))
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--emit', action='store_true')
    opts = parser.parse_args()
    result = {str(n): {host(n).name:run(n,host) for host in HOSTS} for n in (4,5)}
    if opts.emit:
        print(json.dumps(result, sort_keys=True, indent=2))
    elif result != json.loads(Path(__file__).with_name('ports.json').read_text()):
        raise SystemExit('port rank or face certificate mismatch')
    else:
        print('All sixteen host-size cases reproduce from the frozen local receiver.')


if __name__ == '__main__':
    main()
