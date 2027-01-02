import itertools
exec(open('ring.py').read().split("for L in range")[0])
def study(name, n, edges, faces):
    best = None; arg = []
    for s in itertools.product((1, -1), repeat=len(edges)):
        A = [[0] * n for _ in range(n)]
        for (i, j), x in zip(edges, s): A[i][j] = x; A[j][i] = -x
        D = det([[int(i == j) + A[i][j] for j in range(n)] for i in range(n)])
        if best is None or D > best: best = D; arg = [s]
        elif D == best: arg.append(s)
    def hol(s, face):   # face: list of points in ring order; 236: (-1)^L times the product of link signs taken in ring order
        h = (-1) ** len(face)
        for k in range(len(face)):
            i, j = face[k], face[(k + 1) % len(face)]
            e = edges.index((i, j)) if (i, j) in edges else edges.index((j, i)); x = s[e] * (1 if (i, j) in edges else -1); h *= x
        return h
    print(name, "best", best, "choices", len(arg), "236 holonomy on faces:", sorted({tuple(hol(s, f) for f in faces) for s in arg}))
# two squares sharing an edge (a 2x3 grid of points)
study("two squares", 6, [(0,1),(1,2),(3,4),(4,5),(0,3),(1,4),(2,5)], [[0,1,4,3],[1,2,5,4]])
# two hexagons sharing an edge
E10 = [(0,1),(1,2),(2,3),(3,4),(4,5),(5,0),(3,6),(6,7),(7,8),(8,9),(9,4)]
study("two hexagons", 10, E10, [[0,1,2,3,4,5],[3,6,7,8,9,4]])
# a triangle and a square sharing an edge
study("triangle + square", 5, [(0,1),(1,2),(2,0),(1,3),(3,4),(4,2)], [[0,1,2],[1,3,4,2]])
# a cube
C = [(0,1),(1,3),(3,2),(2,0),(4,5),(5,7),(7,6),(6,4),(0,4),(1,5),(2,6),(3,7)]
study("cube", 8, C, [[0,1,3,2],[4,5,7,6],[0,1,5,4],[2,3,7,6],[0,2,6,4],[1,3,7,5]])
