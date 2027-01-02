"""The symmetry premise, followed through. Own code, plain Python 3, exhaustive at N = 4.
Items after the stopped world (reading I): the 3 nonzero base profiles x, y, x+y, plus one trace item for each of the
6 ordered positive comparisons (u, v), whose profile is produce(u, v) = u + v. Comparison of items = B of profiles.
Register rule (Blueprint, 'Derive a policy before optimizing it'): "A deterministic choice respecting relabeling must
be fixed by every symmetry of the visible situation." We vary what is visible and test the stopped world
E0 = every positive comparison among base items, performed once, then nothing."""
from itertools import permutations
def B(u, v):
    return ((u & 1) & (v >> 1)) ^ ((u >> 1) & (v & 1))
base = [1, 2, 3]
traces = [(u, v) for u in base for v in base if B(u, v)]
items = [('b', p) for p in base] + [('t', u, v) for u, v in traces]
prof = lambda it: it[1] if it[0] == 'b' else it[1] ^ it[2]
n = len(items)
Dm = [[B(prof(items[i]), prof(items[j])) for j in range(n)] for i in range(n)]
parent = {i: (base.index(items[i][1]), base.index(items[i][2])) for i in range(3, n)}   # trace i came from base items
E0 = {frozenset((i, j)) for i in range(3) for j in range(3) if i < j and Dm[i][j]}
pos_all = {frozenset((i, j)) for i in range(n) for j in range(n) if i < j and Dm[i][j]}
def auts(keep_parent):
    out = []
    for s in permutations(range(n)):
        if any(Dm[s[i]][s[j]] != Dm[i][j] for i in range(n) for j in range(i + 1, n)): continue
        if keep_parent:
            if any(s[i] >= 3 for i in range(3)): continue
            if any(parent[s[i]] != (s[parent[i][0]], s[parent[i][1]]) for i in range(3, n)): continue
        out.append(s)
    return out
inv = lambda E, G: all({frozenset(s[i] for i in e) for e in E} == E for s in G)
ok = True
def check(name, c):
    global ok
    ok &= c; print(('PASS ' if c else 'FAIL ') + name)
G1 = auts(False); G2 = auts(True)
print('items %d (3 base, %d trace); symmetries seeing comparisons only: %d; seeing comparisons and derivation: %d'
      % (n, len(traces), len(G1), len(G2)))
orb = lambda e, G: {frozenset(s[i] for i in e) for s in G}
check(' 1 seeing comparisons only: the stopped world is not invariant (its smallest invariant superset is all %d positive comparisons)'
      % len(pos_all), not inv(E0, G1) and set().union(*[orb(e, G1) for e in E0]) == pos_all)
check(' 2 seeing comparisons and derivation (which trace came from which items): the stopped world is invariant', inv(E0, G2))
# 3. (corrected after audit: the old check compared a definition with itself) what is computed here: each trace
#    item has exactly the comparison row of the base item with its profile, so any law that reads items only through
#    comparisons (premise P1) cannot tell them apart
c3 = all(Dm[i] == Dm[base.index(prof(items[i]))] for i in range(3, n))
check(' 3 each trace item has the same comparison row as the base item with its profile (so a law that reads only comparisons treats them alike)', c3)
# 4. an authorized priority (anchored law): perform (u, v) only when prof u = x and prof v = y. It reads profiles only,
#    so it satisfies 3, but it singles out x and y. Run it: one comparison, one trace (profile x + y), then nothing.
sel = lambda a, c: int(a == 1 and c == 2)
world = [('b', p) for p in base]; done = set(); steps = 0
while True:
    pr = lambda it: it[1] if it[0] == 'b' else it[1] ^ it[2]
    todo = [(i, j) for i in range(len(world)) for j in range(len(world)) if (i, j) not in done and sel(pr(world[i]), pr(world[j]))]
    if not todo or steps > 50: break
    for i, j in todo:
        done.add((i, j)); world.append(('t', pr(world[i]), pr(world[j]))); steps += 1
witnessed = any(B(pr(world[i]), pr(world[j])) for i, j in done)
check(' 4 with an authorized priority (perform x against y only) the run is one step and then stops; a performed comparison has outcome 1: %s' % witnessed,
      steps == 1 and len(done) == 1 and witnessed)
# 5. without a priority (a law fixed by every symmetry of the comparisons) the run never stops (first rounds)
sel = lambda a, c: B(a, c)
world = [('b', p) for p in base]; done = set(); rounds = []
for r in range(4):
    pr = lambda it: it[1] if it[0] == 'b' else it[1] ^ it[2]
    todo = [(i, j) for i in range(len(world)) for j in range(len(world)) if (i, j) not in done and sel(pr(world[i]), pr(world[j]))]
    rounds.append(len(todo))
    for i, j in todo:
        done.add((i, j)); world.append(('t', pr(world[i]), pr(world[j])))
check(' 5 with no priority, each round forces more comparisons than the last: %s' % rounds, all(b > a for a, b in zip(rounds, rounds[1:])))
print('ALL PASS' if ok else 'SOME FAIL')
