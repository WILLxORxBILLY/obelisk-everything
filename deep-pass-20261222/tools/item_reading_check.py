"""The item reading with a finite record: what once-per-distinction duties force when the act changes an item in place
(Dec 30, open-questions/ITEM-READING.md). The act is the turn (F18): an item t compared positively with an item s
becomes t + s; no item is added, so the record keeps its n start items. Duties (each a once-per-distinction contract,
as in CONTRACTS.md, with the fairness clause):
  KT  each positive pair of items, once (either item may turn the other);
  KT2 each ordered pair of items, once (s turns t);
  K4T each positive pair of present meanings, once (any two items with those meanings, either direction).
For every start up to 5 items with an edge (47, up to isomorphism), every execution (every order and direction) is
explored with memory of visited states where at most 300000 states are needed; otherwise 300 random executions
(a Free verdict is then still certain, being witnessed by two outcomes; no Forced verdict here comes from sampling).
Readings used: F18's turn read as replacing its target in place (F18 says nothing about what record a turn leaves),
and items read as positions that keep their identity through turns; under identity by derivation (F13) a turned target
is a new item, its pair with the actor is owed again, and no execution ends. Termination and the bounds (C(n,2), n(n-1),
P = positive meaning pairs of the closure) are proved; for KT and KT2 the check cannot exceed them by construction.
For sampled starts the bound and the closure are checked along the sampled runs only. Also run: KT and K4T with the
direction fixed (the lower-index item acts), to separate direction from order (audit N7-05).
Checked: the closure of the record's meanings is the same at every state visited; and force (.obl word 20) over the
executions of: the number of acts, the final meanings by item, their multiset, and that multiset up to the start's
symmetries. Corrected Dec 30 after audit N7. Own code, Python 3."""
import itertools, sys, random
sys.setrecursionlimit(100000)
random.seed(1)
def graphs(n):
    E = list(itertools.combinations(range(n), 2)); seen = set(); perms = list(itertools.permutations(range(n)))
    for m in range(1, 1 << len(E)):
        es = [E[k] for k in range(len(E)) if m >> k & 1]
        key = min(tuple(sorted(tuple(sorted((p[a], p[b]))) for a, b in es)) for p in perms)
        if key not in seen: seen.add(key); yield es
def closure(items, B, rows):
    reps = {}
    for c in items: reps.setdefault(rows[c], c)
    while True:
        new = {}
        for p, c in reps.items():
            for q, d in reps.items():
                if B(c, d) and (p ^ q) not in reps: new.setdefault(p ^ q, c ^ d)
        if not new: break
        reps.update(new)
    return frozenset(reps) - {0}, reps
