"""Step 7 figure: the BLM training inputs on their declared scales (lagged, causal running maximum). Agent-written 2026-11-09.
Run from persistence/: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I ml_pipeline/04_features_fig.py"""
import importlib.util
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import guard  # noqa: E402

spec = importlib.util.spec_from_file_location('m', HERE / '03_model.py'); m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
mv = m.blm()
plt = guard._plt()
f, ax = plt.subplots(figsize=(11, 4))
ax.plot(mv.weeks, mv.y / 8.2, color='#d39b1c', lw=1, label='protest events, log(1+x) / 8.2')
ax.plot(mv.weeks, mv.K_obs, color='#444', lw=1.2, label='NGO activity input (lagged, / running max)')
ax.plot(mv.weeks, mv.A_obs, color='#3b6fd6', lw=1, label='search attention input (lagged, / running max)')
for b in m.BREAKS:
    ax.axvline(b, color='r', ls=':', lw=1)
ax.legend(fontsize=8); ax.set_title('BLM training inputs, 2016-2025 (red: CCC coding breaks)', fontsize=10)
guard.fig(4, 'blm_inputs', f, 'The BLM training inputs on their declared scales: NGO activity and attention enter one week lagged and divided by their own running maximum, so no later data reach the model. Origins whose window crosses a red line (CCC coding change) are not used for fitting.', state_dir=HERE)
