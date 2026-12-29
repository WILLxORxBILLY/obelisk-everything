"""Self-consistent reversible turns, including changes created by the turn."""
from itertools import product
from Check import basic, tables, live


def extend(t,e,v,b):
    n = len(t)
    S = range(2*n)
    R = [[t[i%n][j%n]+n*((i//n)^(j//n)) for j in S] for i in S]
    V = list(v)+[v[x]^b[x] for x in range(n)]
    Q = tables(R,V)
    rows = list(dict.fromkeys(Q))
    reps = [Q.index(r) for r in rows]
    to = [rows.index(q) for q in Q]
    T = [[to[R[x][y]] for y in reps] for x in reps]
    W = [V[x] for x in reps]
    r,L = basic(T,e,W)
    u = to[n+e]
    old = live(t)
    for x,y in product(S,repeat=2):
        assert to[R[x][y]] == T[to[x]][to[y]]
    for i in S:
        x = to[i]
        assert L[x] == ((i%n in old) or b[i%n])
        y = T[x][u]
        assert T[y][u] == x and W[y]^W[x] == b[i%n]
        assert r[y] == tuple(a ^ (b[i%n] & b[z%n]) for a,z in zip(r[x],reps))
    return len(rows)


def check(t,e,v,z):
    _,L = basic(t,e,v)
    n = len(t)
    S = range(n)
    assert all(t[t[x][y]][w]==t[x][t[y][w]] for x,y,w in product(S,repeat=3))
    closure = live(t)
    changed = True
    while changed:
        revised = set(closure)
        for x,y in product(S,repeat=2):
            if x in closure and y in closure:
                revised.add(t[x][y])
            if t[x][y] in closure:
                revised.update((x,y))
        changed = revised != closure
        closure = revised
    solutions = {}
    for b in product((0,1),repeat=n):
        if b[z] or not b[e]: continue
        if any(b[t[x][y]] != b[x]*b[y] for x,y in product(S,repeat=2)): continue
        size = extend(t,e,v,b)
        if all(not L[x] or b[x] for x in S):
            solutions[tuple(i for i in S if b[i])] = size
    assert (z in closure) == (not solutions)
    if solutions:
        assert tuple(sorted(closure)) in solutions
    return solutions


if __name__ == '__main__':
    four = ((0,1,2,3),(1,0,2,3),(2,2,3,3),(3,3,3,3))
    assert check(four,0,(0,1,1,0),3) == {(0,1):4}
    five = ((0,1,2,3,4),(1,0,2,3,4),(2,2,2,3,4),(3,3,3,4,4),(4,4,4,4,4))
    answers = check(five,0,(0,1,0,1,0),4)
    assert answers == {(0,1):5,(0,1,2):8}
    print('feedback, live supports and extended sizes for five states',answers)
    pairs = list(product(range(4),repeat=2))
    table = [[pairs.index((four[a][c],four[b][d])) for c,d in pairs] for a,b in pairs]
    v = (0,1,1,0)
    assert check(table,0,[v[x]^v[y] for x,y in pairs],15) == {}
    print('one four-state component admits a unique bit, two components admit none')
