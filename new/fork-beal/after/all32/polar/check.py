"""Exact finite checks for POLAR.md. Standard Python, no search over circuits."""

from hashlib import sha256
from itertools import combinations, permutations, product
from json import dumps
from pathlib import Path
import sys


def parity(x):
    return x.bit_count() & 1


def select(mask, items):
    answer = 0
    for j, item in enumerate(items):
        if (mask >> j) & 1:
            answer ^= item
    return answer


def bits(values):
    return sum(int(a) << i for i, a in enumerate(values))


def rank(values):
    basis = {}
    for v in values:
        while v:
            j = v.bit_length()
            if j in basis:
                v ^= basis[j]
            else:
                basis[j] = v
                break
    return len(basis)


CELLS = (0, 5, 13, 12, 14, 10)
X = (0, 1, 2, 4, 8, 15)
PAIR = tuple(combinations(range(4), 2))
LINEAR = tuple(bits(parity(u & x) for x in X) for u in range(16))
# q is original sign, odd on exactly the third label
BASE = (63, LINEAR[1], LINEAR[2], LINEAR[4], LINEAR[8], 1 << 2)
assert {select(m, CELLS[1:5]) for m in range(16)} == set(range(16))
assert [select(x, CELLS[1:5]) for x in X] == list(CELLS)
assert rank(BASE) == 6
assert [parity(col) for col in BASE] == [0, 0, 0, 0, 0, 1]


def pair(u, v):
    return parity(u & v) ^ (parity(u) & parity(v))


def cross(a, b):
    return bits(((a >> i) & (b >> j)) & 1 for i in range(4) for j in range(4))


def minors(c):
    value = 0
    for i, j in PAIR:
        for k, l in PAIR:
            value ^= ((c >> (4*i+k)) & (c >> (4*j+l))) & 1
            value ^= ((c >> (4*i+l)) & (c >> (4*j+k))) & 1
    return value


def check_free():
    table = [minors(c) for c in range(65536)]
    for a, b in product(range(16), repeat=2):
        assert parity(LINEAR[a] & LINEAR[b]) == pair(a, b)
    for a, b, c, d in product(range(16), repeat=4):
        mixed = cross(a, d) ^ cross(b, c)
        assert table[mixed] == (pair(a, b) & pair(c, d))
    print("free multiplication   256 local checks, 65536 cross-site checks")


def tensor(a, b):
    return bits(((a >> i) & (b >> j)) & 1 for i in range(6) for j in range(6))


def coordinate_extractor():
    # Every linear functional on six-site-label truth vectors is a scalar product.
    dual = [next(d for d in range(64) if bits(parity(d & b) for b in BASE) == 1 << k)
            for k in range(6)]
    primal2 = [tensor(a, b) for a in BASE for b in BASE]
    dual2 = [tensor(a, b) for a in dual for b in dual]
    assert all(bits(parity(d & b) for b in primal2) == 1 << k
               for k, d in enumerate(dual2))
    return dual2


DUAL = coordinate_extractor()


def decompose(f):
    weights = (0, 1, 1, 1, 1, 2)
    idx = bits(parity(d & f) for d in DUAL)
    degree = max((weights[i] + weights[j] for i, j in product(range(6), repeat=2)
                  if (idx >> (i*6+j)) & 1), default=0)
    left = (idx >> 30) & 1
    right = (idx >> 5) & 1
    c = bits((idx >> ((i+1)*6+j+1)) & 1 for i, j in product(range(4), repeat=2))
    return degree, left, right, c, (left & right) ^ minors(c)


def echelon(rows):
    pivots = {}
    for x in rows:
        while x:
            j = x.bit_length()
            if j in pivots:
                x ^= pivots[j]
            else:
                pivots[j] = x
                break
    return sorted(pivots.values(), reverse=True)


def reduce(x, rows):
    for y in rows:
        if (y ^ x) < x:
            x ^= y
    return x


def check_two(goal, linear):
    unit = (1 << 36) - 1
    free = [select(m, linear) for m in range(256)]
    count = 0
    for v0 in free:
        for v in (v0, v0 ^ unit):
            # A two-gate output has form affine + affine*v + x*y*v.
            base = echelon([unit, v] + linear + [f & v for f in linear])
            target = reduce(goal, base)
            for x in free:
                image = echelon([reduce(y & x & v, base) for y in linear])
                assert reduce(target, image)
                count += 1
    print("exact two-gate test   rejected", count, "(outer factor, inner slope) systems")


