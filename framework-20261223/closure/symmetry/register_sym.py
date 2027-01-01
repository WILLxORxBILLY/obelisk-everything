#!/usr/bin/env python3
"""The symmetry law in the bare frame (framework session). Standard library only.
Model: closure/midnight/register_reader.py and Turok's Common_13 bare frame: start x, y; an act makes [u, v] from two things
whose meanings differ (x = 1, y = 2, [u, v] = meaning(u) XOR meaning(v)), both orders, each act once; things up to depth 3.
Symmetries (premise S for this frame): s, the exchange of x and y, carried into every thing ([u, v] -> [s u, s v]); and r,
the reversal of order inside every thing ([u, v] -> [r v, r u]). Both keep the rules: an act goes to an act, its product to its
product. G1 = {1, s} (a law that may read the order of making); G2 = {1, s, r, sr} (a law that may not).
1. In step (all ready acts of the least depth at once): the world stays kept by the whole group, no act is ever refused, and
   no ready act is kept, so a law that singles out nothing and makes one act cannot start; it can only step.
2. One act at a time: along a history that makes a kept act when there is one and otherwise spends log2 of the least orbit on
   a supplied choice, how many bits are spent, under G1 and G2."""
import math
def sw(k): return {'x': 'y', 'y': 'x'}[k] if isinstance(k, str) else (sw(k[0]), sw(k[1]))
def rv(k): return k if isinstance(k, str) else (rv(k[1]), rv(k[0]))
ID = lambda k: k
G1 = [ID, sw]; G2 = [ID, sw, rv, lambda k: sw(rv(k))]
def mean(k): return {'x': 1, 'y': 2}[k] if isinstance(k, str) else mean(k[0]) ^ mean(k[1])
def depth(k): return 0 if isinstance(k, str) else 1 + max(depth(k[0]), depth(k[1]))
DMAX = 3
def ready(W):
    return sorted(((u, v) for u in W for v in W if u != v and mean(u) != mean(v) and (u, v) not in W and max(depth(u), depth(v)) + 1 <= DMAX), key=repr)
def stab(W, G): return [g for g in G if {g(k) for k in W} == W]
def orbits(acts, H):
    seen, out = set(), []
    for a in acts:
        if a in seen: continue
        o = frozenset(h(a) for h in H); seen |= o; out.append(o)
    return out
def in_step(G):
    W = {'x', 'y'}; rows = []
    while True:
        R = ready(W)
        if not R: break
        d = min(max(depth(u), depth(v)) for u, v in R); batch = [a for a in R if max(depth(a[0]), depth(a[1])) == d]
        H = stab(W, G); orbs = orbits(R, H)
        kept = sum(1 for o in orbs if len(o) == 1)
        sizes = sorted({len(o) for o in orbs})
        rows.append((len(W), len(H), len(R), kept, sizes, all(h(a) in batch for h in H for a in batch)))
        W |= set(batch)
    return rows, len(W)
def one_at_a_time(G):
    W = {'x', 'y'}; bits = 0.0; choices = 0; forced = several = 0; steps = 0
    while True:
        R = ready(W)
        if not R: break
        H = stab(W, G); orbs = orbits(R, H); kept = [next(iter(o)) for o in orbs if len(o) == 1]
        if len(kept) == 1: forced += 1; a = kept[0]
        elif kept: several += 1; a = min(kept, key=repr)
        else:
            k = min(len(o) for o in orbs); bits += math.log2(k); choices += 1
            a = min(next(o for o in orbs if len(o) == k), key=repr)
        W.add(a); steps += 1
    return steps, forced, several, choices, bits, len(W)
def fewest(G):
    """The fewest supplied bits to make every thing one act at a time. At each world a law that singles out nothing may make
    any kept act for free, or spend log2 k bits to pick in an orbit of k. Search: at a world with no symmetry, follow a kept
    act whose result has no symmetry, if there is one (no branching); elsewhere try every orbit (kept ones for free, the
    others at their cost), with memory on worlds and a bound. Exact as a minimum over the histories it tries: every choice at
    a world with a symmetry, and at worlds with none a free act that keeps it so, when there is one."""
    memo = {}
    def best(W, bound):
        key = frozenset(W)
        if key in memo: return memo[key]
        R = ready(W)
        if not R: return 0.0
        H = stab(W, G)
        if len(H) == 1:
            a = next((a for a in R if len(stab(W | {a}, G)) == 1), None)
            if a is not None:
                v = best(W | {a}, bound); memo[key] = v; return v
        orbs = orbits(R, H); out = math.inf
        for o in sorted(orbs, key=lambda o: (len(o), repr(min(o, key=repr)))):
            c = 0.0 if len(o) == 1 else math.log2(len(o))
            if c >= min(out, bound): continue
            v = c + best(W | {min(o, key=repr)}, min(out, bound) - c)
            out = min(out, v)
        memo[key] = out; return out
    return best({'x', 'y'}, 10.0)
def lower(G, n=3):
    """Exhaustive lower bound: the fewest bits any history spends in its first n acts (one act per orbit suffices, since the
    acts of one orbit lead to worlds that the symmetries carry to each other)."""
    def go(W, k):
        R = ready(W)
        if not R or k == 0: return 0.0
        orbs = orbits(R, stab(W, G))
        return min((0.0 if len(o) == 1 else math.log2(len(o))) + go(W | {min(o, key=repr)}, k - 1) for o in orbs)
    return go({'x', 'y'}, n)
def twin_forced(G):
    W = {'x', 'y', ('x', 'y')}; orbs = orbits(ready(W), stab(W, G))
    return [next(iter(o)) for o in orbs if len(o) == 1]
def main():
    out = []
    for name, G in (('G1 = {1, s}', G1), ('G2 = {1, s, r, sr}', G2)):
        rows, n = in_step(G)
        out.append(f'== {name}')
        out.append(f'1. in step: {n} things at the end; per round (things, symmetries of the world, ready acts, kept ready acts, orbit sizes, round kept whole):')
        for r in rows: out.append(f'   {r}')
        steps, forced, several, choices, bits, n2 = one_at_a_time(G)
        out.append(f'2. one act at a time, a history that makes the least kept act: {steps} acts ({n2} things); one kept act (forced): {forced}; '
                   f'several kept: {several}; no kept act, supplied choice: {choices}, bits spent: {bits:g}')
        out.append(f'3. fewest supplied bits to make every thing one act at a time (search described in fewest): {fewest(G):g}; '
                   f'no history spends fewer than {lower(G):g} in its first three acts')
        k = twin_forced(G)
        out.append(f'4. after the first act [x, y], the kept ready acts: ' + (str(k) if len(k) <= 3 else f'{len(k)} (all: the world has no symmetry left)'))
    return out
if __name__ == '__main__':
    print('\n'.join(main()))
