#!/usr/bin/env python3
"""Writes the native .obl checks of SYMMETRY-LAW.md from the models (framework session). One model per file; only dictionary
words (model, case, read, other, change, force, prove, refute). Only the base columns and their images under one symmetry are
typed data, computed here; every end, every joint step and every equality is written with other and change and judged by the
native language. An empty fibre is "infeasible", which the language refutes, so "refute force(S, 1, unit, 1)" says that the
support S is empty and "prove force(S, 1, unit, 1)" says that it is not."""
import itertools, os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path[:0] = [HERE, os.path.join(HERE, '..', 'midnight')]
import sym_general as SG, sym_runtime as SR
os.chdir(HERE); os.makedirs('obl', exist_ok=True)
def col(name, v): return f'read {name} = [{",".join(str(int(b)) for b in v)}]'
def model(name, n, prefix='c'): return [f'model {name} {{', ' case [' + ','.join(f'{prefix}{i}' for i in range(n)) + ']', '}']
def eq(a, b): return f'prove force(unit, 1, other({a}, {b}), 0)'
def neq(a, b): return f'refute force(unit, 1, other({a}, {b}), 0)'
def empty(s): return f'refute force({s}, 1, unit, 1)'
def nonempty(s): return f'prove force({s}, 1, unit, 1)'
par = lambda q, x: bin(q & x).count('1') & 1
def image(a, c):                      # the column c carried by the affine map a: (a.c)(a(x)) = c(x)
    out = [0] * 8
    for x in range(8): out[a[0][x]] = c[x]
    return out
# S1. The smallest tie: A = {0}, B = {1, 2}; the exchange of bits 0 and 1 keeps both and swaps the two ends.
sig = next(a for a in SG.AFF if a[0][:3] == (0, 2, 1) and a[0][4] == 4)
P = {q: [par(q, x) for x in range(8)] for q in range(1, 8)}
A = [x == 0 for x in range(8)]; B = [x in (1, 2) for x in range(8)]
L = ['# S1. The smallest symmetric tie (three bits; sym_general.log). A = {0} is sure of every parity; B = {1, 2}; they disagree.',
     '# A may send q1, q2, q5 or q6; each alone is accepted and ends the link. The exchange s of bits 0 and 1 keeps A and B,',
     '# carries q1 to q2 and q5 to q6, and swaps the two ends. Every set of sends that s keeps is refused when made at once.'] + model('Tie', 8)
L += [col('unit', [1] * 8), col('A', A), col('B', B)] + [col(f'p{q}', P[q]) for q in (1, 2, 3, 5, 6)]
L += ['# images under s (typed data, computed from s)', col('As', image(sig, A)), col('Bs', image(sig, B))] + [col(f'p{q}s', image(sig, P[q])) for q in (1, 5)]
L += ['read n1 = other(p1, unit)', 'read n2 = other(p2, unit)', 'read n5 = other(p5, unit)', 'read n6 = other(p6, unit)',
      'read e1 = change(B, n1)', 'read e2 = change(B, n2)', 'read e5 = change(B, n5)', 'read e6 = change(B, n6)',
      'read e1s = change(Bs, other(p1s, unit))']
L += ['# they disagree: no common case; A is sure of q3 = 0 and B of q3 = 1, so B sends only what A refuses',
      empty('change(A, B)'), 'prove force(A, 1, p3, 0)', 'prove force(B, 1, p3, 1)', empty('change(A, p3)'),
      '# A is sure of q1 and q2 (answer no); B is sure of neither',
      'prove force(A, 1, p1, 0)', 'prove force(A, 1, p2, 0)', 'refute force(B, 1, p1, 0)', 'refute force(B, 1, p1, 1)',
      'refute force(B, 1, p2, 0)', 'refute force(B, 1, p2, 1)',
      '# s keeps A and B, and carries q1 to q2 and q5 to q6', eq('A', 'As'), eq('B', 'Bs'), eq('p1s', 'p2'), eq('p5s', 'p6'),
      '# each send alone is accepted; q1 and q5 end at {2}, q2 and q6 at {1}; the two ends differ',
      nonempty('e1'), nonempty('e2'), eq('e5', 'e1'), eq('e6', 'e2'), neq('e1', 'e2'),
      '# s swaps the two ends, so no end is kept by the symmetry', eq('e1s', 'e2'),
      '# every set of sends that s keeps ({q1, q2}, {q5, q6}, all four) is refused when made at once: "all of it" cannot break the tie',
      empty('change(e1, n2)'), empty('change(e5, n6)'), empty('change(change(e1, n2), change(n5, n6))')]
open('obl/S1_tie.obl', 'w').write('\n'.join(L) + '\n')
# S2. An agreeing tie: A = {0}, B = {0, 1}. A may send q1, q3, q5, q7; the symmetry moves each to the others, so no one send
# can be chosen without a name; all four at once are accepted and give the forced end.
tau = next(a for a in SG.AFF if a[0][0] == 0 and a[0][1] == 1 and a[1][1] == 3)
A = [x == 0 for x in range(8)]; B = [x in (0, 1) for x in range(8)]; e0 = [x == 0 for x in range(8)]
L = ['# S2. An agreeing tie (three bits). A = {0}, B = {0, 1}. A may send q1, q3, q5 or q7 (answer no), and each gives B = {0}.',
     '# The symmetry t (a linear map that keeps 0 and 1) carries q1 to q3. All four at once are accepted and give the same end.'] + model('AgreeTie', 8)
