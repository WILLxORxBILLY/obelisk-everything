"""Independent replay of Common_19_Weigh (gen21.py), another method: the change is a linear form in the free entries of d.
For antisymmetric d the coefficient of the pair (u, v) is p(u) s(v) - p(v) s(u), so stays iff all are 0 (checked for every
d in {-1, 0, 1}, since each entry can be 1 alone); for symmetric d the coefficients are p(u) s(v) + p(v) s(u) and p(u) s(u).
prop by cross-multiplying: s(u) sum p = p(u) sum s.  Every read is recomputed from the case name and compared."""
import json, itertools
R = json.load(open('replay.json')); bad = 0
for name, r in zip(R['cases'], R['rows']):
    _, P, S = name.split('_'); p = list(map(int, P)); s = list(map(int, S)); n = len(p)
    pairs = list(itertools.combinations(range(n), 2))
    anti = all(p[u] * s[v] - p[v] * s[u] == 0 for u, v in pairs)
    sym = all(p[u] * s[v] + p[v] * s[u] == 0 for u, v in pairs) and all(p[u] * s[u] == 0 for u in range(n))
    prop = all(s[u] * sum(p) == p[u] * sum(s) for u in range(n))
    got = {'n0': int(n == 3), 'n1': int(n == 4), 'stays': int(anti), 'staysb': int(anti), 'prop': int(prop),
           'alike': int(len(set(p)) == 1), 'sconst': int(len(set(s)) == 1), 'stayssym': int(sym)}
    bad += got != r
print(len(R['cases']), 'cases; mismatches:', bad)
