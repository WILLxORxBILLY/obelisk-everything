# tracker #104: brief (quoted verbatim from the head)

Owner ratchet. Lead: Obelisk head (worktree obelisk-head-handover-a8d468). Date 2026-10-29. Authority: W-070 (Will, 2026-10-29, "Keep it").

> tracker #104 (organization exercise), on Will's word W-070 ("Keep it": the sentence-by-sentence index of the approved theory, theory/CLAIMS.jsonl, stays live and kept up to date; its binding says repairing the builder becomes wanted work, to be scoped and put to Will). DESK SCOPE ONLY: write a scope document; change no code, no theory file, no register file, no pin. Another agent is editing Lean files, claim-map.json, check_proofs.py and CLAIMS.jsonl notes in this same worktree right now: do not touch any of them, and do not run anything that writes into the repository.
>
> Worktree /Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468. Write exactly one folder: records/runs/20261029-register-builder-scope/ (brief.md quoting this brief, SCOPE.md). Read: .github/scripts/claims_register.py (all of it), test_claims_register.py, check_all.py's register lane, theory/CLAIMS.jsonl and theory/claims-bindings.json (structure), records/runs/20261029-organization/inventory/A-theory-carriers.md §3 P3 and C §3 problem 4, records/runs/20261029-fifteen-october-wordings/ and records/runs/20261029-clean-edition/ (the register bookkeeping each needed: re-keys, builder line recognition, re-pins), tracker #48's question (17 hypothesis rows H-001..H-017 pointing into a folder of the old canonicle repository; `build` would retire them), and the builder's refusal of dated-note lines (tracker #68).
>
> SCOPE.md must answer in plain words first, then technically:
> 1. Why `build` cannot run today, every reason, with evidence (read-only `check`, `check --statements`, `check --citations` are allowed; never `build`).
> 2. What "kept up to date" should mean so that a theory edit does not need hand re-keys and re-pins each time (TC-028 and TC-029 each needed them): options, e.g. stable row ids not tied to text hashes; the builder reading ruling tags and dated notes correctly; fixtures vendored so the 17 canonicle-fixture tests run here; the hypothesis rows kept as external pointers without retiring.
> 3. For each option: what changes, effort (hours), risk, whether any register row's statement, status or approval could change (none may without Will), what Will would see.
> 4. Which parts depend on Will's answer to tracker #48 (the 17 old hypothesis rows: keep as pointers or retire) and which do not.
> 5. A recommended plan with the cheapest test that could show it wrong first (CLAUDE.md "What the head may decide alone": the cheapest killing test before building), and one plain question for Will with a pick.
> Cite tracker #104 and W-070. End your report with a 150-word summary and one status line.

## How the owner kept to it

- Every check and probe ran against a clean export of the committed tip `37b2778` (`git archive HEAD`) in the session scratch folder, not against the worktree, because another agent is editing `theory/CLAIMS.jsonl` and `theory/proofs/claim-map.json` there now (worktree register sha256 at the time: `1a0eda34…`, committed and pinned: `3d7386ab…`). Nothing ran inside the repository; `git status` was the same before and after.
- `build` was never run as a command. `check --statements` calls the builder's `build()` function in memory and writes its result to a temporary file outside the repository; the two probes in `probes/` do the same. The register tests were run once on the export (they rebuild only in temporary copies).
- One test variant (the 17 fixture tests with the two missing canonicle folders dropped from their copy list) was run on a second scratch copy; no repository file was edited.
- Files written: this folder only (`brief.md`, `SCOPE.md`, `probes/` with two read-only probe scripts and the saved outputs). Scratch paths in the saved outputs are shortened to `<scratch>`.
