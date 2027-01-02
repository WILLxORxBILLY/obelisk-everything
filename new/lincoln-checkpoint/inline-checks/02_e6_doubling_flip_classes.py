# Flip classes of acyclic orientations (Coxeter-element classes): E6, rings, E6 with one node doubled (twin silent to it).
import itertools
base=[(0,2),(2,3),(3,4),(4,5),(1,3)]
def classes(n,edges):
    orients=[]
    for bits in range(1<<len(edges)):
        arcs=[(a,b) if (bits>>i)&1 else (b,a) for i,(a,b) in enumerate(edges)]
        indeg=[0]*n; adj=[[] for _ in range(n)]
        for a,b in arcs: adj[a].append(b); indeg[b]+=1
        q=[v for v in range(n) if indeg[v]==0]; seen=0
        while q:
            v=q.pop(); seen+=1
            for w in adj[v]:
                indeg[w]-=1
                if indeg[w]==0: q.append(w)
        if seen==n: orients.append(frozenset(arcs))
    S=set(orients); parent={o:o for o in S}
    def f(o):
        while parent[o]!=o: parent[o]=parent[parent[o]]; o=parent[o]
        return o
    for o in S:
        for v in range(n):
            if all(a!=v for a,b in o if b==v) and not any(b==v for a,b in o):
                o2=frozenset((b,a) if v in (a,b) else (a,b) for a,b in o)
                parent[f(o2)]=f(o)
    return len(orients),len({f(o) for o in S})
print('E6 tree:',classes(6,base))
for n in (4,5,6): print('ring',n,classes(n,[(i,(i+1)%n) for i in range(n)]))
for v in range(6):
    nb=[b if a==v else a for a,b in base if v in (a,b)]
    edges=base+[(6,w) for w in nb]
    print('E6, node',v,'(degree',len(nb),') doubled:',classes(7,edges))
# OUTPUT (as printed):
# E6 tree: (32, 1)
# ring 4 (14, 3)
# ring 5 (30, 4)
# ring 6 (62, 5)
# E6, node 0 (degree 1 ) doubled: (64, 1)
# E6, node 1 (degree 1 ) doubled: (64, 1)
# E6, node 2 (degree 2 ) doubled: (112, 3)
# E6, node 3 (degree 3 ) doubled: (184, 7)
# E6, node 4 (degree 2 ) doubled: (112, 3)
# E6, node 5 (degree 1 ) doubled: (64, 1)
