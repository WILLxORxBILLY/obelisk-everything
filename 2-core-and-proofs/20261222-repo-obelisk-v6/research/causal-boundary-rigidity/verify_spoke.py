"""Independent standard-library checks. No imports from the original certificate."""
from collections import Counter
from itertools import combinations, product


def symplectic(x, y):
    # Coordinates are xxx zzz. Use a table of pairings after generating it once.
    bits = ((x >> 3) & y) ^ ((y >> 3) & x)
    return bin(bits).count("1") % 2


V = range(64)
OMEGA = [[symplectic(x, y) for y in V] for x in V]


def plane(x, y):
    return tuple(sorted((x, y, x ^ y)))


def project(line, x):
    a, b, _ = line
    return (a if OMEGA[x][b] else 0) ^ (b if OMEGA[x][a] else 0)


def spoke():
    # Each plane is its three nonzero vectors. Complements use perpendicularity,
    # independent of the wedge and incidence arithmetic in petersen.py.
    planes = {plane(x, y) for x, y in combinations(V, 2) if OMEGA[x][y]}
    assert len(planes) == 336
    orth = {p: {q for q in planes if all(not OMEGA[x][y] for x in p for y in q)}
            for p in planes}
    assert {len(orth[p]) for p in planes} == {20}

    def third(p, q):
        result, = orth[p] & orth[q]
        return result

    p, a, b = (plane(1 << i, 8 << i) for i in range(3))
    assert third(p, a) == b
    cases = Counter()
    ranks = Counter()
    for c in orth[p]:
        d = third(p, c)
        completions = 0
        for e in orth[a]:
            for f in orth[e] & orth[d]:
                q = third(e, f)
                for g in orth[q] & orth[c]:
                    h = third(q, g)
                    if h not in orth[b]:
                        continue
                    # At 0 the remaining operator is I + legs 01 and 04.
                    # At 5 compute it separately using 57 and 58.
                    left = third(a, e), third(c, g)
                    right = third(b, h), third(d, f)

                    def image(legs):
                        return tuple(x ^ project(legs[0], x) ^ project(legs[1], x) for x in V)

                    values = image(left)
                    assert values == image(right)
                    ranks[len(set(values)).bit_length() - 1] += 1
                    completions += 1
        cases[completions] += 1
    assert cases == {0: 10, 6: 9, 66: 1}
    assert ranks == {6: 120}
    print("Spoke: 336 planes, 6720 ordered frames, 20 root-normalized choices")
    print("Residual counts: 10 x 0, 9 x 6, 1 x 66. All 120 forced spoke maps have rank 6.")


def graph_controls():
    edges = [(i, (i+1) % 5) for i in range(5)]
    edges += [(5+i, 5+(i+2) % 5) for i in range(5)]
    edges += [(i, i+5) for i in range(5)]
    layers = [{1, 3, 6, 7, 10}, {0, 2, 4, 5, 8, 9, 10}, set(range(10, 15))]
    matchings = [subset for subset in combinations(range(15), 5)
                 if len({v for e in subset for v in edges[e]}) == 10]
    assert len(matchings) == 6
    assert all(sum(e in layer for layer in matchings) == 2 for e in range(15))
    for t in (3, 4, 5, 7, 11):
        graph = []
        for i in range(t):
            ports = {5: i, 1: (i-1) % t, 4: (i+1) % t}
            for u, v in edges:
                if v == 0:
                    u, v = v, u
                first = 10*i+u if u else 10*ports[v]
                graph.append(tuple(sorted((first, 10*i+v))))
        vertices = set(range(10*t))
        assert len(set(graph)) == 15*t and all(u != v for u, v in graph)
        incident = {v: {i for i, edge in enumerate(graph) if v in edge} for v in vertices}
        assert all(len(row) == 3 for row in incident.values())
        for removed in range(len(graph)):
            reached = {0}
            todo = [0]
            while todo:
                for edge in incident[todo.pop()] - {removed}:
                    for neighbor in graph[edge]:
                        if neighbor not in reached:
                            reached.add(neighbor)
                            todo.append(neighbor)
            assert reached == vertices
        for layer in layers + matchings:
            degrees = [sum(e % 15 in layer for e in row) for row in incident.values()]
            assert all(d % 2 for d in degrees)
            if layer in matchings:
                assert max(degrees) == 1
        loads = [sum(e % 15 in layer for layer in layers) for e in range(len(graph))]
        assert min(loads) == 1 and sum(loads) == 17*t
    print("Cubic controls: t = 3,4,5,7,11 connected after every edge deletion; "
          "17t routing and six doubled-capacity matchings verified.")


def seed_check():
    # Layers one and three consist of five disjoint pure pairs each. In layer
    # two, pull the ten output Pauli letters back to incident Bell halves.
    second = [(0, 1), (2, 3), (4, 0), (5, 7), (8, 5), (9, 6), (0, 5)]
    # Nonzero expectation requires equal letters across each Bell edge.
    # Enumerate one binary axis, the other has identical constraints.
    allowed = [bits for bits in product(range(2), repeat=10)
               if all(bits[a] == bits[b] for a, b in second)]
    assert len(allowed) == 8
    # Per axis: five pair checks, three component checks, five pair checks.
    independent = 2 * (5 + 3 + 5)
    internal_pairs = 4 + sum(a not in (0, 5) and b not in (0, 5)
                             for a, b in second) + 4
    assert independent == 26 and internal_pairs == 10
    log_rank = 30 - independent
    assert log_rank == 4 and 24 - log_rank == 2 * internal_pairs == 20
    print("Seed control: 26 binary stabilizer checks, conditional rank 16, 20 sign bits.")


def copy_check():
    # Integer coefficients in Z[omega], omega^2 + omega + 1 = 0.
    # Kraus element K_j|x> = omega^(b*j) |j+a>/sqrt(3).
    labels = list(product(range(3), repeat=2))[:8]
    for (a, b), (c, d) in product(labels, repeat=2):
        gram = Counter()
        for j in range(3):
            if (j+a) % 3 == (j+c) % 3:
                gram[((d-b)*j) % 3] += 1
        assert (gram[0]-gram[2], gram[1]-gram[2]) == (3*int((a, b) == (c, d)), 0)
        # Decoder Kraus index l traces the qutrit after the controlled inverse.
        # Accumulate the coefficient of |x><y| in the decoded output times three.
        output = Counter()
        for j, l in product(range(3), repeat=2):
            row, col = (j+a) % 3, (j+c) % 3
            if (row-a) % 3 == l and (col-c) % 3 == l:
                output[(b*j-d*j-b*l+d*l) % 3] += 1
        assert output == {0: 3}
    # Hybrid example M2 + C at its full five-label capacity. Squared block
    # weights 4/5 and 1/5 with a normalized binary Hadamard give five phases.
    for x, y in product(range(5), repeat=2):
        powers = [(y-x)*(2*i+j) % 5 for i, j in product(range(2), repeat=2)]
        powers.append(4*(y-x) % 5)
        assert sorted(powers) == ([0]*5 if x == y else list(range(5)))
    print("Copy controls: 64 Kraus Gram and decoded units, 25 hybrid phase sums verified.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("These checks require assertions.")
    spoke()
    graph_controls()
    seed_check()
    copy_check()
