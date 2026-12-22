# Lean results: the margin of C-049's memory example (tracker #196)

> *Note added 2026-11-12 by the session `58aa4fb9` (agent-written, tracker #196), after the project's reviewer pointed it out: this file and `MarginFacts.lean` sit in a run folder. The working agreement keeps Lean in `theory/proofs/lean/` only. Until the module is moved there, built by `lake build` and given an axiom report under `check/`, what follows is a standalone check with `lake env lean`, not Lean verification of record.*

Agent-written 2026-11-12 by alpha-trion (a subagent of Claude Code session `58aa4fb9`, a worker
session, not lead). Not independently reviewed. Nothing here is adopted: every definition in
`MarginFacts.lean` is an ADDED candidate encoding, and the opposing cast as an added loss rate is
an agent construction (see `../RESULTS.md`). Nothing is committed.

## The picture first

Before the attack (record's values k = 1, λ = 3/4, γ = 3): silence, the divide (2/5, 1/2) and
the lit state (2/3, 3/2). Under a steady added loss a, the divide climbs and the lit state sinks
along the patch's resting curve; they meet at (1/2, 1) when a reaches the margin m = 1/4, and past
it only silence is left. The basins of the unattacked system do not move; only where the attacked
system rests moves. The attacked lit state stays in the region where, with the attack switched
off, both the patch and the place are rising, so the unattacked run climbs back to (2/3, 3/2).
A second fact came out that the brief did not ask for: for any attack 0 < a ≤ 1/4 the attacked
divide is also in that region, so it too climbs back to the lit state once the attack stops.

## Result by statement

**S1 (existence threshold and the two descriptions): proved, as stated, for k > 0, λ > 0,
γ > 1, a ≥ 0.**
- `s1_exists_iff`: (∃ ρ e, RestA k λ γ a ρ e) ↔ a ≤ margin k λ γ. `RestA` is exactly the brief's
  three conditions: k (1 - ρ) e = (λ + a) ρ, e > 0, e (1 + ρ e) = γ ρ e.
- `s1_root_of_rest`: every such state has ρ a root of (k γ + λ + a) ρ² - k (γ + 1) ρ + k = 0 and
  e = γ - 1/ρ.
- `s1_rest_of_root`: every real root ρ, with e = γ - 1/ρ, is such a state. The "right range" is
  automatic: `s1_root_range` shows every root has ρ > 0 and ρ > 1/γ (equivalently e > 0), so no
  range hypothesis is needed.
- `s1_rest_cases`, `s1_roots`: for a ≤ m the resting states are exactly (rhoDiv a, eDiv a) and
  (rhoLit a, eLit a), the real roots of the ρ-quadratic are exactly rhoDiv a and rhoLit a, and
  rhoDiv a ≤ rhoLit a, which justifies calling them the smaller and the larger root.
- Supporting: `restA_iff` (RestA ↔ ρ (γ - e) = 1 and k e² - k (γ - 1) e + (λ + a) = 0),
  `margin_sub_eq` (m - a = k (e - (γ - 1)/2)² at every attacked resting state, which is the whole
  reason for the threshold).

**S2 (ordering under attack): proved, as stated.**
- `s2_chain`: for 0 ≤ a ≤ a' ≤ m, rhoDiv a ≤ rhoDiv a' ≤ rhoLit a' ≤ rhoLit a, and
  eDiv a ≤ eDiv a' ≤ eLit a' ≤ eLit a.
- `s2_strict`: for 0 < a ≤ m, rhoDiv 0 < rhoLit a and eDiv 0 < eLit a.

**S3 (stretch): proved, for 0 ≤ a ≤ 1/4 (the brief asked for a < 1/4; the end point is included)
and every relaxation rate τ > 0.**
- `s3_attacked_lit_returns`: at k = 1, λ = 3/4, γ = 3, any run of the UNATTACKED system
  (`CoupledMemory.IsRun τ`) started at (rhoLit a, eLit a) is monotone non-decreasing in both
  coordinates and tends to (2/3, 3/2). Route: the attacked rest is in `CoupledMemory.UpperLens`
  (the unattacked patch rate there is a ρ ≥ 0, the place is exactly on its answer, and
  e ≥ 1 > 1/2), then `CoupledMemory.upperLens_to_lit`.
- `s3_any_attacked_rest_returns` (beyond the brief): for 0 < a ≤ 1/4, the same from every attacked
  resting state, the attacked divide included (`rest_e_gt_half`: (e - 1)² = 1/4 - a < 1/4).
- `margin_record`: margin 1 (3/4) 3 = 1/4.

## Standalone or reused

The model is restated standalone with real numbers (`RestA`, `margin`, the roots through
`sroot = √((m - a)/k)`), and tied to the repository by proved bridges, not by assertion:
- `restA_iff_repo`: RestA k λ γ a ρ e ↔ `InteriorStore.plainRate k e (λ + a) ρ = 0` ∧
  `CoupledMemory.answer γ (ρ e) = e` ∧ 0 < e, for all k > 0, λ > 0, a ≥ 0.
- `attacked_patch_record`: plainRate 1 e (3/4 + a) ρ = `CoupledMemory.patchE ρ e` - a ρ.
- S3 uses `CoupledMemory.IsRun`, `UpperLens`, `patchE`, `placeE` and `upperLens_to_lit` directly.

## How it was checked

    cd /Users/will/Developer/obelisk/theory/proofs/lean
    lake build --no-build Obelisk.CoupledMemory     # "All targets up-to-date (8925 jobs)", exit 0
    lake env lean /Users/will/Developer/obelisk/records/runs/20261112-margin-bridge/lean/MarginFacts.lean   # exit 0

- Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit 293d5d0c0c3f), `leanprover/lean4:v4.34.0`;
  Mathlib pinned at `5ed2965256430c3649e86755f9576b54eca72435` (lake-manifest).
- Repository HEAD when checked: `0a00b49af69baacd132eac8c77e6632401e0f425` (branch
  `claude/session-e13cf057-20261111`); the run folder is untracked.
- Nothing was built: the dependency was already up to date. No download, no `lake update`, no cache
  fetch, no remote search tool and no external prover were used.
- Warnings: none. Errors: none.
- `grep -nE "sorry|admit|native_decide|^axiom|sorryAx" MarginFacts.lean`: no match.
- File SHA-256: `94798a1caeee7df60920508b473601f3e7faf5c6b0af4d6665b490b612428306` (446 lines).
- Output log SHA-256: `4d095a1ef3f6a18766867b1b6788329ceb00837eff67f12af61b972e25f7d112` (the log
  was written to the session scratchpad, not the repository; its full text is below).

Axiom report (the complete output of the command; every one of the 37 declarations in the file):

    'Obelisk.MarginFacts.restA_core' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.restA_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.restA_iff_repo' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.attacked_patch_record' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.s1_exists_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.s1_root_of_rest' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.s1_rest_of_root' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.s1_root_range' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.s1_rest_cases' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.s1_roots' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.s2_chain' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.s2_strict' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.margin_record' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.s3_attacked_lit_returns' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.s3_any_attacked_rest_returns' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.margin' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.RestA' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.sroot' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.eDiv' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.eLit' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.rhoDiv' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.rhoLit' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.rhoQuad' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.eQuad_bounds' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.restA_of_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.margin_sub_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.sroot_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.sroot_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.eDiv_eLit_quad' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.eQuad_cases' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.eLit_lt' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.eDiv_le_eLit' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.rest_div_lit' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.sroot_anti' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.upperLens_of_rest' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.rest_e_gt_half' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Obelisk.MarginFacts.eLit_record_gt_half' depends on axioms: [propext, Classical.choice, Quot.sound]

The list was produced from the file's own top-level `theorem` and `def` names. It does not include
compiler auxiliaries or equation lemmas, as the repository's `check/*Axioms.lean` files do from an
environment scan. No `check/` file or `reproduce.sh` step was added, because the brief puts this
file outside the build and forbids edits there.

## What this does not establish

- **No dynamics under attack.** Nothing proves that a run of the attacked system started at the
  lit state tends to the attacked lit state, or stays near it, for a < m. Nor does anything prove
  the attacked resting states are stable or unstable, or that an attack with a > m drives the patch
  to silence. So finding 2 of `../RESULTS.md` ("undone once it stops", "wins for good above it") is
  proved only in its resting-state form: if the attacked system has come to rest, stopping the
  attack brings back the lit state. The time-dependent claims remain numerical.
- **Existence of runs is not proved** (as in `CoupledMemory`); S3 is about any given run.
- S3 is proved only at the record's values. The general family (any k, λ, γ) has no unattacked
  basin theorem in the repository to connect to; `upperLens_to_lit` is specific to γ = 3, λ = 3/4,
  k = 1. `WholeSystemFlow`, `WholeSystemExistence` and `MemoryDivide` were not needed and were not
  read.
- At a = m the two states coincide (a double root); S1 counts that as existence. Nothing is said
  about a > m beyond nonexistence of a lit resting state.
- Findings 3 to 6 of `../RESULTS.md` (critical slowing down, sudden drops, least total effort, the
  shortfall-answering place) are not touched.
- No `check/` file, no `reproduce.sh` step, no build-root entry. Not reviewed (the reviewer must
  not be this agent).

STATUS: done, not run: independent review; attacked-system dynamics (convergence under a sustained attack, tipping above the margin); check/ and reproduce.sh integration (out of the brief's bounds)

## 2026-11-12, later: moved into the Lean project (tracker #196)

Agent-written by alpha-trion (subagent of Claude Code session `58aa4fb9`), on the lead's brief
answering the reviewer's second hold reason. Nothing is adopted and nothing is committed; no
conjecture record was opened.

**Result.** The file is now the module `Obelisk.MarginFacts` at
`theory/proofs/lean/Obelisk/MarginFacts.lean`, outside the build root (not imported by
`Obelisk.lean`). `lake build Obelisk.MarginFacts` succeeds with no warnings. Its axiom report
`theory/proofs/lean/check/MarginFactsAxioms.lean` names all 53 declarations the module adds to
the environment and every one depends only on `propext`, `Classical.choice`, `Quot.sound`
(39 on all three, 14 proof auxiliaries on `propext` alone); no `sorryAx`. `check_docs.py` and
`check_research.mjs` pass. **`check_proofs.py` does not pass yet**: it needs two one-line entries
in `.github/scripts/check_proofs.py`, a file outside this brief's touch list (see "What was not
done"). With those two entries added to a scratch copy of the checker and run against this
checkout, it reports 0 errors.

**What was moved, and what changed.** Body (the file's lines 11 to 407: the "Standing" and
"Before and after" notes, every definition, statement and proof) is byte-identical to the run-folder
copy (checked with `diff`). Two changes only: (1) the provenance paragraph of the header (lines 7
to 10) now says the file was moved here on 2026-11-12 under tracker #196, that it is an ADDED
candidate encoding that adopts nothing, that the opposing cast as an added loss rate is an agent
construction, and how to build it and where its axioms are; (2) the 37 trailing `#print axioms`
lines (and the blank line between them) were dropped, since the project keeps axiom reports in
`check/`. No proof had to change to build as a module. Imports unchanged (`import
Obelisk.CoupledMemory`). The run-folder copy stays, with one added first line naming the module of
record; it still checks with `lake env lean` (exit 0).

**Declaration count.** 37 written declarations by the checker's inventory pattern (8 `def`, 29
`theorem`), the same 37 as the first axiom report above. The environment scan finds 53: those 37
plus `eDiv._proof_1`, `margin._proof_1`, `rest_div_lit._simp_1_1` to `_7` and `sroot_sq._simp_1_1`
to `_7`. No private auxiliaries, so none had to be left out of the report. All 53 are in the
report.

**Commands and output** (in `theory/proofs/lean/`, `PATH="$HOME/.elan/bin:$PATH"`):

    lean --version
    # Lean (version 4.34.0, arm64-apple-darwin24.6.0, commit 293d5d0c0c3f3dded4688b3ccd6a33939ac5102b, Release)
    lake build Obelisk.MarginFacts
    # ✔ [8926/8926] Built Obelisk.MarginFacts (30s)
    # Build completed successfully (8926 jobs).      exit 0, no warnings (log: build.log)
    lake env lean <scratchpad>/ScanMargin.lean       # environment scan: constants whose module
                                                     # index is Obelisk.MarginFacts; 53 names
    lake env lean check/MarginFactsAxioms.lean
    # 53 lines, exit 0 (log: axioms.log): 39 "[propext, Classical.choice, Quot.sound]",
    # 14 "[propext]"; nothing else; no sorryAx
    grep -nE "\bsorry\b|\badmit\b|sorryAx|^axiom" Obelisk/MarginFacts.lean check/MarginFactsAxioms.lean
    # no match

In the repository root:

    python3 .github/scripts/check_proofs.py
    # Obelisk.lean does not import MarginFacts
    # Axiom report check/MarginFactsAxioms.lean is not covered: add Obelisk/MarginFacts.lean to AXIOM_REPORT_MODULES in check_proofs.py
    # FAIL: 2 proof-structure error(s)                 exit 1
    # (same checker, scratch copy with "Obelisk/MarginFacts.lean" added to AXIOM_REPORT_MODULES and
    #  OUT_OF_ROOT_MODULES, check_project on this checkout): 0 errors
    python3 .github/scripts/check_docs.py
    # PASS: local file links in 1057 tracked Markdown documents          exit 0
    node .github/scripts/check_research.mjs
    # "status": "PASS", "errors": []                                     exit 0

The part of `reproduce.sh` for this module is exactly its two new lines, `lake build
Obelisk.MarginFacts` and `lake env lean check/MarginFactsAxioms.lean`; both were run as above, with
no download. The rest of `reproduce.sh` (including its `lake exe cache get` step) was not run.

- Toolchain `leanprover/lean4:v4.34.0`; Mathlib `5ed2965256430c3649e86755f9576b54eca72435`.
- Repository HEAD at build time: `ba1074b1e48d9ef1b80699deb618253feb374741` (branch
  `claude/session-e13cf057-20261111`; another session committed during this work, the last seen
  being `529d214f`; none of its commits touched the files below).
- Job count 8926 (one more than the 8925 up to date before: the new module).
- SHA-256: `Obelisk/MarginFacts.lean` `ee7536a69b0eae7eb628bc105f1e0b4a2edf3920c37a7234d662afd8cbade75b`;
  `check/MarginFactsAxioms.lean` `7437a826cc62cbd38bb58785b6f191f4ac8a57669ae6e0211b4f182ddc5c922e`;
  `build.log` `19ecba2ad7a5679684353e47ef65cf0f1de3aaeb7e3302e5ebbb8caf6e493c33`;
  `axioms.log` `177db9bc1f67196ed0576f855bbea11a15bfe14a92aae53003332dcddc519916`; the run-folder
  copy with its new first line `9efe427315b79b4df7bb84aa1f2675deba1a6beb6a50a14d77c50adf687c83e8`
  (it was `94798a1c...` before the line was added).

**Files changed** (none committed):

- `theory/proofs/lean/Obelisk/MarginFacts.lean` (new): the module, header paragraph rewritten,
  trailing print lines dropped, body unchanged.
- `theory/proofs/lean/check/MarginFactsAxioms.lean` (new): the axiom report, 53 `#print axioms`
  lines from the environment scan, in the form of `check/StoreRestRiseAxioms.lean`.
- `theory/proofs/claim-map.json`: the two files added to `lean_files`; inventory
  `{"def": 8, "theorem": 29}` and `{}`; two `added_files` entries (no Will ruling adopts it, no
  conjecture record, tracker #196).
- `theory/proofs/CLAIM-MAP.md` and `theory/formalization/LEAN.md`: one dated note each (the
  twenty-ninth), 70 modules outside the root.
- `theory/proofs/reproduce.sh`: one build step and one axiom-report step at the end.
- `records/runs/20261112-margin-bridge/lean/MarginFacts.lean`: one first line naming the module of
  record.
- `records/runs/20261112-margin-bridge/lean/build.log`, `axioms.log` (new); this section.

**What was not done.**

- `.github/scripts/check_proofs.py` was not edited: it is outside this brief's touch list. The
  checker passes only with `"Obelisk/MarginFacts.lean",` added to both `AXIOM_REPORT_MODULES` and
  `OUT_OF_ROOT_MODULES` (the precedent commits 586a9dc5 and 3c02e76c each add those two lines).
  Until then `check_proofs.py` fails with the two errors above.
- No conjecture record, no `CLAIMS.jsonl` row, no README row. No theory text, approval, tracker
  or ledger write. No commit. No download, `lake update` or cache fetch. No external prover or
  remote search.
- The count in the note (94) is the number of lines in `reproduce.sh` beginning `lake env lean
  check/`; the previous note's 92 was evidently counted another way (the same count was 93 before
  this change).
- Not independently reviewed. Everything under "What this does not establish" above still holds;
  the move changes where the proofs are checked, not what they say.
