"""Development diagnostic (Gate B scope, BLM only): why the BLM forecast exploded, and the check after Amendment 2. Agent-written 2026-11-09.
Run from spatial/: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I -B ml_pipeline/07_diag_blm.py"""
import importlib.util
from pathlib import Path
import numpy as np
HERE = Path(__file__).resolve().parent
s = importlib.util.spec_from_file_location('m', HERE / '04_model.py'); M = importlib.util.module_from_spec(s); s.loader.exec_module(M)
d = M.Data('blm', 10)
spec = dict(M.MODELS['L3']); spec['flat'] = 1
f = M.fit(d, spec)
p = M.unpack(np.array(f['theta']), spec)
print({n: round(v, 3) for n, v in zip(f['names'], f['theta'])})
te = np.where((d.weeks >= '2022-01-03') & (d.weeks <= '2024-12-23'))[0]
for nm, rows in (('train', d.tr), ('test', te)):
    lam = np.exp(p['log_lam0'] + p['a2'] * np.log1p(d.Zlag[rows]))
    print(nm, 'K max', d.K[rows].max(), 'lambda max %.2f, share of county-weeks with lambda > 1: %.4f' % (lam.max(), (lam > 1).mean()))
o = M.test_origins(d)[0]
lam0 = np.exp(p['log_lam0'] + p['a2'] * np.log1p(d.Zlag[o]))
print('first test origin: counties with lambda > 1:', int((lam0 > 1).sum()), 'max', round(float(lam0.max()), 2))
sims = M.simulate(d, p, o, paths=50)
print('simulated national mean by horizon', np.round(sims.mean(0), 0), '\nobserved', d.Y.sum(1)[o:o + 12])
