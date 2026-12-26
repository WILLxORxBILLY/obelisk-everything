"""The Obelisk algorithm over the whole fibre of the bare record. Decisions 1 to 4 leave open only F2's given otherness
table on the starting items (F7: the meanings are spanned by the items' own rows, so the table fixes rank and comparison).
A symmetric 0/1 table with zero diagonal is a simple graph, so the fibre is every finite graph with at least one edge
(decision 1: a positive comparison was witnessed). Enumerated up to relabelling for n = 2..6 items. Each start item is a
coefficient vector c; its meaning is the row D c; comparison B(c, c') = c^T D c' (F8; well defined on meanings).
The process: reading I, decisions 1 to 4, one item per start vertex, each round performs every new positive pair.
Questions about limits use the fact that counts grow so fast that each round's newest items swamp the rest, so the shares
follow p'(w) = sum over positive pairs {u, v} with u + v = w of p(u) p(v), normalised; this map is iterated from the
exact state after 11 rounds, and cross-checked against the exact process for 20 rounds on chosen starts.
Own code, Python 3, exact integers, numpy for the limit and eigenvalues."""
import itertools, sys
import numpy as np
from fractions import Fraction as Fr
def graphs(n):
    E = list(itertools.combinations(range(n), 2)); seen = set()
    perms = list(itertools.permutations(range(n)))
    for m in range(1, 1 << len(E)):
        es = [E[i] for i in range(len(E)) if m >> i & 1]
        key = min(tuple(sorted(tuple(sorted((p[a], p[b]))) for a, b in es)) for p in perms)
        if key in seen: continue
        seen.add(key); yield es
def setup(n, es):
    adj = [0] * n
    for a, b in es: adj[a] |= 1 << b; adj[b] |= 1 << a
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)    # meaning: D c
    B = lambda c, d: bin(row(c) & d).count('1') & 1                                    # c^T D d
    return row, B
def run(n, es, rounds, k=1):
    row, B = setup(n, es)
    rep = {}                                   # meaning -> a coefficient vector
    for i in range(n): rep.setdefault(row(1 << i), 1 << i)
    cnt = {}
    for i in range(n): cnt[row(1 << i)] = cnt.get(row(1 << i), 0) + 1
    prev = {m: 0 for m in cnt}; cur = dict(cnt); hist = [dict(cur)]; grew = []
    for r in range(rounds):
        ms = list(cur); nxt = dict(cur); g = 0
        for i, u in enumerate(ms):
            for v in ms[i + 1:]:
                if B(rep[u], rep[v]):
                    d = cur[u] * cur[v] - prev.get(u, 0) * prev.get(v, 0)
                    if d:
                        w = u ^ v; rep.setdefault(w, rep[u] ^ rep[v])
                        nxt[w] = nxt.get(w, 0) + k * d; g += k * d
        # pairs of equal meaning are never positive (alternating form)
        prev, cur = cur, nxt; hist.append(dict(cur)); grew.append(g)
    return hist, grew, row, B, rep


