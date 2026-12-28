"""The Obelisk algorithm run on this pass's own results. The .obl words, as fundamental-9d56c052/DICTIONARY.md defines them:
  covers(W, q): for all i < j, W(i) = W(j) implies q(i) = q(j); returns Determined, or the least collision (i0, j0).
  force(W, w, q): scans the fibre W^-1(w) in order 0..N-1: Infeasible | ForcedFalse(i0) | ForcedTrue(j0) | Free(i0, j0),
  with least witness indices.
Cases (a `case` domain, canonical order) are the worlds the record leaves open: a start, and a law (the session round
law, or a one-anchor priority). The "bare law" here is the session-built round law: every positive pair not yet
performed is performed, all in one round (S0, S1, S4 in PREMISE-LEDGER.md), under readings W, I and P1 and the premise
P2 (corrected Dec 28, audit M5-08: this said "decisions 1, 2 and 4"). It is not the register's law; the register has
none (F12, F20). So "no last step", in the sense "never stops" (still growing in round 8), is forced here because the
round law is built into every "bare" case (corrected Dec 28, audit L3-20; sense named Dec 28, audit M4b-24). The record
W says whether the law is that round law. Questions q are computed by running the process (reading I) in each world.
run() loops over ordered pairs, so each performed pair of items leaves two traces; the ledger's S3 uses one. The
verdicts are rerun with one trace per pair at the end (corrected Dec 28, audit L3-23).
(Corrected Dec 28, audit M5-13: the PASS line said that two start bits "settle" reach and equal weight on the first five
starts, but the final test did not include that, and a running flag that would have been False was overwritten. Both
settle results are now in the final test. "The coarsest record for each is the question itself (F15)" holds by
definition, not by computation, and is now a NOTE line.) Own code, Python 3, exact integers."""
def space(k):
    def B(u, v):
        s = 0
        for i in range(k):
            a, b = (u >> 2 * i) & 1, (u >> 2 * i + 1) & 1
            c, d = (v >> 2 * i) & 1, (v >> 2 * i + 1) & 1
            s ^= (a & d) ^ (b & c)
        return s
    return list(range(2 ** (2 * k))), B
def covers(W, q, n):
    # the dictionary's least collision: min {(i, j) : i < j, W(i) = W(j), q(i) != q(j)} (corrected after audit H-13)
    for i in range(n):
        for j in range(i + 1, n):
            if W[i] == W[j] and q[i] != q[j]: return ('Collision', i, j)
    return ('Determined',)
def force(W, w, q, n):
    fib = [i for i in range(n) if W[i] == w]
    if not fib: return ('Infeasible',)
    f = [i for i in fib if not q[i]]; t = [i for i in fib if q[i]]
    if not t: return ('ForcedFalse', f[0])
    if not f: return ('ForcedTrue', t[0])
    return ('Free', f[0], t[0])
def run(P, B, start, law, rounds=8, one=False):
    # one=False: two traces per performed pair (ordered pairs); one=True: one trace per pair (S3), a pair admitted
    # when the law admits it in either order
    if one: law0 = law; law = lambda u, v: u < v and (law0(u, v) or law0(v, u))
    nz = [v for v in P if v]
    prev = {x: 0 for x in nz}; cur = {x: start.count(x) for x in nz}; grew = []
    for r in range(rounds):
        nxt = dict(cur); g = 0
        for u in nz:
            for v in nz:
                if u != v and B(u, v) and law(u, v):
                    d = cur[u] * cur[v] - prev[u] * prev[v]
                    if d: nxt[u ^ v] += d; g += d
        prev, cur = cur, nxt; grew.append(g)
    return cur, grew
P, B = space(2); nz = P[1:]; w = 1
qm = lambda x: (((x & 1) & ((x >> 1) & 1)) ^ (((x >> 2) & 1) & ((x >> 3) & 1)) ^ (x & 1) ^ ((x >> 1) & 1)) & 1
fam10 = [x for x in nz if qm(x)]          # the 10-member closed family at rank 4 (edges on 5 marks)
starts = [('full start', nz), ('symplectic basis', [1, 2, 4, 8]), ('generic basis', [1, 2, 4, 9]), ('minimal two items', [1, 2]),
          ('10-member family', fam10)]
laws = [('bare law', lambda u, v: True), ('priority: both other to w', lambda u, v: B(w, u) and B(w, v)),
        ('priority: u other to w', lambda u, v: B(w, u))]
cases = [(s, l) for l in laws for s in starts]
n = len(cases)
W = ['bare' if l[0] == 'bare law' else 'priority' for s, l in cases]
Q = {}
for i, ((sn, st), (ln, law)) in enumerate(cases):
    cur, grew = run(P, B, st, law)
    reached = [x for x in nz if cur[x]]
    Q.setdefault('a step happens', []).append(grew[0] > 0)
    Q.setdefault('no last step (never stops)', []).append(grew[-1] > 0)
    Q.setdefault('reaches every meaning', []).append(len(reached) == 15)
    Q.setdefault('equal weight on what it reaches', []).append(len({cur[x] for x in reached}) == 1)
print('cases (canonical order):')
for i, ((sn, _), (ln, _)) in enumerate(cases): print('  %2d  %-18s %s' % (i, sn, ln))
print()
print('force on the record "bare law" (the session round law), and on "priority":')
for name, q in Q.items():
    print('  %-34s bare: %-24s priority: %s' % (name, force(W, 'bare', q, n), force(W, 'priority', q, n)))
