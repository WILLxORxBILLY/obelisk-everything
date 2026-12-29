"""Test internal histories, external positive factorizations and local completion."""
from collections import Counter
from itertools import combinations
import json
assert __debug__

def subspaces(V):
    todo=[frozenset([0])]
    seen=set(todo)
    for S in todo:
        yield S
        for u in V-S:
            T=S|{x^u for x in S}
            if T not in seen:
                todo.append(T)
                seen.add(T)

def check(n):
    V=frozenset(range(1<<n))
    def dot(x,y):
        return sum(((x>>i)&1)*((y>>(i^1))&1) for i in range(n))%2
    B=[[dot(x,y) for y in V] for x in V]
    def rad(S):
        return {x for x in S if all(not B[x][y] for y in S)}
    def local(S):
        return all(x==0 or any(B[x][y] for y in S) for x in S)
    def turn(x,y):return x^y if B[x][y] else x
    tally=Counter()
    for S in subspaces(V):
        tally['spans']+=1
        R=rad(S)
        r=len(R).bit_length()-1
        assert {x^y for x,y in combinations(S,2) if B[x][y]}==S-R
        assert local(S)==(r==0)
        for y in V-S:
            T=S|{x^y for x in S}
            if r==0:
                assert not local(T)
                tally['one_addition_from_complete']+=1
        for z in R-{0}:
            parents={x for x in V if B[x][x^z]}
            assert len(parents)==2**(n-1) and not parents&S
            for x in parents:
                assert x^z in parents and all(B[x][u]==B[x^z][u] for u in S)
            tally['ordered_exterior_factorizations']+=len(parents)
        for x in S-{0}:
            first={x^a for a in S if B[x][a]}
            second={y^b for y in first for b in S if B[y][b]}
            twins={u for u in S if all(B[x][w]==B[u][w] for w in S)}
            assert not twins&first
            assert (second&twins)==(twins if first else set())
            for z in R:
                for a in S:
                    assert turn(turn(x,a),a^z)==(x^z if B[x][a] else x)
                    tally['turn_pair_tests']+=1
            tally['two_step_distinct_twins']+=len((second&twins)-{x})
            # BFS by positive independent additions. Every next target
            # is the preceding product. Test completeness directly.
            if r:
                todo=[(S,x,0)]
                seen={(S,x)}
                for U,u,k in todo:
                    if local(U):
                        assert k==r
                        tally['shortest_restorations']+=1
                        break
                    for a in V-U:
                        if B[u][a]:
                            W=U|{w^a for w in U}
                            node=(W,u^a)
                            if node not in seen:
                                seen.add(node)
                                todo.append((*node,k+1))
                else:
                    raise AssertionError((S,x))
    return dict(dimension=n,**tally)

print(json.dumps(dict(status='PASS',scope='All subspaces of the standard binary symplectic planes and four-dimensional space. All internal targets except zero.',runs=[check(2),check(4)]),indent=2))
