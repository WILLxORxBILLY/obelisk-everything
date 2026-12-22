# RESULTS: tracker #224 part B, history out of the active pages (TC-046)

Agent-written by an alpha-trion subagent of the head session `b7231f99`, 2026-11-14. Tracker #224 (part B). Branch `worktree-agent-a3fb0c1f3c28aa460`, cut from `claude/head-b7231f99-20261113` at `5ad45be9`. `main` is merged in twice: at `e65d2d19`, then at `a3f47eb1`. Revised after starscream's review of `81d6ddc1` (`review.md`, verdict hold), following the head's decision on each finding. Nothing pushed.

## Result

RULES.md and THEORY.md now show the current model in their active sections. Everything taken out is copied, word for word, into four files under `theory/history/`.

The rule followed is the head's. A row is retired only where one of Will's rulings ends the whole of what it states. A row that a ruling ends only in part stays approved, word for word, with one dated reading sentence beside it: CL-188, THEORY §10's list; CL-137, T10. Nothing is recorded as an approval of his: `theory/APPROVALS.jsonl` equals `main`.

The register itself is not rebuilt. Today's builder cannot read the new RULES.md, and that waits on part A.

**Before and after, as a picture.** Before, RULES.md's section E and THEORY.md's section 8 drew the inside of the cone as the part the cells did not carve away through the angle test from A. The claims list called 28 rows of that drawing approved. After, the inside is what the approved text says: an interior field of notional factspace, in Will's words, with no law chosen. What it holds and how it moves are open. The only part of the pairing left is W-103's one self-duality condition, which section 8 quotes as a proved result. The shape that survives is unchanged: the cone, A, the 45° side and the grid of fixed cells.

## Counts

| | approved | retired | unapproved | rows |
|---|---|---|---|---|
| register at the base (unchanged in this commit) | 206 | 57 | 129 | 392 |
| rebuild with the scratch-patched builder (not committed) | 176 | 88 | 128 | 392 |

- 30 approved rows are declared retired; the full list is in TC-046, and the claim-map row `interior-core` is one of them.
- CL-209 (RULES E6, unapproved) is retired with its line.
- No row's statement or approval key changes.
- No row is minted, and no id leaves the register.
- Refused entries go from 19 to 6.

**Inventory** (`INVENTORY.md`, `inventory.json`): 52 approved rows read; **22 kept, 30 retired, none restated**.

- **Retired under W-091:**
  - CL-145 to CL-149
  - CL-150 to CL-155
  - CL-156 (corrected from W-090, finding S1)
  - CL-157 to CL-165
  - CL-174, CL-175, CL-177, CL-179
  - CL-180, CL-186, CL-205
  - `interior-core`
- **Retired under W-105:** CL-178.
- **Kept:**
  - CL-104 (A13; only its amendment changed)
  - CL-108
  - CL-137 (T10, finding S3)
  - CL-140
  - CL-188 (THEORY §10 list, finding M1)
  - `cylinder-candidate`, `full-cone-versus-bounded-solid`, `h1`
  - 14 lines of the approved text

## Per finding of the review

- **M1 (CL-188).** Kept.
  - The list is back in §10, word for word, where it stood.
  - Its `unapproved_editorial` binding is as at the base, and it is not in `retirements`.
  - One dated, agent-written reading sentence follows the list. It reads item 2 with W-105 and "Each application declares cell identity across records.", and item 4's drawing rule with "Its drawing rule stays open" (TC-032).
  - The replacement paragraph is removed.
  - TC-045's note on the list is in `history/THEORY-history-notes-20261114.md`.
  - Drift check, `--report --only theory/THEORY.md`, prints for it: `exempt: theory/THEORY.md:298: content-fills excused by bound_approved_rows (CL-188, W-105): Item 2 of the list Will approved item by item (W-010) names content; W-105 (there is no more 'content') ends only those words, the rest of the list stands, and the claims list binds it word for word, so it stays as it is with a reading sentence naming W-105 beside it.`
- **M2 (W-106).** Removed.
  - `git diff main -- theory/APPROVALS.jsonl` is empty.
  - TC-046's authority section now says what each thing is:
    - each retirement rests on the ruling of his named for it;
    - the job was done on his typed direction (ledger `dec-20261114-b7231f99-msg-9637`), which approves no wording.
  - TC-046 gains "What an undo restores". It lists the per-claim rulings of his that the retirements set aside, found by script:
    - W-009 on CL-156
    - W-004 on CL-180
    - W-015 on CL-205
    - W-002 on CL-186
  - For each, it says how the row is restored.
  - `tools/approval.py` now refuses to run and says why.
