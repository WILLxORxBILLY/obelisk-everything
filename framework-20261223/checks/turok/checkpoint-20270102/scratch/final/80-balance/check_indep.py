"""Independent replay of Common_21_Balance (gen23.py), another method: the change is a linear form in the free entries of d.
For antisymmetric d the entry of the pair {u, v} has coefficient p(u) t(u, v) - p(v) t(v, u), so stays iff all are 0; for
symmetric d the coefficient is p(u) t(u, v) + p(v) t(v, u).  hv, hu by the columns and rows of t as a table; propv by
cross-multiplying; invu by comparing p(u) times row u.  Every read is recomputed from the case name and compared."""
import json, itertools
R = json.load(open('replay.json')); bad = 0
for name, r in zip(R['cases'], R['rows']):
    _, P, Tt = name.split('_'); p = list(map(int, P)); n = len(p)
    off = [(u, v) for u in range(n) for v in range(n) if u != v]; t = dict(zip(off, map(int, Tt)))
    col = [{t[(u, v)] for u in range(n) if u != v} for v in range(n)]; row = [{t[(u, v)] for v in range(n) if v != u} for u in range(n)]
    hv = all(len(c) == 1 for c in col); hu = all(len(x) == 1 for x in row)
    s = [min(c) for c in col]; q = [p[u] * min(row[u]) for u in range(n)]
    got = {'n3': int(n == 3),
           'stays': int(all(p[u] * t[(u, v)] - p[v] * t[(v, u)] == 0 for u, v in itertools.combinations(range(n), 2))),
           'bal': int(all(p[u] * t[(u, v)] == p[v] * t[(v, u)] for u, v in itertools.combinations(range(n), 2))),
           'hv': int(hv), 'hu': int(hu), 'propv': int(hv and all(s[v] * sum(p) == p[v] * sum(s) for v in range(n))),
           'invu': int(hu and len(set(q)) == 1),
           'stayssym': int(all(p[u] * t[(u, v)] + p[v] * t[(v, u)] == 0 for u, v in itertools.combinations(range(n), 2)))}
    bad += got != r
print(len(R['cases']), 'cases; mismatches:', bad)
