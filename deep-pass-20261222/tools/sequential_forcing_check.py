"""The bare frame with ordered single-act traces (F20), no rounds. Over every starting otherness table (graph) with an
edge, up to 6 items: an act is one performed positive comparison (a session choice; F20 does not say what one action
is); repetition is permitted syntactically (F20's free-monoid reading); selection reads only the profiles of the
present state (P1, a premise; corrected Dec 28, audit M5-08: it said "decision 4") with no priority (premise P2); a performance leaves a new item with the summed profile (reading I, extended to sums no
item holds yet). The Blueprint (obl-implementation-edition/Blueprint.md l.362, collection guidance, not the register):
"An accepted obligation plus a unique viable first act forces that choice. Several viable acts leave a set. Merge orders
only under a proved interchange law for the selected observations. A deterministic choice respecting relabeling must be
fixed by every symmetry of the visible situation. On a finite orbit a fixed representative suffices by transport. If
symmetry defeats individual choice, retain the invariant set, use an authorized priority or record an unresolved
conflict." And l.346: "A1 gives a conditional transition. Progress needs a further commitment."
Three readings are reported (corrected Dec 28, audit L3-01):
 1. literal, no obligation: the bare frame supplies no accepted obligation, so no step is forced (nothing to compute);
 2. literal, with an obligation added (a design decision in the Blueprint, l.348): a step is forced only when there
    is exactly one viable act; viable is taken as any positive comparison of two items (also a session choice);
 3. the session rule used on Dec 26: a step is forced when exactly one viable act is fixed by every symmetry of the
    visible situation (permutations of the items preserving their comparisons; computed on the meaning graph with
    multiplicities, see run()), even when several acts are viable. This is a session reading, not the passage's.
Two act forms: 'produce' on an unordered positive pair (symmetric), and 'turn' by an actor on a target (an ordered
positive pair). Not computed: the acts of one round of produce commute, because each act reads two items that no act
changes and only adds an item (a one-line argument, printed as a NOTE). Rewriting turns do not commute (F19); one example
is computed. (corrected Dec 28, audits M4b-06 and M5-09: a loop over 6 orders of each round was reported as a check,
but it could not fail, since every act read two start items that never change; reading 1 is also printed as a NOTE,
not as part of the PASS line; the claim that the one-step starts are the one-edge starts is now tested.)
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
    """Works on meanings (P1: selection reads only the profiles of the present state), each coloured by its number of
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
def literal(n, es, cap=10):
    """Reading 2: with an accepted obligation, a step is forced only when exactly one viable act exists. Item level:
    the viable produce acts are the positive pairs of items, counted with multiplicity (acts_all in run())."""
    adj = [0] * n
    for a, b in es: adj[a] |= 1 << b; adj[b] |= 1 << a
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
    items = [1 << i for i in range(n)]; steps = 0
    while steps < cap:
        v = [(i, j) for i in range(len(items)) for j in range(i + 1, len(items)) if bin(row(items[i]) & items[j]).count('1') & 1]
        if len(v) != 1: return steps, len(v)          # forced steps, and the number of viable acts where it stops
        items.append(items[v[0][0]] ^ items[v[0][1]]); steps += 1
    return steps, None
def fixed_turns_at_start(n, es):
    """All directed acts fixed by every symmetry at the start (no early break), to check that they come in pairs."""
    adj = [[0] * n for _ in range(n)]
    for a, b in es: adj[a][b] = adj[b][a] = 1
    adjm = [sum(adj[i][j] << j for j in range(n)) for i in range(n)]
    rows = {}
    for i in range(n): rows.setdefault(adjm[i], []).append(i)
    M = sorted(rows); k = len(M); col = [len(rows[m]) for m in M]
    B = [[adj[rows[M[i]][0]][rows[M[j]][0]] for j in range(k)] for i in range(k)]
    cand = [(i, j) for i in range(k) for j in range(k) if i != j and B[i][j] and col[i] == 1 and col[j] == 1]
    return [c for c in cand if not moves_col(B, col, c, True)]
nmax = int(sys.argv[1]) if len(sys.argv) > 1 else 6
cases = [(n, es) for n in range(2, nmax + 1) for es in graphs(n)]
N = len(cases); ok = True
print('NOTE (not computed): reading 1, literal, no obligation: the passage forces a choice only with "an accepted obligation",'
      ' which the bare frame does not supply ("Progress needs a further commitment"), so no step is forced from any of the %d starts' % N)
lit = {}; one_step = []
for n, es in cases:
    s, nv = literal(n, es); lit[s] = lit.get(s, 0) + 1
    if s == 1: one_step.append(((n, tuple(es)), nv))
print('Reading 2, literal, with an obligation added (forced only when exactly one viable act exists): forced steps %s' % dict(sorted(lit.items())))
one_edge = sorted((n, tuple(es)) for n, es in cases if len(es) == 1)
same = sorted(k for k, nv in one_step) == one_edge
viable_after = sorted({nv for k, nv in one_step})
print('          the one-step starts are exactly the one-edge starts (F2\'s minimal pair on 2 to %d items): %s; viable acts after x, y, x + y: %s'
      % (nmax, same, viable_after))
