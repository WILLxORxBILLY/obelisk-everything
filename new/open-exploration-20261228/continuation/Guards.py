"""Independent finite checks, allowing and forbidding state-dependent choices."""
from itertools import product
from Check import basic, live


def safe(t):
    L = live(t)
    return [a for a in range(len(t)) if all(t[x][a] in L for x in L)]


def status(edges):
    K = set(range(len(edges)))
    while True:
        new = {x for x in K if K.intersection(edges[x])}
        if new == K:
            return K
        K = new


def check_restrictions(t):
    L = live(t)
    S = range(len(t))
    allowed = {a for a in safe(t)}
    assert all(t[a][b] in allowed for a,b in product(allowed, repeat=2))
    for mask in range(1 << len(t)):
        menu = {a for a in S if (mask >> a) & 1}
        edges = [{t[x][a] for a in menu} - {x} for x in S]
        # Independently propagate possible finite maximal ends backwards.
        finite = {x for x in S if not edges[x]}
        while True:
            more = {x for x in S if finite.intersection(edges[x])} - finite
            if not more:
                break
            finite.update(more)
        assert L.isdisjoint(finite) == (menu <= allowed and all(edges[x] for x in L))
    return allowed


def positive():
    # Four group states numbered 0..3, then c, then absorbing zero.
    C, Z = 4, 5
    def mul(x, y):
        if Z in (x,y) or x == y == C:
            return Z
        return C if C in (x,y) else x ^ y
    S = range(6)
    t = [[mul(x,y) for y in S] for x in S]
    assert all(mul(mul(x,y),z)==mul(x,mul(y,z)) for x,y,z in product(S,repeat=3))
    v = (0,1,1,1,1,0)
    r,L = basic(t,0,v)
    edges = [{y for y in t[x] if y != x and v[y]} for x in S]
    assert status(edges) == set(range(4))
    assert r[C] == L == (1,1,1,1,0,0)
    assert 1 in edges[0] and 2 in edges[1] and 1 in edges[2]
    assert C in edges[1] and not edges[C]
    assert check_restrictions(t) == set(range(4))
    print('6 states, positive changes only, both maximal outcomes after the first positive step')


def matrix():
    # Two-by-two matrix units with two signs, identity, zero.
    U = list(product((0,1),repeat=3))
    E,Z = 8,9
    def mul(x, y):
        if Z in (x,y): return Z
        if x == E: return y
        if y == E: return x
        i,j,p = U[x]
        k,l,q = U[y]
        return U.index((i,l,p^q)) if j == k else Z
    S = range(10)
    t = [[mul(x,y) for y in S] for x in S]
    assert all(mul(mul(x,y),z)==mul(x,mul(y,z)) for x,y,z in product(S,repeat=3))
    v = [p*(i==j) for i,j,p in U]+[0,0]
    _,L = basic(t,E,v)
    assert L == (1,)*9+(0,)
    assert check_restrictions(t) == {E}
    print('10 states, all 1024 menus, only the identity is uniformly safe')


if __name__ == '__main__':
    positive()
    matrix()