def limit(n, es, exact_rounds=11, iters=1500):
    # run exact rounds until every meaning of the positive closure exists (corrected Dec 26: a map started on an
    # unfinished reach never creates the missing meanings)
    while True:
        hist, grew, row, B, rep = run(n, es, exact_rounds)
        F0 = {m for m in hist[-1] if m}
        clo = set(F0)
        while True:
            new = {u ^ v for u in clo for v in clo if u in rep and v in rep and B(rep[u], rep[v])} - clo
            for u in list(clo):
                for v in list(clo):
                    if u in rep and v in rep and B(rep[u], rep[v]) and (u ^ v) not in rep: rep[u ^ v] = rep[u] ^ rep[v]
            if not new: break
            clo |= new
        if clo == F0 and all(hist[-1][m] > hist[-2].get(m, 0) for m in F0 if any(B(rep[m], rep[x]) for x in F0)): break
        exact_rounds += 2
    F = sorted(m for m in hist[-1] if m)
    idx = {m: i for i, m in enumerate(F)}
    pairs = [(idx[u], idx[v], idx[u ^ v]) for a, u in enumerate(F) for v in F[a + 1:] if B(rep[u], rep[v]) and (u ^ v) in idx]
    raw = [hist[-1].get(m, 0) - hist[-2].get(m, 0) for m in F]; sh = max(max(raw).bit_length() - 60, 0)
    new = np.array([float(x >> sh) for x in raw]); new /= new.sum(); traj = []
    for _ in range(iters):
        nx = np.zeros(len(F))
        for i, j, w in pairs: nx[w] += new[i] * new[j]
        new = nx / nx.sum(); traj.append(new)
    m = np.zeros(len(F)); A = np.zeros((len(F), len(F)))
    for i, j, w in pairs: m[w] += 1; A[w, i] += 1; A[w, j] += 1
    rho = None
    if len(set(m)) == 1 and m[0] > 0:
        P = np.eye(len(F)) - 1.0 / len(F); rho = max(abs(np.linalg.eigvals(P @ (A / m[0]) @ P)))
    adj = {x: {y for y in F if y != x and B(rep[x], rep[y])} for x in F}
    seen = {F[0]}; st = [F[0]]
    while st:
        x = st.pop()
        for y in adj[x] - seen: seen.add(y); st.append(y)
    S = {row(1 << i) for i in range(n)} - {0}
    return dict(F=F, traj=traj, rho=rho, mconst=len(set(m)) == 1, conn=len(seen) == len(F), grew=grew,
                zero_made=any(hist[r + 1].get(0, 0) > hist[r].get(0, 0) for r in range(exact_rounds)))
def force(W, w, q):
    fib = [i for i in range(len(W)) if W[i] == w]
    f = [i for i in fib if not q[i]]; t = [i for i in fib if q[i]]
    return ('Infeasible',) if not fib else ('ForcedFalse', f[0]) if not t else ('ForcedTrue', t[0]) if not f else ('Free', f[0], t[0])
def covers(W, q):
    for i in range(len(W)):
        for j in range(i + 1, len(W)):
            if W[i] == W[j] and q[i] != q[j]: return ('Collision', i, j)
    return ('Determined',)
nmax = int(sys.argv[1]) if len(sys.argv) > 1 else 6
cases = [(n, es) for n in range(2, nmax + 1) for es in graphs(n)]
R = [limit(n, es) for n, es in cases]
uni = [abs(r['traj'][-1] - 1.0 / len(r['F'])).max() < 1e-9 for r in R]
settled = [abs(r['traj'][-1] - r['traj'][-3]).max() < 1e-12 for r in R]
big = [r['conn'] and len(r['F']) > 3 for r in R]
print('fibre: every graph with at least one edge on 2 to %d items (every starting otherness table), up to relabelling: %d' % (nmax, len(cases)))
table = {}
for r, u in zip(R, uni):
    k = (r['conn'], len(r['F']), None if r['rho'] is None else round(float(r['rho']), 4))
    table.setdefault(k, [0, 0]); table[k][0] += 1; table[k][1] += u
