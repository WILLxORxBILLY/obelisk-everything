"""Step 7 figure: the declared inputs for the development movements (no fitting). Agent-written 2026-11-09.
Run from spatial/: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I -B ml_pipeline/05_inputs_fig.py"""
import importlib.util, sys
from pathlib import Path
import numpy as np
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import guard  # noqa: E402
s = importlib.util.spec_from_file_location('m', HERE / '04_model.py'); m = importlib.util.module_from_spec(s); s.loader.exec_module(m)
plt = guard._plt()
f, axes = plt.subplots(len(m.DEV), 1, figsize=(11, 9), sharex=True)
for ax, mv in zip(axes, m.DEV):
    d = m.Data(mv)
    ax.plot(d.weeks, d.D, color='#c0392b', lw=1, label='trigger drive D')
    ax.plot(d.weeks, d.A, color='#16a085', lw=1, label='calendar A')
    ax.plot(d.weeks, np.log1p(d.K.sum(1)), color='#444', lw=1.2, label='log(1 + standing organisations, all counties)')
    ax.plot(d.weeks, d.S - d.S[d.tr].mean(), color='#2e6fd6', lw=1, label='coverage S (centred)')
    ax.axvspan(d.weeks[d.tr[0]], d.weeks[d.tr[-1]], color='#f3e9c6', alpha=0.4)
    ax.set_ylabel(mv, fontsize=8)
axes[0].legend(fontsize=7, ncol=4)
guard.fig(4, 'dev_inputs', f, 'The declared inputs for the five development movements, causal at every week: the trigger drive D (dated qualifying triggers, 2-week memory), the calendar A (last year this week was in the top 5%), standing organisations K summed over counties, and national coverage S (other-issue events, trailing 52 weeks). Shaded: the 2018-2021 training period. Coverage rises steadily, which is why it enters as a covariate and not as dynamics.', state_dir=HERE)
