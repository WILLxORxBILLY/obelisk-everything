#!/usr/bin/env python3
"""State generation adapted from 1f8680948 core-concordance-v1/state_geometry.py."""
import json
from collections import Counter, deque
from itertools import permutations, combinations, product
from pathlib import Path
from fractions import Fraction
R=Path(__file__).resolve().parent
rec=json.loads((R/'receipt.json').read_text())
S=rec['case_witness']; E=[1<<i for i in range(8)]; V=range(256)
p=lambda x:x.bit_count()%2
M=[sum(p(v&x)<<i for i,x in enumerate(S)) for v in V]
B=lambda a,b:p(M[a]&M[b])
q=lambda a:M[a].bit_count()//2%2
charged=[a for a in V if q(a)]
def coc(u,v): return sum((v&((1<<i)-1)).bit_count() for i in range(10) if u>>i&1)%2
C=[[coc(M[a],M[b]) for b in V] for a in V]
def span(xs):
    z={0}
    for x in xs: z|={a^x for a in z}
    return frozenset(z)
def prod_word(u,v): return (u[0]^v[0], u[1]^v[1]^C[u[0]][v[0]])
def charstate(xs,signs=0):
    d={0:0}
    for i,x in enumerate(xs):
        assert not q(x) and all(not B(x,y) for y in d)
        d.update(dict(prod_word((y,s),(x,signs>>i&1)) for y,s in d.items()))
    return tuple(sorted(d.items()))
def T(a,x): return x^(a if B(a,x) else 0)
def move(a,P):
    sign=int(a<0); a=abs(a)
    return tuple(sorted((T(a,x), s^((C[a][x]^sign) if B(a,x) else 0)) for x,s in P))
D=rec['dual_case_masks'][1:3]
blocks=[[v for v in V if q(v)==0 and M[v].bit_count()==4 and not M[v]&~m] for m in D]
assert list(map(len,blocks))==[5,5]
assert all(sum(1 for y in block if B(x,y))==4 for block in blocks for x in block)
assert all(not B(x,y) for x in blocks[0] for y in blocks[1])
matchings=set()
for P in permutations(blocks[1]):
    diag=[a^b for a,b in zip(blocks[0],P)]
    assert span(diag)==span(diag[:4]) and len(span(diag))==16
    assert all(q(x)==0 for x in span(diag))
    matchings.add(span(diag))
assert len(matchings)==120
seed=charstate([a^b for a,b in zip(*blocks)][:4])
# Actual signed conjugation by (1+J_a)/sqrt(2), generated only by original eight native actors.
# Exact BFS on sparse coefficients 16*P; no supplied state list.
def bfs(start,actors):
    d={start:0}; queue=deque([start]); hist=Counter({0:1})
    while queue:
        z=queue.popleft()
        for a in actors:
            y=move(a,z)
            if y not in d:
                d[y]=d[z]+1; hist[d[y]]+=1; queue.append(y)
    return d,hist
states,h8=bfs(seed,E)
assert len(states)==4320
polarizations=Counter(frozenset(x for x,s in P) for P in states)
assert len(polarizations)==270 and set(polarizations.values())=={16}
# Re-derive the two blocks from the length-ten evaluation rows.
assert D==[m for m in range(1024) if m.bit_count()==5 and all(not p(m&M[e]) for e in E)]
G=sorted(sum(blocks,[]))
paths={x:[x]for x in G}
todo=deque(G)
while todo:
    x=todo.popleft()
    for a in E:
        y=T(a,x)
        if y not in paths:
            paths[y]=paths[x]+[a]
            todo.append(y)
assert len(paths)==135
tests=sorted({tuple(sorted(x for x in L if p(i&x))) for L in polarizations for i in range(1,256)}-{()})
assert len(tests)==4050 and all(len(t)==8 for t in tests)
H={x for x,w in paths.items() if len(w)<=3}
A=sorted(set(paths)-H)
assert len(H)==85