- **S1.** CL-156's ruling is now W-091 (with W-085 to W-087 for E3). The declaration and TC-046 are corrected.
- **S2.** `interior-core` is declared retired under W-091. Its claim-map binding is now a reason that says the same; no row is minted, so the register row is retired. What I declared: `{"id": "interior-core", "ruling": "W-091", "tc": "TC-046", "moved_to": "theory/history/RULES-section-E-archived-20261114.md", "reason": ...}`. Its Lean status "proved" in `claim-map.json` is untouched.
- **S3.** T10 is restored in section D.
  - Its statement cell is word for word.
  - Its plain-words cell begins "History:" and says the cylinder clauses are history (W-092) and the cone's volume stands.
  - It is out of `retirements`.
  - `cylinder-candidate`'s binding is as at the base.
- **S4.** TC-046 no longer attributes the licence to W-105. "No wording put to him" is cited as the head session's reading, recorded in ledger row `dec-20261114-b7231f99-msg-8360`.
- **S5.** RULES.md's reading sentence quotes W-101 beside "fixed".
- **S6.** The reading sentence is labelled as dated and agent-written. It says:
  - the type and function names are the Lean's from October, and an expression as a unit is history (W-018, W-093);
  - the Lean's `Placement` maps an expression to a content and a place, with no cell (LEAN.md, the reading note at its top, gap (1));
  - the approved text's cell is the unit, one fixed spot (W-093, W-018, W-090), with W-101's caution;
  - expression is what sits at a cell (W-093).

  The words "the point of the cell at which e sits" are gone.
- **S8.** `full-cone-versus-bounded-solid`: the note is corrected; its statement and approval are unchanged. The new note says:
  - the row is approved by W-001;
  - its first sentence is W-103 item 5 (c = 1);
  - its truncation sentences have no counterpart in the approved text.

  The old note is kept, quoted, inside the new one.
- **N1.** CL-177's reason now says that the approved text still carries "The meaning of the 45° angles remains open.", and that W-103 item 5 restores the one self-duality condition.
- **N2.** CL-209 has its own section in TC-046.
  - It is an unapproved row.
  - What disposed of the pending question is W-091, quoting TC-036's note at the E6 heading.
  - Nothing is taken off his list.
  - Whether a tracker issue for it stands is for the head.
- **N5.** §8 now says what the approved text says the inside is. It then says, in TC-044's words, that what it holds and how it moves are open.
- **S7, N3, N4:** listed below for other jobs. None of them was changed.

## Drift check (tracker #229, the head's command, `--only` the two files)

| | RULES.md | THEORY.md |
|---|---|---|
| base `5ad45be9` | 49 | 44 |
| this branch | 0 | 0 (CL-188 item 2 exempt, as quoted above) |

No hit is claimed as a false alarm. During the revision, one hit appeared on RULES.md line 5, `Expression` in the new reading sentence. The sentence now also says that an expression as a unit is history (W-018, W-093); this is true, and it is the ending the convention asks to state. Evidence: `evidence/drift-before.txt` and `evidence/drift-after.txt` (with `--report`).

## What waits on part A

1. **The builder stops on the missing heading.** `rules_claims` calls `span("E. The interior")` (and E1 to E6) and exits with "RULES.md heading not found: E. The interior". So `make pins`, `claims_register.py build` and `check` exit 1 here.
2. **Rulings on retired rows.** `apply_rulings` refuses W-002, W-004 and W-009, which rule on CL-186, CL-180 and CL-156. Part A should handle these explicitly (review N3), not by a silent skip. W-010 is no longer refused, because CL-188 stays.
3. **Reading `retirements`.** Part A writes each declared row's ruling, tc, moved_to and reason; `interior-core` is declared retired.

With only points 1 and 2 patched in a scratch copy, never committed (`tools/scratch_build.py`):
- `build` exits 0 with the counts above;
- `check` passes;
- `check --citations` passes;
- `check --statements` shows only the 6 known refused CURRENT-POSITION lines, with 0 statement, status or approval differences.

Evidence: `evidence/scratch-build-summary.txt`, `evidence/build-*.txt`, `evidence/patched-check*.txt`, `evidence/register-compare-patched.txt`.

## Checks (exit codes)

Run after this revision:
- `python3 .github/scripts/check_state_law.py`: 0.
- `python3 .github/scripts/check_docs.py`: 0 (1,263 documents).
- `tools/cleanup.py`, re-run from the base: no diff against the tree.
- Drift check: 0 and 0.

