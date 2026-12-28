"""All automorphisms of one finite bipartite graph with recursive edge names."""
from itertools import permutations

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

names = {"AB": "D", "BC": "R", "CD": "B", "DA": "C",
         "BR": "A", "AP": "Q", "AQ": "P", "PU": "V", "QV": "U"}
name = {frozenset(k): v for k,v in names.items()}
vertices = "ABCDPQRUV"
left = set("ACRUV")

def edge(x,y):
    return frozenset((x,y)) in name

assert len(name) == len(vertices) and set(name.values()) == set(vertices)
assert all(r not in e and len(e & left) == 1 for e,r in name.items())
assert len({tuple(edge(v,w) for w in vertices) for v in vertices}) == len(vertices)
reach = {"A"}
for _ in vertices:
    reach |= {v for v in vertices if any(edge(u,v) for u in reach)}
assert reach == set(vertices)
maps = 0
for perm in permutations(vertices):
    f = dict(zip(vertices,perm))
    if all(edge(f[x],f[y]) for x,y in names):
        maps += 1
        assert all(name[frozenset((f[x],f[y]))] == f[r] for (x,y),r in names.items())
        assert all(f[x]!=y or f[y]!=x for x,y in names)
        print(vertices, "maps to", ''.join(perm))
assert maps == 2
print("Every edge has a unique name, each vertex is an edge name, all rows distinct.")
print("Bipartition", ''.join(sorted(left)), ''.join(sorted(set(vertices)-left)))
print("362880 permutations checked. 2 automorphisms. Both preserve names.")
