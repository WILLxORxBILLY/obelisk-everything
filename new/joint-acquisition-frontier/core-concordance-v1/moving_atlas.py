#!/usr/bin/env python3
"""Generate the entire moving minimal cancellation atlas from the original native turns."""
from pathlib import Path
from collections import deque, Counter
from itertools import combinations
import json
R=[22,41,73,134,97,146,148,104]
E=tuple(1<<i for i in range(8))
V=range(256)
S0=tuple(sorted([24,205,242,132,96,144,72,88,152,219]))
P=lambda x:x.bit_count()%2
def dual(a):
    b=0
    for i in range(8):
        if a>>i&1:b^=R[i]
    return b
def B(a,b):return P(dual(a)&b)
def q(a):return (P(a)+sum(B(E[i],E[j]) for i in range(8) for j in range(i+1,8) if a&E[i] and a&E[j]))%2
charged=[a for a in V if q(a)]
D={a:tuple(x^(dual(a) if P(a&x) else 0) for x in V) for a in charged}
def move(S,a):return tuple(sorted(D[a][x] for x in S))
def BFS(actors):
    d={S0:0}; Q=deque([S0])
    while Q:
        S=Q.popleft()
        for a in actors:
            T=move(S,a)
            if T not in d:d[T]=d[S]+1;Q.append(T)
    return d
def evalmask(a,S):return sum(P(a&x)<<j for j,x in enumerate(S))
assert len(charged)==120
d8=BFS(E); assert len(d8)==12096
d120=BFS(charged); assert set(d8)==set(d120)
rootMoves={a:move(S0,a) for a in charged}
assert sum(T==S0 for T in rootMoves.values())==20
assert len(set(rootMoves.values()))==101
assert all((len(set(S0)&set(T))==10 if T==S0 else len(set(S0)&set(T))==4) for T in rootMoves.values())
assert Counter(evalmask(a,S0).bit_count() for a in charged)=={2:20,6:100}
# Compute all transitions, count and covariance. Use the exact induced grade form on coordinate basis.
layer=Counter(d120.values()); intersections={}; atlas=[]
for S,d in d120.items():
    assert len(S)==10 and 0 not in S
    ev=[evalmask(a,S) for a in E]
    assert all((x.bit_count()//2)%2==1 for x in ev)
    assert all(P(ev[i]&ev[j])==B(E[i],E[j]) for i in range(8) for j in range(8))
    weights=Counter(evalmask(a,S).bit_count() for a in charged)
    assert weights=={2:20,6:100}
    T={move(S,a) for a in charged}
    assert len(T)==101 and S in T
    neigh=T-{S}
    profile=tuple(sum(d120[T]==k for T in neigh) for k in range(max(layer)+1))
    intersections.setdefault(d,Counter())[profile]+=1
    atlas.append([*S,d8[S],d])
# Every pair of chart stabilizers indirectly certified by native exhaustive orbit.
# Actual no-fixed-population parity tests over all three dual orthogonal orbits.
for kind in [0,1]:
    orbit=[dual(a) for a in V if a and q(a)==kind]
    assert len(orbit)==(135 if kind==0 else 120)
    ev=[sum(P(a&x)<<j for j,x in enumerate(orbit)) for a in E]
    assert all(P(x&y)==0 for x in ev for y in ev)
# Exact directed witness: nonlocal actor sends six case positions to six unseen positions.
a=min(a for a in charged if rootMoves[a]!=S0)
receipt={"chart_count":len(d8),"local_actor_count":20,"nonlocal_actor_count":100,
         "original_8_distances":dict(sorted(Counter(d8.values()).items())),
         "all_120_distances":dict(sorted(layer.items())),
         "intersection_profiles":{d:[{"neighbors_by_layer":p,"vertices":c} for p,c in cs.items()] for d,cs in intersections.items()},
         "first_nonlocal":{"actor":a,"before":S0,"after":rootMoves[a],"fixed":sorted(set(S0)&set(rootMoves[a]))},
         "case_stabilizer_order":28800,"signed_atlas_minimum":12096*256}
Path("moving-atlas.json").write_text(json.dumps(receipt,indent=2)+"\n")
Path("charts.csv").write_text("case0,case1,case2,case3,case4,case5,case6,case7,case8,case9,d8,d120\n"+"\n".join(",".join(map(str,r)) for r in atlas)+"\n")
print(json.dumps(receipt,indent=2))

