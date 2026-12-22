# TC-037 downstream: carriers and Lean notes (tracker #135)

Agent-written, 2026-11-11, by a subagent of the Claude Code session `62d1a55c`. Nothing committed.

**Authority.** TC-037 (`theory/changes/TC-037-no-cylinder.md`), approval W-092 (Will: "No cylinder. No need for it"), replacing W-088; Will's direction "Go ahead now" (ledger `dec-20261111-no-cylinder-downstream-go`). Also in force: his statement of the right-angle law (`dec-20261110-no-cylinder-only-right-angle-law`, a statement, not a ruling) and "i don't yet want to impose any rule on whether the cast from expressionspace onto the cone can't land on "nothing" or whatever." (`dec-20261110-cast-landing-on-nothing-not-ruled`).

**Pattern.** The TC-032/TC-036 pattern. Old words stay as history. Each note is dated 2026-11-11, labelled agent-written, and cites TC-037, W-092 and tracker #135. Will is quoted only from `theory/APPROVALS.jsonl` and the ledger. No statement, status, key, proof, definition, field, name or import was changed.

## Part 1: carriers

The line count stays the same in every file whose lines are pointed to by `CLAIMS.jsonl` or `claims-bindings.json`: RULES.md 168, THEORY.md 413, and CURRENT-POSITION.md, which was not touched. Notes in those files were added inside existing lines. **No pointer is affected.**

| File | Lines before→after | What changed |
|---|---|---|
| `theory/THEORY.md` | 413→413 | Line 98: a TC-037 note appended after the TC-033/W-088 sentence, which is kept as history. The note points to `history/CURRENT-POSITION-superseded.md`. |
| `theory/current.md` | 47→49 | Line 27 (W-088): a TC-037 note appended. New paragraph: **W-092** replaces W-088, quoting his statement and the cast-landing words as unruled. The evidence line now reads "W-085 to W-088, W-091 and W-092". |
| `theory/decisions.md` | 16→20 | W-088 row: "Replaced 2026-11-11 by W-092 (TC-037); this row is kept as history" added. New rows in the house form: W-089, W-090, W-091 and W-092, each with verbatim words from APPROVALS, its TC link, and the first sentence of the middle column marked agent-written. |
| `theory/PROOFS.md` | 63→63 | `cylinder-candidate` row: TC-037 note appended. |
| `theory/CONNECTED-RESEARCH.md` | 369→369 | Line 308: TC-037 note appended ("this paragraph selects none"). |
| `theory/formalization/RULES.md` | 168→168 | Line 92 (T10): TC-037 note added in the Plain cell. The Statement cell is unchanged. |
| `theory/formalization/LEAN.md` | 267→267 | Line 33 (Residual row): TC-037 note appended. Line 61 (G11 row): TC-037 note appended. |
| `theory/formalization/SIGNATURE.md` | 141→141 | Σ-S15 (line 42) and Σ-C1 (line 53): TC-037 notes appended. |
| `theory/formalization/TRACE.md` | 114→114 | G11 row (line 63): TC-037 note in the first text cell. |
| `theory/formalization/GAPS.md` | 412→413 | G11: one dated TC-037 bullet added after the "Will's fixed cylinder ... candidate" bullet. |
| `theory/formalization/ONTOLOGY.json` | 1632→1632 | Two `status_note` strings were extended in place, as a text edit. The JSON was not re-serialized and stays valid. They are the cone node (line 44) and the `fixedCylinder` normalization candidate (line 352). `ONTOLOGY.md` has no cylinder text and was not touched. |
| `theory/proofs/CLAIM-MAP.md` | 569→572 | `cylinder-candidate`: TC-037 paragraph after the TC-033 note, pointing to `RightAngleLaw.law_iff_cylinder`. e7c: one TC-037 assumption bullet, the same text as in claim-map.json. |
| `theory/proofs/claim-map.json` | 3544→3545 | e7c `assumptions`: one TC-037 string added in place. Summaries are unchanged. `cylinder-candidate` in the JSON is unchanged: it has no assumptions list, and the TC-033 pass did not touch it either. |
| `theory/changes/TC-033-cylinder-is-invariant.md` | 88→90 | Dated note under the header: "Superseded 2026-11-11 by TC-037 (W-092; tracker #135)". The record is kept as written. |
| `theory/changes/README.md` | 57→57 | TC-033 index row: "Superseded 2026-11-11 by TC-037 (W-092; ...)" appended to the last cell. The status column still says `applied`. |
| `theory/CLAIMS.jsonl` | 285→285 rows | A `tc_note` was added in place, as an edit to each line with no re-serialization, to CL-108 (line 108), CL-137 (line 137) and the claim-map row `cylinder-candidate` (line 214). Each note has `tc` TC-037, `authority.approvals` [W-092] and `effect` "carrier noted by TC-037; row unchanged". Every other field is checked equal to before. |

