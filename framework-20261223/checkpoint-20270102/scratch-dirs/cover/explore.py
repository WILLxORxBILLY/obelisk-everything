import itertools
def cover(nv, edges, tree):
    # Z2 homology cover: voltage = indicator of non-tree edge index
    nt=[i for i in range(len(edges)) if i not in tree]; b=len(nt)
    V=[(v,h) for v in range(nv) for h in range(2**b)]
    adj={x:[] for x in V}
    for i,(a,c) in enumerate(edges):
        vol= (1<<nt.index(i)) if i in nt else 0
        for h in range(2**b):
            adj[(a,h)].append((c,h^vol)); adj[(c,h^vol)].append((a,h))
    return V,adj
def girth_and_count(V,adj):
    import collections
    best=99
    for s in V:
        dist={s:0};par={s:None};q=collections.deque([s])
        while q:
            u=q.popleft()
            for w in adj[u]:
                if w not in dist: dist[w]=dist[u]+1;par[w]=u;q.append(w)
                elif par[u]!=w: best=min(best,dist[u]+dist[w]+1)
    return best
def share(V,adj):
    s=set()
    for x in V:
        for y in V:
            if x!=y: s.add(len(set(adj[x])&set(adj[y])))
    return s
# theta: 2 vertices, 3 parallel edges
V,adj=cover(2,[(0,1),(0,1),(0,1)],[0]); print('theta cover',len(V),'girth',girth_and_count(V,adj),'shares',share(V,adj),'deg',{len(a) for a in adj.values()})
# K4
E4=[(0,1),(0,2),(0,3),(1,2),(2,3),(3,1)]
V,adj=cover(4,E4,[0,1,2]); print('K4 cover',len(V),'girth',girth_and_count(V,adj),'shares',share(V,adj))
# count shortest cycles through a vertex in K4 cover
def cycles_through(V,adj,s,k):
    res=set()
    def dfs(path):
        u=path[-1]
        if len(path)==k+1:
            if u==s: res.add(frozenset(zip(path,path[1:])) and tuple(sorted(map(lambda e: tuple(sorted(e)), zip(path,path[1:])))))
            return
        for w in adj[u]:
            if w==s and len(path)==k: dfs(path+[w])
            elif w not in path: dfs(path+[w])
    dfs([s]); return len(res)
for k in range(3,9): print(k, cycles_through(V,adj,(0,0),k))

import networkx as nx
from networkx.algorithms.isomorphism import GraphMatcher
def G(V,adj):
    g=nx.Graph(); 
    for x in V:
        for y in adj[x]: g.add_edge(x,y)
    return g
V,adj=cover(4,E4,[0,1,2]); g=G(V,adj)
print('K4 cover: bipartite',nx.is_bipartite(g),'diameter',nx.diameter(g),'connected',nx.is_connected(g))
n=sum(1 for _ in GraphMatcher(g,g).isomorphisms_iter()); print('automorphisms',n)
V2,adj2=cover(2,[(0,1),(0,1),(0,1)],[0]); print('theta cover iso cube', nx.is_isomorphic(G(V2,adj2), nx.hypercube_graph(3)))
