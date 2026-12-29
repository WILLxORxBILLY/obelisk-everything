"""Unlimited differences inside runs of the two duplicate names."""
from six import graph_table, pairs, Path, edges
from itertools import permutations
from collections import deque
E = [tuple(i-1 for i in sorted(e)) for e in edges]

def closure(T):
    cut = [sum(1<<i for i,(a,b) in enumerate(T) if ((d>>a)^(d>>b))&1) for d in range(256)]
    ee = (0,2)
    todo=deque()
    reached=set()
    # Positions code the token labels. State starts immediately after
    # the first E/F block with differing F parity.
    for p in permutations(range(8)):
        todo.append((p,(1<<p[0])^(1<<p[2])))
    while todo:
        p,d=todo.popleft()
        if d==0 or (p,d) in reached:continue
        if not cut[d]:print('bad',p,d,flush=True);return
        reached.add((p,d))
        for i,j in E:
            c=(1<<p[i])^(1<<p[j])
            if (i,j)!=ee and cut[c]&cut[d]:continue
            v=list(p)
            v[i],v[j]=v[j],v[i]
            todo.append((tuple(v),d))
            if (i,j)==ee:todo.append((p,d^c))
    print('reachable states',len(reached),'possible nonzero flip sets',sorted(set(d.bit_count() for p,d in reached)),flush=True)
for i,T,t in graph_table():
    if t[0]=='none':
        print(i,flush=True)
        closure(T)
