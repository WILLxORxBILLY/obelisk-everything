# Who acts next: what the constructions can fix, and the exact price of the rest. Own code, standard library only.
import random, math
from itertools import permutations, product
random.seed(56)
# ---------- 1. the Obelisk making: start x, y; a thing is how it was made; an act joins two things that are other (meanings differ), both orders
X, Y = ('x',), ('y',)
def m(t): return {'x': (1, 0), 'y': (0, 1)}[t[0]] if len(t) == 1 else tuple(a ^ b for a, b in zip(m(t[0]), m(t[1])))
def depth(t): return 0 if len(t) == 1 else 1 + max(depth(t[0]), depth(t[1]))
def sig(t): return (('y',) if t == X else ('x',)) if len(t) == 1 else (sig(t[0]), sig(t[1]))          # swap the two start things
def tau(t): return t if len(t) == 1 else (tau(t[1]), tau(t[0]))                                          # swap the two places in each act
G2 = [lambda t: t, sig]; G4 = [lambda t: t, sig, tau, lambda t: sig(tau(t))]
things = {0: [X, Y]}
for d in range(1, 4):
    old = [t for k in range(d) for t in things[k]]
    things[d] = [(u, v) for u in old for v in old if max(depth(u), depth(v)) == d - 1 and m(u) != m(v)]
allt = [t for d in range(4) for t in things[d]]
cum = [sum(len(things[k]) for k in range(d + 1)) for d in range(4)]
print(f'1. things up to depth 0..3: {cum} (control: the numbers of Turok Common_13 are 2, 4, 12, 92) | swap and place-swap keep "other": '
      f'{all((m(g(u)) != m(g(v))) == (m(u) != m(v)) for g in G4 for u in allt for v in allt)}')
print(f'   things that are their own mirror (swap): {sum(sig(t) == t for t in allt)} of {len(allt)} | fixed by swap and place-swap together: {sum(sig(tau(t)) == t for t in allt)}')
# one act at a time, in any lawful order, until all things up to depth 3 are made; the chain of symmetries that keep the history
def run(G):
    made = {X, Y}; todo = [t for t in allt if len(t) == 2]; hist = []; stab = list(range(len(G))); bits = []
    while todo:
        ready = [t for t in todo if t[0] in made and t[1] in made]
        a = random.choice(ready); todo.remove(a); made.add(a)
        orbit = {G[i](a) for i in stab}                       # the acts the present symmetry cannot tell from a
        bits.append(math.log2(len(orbit))); stab = [i for i in stab if G[i](a) == a]
    return bits, stab
for name, G in (('swap only', G2), ('swap and place-swap', G4)):
    tot = set(); where = {}
    for _ in range(300):
        b, s = run(G); tot.add((round(sum(b), 9), len(s)))
        for k, v in enumerate(b):
            if v: where[k] = where.get(k, 0) + 1
    print(f'   {name:20s} (|G| = {len(G)}): 300 random lawful orders, each making all {len(allt) - 2} acts | bits spent (sum of log2 orbit sizes), symmetry left at the end: {sorted(tot)} | at which act the bits fall: {dict(sorted(where.items()))}')
# ---------- 2. the midnight runtime: 16 functions on two bits, 4 questions; its symmetries are the 384 maps x -> pi(x) xor mask
Q = range(4)
def ask(q, f): return f >> q & 1
P = [frozenset(f for f in range(16) if all(v is None or ask(q, f) == v for q, v in enumerate(p))) for p in product((None, 0, 1), repeat=4)]
def K(U): return frozenset(q for q in Q if len({ask(q, f) for f in U}) == 1)
def val(U, q): return ask(q, min(U))
def cut(R, q, v): return frozenset(f for f in R if ask(q, f) == v)
GR = []
for pi in permutations(Q):
    for mask in range(16):
        mp = [sum(((f >> q) & 1) << pi[q] for q in Q) ^ mask for f in range(16)]
        GR.append((pi, mp))
