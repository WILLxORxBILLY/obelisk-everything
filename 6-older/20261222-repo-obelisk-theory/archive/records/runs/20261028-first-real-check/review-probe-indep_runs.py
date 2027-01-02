# tracker #85 review probe: independent re-derivation of the clause-grain stands and call counts
import json, sys, datetime
from collections import defaultdict
m = json.load(open(sys.argv[1]))
D = {d['document_id']: d for d in m['documents']}
print('doc keys', sorted(D['federalist-10'].keys()))
links = defaultdict(set)
for c in m['provision_connections']:
    for u in c.get('anchored_units_shown', []) + c.get('anchored_units_omitted_from_display', []):
        if u.startswith('const-'):
            links[(c['from'])].add(u)
st = defaultdict(set)
for doc, us in links.items():
    d = D.get(doc)
    if not d or not d.get('date_used'):
        continue
    for u in us:
        st[(d['attribution'], u)].add(doc)
runs = {}
for k, es in st.items():
    dates = sorted({D[e]['date_used'] for e in es})
    if len(dates) >= 2:
        runs[k] = (tuple(sorted(es)), dates)
print('runs>=2 looks:', len(runs))
merged = defaultdict(list)
for k, (es, dates) in runs.items():
    merged[(k[0], es)].append(k[1])
print('merged stands:', len(merged))
print('A>=4 runs:', sum(1 for v in runs.values() if len(v[1]) >= 4), 'merged:', sum(1 for (w, es), s in merged.items() if len(runs[(w, s[0])][1]) >= 4))
# windows
wins = set()
for (w, es), subs in merged.items():
    dates = runs[(w, subs[0])][1]
    look = [tuple(sorted(e for e in es if D[e]['date_used'] == dt)) for dt in dates]
    for a, b in zip(look, look[1:]):
        wins.add((w, a, b))
pub = sum(1 for x in wins if x[0].lower().startswith('publius'))
print('distinct windows', len(wins), 'publius', pub)
core = set(); allE = set()
for (w, es), subs in merged.items():
    allE |= set(es)
    if len(runs[(w, subs[0])][1]) >= 4:
        core |= set(es)
wide = allE - core
cap = lambda e: min(D[e]['paragraphs'], 15)
Cc = sum(cap(e) for e in core); Cw = sum(cap(e) for e in wide)
print('essays', len(allE), 'core', len(core), 'wide', len(wide), 'Cc', Cc, 'Cw', Cw)
print('direction cheapest', Cc + Cw + 4 * 50, ' #58 form', 5 * Cc + Cw, ' date probe', Cc + Cw)
print('cap fraction', (Cc + Cw + 200) / 1400, (5 * Cc + Cw) / 1400)
