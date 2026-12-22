"""tracker #93 review probe (starscream): does the side-trained naive-Bayes format score carry a within-run drift
in the comma rate (the residual the side check found), or is that drift diluted by the rare-character terms?
SYNTHETIC paragraphs only (no fetched text is read): counts drawn gamma-Poisson at the per-side rates of
blinding_check-2-fix-F1.md's table; real stand structure and look sizes as in predictions93.md's sim; GNB fitted
in-sample with blinding_check.gnb_scores (as Amendment A2.3 (a)); gate (d) by stepclass88 both orientations;
compared with (g)'s comma-rate-alone test and (f).  Run: python3 -I probe_dilution.py <worktree root> [n]"""
import json, math, random, re, sys
from math import comb
ROOT = sys.argv[1] + '/records/runs/'
N = int(sys.argv[2]) if len(sys.argv) > 2 else 100
sys.path.insert(0, ROOT + '20261028-step-classing'); sys.path.insert(0, ROOT + '20261028-direction-check-run')
import stepclass88 as sc
import blinding_check as bc
R = json.load(open(ROOT + '20261028-first-real-check/runs85.json'))
A = open(ROOT + '20261028-first-real-check/PROTOCOL.md').read().split('## Appendix A')[1].split('## Appendix B')[0]
meta = {}
for line in A.splitlines():
    m = re.match(r'\|\s*\d+\s*\|\s*(\S+)\s*\|\s*(\S+)\s*\|\s*([^|]+)\|\s*(\d+)\s*\|', line)
    if m: meta[m.group(1)] = (m.group(2), m.group(3).strip().lower(), int(m.group(4)))
tot = sum(v[2] for v in meta.values())
q_of = {d: max(1, round(v[2] * 689 / tot)) for d, v in meta.items()}
merged = {}
for r in R['clause']:
    k = (r['writer'], tuple(r['essays']))
    merged.setdefault(k, {'writer': r['writer'], 'essays': list(r['essays']), 'subjects': []})['subjects'].append(r['subject'])
stands_raw = list(merged.values())
series = {}
for d, (dt, w, n) in meta.items(): series.setdefault(w, []).append((dt, d))
rank = {d: i - (len(L) - 1) / 2 for L in series.values() for i, (dt, d) in enumerate(sorted(L))}
# per-1k rates from blinding_check-2-fix-F1.md (defender, opponent); dispersion shape k
RATES = {'capitalised': (28.32, 21.09, 8), 'char:,': (68.58, 96.17, 8), 'char:.': (27.25, 23.74, 8),
         'char:;': (7.81, 12.59, 4), 'char:?': (2.69, 1.49, 1), 'char:"': (0.96, 1.38, 0.3), "char:'": (0.10, 0.30, 0.3),
         'char:!': (0.10, 0.08, 0.3), 'char:-': (1.32, 1.80, 0.5), 'char:(': (0.26, 0.19, 0.3), 'char:[': (0.43, 0.64, 0.3)}
PAIR = {'char:(': 'char:)', 'char:[': 'char:]'}
def pois(rng, lam):
    if lam > 30: return max(0, round(rng.gauss(lam, math.sqrt(lam))))
    L, k, p = math.exp(-lam), 0, 1.0
    while True:
        p *= rng.random()
        if p <= L: return k
        k += 1
def para(rng, side, comma_mult):
    w = rng.randint(60, 350); f = {}
    for key, (rd, ro, shape) in RATES.items():
        r = rd if side == 'defender' else ro
        if key == 'char:,': r *= comma_mult
        lam = r * w / 1000 * rng.gammavariate(shape, 1 / shape)
        n = pois(rng, lam)
        if n:
            f[key] = 1000 * n / w
            if key in PAIR: f[PAIR[key]] = 1000 * n / w
    return f, w
def p2(k, n):
    lo = sum(comb(n, i) for i in range(0, k + 1)) / 2 ** n; hi = sum(comb(n, i) for i in range(k, n + 1)) / 2 ** n
    return min(1.0, 2 * min(lo, hi))
def gate(x):
    def stands(sign):
        return [sc.Stand(s['writer'], tuple(s['subjects']), [sc.Essay(d, meta[d][0], meta[d][1], sc.side_of_writer(meta[d][1]),
                [sc.Paragraph(f'{d}-{i}', [(sign * v, 0.0)], planned_reads=1) for i, v in enumerate(x[d])]) for d in s['essays']])
                for s in stands_raw]
    a, b = (sc.direction_check(stands(g), 'p', rule='B', reading='A', steps={'h': 0.0, 'd': 0.0}, jitter_complete=True) for g in (1, -1))
    st = sc._dedupe([s for _, cs in sc.classify_stands(stands(1), 'B', reading='A', steps={'h': 0.0, 'd': 0.0}) for s in cs])
    dl = [s.delta['h'] for s in st if s.complete and s.available]
    names = {a['verdict'].name, b['verdict'].name}
    return bool(names & {'WITH', 'AGAINST'}), p2(sum(1 for v in dl if v > 0), sum(1 for v in dl if v != 0)) < 0.05
def one(rng, drift):
    rows = {d: [para(rng, sc.side_of_writer(meta[d][1]), math.exp(drift * rank[d])) for _ in range(q_of[d])] for d in meta}
    allr = [(f, 1 if sc.side_of_writer(meta[d][1]) == 'opponent' else 0) for d in meta for f, w in rows[d]]
    keys = sorted({k for f, _ in allr for k in f})
    xs = {d: bc.gnb_scores(allr, [f for f, w in rows[d]], keys) for d in meta}
    xc = {d: [f.get('char:,', 0.0) for f, w in rows[d]] for d in meta}
    lab = [y for _, y in allr]; sco = [s for d in meta for s in xs[d]]
    return gate(xs), gate(xc), bc.auc(sco, lab)
if __name__ == '__main__':
    print('sides', {s: sc.side_of_writer(s) for s in {v[1] for v in meta.values()}})
    for drift in (0.0, 0.005, 0.01, 0.02):
        rng = random.Random(9393); c = [0, 0, 0, 0]; aucs = []
        for _ in range(N):
            (gf, gw), (cf, cw), au = one(rng, drift)
            c[0] += gf; c[1] += gw; c[2] += cf; c[3] += cw; aucs.append(au)
        print(json.dumps(dict(comma_drift_log_per_rank=drift, n=N, gnb_gate_fail=c[0] / N, gnb_f_warn=c[1] / N,
                              comma_alone_gate_fail=c[2] / N, comma_alone_f_warn=c[3] / N,
                              insample_auc_median=sorted(aucs)[N // 2])))
