"""tracker #85, review errata [F9]: #58's read counts applied to #58's own widening scope.

A.1 widens to "every stand with two or more looks in T1, T4 and T5". This keeps only the direction set's
merged stands with a clause in T1 (const-p025, p046), T4 (p067-p070) or T5 (p002, p004); essays in a stand with
four or more looks are read 5 times, the rest once (at most 15 paragraphs per essay). Reads runs85.json only.
Run: python3 -I records/runs/20261028-first-real-check/errata85.py
"""
import json
import os

HERE = os.path.dirname(os.path.abspath(__file__))
R = json.load(open(os.path.join(HERE, 'runs85.json')))
M = json.load(open(os.path.join(HERE, '..', '20261027-corpus-count', 'corpus-metadata.json')))
P = {d['document_id']: min(d['paragraphs'], 15) for d in M['documents']}
T145 = {'const-p025', 'const-p046', 'const-p067', 'const-p068', 'const-p069', 'const-p070', 'const-p002', 'const-p004'}
merged = {}
for r in R['clause']:
    key = (r['writer'], tuple(r['essays']))
    merged.setdefault(key, {'r': r, 'subs': set()})['subs'].add(r['subject'])
sel = [v for v in merged.values() if v['subs'] & T145]
core = {e for v in sel if v['r']['A'] >= 4 for e in v['r']['essays']}
allE = {e for v in sel for e in v['r']['essays']}
wide = allE - core
wins = set()
for v in sel:
    lk = v['r']['looks']
    for a, b in zip(lk, lk[1:]):
        wins.add((v['r']['writer'], tuple(a[1]), tuple(b[1])))
side = lambda w: 'defender' if w.startswith('publius') else 'opponent'
print('tracker #85 | errata85.py | #58 scope (T1, T4, T5)')
print('stands:', len(sel), sorted(f"{v['r']['writer'][:20]}:{'+'.join(sorted(v['subs']))}" for v in sel))
print('essays:', len(allE), 'core', len(core), 'widening', len(wide))
print('paragraphs core', sum(P[e] for e in core), 'widening', sum(P[e] for e in wide))
print('#58 read counts on this scope (core x5, widening x1):', 5 * sum(P[e] for e in core) + sum(P[e] for e in wide))
print('once everywhere + J=50 x4:', sum(P[e] for e in allE) + 200)
print('distinct windows:', len(wins), {s: sum(1 for w in wins if side(w[0]) == s) for s in ('defender', 'opponent')})
