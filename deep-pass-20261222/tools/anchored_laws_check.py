"""What one anchor can do. A law that reads profiles only (decision 4) and may also use one extra anchor w (a priority,
which belongs to a formulation): every law built from the leaves anchored at u, v, w with other and change
(as in bare_law_check.py). Run each through the process under reading I, from one item per nonzero meaning:
every selected pair of distinct existing items is performed once and leaves a trace with profile T_u(v).
Sort the laws: which perform no positive comparison (excluded by decision 1), which stop, which never stop, and what
the ones that never stop reach. Own code, Python 3, exact integers."""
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
    reach_sizes = {}; stop_rounds = {}; stopper_ok = True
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
    print('[silent pairs: %s] ' % ('leave a copy T_u(v) = v' if silent_mode == 'copy' else 'produce nothing'), end='')
    print('N = %d: %d laws with one anchor; %s; the ones that stop do so after rounds %s; the ones that never stop keep growing in %s meanings'
          % (len(P), len(laws), out, dict(sorted(stop_rounds.items())), dict(sorted(reach_sizes.items()))))
    check(' N = %d (%s): some anchored laws meet decision 1 and stop, and some never stop' % (len(P), silent_mode), out['stops'] > 0 and out['never stops'] > 0)
    if silent_mode == 'copy':
        check(' N = %d: every law that stops performs, among positive pairs, exactly those with both items other to the anchor (what they produce is silent to the anchor)' % len(P), stopper_ok)
print('ALL PASS' if ok else 'SOME FAIL')
