"""Classify the global equality cases of the exact local entropy inequality."""
from collections import defaultdict
from fractions import Fraction as F
from pathlib import Path
import runpy
if not __debug__:
    raise RuntimeError("Use assertions.")
base = runpy.run_path(str(Path(__file__).with_name("polytope.py")))
sign = base["sign"]
V = base["vertices"]()
families = base["certify"](V)
D = (1, 2, 3)


def read(row, d):
    u, v, r, s = [sum(sign(d, y)*row[4*i+y] for y in range(4)) for i in range(4)]
    return u+v, u-v, r+s, r-s


def opposite(value):
    a, A, b, B = value
    return -b, -A, -a, -B


def counts(rows):
    # A row here includes all four distributions in one x block.
    # Two integer arrays give the endpoints of its affine variation.
    # A zero-width interval is represented by equal endpoints.
    pairs = {d: defaultdict(list) for d in D}
    exceptional = set()
    for d in D:
        table = [(read(a, d), read(b, d)) for a, b in rows]
        for i, (u, v) in enumerate(table):
            for j, (r, s) in enumerate(table):
                left = tuple(x-y for x, y in zip(u, opposite(r)))
                right = tuple(x-y for x, y in zip(v, opposite(s)))
                if not any(left+right):
                    pairs[d][None].append((i, j))
                elif any(left) and any(right):
                    a, b = next((x, y) for x, y in zip(left, right) if x or y)
                    if a*b < 0 and all(x*b == y*a for x, y in zip(left, right)):
                        t = F(a, a-b)
                        pairs[d][t].append((i, j))
                        exceptional.add(t)

    def at(t):
        adj = {d: defaultdict(set) for d in D}
        for d in D:
            for i, j in pairs[d][None] + ([] if t is None else pairs[d][t]):
                adj[d][i].add(j)
        n = 0
        for a in range(len(rows)):
            for b in adj[1][a]:
                for c in adj[2][a] & adj[3][b]:
                    n += len(adj[3][a] & adj[2][b] & adj[1][c])
        return n

    return at(None), {str(t): at(t) for t in sorted(exceptional)}


def midpoint(v, w):
    return tuple((i+j)//2 for i, j in zip(v, w))


def run():
    for b, expected in [(0, 384), (3, 64), (6, 12)]:
        W = [(v, v) for v in V if base["level"](v) == b and
             (b != 3 or base["exceptional"](v))]
        n, extra = counts(W)
        print("6 beta", b, "blocks", len(W), "laws", n)
        assert not extra and n == expected
    B = families["B", 0, 6]
    n, extra = counts(B)
    print("B", len(B), n, "isolated interpolation parameters", extra)
    assert n == 192 and not extra
    for upper, target in [(False, 960), (True, 192)]:
        A = families[("A", 3, 6) if upper else ("A", 0, 3)]
        Bs = [(midpoint(v,w), w) if upper else (v, midpoint(v,w)) for v,w in B]
        m, exc = counts(A)
        total, both = counts(A + Bs)
        print("A", "upper" if upper else "lower", len(A), m, "isolated", exc)
        print("A or B", total, "isolated", both)
        assert m == target and total == m+n
        assert not exc and not both


def memory():
    # Row alphabets, first given R, then given R and X.
    def sizes(v, w):
        u = [int(a+b>0) for a,b in zip(v,w)]
        i,j,k,l = (sum(u[z:z+4]) for z in (0,4,8,12))
        return max(i+k,j+l),max(i,j,k,l)
    for key, W in sorted(families.items()):
        bins = sorted({sizes(v,w) for v,w in W})
        print(key, "worst local costs", bins)
        for a,b in bins:
            m, possible = counts([(v,w) for v,w in W
                                  if sizes(v,w)[0] <= a and sizes(v,w)[1] <= b])
            assert not possible and m
            print("  budgets", a,b, "number of laws", m)


if __name__ == "__main__":
    run()
    memory()