def check_charged():
    def match(p):
        return bits(p[i] == j for i in range(6) for j in range(6))

    for p in permutations(range(6)):
        deg, left, right, _, q = decompose(match(p))
        assert (deg, left, right, q) == (2, 1, 1, 1)
    goal = match(range(6))
    linear = ([tensor(LINEAR[1 << j], 63) for j in range(4)] +
              [tensor(63, LINEAR[1 << j]) for j in range(4)])
    check_two(goal, linear)
    xnor = [linear[j] ^ linear[j+4] ^ ((1 << 36)-1) for j in range(4)]
    u, v = xnor[0] & xnor[1], xnor[2] & xnor[3]
    assert u & v == goal
    stats = [decompose(col) for col in [u, v, goal]]
    assert [s[0] for s in stats] == [2, 2, 2]
    assert [s[-1] for s in stats] == [0, 0, 1]
    print("paid multiplication   720 permutation tables, 36 labelled input pairs")
    print("U, V, UV (degree, signs, matrix, Pfaffian)", stats)
    data = [dict(left=x, right=y, U=(u >> i) & 1, V=(v >> i) & 1,
                 UV=(u & v) >> i & 1) for i, (x, y) in enumerate(product(CELLS, repeat=2))]
    return dict(cells=CELLS, linear_codes=X, stats=stats, rows=data)


def check_native(control, cli):
    sys.path.insert(0, str(Path(__file__).resolve().parents[2] / 'closure21'))
    from native import run, array
    rows = control['rows']
    # Untransformed cell bits. Compute the invertible relabeling with XOR.
    expr = ['model Polar { case 36 }', 'read unit = ' + array([1] * 36)]
    for side in ('left', 'right'):
        for j in range(4):
            expr.append(f'read {side}{j} = ' + array((r[side] >> j) & 1 for r in rows))
    def plus(xs):
        return xs[0] if len(xs) == 1 else 'other(' + xs[0] + ',' + plus(xs[1:]) + ')'
    for j in range(4):
        mask = next(a for a in range(16)
                    if [parity(a & z) for z in CELLS] == [(x >> j) & 1 for x in X])
        terms = [side+str(i) for side in ('left','right') for i in range(4) if mask >> i & 1]
        expr.append(f'read e{j} = ' + plus(['unit'] + terms))
    expr.extend(['read u = change(e0,e1)', 'read v = change(e2,e3)',
                 'read answer = change(u,v)',
                 'read goal = ' + array(int(r['left'] == r['right']) for r in rows),
                 'prove force(unit,1,other(answer,goal),0)',
                 'prove force(unit,0,answer,"infeasible")',
                 'prove force(u,1,answer,"free")',
                 'prove force(v,1,answer,"free")',
                 'prove force(u,0,answer,0)',
                 'refute derive([u],goal)', 'refute derive([v],goal)',
                 'prove derive([u,v],goal)', 'prove derive([answer],goal)'])
    values, report = run(Path(cli).resolve(), 'Polar', '\n'.join(expr)+'\n')
    assert report['cost']['change'] == report['cost']['checker'] == 3
    for name, key in [('u','U'), ('v','V'), ('answer','UV')]:
        assert values[name] == [r[key] for r in rows]
    receipt = dumps(report, indent=2, sort_keys=True) + '\n'
    path = Path('native.json')
    if '--write' in sys.argv:
        path.write_text(receipt)
    assert path.read_text() == receipt


def wedge(a, b):
    return bits(((a >> i) & (b >> j) ^ (a >> j) & (b >> i)) & 1
                for i, j in combinations(range(3), 2))


def check_budget():
    # d=3. Span of charged wedges of rank s leaves 3-s possible free source bits.
    forms = {frozenset({0})}
    for a, b in product(range(8), repeat=2):
        w = wedge(a, b)
        forms.update({frozenset(set(S) | {v ^ w for v in S}) for S in tuple(forms)})
    for space in forms:
        s = rank(space)
        annihilator = [l for l in range(8) if not any(parity(l & v) for v in space)]
        assert rank(annihilator) + s == 3
        assert len(annihilator) * (1 << s) - 1 == 7
    assert len(forms) == 16
    print("d=3 wedge spaces      16, faithful signatures <=7, rank-two kernels <=7")
    print("six-vertex family     16 > 7+7, so a three-excess graded program is impossible")


def main():
    check_free()
    control = check_charged()
    check_budget()
    encoded = (dumps(control, indent=2, sort_keys=True) + '\n').encode()
    print("counterexample sha256", sha256(encoded).hexdigest())
    if '--write' in sys.argv:
        Path("control.json").write_bytes(encoded)
    assert Path("control.json").read_bytes() == encoded
    if len(sys.argv) > 1:
        check_native(control, sys.argv[1])


if __name__ == '__main__':
    main()
