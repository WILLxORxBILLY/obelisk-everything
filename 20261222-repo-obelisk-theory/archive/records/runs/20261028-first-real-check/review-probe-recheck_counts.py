# tracker #85 recheck probe: #58 scope counts independently from the metadata; #58's own 5x set (its three named stands)
import json, sys
from collections import defaultdict
m = json.load(open(sys.argv[1])); D = {d['document_id']: d for d in m['documents']}
links = defaultdict(set)
for c in m['provision_connections']:
    for u in c.get('anchored_units_shown', []) + c.get('anchored_units_omitted_from_display', []):
        if u.startswith('const-'): links[c['from']].add(u)
st = defaultdict(set)
for doc, us in links.items():
    d = D.get(doc)
    if d and d.get('date_used'):
        for u in us: st[(d['attribution'], u)].add(doc)
runs = {k: es for k, es in st.items() if len({D[e]['date_used'] for e in es}) >= 2}
merged = defaultdict(set)
for (w, u), es in runs.items(): merged[(w, tuple(sorted(es)))].add(u)
T = {'const-p025','const-p046','const-p067','const-p068','const-p069','const-p070','const-p002','const-p004'}
sel = {k: s for k, s in merged.items() if s & T}
cap = lambda e: min(D[e]['paragraphs'], 15)
allE = {e for (w, es) in sel for e in es}
nd = lambda es: len({D[e]['date_used'] for e in es})
core = {e for (w, es) in sel if nd(es) >= 4 for e in es}
print('stands', len(sel), 'essays', len(allE), 'core(A>=4)', len(core), '5x-core form', 5*sum(cap(e) for e in core) + sum(cap(e) for e in allE - core))
named = {e for (w, es), s in sel.items() for e in es if (w.lower() == 'brutus' and s & {'const-p068','const-p025'}) or (w.lower() == 'the federal farmer' and s & {'const-p002','const-p004'})}
print("#58's own three stands read 5x:", sorted(named), 5*sum(cap(e) for e in named) + sum(cap(e) for e in allE - named))
wins = set()
for (w, es) in sel:
    ds = sorted({D[e]['date_used'] for e in es}); lk = [tuple(sorted(e for e in es if D[e]['date_used']==d)) for d in ds]
    for a, b in zip(lk, lk[1:]): wins.add((w, a, b))
print('windows', len(wins))