ok &= lit == {0: N - (nmax - 1), 1: nmax - 1} and same and viable_after == [3]
print('Reading 3, the session rule (forced when exactly one viable act is fixed by every symmetry, even among several viable acts):')
for form in ('produce', 'turn'):
    hist = {}; ex = {}; endless = 0; endless_one = 0; stops = {}; newm = {}; first_same = 0; several_viable = 0; settled = 0
    for n, es in cases:
        s, a, f, seq = run(n, es, form, cap=30, trace=True)
        key = s if a is not None else 'never stops (30 checked)'
        hist[key] = hist.get(key, 0) + 1; ex.setdefault(key, (n, es, a, f))
        if a is not None:
            sk = (s, 'no act fixed' if f == 0 else 'several acts fixed'); stops[sk] = stops.get(sk, 0) + 1
        if s > 0 or a is None: several_viable += len(es) > 1
        adj = [0] * n
        for x, y in es: adj[x] |= 1 << y; adj[y] |= 1 << x
        new = len(set(w for u, v, w in seq) - set(adj)); newm[new] = newm.get(new, 0) + 1
        if a is None:
            endless += 1
            acts = [(u, v) for u, v, w in seq]; news = [w for u, v, w in seq]
            one = len(set(acts[1:])) == 1 and len(set(news[1:])) == 1     # from the second step on, one act repeats
            endless_one += one; first_same += acts[0] == acts[1]
            # stabilisation: once the repeated sum's count exceeds every other count, the coloured meaning graph and its
            # symmetries no longer change, so the same act stays the unique fixed act for ever
            w = news[-1]; cnt = {}
            for x in adj: cnt[x] = cnt.get(x, 0) + 1
            for u, v, ww in seq: cnt[ww] = cnt.get(ww, 0) + 1
            settled += one and all(cnt[w] > c for m, c in cnt.items() if m != w)
    print('  %-8s forced steps, over %d starts: %s' % (form, N, dict(sorted(hist.items(), key=lambda kv: str(kv[0])))))
    for s, (n, es, a, f) in sorted(ex.items(), key=lambda kv: str(kv[0])):
        print('          e.g. %s: start %s%s' % (s, es, '' if a is None else ' (then %d viable acts, %d fixed by every symmetry)' % (a, f)))
    print('          where it stops: %s (\'several acts fixed\': symmetry does not defeat choice there; only a priority could pick)' % dict(sorted(stops.items())))
    print('          new meanings (not in the start) created by forced steps: %s' % dict(sorted(newm.items())))
    if form == 'produce':
        print('          starts where this rule forces a step although several acts are viable at the start: %d' % several_viable)
    if endless:
        print('          of the %d that never stop, %d repeat one and the same act from their second step (first act already that act: %d); '
              'in %d the repeated sum\'s count exceeds every other count by step 30, so nothing changes after that' % (endless, endless_one, first_same, settled))
    if form == 'produce': ok &= endless == endless_one == settled and max(newm) <= 1
    else:
        odd = sum(len(fixed_turns_at_start(n, es)) % 2 for n, es in cases)
        print('          starts with an odd number of fixed directed acts: %d (an act (a, b) and its reverse (b, a) are always fixed together)' % odd)
        ok &= hist.get(0, 0) == N and odd == 0
# interchange (corrected Dec 28, audits M4b-06 and M5-09): the loop over 6 orders of each round could not fail, so it is
# replaced by the one-line argument, printed as a NOTE. The turn example below is computed and can fail.
print('NOTE (one-line argument, not a computation): the acts of one round of produce commute. Each act reads two items that'
      ' no act changes, and it only adds an item, so every order of the round leaves the same present state. That this meets'
      ' the Blueprint\'s "Merge orders only under a proved interchange law for the selected observations" is my reading.')
A = [0b010, 0b101, 0b010]          # the path 0 - 1 - 2
Bp = lambda u, v: bin(sum(1 << j for j in range(3) if bin(A[j] & u).count('1') & 1) & v).count('1') & 1
T = lambda a, x: x ^ a if Bp(a, x) else x
print('Rewriting turns do not commute: on the path 0-1-2, T_a T_c (x) = %d, T_c T_a (x) = %d' % (T(2, T(4, 1)), T(4, T(2, 1))))
ok &= T(2, T(4, 1)) != T(4, T(2, 1))
print(('PASS' if ok else 'FAIL') + ': with an obligation added, exactly the one-edge starts force one step, and each then has 3 viable acts;'
      ' under the session rule no turn start forces a step (fixed directed acts come in pairs), every produce start that never stops'
      ' repeats one act from its second step and stays so, and no start forces more than one new meaning; rewriting turns do not'
      ' commute (one example). Not computed (NOTE lines): reading 1, and that a round of produce acts commutes')
