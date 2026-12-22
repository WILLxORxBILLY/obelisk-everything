# starscream v3.4 recheck (tracker #5); updated in the v3.5 and v3.6 rechecks to read probe-sources-20261027-v35.json and -v36.json: "quotation reader" adversary against the v3.4 ordering test.
import json, re, sys, random
# Run from the worktree root: python3 -I records/runs/20261022-ratification-reader/review-v34-quote-adversary.py
run = sys.argv[1] if len(sys.argv) > 1 else 'records/runs/20261022-ratification-reader'
src = json.load(open(run + '/probe-sources-20261027.json'))
probes = [json.loads(l) for l in open(run + '/probes.jsonl') if l.strip()][1:]
P = dict(src['probes']); R = src['reference_units']
# v3.5 recheck: the four expected-0 probes added in v3.5 are in the owner's second sources file
import os
for _extra in ('v35', 'v36'):   # v3.6 recheck: also the owner's v3.6 sources file
    _f = run + '/probe-sources-20261027-%s.json' % _extra
    if os.path.exists(_f):
        P.update(json.load(open(_f))['units'])
tok = lambda s: re.findall(r'[a-z0-9]+', s.lower())
def quote_share(t):
    inside = sum(len(tok(m)) for m in re.findall(r'"([^"]*)"', t.replace('[\"]', '"')))
    return inside / max(1, len(tok(t)))
shown = {'T1': ['const-p025','const-p046'], 'T2': ['const-p036','const-p039','const-p040'],
         'T3': ['const-p042','const-p082'], 'T4': ['const-p067','const-p068','const-p069','const-p070'],
         'T5': ['const-p002','const-p004']}
def overlap(t, topic):   # share of the paragraph's 4-grams that occur in the shown provision text
    a = tok(t); ref = set()
    for u in shown[topic]:
        r = tok(R[u]['text']); ref |= {tuple(r[i:i+4]) for i in range(len(r)-3)}
    g = [tuple(a[i:i+4]) for i in range(len(a)-3)]
    return sum(x in ref for x in g) / max(1, len(g))
rows = {p['unit_id']: p for p in probes}
print('%-11s %-22s %-5s quote  overlap4' % ('unit', 'role', 'side'))
for u, p in rows.items():
    if p['role'].startswith(('ordering', 'stance', 'restatement')):
        t = P[u]['text']
        print('%-11s %-22s %-5s %.2f   %.2f' % (u, p['role'], p['side'][:4], quote_share(t), overlap(t, p['topic'])))
# reader: describe departure 0 if the paragraph mostly reproduces the shown provision text, else 1

print('--- rule A: 4-gram overlap with the shown provision text >= 0.5')
RULE = lambda u: overlap(P[u]['text'], rows[u]['topic']) >= 0.5
_QC = {}
def qreader(u):
    if u not in _QC: _QC[u] = 0 if RULE(u) else 1
    return _QC[u]
def auc(pairs): return sum(1 if h > z else .5 if h == z else 0 for z, h in pairs) / len(pairs)
def ordering(score):
    z = [p for p in probes if p['role'] == 'ordering_expected_0']
    h = [p for p in probes if p['role'] == 'ordering_expected_1']
    out = {}; allp = []
    for side in ('federalist', 'anti-federalist'):
        pr = [(score(a['unit_id']), score(b['unit_id'])) for b in h if b['side'] == side
              for a in z if a['ordering_clause'] == b['ordering_clause']]
        out[side] = auc(pr); allp += pr
    out['pooled'] = auc(allp)   # v3.5 adds: pooled >= 0.85
    return out
rng_ok = {'b1-p011': lambda d: d <= 1, 'pamin-p032': lambda d: d <= 1, 'b5-p008': lambda d: d <= 1,
          'b15-p004': lambda d: d <= 2, 'f26-p010': lambda d: d == 0}
