"""Step 12 figure: training error by lag on BLM for the frozen law and the three baselines. Agent-written 2026-11-09.
Run from persistence/: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I ml_pipeline/12_eval_fig.py"""
import importlib.util, json, sys
from pathlib import Path
import numpy as np
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import guard  # noqa: E402
spec = importlib.util.spec_from_file_location('m', HERE / '03_model.py'); m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
fz = json.loads((HERE / 'frozen.json').read_text()); L = fz['law']
mv = m.blm(); o = m.fit_origins(mv); y0, Y = m.targets(mv, o)
f = m.forecast(mv, m.history(mv, L['beta'], L['c']), o, L['beta'], L['kappa'], L['tau_k'], L['c'])
f3 = m.forecast(mv, m.history(mv, 0, 0), o, 0, 2, 26, 0)
P = {'stays put (B1)': np.repeat(y0[:, None], 12, 1), 'old law (B3)': y0[:, None] + fz['B3_G'] * (f3[:, 1:] - f3[:, :1]),
     'law with persistence': y0[:, None] + L['G'] * (f[:, 1:] - f[:, :1]),
     'plain regression (B2)': y0[:, None] + m.b2_design(mv, o) @ np.array(fz['B2_coef_per_lag [const, ngo, week0, attention]']).T}
plt = guard._plt()
fig, ax = plt.subplots(1, 2, figsize=(11, 4))
cols = {'stays put (B1)': '#888', 'old law (B3)': '#b48cff', 'law with persistence': '#d39b1c', 'plain regression (B2)': '#3b6fd6'}
for k, p in P.items():
    ax[0].plot(range(1, 13), np.mean((p - Y) ** 2, axis=0), label=k, color=cols[k], lw=2)
ax[0].set_xlabel('weeks ahead'); ax[0].set_ylabel('mean squared error, log(1+protest events)'); ax[0].legend(fontsize=8)
ax[0].set_title('BLM training error by horizon (377 origins)', fontsize=9)
dO = (f[:, 1:] - f[:, :1]).ravel(); dy = (Y - y0[:, None]).ravel()
ax[1].scatter(dO, dy, s=3, alpha=0.3, color='#d39b1c'); ax[1].axhline(0, color='k', lw=.5); ax[1].axvline(0, color='k', lw=.5)
ax[1].set_xlabel("law's change in output activation since week 0"); ax[1].set_ylabel('observed change in protest since week 0')
ax[1].set_title(f"Fitted gain G = {L['G']:.2f}: the law's rise predicts a fall", fontsize=9)
guard.fig(12, 'blm_training_error', fig,
          f"Left: on BLM, the frozen law with persistence ({fz['training_mse']['law']:.3f}) barely beats stays-put ({fz['training_mse']['B1_stays_put']:.3f}) and the old law ({fz['training_mse']['B3_old_law']:.3f}), and is clearly worse than the plain regression ({fz['training_mse']['B2_regression']:.3f}) at every horizon. Right: the fitted gain is negative, so the fit uses a rise in the law's output activation as a sign that protest will fall: the law is being read upside down.", state_dir=HERE)
