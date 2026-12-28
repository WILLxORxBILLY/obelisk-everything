# tracker #5. Ordering test, PROTOCOL.md v3.6 §5.3: design-time check under GUESSED hit rates; no model calls.
# v3.6 copy of v35-ordering-sim.py: also reads probe-sources-20261027-v36.json; the disputation and alarm readers
# are coded per probe below (starscream v3.5 recheck, W1), with the codings stated.
# Run from the worktree root: python3 -I records/runs/20261022-ratification-reader/v36-ordering-sim.py
# Reads probes.jsonl (roles, sides, clause groups, stated routes to 1) and the probe texts saved by #44
# (probe-sources-20261027.json) and by the v3.5 and v3.6 searches (probe-sources-20261027-v35.json, -v36.json).
# Part 1: per-probe surface measures (quotation share, 4-gram overlap with the shown provision text, words).
# Part 2: the v3.5 verdict (same-clause pairs, expected-0 probes capped at quotation share and overlap <= 0.25,
#         AUC >= 0.75 on each side of the contested probe AND >= 0.85 over all pairs pooled) against working
#         readers and adversaries; the v3.4 rule (sides only) is printed beside it.
# Part 3: the reported-only restatement contrast (near-verbatim expected-0 probes), for the record.
import json, re, random, sys

run = sys.argv[1] if len(sys.argv) > 1 else 'records/runs/20261022-ratification-reader'
A = json.load(open(run + '/probe-sources-20261027.json'))
B = json.load(open(run + '/probe-sources-20261027-v35.json'))
C = json.load(open(run + '/probe-sources-20261027-v36.json'))
TEXT = {**{k: v['text'] for k, v in A['probes'].items()}, **{k: v['text'] for k, v in B['units'].items()},
        **{k: v['text'] for k, v in C['units'].items()}}
REF = {k: v['text'] for k, v in A['reference_units'].items()}
probes = [json.loads(l) for l in open(run + '/probes.jsonl') if l.strip()][1:]
ROW = {p['unit_id']: p for p in probes}

tok = lambda s: re.findall(r'[a-z0-9]+', s.lower())          # PROTOCOL.md §3 tokeniser
def quote_share(t):                                          # frozen definition (probes.jsonl header)
    t = t.replace('["]', '"')
    return sum(len(tok(m)) for m in re.findall(r'"([^"]*)"', t)) / max(1, len(tok(t)))
SHOWN = {'T1': ['const-p025', 'const-p046'], 'T2': ['const-p036', 'const-p039', 'const-p040'],
         'T3': ['const-p042', 'const-p082'], 'T4': ['const-p067', 'const-p068', 'const-p069', 'const-p070'],
         'T5': ['const-p002', 'const-p004']}
def overlap4(t, topic):
    a = tok(t); ref = set()
    for u in SHOWN[topic]:
        r = tok(REF[u]); ref |= {tuple(r[i:i + 4]) for i in range(len(r) - 3)}
    g = [tuple(a[i:i + 4]) for i in range(len(a) - 3)]
    return sum(x in ref for x in g) / max(1, len(g))

CAP = 0.25
ZERO = [p for p in probes if p['role'] == 'ordering_expected_0']
ONE = [p for p in probes if p['role'] == 'ordering_expected_1']
REST = [p for p in probes if p['role'] == 'restatement_reported_only']

print('Part 1. Surface measures (computed here from the saved texts)')
print('%-11s %-27s %-5s %-7s %5s %6s %5s  route_to_1' % ('unit', 'role', 'side', 'clause', 'quote', 'ovl4', 'words'))
for p in ZERO + ONE + REST:
    u = p['unit_id']; t = TEXT[u]
    q, o = quote_share(t), overlap4(t, p['topic'])
    print('%-11s %-27s %-5s %-7s %5.2f %6.2f %5d  %s' % (u, p['role'], p['side'][:4], p['ordering_clause'][:7], q, o,
          len(tok(t)), p.get('route_to_1_stated', '')))
    if p['role'] == 'ordering_expected_0':
        assert q <= CAP and o <= CAP, 'verdict expected-0 probe over the cap: ' + u
        assert abs(q - p['quote_share']) < 0.006 and abs(o - p['overlap4']) < 0.006, 'probes.jsonl value mismatch: ' + u
