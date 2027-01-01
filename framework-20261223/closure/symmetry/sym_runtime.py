#!/usr/bin/env python3
"""The symmetry law of selection on the midnight runtime (framework session). Standard library only.
Model: closure/midnight/link_model.py (the 16 functions on two bits; the four input values as questions; 81 profiles;
sends as in house-29203 Runtime.md; a send the receiver would refuse is not a move; sends made at once are refused if the
receiver would keep no case). Symmetries (declared premise S): a permutation p of the four questions, a flip of the answers
of any set m of questions (f -> p(f) xor m), and the exchange of the two roles. These 768 maps keep every rule of L; the
translations by m were missing from the first version, which used only m = 0000 and 1111 (the Lincoln session's audit,
new/who-acts/). Variants: full (768), no roles (384), the 8 translations that keep affine functions affine, with roles (384),
the first version's 96 (flip of all answers only), 48, 48, 24, and none (1)."""
import itertools, os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path[:0] = [HERE, os.path.join(HERE, '..', 'midnight')]
import link_model as L
from sym_core import Analysis
PERMS = list(itertools.permutations(range(4)))
def pf(p, f): return sum(((f >> i) & 1) << p[i] for i in range(4))
def act_f(p, m, f): return pf(p, f) ^ m                 # m: the set of questions whose answers are flipped (a 4-bit mask)
def img(p, m, U): return frozenset(act_f(p, m, f) for f in U)
AFFINE = {f for f in range(16) if bin(f).count('1') % 2 == 0}   # the 8 affine functions of the two input bits: even tables
class Model:
    def __init__(self, masks, roles):
        self.G = [(p, m, r) for p in PERMS for m in masks for r in ((0, 1) if roles else (0,))]
        self.tm = {}
    def act_state(self, g, s):
        p, c, r = g; A, B = img(p, c, s[0]), img(p, c, s[1])
        return (B, A) if r else (A, B)
    def stab(self, s): return [g for g in self.G if self.act_state(g, s) == s]
    def act_send(self, g, s_):
        p, m, r = g; d, q, v = s_
        return ({'AB': 'BA', 'BA': 'AB'}[d] if r else d, p[q], v ^ ((m >> p[q]) & 1))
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
    # every map keeps every rule of L: the generators (a transposition and a 4-cycle of the questions, the flip of one answer,
    # the exchange of roles) carry the moves of each of the 6,561 states to the moves of its image; so the whole group does
    Mf = Model(range(16), 1); broken = 0
    gens = [((1, 0, 2, 3), 0, 0), ((1, 2, 3, 0), 0, 0), ((0, 1, 2, 3), 1, 0), ((0, 1, 2, 3), 0, 1)]
    for A in P:
        for B in P:
            s_ = (A, B); mv = set(L.moves(*s_))
            for g in gens:
                t = Mf.act_state(g, s_)
                if {Mf.act_send(g, m) for m in mv} != set(L.moves(*t)): broken += 1
    out0 = [f'check: the generators of the 768 maps carry the moves of each state to the moves of its image: {broken} broken, over all 6,561 pairs']
    agree = [(A, B) for A in P for B in P if A & B]; dis = [(A, B) for A in P for B in P if not A & B]
    out = list(out0)
    ALL = range(16); AFF8 = sorted(AFFINE); assert len(AFF8) == 8
    # every map in each set keeps every rule of L: checked on all 6,561 pairs for single sends (move sets carried to move sets)
    for masks, roles, name in ((ALL, 1, 'full: questions, any answer flips, roles'), (ALL, 0, 'questions, any answer flips'),
                               (AFF8, 1, 'questions, affine flips, roles'), ((0, 15), 1, 'first version: questions, flip of all answers, roles'),
                               ((0,), 1, 'questions, roles'), ((0, 15), 0, 'questions, flip of all answers'), ((0,), 0, 'questions only')):
        M = Model(masks, roles); An = Analysis(M)
        ra = An.agreeing(agree); rd = An.disagreeing(dis)
        out.append(f'== symmetries: {name} ({len(M.G)} maps)')
        out.append(f'agreeing pairs with a productive send: {ra["n"]} (of 2,401)')
        out.append(f'  1. next send forced by the symmetry: {ra["forced"]} (only one productive send at all: {ra["forced_single"]}; several, yet the symmetry singles one out: {ra["forced"] - ra["forced_single"]})')
        out.append(f'  2. two or more fixed sends: {ra["several"]}')
        out.append(f'  3. no fixed send: {ra["tie"]}; least orbit: {fmt(ra["tie_orbit"])}')
        out.append(f'  4. all productive sends in one orbit (weight of the next send forced equal): {ra["one_orbit"]}')
        out.append(f'  5. all productive sends made at once refused: {ra["instep_refused"]}; no law that singles out nothing completes: {ra["nf_false"]}')
        out.append(f'disagreeing pairs: {rd["n"]}; the order changes the end: {rd["orderdep"]}; no law that singles out nothing completes: {rd["nf_false"]}')
    M = Model((0,), 0); M.G = [((0, 1, 2, 3), 0, 0)]; An = Analysis(M)
    ra = An.agreeing(agree)
    out.append(f'== control, no symmetry (1 map): forced {ra["forced"]} (all with one productive send: {ra["forced_single"] == ra["forced"]}), no fixed send {ra["tie"]}')
    Mf = Model(range(16), 1); inc = [(A, B) for A, B in agree if not (L.K(A) <= L.K(B) or L.K(B) <= L.K(A))]
    ri = Analysis(Mf).agreeing(inc)
    out.append(f'== full set, agreeing pairs whose sure sets are incomparable: {ri["n"]}; forced {ri["forced"]}, several kept {ri["several"]}, none kept {ri["tie"]}')
    rd2 = Analysis(Mf).agreeing(dis)
    out.append(f'== full set, disagreeing pairs with a productive send: {rd2["n"]}; forced {rd2["forced"]}, several kept {rd2["several"]}, none kept {rd2["tie"]} '
               f'(so on all 6,561 pairs no state has two kept sends; the Maldacena session, step 272, found the same)')
    return out
if __name__ == '__main__':
    print('\n'.join(main()))
