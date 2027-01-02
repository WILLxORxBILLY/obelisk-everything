"""What one anchor can do. A law that reads only profiles (premise P1) and may also use one extra anchor w (a priority,
which belongs to a formulation): every law built from the leaves anchored at u, v, w with other and change
(as in bare_law_check.py). Run each through the process under reading I, from one item per nonzero meaning:
every selected pair of distinct existing items is performed once and leaves a trace with profile T_u(v).
Sort the laws: which perform no positive comparison (excluded under reading W, read as a demand on a law), which stop,
which never stop, and what the ones that never stop reach. Own code, Python 3, exact integers.
(Corrected Dec 28, audit M5-08: this said "decision 4" and "decision 1", and the PASS lines said "meet decision 1";
these are readings, none forced and none adopted.)
The run is the session-built round process (PREMISE-LEDGER.md S1, S4, S5), with a selected silent pair leaving a copy
T_u(v) = v (the copy convention) unless stated. The register's free monoid permits such a run as single acts in some
order, but nothing in the register forces it (SEQUENTIAL-TRACES.md; corrected Dec 28, audit M4b-22: this said "it is not
the register's trace"). "Never stops" means "still growing in round 6".
(Corrected Dec 28, audits M4b-23 and M5-12: the fourth named set, "silent to w, not w", was tested as a subset, so any
part of it passed as named. It is now tested for equality, like the other three.)
(Added Dec 28, audit L2-42: the script now also computes, for the laws that never stop, which set of meanings is still
growing (all, all but w, the meanings other to w, or meanings silent to w other than w itself) and whether the counts per
meaning after round 6 are equal. Before, FORMULATIONS.md stated these without a check script.)"""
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
for k, silent_mode in ((1, 'copy'), (2, 'copy'), (3, 'copy'), (2, 'nothing')):
    P, B = space(k); nz = [v for v in P if v]; w = 1
    pairs = [(u, v) for u in P for v in P]
    tt = lambda f: sum(f(u, v) << i for i, (u, v) in enumerate(pairs))
    leaves = [tt(lambda u, v: B(u, u)), tt(lambda u, v: B(u, v)), tt(lambda u, v: B(v, u)), tt(lambda u, v: B(v, v)),
              tt(lambda u, v: B(w, u)), tt(lambda u, v: B(w, v))]
    laws = closure(leaves)
    T = lambda a, x: x ^ (a if B(a, x) else 0)
    sel = lambda L, u, v: (L >> pairs.index((u, v))) & 1
    out = {'no positive': 0, 'stops': 0, 'never stops': 0}
    reach_sizes = {}; stop_rounds = {}; stopper_ok = True; kinds = {}; unequal = 0
    for L in laws:
        if not any(sel(L, u, v) and B(u, v) for u in nz for v in nz):
            out['no positive'] += 1; continue
        prev = {x: 0 for x in nz}; cur = {x: 1 for x in nz}; grew = []
        for r in range(6):
            nxt = dict(cur); new_total = 0
            for u in nz:
                for v in nz:
                    if not sel(L, u, v): continue
                    now = cur[u] * cur[v] - (cur[u] if u == v else 0)
                    before = prev[u] * prev[v] - (prev[u] if u == v else 0)
                    if now - before:
                        if silent_mode == 'nothing' and not B(u, v): continue   # a silent pair produces nothing
                        nxt[T(u, v)] += now - before; new_total += now - before
            prev, cur = cur, nxt; grew.append(new_total)
        if grew[-1] == 0:
            out['stops'] += 1
            Dl = tt(lambda u, v: B(u, v)); Wu = tt(lambda u, v: B(w, u)); Wv = tt(lambda u, v: B(w, v))
            pos_part = L & Dl
            stopper_ok = stopper_ok and pos_part == (Dl & Wu & Wv)
            last = max(i for i, g in enumerate(grew) if g) + 1 if any(grew) else 0
            stop_rounds[last] = stop_rounds.get(last, 0) + 1
        else:
            out['never stops'] += 1
            grow_set = frozenset(x for x in nz if cur[x] > prev[x])
            reach_sizes[len(grow_set)] = reach_sizes.get(len(grow_set), 0) + 1
            if grow_set == set(nz): kind = 'all'
            elif grow_set == set(nz) - {w}: kind = 'all but w'
            elif grow_set == {x for x in nz if B(w, x)}: kind = 'other to w'
            elif grow_set == {x for x in nz if not B(w, x) and x != w}: kind = 'silent to w, not w'
            else: kind = 'unnamed'
            kinds[(kind, len(grow_set))] = kinds.get((kind, len(grow_set)), 0) + 1
            unequal += len({cur[x] for x in nz}) > 1
    print('[silent pairs: %s] ' % ('leave a copy T_u(v) = v' if silent_mode == 'copy' else 'produce nothing'), end='')
    print('N = %d: %d laws with one anchor; %s; the ones that stop do so after rounds %s; the ones that never stop keep growing in %s meanings'
          % (len(P), len(laws), out, dict(sorted(stop_rounds.items())), dict(sorted(reach_sizes.items()))))
    check(' N = %d (%s): some anchored laws that select a positive pair stop, and some never stop' % (len(P), silent_mode), out['stops'] > 0 and out['never stops'] > 0)
    check(' N = %d (%s): the set still growing in round 6 is, for every law that never stops, one of the named sets: %s'
          % (len(P), silent_mode, dict(sorted(kinds.items()))), not any(kd == 'unnamed' for kd, _ in kinds))
    print('      N = %d (%s): %d of the %d laws that never stop have unequal counts over the %d nonzero meanings after round 6'
          % (len(P), silent_mode, unequal, out['never stops'], len(nz)))
    if silent_mode == 'copy':
        check(' N = %d: every law that stops performs, among positive pairs, exactly those with both items other to the anchor (what they produce is silent to the anchor)' % len(P), stopper_ok)
print('ALL PASS' if ok else 'SOME FAIL')
