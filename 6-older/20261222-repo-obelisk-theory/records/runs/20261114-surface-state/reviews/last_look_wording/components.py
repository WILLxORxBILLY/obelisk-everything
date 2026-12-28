"""last-look wording review, tracker #226: tied groups (matroid components) of counts D, E, F of S15
on the whole board, n = 3..7, exact. Checks the range of the S16 sentence 'under D one pace is
needed for the whole board' (stated as computed at n = 5 only)."""
from fractions import Fraction as Fr

def col(n, cnt, i, j):
    out = [Fr(0)] * n; inn = [Fr(0)] * n; d = [Fr(0)] * n
    if i > j:
        out[i] += Fr(1, 2); out[j] += Fr(1, 2)
    elif i < j:
        inn[i] += Fr(1, 2); inn[j] += Fr(1, 2)
    else:
        d[i] = Fr(1)
    if cnt == 'D':
        return [o + x / 2 for o, x in zip(out, d)] + [a + x / 2 for a, x in zip(inn, d)]
    if cnt == 'E':
        return out + inn + d
    return [o + x for o, x in zip(out, d)] + inn

def reduce_basis(vectors):
    """Greedy basis; returns indices of basis and, for each non-basis element, its expression."""
    basis_idx, rows = [], []  # rows: echelon (vector, pivot, combination over basis indices)
    expr = {}
    for idx, v in enumerate(vectors):
        v = list(v); comb = {}
        for (r, p, c) in rows:
            if v[p] != 0:
                f = v[p] / r[p]
                v = [a - f * b for a, b in zip(v, r)]
                for k, val in c.items():
                    comb[k] = comb.get(k, 0) - f * val
        comb = {k: val for k, val in comb.items() if val != 0}
        piv = next((t for t, a in enumerate(v) if a != 0), None)
        if piv is None:
            expr[idx] = {k for k, val in comb.items() if val != 0}
        else:
            c = dict(comb); c[idx] = Fr(1)
            rows.append((v, piv, c)); basis_idx.append(idx)
    return basis_idx, expr

for n in range(3, 8):
    cells = [(i, j) for i in range(n) for j in range(n)]
    for cnt in 'DEF':
        vecs = [col(n, cnt, i, j) for (i, j) in cells]
        B, expr = reduce_basis(vecs)
        parent = list(range(len(cells)))
        def find(a):
            while parent[a] != a:
                parent[a] = parent[parent[a]]; a = parent[a]
            return a
        for x, supp in expr.items():  # fundamental circuit of x: x plus basis elements in supp
            for b in supp:
                parent[find(x)] = find(b)
        comps = {}
        for a in range(len(cells)):
            comps.setdefault(find(a), []).append(a)
        desc = []
        for c in comps.values():
            r = len(reduce_basis([vecs[a] for a in c])[0])
            rich = len(c) >= 2 and len(c) - r >= 2
            sides = {('out' if cells[a][0] > cells[a][1] else 'in' if cells[a][0] < cells[a][1] else 'diag') for a in c}
            desc.append((len(c), rich, tuple(sorted(sides))))
        desc.sort(reverse=True)
        print(n, cnt, desc if len(desc) < 8 else desc[:4] + [f'... {len(desc)} components'])