**On the normalization.** Several notes say the same thing about the candidate normalization built on the cylinder (`cylinderNorm`, G11): W-092's words do not decide whether it stays a candidate, and it was never adopted ("No formula is selected."). This is the agent's reading and is left to Will.

**Looked at and not changed:**
- `CLAIMS.jsonl` CL-173 (T32, "cylinder drawing") already has a TC-032 `tc_note` and is retired by hand. Its cylinder is a drawing rule, and a second `tc_note` key would duplicate the key.
- The claim-map row `exterior-links` ("cylinder drawing") is retired, with `tc_applied`.
- `theory/CURRENT-POSITION.md` and `theory/history/CURRENT-POSITION-superseded.md` were already done by TC-037.
- `theory/APPROVALS.jsonl` and `theory/claims-bindings.json`: the cylinder-candidate binding has no line pointer.
- `theory/proofs/README.md` (the hit is on E7c, with no cylinder wording).
- `theory/formalization/REVIEW.md` and `theory/proofs/upstream/*` are a review and a frozen upstream copy.
- `theory/formalization/lean/*`, `theory/proofs/lean/history/*`, `theory/sources/*` and `theory/current-source/RULINGS.jsonl` are history or sources.
- `theory/changes/TC-025`, `TC-032`, `TC-034`, `TC-035` and `TC-036` are change records of their own day.

## Part 2: Lean, comments and docstrings only

Snapshots taken before editing: `Obelisk/*.lean` (52 files) and `check/*.lean`, in the session scratchpad.

| Module | Lines | Notes added |
|---|---|---|
| `Obelisk/CylinderModel.lean` | 576→593 | Header note: the cylinder is no longer part of the model. The bound in `ModelCells` (= `WallCells.inside_wall`) is an assumption of the results that use it, not a rule. Will does not yet want to impose any rule (quoted from the ledger). The results stand as mathematics. The note points to `RightAngleLaw.law_iff_cylinder`. One line was also added to the `ModelCells` docstring. |
| `Obelisk/Expressionspace.lean` | 892→918 | Header note, as above, for `InWall`, `exprRegion` and `WallCells`. A bracketed correction after the stale "not yet in `theory/APPROVALS.jsonl`" carrier note: W-088 was entered there on 2026-11-10 (TC-033) and replaced by W-092 on 2026-11-11. One line was added to each of the `InWall`, `exprRegion` and `WallCells` docstrings. |
| `Obelisk/FixedCells.lean` | 820→837 | Header note for `FixedModelCells.inside_wall` and `ModelCells`. One line in the `FixedModelCells` docstring. |
| `Obelisk/DepartureMeasures.lean` | 306→326 | Header note. A bracketed correction after the stale "Ledger only; not yet in `theory/APPROVALS.jsonl`" note. One line in the `relDepRoom` docstring. |
| `Obelisk/InsideInfluence.lean` | 745→759 | Header note. |
| `Obelisk/ConeField.lean` | 1090→1104 | Header note. Its header lists W-088 under "Ruling". |
| `Obelisk/ContentLink.lean` | 978→991 | Header note. Its header says "Cells stay inside the cylinder (W-088; `InWall`)". |
| `Obelisk/InsideToOutside.lean` | 835→849 | Header note. Its header says "The cylinder ruling (W-088)". |
| `Obelisk/StaleFactspace.lean` | 332→335 | One line in the `basePlace` docstring: being inside the cylinder is no longer a ruling. |
| `Obelisk/Geometry.lean` (build root) | 276→282 | The `cylinder` docstring (line ~181) is extended: the cylinder is not part of the model (W-092, replacing W-088), the set stays a definition, results outside the build root that assume cells lie in it hold it as an assumption, and `RightAngleLaw.law_iff_cylinder` is pointed to. |
| `Obelisk/RightAngleLaw.lean` | 361→366 | Bracketed note after "Whether this replaces the wording of W-088 ... is not stated": asked, Will ruled W-092. His statement of the law stays a statement, and `Law` stays a predicate only. |
| `check/CylinderModelAxioms.lean` | 65→68 | Three `--` comment lines after the line calling the cylinder "Will's ruling". |

**Looked at and not changed:**
- `CandidateLawFacts.lean` was named in the brief, but it has no cylinder, wall or W-088 text.
- `Residual.lean` and `Consequences.lean` (build root) call the cylinder a G11 *candidate*, not a ruling, an invariant or the model.
- `PersuasionCoupling`, `OutsideComplexity`, `SignalNoise` and `FactSaturation` say cells are "inside the cylinder" through `CylinderModel.ModelCells`, or "Will's cylinder", but none calls it a ruling, an invariant or the model. They import or depend on the noted modules.
- The other `check/*Axioms.lean` files have no ruling wording.