Run at `81d6ddc1` and not rerun here, as the head's list asked only for the checks above:
- `make pins`: 2 (point 1).
- `claims_register.py check`: 1 (point 1).
- `check_proofs.py`: 0.
- `make check`: 2. The unit suites pass. `verify` has 34 errors, and the same 34 appear with this change reverted (`tools/verify_base.py`).
- `check_all.py`: 1. The register lanes fail on point 1. In register-tests, 102 tests error on point 1, and `test_plant_n3_a_reworded_rules_line_under_its_old_approval_fails` loses its fixture, the T31 text "H1 stays a hypothesis (T17)." (`evidence/check-all.txt`, `evidence/register-*.log`).

## Assumptions and what this does not establish

- Every sentence written into the two pages is one of: a line of `CURRENT-POSITION.md`, a quoted ruling, a statement in TC-044's words that something is open, or a dated reading sentence labelled agent-written.
- The judgement of which rows a ruling ends in whole is the owner's, reviewed by starscream and decided by the head.
- The history files keep their passages in text blocks, so links and formulas there are not live.
- This does not show that any retired row is false. They are retired as pictures the named rulings ended, and their Lean theorems stand as mathematics.

## For other jobs (not changed here)

- **Drift-check hits outside these two files:**
  - `README.md:49` ("section E, the adopted interior")
  - `theory/formalization/GAPS.md:417` ("RULES.md §E")
- **Formal pages (S7):**
  - `theory/formalization/TRACE.md:82-97`: W1 to W17 mapped to D11–D16 and T18–T32 as "Lean ✓"; also the pending "§2 sentence replacement", whose row is CL-209.
  - `theory/formalization/LEAN.md:155` (T10, with the cylinder and the room) and `:322` (T27–T32).
  - `theory/formalization/ONTOLOGY.json:1269`, `:1590` (T27–T32, "RULES §E3").
  - `theory/formalization/SYNTAX.md:65` (T-Iota, "ι is never a reading"; CL-174 is retired).
- **Software labels (S7):**
  - `package/src/obelisk/polar.py:7` and `:52`
  - `package/src/obelisk/drawing.py:4,12`
  - `package/src/obelisk/geometry.py:105,122`
  - `package/src/obelisk/worlds/sorting.py:16` (the eight declarations; CL-188 stays, so it still points at a live list)
  - `.github/scripts/claims_register.py:10` (docstring "section E interior")
- **Lean and proofs:**
  - `theory/proofs/CLAIM-MAP.md`
  - `Interior.lean`'s header
  - `theory/proofs/claim-map.json` (`interior-core`, `exterior-links`)
- **Part A:**
  - points 1 to 3 above;
  - N3 (an explicit field for rulings set aside, instead of a silent skip);
  - the register-tests fixture.
- **N4:** `cylinder-candidate` still files the Lean cylinder declarations as a proof of an approved row, and `h1`'s summary speaks of the hull and shadow equivalences. TC-046 says so; neither states an ended picture as current.

## How to check

1. `git diff main -- theory/CURRENT-POSITION.md theory/APPROVALS.jsonl theory/proofs` is empty.
2. Run `python3 records/runs/20261114-claims-cleanup/tools/cleanup.py`. It rebuilds both pages and the four history files from `5ad45be9`, asserting that each passage occurs exactly once. The diff against the tree should be empty.
3. `tools/bindings.py` rewrites the bindings and checks that each declared row's complete statement is in its `moved_to` file. `tools/record.py` writes TC-046, its index row and the inventory.
4. Run the drift check as the head gave it.
5. After part A: run `make pins`, then `claims_register.py check`, and compare against the counts above.

## Top 40 lines of RULES.md after

Copied from `theory/formalization/RULES.md`; only the link targets are rewritten so that they resolve from this folder.

