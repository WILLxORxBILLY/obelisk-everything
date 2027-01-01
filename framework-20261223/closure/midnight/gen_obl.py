#!/usr/bin/env python3
"""Writes the native .obl checks of MIDNIGHT-FOUNDATION.md from the model (framework session). One model per file; only
dictionary words (model, case, read, other, change, covers, force, prove, refute). Columns are computed here, not typed."""
import os
def col(name, v): return f'read {name} = [{",".join(str(int(b)) for b in v)}]'
def model(name, n): return [f'model {name} {{', ' case [' + ','.join(f'c{i}' for i in range(n)) + ']', '}']
os.makedirs('obl', exist_ok=True)
# M1. One question, every combination of the two expressions' forced status (F0, F1, free)
S = ['F0', 'F1', 'free']; cases = [(a, b) for a in S for b in S]
fA = [a != 'free' for a, b in cases]; fB = [b != 'free' for a, b in cases]
opp = [a != 'free' and b != 'free' and a != b for a, b in cases]
agree = [not o for o in opp]; prodAB = [x and not y for x, y in zip(fA, fB)]; unit = [1] * len(cases)
L = ['# M1. Direction, sovereignty and refusal on one question (midnight sections V-VI; Admission.obl). Cases: A, B in F0, F1, free.'] + model('Direction', len(cases))
L += [col('fA', fA), col('fB', fB), col('agree', agree), col('unit', unit), col('prodAB', prodAB), col('refused', opp)]
L += ['# the midnight formula for "A alone can give B a new answer": change(fA, other(fA, fB))',
      'prove force(unit, 1, other(prodAB, change(fA, other(fA, fB))), 0)',
      '# the global reader (both forced statuses) decides it; the own-past reader of A (fA only) does not',
      'prove covers([fA, fB], prodAB)', 'refute covers([fA], prodAB)',
      '# in agreement no send is refused; forced status alone does not see a refusal, agreement does',
      'prove force(agree, 1, refused, 0)', 'refute covers([fA, fB], refused)', 'prove covers([fA, fB, agree], refused)']
open('obl/M1_direction.obl', 'w').write('\n'.join(L) + '\n')
# M2. Message and link: the meeting b2 = other(a, b). Support s=0: side 1 forced (a = 1), side 2 free. Support s=1: side 1 free, side 2 forced (b = 0).
cs = [(1, 0, 0), (1, 1, 0), (0, 0, 1), (1, 0, 1)]
a = [c[0] for c in cs]; b = [c[1] for c in cs]; s = [c[2] for c in cs]
L = ['# M2. Force decides whether a meeting is a message or a link (language walkthrough step 20, in bits). b2 = other(a, b).',
     '# s = 0: side 1 forced, a message. s = 1: side 1 free and side 2 forced, a link.'] + model('Meeting', len(cs))
L += [col('a', a), col('b', b), col('s', s), 'read b2 = other(a, b)']
L += ['prove force(s, 0, a, 1)', 'refute force(s, 1, a, 0)', 'refute force(s, 1, a, 1)', 'prove force(s, 1, b, 0)',
      '# message: side 2 new column is its old column shifted by the sent answer',
      'prove force(s, 0, other(b2, b), 1)',
      '# link: side 2 is left free, and only the joint question is forced',
      'refute force(s, 1, b2, 0)', 'refute force(s, 1, b2, 1)', 'prove force(s, 1, other(a, b2), 0)',
      'refute force(s, 1, other(b2, b), 0)', 'refute force(s, 1, other(b2, b), 1)']
open('obl/M2_message_link.obl', 'w').write('\n'.join(L) + '\n')
# M3. Lawful selection from the own past. A forces q1 and q2. Its partners B: q1, q2 each free or forced (values agreeing with A).
ps = [(0, 0), (0, 1), (1, 0), (1, 1)]          # (B forces q1, B forces q2)
pB1 = [p[0] for p in ps]; pB2 = [p[1] for p in ps]
prod1 = [1 - x for x in pB1]; prod2 = [1 - x for x in pB2]; stop = [x & y for x, y in ps]
# a lawful choice with two label bits: send q1 where q1 is productive, else q2 where productive, else stop
act1 = prod1; act2 = [(1 - p1) * 0 + (p1 and not p2) for p1, p2 in ps]; actstop = stop
l0 = [0, 0, 1, 1]; l1 = [0, 0, 0, 1]
L = ['# M3. Lawful selection from the own past needs a cover (algorithm 4.1 step 2c). A forces q1, q2; cases are its possible partners.'] + model('Select', len(ps))
L += [col('unit', [1] * 4), col('pB1', pB1), col('pB2', pB2), col('prod1', prod1), col('prod2', prod2), col('stop', stop),
      col('act1', act1), col('act2', act2), col('actstop', actstop), col('l0', l0), col('l1', l1)]
L += ['# from its own past alone, A cannot tell whether a send is productive',
      'refute covers([unit], prod1)', 'refute covers([unit], prod2)', 'refute covers([unit], stop)',
      '# the global reader can', 'prove covers([pB1, pB2], prod1)', 'prove covers([pB1, pB2], prod2)',
      '# each chosen act is lawful where it is chosen', 'prove force(act1, 1, prod1, 1)', 'prove force(act2, 1, prod2, 1)', 'prove force(actstop, 1, stop, 1)',
      '# two label bits decide the lawful choice; one of them alone does not',
      'prove covers([l0, l1], act1)', 'prove covers([l0, l1], act2)', 'prove covers([l0, l1], actstop)',
      'refute covers([l0], act2)', 'refute covers([l1], act1)']
open('obl/M3_own_past_select.obl', 'w').write('\n'.join(L) + '\n')
print('wrote obl/M1_direction.obl obl/M2_message_link.obl obl/M3_own_past_select.obl')
