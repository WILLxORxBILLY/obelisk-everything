"""The bare frame with ordered single-act traces (F20), no rounds. Over every starting otherness table (graph) with an
edge, up to 6 items: an act is a performed positive comparison; repetition is allowed (free monoid, F20); selection
reads the present state (decision 4) with no priority (premise P2); a performance leaves a new item with the summed
profile (reading I). Following the Blueprint (obl-implementation-edition/Blueprint.md: "An accepted obligation plus a
unique viable first act forces that choice. Several viable acts leave a set. ... A deterministic choice respecting
relabeling must be fixed by every symmetry of the visible situation. ... If symmetry defeats individual choice, retain
the invariant set, use an authorized priority or record an unresolved conflict."), a step is forced only when exactly
one viable act is fixed by every symmetry of the visible situation (permutations of the items preserving their
comparisons). Two act forms: 'produce' on an unordered positive pair (symmetric), and 'turn' by an actor on a target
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
def moves(B, act, ordered):
    """Is there a permutation of the items preserving all comparisons that moves the act? Backtracking, first hit."""
    n = len(B); deg = [sum(r) for r in B]
    def bt(i, sigma, used):
        if i == n:
            img = (sigma[act[0]], sigma[act[1]])
            return img != act if ordered else tuple(sorted(img)) != tuple(sorted(act))
        for j in range(n):
            if j in used or deg[j] != deg[i]: continue
            if all(B[i][k] == B[j][sigma[k]] for k in range(i)):
                sigma.append(j); used.add(j)
                if bt(i + 1, sigma, used): return True
                sigma.pop(); used.discard(j)
        return False
    return bt(0, [], set())
def run(n, es, form, cap=8):
    adj = [0] * n
    for a, b in es: adj[a] |= 1 << b; adj[b] |= 1 << a
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
    Bc = lambda c, d: bin(row(c) & d).count('1') & 1
    items = [1 << i for i in range(n)]            # coefficient vectors; meaning = row
    steps = 0
    while steps < cap:
        m = len(items)
        B = [[Bc(items[i], items[j]) for j in range(m)] for i in range(m)]
        if form == 'produce':
            acts = [(i, j) for i in range(m) for j in range(i + 1, m) if B[i][j]]
        else:
            acts = [(i, j) for i in range(m) for j in range(m) if i != j and B[i][j]]
        fixed = []
        for a in acts:
            if not moves(B, a, form == 'turn'):
                fixed.append(a)
                if len(fixed) > 1: break
        if len(fixed) != 1: return steps, len(acts), len(fixed)
        i, j = fixed[0]; items.append(items[i] ^ items[j]); steps += 1
    return steps, None, None
nmax = int(sys.argv[1]) if len(sys.argv) > 1 else 6
cases = [(n, es) for n in range(2, nmax + 1) for es in graphs(n)]
for form in ('produce', 'turn'):
    hist = {}; ex = {}
    for n, es in cases:
        s, a, f = run(n, es, form)
        hist[s] = hist.get(s, 0) + 1; ex.setdefault(s, (n, es, a, f))
    print('%-8s forced steps before symmetry defeats choice, over %d starts: %s' % (form, len(cases), dict(sorted(hist.items()))))
    for s, (n, es, a, f) in sorted(ex.items()): print('          e.g. %d forced: start %s (then %s viable acts, %s fixed by every symmetry)' % (s, es, a, f))
