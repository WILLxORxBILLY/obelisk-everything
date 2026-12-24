"""Which laws of 'is the pair (u, v) performed?' can the language write without singling anything out?
Own code, plain Python 3. Register / .obl: D1 everything is built from queries; D3 grammar input | other, 'no names,
literals, constants or binders'; F3 a leaf is named by its anchor, q_a(x) = D(a, x) (.obl `compare`); D5/F9 change = AND
(.obl `change`); F6: 0 = [p,p] always constructible, the constant 1 only if supplied (.obl `bit`).
A law about the pair (u, v) may use leaves anchored at u or v only: q_u(u), q_u(v), q_v(u), q_v(v).
We close those leaves under other (XOR) and change (AND), as truth tables over every ordered pair of profiles, and
list what comes out. Then we add one third anchor w and see what that allows."""
def space(k):
    def B(u, v):
        s = 0
        for i in range(k):
            a, b = (u >> 2 * i) & 1, (u >> 2 * i + 1) & 1
            c, d = (v >> 2 * i) & 1, (v >> 2 * i + 1) & 1
            s ^= (a & d) ^ (b & c)
        return s
    return list(range(2 ** (2 * k))), B
def closure(leaves):
    S = set(leaves)
    while True:
        new = {a ^ b for a in S for b in S} | {a & b for a in S for b in S}
        if new <= S: return S
        S |= new
ok = True
def check(name, c):
    global ok
    ok &= c; print(('PASS ' if c else 'FAIL ') + name)
for k in (1, 2):
    P, B = space(k); N = len(P)
    pairs = [(u, v) for u in P for v in P]
    tt = lambda f: sum(f(u, v) << i for i, (u, v) in enumerate(pairs))
    ZERO = 0; ONE = (1 << len(pairs)) - 1
    Dlaw = tt(lambda u, v: B(u, v))
    leaves = [tt(lambda u, v: B(u, u)), tt(lambda u, v: B(u, v)), tt(lambda u, v: B(v, u)), tt(lambda u, v: B(v, v))]
    C0 = closure(leaves)
    print('N =', N)
    check(' 1 no constant: the laws are exactly "nothing" and "every positive comparison"', C0 == {ZERO, Dlaw})
    C1 = closure(leaves + [ONE])
    check(' 2 with the constant 1 supplied: exactly nothing, every positive, every silent, everything', C1 == {ZERO, Dlaw, ONE, ONE ^ Dlaw})
    # F2 read as witnessed: some performed comparison has outcome 1, so the law must select some positive pair
    witnessed = [f for f in C1 if f & Dlaw]
    check(' 3 the laws that meet F2 read as witnessed all perform every positive comparison', witnessed and all((f & Dlaw) == Dlaw for f in witnessed))
    # a third anchor w: leaves q_w(u), q_w(v) as well. Count the laws and check they single out w
    w = 1
    C2 = closure(leaves + [tt(lambda u, v: B(w, u)), tt(lambda u, v: B(w, v))])
    T = lambda a, x: x ^ (a if B(a, x) else 0)
    sym = lambda f: all(((f >> pairs.index((u, v))) & 1) == ((f >> pairs.index((T(a, u), T(a, v)))) & 1)
                        for a in P for (u, v) in pairs)
    asym = [f for f in C2 if not sym(f)]
    check(' 4 a third anchor allows %d laws, %d of them not fixed by the turns (they single out the anchor)' % (len(C2), len(asym)), len(asym) > 0)
    check(' 5 the two laws from 1 are fixed by every turn (no priority)', all(sym(f) for f in C0))
print('ALL PASS' if ok else 'SOME FAIL')
