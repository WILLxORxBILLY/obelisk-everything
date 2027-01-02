# 3x3 grid (4 squares): flip classes of acyclic orientations, classes kept by all 8 symmetries, and the checkerboard order.
import itertools
n=3; idx=lambda r,c:r*n+c; N=n*n
edges=[(idx(r,c),idx(r,c+1)) for r in range(n) for c in range(n-1)]+[(idx(r,c),idx(r+1,c)) for r in range(n-1) for c in range(n)]
def acyclic(arcs):
    indeg=[0]*N; adj=[[] for _ in range(N)]
    for a,b in arcs: adj[a].append(b); indeg[b]+=1
    q=[v for v in range(N) if indeg[v]==0]; s=0
    while q:
        v=q.pop(); s+=1
        for w in adj[v]:
            indeg[w]-=1
            if indeg[w]==0: q.append(w)
    return s==N
S=[]
for bits in range(1<<len(edges)):
    arcs=frozenset((a,b) if (bits>>i)&1 else (b,a) for i,(a,b) in enumerate(edges))
    if acyclic(arcs): S.append(arcs)
parent={o:o for o in S}
def f(o):
    while parent[o]!=o: parent[o]=parent[parent[o]]; o=parent[o]
    return o
for o in S:
    for v in range(N):
        if not any(b==v for a,b in o):
            parent[f(frozenset((b,a) if v in (a,b) else (a,b) for a,b in o))]=f(o)
cls={f(o) for o in S}
syms=[]
for t in range(8):
    def m(v,t=t):
        r,c=divmod(v,n)
        for _ in range(t%4): r,c=c,n-1-r
        if t>=4: c=n-1-c
        return idx(r,c)
    syms.append(m)
kept=[c for c in cls if all(f(frozenset((s(a),s(b)) for a,b in c))==c for s in syms)]
bip=frozenset((a,b) if sum(divmod(a,n))%2==0 else (b,a) for a,b in edges)
print('3x3 grid: acyclic orientations',len(S),'; flip classes',len(cls),'; classes kept by all 8 symmetries',len(kept),'; checkerboard order in it:',f(bip) in kept)
# OUTPUT (as printed):
# 3x3 grid: acyclic orientations 2398 ; flip classes 79 ; classes kept by all 8 symmetries 1 ; checkerboard order in it: True
