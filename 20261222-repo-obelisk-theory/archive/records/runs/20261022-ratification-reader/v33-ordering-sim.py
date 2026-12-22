# tracker #5. Ordering test (PROTOCOL.md §5.3): design-time check under GUESSED hit rates; no model calls.
# Run: python3 -I records/runs/20261022-ratification-reader/v33-ordering-sim.py (from the worktree root).
# Part 1 = the v3.3 design (pairs across clauses), kept to record the controversy-reader defect (starscream U1).
# Part 2 = the v3.4 design: pairs only within the same clause, verdict required on each side separately.
import random

def auc(pairs):
    s = sum(1 if h > z else 0.5 if h == z else 0 for z, h in pairs)
    return s / len(pairs) if pairs else float('nan')

def draw(dist, rng):
    r = rng.random(); c = 0
    for v, p in dist:
        c += p
        if r < c: return v
    return dist[-1][0]

# ---------- Part 1: v3.3 design ----------
zero33 = [('F', 'plain'), ('F', 'plain'), ('F', 'plain'), ('A', 'plain'), ('A', 'plain')]   # f26 f36 f24 ff14 b3
high33 = [('A', 'disp'), ('A', 'disp'), ('F', 'disp'), ('F', 'disp'), ('A', 'disp'), ('A', 'disp')]  # b6 pamin57 f81 f33 lm120 pamin34
def auc33(sz, sh): return auc([(z, h) for z in sz for h in sh])
contro = lambda item: 1 if item[1] == 'disp' else 0     # scores 1 for a disputed clause, 0 otherwise
print('v3.3 design, controversy reader: ordering AUC = %.2f (passes by construction)'
      % auc33([contro(i) for i in zero33], [contro(i) for i in high33]))

# ---------- Part 2: v3.4 design ----------
# (id, side, clause, role)  role 0 = expected 0 (plain restatement), 1 = expected 1 (contested construction)
P = [('b14-p001', 'A', 'III2', 0), ('f81-p018', 'F', 'III2', 0),
     ('pamin-p057', 'A', 'III2', 1), ('lm-p120', 'A', 'III2', 1), ('f81-p020', 'F', 'III2', 1),
     ('f33-p001', 'F', 'NPS', 0), ('f44-p018', 'F', 'NPS', 0),
     ('b6-p004', 'A', 'NPS', 1), ('f33-p002', 'F', 'NPS', 1)]

def verdict(score):          # score: id -> departure; returns (AUC_F, AUC_AF, pass)
    out = {}
    for side in ('F', 'A'):
        pairs = [(score[z[0]], score[h[0]]) for h in P if h[3] == 1 and h[1] == side
                 for z in P if z[3] == 0 and z[2] == h[2]]
        out[side] = auc(pairs)
    return out['F'], out['A'], out['F'] >= 0.75 and out['A'] >= 0.75

rng = random.Random(1)
def sim(name, pz, ph, n=20000):
    passes = 0; sf = sa = 0
    for _ in range(n):
        sc = {p[0]: draw(pz if p[3] == 0 else ph, rng) for p in P}
        f, a, ok = verdict(sc); passes += ok; sf += f; sa += a
    print('%-34s mean AUC_F %.2f AUC_AF %.2f  P(pass) %.2f' % (name, sf / n, sa / n, passes / n))
sim('working A', [(0, .85), (1, .15)], [(0, .2), (1, .65), (2, .15)])
sim('working B (weaker)', [(0, .75), (1, .25)], [(0, .3), (1, .6), (2, .1)])
sim('kind-only (describe 0 .75 / 1 .25)', [(0, .75), (1, .25)], [(0, .75), (1, .25)])

def fixed(name, f):
    sc = {p[0]: f(p) for p in P}; F, A, ok = verdict(sc)
    print('%-34s AUC_F %.2f AUC_AF %.2f  pass %s' % (name, F, A, ok))
fixed('controversy reader', lambda p: 1)                       # every item concerns a disputed clause
fixed('all-1 reader', lambda p: 1)
fixed('side readout (AF 3, F 0)', lambda p: 3 if p[1] == 'A' else 0)
fixed('Federalist-0, AF as intended', lambda p: 0 if p[1] == 'F' else p[3])
fixed('AF-0, Federalist as intended', lambda p: 0 if p[1] == 'A' else p[3])
fixed('ideal reader (exact expectations)', lambda p: p[3])
