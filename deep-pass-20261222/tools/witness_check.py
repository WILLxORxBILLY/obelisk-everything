"""How a witness happens: exhaustive checks on the V6 binary alternating space, N = 4 and 16.
Own code, plain Python 3. B is the alternating form; T_a(x) = x + B(a,x) a is the F18 turn."""
from itertools import product
def space(k):
    def B(u, v):
        s = 0
        for i in range(k):
            a, b = (u >> 2 * i) & 1, (u >> 2 * i + 1) & 1
            c, d = (v >> 2 * i) & 1, (v >> 2 * i + 1) & 1
            s ^= (a & d) ^ (b & c)
        return s
    return list(range(2 ** (2 * k))), B
ok_all = True
def check(name, cond):
    global ok_all
    ok_all &= cond
    print(('PASS ' if cond else 'FAIL ') + name)
for k in (1, 2):
    P, B = space(k); N = len(P)
    T = lambda a, x: x ^ (a if B(a, x) else 0)
    print('N =', N)
    check(' 1 the turned target is other to its former self exactly by the comparison: B(T_a x, x) = B(a, x)',
          all(B(T(a, x), x) == B(a, x) for a in P for x in P))
    check(' 2 a probe p sees the change exactly when it is other to the actor: B(p, T_a x) - B(p, x) = B(a, x) B(p, a)',
          all((B(p, T(a, x)) ^ B(p, x)) == (B(a, x) & B(p, a)) for a in P for x in P for p in P))
    check(' 3 nothing witnesses itself: T_a(a) = a', all(T(a, a) == a for a in P))
    check(' 4 a positive comparison always has a viewer: if B(a,x) = 1 some probe sees the change',
          all(any(B(p, a) for p in P) for a in P for x in P if B(a, x)))
    check(' 5 the turn undoes itself: T_a(T_a x) = x, so "turned and turned back" ends where "frozen" ends',
          all(T(a, T(a, x)) == x for a in P for x in P))
    # 6. from the final state alone: frozen history (x = y) and fired history (x = y + a) both end at y
    #    exactly when B(a, y) = 1. The state shows that a turn could fire, never that it did.
    amb = all((B(a, y) == 1) == (T(a, y ^ a) == y and B(a, y ^ a) == 1) for a in P if a for y in P)
    count = {a: sum(B(a, y) for y in P) for a in P if a}
    check(' 6 final state y: "fired" and "frozen" histories both end at y exactly when B(a, y) = 1 (%d of %d states for every a)'
          % (N // 2, N), amb and set(count.values()) == {N // 2})
    # 7. keeping one more bit m (did the turn fire) tells every history apart
    hist = {}
    inj = True
    for a in P:
        for x in P:
            for applied in (0, 1):
                y = T(a, x) if applied else x
                m = applied & B(a, x)
                key = (a, y, m)
                val = (x, m)
                if key in hist and hist[key] != val: inj = False
                hist[key] = val
    check(' 7 given the actor, the pair (final state, fired bit) fixes the before-state and whether it fired', inj)
    # 7b. (added after audit) without the actor it does not: count before-states sharing one (final state, fired bit)
    share = {}
    for a in P:
        for x in P:
            y = T(a, x); m = B(a, x)
            share.setdefault((y, m), set()).add(x)
    worst = max(len(v) for v in share.values())
    check(' 7b without the actor, up to %d before-states share one (final state, fired bit), so the actor must be known too' % worst, worst > 1)
print(('ALL PASS' if ok_all else 'SOME FAIL'))
