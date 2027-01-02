"""Forcing everything, with no adopted law (Dec 28; rewritten Dec 28 after audits M1, M2 and M5).
Billy: "force everything with math and logic there are no adopted laws". Used by open-questions/NO-ADOPTED-LAW.md.
Nothing here is adopted. Each part computes what it says, on every labelled comparison table with an edge.
1. The act forms. The 16 rules F(x, y) that output 0, x, y or x+y, depending on whether x and y compare positively.
   Filters, on every table of 2 to 4 items and all vectors: symmetric; alternating; Jacobi; not zero. And F18's laws,
   with the first argument as the target and the second as the actor: reversible in the target (applied twice it
   gives the target back), B preserved, not the identity.
2. The turn as an act. F19's crossing identity T_a T_x = T_{T_a(x)} T_a, and whether two turns fail to commute.
   That an active turn gives x + a, the same vector as produce(a, x), is the definition. It is not checked.
3. Execution. For each start (2 to 5 items, 1,094 starts) the fibre holds two models with the same menu (the
   positive pairs): the static model, with no occurrence (the empty trace), and the machine of part 4.
   The question "a step happens" is answered in each, and force (.obl word 20) is taken over the two.
4. The machine, a supplied law (not forced): any produce on a positively comparing pair of present items, each act
   leaving a new item. Two readings of the new item: it may act later (enlistment), or it is kept and never acts
   (only start items act). Two readings of repeats: allowed, or each pair once. Every run of length L is generated
   in lexicographic order of its acts, and force is taken per start. A run with no admitted act stops there.
   Also checked: the step of the proof that (i, i + j) is positive after an act on (i, j); one run that reaches the
   positive closure; the meanings reachable without enlistment; the queries of the row space (F4) that no run makes.
Own code, Python 3."""
import itertools, sys
from collections import Counter
L = int(sys.argv[1]) if len(sys.argv) > 1 else 3
par = lambda v: bin(v).count('1') & 1

def tables(nmin, nmax):
    for n in range(nmin, nmax + 1):
        E = list(itertools.combinations(range(n), 2))
        for m in range(1, 1 << len(E)):
            adj = [0] * n
            for k, (a, b) in enumerate(E):
                if m >> k & 1: adj[a] |= 1 << b; adj[b] |= 1 << a
            yield n, adj
def form(n, adj):
    R = [0] * (1 << n)  # profile (meaning) of every vector
    for c in range(1, 1 << n):
        low = c & -c; R[c] = R[c ^ low] ^ adj[low.bit_length() - 1]
    return R, (lambda c, d: par(R[c] & d))
def verdict(answers):
    return 'Free' if True in answers and False in answers else 'ForcedTrue' if True in answers else 'ForcedFalse' if answers else 'Infeasible'

# 1. The act forms
OPT = ('0', 'x', 'y', 'x+y')
val = lambda o, x, y: 0 if o == '0' else x if o == 'x' else y if o == 'y' else x ^ y
RULES = [(c0, c1) for c0 in OPT for c1 in OPT]  # (output if silent, output if positive)
P = {r: dict(sym=True, alt=True, jac=True, nonzero=False, inv=True, presB=True, nonid=False) for r in RULES}
for n, adj in tables(2, 4):
    R, B = form(n, adj); V = range(1 << n)
    Bt = [[B(x, y) for y in V] for x in V]
    for r in RULES:
        p = P[r]; F = [[val(r[1] if Bt[x][y] else r[0], x, y) for y in V] for x in V]
        if p['sym'] and any(F[x][y] != F[y][x] for x in V for y in V): p['sym'] = False
        if p['alt'] and any(F[x][x] for x in V): p['alt'] = False
        if p['jac'] and any(F[x][F[y][z]] ^ F[y][F[z][x]] ^ F[z][F[x][y]] for x in V for y in V for z in V): p['jac'] = False
        if not p['nonzero'] and any(F[x][y] for x in V for y in V): p['nonzero'] = True
        if p['inv'] and any(F[F[x][a]][a] != x for x in V for a in V): p['inv'] = False
        if p['presB'] and any(Bt[F[x][a]][F[z][a]] != Bt[x][z] for a in V for x in V for z in V): p['presB'] = False
        if not p['nonid'] and any(F[x][a] != x for x in V for a in V): p['nonid'] = True
