"""Reach from positive pairs only. Python standard library, no graph database."""
from collections import Counter
from itertools import combinations, permutations, product
from math import comb


def graph(n, edges):
    rows = [0] * n
    for i, j in edges:
        rows[i] |= 1 << j
        rows[j] |= 1 << i
    return tuple(rows)


def canonical(rows):
    # Isomorphisms must preserve each round's colours. After refinement
    # try every remaining permutation within each colour.
    n = len(rows)
    adj = [tuple(j for j in range(n) if r >> j & 1) for r in rows]
    colour = [len(a) for a in adj]
    while True:
        keys = [(colour[i], tuple(sorted(colour[j] for j in a))) for i, a in enumerate(adj)]
        index = {v: i for i, v in enumerate(sorted(set(keys)))}
        old, colour = colour, [index[v] for v in keys]
        if len(set(old)) == len(index):
            break
    blocks = [[i for i in range(n) if colour[i] == c] for c in range(len(index))]
    best = None
    for perm in product(*(permutations(block) for block in blocks)):
        order = sum(perm, ())
        bit = {i: 1 << j for j, i in enumerate(order)}
        image = tuple(sum(bit[j] for j in adj[i]) for i in order)
        if best is None or image < best:
            best = image
    return best


def extend(graphs, n):
    # Delete a leaf of a spanning tree to see that this covers every
    # connected graph. Reject only isomorphic copies.
    out = set()
    bit = 1 << (n-1)
    for g in graphs:
        for neighbours in range(1, bit):
            rows = tuple(r | (bit if neighbours >> i & 1 else 0) for i, r in enumerate(g))
            out.add(canonical(rows + (neighbours,)))
    return out


def analyse(g):
    n = len(g)
    words = range(1 << n)
    profile, charge = [0] * len(words), [0] * len(words)
    for v in words[1:]:
        u = v & (v-1)
        i = (v ^ u).bit_length() - 1
        profile[v] = profile[u] ^ g[i]
        charge[v] = 1 ^ charge[u] ^ (profile[u] >> i & 1)
    rad = {u for u in words if profile[u] == 0}
    invisible = {u for u in rad if not charge[u]}
    shell = {u for u in words if charge[u] and profile[u]}

    # Traverse using only initial actors, then check every active pair.
    s = {1 << i for i in range(n)}
    todo = list(s)
    while todo:
        a = todo.pop()
        bits = profile[a]
        while bits:
            low = bits & -bits
            bits ^= low
            if a ^ low not in s:
                s.add(a ^ low)
                todo.append(a ^ low)
    assert s <= shell
    assert all(a ^ b in s for a, b in combinations(s, 2)
               if (profile[a] & b).bit_count() % 2)
    reached = {profile[a] for a in s}
    compatible = {profile[a] for a in shell}
    all_nonzero = set(profile) - {0}
    d = (len(all_nonzero)+1).bit_length() - 1
    assert d % 2 == 0 and (1 << d) == len(all_nonzero)+1

    # Compute every difference fibre separately. This checks all
    # intermediate kernels by intersection, even when profiles are repeated.
    h = {r for r in rad if all(v ^ r in s for v in s)}
    assert h <= invisible and len(invisible) in {len(h), 2*len(h)}
    for v in s:
        assert {w ^ v for w in s if profile[w] == profile[v]} == h
    if h != invisible:
        m = d + 2
        assert m >= 8 and m % 4 == 0 and len(reached) == comb(m, 2)
        assert rad == invisible
    # One lift per reached profile suffices to check the two local criteria.
    reps = list({profile[a]: a for a in s}.values())
    two = all(profile[a ^ b] in reached for a, b in combinations(reps, 2)
              if (profile[a] & b).bit_count() % 2 == 0)
    assert two == (reached == all_nonzero)
    partners = {a: {b for b in reps if b > a and (profile[a] & b).bit_count() % 2 == 0}
                for a in reps}
    three = all(profile[a ^ b ^ c] in reached for a in reps for b in partners[a]
                for c in partners[a] & partners[b] if profile[a ^ b ^ c])
    assert three == (reached == compatible)
    return (d, len(rad), len(invisible), len(h), len(s), len(shell), len(reached),
            len(compatible), len(all_nonzero))


def census():
    graphs = {(0,)}
    first = {}
    print("n linked_classes missing_nonzero missing_compatible periods_proper missing_parity")
    for n in range(2, 9):
        graphs = extend(graphs, n)
        tally = Counter()
        for g in graphs:
            _, _, r0, h, s, shell, reach, eligible, nonzero = analyse(g)
            flags = (reach < nonzero, reach < eligible, h < r0, s < shell)
            for j, flag in enumerate(flags):
                if flag:
                    first.setdefault(j, n)
                    tally[j] += 1
        print(n, len(graphs), *(tally[j] for j in range(4)), flush=True)
    assert first == {0: 4, 1: 6, 2: 7, 3: 6}


if __name__ == "__main__":
    census()
    print("linked paths")
    print("n rank |R| |R0| |H| positive_parities charged_nonsilent_parities "
          "reached_profiles compatible_profiles nonzero_profiles")
    for n in range(2, 12):
        g = graph(n, ((i, i+1) for i in range(n-1)))
        values = analyse(g)
        assert values[4] == comb(n+1, 2)
        print(n, *values)
