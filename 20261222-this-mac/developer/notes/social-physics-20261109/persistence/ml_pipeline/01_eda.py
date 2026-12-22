"""Steps 1-2 on the training data (BLM only). Agent-written 2026-11-09 for the persistence test (../PREREGISTRATION.md).
The test movements' data are not built here. Run from persistence/: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I ml_pipeline/01_eda.py
"""
import sys
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import guard  # noqa: E402

CM = Path('/Users/wrm/Developer/billy/notes/cone-model')   # the model folder (frozen; read only from here)


def main():
    W = pd.read_csv(CM / 'event-study' / 'ml_pipeline' / 'weekly_raw.csv', parse_dates=['week'])
    N = pd.read_csv(Path(__file__).resolve().parents[1] / 'ngo_weekly.csv', parse_dates=['week'])
    T = W[['week', 'output', 'outer']].rename(columns={'output': 'protest_log', 'outer': 'attention_log'}).merge(
        N[['week', 'active_orgs_8w']], on='week', how='inner')
    T = T[(T.week >= '2017-01-02') & (T.week <= '2025-12-22')]
    T['ngo_log'] = np.log1p(T['active_orgs_8w'])
    T = T.drop(columns=['active_orgs_8w'])
    T.to_csv(HERE / 'blm_training_weekly.csv', index=False)
    guard.profile(T, target='protest_log', time_col='week', state_dir=HERE)
    guard.eda_figures(T, target='protest_log', time_col='week', state_dir=HERE)
    print(len(T), T.describe().round(2))


if __name__ == '__main__':
    main()
