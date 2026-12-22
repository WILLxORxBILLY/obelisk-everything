# tracker #85 review probe: the governing own-error se on the real look sizes, under the null and under a false rule.
# Stands and looks from #81's metadata (as indep_runs.py); q = paragraphs at the 15-per-essay cap summed over a look's essays.
import json, sys, math, random, importlib.util
from collections import defaultdict
m = json.load(open(sys.argv[1]))
spec = importlib.util.spec_from_file_location('st', sys.argv[2]); st = importlib.util.module_from_spec(spec); spec.loader.exec_module(st)
D = {d['document_id']: d for d in m['documents']}
links = defaultdict(set)
for c in m['provision_connections']:
    for u in c.get('anchored_units_shown', []) + c.get('anchored_units_omitted_from_display', []):
        if u.startswith('const-'): links[c['from']].add(u)
stx = defaultdict(set)
for doc, us in links.items():
    d = D.get(doc)
    if d and d.get('date_used'):
        for u in us: stx[(d['attribution'], u)].add(doc)
stands = {}
for (w, u), es in stx.items():
    dates = sorted({D[e]['date_used'] for e in es})
    if len(dates) >= 2: stands[(w, tuple(sorted(es)))] = [tuple(sorted(e for e in es if D[e]['date_used'] == dt)) for dt in dates]
SW_, SR, STEP = 0.15, 0.10, 0.1
qs = [sum(min(D[e]['paragraphs'], 15) for e in lk) for lks in stands.values() for lk in lks]
print('stands', len(stands), 'looks', len(qs), 'min q', min(qs), 'q<=6:', sorted(q for q in qs if q <= 6))
def tq(df):  # two-sided 97.5% t quantile, crude table
    tab = {1:12.71,2:4.30,3:3.18,4:2.78,5:2.57,6:2.45,7:2.36,8:2.31,9:2.26,10:2.23,12:2.18,15:2.13,20:2.09,30:2.04}
    ks = [k for k in tab if k <= df]; return tab[max(ks)] if ks else 12.71
def sim(sw, p_move, delta, mode, reps, seed=1):
    rng = random.Random(seed); tally = defaultdict(int)
    for _ in range(reps):
        wins = {}
        for key, lks in stands.items():
            # true place per coordinate follows a random-sign walk (rule false) or stays put (p_move = 0)
            tru = {'h': 0.0, 'd': 0.0}; looks = []
            for lk in lks:
                for c in tru:
                    if looks and rng.random() < p_move: tru[c] += rng.choice((-1, 1)) * delta
                q = sum(min(D[e]['paragraphs'], 15) for e in lk)
                L = {}
                for c in tru:
                    vals = [tru[c] + rng.gauss(0, sw) + rng.gauss(0, SR) for _ in range(q)]
                    mu = sum(vals) / q; sd = math.sqrt(sum((v - mu) ** 2 for v in vals) / (q - 1))
                    L[c] = (mu, SR / math.sqrt(q), sd / math.sqrt(q), q)
                looks.append((lk, L))
            for (la, A), (lb, B) in zip(looks, looks[1:]):
                k = (key[0], la, lb)
                if k in wins: continue
                row = {}
                for c in ('h', 'd'):
                    i = 1 if mode == 'jit' else 2
                    se = math.sqrt(A[c][i] ** 2 + B[c][i] ** 2)
                    z = 1.96 if mode != 'own_t' else tq(min(A[c][3], B[c][3]) - 1)
                    t = max(z * se, STEP / min(A[c][3], B[c][3])); dd = B[c][0] - A[c][0]
                    row[c] = -1 if dd < -t else (1 if dd > t else 0)
                wins[k] = row
        tab = [dict(h=v['h'], d=v['d'], side='x', writer='x') for v in wins.values()]
        assert len(tab) == 61
        tally[st.verdict(tab, 'W')[0]] += 1
    return ', '.join(f'{k} {100*v/reps:.1f}%' for k, v in sorted(tally.items()))
R = int(sys.argv[3]) if len(sys.argv) > 3 else 400
for sw in (0.0, 0.15):
    for mode in ('jit', 'own', 'own_t'):
        print(f'NULL (all still) mix {sw} se={mode}: {sim(sw, 0.0, 0, mode, R)}')
for sw in (0.15,):
    for p, dl in ((0.6, 0.1), (0.6, 0.2), (0.6, 0.3), (1.0, 0.3)):
        for mode in ('jit', 'own'):
            print(f'RULE FALSE random-sign walk p={p} step={dl} mix {sw} se={mode}: {sim(sw, p, dl, mode, R)}')
