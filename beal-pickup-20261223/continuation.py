"""Why a next step happens (continuation), building on WHY-A-STEP.md (branch
claude/modest-ramanujan-xt1cwm, deep-pass-20261222/open-questions/), where F2's witnessed
positivity, read as performed (adopted by Billy on Dec 24), gives the first step and, with
the comparison symmetries, every positive comparison once.

Stopped-world test (the dual of that note's frozen-world test): any principle that forces a
NEXT step must be false in the stopped world S = every positive comparison performed once,
then nothing.  Two readings of what a performed trace is (D1: one kind of expression, the
query; F21: a trace defines a query; F13: profile = meaning, derivation = trace):
  E (extensional): an item is its profile; a trace is the item with its profile.
  I (intensional): an item is a derivation; a trace is a new item, distinct from the item that
    has the same profile (F13: no silent rewriting), compared through its profile (F8).
Witness requirement W (Billy's F2 reading applied to each item): every item has been
distinguished by a performed positive comparison.
Models: N = 4 and N = 16 points (GF(2)^2, GF(2)^4), items = nonzero profiles.
"""
from itertools import product
def make(m):
    N = 1 << (2 * m)
    def B(x, y):
        s = 0
        for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
        return s
    return N, B

for m in (1, 2):
    N, B = make(m)
    base = list(range(1, N))
    pos = [(x, y) for x in base for y in base if B(x, y)]
    print(f"== N = {N}: {len(base)} items, {len(pos)} ordered positive pairs (WHY-A-STEP: 6 at N = 4, 120 at N = 16)")
    # the stopped world: every positive comparison performed once; performing x against y has profile T_x(y) = x + y
    S = pos
    traces = [(x, y, x ^ y) for x, y in S]
    # reading E: a trace is the item with its profile
    newE = {p for _, _, p in traces} - set(base)
    witnessed_E = {x for x, y in S} | {y for x, y in S}
    print(f" reading E: trace profiles are all existing items: {not newE}; every item witnessed: {set(base) <= witnessed_E}")
    print(f"   so the stopped world satisfies E with W: nothing forces a next step")
    # reading I: each trace is a new item; W asks for a performed positive comparison involving it
    unwitnessed = len(traces)
    partner_ok = all(p != 0 and any(B(p, z) for z in base) for _, _, p in traces)
    print(f" reading I: the stopped world has {unwitnessed} trace items that no performed comparison has distinguished; "
          f"each has a nonzero profile with a positive partner: {partner_ok}")
    print(f"   so the stopped world violates I with W: a next step is forced")
    # run I with W: each round, witness every unwitnessed item once (against a positive partner); count what remains
    items = {("base", x): x for x in base}
    witnessed = {("base", x) for x in witnessed_E}
    frontier = [(("trace", 0, k), p) for k, (_, _, p) in enumerate(traces)]
    for it, p in frontier: items[it] = p
    rounds = []
    for r in range(1, 13):
        new = []
        for it, p in frontier:
            partner = next(z for z in base if B(p, z))      # any positive partner; existence is what matters
            witnessed.add(it)
            t = ("trace", r, len(new)); items[t] = p ^ partner; new.append((t, p ^ partner))
        ok = all(q != 0 and any(B(q, z) for z in base) for _, q in new)
        rounds.append((r, len(new), ok))
        frontier = new
    print(f" reading I, run for 12 rounds: every round leaves new unwitnessed trace items, each with a nonzero profile "
          f"and a positive partner: {all(ok and k > 0 for _, k, ok in rounds)} (items after 12 rounds: {len(items)})")
    # with the comparison symmetries every positive comparison among existing items is performed, so rounds grow
    lvl = [p for _, _, p in traces]; grow = []
    for r in range(3):
        cnt = sum(1 for p in lvl for z in base if B(p, z))
        grow.append(cnt); lvl = [p ^ z for p in lvl for z in base if B(p, z)]
    print(f" with symmetric closure, positive comparisons that the trace items of each round add: {grow}")

print("\n== Without the per-item requirement: symmetric closure alone (the premise WHY-A-STEP already uses)")
for m in (1, 2):
    N, B = make(m)
    base = list(range(1, N))
    S = [(x, y) for x in base for y in base if B(x, y)]
    # reading I: U = base items plus the trace items of the stopped world, comparisons through profiles
    U = [("base", x) for x in base] + [("trace", x, y) for x, y in S]
    prof = lambda u: u[1] if u[0] == "base" else u[1] ^ u[2]
    D = lambda u, v: B(prof(u), prof(v))
    # the swap of a base item with a trace item of the same profile, fixing everything else
    ok_aut = True
    for t in U[len(base):]:
        b = ("base", prof(t))
        sw = lambda u: t if u == b else (b if u == t else u)
        ok_aut &= all(D(sw(u), sw(v)) == D(u, v) for u in U for v in U)
    # images of the performed set under these swaps: performed comparisons that involve trace items
    performed = {(("base", x), ("base", y)) for x, y in S}
    forced = set()
    for t in U[len(base):]:
        b = ("base", prof(t)); sw = lambda u: t if u == b else (b if u == t else u)
        forced |= {(sw(u), sw(v)) for u, v in performed} - performed
    traces_touched = {w for pair in forced for w in pair if w[0] == "trace"}
    print(f" N = {N}: every swap of a trace item with its same-profile base item is a symmetry of the comparison table: {ok_aut}; "
          f"symmetric closure of the performed set forces {len(forced)} new comparisons, touching all {len(traces_touched)} of "
          f"{len(U) - len(base)} trace items: {len(traces_touched) == len(U) - len(base)}")
