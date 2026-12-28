# Results: the seven oldest Lean modules into the cell era (TC-030)

tracker #107. Owner alpha-trion; reviewer starscream (not yet run). Base commit `37b2778` (branch `claude/obelisk-head-handover-a8d468`). While this ran, the head committed `f9faf05`..`66a4d52` in the same worktree (W-072 to W-079 records); none of those commits touches a file this record changes (checked with `git diff --stat 37b2778 66a4d52` on `.github`, `theory/CLAIMS.jsonl`, `theory/proofs`, `theory/changes`, `theory/current-source`, `theory/formalization`), so the work applies on `66a4d52` as it stands; the final scratch tests below are on `66a4d52`. Nothing committed by the owner. Change record: `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`. Ledger: `THEOREMS.md`. For Will: `WILL-TABLE.md`.

## Result

On Will's word W-071 ("Update them"), the seven original modules now encode his later rulings, the originals are kept byte for byte, and one build root checks every module.

- **Fixed ray.** `Placement` no longer has `ray` and `on_ray` (W-017, W-024, W-025). The old field is the named proposition `Placement.OlderEncodingFixedRay`. The eighteen results whose proofs used it (`Placement.same_content_place_eq_iff` and seventeen in `Interior.lean`) take it as an explicit hypothesis `hR`, conclusions unchanged: results for the older fixed-height picture. Twenty-two results stated over `Placement` never used it and now hold for every placement.
- **Agents.** `Agents (M Agent Pattern)`: `target : Agent → M → Pattern`, `nestedIn`, `GoalDirected`; `cluster` and `cluster_nonempty` removed (W-054). No theorem used either form.
- **Older units.** `Configurations`, `HasState`, `stateless_of_unexpressed` and `Applicable` keep their statements, docstrings mark them as the older units (W-018).
- **Headers.** "Status: PROPOSED encoding" becomes approved, not ratified (S52), naming TC-020 and TC-030 (Core, StateLaw, Geometry, Residual, Model; Interior gains a TC-030 paragraph). StateLaw notes W-055. Coverage is byte-identical to its pin.
- **One root.** `Obelisk.lean` imports all 26 modules.
- **Ledger** (346 declarations): 3 new, 19 restated (18 under the older-encoding hypothesis, `Agents` to W-054), 23 generalised (22 theorems, `Placement`), 301 unchanged (287 plainly, 12 older-unit bookkeeping definitions, `MA`/`MB` unchanged in content), 0 removed. Four structure fields removed.

**Mechanics chosen** (TC-030 Options): option 1, remove the field and name it as a hypothesis, keep every declaration name. Reasons: names in `check/Axioms.lean`, `check/InteriorAxioms.lean` (preserved, still pinned and unchanged), the claim map and the register keep resolving; `Cells` already is the free-height placement, so no second one was added.

## Assumptions

