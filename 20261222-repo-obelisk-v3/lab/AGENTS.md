# lab/

Empirical experiments and benchmarks.

- Check [`PRIOR_RUNS_LEDGER.md`](PRIOR_RUNS_LEDGER.md) (42 cold-archive suites + 10 unverified Codex summary rows) and [`../theory/DEAD_ENDS.md`](../theory/DEAD_ENDS.md) before running a test.
- **Zero-ceremony exploration:** During exploratory work (`"status": "explore"` in `manifest.json`, or a folder without a seal), iterate freely without pre-sealing checklists.
- **Completed / benchmark runs:** When an experiment is finalized (`"status": "completed"`), include a 3D Hilbert replay (`replay.html` via `engine/hilbert_viewer/`, `[R-028]`) and honest verdict in `manifest.json`. For blind out-of-sample benchmarks (`"status": "sealed"`), run `python3 tools/seal.py lab/<slug>` before scoring held-out data.
- **Obelisk arms go through `ObeliskSystem` only** (`engine/coherent_bridge/obelisk_system.py`). Never rebuild the construction with `smooth_operators`, `roughness` or `ReciprocalObserver`; `tools/check.py` fails any experiment that does. `"verdict": "INVALID"` (not a test of Obelisk) needs `invalid_reason` and `invalidated_by` and lives in `lab/_invalid/`; never import it or cite it without saying INVALID. `NULL` means a valid test that found nothing, and is checked like any result. Pass `n_scored_predictions` to `construction_audit()`.
- Keep large raw datasets (`> 2 MB`) outside the repo.
