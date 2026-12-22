"""Two independent finite tests. Standard Python 3, with assertions enabled."""
from collections import Counter
from itertools import combinations

if not __debug__:
    raise RuntimeError("Run without -O to enable the checks")


def raw_graphs():
    """Inspect every labelled symmetric comparison table with zero diagonal."""
    print("Bare comparisons on 0 through 6 labelled vertices")
    print("n | graphs | marked pairs | positive pairs | external witness | no external | positive without external")
    totals = [0] * 6
    for n in range(7):
        vertices = range(n)
        pairs = list(combinations(vertices, 2))
        # Construct the transpositions independently of each graph.
        swaps = {}
        for a, b in pairs:
            permutation = list(vertices)
            permutation[a], permutation[b] = b, a
            swaps[a, b] = permutation
        count = 1 << len(pairs)
        positive = with_external = bare_edge = 0
        for mask in range(count):
            D = [[False] * n for _ in vertices]
            for k, (a, b) in enumerate(pairs):
                D[a][b] = D[b][a] = bool(mask & (1 << k))
            for (a, b), swap in swaps.items():
                external = any(D[a][t] != D[b][t] for t in vertices if t != a and t != b)
                symmetry = all(D[i][j] == D[swap[i]][swap[j]] for i, j in pairs)
                assert external != symmetry
                assert (D[a][a] != D[b][a]) == D[a][b] == (D[a][b] != D[b][b])
                positive += D[a][b]
                with_external += external
                bare_edge += D[a][b] and not external
        marked = count * len(pairs)
        without_external = marked - with_external
        # The two rows must agree at n-2 further entries. The edge itself is free.
        assert without_external == marked // (1 << max(0, n-2))
        assert positive * 2 == marked and bare_edge * 2 == without_external
        values = [count, marked, positive, with_external, without_external, bare_edge]
        print(n, *values, sep=" | ")
        totals = [x + y for x, y in zip(totals, values)]
    print("Total", *totals, sep=" | ")
    print("Transposition fails iff an external witness exists. Both endpoints witness every positive pair.")


def subsets(items):
    items = tuple(sorted(items))
    for size in range(len(items) + 1):
        for group in combinations(items, size):
            yield frozenset(group)


def span(items):
    reachable = {0}
    for x in items:
        reachable.update({y ^ x for y in reachable})
    return frozenset(reachable)


def path_algebra():
    """Coefficient masks 1,2,4,8 represent A,B,C,D. The only edges are AB, BC, CD."""
    basis = (1, 2, 4, 8)
    edges = tuple(zip(basis, basis[1:]))
    W = frozenset(range(16))
    active = W - {0}

    def hit(x, y):
        return sum(1 for a, b in edges for i, j in ((a, b), (b, a))
                   if x & i and y & j) % 2

    # The neighbourhood of each point encodes its full row in the comparison table.
    N = {x: frozenset(y for y in W if hit(x, y)) for x in W}
    assert len(set(N.values())) == len(W)
    assert all(x not in N[x] for x in W)
    assert all((y in N[x]) == (x in N[y]) and N[x ^ y] == N[x] ^ N[y]
               for x in W for y in W)
    assert [''.join(str(hit(x, y)) for y in basis) for x in basis] == [
        "0100", "1010", "0101", "0010"]

    # Exhaust all survivor sets independently of the witness families.
    # Adding zero to any survivor list has no effect on either count.
    generating = {S for S in subsets(active) if span(S) == W}
    # An internal subalgebra must be closed under XOR, contain silence,
    # and have mutually distinct answer rows using only its own probes.
    subspaces = {span(S) for S in subsets(active)}
    internal_spaces = {U for U in subspaces if len({N[x] & U for x in U}) == len(U)}
    assert Counter(map(len, internal_spaces)) == {1: 1, 4: 20, 16: 1}
    destroyed = {active - S for S in subsets(active) if S not in generating}
    minimal = {D for D in destroyed if all(D - {x} not in destroyed for x in D)}
    assert len(generating) + len(destroyed) == 2**15
    assert minimal == {N[t] for t in active}
    assert all(any(D <= extra for D in minimal) for extra in destroyed)

    print("Alternating comparison algebra of the four-vertex path")
    print("Survivor sets omitting zero:", 2**15)
    print("Generating:", len(generating), "Nongenerating:", len(destroyed))
    print("Inclusion-minimal deletions destroying generation by size:",
          dict(Counter(map(len, minimal))))
    print("These coincide with the 15 distinct witness families.")

    bases = Counter()
    generating_histogram = Counter()
    incidences = proper = 0
    for u in sorted(active):
        family = N[u]
        assert len(family) == 8 and family in generating
        assert {v for v in W if family <= N[v]} == {u}
        opposite = set()
        for x in family:
            # Determine the partner by complementary internal readings alone.
            partner = {y for y in W if (N[y] & family) == family - N[x]}
            assert partner == {x ^ u} and partner <= family
            assert x ^ u in N[x]
            opposite.add(frozenset({x, x ^ u}))
            incidences += 1
        assert len(opposite) == 4
        containing = {U for U in internal_spaces if u in U}
        cells = {pair | {0, u} for pair in opposite}
        assert containing == cells | {W}
        assert frozenset.intersection(*containing) == {0, u}
        assert all(len([C for C in cells if x in C]) == 1 for x in family)
        assert all(len([C for C in cells if C.isdisjoint(pair)]) == 3 for pair in opposite)
        assert all(N[u] & U == U - {0, u} for U in cells)
        assert all((v in N[x]) == (v in N[x ^ u]) for x in family for v in W - family)
        H = span(active - family)
        internal = Counter(N[h] & H for h in H)
        assert H == W - family and len(H) == 8
        assert len(internal) == 4 and set(internal.values()) == {2}
        assert {h for h in H if not N[h] & H} == {0, u}
        assert all(N[h] & H == N[h ^ u] & H for h in H)
        counts = Counter()
        for group in subsets(family):
            if group != family:
                assert active - group in generating
                proper += 1
            if group in generating:
                generating_histogram[len(group)] += 1
                if all(group - {x} not in generating for x in group):
                    counts[len(group)] += 1
                    bases[group] += 1
        assert counts == {4: 56}
    assert len(bases) == 840 and set(bases.values()) == {1}
    assert all(S in bases for S in generating if len(S) == 4)
    print("Every family spans and has its defining profile as unique common detector.")
    print("Internal subalgebras by size:", dict(sorted(Counter(map(len, internal_spaces)).items())))
    print("Every active profile belongs to four cells and the full space.")
    print("For each witness pair, three cells keep the distinction while omitting both witnesses.")
    print("Unique complementary partner tests:", incidences, "(4 pairs per family)")
    print("Proper subdeletions preserving generation:", proper, "(255 per family)")
    print("Full family deletions:", len(active), "each with 8 reachable and 4 internal profiles.")
    print("Generating subfamilies by size, per family:",
          {k: v // len(active) for k, v in sorted(generating_histogram.items())})
    print("Inclusion-minimal generating subfamilies per family: 56, all of size 4.")
    print("All 840 bases occur in exactly one witness family.")


if __name__ == "__main__":
    raw_graphs()
    path_algebra()
