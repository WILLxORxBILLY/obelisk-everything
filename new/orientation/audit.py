"""Independent finite checks of ordered products, movement, signs and stopping."""
from itertools import permutations, product
from collections import Counter, defaultdict
import json


def check(test, label):
    if not test:
        raise AssertionError(label)


def census(n):
    V = tuple(range(2**n))
    basis = tuple(1 << i for i in range(n))
    a, b, p = 1, 2, 3
    B = [[sum((x >> i & 1) * (y >> (i^1) & 1) for i in range(n)) % 2 for y in V] for x in V]
    T = [[x ^ u * B[u][x] for x in V] for u in V]
    def rot(u,v): return tuple(T[u][T[v][x]] for x in V)
    P = rot(a,b)
    factors = defaultdict(set)
    for u,v in product(V,repeat=2):
        factors[rot(u,v)].add((u,v))
    for u,v in product(V,repeat=2):
        if B[u][v]:
            check(factors[rot(u,v)] == {(u,v),(u^v,u),(v,u^v)}, (n,u,v))
            check(rot(u,v)[u^v] == u and rot(u,v)[u] == v, 'recover')
    # Recover any isometry from comparison against the images of the basis.
    # Use those readings as a lookup. Check the entire output table.
    counts = Counter()
    edge = set()
    for im in permutations(V[1:],n):
        if any(B[x][y] != B[u][v] for x,u in zip(basis,im) for y,v in zip(basis,im)):
            continue
        by_answer = {tuple(B[u][y] for u in im):y for y in V}
        check(len(by_answer) == len(V), 'images separate')
        U = tuple(by_answer[tuple(B[x][y] for x in basis)] for y in V)
        check(all(B[U[x]][U[y]] == B[x][y] for x,y in product(V,repeat=2)), 'geometry')
        counts['geometry'] += 1
        positive = all(x == U[x] or B[x][U[x]] for x in V)
        transport = rot(U[a],U[b]) == P
        check(transport == all(P[U[x]] == U[P[x]] for x in V), 'commutes')
        counts['transport'] += transport
        if U[b] == p:
            counts['edge'] += 1
            counts['transport_edge'] += transport
        if not positive:
            continue
        counts['positive'] += 1
        if U[b] == p:
            edge.add(U)
            if transport:
                check(U == P,'directed')
                counts['positive_transport_edge'] += 1
        if transport and (U[a],U[b]) != (a,b):
            check(U in (P,rot(b,a)), 'two directions')
            counts['positive_transport_moves_pair'] += 1
        if all(x == U[x] or any(B[u][x] and U[x] == T[u][x] and rot(u,x) == P for u in V) for x in V):
            check(U == V or (n == 2 and U == P),'uniform contacts')
            counts['contact'] += 1
    expected = {tuple(T[a])} | {rot(a,b^z) for z in V if B[a][z] == B[b][z] == 0}
    check(edge == expected, 'extension family')
    counts['positive_edge'] = len(edge)
    check(counts['geometry'] == {2:6,4:720}[n], 'map count')
    check(counts['contact'] == (2 if n == 2 else 1), 'sharp')
    check(counts['positive_transport_moves_pair'] == 2 and counts['positive_transport_edge'] == 1,'oriented')
    # All bilinear signs with the required reversal. Each free bit
    # chooses a diagonal or strict upper triangular entry.
    rows = 0
    for values in product((0,1), repeat=n*(n+1)//2):
        mat = [[0]*n for i in range(n)]
        it = iter(values)
        for i in range(n):
            for j in range(i,n):
                mat[i][j] = next(it)
                mat[j][i] = mat[i][j]^B[basis[i]][basis[j]]
        def s(x,y):
            return sum(mat[i][j] for i in range(n) if x & basis[i]
                       for j in range(n) if y & basis[j]) % 2
        rows += all(s(x,y) == s(x^y,x) for x in V for y in V if B[x][y])
    check(rows == (2 if n == 2 else 0), 'bilinear')
    return dict(maps=counts,positive_operators=len({rot(u,v) for u,v in product(V,repeat=2) if B[u][v]}),
                bilinear_signs=2**(n*(n+1)//2),invariant_bilinear_signs=rows)


def choices():
    ends = Counter()
    for table in product(('F','R','stop'),repeat=3):
        seen=set()
        w=''
        i=0
        while i not in seen and table[i] != 'stop':
            seen.add(i)
            w += table[i]
            i = (i + (1 if table[i] == 'F' else -1))%3
        ends['cycle' if i in seen else w or 'empty'] += 1
    check(set(ends) == {'cycle','empty','F','R','FF','RR'}, 'stop')
    return ends


def histories():
    # Here a name is an irreducible syntax tree. The tuple label is cached separately.
    result=[]
    for n in range(11):
        seen=set()
        same=0
        for bits in product([0,1],repeat=n):
            u,v = 'a','b'
            x,y = 1,2
            names={(u,v)}
            for bit in bits:
                p=(u,v)
                u,v = (v,p) if bit else (p,u)
                x,y = (y,x^y) if bit else (x^y,x)
                check((x,y) in {(1,2),(3,1),(2,3)}, 'phase')
                names.add((u,v))
            check(len(names)==n+1,'fresh')
            seen.add(frozenset(names))
            same += (x,y)==(1,2)
        check(len(seen) == 2**n and 3*same == 2**n + 2*(-1)**n, 'records')
        result.append(dict(depth=n,distinct=len(seen),returned=same))
    return result


if __name__=='__main__':
    print(json.dumps(dict(rank2=census(2),rank4=census(4),policies=choices(),histories=histories()),indent=2))
