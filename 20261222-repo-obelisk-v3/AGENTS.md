# Obelisk v3 — Spatial Map

**Will Miller's latest word (typed or pasted, wherever said) governs.** Where any file, schema, or lock lags behind something Will said, follow Will's word and bring the repo up to match in the same pass. Push back only on mathematical, theoretical, or code merits — never on process rules.

## Where Things Live

- `canon/`: Approved foundation (`geometry.md`, `fields_and_state.md`, `measurement.md`) + verbatim `rulings.jsonl` (`LOCK.sha256`). When Will updates the model, update `canon/`, append to `rulings.jsonl`, and run `python3 tools/seal.py --canon`.
- `theory/`: Curated verified math above canon (`lenses/`, `dynamics/`, `acquisition/`, `measurement-candidates.md`). Check `theory/DEAD_ENDS.md` so you don't repeat a settled dead end.
- `lean/`: Lean 4.34 proofs (`Canon/` zero-Mathlib, `Lenses/QubitChart.lean`, `Mathlib/`). Zero `sorry`.
- `engine/`: Shared tested primitives (`canon_geom`, `constraint_field`, `coherent_bridge`, `learned_map`, `acquisition`, `quantum`, `hilbert_viewer`, `checks_2031`). Import from here instead of copy-pasting code. Runs claiming the implemented A dynamics use `ObeliskSystem(reference=ApexReference(...))` (`[R-038]`, [`engine/coherent_bridge/README_apex.md`](engine/coherent_bridge/README_apex.md)); `reference=None` is the legacy cell span.
- `lab/`: Experiments (`lab/<slug>/`) + `PRIOR_RUNS_LEDGER.md` (42 verified v1/v2 suites + 10 unverified Codex summary rows) + `_benchmarks/humanize/`.
- `inbox/` & `reviews/`: Optional staging and adversarial referee notes.
- Extra modeling/ML/CAD tools (pyvista, gmsh, build123d, opencascade, quimb, torch, qutip, ...): 68 isolated Python environments declared in `pixi.toml`, pinned by `pixi.lock`, plus Julia projects and binaries from the ArkenOS install. `python3 tools/toolbox.py list`, then `python3 tools/toolbox.py run <tool> script.py` (or `pixi run -e <tool> python script.py`). Never `engine/` dependencies; name the tool and version in any run that uses one.

## Commands

- Fast check (auto-updates `INDEX.md`, checks links, hygiene, canon lock, stdlib tests): `python3 tools/check.py`
- Full strict check (adds Lean builds, Node viewer tests, NumPy suites): `python3 tools/check.py --strict`
- Re-lock canon after a ruling from Will: `python3 tools/seal.py --canon`
- Seal a blind benchmark experiment before scoring held-out data: `python3 tools/seal.py lab/<slug>`

## Working With Will

- Any agent Will directs may work anywhere in the repo. *(Codex note: if `.git` is read-only in your sandbox, edit the files directly and leave `git commit` to Claude or Will.)*
- **Start every session by reading `inbox/ledger/ESTABLISHED.md`** (run `python3 tools/ledger.py build` if it is missing): what exists, what canon and the engine already point at, and which finished results nothing points at yet. `python3 tools/ledger.py search <words>` finds any entry and its tags. Generated and local, like `inbox/will-said/`.
- Findings first; plain words before labels; one question at a time with your pick first.
- Unsure what Will meant by a term (A, a field, a reading)? Before asking, search his own words across every tool's sessions: `python3 tools/will_said.py search A --word --sessions`, then `--context 2` on a hit. Quote what you find back to him with date and session. Retrieval only: canon and `rulings.jsonl` still set technical meaning, and no quote changes them until Will ratifies it.
- Exploratory probes can run with zero ceremony; completed Obelisk experiments include a 3D Hilbert-space replay (`engine/hilbert_viewer/`, `[R-028]`).
