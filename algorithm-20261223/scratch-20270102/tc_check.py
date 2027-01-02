# Blueprint S13 G01166: the direction criterion and the four-port counts
def turn(G, i, j, n):
    return [[(G[a][b] ^ G[i][b]) if (a == j and b != j) else (G[a][b] ^ G[a][i]) if (b == j and a != j) else G[a][b]
             for b in range(n)] for a in range(n)]
def graphs(n):
    E = [(a, b) for a in range(n) for b in range(a + 1, n)]
    for m in range(2**len(E)):
        G = [[0] * n for _ in range(n)]
        for t, (a, b) in enumerate(E):
            if m >> t & 1: G[a][b] = G[b][a] = 1
        yield G
crit = True; det = True
for n in range(2, 6):
    for G in graphs(n):
        for i in range(n):
            for j in range(n):
                if i == j or not G[i][j]: continue
                crit &= (turn(G, i, j, n) == turn(G, j, i, n)) == all(G[i][k] == 0 and G[j][k] == 0 for k in range(n) if k not in (i, j))
        nxt = [turn(G, i, j, n) for i in range(n) for j in range(n) if i != j and G[i][j]]
        same = all(x == nxt[0] for x in nxt) if nxt else True
        maxdeg = max(sum(r) for r in G)
        det &= (not nxt) or (same == (maxdeg <= 1) and (maxdeg > 1 or all(x == G for x in nxt)))
four = list(graphs(4))
counts = (sum(1 for G in four if any(map(any, G))), sum(sum(map(sum, G)) // 2 for G in four))
report("Blueprint S13 G01166: on every graph with 2 to 5 ports, the two directions of a positive contact agree exactly when neither end has another positive neighbour", crit)
report("G01166: every admitted turn gives the same next graph exactly when every port has at most one positive neighbour, and then the graph is unchanged", det)
report("G01166: four ports have 63 nonempty graphs and 192 positive unordered contacts in all", counts == (63, 192))
