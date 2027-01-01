"""One graph per isomorphism type, via canonical augmentation."""
from itertools import combinations
import networkx as nx,pynauty as pn
from scan import graph,rank
def connected(n):
    if n<8:
        for a in nx.graph_atlas_g():
            if len(a)==n and nx.is_connected(a):yield a
        return
    seen=set()
    for a in connected(n-1):
        d={i:list(a[i]) for i in a}
        for mask in range(1,1<<(n-1)):
            q={i:v+([n-1] if mask>>i&1 else []) for i,v in d.items()}
            q[n-1]=[i for i in range(n-1) if mask>>i&1]
            k=pn.certificate(pn.Graph(n,adjacency_dict=q))
            if k in seen:continue
            seen.add(k)
            z=a.copy()
            z.add_edges_from((n-1,i) for i in q[n-1])
            yield z
    if n==8:assert len(seen)==11117
def cases(n):
    for a in connected(n):
        if nx.is_bipartite(a):continue
        G=graph(n,a.edges)
        if 2*n-rank(G)>8:continue
        C=sorted((list(c) for c in nx.chordless_cycles(a) if len(c)%2),key=len)
        yield G,C
