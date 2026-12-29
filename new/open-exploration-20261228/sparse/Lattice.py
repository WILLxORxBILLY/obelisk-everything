"""Finite checks of Lattice.md, with products and future rows computed directly."""
from itertools import combinations


def powers(n):
    return range(1 << n)


def rank(rows):
    pivots = {}
    for x in rows:
        while x:
            k = x.bit_length()
            if k not in pivots:
                pivots[k] = x
                break
            x ^= pivots[k]
    return len(pivots)


def lattices(n):
    # Every finite lattice admits a linear extension beginning at the bottom
    # and ending at the top. Enumerate the remaining ordered pairs.
    corners = list(combinations(range(1,n-1), 2))
    for mask in powers(len(corners)):
        below = [{0, x} for x in range(n)]
        below[-1] = set(range(n))
        for i,(a,b) in enumerate(corners):
            if mask >> i & 1:
                below[b].add(a)
        if all((a & b) in below for a in below for b in below):
            # Each intersection must be principal. For a in b, the greatest
            # numeric index of the intersection below[a] & b is a, so it must
            # be below[a] itself. This check therefore includes transitivity.
            yield below


def check(below):
    n = len(below)
    top = n-1
    meet = [[below.index(a & b) for b in below] for a in below]
    covers = [{a for a in D-{b}
               if not any(a in below[c] for c in D-{a,b})}
              for b,D in enumerate(below)]
    J = [b for b in range(n) if len(covers[b]) == 1]
    atoms = {b for b in range(n) if covers[b] == {0}}
    support = [sum(1 << i for i,j in enumerate(J) if j in D) for D in below]
    states = [(x,v) for x in range(n) for v in powers(len(J)) if v & ~support[x] == 0]
    index = {s:i for i,s in enumerate(states)}
    e = index[top,0]
    assert len(states) == sum(1 << s.bit_count() for s in support)
    assert len(states) % 2 == 1

    def mul(a,b):
        x,v = a
        y,w = b
        z = meet[x][y]
        return index[z,(v^w) & support[z]]

    table = [[mul(a,b) for b in states] for a in states]
    S = set(range(len(states)))
    views = [v.bit_count() % 2 for x,v in states]
    rows = [sum(views[t] << i for i,t in enumerate(r)) for r in table]
    assert len(set(rows)) == len(S) and rank(rows) == 2*len(J)
    assert all(table[i][e] == i and views[table[i][i]] == 0 for i in S)
    assert all(table[i][j] == table[j][i] for i in S for j in S)
    toggles = {index[top,1 << i] for i in range(len(J))}
    thin = {s for s in S-{e} if all(rows[table[i][s]]^rows[i] in {0,rows[s]^rows[e]} for i in S)}
    assert thin == toggles
    letters = toggles | {index[x,0] for x in range(n)}
    reach = [{i} for i in S]
    for i in S:
        todo = [i]
        while todo:
            q = todo.pop()
            fresh = {table[q][a] for a in letters}-reach[i]
            reach[i].update(fresh)
            todo.extend(fresh)
        assert reach[i] == set(table[i])
    moves = [{s for s in thin if table[i][s] != i} for i in S]
    for i in S:
        assert reach[i] == {j for j in S if moves[j] <= moves[i]}
        assert reach[i] == {j for j in S if states[j][0] in below[states[i][0]]}
    for s in thin:
        # No proper subfamily of these bits can possibly suffice.
        assert any(j not in reach[i] and moves[j]-moves[i] == {s} for i in S for j in S)
    live = S
    while True:
        keep = {i for i in live if any(table[i][a] in live-{i} for a in letters)}
        if keep == live:
            break
        live = keep
    assert live == S-{0}
    assert {q for q in S if all(table[i][q] for i in live)} == {
        q for q in S if atoms <= below[states[q][0]]}
    # Apply the protected-order bound to its own interval.
    K={x for x in range(n) if atoms <= below[x]}
    JK={x for x in K if len(covers[x]&K)==1}
    bound=1+2*sum(1 << len(JK&below[x]) for x in K)
    assert bound <= len(states)
    assert (bound==len(states))==(len(atoms)==1)
    # Independently check the characterization by local groups and idempotents.
    E={a for a in S if table[a][a]==a}
    assert E=={index[x,0] for x in range(n)}
    assert len({tuple(sorted(moves[a])) for a in E})==n
    assert all(table[table[a][a]][a]==a for a in S)
    return len(states)


if __name__ == '__main__':
    for n in range(2,7):
        counts = [check(L) for L in lattices(n)]
        print('linear-extension lattice orders',n,'classes',len(counts),'tables',
              'state range',min(counts),max(counts))