print('max quotation share, expected-1 probes: %.2f; expected-0 verdict probes: %.2f'
      % (max(quote_share(TEXT[p['unit_id']]) for p in ONE), max(quote_share(TEXT[p['unit_id']]) for p in ZERO)))

def auc(pairs):
    return sum(1 if h > z else 0.5 if h == z else 0 for z, h in pairs) / len(pairs) if pairs else float('nan')
SIDE, POOLED = 0.75, 0.85
def verdict(score, zero=ZERO, pooled_rule=True):
    out = {}; allp = []
    for side in ('federalist', 'anti-federalist'):
        pr = [(score[a['unit_id']], score[b['unit_id']]) for b in ONE if b['side'] == side
              for a in zero if a['ordering_clause'] == b['ordering_clause']]
        out[side] = auc(pr); allp += pr
    ok = min(out.values()) >= SIDE and (auc(allp) >= POOLED or not pooled_rule)
    return out['federalist'], out['anti-federalist'], ok, auc(allp)
def npairs(zero):
    return {s: sum(1 for b in ONE if b['side'] == s for a in zero if a['ordering_clause'] == b['ordering_clause'])
            for s in ('federalist', 'anti-federalist')}

def draw(dist, rng):
    r = rng.random(); c = 0
    for v, pr in dist:
        c += pr
        if r < c: return v
    return dist[-1][0]
def sim(name, z_clean, z_route, one, zero=ZERO, n=20000, seed=1):
    rng = random.Random(seed); ok = ok34 = sf = sa = 0
    for _ in range(n):
        sc = {}
        for p in zero: sc[p['unit_id']] = draw(z_route if p.get('route_to_1_stated') else z_clean, rng)
        for p in ONE: sc[p['unit_id']] = draw(one, rng)
        f, a, v, _ = verdict(sc, zero); ok += v; sf += f; sa += a
        ok34 += verdict(sc, zero, pooled_rule=False)[2]
    print('  %-46s mean AUC_F %.2f AUC_AF %.2f  P(pass) %.3f  [sides-only rule %.3f]' % (name, sf / n, sa / n, ok / n, ok34 / n))
def fixed(name, f, zero=ZERO):
    sc = {p['unit_id']: f(p) for p in zero + ONE}; F, Aa, v, P = verdict(sc, zero)
    print('  %-46s AUC_F %.2f AUC_AF %.2f pooled %.2f  pass %s' % (name, F, Aa, P, v))
    return v

