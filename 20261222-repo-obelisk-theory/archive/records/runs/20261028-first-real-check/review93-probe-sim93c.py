"""tracker #93: desk simulation behind predictions93.md. Synthetic format scores only; no fetched paragraph is read.
Stands: runs85.json clause runs, merged as step0.py merges. Look sizes: Appendix A's metadata paragraph counts
x 689/992, rounded, at least 1 (a stand-in for the eligible counts, uncapped). Paragraph score = essay offset +
noise of sd 1 (Gaussian, or t with 4 df scaled to sd 1); essay offset = N(0, tau^2) + drift x (the essay's rank
in its writer's series among the 70). Gate (d): stepclass88 unchanged, rule B, reading A, steps 0, both
orientations, pass iff both NO COUNT or UNDECIDED. (f): two-sided exact binomial on the signs of all available
distinct steps. Run: python3 sim93c.py <worktree root>"""
import json, math, random, re, sys
from math import comb
ROOT = sys.argv[1] + '/records/runs/'
sys.path.insert(0, ROOT + '20261028-step-classing')
import stepclass88 as sc
R = json.load(open(ROOT + '20261028-first-real-check/runs85.json'))
A = open(ROOT + '20261028-first-real-check/PROTOCOL.md').read().split('## Appendix A')[1].split('## Appendix B')[0]
meta = {}
for line in A.splitlines():
    m = re.match(r'\|\s*\d+\s*\|\s*(\S+)\s*\|\s*(\S+)\s*\|\s*([^|]+)\|\s*(\d+)\s*\|', line)
    if m:
        meta[m.group(1)] = (m.group(2), m.group(3).strip().lower(), int(m.group(4)))
tot = sum(v[2] for v in meta.values())
q_of = {d: max(1, round(v[2] * 689 / tot)) for d, v in meta.items()}
merged = {}
for r in R['clause']:
    k = (r['writer'], tuple(r['essays']))
    merged.setdefault(k, {'writer': r['writer'], 'essays': list(r['essays']), 'subjects': []})['subjects'].append(r['subject'])
stands_raw = list(merged.values())
series = {}
for d, (dt, w, n) in meta.items():
    series.setdefault(w, []).append((dt, d))
rank = {d: i for L in series.values() for i, (dt, d) in enumerate(sorted(L))}

def noise(rng, df):
    if df is None:
        return rng.gauss(0, 1)
    z = rng.gauss(0, 1); c = sum(rng.gauss(0, 1) ** 2 for _ in range(df))
    return z / math.sqrt(c / df) / math.sqrt(df / (df - 2))

def p2(k, n):
    lo = sum(comb(n, i) for i in range(0, k + 1)) / 2 ** n
    hi = sum(comb(n, i) for i in range(k, n + 1)) / 2 ** n
    return min(1.0, 2 * min(lo, hi))

def one(rng, tau, drift, df):
    off = {d: rng.gauss(0, tau) + drift * rank[d] for d in meta}
    x = {d: [off[d] + noise(rng, df) for _ in range(q_of[d])] for d in meta}
    def stands(sign):
        out = []
        for s in stands_raw:
            es = [sc.Essay(d, meta[d][0], meta[d][1], sc.side_of_writer(meta[d][1]),
                           [sc.Paragraph(f'{d}-{i}', [(sign * v, 0.0)], planned_reads=1) for i, v in enumerate(x[d])])
                  for d in s['essays']]
            out.append(sc.Stand(s['writer'], tuple(s['subjects']), es))
        return out
    a, b = (sc.direction_check(stands(g), 'format', rule='B', reading='A', steps={'h': 0.0, 'd': 0.0},
                               jitter_complete=True) for g in (1, -1))
    steps = sc._dedupe([s for _, cs in sc.classify_stands(stands(1), 'B', reading='A', steps={'h': 0.0, 'd': 0.0})
                        for s in cs])
    deltas = [s.delta['h'] for s in steps if s.complete and s.available]
    npos, n = sum(1 for v in deltas if v > 0), sum(1 for v in deltas if v != 0)
    return a, b, p2(npos, n) < 0.05

def run(tau, drift, df, n=400, seed=93):
    rng = random.Random(seed); c = dict(fail=0, with_branch=0, against_branch=0, side_line=0, f_warn=0); Ms = []
    for _ in range(n):
        a, b, fw = one(rng, tau, drift, df)
        names = {a['verdict'].name, b['verdict'].name}
        c['fail'] += bool(names & {'WITH', 'AGAINST'}); c['with_branch'] += 'WITH' in names
        c['against_branch'] += 'AGAINST' in names; c['f_warn'] += fw
        c['side_line'] += any(v.name in ('WITH', 'AGAINST') for r in (a, b) for v in r['per_side'].values())
        Ms.append(a['verdict'].M)
    Ms.sort()
    return dict(tau=tau, drift=drift, df=df or 'gauss', W=a['verdict'].W, **{k: round(v / n, 3) for k, v in c.items()},
                M_p10=Ms[n // 10], M_med=Ms[n // 2], M_p90=Ms[9 * n // 10])

if __name__ == '__main__':
    for df in (None, 4):
        for tau in (0.0, 0.3, 0.45, 0.6, 0.8):
            for drift in (0.0, 0.03, 0.06):
                print(json.dumps(run(tau, drift, df)))
