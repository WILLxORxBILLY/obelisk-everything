"""F18 from the closed grammar (D3: input | other, no names, literals, constants or binders; F3 leaves
named by anchors; F9 change; F6 zero always there, constant 1 only if supplied).
An update of target x by actor q, singling out nothing else, may say how much of q to add by a law
e(q, x) whose leaves are anchored at q and x only: q_q(q), q_q(x), q_x(q), q_x(x).  Close them under
other and change, with and without the constant 1; the update is x + e(q,x) q.  Kept positive
comparisons (MULTI-CUT 23 Dec, section 4) and F2 read as witnessed are then applied.
Claim: without the constant, e is 0 or B(q,x): idle or the turn.  With the constant, e is 0, 1, B or
1 + B; of these only 0 and B keep every positive comparison, so again idle or the turn; F2 as
witnessed (one observed change) leaves the turn, the same law for every actor (no priority)."""
def space(m):
    N = 1 << (2*m)
    def B(x, y):
        s = 0
        for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
        return s
    return N, B
def closure(S):
    S = set(S)
    while True:
        new = {a ^ b for a in S for b in S} | {a & b for a in S for b in S}
        if new <= S: return S
        S |= new
for m in (1, 2):
    N, B = space(m)
    pairs = [(q, x) for q in range(1, N) for x in range(N)]
    tt = lambda f: sum(f(q, x) << i for i, (q, x) in enumerate(pairs))
    ZERO, ONE, BL = 0, (1 << len(pairs)) - 1, tt(lambda q, x: B(q, x))
    leaves = [tt(lambda q, x: B(q, q)), tt(lambda q, x: B(q, x)), tt(lambda q, x: B(x, q)), tt(lambda q, x: B(x, x))]
    C0, C1 = closure(leaves), closure(leaves + [ONE])
    def update(e):
        return {(q, x): x ^ (q if (e >> i) & 1 else 0) for i, (q, x) in enumerate(pairs)}
    def keeps(e):
        U = update(e)
        return all(B(U[(q, x)], U[(q, y)]) for q in range(1, N) for x in range(N) for y in range(N) if B(x, y))
    turn = update(BL); idle = update(ZERO)
    kept = sorted(e for e in C1 if keeps(e))
    moving = [e for e in kept if update(e) != idle]
    print(f"N = {N}: laws without the constant = {{0, B}}: {C0 == {ZERO, BL}}; with it = {{0,1,B,1+B}}: {C1 == {ZERO, ONE, BL, ONE ^ BL}}; "
          f"those keeping every positive comparison: {['0' if e == ZERO else 'B' if e == BL else '1' if e == ONE else '1+B' for e in kept]}; "
          f"after one witnessed change only the turn: {len(moving) == 1 and update(moving[0]) == turn}")