```text
# Obelisk — rules (draft 1; encoding APPROVED by Will in five items, 2026-10-11, not ratified: see REVIEW.md)

Axioms, definitions, the State Law as a type rule, and the theorems Lean is to prove. Each item cites its source. **R** means the content is fixed by a ruling: S1–S43, the approved text, or Will's answers (GAPS.md, 2026-10-11). **ADDED** means no ruling supplies it. Will approved the encoding in five items (S52, 2026-10-11): "I approved the formal encoding (RULES.md) in five items: A, space and windows; the State Law as a calculation; the geometry; states and the gap; what is left out and the encoding choices." Approved, not ratified ([STATUS.md](../../../theory/formalization/STATUS.md)).

*Reading, 2026-11-14 (TC-046; agent-written):* the type and function names in the rows below (`Expression`, `place`, `config`, `expresses`) are the Lean's names from October (an expression as a unit is history, W-018, W-093), and the Lean does not link `Expression` to a cell (its `Placement` maps an expression to a content and to a place; see [LEAN.md](../../../theory/formalization/LEAN.md), the reading note at its top, gap (1)); the approved text ([CURRENT-POSITION.md](../../../theory/formalization/../CURRENT-POSITION.md)) says that the cell is the unit of space, one fixed spot, the same point at every moment at which it is present (W-093, W-018, W-090), with Will's caution: "i want to err on the side of caution calling cells "fixed". in the physics sense yes we are doing coordinate transformation which i want to make clear." (W-101); that expression is what sits at a cell (W-093); that there is no content (W-105) and no cylinder (W-092); and that the angle test from A is not part of the theory (W-091). The dated notes that stood here, the rows taken out of sections A, B and D, and section E are history: [RULES-notes-20261114.md](../../../theory/formalization/../history/RULES-notes-20261114.md) and [RULES-section-E-archived-20261114.md](../../../theory/formalization/../history/RULES-section-E-archived-20261114.md).

**In plain words:**
- **Axioms** are what the theory assumes.
- **Definitions** name things built from other things, and add no assumptions.
- **The State Law** is a definition: it computes a verdict for each window. It is not a claim about the world (brief; S42).
- **Target theorems** are what must then follow by logic alone.

Inference rules are those of Lean 4's logic, with classical reasoning. Nothing is added to them. Under TC-016 and S54, `config` is a projection of the non-exhaustive full predictive state, not its identity. The geometric `stateSpace`, residual and gap remain configuration-based. Reference/target patterns, retained response and observations have distinct roles; no prototype dynamics or trace-sensitive geometry is selected. Existing formal equations and the State Law are unchanged.

## A. Axioms

| ID | Axiom | Plain | Source | Basis |
|---|---|---|---|---|
| A1 | `space a = space b → a = b` | Different A, different space. | S10, S11, S23 | R |
| A2 | `axiomOf (space a) = a` | Each space has the A that defines it. | S41 | R |
| A3 | `start W ∈ invSpan (inv W) ∧ stop W ∈ invSpan (inv W)`, and the span is an interval | A window lies inside one invocation. | S42; G06 | R |
| A4 | `∀ W, CutOK W` | Windows are cut at every change of L1. | S42 | R |
| A5 | `cone ⊆ stateSpace σ` | The state space surrounds the cone. | G08 (Will: "difference in volume between the state space and the axiomatic domain space") | R |
| A6 | `e ∈ config σ → place e ∈ stateSpace σ` | The state space contains every expression of the state. Containment of every cell is not settled: asked "must the envelope contain every cell?", Will: "Idk yet" (W-029). Lean's `StateSpace` never encoded it (`drawn` does). | G08; D2 open | R (not settled) |
| A7 | `stateSpace σ ⊆ {p : 0 ≤ height p ≤ 1}` | Nothing lies below the material end or above A. | S40; G08 | R |
| A8 | `vol (stateSpace σ) < ∞` | The gap is finite. | G08 | R (asked as part of Q14) |
| A9 | `e ∈ config (stateAt S s) → exprMoment e = s` | The configuration projection holds the expressions present at its moment, each at its position; each sits at a cell, the same point at every moment (W-090, W-093). | G07, G21; TC-020 | R |
| A11 | `n 0 = 0 ∧ StrictMono n ∧ ∀ x, −1 ≤ n x ≤ 1`, for every admissible `n` | What any normalization must do. | S20; G11 | R |
| A12 | `compat` strictly decreases in departure, and `departure e = 0 → compat e = 1` | Closer to the surface means more compatible. Stands for cells (Q20c P4; TC-020). | G24 (Q20c) | R |
| A13 | `place e` is on or beyond the reference surface and is not the apex (by type); **for cells (TC-020, W-018, W-020): and `height (place e) < 1`** | Cells lie on or outside the cone (S13; G07; W-018), and expression sits at cells (W-093); the apex is reserved for A; a point level with A is not an occupant of A's space ("sliding straight out would constitute another A altogether", clarified "I thought you meant level with A"). This is an exclusion from the occupant domain, never a relation from an occupant to an Axiom (I02). `Cells.height_lt_one` encodes it; `Place.Outside` (the old encoding) still admits height 1 off the axis. | S13; S39; G07; review item 3 (Will 2026-10-11); TC-020 R1, R5 | R |

**Deliberately not axioms:**
- the input pole's relation to height (S40);
- whether the gap reaches zero (G25);
- H1, stigmergy and internal motion (each is used only as a stated hypothesis);
- any normalization formula, compatibility formula or drawing rule for the state space (§12);
- any driving law (S27);
- any law linking L2 with L3, departure or work (§4, S29, S30).

Nor, in the approved text, is any of these an axiom: the drawing rule of the state space ("Its drawing rule stays open"); a cylinder ("No cylinder. No need for it", W-092); a law of either field or of the boundary ("No law of either field or of the boundary is chosen.", W-105); a formula for activation (L2 stays given from outside: "Keep it given from outside", W-055).
```
