"""Do kept witnesses count as new items? Exhaustive on the V6 binary alternating space, N = 4 and 16.
Own code, plain Python 3. A witness is a turn T_a on x plus the kept fired bit m = B(a,x) (if the turn was applied).
As an item (F1: specified by its relationships; F13: meaning = profile), the witness is what it shows each probe p:
the change in p's reading, B(p, x) + B(p, T_a x)."""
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
    ok_all &= cond; print(('PASS ' if cond else 'FAIL ') + name)
for k in (1, 2):
    P, B = space(k); N = len(P)
    T = lambda a, x: x ^ (a if B(a, x) else 0)
    prof = lambda v: tuple(B(p, v) for p in P)
    print('N =', N)
    # 1. the witness's profile is the profile of the actor (fired) or of zero (not fired)
    c1 = all(tuple(B(p, x) ^ B(p, T(a, x)) for p in P) == prof(a if B(a, x) else 0) for a in P for x in P)
    check(' 1 a kept witness shows each probe exactly what its actor shows (or nothing, if the turn did not fire)', c1)
    # 2. so the witnesses add no new profile: the set of item profiles stays N, round after round
    items = {prof(v) for v in P}
    rounds = []
    cur = set(P)
    for r in range(3):
        new = {(x ^ T(a, x)) for a in cur for x in cur}          # witness items, as vectors
        cur = cur | new
        rounds.append(len({prof(v) for v in cur}))
    check(' 2 (follows from check 1 and closure of V; not an independent test) closing under witnesses three times adds no new item: profiles stay %d, %s' % (N, rounds), rounds == [N, N, N])
    # 3. so the positive comparisons among items stay the same set (3 at N=4, 60 at N=16)
    pos = sum(B(u, v) for u in P for v in P if u < v)
    check(' 3 (follows from check 2; not an independent test) the positive comparisons among items stay %d after witnesses are added' % pos,
          sum(B(u, v) for u in cur for v in cur if u < v) == pos)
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
    check(' 6 (one view and one start state, chosen in the code) F22 merges the %d traces into %d states (at most N = %d): the merged record does not grow' % (len(hs), len(cls), N), len(cls) <= N)
    # 7. the register's operation on profiles cancels repeats: two identical witnesses combine to nothing
    check(' 7 (algebra: a + a = 0, not a test) two witnesses of the same actor combine by XOR to zero: only their parity survives', all((a ^ a) == 0 for a in P))
print('ALL PASS' if ok_all else 'SOME FAIL')
