"""Descriptive memory check on the BLM record, development rows only (time_to <= 2021-01-01, the pipeline's first part).
No model is estimated. Two questions:
 (a) persistence of mass change: cosine between consecutive change vectors dq_t and dq_{t+1} of the same fact;
 (b) persistence of direction: correlation of consecutive angular displacements of each fact's weighted-mean position about the cube centre.
Holdout and validation rows are not touched."""
import json, math, sys
import pandas as pd, numpy as np
P = '/Users/wrm/Developer/billy/notes/cone-model/ml_pipeline/split_train.pkl'
S = '/Users/wrm/Developer/billy/notes/cone-model/examples/blm-density.json'
df = pd.read_pickle(P).sort_values(['fact', 'time_to'])
CUT = pd.Timestamp('2021-01-01')
q0 = [f'q0_{i}' for i in range(8)]; q1 = [f'q1_{i}' for i in range(8)]
cos = []; shuffled = []
rng = np.random.default_rng(0)
for fact, g in df.groupby('fact'):
    g = g.sort_values('time_to')
    d = (g[q1].to_numpy() - g[q0].to_numpy())
    for a, b in zip(d[:-1], d[1:]):
        if np.linalg.norm(a) > 1e-9 and np.linalg.norm(b) > 1e-9:
            cos.append(float(a @ b / (np.linalg.norm(a) * np.linalg.norm(b))))
cos = np.array(cos)
# reference: cosines between change vectors of different facts (no shared history)
allc = []
D = {f: (g.sort_values('time_to')[q1].to_numpy() - g.sort_values('time_to')[q0].to_numpy()) for f, g in df.groupby('fact')}
facts = list(D)
for i in range(len(facts)):
    for j in range(i + 1, len(facts)):
        for a in D[facts[i]]:
            for b in D[facts[j]]:
                if np.linalg.norm(a) > 1e-9 and np.linalg.norm(b) > 1e-9:
                    allc.append(float(a @ b / (np.linalg.norm(a) * np.linalg.norm(b))))
allc = np.array(allc)
print('(a) consecutive change vectors, same fact: n =', len(cos), 'mean cosine = %.3f' % cos.mean(), 'median %.3f' % np.median(cos), 'share positive %.2f' % (cos > 0).mean())
print('    change vectors of different facts (reference): n =', len(allc), 'mean cosine = %.3f' % allc.mean(), 'share positive %.2f' % (allc > 0).mean())
# (b) angular persistence from the series itself
doc = json.load(open(S)); ser = doc.get('series', doc)
rows = []
for F in ser['facts']:
    for tk in ser['times']:
        try:
            y, m = (tk.split('-') + ['1'])[:2]; ts = pd.Timestamp(year=int(y), month=int(m), day=1)
        except Exception:
            continue
        if ts > CUT:
            continue
        pts = []; ws = []
        for c in F['components']:
            mm = c['m'].get(tk) if isinstance(c['m'], dict) else c['m']
            if mm is None: continue
            w = c['w'].get(tk) if isinstance(c['w'], dict) else c['w']
            if w is None: continue
            pts.append(mm); ws.append(w)
        if not pts: continue
        pts = np.array(pts, float); ws = np.array(ws, float); ws = ws / ws.sum()
        mean = (pts * ws[:, None]).sum(0)
        rows.append((F.get('label', 'fact'), ts, math.atan2(mean[2], mean[0]), math.hypot(mean[0], mean[2])))
ang = pd.DataFrame(rows, columns=['fact', 't', 'theta', 'r']).sort_values(['fact', 't'])
d1 = []; d2 = []
for fact, g in ang.groupby('fact'):
    th = g['theta'].to_numpy()
    dth = np.angle(np.exp(1j * np.diff(th)))
    for a, b in zip(dth[:-1], dth[1:]):
        d1.append(a); d2.append(b)
d1 = np.array(d1); d2 = np.array(d2)
if len(d1) > 2:
    r = np.corrcoef(d1, d2)[0, 1]
    print('(b) consecutive angular displacements about the centre, same fact: n =', len(d1), 'correlation = %.3f' % r, 'share same sign %.2f' % ((np.sign(d1) == np.sign(d2)).mean()))
    print('    typical |dtheta| per step (deg) = %.1f' % np.degrees(np.abs(np.r_[d1, d2]).mean()))
else:
    print('(b) too few consecutive angular steps:', len(d1))
print('facts with >=3 development slices:', int((ang.groupby('fact').size() >= 3).sum()), 'of', ang['fact'].nunique())
