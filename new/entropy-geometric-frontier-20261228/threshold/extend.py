"""Optional extension to 25 responses. Run next to sparse.py."""
import runpy
from pathlib import Path
from collections import Counter
from itertools import combinations, product

if not __debug__:
    raise RuntimeError('Enable assertions')
base = runpy.run_path(str(Path(__file__).resolve().parent/'sparse.py'))
N, V, first, lines, other, retained, rank, edge, lifts, balanced, dot = (
    base[k] for k in ('N', 'V', 'first', 'lines', 'other', 'retained', 'rank',
                      'edge', 'lifts', 'balanced', 'dot'))


def doubles(L):
    # Complete one deficient point at a time. No choice on a completed point
    # can be altered later. Selecting a whole batch avoids any order ambiguity.
    degree = Counter(i for k in L for i in lines[k])
    if max(degree.values()) > 2:
        return
    if len(L) == 10:
        yield tuple(L)
        return
    options = [k for k in lines if k not in L and all(degree[i] < 2 for i in lines[k])]
    i = min((j for j in N if degree[j] < 2), key=lambda j: sum(j in lines[k] for k in options))
    for patch in combinations([k for k in options if i in lines[k]], 2-degree[i]):
        yield from doubles(L+list(patch))


def types(L):
    A = [[int(i in lines[k]) for k in L] for i in N]
    r = rank(A)
    if rank([row+[1] for row in A]) > r:
        return 'inconsistent'
    S = [frozenset(T) for T in combinations(L, 5) if len(set().union(*(lines[k] for k in T))) == 15]
    if S:
        assert len(S) == 2 and r == 9
        if S[0] & S[1]:
            return 'forced zero'
        assert len(lifts[S[0]] & lifts[S[1]]) == 1
        return 'one common vertex'
    assert r == 10 and all(sum(row) == 2 for row in A)
    # Test a signed lift, -1 at zero, +1 per selected line, and signs
    # +1,-1,-1 on one triangle. Check all low equations at once.
    # The +1 edge may be identified from the failed equations.
    for i, j in combinations(V, 2):
        for k in V:
            if k in (i,j):
                continue
            lift = dict.fromkeys(L,1)
            lift[0,0] = -1
            lift[edge[i,j]] = 1
            lift[edge[tuple(sorted([i,k]))]] = -1
            lift[edge[tuple(sorted([j,k]))]] = -1
            if all(sum(w*(-1)**(dot(a, s) ^ dot(b, t)) for (s,t),w in lift.items()) == 8*int(a == b == 0)
                   for a,b in product(V,repeat=2) if not dot(a,b)):
                balanced(lift)
                # A 26-response extreme law on the same lifted support.
                example = {a:2*w for a,w in lift.items()}
                c = [-1 if h in (i,j) else 3 if h == k else 1 for h in V]
                example[0,0] += sum(c)
                for (a,b),u in edge.items():
                    example[u] = example.get(u,0)+c[a]+c[b]
                example = {u:p for u,p in example.items() if p}
                assert len(example)==26 and min(example.values())>0
                A = [[(-1)**(dot(a,s)^dot(b,t)) for s,t in example]
                     for a,b in product(V,repeat=2) if not dot(a,b)]
                assert [sum(x*y for x,y in zip(row,example.values())) for row in A] == [64]+[0]*35
                assert rank(A)==26
                return 'signed triangle'
    raise AssertionError('no lift')


if __name__ == '__main__':
    one = Counter(types((first,)+rest) for rest in combinations(other, 9) if retained((first,)+rest))
    print('At least one singly covered point', sorted(one.items()))
    two = Counter(types(L) for L in doubles([first]))
    print('All points doubly covered',sorted(two.items()))
    assert one == {'inconsistent': 16, 'forced zero': 96}
    assert two == {'one common vertex': 240, 'signed triangle': 48}
    print('Sharpness, 26 positive entries, all tests and full support column rank checked')
