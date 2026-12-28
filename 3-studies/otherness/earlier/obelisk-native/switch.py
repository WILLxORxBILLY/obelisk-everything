"""Check the graph construction in Inevitable.lean using only Python 3.9+.

Run with python3 -B switch.py > switch.log
A signed literal is (nonnegative variable index, negate). Each clause has
three positions. Repeated variables, literals, and clauses are permitted.
The output graphs have no precolored vertices. Fixing the three vertices
of a palette triangle to 0, 1, 2 during search only removes color symmetry.
"""
from itertools import combinations, product


class Graph:
    """Simple undirected graph. Each new vertex is given a fresh index."""

    def __init__(self):
        self.adj = []

    def vertex(self, *neighbors):
        i = len(self.adj)
        self.adj.append(set())
        for j in neighbors:
            self.edge(i, j)
        return i

    def edge(self, i, j):
        if i == j or j in self.adj[i]:
            raise ValueError("Self-loop or repeated edge")
        self.adj[i].add(j)
        self.adj[j].add(i)

    def triangle(self):
        a = self.vertex()
        b = self.vertex(a)
        c = self.vertex(a, b)
        return a, b, c

    def check(self):
        reached = {0}
        stack = [0]
        while stack:
            i = stack.pop()
            for j in self.adj[i]:
                assert i != j and i in self.adj[j]
                if j not in reached:
                    reached.add(j)
                    stack.append(j)
        assert len(reached) == len(self.adj)
        return len(self.adj), sum(map(len, self.adj)) // 2


def coloring(g, fixed=()):
    """Direct backtracking on edges, with no access to the source formula."""
    # A mask contains all still available colors. A singleton is a forced
    # assignment. Propagate every singleton before choosing another vertex.
    def force(domains, i, bit):
        if not (domains[i] & bit):
            return False
        domains[i] = bit
        todo = [i]
        while todo:
            u = todo.pop()
            for v in g.adj[u]:
                if domains[v] & domains[u]:
                    domains[v] &= ~domains[u]
                    if domains[v] == 0:
                        return False
                    if domains[v] in (1, 2, 4):
                        todo.append(v)
        return True

    def search(domains):
        for i, mask in enumerate(domains):
            if mask in (1, 2, 4):
                continue
            for bit in (1, 2, 4):
                if mask & bit:
                    trial = domains.copy()
                    if force(trial, i, bit):
                        answer = search(trial)
                        if answer is not None:
                            return answer
            return None
        return tuple(mask.bit_length() - 1 for mask in domains)

    domains = [7] * len(g.adj)
    for i, color in fixed:
        if not force(domains, i, 1 << color):
            return None
    result = search(domains)
    if result is not None:
        assert all(result[i] != result[j] for i, adj in enumerate(g.adj) for j in adj)
    return result


def compile_formula(clauses):
    """Build one connected, unpinned graph and return its exposed vertices."""
    g = Graph()
    r, true, spare = g.triangle()

    def pair():
        positive = g.vertex(spare)
        negative = g.vertex(spare, positive)
        return positive, negative

    def corner(a, b, c):
        for leaf, name in zip(g.triangle(), (a, b, c)):
            g.edge(leaf, name)

    s, not_s = pair()
    variables = {}

    def literal(term):
        index, negate = term
        if not isinstance(index, int) or index < 0 or not isinstance(negate, bool):
            raise ValueError("Expected (nonnegative variable index, negate: bool)")
        if index not in variables:
            variables[index] = pair()
        return variables[index][int(negate)]

    for clause in clauses:
        a, b, c = map(literal, clause)
        u, not_u = pair()
        v, not_v = pair()
        corner(not_s, a, u)
        corner(not_u, b, v)
        corner(not_v, c, r)
    return g, (r, true, spare), (s, not_s), variables


def satisfies(clauses, assignment):
    return all(any(assignment[i] != neg for i, neg in clause) for clause in clauses)


def check_formulas():
    literals = tuple(product(range(2), (False, True)))
    clauses = tuple(product(literals, repeat=3))
    valuations = tuple(product((False, True), repeat=2))
    total = sat_count = 0
    accepted = [0, 0, 0, 0]
    print("Two variables, ordered signs and positions, including repeated literals and clauses")
    for length in range(3):
        count = good = 0
        for formula in product(clauses, repeat=length):
            sat = any(satisfies(formula, x) for x in valuations)
            count += 1
            good += int(sat)
            g, palette, switch, variables = compile_formula(formula)
            expected = (5 + 2 * len(variables) + 13 * length,
                        6 + 3 * len(variables) + 24 * length)
            assert g.check() == expected
            r = palette[0]
            s, not_s = switch
            normalized = tuple(zip(palette, range(3)))
            for mode, want in enumerate((True, sat, True, False)):
                # The graph changes by adding actual edges, not by pinning s.
                h = Graph()
                h.adj = [row.copy() for row in g.adj]
                if mode & 1:
                    h.edge(r, s)
                if mode & 2:
                    h.edge(r, not_s)
                assert h.check() == (expected[0], expected[1] + (mode & 1) + (mode >> 1))
                answer = coloring(h, normalized)
                assert (answer is not None) == want, (formula, mode, want, answer)
                accepted[mode] += int(answer is not None)
                if answer is not None:
                    assert answer[s] + answer[not_s] == 1
                    if answer[s] == 1:
                        read = {i: bool(answer[pair[0]]) for i, pair in variables.items()}
                        assert satisfies(formula, read)
        print(f"  {length} clauses   {count} formulas   {good} SAT   {count-good} UNSAT")
        total += count
        sat_count += good
    assert total == 1 + 64 + 64**2
    print(f"  {total} formulas, {sat_count} SAT, {4*total} graph searches")
    for name, number in zip(("none", "r--s", "r--not_s", "both"), accepted):
        print(f"  Added edges {name:9s}  colorable {number} of {total}")


def check_ports():
    # Ports 0,1,2 are free. A single private center cannot face all three
    # colors at once. Two private centers on 0--u--1--v--2 can do so.
    counts = []
    for kind in ("star", "split path"):
        g = Graph()
        a, b, c = (g.vertex() for _ in range(3))
        if kind == "star":
            g.vertex(a, b, c)
        else:
            g.vertex(a, b)
            g.vertex(b, c)
        size = g.check()
        # Run all 27 boundary colorings, without any palette convention.
        ports = (a, b, c)
        valid = {x for x in product(range(3), repeat=3)
                 if coloring(g, zip(ports, x)) is not None}
        assert all(len({(x[i], x[j]) for x in valid}) == 9
                   for i, j in combinations(range(3), 2))
        assert len(valid) == (21 if kind == "star" else 27)
        assert ((0, 1, 2) in valid) == (kind == "split path")
        # Close each graph by the same context, a triangle on the three ports.
        for i, j in combinations(ports, 2):
            g.edge(i, j)
        g.check()
        closed = coloring(g) is not None
        assert closed == (kind == "split path")
        counts.append(len(valid))
        print(f"  {kind:10s} {size[0]} vertices, {size[1]} edges, "
              f"each pair 9/9, triples {len(valid)}/27, triangle extends {closed}")
    assert counts == [21, 27]


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    check_formulas()
    print("Three-port context, no precolored vertices")
    check_ports()
    print("All finite graph checks passed.")
