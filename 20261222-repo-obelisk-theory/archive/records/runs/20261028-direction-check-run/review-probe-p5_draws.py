# REVIEW PROBE (tracker #92, starscream): run only from a COPY OUTSIDE the record, never inside this run folder: it reads the committed logs and writes files that hold per-step sizes, which the protocol keeps out of the record; some probes expect the reviewer's original file names.
# tracker #92 review probe 5: the cap draw and jitter draw re-derived from paragraphs.jsonl (§4.1), compared with draws.jsonl
import json, random, sys, os, collections
R = sys.argv[1]
P = [json.loads(l) for l in open(os.path.join(R, 'paragraphs.jsonl'))]
D = {json.loads(l)['unit_id']: json.loads(l) for l in open(os.path.join(R, 'draws.jsonl')) if 'unit_id' in l}
rows = collections.OrderedDict()
for p in sorted(P, key=lambda p: (int(p['row']), int(p['position']))):
    rows.setdefault(p['document'], []).append(p)
rng = random.Random(1787); chosen = set(); capped = []
for doc in sorted(rows, key=lambda d: int(rows[d][0]['row'])):
    el = sorted(p['unit_id'] for p in rows[doc] if p['cond3'] is True)
    if len(el) > 15:
        chosen |= set(rng.sample(el, 15)); capped.append((doc, len(el)))
    else:
        chosen |= set(el)
mine = chosen; theirs = {u for u, d in D.items() if d['chosen']}
print('eligible', sum(p['cond3'] is True for p in P), 'chosen mine', len(mine), 'theirs', len(theirs), 'equal', mine == theirs)
print('capped essays', capped)
