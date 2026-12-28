# tracker #86 review probe (starscream): independent stand builder from corpus-metadata.json and independent
# implementations of the wordings. Does not import count81.py or rule86.py.
import json, sys, statistics as st
from datetime import date
from collections import defaultdict
J = sys.argv[1]
M = json.load(open(J))
docs = {d['document_id']: d for d in M['documents']}
def pd(s):
    if not s or len(s) < 10: return None
    return date(*map(int, s.split('-')))
ess = {k: pd(d['date_used']) for k, d in docs.items() if d['collection'] != 'foundational' and pd(d['date_used'])}
def w1(d): return d['attribution'].strip().lower()
def w2(d): return 'publius' if d['attribution'].strip().startswith('Publius') else d['attribution'].strip().lower()
def build(level, wf, shown_only=False, drop_disp=False):
    S = defaultdict(set)
    for c in M['provision_connections']:
        k = c['from']
        if k not in ess: continue
        if drop_disp and 'disputed' in docs[k]['flags']: continue
        us = list(c['anchored_units_shown']) + ([] if shown_only else list(c['anchored_units_omitted_from_display']))
        for u in us:
            sub = u if level == 'unit' else M['constitution_unit_to_section'].get(u, 'UNMAPPED:' + u)
            S[(wf(docs[k]), sub)].add(k)
    out = {}
    for key, ks in S.items():
        ds = sorted({ess[k] for k in ks})
        out[key] = (ds, sorted(ks, key=lambda k: (ess[k], k)))
    return out
def G(ds): return [(b - a).days for a, b in zip(ds, ds[1:])]
# rules on a gap list -> number of looks (and kept gap list)
def r_a(g, k):
    return g[1:] if len(g) >= 2 and g[0] >= k * st.median(g[1:]) else g
def r_e(g, k):
    return g[1:] if len(g) >= 2 and g[0] >= k * max(g[1:]) else g
def r_b(g, D):
    return g[1:] if len(g) >= 2 and g[0] >= D else g
def r_f(g, k):   # split at gaps >= k*median(all); keep the segment with most dates, earliest on tie
    if len(g) < 2: return g
    t = k * st.median(g); segs = [[]]
    for x in g:
        if x >= t: segs.append([])
        else: segs[-1].append(x)
    best = max(range(len(segs)), key=lambda i: (len(segs[i]), -i))
    return segs[best]
def n_clusters(g, thr):   # dates join previous look when gap < thr
    return 1 + sum(1 for x in g if x >= thr)
def r_g(g, s):
    g = list(g)
    while len(g) >= 2:
        i = max(range(len(g)), key=lambda j: (g[j], -j))
        if g[i] <= s * sum(g): break
        L, R = g[:i], g[i+1:]
        g = L if len(L) > len(R) else R
    return g
H = [15, 16, 4, 1, 3]; Md = [82, 1, 3, 3, 1]
print('calendars: (a)k3 (e)k3 (f)k5 b28 b42 b60 frac3.7..6.25 bursts d2 d4 d7, g60 g75')
for nm, g in (('Hamilton', H), ('Madison', Md)):
    print(nm, len(r_a(g,3))+1, len(r_e(g,3))+1, len(r_f(g,5))+1, len(r_b(g,28))+1, len(r_b(g,42))+1, len(r_b(g,60))+1,
          [n_clusters(g, f/100*max(g)) for f in (3.7, 4, 5, 6, 6.25)], [n_clusters(g, d) for d in (2,4,7)],
          len(r_g(g,.6))+1, len(r_g(g,.75))+1)
# safe ranges by exact breakpoints
def scan(fn, grid):
    seg=[]
    for p in grid:
        hm=(len(fn(H,p))+1, len(fn(Md,p))+1)
        if seg and seg[-1][0]==hm: seg[-1][2]=p
        else: seg.append([hm,p,p])
    return [(s[0],s[1],s[2]) for s in seg]
print('a scan', scan(r_a, [x/1000 for x in range(500, 60000)]))
print('e scan', scan(r_e, [x/1000 for x in range(500, 60000)]))
print('f scan', scan(r_f, [x/1000 for x in range(500, 60000)]))
print('frac scan', [(s[0], round(s[1],3), round(s[2],3)) for s in scan(lambda g,f: [0]*(n_clusters(g, f/100*max(g))-1), [x/1000 for x in range(1000, 20000)])])
