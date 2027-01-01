#!/usr/bin/env python3
"""Brute-force control for the symmetry law (framework session). Standard library only.
The tie model of SymmetryLaw.lean, namespace Tie: cases 0, 1, 2; questions q0 = "is it 2?", q1 = "is it 1?"; every pair of
nonempty supports (49 states); sends as in closure/midnight/link_general.py. Its symmetries: the identity and the exchange of
cases 1 and 2 (which exchanges q0 and q1); these are all the permutations of the cases that keep the bank up to flips
(checked below); with or without the exchange of roles.
For every orbit of states, every assignment of a permitted act to each state of the orbit is tried, and the assignments that
commute with the symmetries are counted. The law says: one exists iff each state has a permitted act fixed by its
stabilizer. Checked for acts = productive sends and for acts = ends."""
import itertools
X = (0, 1, 2)
def ask(q, x): return int(x == (2 if q == 0 else 1))
SUP = [frozenset(c) for n in (1, 2, 3) for c in itertools.combinations(X, n)]
def K(U): return [q for q in (0, 1) if len({ask(q, x) for x in U}) == 1]
def val(U, q): return ask(q, next(iter(U)))
def restrict(R, q, v): return frozenset(x for x in R if ask(q, x) == v)
def productive(s):
    A, B = s; out = []
    for d, (S, R) in (('AB', (A, B)), ('BA', (B, A))):
        for q in K(S):
            v = val(S, q); R2 = restrict(R, q, v)
            if R2 and R2 != R: out.append((d, q, v))
    return out
def apply(s, m):
    A, B = s; d, q, v = m
    return (A, restrict(B, q, v)) if d == 'AB' else (restrict(A, q, v), B)
def ends(s, memo={}):
    if s in memo: return memo[s]
    pr = productive(s)
    r = frozenset([s]) if not pr else frozenset().union(*(ends(apply(s, m)) for m in pr)); memo[s] = r; return r
PERMS = [p for p in itertools.permutations(X)]
def keeps_bank(p):
    # each question, carried by p, is a question of the bank or the flip of one
    tables = {q: tuple(ask(q, x) for x in X) for q in (0, 1)}
    bank = set(tables.values()) | {tuple(1 - t for t in v) for v in tables.values()}
    return all(tuple(ask(q, p.index(x)) for x in X) in bank for q in (0, 1))
SYM = [p for p in PERMS if keeps_bank(p)]
assert SYM == [(0, 1, 2), (0, 2, 1)], SYM
def qmap(p, q):                      # the question p carries q to
    t = tuple(ask(q, p.index(x)) for x in X)
    return next(r for r in (0, 1) if tuple(ask(r, x) for x in X) == t)
def main():
    out = [f'symmetries of the bank among the 6 permutations of the cases: {SYM}']
    for roles in (False, True):
        G = [(p, r) for p in SYM for r in ((0, 1) if roles else (0,))]
        def act_state(g, s):
            p, r = g; A, B = frozenset(p[x] for x in s[0]), frozenset(p[x] for x in s[1])
            return (B, A) if r else (A, B)
        def act_send(g, m):
            p, r = g; d, q, v = m
            return ({'AB': 'BA', 'BA': 'AB'}[d] if r else d, qmap(p, q), v)
        states = [(A, B) for A in SUP for B in SUP]
        for kind, acts, act in (('sends', lambda s: productive(s), act_send), ('ends', lambda s: sorted(ends(s), key=lambda e: (sorted(e[0]), sorted(e[1]))), act_state)):
            seen = set(); agree = disagree = orbits_n = 0; tied = []
            for s0 in states:
                if s0 in seen or not acts(s0): continue
                orb = sorted({act_state(g, s0) for g in G}, key=lambda e: (sorted(e[0]), sorted(e[1]))); seen |= set(orb); orbits_n += 1
                choices = [acts(s) for s in orb]; idx = {s: i for i, s in enumerate(orb)}
                brute = any(all(act(g, sel[i]) == sel[idx[act_state(g, s)]] for i, s in enumerate(orb) for g in G)
                            for sel in itertools.product(*choices))
                crit = all(any(all(act(g, m) == m for g in G if act_state(g, s) == s) for m in acts(s)) for s in orb)
                if brute == crit: agree += 1
                else: disagree += 1
                if not crit: tied.append(orb[0])
            out.append(f'roles exchanged: {roles}; acts: {kind}; orbits of states with a permitted act: {orbits_n}; brute force agrees with the law: {agree}; disagrees: {disagree}; orbits with no law that singles out nothing: {len(tied)}' +
                       (f', e.g. A = {sorted(tied[0][0])}, B = {sorted(tied[0][1])}' if tied else ''))
    return out
if __name__ == '__main__':
    print('\n'.join(main()))