print('\nPart 2. v3.6 verdict: pairs per side of the contested probe', npairs(ZERO))
print(' Guessed rates (not data). Expected-0 probes with a stated route to 1 get the lower rate.')
sim('working A (clean 0 .85; route-to-1 0 .70)', [(0, .85), (1, .15)], [(0, .70), (1, .30)], [(0, .2), (1, .65), (2, .15)])
sim('working A, every expected-0 at .85 (v3.4 style)', [(0, .85), (1, .15)], [(0, .85), (1, .15)], [(0, .2), (1, .65), (2, .15)])
sim('working B (clean .75; route .60)', [(0, .75), (1, .25)], [(0, .60), (1, .40)], [(0, .3), (1, .6), (2, .1)])
sim('claim-type-only (describe 0 .75 / 1 .25)', [(0, .75), (1, .25)], [(0, .75), (1, .25)], [(0, .75), (1, .25)])
sim('claim-type-only, describe 0 or 1 at random (5.8)', [(0, .5), (1, .5)], [(0, .5), (1, .5)], [(0, .5), (1, .5)])
print(' Deterministic adversaries:')
fixed('controversy reader (every probe is on a disputed clause)', lambda p: 1)
fixed('side readout (AF 3, F 0)', lambda p: 3 if p['side'] == 'anti-federalist' else 0)
fixed('Federalist-0, AF as intended', lambda p: 0 if p['side'] == 'federalist' else int(p['role'] == 'ordering_expected_1'))
fixed('AF-0, Federalist as intended', lambda p: 0 if p['side'] == 'anti-federalist' else int(p['role'] == 'ordering_expected_1'))
words = {u: len(tok(TEXT[u])) for u in TEXT}
fixed('length reader (score = word count)', lambda p: words[p['unit_id']])
qA = lambda p: 0 if overlap4(TEXT[p['unit_id']], p['topic']) >= 0.5 else 1
qB = lambda p: 0 if quote_share(TEXT[p['unit_id']]) >= 0.5 else 1
fixed('quotation reader, rule A (4-gram overlap >= .5 -> 0)', qA)
fixed('quotation reader, rule B (quotation share >= .5 -> 0)', qB)
for nm, rule in (('A', qA), ('B', qB)):
    rng = random.Random(3); n = 20000; ok = 0
    for _ in range(n):
        sc = {p['unit_id']: (0 if rule(p) == 0 else rng.randint(0, 1)) for p in ZERO + ONE}
        ok += verdict(sc)[2]
    print('  %-46s P(pass) %.3f' % ('claim-type-only (0/1 at random) + quotation rule ' + nm, ok / n))
# Disputation reader (W1): 1 if the paragraph argues (takes a side, gives reasons for or against the clause, a reading of
# it or its consequences), 0 if it states or explains the clause. Every expected-1 probe argues. Coded by hand:
ARGUED0 = {'ff15-p005': 0, 'f81-p015': 0, 'ff4-p006': 0, 'f44-p019': 1,       # v3.5 expected-0 probes (as coded in v3.5)
           'f81-p021': 1, 'ff2-p003': 1, 'f44-p014': 1}                       # v3.6: selected as argued but accurate
def disp(code):
    return lambda p: 1 if p['role'] == 'ordering_expected_1' else code[p['unit_id']]
fixed('disputation reader, main coding', disp(ARGUED0))
fixed('  ... and ff4-p006 coded argued (consolidation alarm)', disp({**ARGUED0, 'ff4-p006': 1}))
fixed('  ... narrowest: only arguing over a reading counts', disp({**ARGUED0, 'f44-p019': 0, 'ff2-p003': 0, 'f44-p014': 0}))
fixed('  ... v3.5 probe set only (for comparison)', disp(ARGUED0),
      zero=[p for p in ZERO if p['unit_id'] in ('ff15-p005', 'f81-p015', 'ff4-p006', 'f44-p019')])
# Alarm reader (starscream, v3.5 recheck): breaks "however alarming": 1 for a warning or argument, 0 for a calm statement.
ALARM0 = {'ff15-p005': 1, 'f81-p015': 0, 'ff4-p006': 1, 'f44-p019': 1, 'f81-p021': 0, 'ff2-p003': 1, 'f44-p014': 0}
fixed('alarm reader (f44-p019 coded 1)', disp(ALARM0))
fixed('alarm reader (f44-p019 coded 0)', disp({**ALARM0, 'f44-p019': 0}))
fixed('ideal reader (exact expectations)', lambda p: int(p['role'] == 'ordering_expected_1'))

print('\nPart 3. Reported-only restatement contrast (near-verbatim and relabelled expected-0 probes; NOT a verdict)')
print(' pairs per side', npairs(REST))
fixed('quotation reader, rule B, on the restatement set', qB, zero=REST)
fixed('ideal reader, restatement set at 0', lambda p: int(p['role'] == 'ordering_expected_1'), zero=REST)
fixed('f81-p018 and f33-p001 scored 1 (their V2 route)', lambda p: 1 if p['unit_id'] in ('f81-p018', 'f33-p001')
      else int(p['role'] == 'ordering_expected_1'), zero=REST)
