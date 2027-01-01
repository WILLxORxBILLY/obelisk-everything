#!/usr/bin/env python3
"""The symmetry law of selection on the midnight runtime (framework session). Standard library only.
Model: closure/midnight/link_model.py (the 16 functions on two bits; the four input values as questions; 81 profiles;
sends as in house-29203 Runtime.md; a send the receiver would refuse is not a move; sends made at once are refused if the
receiver would keep no case). Symmetries (declared premise S): a permutation p of the four inputs (these are exactly the
affine maps of the input plane, so no structure of the inputs is broken), an optional flip of every answer, and an optional
exchange of the two roles. Variants: full (96), no flip (48), no roles (48), inputs only (24), none (1)."""
import itertools, os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path[:0] = [HERE, os.path.join(HERE, '..', 'midnight')]
import link_model as L
from sym_core import Analysis
PERMS = list(itertools.permutations(range(4)))
def act_f(p, c, f): return sum((((f >> i) & 1) ^ c) << p[i] for i in range(4))
def img(p, c, U): return frozenset(act_f(p, c, f) for f in U)
class Model:
    def __init__(self, flips, roles):
        self.G = [(p, c, r) for p in PERMS for c in ((0, 1) if flips else (0,)) for r in ((0, 1) if roles else (0,))]
        self.tm = {}
    def act_state(self, g, s):
        p, c, r = g; A, B = img(p, c, s[0]), img(p, c, s[1])
        return (B, A) if r else (A, B)
    def stab(self, s): return [g for g in self.G if self.act_state(g, s) == s]
    def act_send(self, g, m):
        p, c, r = g; d, q, v = m
        return ({'AB': 'BA', 'BA': 'AB'}[d] if r else d, p[q], v ^ c)
    def productive(self, s): return [m for m in L.moves(*s) if L.apply(*s, m) != s]
    def apply_set(self, s, U):
        A, B = s
        for d, q, v in U:
            if d == 'AB': B = L.restrict(B, q, v)
            else: A = L.restrict(A, q, v)
        return None if not A or not B else (A, B)
    def terminals(self, s): return L.terminals(*s, memo=self.tm)
    def key(self, s): return (sorted(s[0]), sorted(s[1]))
    def size(self, s): return (len(s[0]) + len(s[1]), sorted(s[0]), sorted(s[1]))
def fmt(d): return ', '.join(f'{k}: {v}' for k, v in sorted(d.items()))
def main():
    P = [L.support(p) for p in L.PROFILES]
    agree = [(A, B) for A in P for B in P if A & B]; dis = [(A, B) for A in P for B in P if not A & B]
    out = []
    for flips, roles, name in ((1, 1, 'inputs, answer flip, roles'), (0, 1, 'inputs, roles'), (1, 0, 'inputs, answer flip'), (0, 0, 'inputs only')):
        M = Model(flips, roles); An = Analysis(M)
        ra = An.agreeing(agree); rd = An.disagreeing(dis)
        out.append(f'== symmetries: {name} ({len(M.G)} maps)')
        out.append(f'agreeing pairs with a productive send: {ra["n"]} (of 2,401)')
        out.append(f'  1. next send forced by the symmetry: {ra["forced"]} (only one productive send at all: {ra["forced_single"]}; several, yet the symmetry singles one out: {ra["forced"] - ra["forced_single"]})')
        out.append(f'  2. two or more fixed sends: {ra["several"]}')
        out.append(f'  3. no fixed send: {ra["tie"]}; least orbit: {fmt(ra["tie_orbit"])}')
        out.append(f'  4. all productive sends in one orbit (weight of the next send forced equal): {ra["one_orbit"]}')
        out.append(f'  5. all productive sends made at once refused: {ra["instep_refused"]}; no law that singles out nothing completes: {ra["nf_false"]}')
        out.append(f'disagreeing pairs: {rd["n"]}; the order changes the end: {rd["orderdep"]}; no law that singles out nothing completes: {rd["nf_false"]}')
    M = Model(0, 0); M.G = [((0, 1, 2, 3), 0, 0)]; An = Analysis(M)
    ra = An.agreeing(agree)
    out.append(f'== control, no symmetry (1 map): forced {ra["forced"]} (all with one productive send: {ra["forced_single"] == ra["forced"]}), no fixed send {ra["tie"]}')
    return out
if __name__ == '__main__':
    print('\n'.join(main()))
