# With one E6 node doubled: flip classes, the classes kept by swapping the twins, and where "twins side by side" orders land.
import itertools
base=[(0,2),(2,3),(3,4),(4,5),(1,3)]
def run(v):
    nb=[b if a==v else a for a,b in base if v in (a,b)]
    n=7; edges=base+[(6,w) for w in nb]
    orients={}
    for perm in itertools.permutations(range(n)):
        pos={x:i for i,x in enumerate(perm)}
        o=frozenset((a,b) if pos[a]<pos[b] else (b,a) for a,b in edges)
        orients.setdefault(o,[]).append(abs(pos[v]-pos[6])==1)
    S=list(orients); parent={o:o for o in S}
    def f(o):
        while parent[o]!=o: parent[o]=parent[parent[o]]; o=parent[o]
        return o
    for o in S:
        for x in range(n):
            if not any(b==x for a,b in o):
                o2=frozenset((b,a) if x in (a,b) else (a,b) for a,b in o)
                parent[f(o2)]=f(o)
    swap=lambda o: frozenset(((6 if a==v else v if a==6 else a),(6 if b==v else v if b==6 else b)) for a,b in o)
    cls={f(o) for o in S}
    fixed={c for c in cls if f(swap(c))==c}
    side={f(o) for o in S if any(orients[o])}
    return len(nb),len(cls),len(fixed),len(side),side<=fixed
for v in range(6): print('node',v,'degree %d: classes %d, kept by twin swap %d, classes reached with twins side by side %d, all kept: %s'%run(v))
# OUTPUT (as printed):
# node 0 degree 1: classes 1, kept by twin swap 1, classes reached with twins side by side 1, all kept: True
# node 1 degree 1: classes 1, kept by twin swap 1, classes reached with twins side by side 1, all kept: True
# node 2 degree 2: classes 3, kept by twin swap 1, classes reached with twins side by side 1, all kept: True
# node 3 degree 3: classes 7, kept by twin swap 1, classes reached with twins side by side 1, all kept: True
# node 4 degree 2: classes 3, kept by twin swap 1, classes reached with twins side by side 1, all kept: True
# node 5 degree 1: classes 1, kept by twin swap 1, classes reached with twins side by side 1, all kept: True