L += [col('unit', [1] * 8), col('A', A), col('B', B), col('e0', e0)] + [col(f'p{q}', P[q]) for q in (1, 3, 5, 7)]
L += ['# images under t (typed data, computed from t)', col('At', image(tau, A)), col('Bt', image(tau, B)), col('p1t', image(tau, P[1]))]
L += [f'read n{q} = other(p{q}, unit)' for q in (1, 3, 5, 7)] + [f'read e{q} = change(B, n{q})' for q in (1, 3, 5, 7)]
L += ['read all4 = change(change(B, n1), change(change(n3, n5), n7))']
L += ['# they agree: a common case', nonempty('change(A, B)'),
      '# t keeps A and B and carries q1 to q3; the sends are on different questions', eq('A', 'At'), eq('B', 'Bt'), eq('p1t', 'p3'), neq('p1', 'p3'),
      '# whichever single send is made, the end is the same: B = {0}', eq('e1', 'e0'), eq('e3', 'e0'), eq('e5', 'e0'), eq('e7', 'e0'),
      '# all four at once are accepted and give that end', nonempty('all4'), eq('all4', 'e0')]
open('obl/S2_agree_tie.obl', 'w').write('\n'.join(L) + '\n')
# S3. The runtime: the smallest state where the symmetry (all 768 maps) singles out one send among several (sym_runtime.log, item 1).
M = SR.Model(range(16), 1)
Psup = [SR.L.support(p) for p in SR.L.PROFILES]
best = None
from sym_core import orbits
for Aa in Psup:
    for Bb in Psup:
        if not Aa & Bb: continue
        s = (Aa, Bb); pr = M.productive(s)
        if len(pr) < 2: continue
        H = M.stab(s); orbs = orbits(pr, H, M.act_send)
        if sum(1 for o in orbs if len(o) == 1) != 1: continue
        key = (len(Aa) + len(Bb), sorted(Aa), sorted(Bb))
        if best is None or key < best[0]: best = (key, s, pr, H, orbs)
_, (Aa, Bb), pr, H, orbs = best
fixed = next(min(o) for o in orbs if len(o) == 1)
moved = sorted(min(o) for o in orbs if len(o) > 1)
def fimg(g, c):                         # image of a column over the 16 functions under g = (p, c, r); roles ignored for columns
    p, cc, r = g; out = [0] * 16
    for f in range(16): out[SR.act_f(p, cc, f)] = c[f]
    return out
colA = [f in Aa for f in range(16)]; colB = [f in Bb for f in range(16)]
Q = {q: [(f >> q) & 1 for f in range(16)] for q in range(4)}
L = [f'# S3. The runtime (16 functions; questions = the four inputs). The smallest state where the symmetry singles out one send among',
     f'# several: A = {sorted(Aa)}, B = {sorted(Bb)}; productive sends {pr}; the one fixed by every symmetry of the state: {fixed}.',
     '# For each other send, one symmetry of the state that moves it is written out; each keeps A and B and the fixed send.'] + model('RuntimePick', 16, 'f')
L += [col('unit', [1] * 16), col('A', colA), col('B', colB)] + [col(f'q{q}', Q[q]) for q in range(4)]
judg = ['# A and B agree', nonempty('change(A, B)')]
for i, m in enumerate(moved):
    g = next(g for g in H if M.act_send(g, m) != m)
    Ag, Bg = fimg(g, colA), fimg(g, colB)
    if g[2]: Ag, Bg = Bg, Ag
    d, q, v = m; d2, q2, v2 = M.act_send(g, m); dF, qF, vF = fixed; dF2, qF2, vF2 = M.act_send(g, fixed)
    L += [col(f'A{i}', Ag), col(f'B{i}', Bg), col(f'm{i}', fimg(g, Q[q])), col(f'k{i}', fimg(g, Q[qF]))]
    judg += [f'# symmetry {i} (questions {g[0]}, answers flipped on mask {g[1]}, roles exchanged {g[2]}) keeps A and B',
             eq('A', f'A{i}'), eq('B', f'B{i}'),
             f'# it carries the question of send {m} to q{q2} (a different send), and the fixed send {fixed} to itself',
             eq(f'm{i}', f'q{q2}' if v2 == v else f'other(q{q2}, unit)'), neq(f'q{q}', f'q{q2}'),
             eq(f'k{i}', f'q{qF}' if vF2 == vF else f'other(q{qF}, unit)')]
L += judg
open('obl/S3_runtime_pick.obl', 'w').write('\n'.join(L) + '\n')
print('wrote obl/S1_tie.obl obl/S2_agree_tie.obl obl/S3_runtime_pick.obl')