sel = lambda *keys: [r for r in RULES if all(P[r][k] for k in keys)]
PRODUCE, TURN = ('0', 'x+y'), ('x', 'x+y')
s1, s2, s3, s4 = sel('sym'), sel('sym', 'alt'), sel('sym', 'alt', 'jac'), sel('sym', 'alt', 'jac', 'nonzero')
jz, noj, f18 = sel('jac', 'nonzero'), sel('sym', 'alt', 'nonzero'), sel('inv', 'presB', 'nonid')
print('rules F(x,y) = (output if silent, output if positive), every table of 2 to 4 items, all vectors:')
print('   16 -> symmetric %d -> alternating %d -> Jacobi %d -> not zero %d: %s' % (len(s1), len(s2), len(s3), len(s4), s4))
print('   Jacobi and not zero alone, with no symmetry and no alternation filter: %s' % jz)
print('   symmetric, alternating and not zero, without Jacobi: %d rules: %s' % (len(noj), noj))
print("   F18's laws (target first: reversible in the target, B preserved, not the identity): %s" % f18)
ok1 = s4 == [PRODUCE] and jz == [PRODUCE] and len(noj) == 3 and f18 == [TURN]

# 2. The turn as an act
cross_ok = True; noncomm = 0; ntab = 0; example = None
for n, adj in tables(2, 4):
    R, B = form(n, adj); V = range(1 << n); ntab += 1
    T = lambda a, x: x ^ a if B(a, x) else x
    for a in V:
        for x in V:
            tax = T(a, x)
            if any(T(a, T(x, y)) != T(tax, T(a, y)) for y in V): cross_ok = False
    w = next(((a, c, x) for a in V for c in V for x in V if T(a, T(c, x)) != T(c, T(a, x))), None)
    if w:
        noncomm += 1
        if example is None: example = (n, adj, w, T(w[0], T(w[1], w[2])), T(w[1], T(w[0], w[2])))
print("F19's crossing identity T_a T_x = T_{T_a(x)} T_a, every table of 2 to 4 items, all vectors: %s" % cross_ok)
print('two turns that do not commute (T_a T_c x != T_c T_a x) exist on %d of %d tables; least example: %d items, rows %s, (a, c, x) = %s, %d != %d'
      % ((noncomm, ntab) + example))
ok2 = cross_ok and noncomm == ntab

# 3 and 4
def closure(n, R, B):
    reps = {}
    for i in range(n): reps.setdefault(R[1 << i], 1 << i)
    while True:
        new = {}
        for p, c in reps.items():
            for q, d in reps.items():
                if B(c, d) and (p ^ q) not in reps: new.setdefault(p ^ q, c ^ d)
        if not new: return set(reps)
        reps.update(new)
def runs(n, B, enlist, once):
    """every run of L acts, or shorter if it reaches a configuration with no admitted act"""
    def admitted(items, done):
        m = len(items) if enlist else n
        return [(i, j) for i in range(m) for j in range(i + 1, m) if B(items[i], items[j]) and (i, j) not in done]
    def rec(items, seq, done):
        acts = admitted(items, done)
        if len(seq) == L or not acts:
            yield items, seq, not acts; return
        for i, j in acts:
            yield from rec(items + [items[i] ^ items[j]], seq + [(i, j)], done | {(i, j)} if once else done)
    yield from rec([1 << i for i in range(n)], [], frozenset())
Q = ['every configuration has an admitted act', 'some pair is performed twice', 'every starting positive pair is performed',
     'every meaning of the closure is reached', 'the last act makes a new meaning', 'the first act is the least positive pair']
MODES = [('derived items act, repeats allowed (the machine)', True, False), ('only start items act, repeats allowed', False, False),
         ('derived items act, each pair once', True, True), ('only start items act, each pair once', False, True)]
