"""The update form, from the grammar.  An update of target x by actor q that singles out nothing else
is a profile expression built from the two anchored leaves (x and q) with `other`, each leaf entering
under a coefficient that is a law about the pair (q, x).  A coefficient can be: absent (0), present
(1), present when q and x compare positively (B: change(compare, leaf)), or present otherwise
(1 + B: other(leaf, change(compare, leaf))).  None of these needs a constant leaf.  So the update is
F(x) = a(q,x) x + b(q,x) q with a, b in {0, 1, B, 1+B}: 16 updates.
Which keep every positive comparison?  Which also keep neither as neither (F6)?"""
def space(m):
    N = 1 << (2*m)
    def B(x, y):
        s = 0
        for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
        return s
    return N, B
names = ["0", "1", "B", "1+B"]
for m in (1, 2, 3):
    N, B = space(m)
    coef = [lambda q, x: 0, lambda q, x: 1, lambda q, x: B(q, x), lambda q, x: 1 ^ B(q, x)]
    rows = []
    for ia in range(4):
        for ib in range(4):
            F = lambda q, x: (x if coef[ia](q, x) else 0) ^ (q if coef[ib](q, x) else 0)
            keeps = all(B(F(q, x), F(q, y)) for q in range(1, N) for x in range(N) for y in range(N) if B(x, y))
            zero = all(F(q, 0) == 0 for q in range(1, N))
            ident = all(F(q, x) == x for q in range(1, N) for x in range(N))
            turn = all(F(q, x) == x ^ (q if B(q, x) else 0) for q in range(1, N) for x in range(N))
            if keeps: rows.append((f"a={names[ia]}, b={names[ib]}", zero, "identity" if ident else "turn" if turn else "other map"))
    print(f"N = {N}: of 16 updates, {len(rows)} keep every positive comparison: {rows}")