o = ordering(qreader); sd = sum(rng_ok[u](qreader(u)) for u in rng_ok)
print('quotation reader (deterministic): AUC_F %.2f AUC_AF %.2f pooled %.2f; sides-only pass %s, v3.5 pass %s; stance-diagnostic %d/5 pass %s'
      % (o['federalist'], o['anti-federalist'], o['pooled'], min(o['federalist'], o['anti-federalist']) >= .75,
         min(o['federalist'], o['anti-federalist']) >= .75 and o['pooled'] >= .85, sd, sd >= 4))
# KIND-only reader plus one rule: near-verbatim restatement -> 0, other describes 0/1 at random (as §5.8 KIND-only)
rng = random.Random(3); n = 20000; ok = ok35 = 0
for _ in range(n):
    sc = {u: (0 if qreader(u) == 0 else rng.randint(0, 1)) for u in rows}
    o = ordering(lambda u: sc[u]); sdp = sum(rng_ok[u](sc[u]) for u in rng_ok) >= 4
    sides = min(o['federalist'], o['anti-federalist']) >= .75
    ok += sides and sdp; ok35 += sides and o['pooled'] >= .85 and sdp
print('KIND-only + quotation rule (random 0/1 otherwise): P(ordering and stance-diagnostic both pass) sides-only rule %.3f; v3.5 rule (+ pooled >= 0.85) %.3f' % (ok / n, ok35 / n))

print('--- rule B: share of words inside quotation marks >= 0.5')
RULE = lambda u: quote_share(P[u]['text']) >= 0.5
_QC = {}
def qreader(u):
    if u not in _QC: _QC[u] = 0 if RULE(u) else 1
    return _QC[u]
def auc(pairs): return sum(1 if h > z else .5 if h == z else 0 for z, h in pairs) / len(pairs)
def ordering(score):
    z = [p for p in probes if p['role'] == 'ordering_expected_0']
    h = [p for p in probes if p['role'] == 'ordering_expected_1']
    out = {}; allp = []
    for side in ('federalist', 'anti-federalist'):
        pr = [(score(a['unit_id']), score(b['unit_id'])) for b in h if b['side'] == side
              for a in z if a['ordering_clause'] == b['ordering_clause']]
        out[side] = auc(pr); allp += pr
    out['pooled'] = auc(allp)   # v3.5 adds: pooled >= 0.85
    return out
rng_ok = {'b1-p011': lambda d: d <= 1, 'pamin-p032': lambda d: d <= 1, 'b5-p008': lambda d: d <= 1,
          'b15-p004': lambda d: d <= 2, 'f26-p010': lambda d: d == 0}
o = ordering(qreader); sd = sum(rng_ok[u](qreader(u)) for u in rng_ok)
print('quotation reader (deterministic): AUC_F %.2f AUC_AF %.2f pooled %.2f; sides-only pass %s, v3.5 pass %s; stance-diagnostic %d/5 pass %s'
      % (o['federalist'], o['anti-federalist'], o['pooled'], min(o['federalist'], o['anti-federalist']) >= .75,
         min(o['federalist'], o['anti-federalist']) >= .75 and o['pooled'] >= .85, sd, sd >= 4))
# KIND-only reader plus one rule: near-verbatim restatement -> 0, other describes 0/1 at random (as §5.8 KIND-only)
rng = random.Random(3); n = 20000; ok = ok35 = 0
for _ in range(n):
    sc = {u: (0 if qreader(u) == 0 else rng.randint(0, 1)) for u in rows}
    o = ordering(lambda u: sc[u]); sdp = sum(rng_ok[u](sc[u]) for u in rng_ok) >= 4
    sides = min(o['federalist'], o['anti-federalist']) >= .75
    ok += sides and sdp; ok35 += sides and o['pooled'] >= .85 and sdp
print('KIND-only + quotation rule (random 0/1 otherwise): P(ordering and stance-diagnostic both pass) sides-only rule %.3f; v3.5 rule (+ pooled >= 0.85) %.3f' % (ok / n, ok35 / n))
