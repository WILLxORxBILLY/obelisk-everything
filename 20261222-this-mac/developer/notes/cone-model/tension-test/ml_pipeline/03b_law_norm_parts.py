"""Variant (post hoc, labelled): normalize each part of tension on training weeks, as the correlation test built it.
priming(t): +0.9 per outer event, 52-week decay; load(t): the declared jobless-claims load. Each standardised by its
training-week (2012-2016) mean and standard deviation; s = z_priming + z_load; b = b* x logistic(s), b* = 0.95 x critical."""
import importlib.util, json
from pathlib import Path
import numpy as np, pandas as pd
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('ln', HERE / '03_law_norm.py'); ln = importlib.util.module_from_spec(spec); spec.loader.exec_module(ln)
lt, m = ln.lt, ln.m
tr, va = m.load(); n_weeks = len(pd.read_csv(lt.ES / 'weekly_raw.csv'))
load = lt.weekly_load(n_weeks); events = m.chronology_events(False)
prim = ln.raw_tension(events, np.zeros(n_weeks), n_weeks)
tw = int(round((pd.Timestamp('2017-01-02') - m.T0).days / 7))
z = lambda x: (x - x[:tw].mean()) / (x[:tw].std() if x[:tw].std() > 1e-9 else 1.0)
lsd = load[:tw].std()
s = z(prim) + (load - load[:tw].mean()) / (lsd if lsd > 1e-9 else np.max(load))
nr, _ = m.score(m.no_response(va), va)
floyd = int(round((pd.Timestamp('2020-05-25') - m.T0).days / 7))
out = {'note': 'post hoc variant, chosen after the first normalisation was scored', 'load_train_sd': float(lsd)}
for name, cfg in lt.SEL.items():
    bstar = 0.95 * ln.CRIT[name]; bg = bstar / (1 + np.exp(-s))
    fc = ln.run_network_bg(events, cfg['h'], cfg['scale'], cfg['loop'], n_weeks, bg)
    gains, preds = lt.fit_and_score(fc, tr, va); sc, per = m.score(preds, va)
    out[name] = {'ratio_to_no_response': sc / nr, 'gains': gains, 'b_at_floyd': float(bg[floyd]), 'b_train_mean': float(bg[:tw].mean())}
    print(name, round(sc / nr, 4), {c: round(g, 3) for c, g in gains.items()}, f"b at Floyd {bg[floyd]:.2f} / {bstar:.2f}, training mean {bg[:tw].mean():.2f}", flush=True)
(HERE / 'law_norm_parts_val.json').write_text(json.dumps(out, indent=2, default=float))