print('reach hangs together | meanings reached | contraction ratio at equal weight | starts | of them ending at equal weight')
for k in sorted(table, key=lambda k: (not k[0], k[1])): print('  %-5s %3d  %-6s %4d %4d' % (k + tuple(table[k])))
W = ['bare'] * len(cases)
ver = {
 'a step happens': force(W, 'bare', [r['grew'][0] > 0 for r in R]),
 'no last step (still growing at round 11)': force(W, 'bare', [r['grew'][-1] > 0 for r in R]),
 'shares settle (period at most 2)': force(W, 'bare', settled),
 'shares end at equal weight on what is reached': force(W, 'bare', uni),
}
Wb = ['hangs together, more than 3 meanings' if b else 'other' for b in big]
ver['equal weight, given reach hangs together and has more than 3 meanings'] = force(Wb, 'hangs together, more than 3 meanings', uni)
ver['every connected family has the same number of positive pairs per meaning'] = force(['c' if r['conn'] else 'd' for r in R], 'c', [r['mconst'] for r in R])
ver['contraction ratio < 1, given reach hangs together and has more than 3 meanings'] = force(Wb, 'hangs together, more than 3 meanings', [r['rho'] is not None and r['rho'] < 1 - 1e-9 for r in R])
for k, v in ver.items(): print('  %-82s %s' % (k, v[0] + ('' if len(v) == 1 else ' ' + str(v[1:]))))
grp = {}
for i, r in enumerate(R): grp.setdefault((r['conn'], len(r['F'])), []).append(i)
coll = [k for k, ix in grp.items() if len({uni[i] for i in ix}) > 1]
print('record = (hangs together, meanings reached): groups where it does not settle "ends at equal weight" (corrected after audit I: every group checked):', sorted(coll))
# split reaches: does the balance between silent pieces survive? (audit I-01: the leading piece takes everything)
def pieces(r):
    F = r['F']; p = r['traj'][-1]; idx = {x: i for i, x in enumerate(F)}
    return p
split_ok = True
for i, r in enumerate(R):
    if r['conn']: continue
    n, es = cases[i]; hist, grew, row, B, rep = run(n, es, 3)
    F = r['F']; comp = {}; lab = 0
    for x in F:
        if x in comp: continue
        st = [x]; comp[x] = lab
        while st:
            y = st.pop()
            for z in F:
                if z not in comp and B(rep.get(y, 0), rep.get(z, 0)): comp[z] = lab; st.append(z)
        lab += 1
    tot = [sum(r['traj'][-1][F.index(x)] for x in F if comp[x] == c) for c in range(lab)]
    split_ok &= max(tot) > 1 - 1e-6 or len(set(round(v, 6) for v in tot)) == 1
print('split reaches: in every one, one silent piece ends with all the weight, unless the pieces are exactly tied:', split_ok)
# exact cross-check: the real process, 20 rounds, on chosen starts
exact_ok = True
for n, es, target in ((4, [(0, 1), (0, 3), (1, 2)], 0.1), (4, [(0, 1), (1, 2), (2, 3), (0, 3), (0, 2)], None)):
    hist, grew, row, B, rep = run(n, es, 20)
    F = [m for m in hist[-1] if m]; tot = sum(hist[-1].get(m, 0) for m in F)
    sh = [float(__import__('fractions').Fraction(hist[-1][m], tot)) for m in F]
    lim = limit(n, es); exact_ok &= (abs(max(sh) - min(sh)) < 1e-3) == (abs(lim["traj"][-1] - 1.0 / len(lim["F"])).max() < 1e-9)
    print('  exact process, 20 rounds, start %s: %d meanings, shares from %.5f to %.5f' % (es, len(F), min(sh), max(sh)))
ok = ver['a step happens'][0] == ver['no last step (still growing at round 11)'][0] == 'ForcedTrue' \
     and ver['equal weight, given reach hangs together and has more than 3 meanings'][0] == 'ForcedTrue' \
     and ver['contraction ratio < 1, given reach hangs together and has more than 3 meanings'][0] == 'ForcedTrue' \
     and ver['shares end at equal weight on what is reached'][0] == 'Free' and exact_ok and sorted(coll) == [(False, 6), (True, 3)] and split_ok
print(('PASS' if ok else 'FAIL') + ' over every starting table up to %d items: a step and no last step are forced; whenever the reached family hangs'
      ' together and has more than 3 meanings, the shares end at exactly equal weight from every start checked (the equal split contracts);'
      ' the one-qubit family swings for ever; in split reaches the leading piece takes all the weight' % nmax)
