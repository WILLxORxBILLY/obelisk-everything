"""Step 11: widen the grid for both law versions (the step-10 optimum sat on the grid edge). Chosen on training error only."""
import importlib.util, json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('m', HERE / '03_model.py'); m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
import pandas as pd
tr, va = m.load(); n_weeks = len(pd.read_csv(HERE / 'weekly_raw.csv'))
nr, _ = m.score(m.no_response(va), va)
out = {}
for loop in (True, False):
    info, preds, _ = m.fit_law(loop, False, tr, va, n_weeks, grid_h=(1, 2, 3, 4, 5, 6), grid_s=(2, 3, 4, 6, 8, 12))
    s, per = m.score(preds, va)
    key = 'law_directed' if loop else 'law_undirected'
    out[key] = {**info, 'mse': s, 'ratio_to_no_response': s / nr, 'per_channel': per}
    print(key, round(s / nr, 4), info['h'], info['scale'], round(info['train_sse'], 3), {c: round(g, 3) for c, g in info['gains'].items()}, flush=True)
(HERE / 'results_val_tuned.json').write_text(json.dumps(out, indent=2, default=float))