### Comment-only check

`records/runs/20261110-angle-test-out/lean-notes/comment_only_check.py OLD_DIR NEW_DIR`, run against the pre-edit snapshots:

```
ConeField.lean               hunks   1  hunk-check pass  code-tokens identical  OK
ContentLink.lean             hunks   1  hunk-check pass  code-tokens identical  OK
CylinderModel.lean           hunks   2  hunk-check pass  code-tokens identical  OK
DepartureMeasures.lean       hunks   3  hunk-check pass  code-tokens identical  OK
Expressionspace.lean         hunks   5  hunk-check pass  code-tokens identical  OK
FixedCells.lean              hunks   2  hunk-check pass  code-tokens identical  OK
Geometry.lean                hunks   1  hunk-check pass  code-tokens identical  OK
InsideInfluence.lean         hunks   1  hunk-check pass  code-tokens identical  OK
InsideToOutside.lean         hunks   1  hunk-check pass  code-tokens identical  OK
RightAngleLaw.lean           hunks   1  hunk-check pass  code-tokens identical  OK
StaleFactspace.lean          hunks   1  hunk-check pass  code-tokens identical  OK
files changed: 11; hunks: 19; failing files: 0          (exit 0)
CylinderModelAxioms.lean     hunks   1  hunk-check pass  code-tokens identical  OK
files changed: 1; hunks: 1; failing files: 0            (exit 0, check/ directory)
```

### Builds (from `theory/proofs/lean`; nothing downloaded, no `lake exe cache get`)

- `lake build Obelisk`: "Build completed successfully (8952 jobs)", exit 0, in 3 min 46 s. It rebuilt everything downstream of Geometry.
- `lake build Obelisk.<M>` exited 0 with "Build completed successfully" for every edited module outside the root: Expressionspace, DepartureMeasures, RightAngleLaw, StaleFactspace, CylinderModel, InsideToOutside, ContentLink, InsideInfluence, FixedCells and ConeField.
- `lake env lean check/CylinderModelAxioms.lean`: exit 0. All 57 lines read "depends on axioms: [propext, Classical.choice, Quot.sound]". There is no `sorryAx`.

## Checks

- **`claims_register.py check --statements`**: exit 1, as at baseline. "FAIL: 64 differences (0 statement, 0 status, 0 approval, 22 gone, 0 returned, 14 added, 0 duplicate, 0 pointer_missing, 28 refused)".
  - The counts and the differences fingerprint (`332d01e1…`) are identical to the run before any edit, and so are the committed and rebuild map hashes (`1d41bddec…`, `480feb390…`).
  - Two informational lines changed. The hand-added `tc_note` count went from 49 to 52 rows. "plain" went from 8 to 9: CL-137's register `plain` now differs from its carrier cell, because of the T10 note.
  - Register sha256 after: `ddbe48c0b0eb38e3822f4aea612642f5d91b2422e71c6f82f9ca019ade3f46ce`.
- **`claims_register.py check --citations`**: exit 0. "PASS: every cited TC- record, W- approval, approval key and successor id exists". The counts were 513 TC- citations, 263 W- citations and 634 approval keys.
- **`make check`**: exit 0.
  - tests/: 101 tests OK.
  - package/tests/: 241 tests OK, 2 skipped.
  - verify_repository passed (0 errors, 1862 local links).
  - operating_state check passed.
  - The baseline run before the edits was also exit 0.
- **`node .github/scripts/check_research.mjs`**: exit 1. It passed before the edits. The errors are only "Theory section changed: 4. The reference geometry" and "Theory file changed: THEORY.md sha256 differs from tc036Refresh.theorySha256.successor". The math count is unchanged (164). The contract was not edited, and the head re-pins. New values:
  - whole file `theory/THEORY.md`: `8d5781036b2df500b029b5f171d97070bb395ec1eb60b5e1957c6f85be04c282` (before: `0608c25394d575ec1e3e805452c7a55f8cc6577702d707d176838a3135d05a09`)
  - section "4. The reference geometry": `a1e6ad02b0d363e596439369e2abd8eea78648bd6e6b301f29cc3646380bdcf7`
- **Not asked, for information:**
  - `claims_register.py check` without flags reports the register stale (exit 1). There is no baseline run for comparison.
  - `.github/scripts/check_proofs.py` reports 105 errors, all about the out-of-root modules: not imported by the root, no inventory entry, axiom reports not covered. None names a claim-map or CLAIM-MAP.md mismatch.

Status: tracker #135, TC-037 downstream: carriers noted (16 files) and Lean notes added (11 modules and 1 axiom report). Comment-only check, builds, citations and make check pass. The statements check is unchanged from baseline. check_research needs the THEORY.md re-pin. Nothing committed; not reviewed.
