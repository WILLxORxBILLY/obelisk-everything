"""The Obelisk algorithm run on this pass's own results. The .obl words, as fundamental-9d56c052/DICTIONARY.md defines them:
  covers(W, q): for all i < j, W(i) = W(j) implies q(i) = q(j); returns Determined, or the least collision (i0, j0).
  force(W, w, q): scans the fibre W^-1(w) in order 0..N-1: Infeasible | ForcedFalse(i0) | ForcedTrue(j0) | Free(i0, j0),
  with least witness indices.
Cases (a `case` domain, canonical order) are the worlds the record leaves open: a start, and a law (the bare law of
decisions 1 to 4, or a one-anchor priority). The record W is what the four decisions fix: whether the law is bare.
Questions q are computed by running the process (reading I) in each world. Own code, Python 3, exact integers."""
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
def run(P, B, start, law, rounds=8):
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
    Q.setdefault('no last step', []).append(grew[-1] > 0)
    Q.setdefault('reaches every meaning', []).append(len(reached) == 15)
    Q.setdefault('equal weight on what it reaches', []).append(len({cur[x] for x in reached}) == 1)
print('cases (canonical order):')
for i, ((sn, _), (ln, _)) in enumerate(cases): print('  %2d  %-18s %s' % (i, sn, ln))
print()
print('force on the record "bare law" (decisions 1 to 4), and on "priority":')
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
ok = True
for name, q in Q.items():
    qb = [q[i] for i in bare_idx]
    res = covers(Wb, qb, len(bare_idx)); ok &= res == ('Determined',)
    print('  %-34s %s' % (name, res))
# the algorithm's own answer: which extra bit is the coarsest record for each free question (F15: the partition by q)
fam_bit = [cases[i][0][0] in ('full start', '10-member family') for i in bare_idx]
print()
print('within the bare record, covers with the bit "the start is one item per member of a closed family":')
for name in ('reaches every meaning', 'equal weight on what it reaches'):
    qb = [Q[name][i] for i in bare_idx]
    print('  %-34s %s' % (name, covers(fam_bit, qb, len(bare_idx))))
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
print('bare law, eight starts: holds every meaning | one item per member of a set closed under positive thirds | reaches every meaning | equal weight | no last step')
for r in rows: print('  %-46s %-5s %-5s %-5s %-5s %s' % r)
m = len(rows)
reach_bit = covers([r[1] for r in rows], [r[3] for r in rows], m)
fam_bit = covers([r[2] for r in rows], [r[4] for r in rows], m)
print('over the eight starts: covers(holds every meaning, reach) =', reach_bit, '; covers(family bit, equal weight) =', fam_bit)
print('no last step on every start:', all(r[5] for r in rows))
ok = force(W, 'bare', Q['no last step'], n)[0] == 'ForcedTrue' and force(W, 'bare', Q['a step happens'], n)[0] == 'ForcedTrue' \
     and reach_bit[0] == 'Collision' and fam_bit[0] == 'Collision' and all(r[5] for r in rows)
print(('PASS' if ok else 'FAIL') + ' on the bare record a step and no last step are forced (on all eight starts); reach and equal weight are free, and the'
      ' two start bits that settle them on the first five starts do not settle them in general (least collisions above): the coarsest record for'
      ' each is the question itself (F15)')