- W-071 lifts byte preservation only to encode rulings already given. No claim beyond W-016, W-017, W-018, W-024, W-025, W-054, W-055 is encoded. The agent target being per moment is the least-deciding form of "no target-adaptation law is selected, the fixed-target case remains" (S54); it is put to Will (TC-030, Questions 1 and 2).
- `Pattern` is left abstract; `nestedIn` keeps S48's words with no meaning (Question 3).
- W-020 (cells below A's height) is not in the brief's list and is not added to `Placement`; `Cells` carries it.

## What this does not establish

- No result is newly shown to hold *for cells as `Cells`*: the "generalised" results hold for any `Placement`; a `Placement` built from cells' places at a moment is not defined in Lean here (the main cell forms are already in `Cells.lean`).
- No restated result is shown false without its hypothesis in Lean, except as already witnessed for cells by TC-020 (T24, T27, T28 in `Cells.lean`); the TC's picture gives a plain counterexample for `same_content_place_eq_iff`, not formalized.
- Carriers that describe the old Lean are not edited (outside the file list): RULES.md line 26, TRACE.md 70/72/104, LEAN.md 30/69/243/264, SIGNATURE.md 62, REPRODUCTION.md 29 (listed in TC-030, "Stale elsewhere").
- Not adopted; not ratified; not reviewed.

## Build receipt

- **Toolchain:** `leanprover/lean4:v4.34.0` (Lean 4.34.0, commit 293d5d0c, arm64-apple-darwin); Mathlib `5ed2965256430c3649e86755f9576b54eca72435` (input `v4.34.0`), other packages as `lake-manifest.json`. No cache download (`lake exe cache get` not run).
- **Sources:** working tree on `37b2778`/`66a4d52` with this record's changes; sha256 of the live files: `Obelisk.lean` 49125067…, `Core` 57ebf552…, `StateLaw` 2f026ffb…, `Geometry` 841cfe07…, `Residual` 2519a79b…, `Model` 2057d4ae…, `Coverage` efd7e3d9… (= pin), `Interior` 18573853…, `check/CellEraUpdateAxioms.lean` 11b67208….
- **Commands:** `cd theory/proofs/lean && ~/.elan/bin/lake clean && ~/.elan/bin/lake build`. `lake clean` here also cleared the dependency builds, so this was a full local compile of Mathlib and the project (1 h 24 min; 25,829 s user).
- **Result:** `Build completed successfully (8958 jobs).`, exit 0 (`outputs/11-lake-build-clean.log`, sha256 `0e5a1757d753ceeb5b51a005e7636994a3c44d2ecb945b52a03410a9dc879bcf`). An earlier incremental build of the same sources: 8951 jobs, success (`outputs/10-lake-build-first.log`).
- **Warnings:** 43 `warning:` lines, all in project files and all deprecation or linter notices already present in the originals: Interior 29 (the "33 linter and deprecation warnings" of the verbatim port, as now counted), Cells 9, CircleSegment 5. None in Core, StateLaw, Geometry, Residual, Model or Coverage; no `sorry` warning.
- **Axiom reports:** all 22 files `check/*.lean` run with `lake env lean` after the clean build (`outputs/axioms/`), including the new `check/CellEraUpdateAxioms.lean` (every one of the 346 declarations of the seven modules) and the unchanged preserved `check/Axioms.lean` and `check/InteriorAxioms.lean`. 1,178 declaration reports name axioms, 14 name none; the union of all axioms named is exactly `propext`, `Classical.choice`, `Quot.sound`.
- **Placeholders:** `check_proofs.py` (comment-stripped scan) finds no `sorry`, `admit` or `axiom` declaration in any project Lean file.

## Checks, before and after

| Check | Before (37b2778) | After, worktree | After, scratch copy with the index row and `pins_candidate.py` |
|---|---|---|---|
| `python3 .github/scripts/check_proofs.py` | PASS (`outputs/04`) | PASS (`outputs/32`) | PASS |
| checker tests `test_check_proofs.py` | 31 pass | 34 pass (one adapted, three added) | 34 pass |
| `claims_register.py check --statements` | 56 differences (0 statement, 0 status, 1 approval, 18 gone, 10 added, 27 refused); maps c22b8420 / 63653029; differences e5f6979f (`outputs/02`) | INCOMPLETE only for "TC-030 missing from index" (the README row is the head's); otherwise identical (`outputs/30`) | identical to before: 56 differences, same three hashes; register 1a0eda34 (`outputs/41`) |
| `claims_register.py check --citations` | PASS (`outputs/03`) | PASS (`outputs/31`) | PASS |
| check-script suite (`PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -B -m pytest .github/scripts -q -p no:cacheprovider`) | 21 failed / 114 passed (`outputs/01`) | 40 failed / 100 passed: the 21, plus 17 register tests and 2 subtests that need the index row and the register re-pin (`outputs/33`) | **21 failed / 117 passed, the identical 21** (114 + the 3 new checker tests), on 37b2778 (`outputs/42`) and again on 66a4d52 (`outputs/52`) |
| research checker (`check_research.mjs`, SETUP.md §5 node modules) | not run on base | — | 9 errors, the baseline set (math in older run folders, one link). pinnedDocuments on 37b2778 + TC-030: 123 / e9146a75… (`outputs/40`); **on 66a4d52 + TC-030: 125 / 88c4ca9a…** (`outputs/50`), the two extra being the head's `records/WILLS-WORDS.md` and `records/hermes-comments/LOG.md` |
| `node --test test_research.mjs` | — | — | 15/16; the CLI test fails on the same 9 baseline errors; the document-pin test passes (`outputs/43`, `outputs/53`) |

`claims_register.py build` was never run.

## Pins and records

- `check_proofs.py`: `ORIGINALS_DIR`, `UPDATED_FILES`, `DATED_COPY_FILES`. Manifest pins of the updated files are checked against the dated copy; Coverage against both copies; the dated copy may hold only the originals and its README; `history/` is excluded from project Lean files; `claim-map.json` must name `updated_files` with a ruling; `lakefile.toml` must not name the dated copy; `Obelisk.lean` must import every module (line-anchored). `SOURCE-MANIFEST.json` and its sha256 pin unchanged.
- `test_check_proofs.py`: `test_missing_preserved_file_fails` now deletes the dated copy's `Core.lean` (and live `Coverage.lean`); added `test_dated_copy_bytes_are_pinned`, `test_dated_copy_is_not_a_project_file_and_takes_no_extra_files`, `test_root_imports_every_module`.
- `reproduce.sh`: root build note, new step `lake env lean check/CellEraUpdateAxioms.lean`; per-module steps kept.
- `claim-map.json`: inventory (Geometry def 12→13, Interior theorem 149→151), `check/CellEraUpdateAxioms.lean` (lean_files, inventory, added_files), new `updated_files` (7 entries, ruling and original sha256), TC-030 notes in `assumptions` of reference-geometry, interior-core, exterior-links; header-status summary rewritten (keeps "PROPOSED"; that claim has no register row, and the rebuild map is unchanged). No status changed; no other summary changed. `CLAIM-MAP.md` follows.
- `theory/CLAIMS.jsonl`: TC-030 note fields on CL-034, CL-035 (its single `addendum` becomes `addenda` [TC-025, TC-030], as CL-045 has), CL-101, CL-162, CL-163, CL-168, CL-169, interior-core, exterior-links. Statements, statuses, approvals, keys unchanged. sha256 3d7386ab… → 1a0eda347efeca6ae34ee2a8aa3f488b753925ca20d8fb27ea91b82595919b30. Script: `apply_register_notes.py`.
- `PROVENANCE.md` section "Originals kept, live files updated"; `PRESERVATION.json` top-level `note` (no pin changes; nothing parses the file); `theory/formalization/lean/README.md` dated note (duplicate not deleted).

## Candidate for the head (not applied)

1. Add `index-row.txt` to `theory/changes/README.md`.
2. With the new files tracked (staged or committed), run `python3 -I records/runs/20261029-lean-cell-era/pins_candidate.py <root> 88c4ca9acaaecddbcb90832b1220cdb4d6089eebf9b8029521c2bfb1e537ee69 66a4d5256eb03dc95dbf602401fe8724f64290f0`: register pin 3d7386ab → 1a0eda34 in `check_all.py` and `test_claims_register.py`; research contract `checkedDocuments` 121 → 125 (theory 94 → 96 for TC-030; records 4 → 6 for the head's two files, which were not re-pinned when committed), sha256 88c4ca9a…, note extended. The script recomputes the count from the contract's definition and asserts both TC-030 paths are tracked; if the commit adds other non-run-folder Markdown, re-measure the sha256 with `check_research.mjs`.

Tested together on scratch clones (37b2778, then 66a4d52, each + this working tree + the row + the candidate): results in the last column above.

## How to check

```sh
cd theory/proofs/lean && ~/.elan/bin/lake build && for f in check/*.lean; do ~/.elan/bin/lake env lean $f; done
shasum -a 256 history/2026-10-29-canonicle-originals/Obelisk.lean history/2026-10-29-canonicle-originals/Obelisk/*.lean
cd ../../.. && python3 .github/scripts/check_proofs.py
python3 records/runs/20261029-lean-cell-era/ledger.py . | diff - records/runs/20261029-lean-cell-era/outputs/20-ledger-raw.tsv
```

Scripts in this folder: `apply_interior_hypothesis.py` (the Interior signature edits; the four call sites it missed were fixed by hand and are in the diff), `apply_claim_map.py`, `apply_register_notes.py`, `ledger.py`, `theorems_md.py`, `pins_candidate.py`.

STATUS: done, not run: starscream review; the head's index row and pins_candidate.py (tested on scratch clones only)

## Review and fixes (head, 2026-10-29)

starscream review (`review.md`): pass with fixes, 6 findings; the build, the axiom reports, the full diff of the seven modules, the dated copy and the checks were rerun and match. Applied by the head: F2 (WILL-TABLE §(c) retitled: those results were already true of any set of places, including cells', and this update shows nothing new for cells; row 7: five of the seven headers say approved); F1 (dated TC-030 pointer notes added under the stale lines of LEAN.md 69 and 264, SIGNATURE.md 62 and 64, TRACE.md 70, 72 and 104, REPRODUCTION.md 29; RULES.md line 26 left for the carrier refresh, its register note CL-101 already corrects it). Left as tracked follow-ups (not fixed here; they need a Lean edit and rebuild or a new guard): F3 the `Agents` docstring says more than the Lean enforces and is silent on persistence across moments; the new header status wording reaches beyond what S52 approved; the six updated files have no checksum pin, so `check_proofs` would not catch a weakened statement (a planted `(hFalse : False)` passed). Checks after the fixes: check-script suite 21 failed / 117 passed (the same 21); `check --statements` 56 differences (0/0/1).
