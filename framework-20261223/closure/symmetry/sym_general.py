#!/usr/bin/env python3
"""The symmetry law of selection over every support on three bits (framework session). Standard library only.
Model: closure/midnight/link_general.py (cases {0,1}^3, the seven parity questions, every nonempty support, sends as there;
a send the receiver would refuse is not a move). Sends made at once: the receiver keeps the cases that fit all of them; if it
keeps none, the whole step is refused ("An attempted restriction with empty support is refused", house-29203 Runtime.md).
Symmetries (declared premise S, nothing new): the affine maps x -> Mx + t of the cases (M invertible over F2), which carry
parity questions to parity questions and keep every answer up to a fixed flip; optionally the exchange of the two roles.
Variants: full (affine x roles, 2,688), affine (1,344), linear x roles (336), translations x roles (16), none (1)."""
import itertools, os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path[:0] = [HERE, os.path.join(HERE, '..', 'midnight')]
import link_general as Gm
from sym_core import Analysis
def mapply(M, x): return sum(((bin(M[i] & x).count('1') & 1) << i) for i in range(3))
def transpose(M): return [sum((((M[j] >> i) & 1) << j) for j in range(3)) for i in range(3)]
def inv(M): return next(list(N) for N in itertools.product(range(8), repeat=3) if all(mapply(M, mapply(list(N), x)) == x for x in range(8)))
MATS = [list(r) for r in itertools.product(range(8), repeat=3) if len({mapply(list(r), x) for x in range(8)}) == 8]
I3 = [1, 2, 4]
AFF = []
for M in MATS:
    Mti = inv(transpose(M))
    for t in range(8):
        cases = tuple(mapply(M, x) ^ t for x in range(8))
        qmap = tuple([0] + [mapply(Mti, q) for q in range(1, 8)])
        flip = tuple([0] + [bin(qmap[q] & t).count('1') & 1 for q in range(1, 8)])
        AFF.append((cases, qmap, flip, M == I3, t == 0))
assert len(AFF) == 1344
assert all(Gm.ask(a[1][q], a[0][x]) == Gm.ask(q, x) ^ a[2][q] for a in AFF for q in range(1, 8) for x in range(8))
SUP = [frozenset(c) for n in range(1, 9) for c in itertools.combinations(range(8), n)]
def img(a, U): return frozenset(a[0][x] for x in U)
class Model:
    def __init__(self, which, roles):
        self.els = [i for i, a in enumerate(AFF) if which == 'affine' or (which == 'linear' and a[4]) or (which == 'translations' and a[3]) or (which == 'none' and a[3] and a[4])]
        self.roles = roles; self.memo = {}
        self.fix = {U: 0 for U in SUP}; self.to = {U: {} for U in SUP}
        for j, i in enumerate(self.els):
            for U in SUP:
                V = img(AFF[i], U)
                if V == U: self.fix[U] |= 1 << j
                self.to[U][V] = self.to[U].get(V, 0) | (1 << j)
    def stab(self, s):
        A, B = s; out = []
        m = self.fix[A] & self.fix[B]
        out += [(self.els[j], 0) for j in range(len(self.els)) if m >> j & 1]
        if self.roles:
            m = self.to[A].get(B, 0) & self.to[B].get(A, 0)
            out += [(self.els[j], 1) for j in range(len(self.els)) if m >> j & 1]
        return out
    def act_send(self, g, m):
        i, r = g; a = AFF[i]; d, q, v = m
        return ({'AB': 'BA', 'BA': 'AB'}[d] if r else d, a[1][q], v ^ a[2][q])
    def act_state(self, g, s):
        i, r = g; A, B = img(AFF[i], s[0]), img(AFF[i], s[1])
        return (B, A) if r else (A, B)
    def productive(self, s): return Gm.productive(*s)
    def apply_set(self, s, U):
        A, B = s
        for d, q, v in U:
            if d == 'AB': B = Gm.restrict(B, q, v)
            else: A = Gm.restrict(A, q, v)
        return None if not A or not B else (A, B)
    def terminals(self, s): return Gm.terminals(*s)
    def key(self, s): return (sorted(s[0]), sorted(s[1]))
    def size(self, s): return (len(s[0]) + len(s[1]), sorted(s[0]), sorted(s[1]))
def fmt(d): return ', '.join(f'{k}: {v}' for k, v in sorted(d.items()))
def main():
    out = []
    agree = [(A, B) for A in SUP for B in SUP if A & B]
    dis = [(A, B) for A in SUP for B in SUP if not A & B]
    for which, roles in (('affine', True), ('affine', False), ('linear', True), ('translations', True), ('none', False)):
        M = Model(which, roles); An = Analysis(M)
        name = which + (' x roles' if roles else '')
        ra = An.agreeing(agree); rd = An.disagreeing(dis)
        out.append(f'== symmetries: {name} ({len(M.els) * (2 if roles else 1)} maps)')
        out.append(f'agreeing pairs with a productive send: {ra["n"]}')
        out.append(f'  1. next send forced by the symmetry (exactly one fixed send): {ra["forced"]} (only one productive send at all: {ra["forced_single"]})')
        out.append(f'  2. two or more fixed sends (a law that singles out nothing exists, but must still choose): {ra["several"]}')
        out.append(f'  3. no fixed send (no law that singles out nothing can pick one send): {ra["tie"]}; least orbit: {fmt(ra["tie_orbit"])}')
        out.append(f'  4. all productive sends in one orbit (the weight of the next send is forced, equal): {ra["one_orbit"]}')
        out.append(f'  5. all productive sends made at once refused: {ra["instep_refused"]}; states where no law that singles out nothing completes: {ra["nf_false"]}')
        out.append(f'disagreeing pairs: {rd["n"]}; the order changes the end: {rd["orderdep"]}')
        out.append(f'  6. some end fixed by the symmetry: {rd["fixed_end"]}; no end fixed: {rd["no_fixed_end"]}; least end orbit there: {fmt(rd["least_end_orbit"])}')
        out.append(f'  7. no law that singles out nothing completes (every step it may take is refused, or leads to such a state): {rd["nf_false"]} (of them order-dependent: {rd["nf_false_orderdep"]})')
        out.append(f'  8. of the pairs with no fixed end, all ends in one orbit, so every law that singles out nothing and picks at random gives each end the same weight: {rd["one_end_orbit"]} (weights {fmt(rd["weights"])})')
        out.append(f'  9. pairs with no fixed end where a law that singles out nothing still completes: {rd["nf_but_no_fixed"]} (must be 0: such a law ends at a fixed end)')
        out.append(f' 10. pairs with no fixed end where supplying one end of a least orbit as a label lets the law complete: {rd.get("label_enough", 0)} of {rd["no_fixed_end"]}')
        out.append(f' 11. a fixed end exists, yet no law that singles out nothing completes: {rd["nf_false"] - rd["no_fixed_end"]}')
        if rd['smallest']:
            (A, B), T = rd['smallest']
            out.append(f'  smallest pair with no fixed end: A = {sorted(A)}, B = {sorted(B)}; ends: ' + '; '.join(f'A {sorted(a)} B {sorted(b)}' for a, b in sorted(T, key=M.key)))
    return out
if __name__ == '__main__':
    print('\n'.join(main()))