tally = {md[0]: {q: Counter() for q in Q} for md in MODES}
step_free = Counter(); lemma_ok = True; reach_ok = True; newhist = Counter(); noenl_reach = 0; noenl_maxnew = 0; noenl_miss = Counter()
rowspace_bigger = 0; once_noenl_stop = True; minimal = None; N = 0
for n, adj in tables(2, 5):
    N += 1; R, B = form(n, adj); clos = closure(n, R, B); start = [1 << i for i in range(n)]
    smean = {R[c] for c in start}
    spos = [(i, j) for i in range(n) for j in range(i + 1, n) if B(start[i], start[j])]
    # 3. execution: the static model (same menu, no occurrence) and the machine (an admitted act is performed)
    menu = spos
    static_trace, machine_trace = [], menu[:1]
    step_free[verdict([len(static_trace) > 0, len(machine_trace) > 0])] += 1
    if n == 2: wit = (static_trace, machine_trace)
    # one run that reaches the closure (derived items act): the first act that makes a new meaning, until none does
    items = list(start); means = set(smean)
    while True:
        act = next(((i, j) for i in range(len(items)) for j in range(i + 1, len(items)) if B(items[i], items[j]) and R[items[i] ^ items[j]] not in means), None)
        if act is None: break
        items.append(items[act[0]] ^ items[act[1]]); means.add(R[items[-1]])
    reach_ok &= means == clos; newhist[len(clos - smean)] += 1
    # without enlistment, the reachable meanings are the start meanings and the sums of starting positive pairs
    reach0 = smean | {R[start[i] ^ start[j]] for i, j in spos}
    noenl_reach += reach0 >= clos; noenl_maxnew = max(noenl_maxnew, len(reach0 - smean)); noenl_miss[len(clos - reach0)] += 1
    rowspace_bigger += len({R[c] for c in range(1 << n)} - {0} - clos) > 0
    # each pair once, only start items act: every run stops, and when? (the admitted set depends only on what is done)
    frontier = {frozenset()}; stops = set()
    while frontier:
        nxt = set()
        for done in frontier:
            acts = [p for p in spos if p not in done]
            if not acts: stops.add(len(done))
            for p in acts: nxt.add(done | {p})
        frontier = nxt
    once_noenl_stop &= stops == {len(spos)}
    for name, enlist, once in MODES:
        lt = {q: None for q in Q}; lf = {q: None for q in Q}
        for k, (items, seq, stuck) in enumerate(runs(n, B, enlist, once)):
            if enlist:
                for s, (i, j) in enumerate(seq):
                    if not B(items[i], items[n + s]): lemma_ok = False
            m0 = {R[c] for c in items[:-1]}
            ans = [not stuck, len(set(seq)) < len(seq), all(p in seq for p in spos), {R[c] for c in items} >= clos,
                   len(seq) > 0 and R[items[-1]] not in m0, len(seq) > 0 and seq[0] == spos[0]]
            for q, a in zip(Q, ans):
                if a and lt[q] is None: lt[q] = tuple(seq)
                if not a and lf[q] is None: lf[q] = tuple(seq)
        for q in Q:
            tally[name][q][verdict([True] * (lt[q] is not None) + [False] * (lf[q] is not None))] += 1
        if n == 2 and enlist and not once: minimal = (lt, lf)
print('execution, over the static model (no occurrence) and the machine (same menu), %d starts:' % N)
print('   a step happens                               %s' % dict(step_free))
print("   F2's minimal pair, witnesses (no / yes): %s / %s" % wit)
print('one run reaches every meaning of the positive closure (derived items act), every start: %s' % reach_ok)
print('new meanings in the positive closure (starts by count): %s' % dict(sorted(newhist.items())))
print('without enlistment, the meanings reached are the start meanings and the sums of starting positive pairs:')
print('   they cover the whole positive closure in %d of %d starts; at most %d new meanings' % (noenl_reach, N, noenl_maxnew))
print('   closure meanings that no run makes (starts by count): %s' % dict(sorted(noenl_miss.items())))
print('nonzero queries of the row space (F4) outside the positive closure, made by no run: in %d of %d starts' % (rowspace_bigger, N))
print('after every act (i, j) in every run below with derived items acting, the pair (i, i + j) is positive: %s' % lemma_ok)
print('only start items act, each pair once: every run stops after exactly its starting positive pairs, in every start: %s' % once_noenl_stop)
for name, enlist, once in MODES:
    print('force over every run of length %d (shorter if stuck), %s (verdict: number of starts):' % (L, name))
    for q in Q: print('   %-45s %s' % (q, dict(tally[name][q])))
lt, lf = minimal
print("F2's minimal pair (items 0 and 1), derived items act, repeats allowed: least witness runs (true / false):")
for q in Q: print('   %-45s %s / %s' % (q, lt[q] if lt[q] is not None else '-', lf[q] if lf[q] is not None else '-'))
M = MODES
ok3 = step_free == Counter({'Free': N})
ok4 = (tally[M[0][0]][Q[0]] == Counter({'ForcedTrue': N}) and lemma_ok and reach_ok and tally[M[0][0]][Q[1]] == Counter({'Free': N})
       and tally[M[2][0]][Q[0]] == Counter({'ForcedTrue': N}))
ok5 = tally[M[1][0]][Q[0]] == Counter({'ForcedTrue': N}) and once_noenl_stop
print(('PASS' if ok1 and ok2 and ok3 and ok4 and ok5 else 'FAIL') +
      ' of the 16 rules, produce is the one Jacobi, nonzero rule (symmetric and alternating remove nothing more), 3 rules remain'
      " without Jacobi, and F18's laws pick the turn alone; F19's identity holds and two turns fail to commute on every table;"
      ' "a step happens" is Free in every start (static model: the empty trace; machine: one act); with derived items acting,'
      ' no run of %d acts reaches a dead end (repeats allowed or each pair once), (i, i + j) is positive after every act,'
      ' "some pair is performed twice" is Free in every start, and one run reaches the whole positive closure; with only'
      ' start items acting, repeats keep an act admitted, and with each pair once every run stops after its starting pairs' % L)
