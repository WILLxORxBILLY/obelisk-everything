---
name: obelisk-lab
description: Use when designing, running, or reporting an empirical experiment in `lab/`.
---

# Obelisk Lab Workflow (Explore Fast -> Seal Benchmarks -> Replay)

1. **Check prior runs & dead ends:** Glance at `lab/PRIOR_RUNS_LEDGER.md` (42 prior suites) and `theory/DEAD_ENDS.md`.
2. **Zero-ceremony exploration (`status: "explore"`):**
   - To test an idea quickly, create `lab/<slug>/` and run your script — no pre-sealing ceremony or 15-field checklist required.
   - Import shared primitives from `engine/` (`canon_geom`, `constraint_field`, `coherent_bridge`, `learned_map`, `acquisition`, `quantum`, `hilbert_viewer`) instead of copy-pasting code.
3. **Blind out-of-sample benchmarks (`status: "sealed"`):**
   - When running a blind test against held-out data, write `protocol.md`/`run.py` and run `python3 tools/seal.py lab/<slug>` before scoring the held-out split.
4. **Completed runs (`status: "completed"`):**
   - Include a minimal `manifest.json` (`id`, `title`, `status: "completed"`, `verdict`) and a 3D Hilbert-space replay (`replay.html` via `engine/hilbert_viewer/`, `[R-028]`).
   - Keep raw data files `> 2 MB` outside the repo.
   - Run `python3 tools/check.py` (which auto-updates `lab/INDEX.md`).
