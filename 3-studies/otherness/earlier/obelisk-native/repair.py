"""A 3-CNF to actual Obelisk records, a supplied witness, and an exact repair.
Python 3.9+. No external solver. Formula input uses signed integers starting at 1.
"""
import json
import sys
from itertools import permutations, product
from fractions import Fraction as Q
from records import matches, pair_to_point
from switch import Graph

a, b = Q(1, 2), Q(3, 4)
C, A, B, I = (a, b), (a, a), (b, b), (b, a)
CELLS = (C, A, B)
THREE = tuple(permutations(CELLS))


def compile_records(formula):
    """Build a supplied realization in one pass, using s=false and every x=false."""
    g, points = Graph(), []
    def node(p, *adj):
        j = g.vertex(*adj)
        points.append(p)
        return j

    r = node(C)
    t = node(A, r)
    spare = node(B, r, t)
    def pair():
        x = node(C, spare)
        return x, node(A, spare, x)

    def nae(x, y, z):
        colors = next(w for w in THREE if all(w[i] != points[j]
                       for i,j in enumerate((x,y,z))))
        i = node(colors[0], x)
        j = node(colors[1], y, i)
        node(colors[2], z, i, j)

    s, ns = pair()
    pairs = {}
    for clause in formula:
        if len(clause) != 3 or any(type(i) is not int or not i for i in clause):
            raise ValueError('Each clause must contain three nonzero signed integers')
        for i in clause:
            if abs(i) not in pairs:
                pairs[abs(i)] = pair()
        x, y, z = (pairs[abs(i)][i < 0] for i in clause)
        u, nu = pair()
        v, nv = pair()
        # With s, u, v false, each of these triples contains both truth values.
        nae(ns, x, u)
        nae(nu, y, v)
        nae(nv, z, r)
    l = node(A, r, s)
    h = node(B, r, s)
    n, m = g.check()
    assert (n, m) == (7 + 2*len(pairs) + 13*len(formula),
                      10 + 3*len(pairs) + 24*len(formula))
    rows = []
    for x, adj in enumerate(g.adj):
        for y in sorted(adj):
            if y > x:
                rows.append((x, y, len(points)))
                points.append(next(p for p in CELLS if p not in (points[x],points[y])))
    rows.append((r, s, len(points)))
    points.append(I)
    return rows, points, (r, t, spare, s, l, h), pairs


def residual(rows, fixed):
    """Delete a name from each row according to one exact cover."""
    graph = {}
    for row in rows:
        x, y = (j for j in row if j not in fixed)
        graph.setdefault(x, set()).add(y)
        graph.setdefault(y, set()).add(x)
    return graph


def unilateral(rows, fixed):
    """Return a disjoint second cover, or None, via the residual graph."""
    graph = residual(rows, fixed)
    bit = {}
    for root in graph:
        if root in bit:
            continue
        bit[root] = 0
        stack = [root]
        while stack:
            x = stack.pop()
            for y in graph[x]:
                if y not in bit:
                    bit[y] = 1-bit[x]
                    stack.append(y)
                elif bit[y] == bit[x]:
                    return None
    return {x for x in graph if bit[x]}


def simultaneous(rows, n):
    """Accept only triples. Propagate the three cell choices and branch as needed.
    The first row can be normalized because every successful row contains all three.
    """
    neighbors = [set() for _ in range(n)]
    for row in rows:
        for i in row:
            neighbors[i].update(j for j in row if i != j)
    def search(dom, todo):
        while todo:
            i, p = todo.pop()
            if p not in dom[i]:
                return None
            dom[i] = (p,)
            for j in neighbors[i]:
                if p in dom[j]:
                    dom[j] = tuple(q for q in dom[j] if q != p)
                    if not dom[j]:
                        return None
                    if len(dom[j]) == 1:
                        todo.append((j,dom[j][0]))
        i = next((k for k,d in enumerate(dom) if len(d)>1), None)
        if i is None:
            return [d[0] for d in dom]
        for p in dom[i]:
            found = search(dom.copy(), [(i,p)])
            if found is not None:
                return found
        return None
    return search([CELLS]*n, list(zip(rows[0],CELLS)))


def run(formula):
    rows, pts, (r,t,o,s,l,h), variables = compile_records(formula)
    assert pts.count(I) == 1 and pts[-1] == I
    assert all(matches(a,b,[pts[i] for i in row],False) for row in rows)
    for fixed, q in (({i for i,p in enumerate(pts) if p[0]==b}, l),
                     ({i for i,p in enumerate(pts) if p[1]==a}, h)):
        graph = residual(rows, fixed)
        assert s in graph[r] and q in graph[r] and q in graph[s]
        assert unilateral(rows, fixed) is None
    result = simultaneous(rows,len(pts))
    values = None
    if result is not None:
        assert all(matches(a,b,[result[i] for i in row]) for row in rows)
        assert result[l] == result[h] == result[-1]
        values = {j: result[i] == result[t] for j,(i,k) in variables.items()}
        assert all(any(values[abs(j)] == (j>0) for j in clause) for clause in formula)
    return rows, pts, result, values


def check():
    choices = list(product((1,-1,2,-2), repeat=3))
    total = good = 0
    for m in range(3):
        for f in product(choices, repeat=m):
            sat = any(all(any(x[abs(i)-1] == (i>0) for i in row) for row in f)
                      for x in product((True,False), repeat=2))
            rows, pts, result, values = run(f)
            assert (result is not None) == sat
            total += 1
            good += int(sat)
    print('Two variables, 0 to 2 ordered clauses, repetitions included')
    print(total,'supplied witnesses, each with one interior')
    print(2*total,'failed unilateral repairs with explicit triangle witnesses')
    print(good,'joint repairs and',total-good,'instances requiring one interior')
    for f in ([[1,1,1],[1,1,1]],[[1,1,1],[-1,-1,-1]]):
        rows, pts, result, values = run(f)
        print(f, '| names',len(pts),'| records',len(rows),'| D',int(result is None),
              '| decoded',values)
    print('All direct setpoint checks passed.')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled')
    if sys.argv[1:] == ['--check']:
        check()
    else:
        rows, pts, result, values = run(json.load(sys.stdin))
        print(json.dumps(dict(records=[[str(a),str(b),*map(str,row)] for row in rows],
             supplied=list(map(pair_to_point,pts)), interior=len(pts)-1,
             minimum=int(result is None), repaired=list(map(pair_to_point,result)) if result else None,
             assignment=values),indent=2))
