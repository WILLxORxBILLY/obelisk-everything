"""The bare frame with ordered single-act traces (F20), no rounds. Over every starting otherness table (graph) with an
edge, up to 6 items: an act is a performed positive comparison; repetition is allowed (free monoid, F20); selection
reads the present state (decision 4) with no priority (premise P2); a performance leaves a new item with the summed
profile (reading I). Following the Blueprint (obl-implementation-edition/Blueprint.md: "An accepted obligation plus a
unique viable first act forces that choice. Several viable acts leave a set. ... A deterministic choice respecting
relabeling must be fixed by every symmetry of the visible situation. ... If symmetry defeats individual choice, retain
the invariant set, use an authorized priority or record an unresolved conflict."), a step is forced only when exactly
one viable act is fixed by every symmetry of the visible situation (permutations of the items preserving their
comparisons; computed on the meaning graph with multiplicities, see run()). Two act forms: 'produce' on an unordered positive pair (symmetric), and 'turn' by an actor on a target
(an ordered positive pair). Counts, for each start, how many steps are forced before symmetry defeats choice.
Own code, Python 3."""
import itertools, sys
def graphs(n):
    E = list(itertools.combinations(range(n), 2)); seen = set(); perms = list(itertools.permutations(range(n)))
    for m in range(1, 1 << len(E)):
        es = [E[i] for i in range(len(E)) if m >> i & 1]
        key = min(tuple(sorted(tuple(sorted((p[a], p[b]))) for a, b in es)) for p in perms)
        if key in seen: continue
        seen.add(key); yield es
def refine(B, seed):
    """Colour refinement: start from seed colours, refine by multisets of neighbour colours until stable."""
    n = len(B); col = list(seed)
    while True:
        sig = [(col[i], tuple(sorted(col[k] for k in range(n) if B[i][k]))) for i in range(n)]
        keys = {s: c for c, s in enumerate(sorted(set(sig)))}
        new = [keys[s] for s in sig]
        if len(set(new)) == len(set(col)): return new
        col = new
def moves(B, act, ordered):
    """Is there a permutation of the items preserving all comparisons that moves the act? Backtracking over
    colour-refined candidates (a symmetry preserves refined colours), first hit."""
    n = len(B); col = refine(B, [0] * n)
    def bt(i, sigma, used):
        if i == n:
            img = (sigma[act[0]], sigma[act[1]])
            return img != act if ordered else tuple(sorted(img)) != tuple(sorted(act))
        for j in range(n):
            if j in used or col[j] != col[i]: continue
            if all(B[i][k] == B[j][sigma[k]] for k in range(i)):
                sigma.append(j); used.add(j)
                if bt(i + 1, sigma, used): return True
                sigma.pop(); used.discard(j)
        return False
    return bt(0, [], set())
def run(n, es, form, cap=8, trace=False):
    """Works on meanings (decision 4: selection reads the present state's meanings), each coloured by its number of
    items. An act using an item that has a twin (another item with the same meaning) is always moved, by swapping in the
    twin, so a fixed act joins two meanings with one item each; it is fixed when every colour-preserving symmetry of
    the meaning graph fixes it. A directed act (turn) is never fixed if the meaning graph has a symmetry swapping its
    ends, and is checked the same way with order kept."""
    adj = [0] * n
    for a, b in es: adj[a] |= 1 << b; adj[b] |= 1 << a
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
    mult = {}; rep = {}
    for i in range(n):
        m = row(1 << i); mult[m] = mult.get(m, 0) + 1; rep.setdefault(m, 1 << i)
    Bm = lambda u, v: bin(row(rep[u]) & rep[v]).count('1') & 1
    steps = 0; seq = []
    while steps < cap:
        M = sorted(mult); k = len(M)
        B = [[Bm(M[i], M[j]) for j in range(k)] for i in range(k)]
        col = [mult[m] for m in M]
        acts_all = sum(mult[M[i]] * mult[M[j]] for i in range(k) for j in range(i + 1, k) if B[i][j])
        if form == 'turn': acts_all *= 2
        cand = [(i, j) for i in range(k) for j in range(k) if i != j and B[i][j] and col[i] == 1 and col[j] == 1]
        if form == 'produce': cand = [c for c in cand if c[0] < c[1]]
        fixed = []
        for c in cand:
            if not moves_col(B, col, c, form == 'turn'):
                fixed.append(c)
                if len(fixed) > 1: break
        if len(fixed) != 1:
            return (steps, acts_all, len(fixed), seq) if trace else (steps, acts_all, len(fixed))
        i, j = fixed[0]; u, v = M[i], M[j]; w = u ^ v
        if w not in mult: rep[w] = rep[u] ^ rep[v]; mult[w] = 0
        mult[w] += 1; steps += 1; seq.append((u, v, w))
    return (steps, None, None, seq) if trace else (steps, None, None)
def moves_col(B, col, act, ordered):
    n = len(B); c0 = refine(B, col)
    def bt(i, sigma, used):
        if i == n:
            img = (sigma[act[0]], sigma[act[1]])
            return img != act if ordered else tuple(sorted(img)) != tuple(sorted(act))
        for j in range(n):
            if j in used or c0[j] != c0[i]: continue
            if all(B[i][kk] == B[j][sigma[kk]] for kk in range(i)):
                sigma.append(j); used.add(j)
                if bt(i + 1, sigma, used): return True
                sigma.pop(); used.discard(j)
        return False
    return bt(0, [], set())
nmax = int(sys.argv[1]) if len(sys.argv) > 1 else 6
cases = [(n, es) for n in range(2, nmax + 1) for es in graphs(n)]
ok = True
for form in ('produce', 'turn'):
    hist = {}; ex = {}; endless = 0; endless_one = 0
    for n, es in cases:
        s, a, f, seq = run(n, es, form, cap=30, trace=True)
        key = s if a is not None else 'never stops (30 checked)'
        hist[key] = hist.get(key, 0) + 1; ex.setdefault(key, (n, es, a, f))
        if a is None:
            endless += 1
            acts = [(u, v) for u, v, w in seq]; news = [w for u, v, w in seq]
            endless_one += len(set(acts[1:])) == 1 and len(set(news[1:])) == 1     # from the second step on, one act repeats
    print('%-8s forced steps before symmetry defeats choice, over %d starts: %s' % (form, len(cases), dict(sorted(hist.items(), key=lambda kv: str(kv[0])))))
    for s, (n, es, a, f) in sorted(ex.items(), key=lambda kv: str(kv[0])):
        print('          e.g. %s: start %s%s' % (s, es, '' if a is None else ' (then %d viable acts, %d fixed by every symmetry)' % (a, f)))
    if endless: print('          of the %d that never stop, %d settle within one step into repeating one and the same act, adding only copies of one meaning' % (endless, endless_one))
    if form == 'produce': ok &= endless == endless_one
    else: ok &= hist.get(0, 0) == len(cases)
print(('PASS' if ok else 'FAIL') + ' with ordered single acts and choice only by symmetry: a directed turn is never forced; produce is forced from a minority of'
      ' starts, and where it never stops it settles within one step into repeating one act for ever, adding no new meaning')