def study(kind, nmax=5, cap=300000, samples=300):
    out = {'starts': 0, 'exhaustive': 0, 'conserved': 0, 'within_bound': 0, 'forced_sym_exhaustive': True}
    verdicts = {}
    for n in range(2, nmax + 1):
        for es in graphs(n):
            out['starts'] += 1
            adj = [0] * n
            for a, b in es: adj[a] |= 1 << b; adj[b] |= 1 << a
            rows = [0] * (1 << n)
            for c in range(1, 1 << n):
                low = c & -c; i = low.bit_length() - 1; rows[c] = rows[c ^ low] ^ adj[i]
            B = lambda c, d: bin(rows[c] & d).count('1') & 1
            E = set(es)
            auts = [p for p in itertools.permutations(range(n)) if all(tuple(sorted((p[a], p[b]))) in E for a, b in es)]
            act = lambda g, m: sum(1 << g[j] for j in range(n) if m >> j & 1)
            pairs = list(itertools.combinations(range(n), 2))
            start = tuple(1 << i for i in range(n)); S0, reps0 = closure(start, B, rows)
            P = sum(1 for a, b in itertools.combinations(sorted(S0), 2) if B(reps0[a], reps0[b]))
            bound = {'KT': len(pairs), 'KT2': 2 * len(pairs), 'K4T': P, 'KTd': len(pairs), 'K4Td': P}[kind]
            def owed_acts(items, wit):
                acts = []
                for (i, j) in pairs:
                    if not B(items[i], items[j]): continue
                    if kind == 'KT':
                        if (i, j) not in wit: acts += [((i, j), (i, j)), ((i, j), (j, i))]
                    elif kind == 'KTd':
                        if (i, j) not in wit: acts.append(((i, j), (i, j)))
                    elif kind == 'K4Td':
                        key = tuple(sorted((rows[items[i]], rows[items[j]])))
                        if key not in wit: acts.append((key, (i, j)))
                    elif kind == 'KT2':
                        if (i, j) not in wit: acts.append(((i, j), (i, j)))
                        if (j, i) not in wit: acts.append(((j, i), (j, i)))
                    else:
                        key = tuple(sorted((rows[items[i]], rows[items[j]])))
                        if key not in wit: acts += [(key, (i, j)), (key, (j, i))]
                return acts
            memo = {}; count = [0]; ok = [True]
            def outcomes(items, wit):
                key = (items, wit)
                if key in memo: return memo[key]
                count[0] += 1
                if count[0] > cap: raise OverflowError
                if closure(items, B, rows)[0] != S0: ok[0] = False
                acts = owed_acts(items, wit)
                if not acts: res = frozenset([(len(wit), tuple(rows[c] for c in items))])
                else:
                    res = set()
                    for (w, (s, t)) in acts:
                        new = list(items); new[t] ^= items[s]
                        res |= outcomes(tuple(new), wit | {w})
                    res = frozenset(res)
                memo[key] = res
                return res
            try:
                outs = outcomes(start, frozenset()); exh = True
            except OverflowError:
                exh = False; outs = set()
                for _ in range(samples):
                    items = list(start); wit = set()
                    while True:
                        acts = owed_acts(tuple(items), wit)
                        if not acts: break
                        w, (s, t) = random.choice(acts); items[t] ^= items[s]; wit.add(w)
                        if closure(tuple(items), B, rows)[0] != S0: ok[0] = False
                    outs.add((len(wit), tuple(rows[c] for c in items)))
            out['exhaustive'] += exh; out['conserved'] += ok[0]
            out['within_bound'] += all(k <= bound for k, ms in outs)
            nacts = {k for k, ms in outs}; labelled = {ms for k, ms in outs}
            multiset = {tuple(sorted(ms)) for ms in labelled}
            upto = {min(tuple(sorted(act(g, m) for m in ms)) for g in auts) for ms in multiset}
            for name, s in (('number of acts', nacts), ('final meanings by item', labelled), ('their multiset', multiset), ('the multiset up to the start symmetries', upto)):
                v = 'Forced' if len(s) == 1 else 'Free'
                verdicts[(name, v)] = verdicts.get((name, v), 0) + 1
                if v == 'Forced' and not exh: out['forced_sym_exhaustive'] = False
    return out, verdicts
names = {'KT': 'KT  (each positive pair of items once, either item turns the other)',
         'KT2': 'KT2 (each ordered pair of items once)', 'K4T': 'K4T (each positive pair of present meanings once)',
         'KTd': 'KT with the direction fixed (the lower-index item turns the other)',
         'K4Td': 'K4T with the direction fixed (the lower-index item turns the other)'}
allok = True
fixed = {}
for kind in ('KT', 'KT2', 'K4T', 'KTd', 'K4Td'):
    out, ver = study(kind)
    fixed[kind] = ver
    print('%s: %d starts up to 5 items (%d explored exhaustively)' % (names[kind], out['starts'], out['exhaustive']))
    print('   every execution ends within its bound in %d; the closure is the same at every state visited in %d' % (out['within_bound'], out['conserved']))
    for name in ('number of acts', 'final meanings by item', 'their multiset', 'the multiset up to the start symmetries'):
        print('   %-42s Forced in %d, Free in %d' % (name, ver.get((name, 'Forced'), 0), ver.get((name, 'Free'), 0)))
    if kind in ('KT', 'KT2', 'K4T'):
        allok &= (out['within_bound'] == out['conserved'] == out['starts'] and ver.get(('their multiset', 'Forced'), 0) == 0
                  and out['forced_sym_exhaustive'])
    else:
        allok &= out['conserved'] == out['starts'] and out['forced_sym_exhaustive']
print('NOTE adding (produce) with each pair of present items once (K3) is never stuck (CONTRACTS.md): on a record bounded at any size that keeps every item, an owed pair stays owed for ever, so no execution meets the fairness clause (Infeasible)')
print('NOTE adding with each pair of present meanings once (K4) ends for a finite start with the same final counts in every order (CONTRACTS.md, contract_check.py); it needs a record of n + P items')
allok &= 0 < fixed['KTd'].get(('final meanings by item', 'Forced'), 0) < 47
print(('PASS' if allok else 'FAIL') + ' read in place, with items as positions, the turn duties keep the closure at every state visited, their final multiset of meanings depends on the execution in every start, and with the direction fixed some starts become order-free; every "Forced" verdict comes from a full exploration')