print()
W2 = [(W[i], cases[i][0][0] == 'full start') for i in range(n)]
print('covers, with the record "bare law" alone and with one more bit, "the start has every meaning":')
for name, q in Q.items():
    print('  %-34s record alone: %-26s record + start bit: %s' % (name, covers(W, q, n), covers(W2, q, n)))
# within the record "bare law" only (cases 0..3): does one more bit, "the start has every meaning", determine the free questions?
bare_idx = [i for i in range(n) if W[i] == 'bare']
Wb = [cases[i][0][0] == 'full start' for i in bare_idx]
print()
print('within the bare record, covers with the start bit alone:')
start_bit5 = {}            # (corrected Dec 28, audit M5-13: a running flag here was overwritten below; now kept and tested)
for name, q in Q.items():
    qb = [q[i] for i in bare_idx]
    start_bit5[name] = res = covers(Wb, qb, len(bare_idx))
    print('  %-34s %s' % (name, res))
# which extra bit settles each free question on these five starts
fam5 = [cases[i][0][0] in ('full start', '10-member family') for i in bare_idx]
fam_bit5 = {}
print()
print('within the bare record, covers with the bit "the start is one item per member of a closed family":')
for name in ('reaches every meaning', 'equal weight on what it reaches'):
    qb = [Q[name][i] for i in bare_idx]
    fam_bit5[name] = covers(fam5, qb, len(bare_idx))
    print('  %-34s %s' % (name, fam_bit5[name]))
settle5 = start_bit5['reaches every meaning'] == ('Determined',) and fam_bit5['equal weight on what it reaches'] == ('Determined',)
# audit H-08 to H-10: do the two bits generalise beyond these five starts? Add three more bare starts.
extra = [('full start minus one meaning', nz[:-1]), ('10-member family plus one item', fam10 + [x for x in nz if x not in fam10][:1]),
         ('closed set x, y, x+y, z with z silent to them', [1, 2, 3, 4])]
rows = []
for sn, st in starts + extra:
    cur, grew = run(P, B, st, lambda u, v: True)
    reached = [x for x in nz if cur[x]]
    closed = len(set(st)) == len(st) and all(u ^ v in st for u in st for v in st if B(u, v))
    rows.append((sn, set(st) == set(nz), closed, len(reached) == 15, len({cur[x] for x in reached}) == 1, grew[-1] > 0))
print()
print('bare law, eight starts: holds every meaning | one item per member of a set closed under positive thirds | reaches every meaning | equal weight | no last step (never stops)')
for r in rows: print('  %-46s %-5s %-5s %-5s %-5s %s' % r)
m = len(rows)
reach_bit = covers([r[1] for r in rows], [r[3] for r in rows], m)
fam_bit = covers([r[2] for r in rows], [r[4] for r in rows], m)
print('over the eight starts: covers(holds every meaning, reach) =', reach_bit, '; covers(family bit, equal weight) =', fam_bit)
print('no last step (never stops: still growing in round 8) on every start:', all(r[5] for r in rows))
# audit L3-23: the same verdicts with one trace per performed pair (S3)
Q1 = {}
for i, ((sn, st), (ln, law)) in enumerate(cases):
    cur, grew = run(P, B, st, law, one=True)
    reached = [x for x in nz if cur[x]]
    Q1.setdefault('a step happens', []).append(grew[0] > 0)
    Q1.setdefault('no last step (never stops)', []).append(grew[-1] > 0)
    Q1.setdefault('reaches every meaning', []).append(len(reached) == 15)
    Q1.setdefault('equal weight on what it reaches', []).append(len({cur[x] for x in reached}) == 1)
print()
print('one trace per pair (S3): force on "bare law" and on "priority":')
same = True
for name, q in Q1.items():
    fb, fp = force(W, 'bare', q, n), force(W, 'priority', q, n)
    same &= fb[0] == force(W, 'bare', Q[name], n)[0] and fp[0] == force(W, 'priority', Q[name], n)[0]
    print('  %-34s bare: %-24s priority: %s' % (name, fb, fp))
rows1 = []
for sn, st in starts + extra:
    cur, grew = run(P, B, st, lambda u, v: True, one=True)
    reached = [x for x in nz if cur[x]]
    rows1.append((len(reached) == 15, len({cur[x] for x in reached}) == 1, grew[-1] > 0))
same &= rows1 == [(r[3], r[4], r[5]) for r in rows]
print('every verdict kind (ForcedTrue / Free) and every bare-start row the same as with two traces per pair:', same)
ok = force(W, 'bare', Q['no last step (never stops)'], n)[0] == 'ForcedTrue' and force(W, 'bare', Q['a step happens'], n)[0] == 'ForcedTrue' \
     and settle5 and reach_bit[0] == 'Collision' and fam_bit[0] == 'Collision' and all(r[5] for r in rows) and same
print('NOTE (by definition, F15; not computed): the coarsest record that settles a question is the question itself, its own'
      ' partition of the cases.')
print(('PASS' if ok else 'FAIL') + ' on the record "session round law" a step and no last step (never stops: still growing in round 8) are'
      ' forced (on all eight starts), because that law is built into every such case; reach and equal weight are free; on the'
      ' first five starts the start bit settles reach and the family bit settles equal weight, but over the eight starts neither'
      ' does (least collisions above); the verdicts are the same with one or two traces per pair')
