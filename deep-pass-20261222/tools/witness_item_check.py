"""Do kept witnesses count as new items? Exhaustive on the V6 binary alternating space, N = 4 and 16.
Own code, plain Python 3. A witness is a turn T_a on x plus the kept fired bit m = B(a,x) (if the turn was applied).
As an item (F1: specified by its relationships; F13: meaning = profile), the witness is what it shows each probe p:
the change in p's reading, B(p, x) + B(p, T_a x).
Corrected Dec 28 (audit L1-16, L1-17): checks 2 and 3 used to start from every element of V, so they could not fail.
They now start from smaller item sets, where a new profile could appear, and a contrast run (closing under produce,
x + y) shows the same test does find new profiles. Check 6 is a bound by construction and is now printed as NOTE, not
PASS. Check 7 used to test a ^ a == 0; it now tests the parity rule on witness profiles for every actor and two targets."""
from itertools import product, combinations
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
    ok_all &= cond; print(('PASS ' if cond else 'FAIL ') + name)
for k in (1, 2):
    P, B = space(k); N = len(P)
    T = lambda a, x: x ^ (a if B(a, x) else 0)
    prof = lambda v: tuple(B(p, v) for p in P)
    print('N =', N)
    # 1. the witness's profile is the profile of the actor (fired) or of zero (not fired)
    c1 = all(tuple(B(p, x) ^ B(p, T(a, x)) for p in P) == prof(a if B(a, x) else 0) for a in P for x in P)
    check(' 1 a kept witness shows each probe exactly what its actor shows (or nothing, if the turn did not fire)', c1)
    # 2. start from smaller item sets S (not closed under XOR), close under witnesses three rounds,
    #    and test that no profile outside S and zero appears. Contrast: closing under produce does add profiles.
    if N == 4:
        starts = [set(c) for r in range(1, N + 1) for c in combinations(P, r)]
    else:
        starts = [set(c) for r in (2, 3) for c in combinations([v for v in P if v], r)]
    def close(S, op):
        cur = set(S)
        for r in range(3):
            cur = cur | {op(a, x) for a in cur for x in cur}
        return cur
    wit = lambda a, x: x ^ T(a, x)                                 # the witness item, as a vector
    prod_ = lambda x, y: (x ^ y) if B(x, y) else 0                 # .obl produce, F(x,y) = B(x,y)(x + y)
    ok2 = all({prof(v) for v in close(S, wit)} <= {prof(v) for v in S | {0}} for S in starts)
    grew = sum(1 for S in starts if not {prof(v) for v in close(S, prod_)} <= {prof(v) for v in S | {0}})
    check(' 2 from %d smaller start sets, closing under witnesses three rounds adds no profile outside the start set and zero'
          ' (contrast: closing under produce adds new profiles from %d of them)' % (len(starts), grew), ok2 and grew > 0)
    # 3. so the positive comparisons among items stay the same; under produce they grow
    npos = lambda C: sum(B(u, v) for u, v in combinations(sorted(C), 2))
    ok3 = all(npos(close(S, wit)) == npos(S) for S in starts)
    grew3 = sum(1 for S in starts if npos(close(S, prod_)) > npos(S))
    check(' 3 from the same start sets, the positive comparisons among items do not change after witnesses are added'
          ' (contrast: under produce they grow from %d of them)' % grew3, ok3 and grew3 > 0)
    pos = npos(P)
    print('    (with every element of V as an item, as in the earlier version: %d positive comparisons; nothing can be added inside V)' % pos)
    # 4. the fired bit is new relative to the final state, not relative to actor and before-state
    c4 = all(B(a, x) == (1 if T(a, x) != x else 0) for a in P for x in P)
    check(' 4 the fired bit is fixed by actor and before-state (it is B(a,x)); it is new only against the final state', c4)
    # 5. traces do grow: distinct sequences of turns (actors), while their witnesses' profiles stay inside the N profiles
    seqs = {()}
    for L in range(1, 4):
        seqs = {s + (a,) for s in seqs for a in P if a}
        print('    turn sequences of length %d: %d distinct traces; profiles of their witnesses: at most %d' % (L, len(seqs), N))
    # 6. F22: traces merged by identical futures. State = current point; actions = turns by nonzero actors;
    #    view = reading of one fixed nonzero probe. Count classes of traces up to length 3, futures up to length 3.
    p0 = 1; start = 0b10 if N > 1 else 0
    acts = [a for a in P if a]
    def run(x, s):
        out = []
        for a in s:
            x = T(a, x); out.append(B(p0, x))
        return x, tuple(out)
    futs = [()]
    for L in range(1, 4):
        futs += [f + (a,) for f in futs if len(f) == L - 1 for a in acts]
    hs = [()]
    for L in range(1, 4):
        hs += [h + (a,) for h in hs if len(h) == L - 1 for a in acts]
    cls = {tuple(run(run(start, h)[0], f)[1] for f in futs) for h in hs}
    print('NOTE  6 (not a test: a deterministic machine with N states, a supplied view and a supplied start has at most N'
          ' F22 states by construction) F22 merges the %d traces into %d states (N = %d)' % (len(hs), len(cls), N))
    # 7. profiles combine by XOR: two witnesses of the same actor a (on targets x and y) combine to the profile of a
    #    if exactly one of the two turns fired, and to zero otherwise. Only the parity of firings survives.
    xorp = lambda u, v: tuple(i ^ j for i, j in zip(u, v))
    c7 = all(xorp(prof(wit(a, x)), prof(wit(a, y))) == prof(a if B(a, x) ^ B(a, y) else 0)
             for a in P for x in P for y in P)
    check(' 7 two witnesses of the same actor combine by XOR to the actor (one fired) or to zero (both or neither fired): only parity survives', c7)
print('ALL PASS' if ok_all else 'SOME FAIL')