def act(g, U): return frozenset(g[1][f] for f in U)
def prod_sends(a, b): return [(1, q) for q in K(a) - K(b)] + [(0, q) for q in K(b) - K(a)]
AG = [(a, b) for a in P for b in P if a & b]
def named(a, b): return [g for g in GR if act(g, a) == a and act(g, b) == b]
def unnamed(a, b): return named(a, b) + [('s',) + g for g in GR if act(g, a) == b and act(g, b) == a]
def mv(g, s): return (1 - s[0], g[1][s[1]]) if g[0] == 's' else (s[0], g[0][s[1]])
res = {}
for label, stabf in (('sides named', named), ('sides unnamed', unnamed)):
    c = {'one productive send': 0, 'two or more': 0, 'of these, a send the symmetry fixes': 0, 'of these, none: a choice must be supplied': 0}
    least = {}
    for a, b in AG:
        ps = prod_sends(a, b)
        if len(ps) == 1: c['one productive send'] += 1
        if len(ps) < 2: continue
        c['two or more'] += 1; S = stabf(a, b)
        orb = [len({mv(g, s) for g in S}) for s in ps]
        if min(orb) == 1: c['of these, a send the symmetry fixes'] += 1
        else: c['of these, none: a choice must be supplied'] += 1; least[min(orb)] = least.get(min(orb), 0) + 1
    res[label] = (c, least)
    print(f'2. runtime, {label:13s}: agreeing pairs {len(AG)} | ' + ' | '.join(f'{k} {v}' for k, v in c.items()) + f' | smallest choice then (alternatives: pairs) {dict(sorted(least.items()))}')
# whole runs to the forced end: the least total choice over all orders of productive sends, sides named
def step(a, b, s): return (a, cut(b, s[1], val(a, s[1]))) if s[0] else (cut(a, s[1], val(b, s[1])), b)
hist_bits = {}
for a, b in AG:
    S0 = named(a, b); best = None
    def go(x, y, S, acc):
        global best
        ps = prod_sends(x, y)
        if not ps: best = acc if best is None else min(best, acc); return
        for s in ps:
            go(*step(x, y, s), [g for g in S if g[0][s[1]] == s[1]], acc + math.log2(len(S) / len([g for g in S if g[0][s[1]] == s[1]])))
    go(a, b, S0, 0.0); k = round(best, 6); hist_bits[k] = hist_bits.get(k, 0) + 1
print('   least total choice over a whole run to the forced end, sides named (bits: pairs):', dict(sorted(hist_bits.items())))
# ---------- 3. if only the set of things is kept, and not the order of making: each return to a mirror-symmetric set costs a bit again
def set_run(policy):
    made = {X, Y}; todo = [t for t in allt if len(t) == 2]; sym = 0
    while todo:
        if {sig(t) for t in made} == made: sym += 1
        ready = [t for t in todo if t[0] in made and t[1] in made]
        a = policy(ready, made, todo); todo.remove(a); made.add(a)
    return sym
rand = lambda r, m, t: random.choice(r)
pairs = lambda r, m, t: next((a for a in r if sig(a) in m), random.choice(r))            # finish a mirror pair when one can
hold = lambda r, m, t: next((a for a in r if not (len(t) > 1 and a == sig(allt[2]))), r[0])   # keep the mirror of the first act of depth 1 for the very end
print(f'3. only the set kept: visits to a mirror-symmetric set before an act, over 300 orders each | random: {sorted({set_run(rand) for _ in range(300)})} | '
      f'finish each mirror pair at once: {sorted({set_run(pairs) for _ in range(300)})} | keep one mirror for the end: {sorted({set_run(hold) for _ in range(300)})}')
# ---------- 4. the framework's own case: agreeing pairs whose forced-question sets do not contain one another. How many sends does every symmetry of the pair keep?
inc = [(a, b) for a, b in AG if (K(a) - K(b)) and (K(b) - K(a))]
split = {}
for a, b in inc:
    S = named(a, b); kept = [s for s in prod_sends(a, b) if all(mv(g, s) == s for g in S)]
    key = 'one kept: every law in the constructions picks it' if len(kept) == 1 else ('none kept: no law can pick one' if not kept else f'{len(kept)} kept: a law must choose among them')
    split[key] = split.get(key, 0) + 1
print(f'4. agreeing pairs with incomparable forced sets: {len(inc)} | sides named: ' + ' | '.join(f'{k} {v}' for k, v in sorted(split.items())))
split = {}
for a, b in inc:
    S = unnamed(a, b); kept = [s for s in prod_sends(a, b) if all(mv(g, s) == s for g in S)]
    key = 'one kept' if len(kept) == 1 else ('none kept' if not kept else f'{len(kept)} kept')
    split[key] = split.get(key, 0) + 1
print(f'   the same pairs, sides unnamed: ' + ' | '.join(f'{k} {v}' for k, v in sorted(split.items())))
