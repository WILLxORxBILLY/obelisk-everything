# Results: where "expression" still stands — THEORY line 49, 24 register rows, one Lean comment (tracker #47)

tracker #47. Owner alpha-trion. Reviewer: to be named by the head (not the owner). Change record: `theory/changes/TC-023-expression-outside-quotation-and-register-notes.md`. Brief: `brief.md` in this folder (verbatim). Base: `ab18490`. While this ran, other sessions committed `d887d3d`, `bd05085`, `2fedc47` (#36, #43) to the branch; `git diff ab18490 2fedc47 -- theory .github` is empty, so the base for every file here is unchanged. **Committed by the head at `298ef8a`** (review `08d6c81`). The review errata below are applied in the worktree after `298ef8a` and are not committed. Will decided nothing new in this pass; every note applies rulings already on record (TC-020).
*Status correction (2026-10-29, tracker #104):* the reviewer is starscream (review.md, committed at 08d6c81: pass with changes, 5 findings); the errata are committed at 9dc19f7 and the recheck passed at 9fe56e4 (all on main).

## Errata applied (review: `review.md`, starscream, pass with changes, 5 findings)

Applied in the worktree after `298ef8a`; not committed. THEORY.md and the Lean file are unchanged by the errata.
*Status correction (2026-10-29, tracker #104):* committed at 9dc19f7 (on main); recheck pass at 9fe56e4.

| finding | what was done | where |
|---|---|---|
| F1 (required) | CL-077's note no longer calls the scope sentence history. It says "gene expression" and "verbal expression" are the everyday sense and are not read as cells, that the quoted term is the unit term, and that its scope point carries over to cells, as `21b654b`'s rewrite of THEORY's matching sentence ("Expression is not restricted to language" → "The cell is not restricted to language", §3 line 51) shows. `effect` and `text` changed. | CLAIMS.jsonl line 77; TC-023 table and "After" paragraph; this file |
| F2 | CL-024 and CL-197 `effect`: "not a single cell; what replaces it is left open". The note texts are unchanged. | CLAIMS.jsonl lines 24, 197; TC-023 table and "Aggregate expression" paragraph |
| F3 | Line 146's unquoted "rested on content and expression as units" is added to the occurrence list and the section map (§5 = 146, 164) here and in TC-023. This file names the commit `298ef8a`. The THEORY qualification was already true (it names §5). | this file, item 1; TC-023 item 1 |
| F4 | CL-007 `effect`: "'expressions' reads 'cells'; W-020 adds, beside it, that a cell is never level with A (height below 1)". It no longer says "narrowed". | CLAIMS.jsonl line 7; TC-023 table |
| F5 | Not applied: the contract refresh is ratchet's. TC-023's verification boundary now lists what the refresh needs (§3 digest, math count 163 → 164, 110 pinned documents) and notes the cost of a register rebuild. | TC-023 |

**Row comparison, redone** (`claims-row-comparison.txt`, against `298ef8a~1`): 24 rows changed. In each, only `tc_applied` was added, the base line is a byte prefix of the new one, removing the field gives the base row exactly, and statement and status are unchanged (24 of 24). Against `298ef8a`, only lines 7, 24, 77 and 197 differ: `effect` in all four, plus `text` in 77. Line count 285.

**Checks after errata.** `python3 -I .github/scripts/claims_register.py check`: the single error "theory/CLAIMS.jsonl is stale", exit 1 (`register-check-after-errata.txt`). `build` not run. `python3 .github/scripts/check_proofs.py`: PASS, exit 0 (`check-proofs-after-errata.txt`).

**Final sha256 after errata.**

- `theory/CLAIMS.jsonl`: `a43a353b8094ddf0241a8ca8bd4337151263e1ca2bbc1f4ef7291756e843aa05`
- `theory/changes/TC-023-expression-outside-quotation-and-register-notes.md`: `f6ec6ac23be34766e0ac0a31a05e3ea67fc20b906285f7d7037eb5cd97fc166b`
- `theory/THEORY.md`: unchanged at `9f8f964ff57026aaf0999012d0b47dd2dcffc3db0dbab38a25a98159b7aa652e`

## Result in plain words

Nothing about the geometry changes: no shape, no region, no volume, no Lean statement. What changes is that the text now says truly where the old word "expression" is still standing and how to read it.

- **THEORY.md**, §3: the sentence "The word "expression" is kept in this document only where a historical ruling is quoted" was false. It stays, and a dated qualification on the same line now lists every other place the noun stands and how each is read.
- **The register**: each of the 24 approved rows that still said "expression" with no note now carries one note. In 20 the word is the old unit and the note says which phrase reads "cell(s)", naming the cell-form Lean where it exists. In CL-039 and CL-197 the word is not the unit and is not read as a cell. CL-024 and CL-077 use both senses and their notes say which is which; in CL-077 the scope point carries over to cells (errata F1).
- **Lean**: one docstring in `NeverRaisesInstances.lean` no longer says "above the floor" for a range that includes the floor.

## Item 1: THEORY.md line 49

**Edit.** Appended to line 49 (the 2026-10-22 text is kept, and the line count stays 413, so no line below moves):

> *Qualification, 2026-10-27 (TC-023):* that last sentence is not accurate as written. The noun "expression" also stands outside quotation marks in three kinds of place. First, sentences Will approved, kept word for word as history: the construction paragraph in §8 ("does not compute $A$ from the expressions", W-002), where it reads "cells", and items 2 and 4 of the list in §10 (W-010), which the note beneath that list addresses. Second, one sentence in §2 in this document's own wording, which predates the cell rulings and is left as written: "The model does not infer or select the axiom from the observed expressions", where it reads "the observed cells". Third, places that name the retired unit, or the containment condition named after it, in order to record the ruling: §1, this section, §5 and the note beneath the §10 list. Outside these places and quotations it does not occur.

**Where this departs from the brief, and why.**

1. **Line 28 is not Will-approved text, so it is not called that.** The brief suggested naming lines 28 and 284 "as kept Will-approved text". Line 284 is (CL-186, W-002). Line 28 is THEORY's paraphrase: it appears only as a `locations` entry of CL-001 and CL-002 (S41), whose statements, and their carrier CURRENT-POSITION.md lines 13 and 15, do not contain "from the observed expressions". TC-022's review F4 found the same. The qualification therefore says "this document's own wording ... left as written".
2. **28 and 284 are not the only places.** A scan of THEORY.md (`grep -n -i express`) finds the noun unquoted at lines 20, 28, 49, 59, 146, 164, 284, 359, 361 and 367. 359 and 361 are W-010's approved list, already addressed by the dated note at 367. 20, 49, 59, 146 ("rested on content and expression as units"), 164 and 367 name the retired unit to record the ruling. Naming only 28 and 284 would have left line 49 false. The other occurrences (108, 294, the quoted gloss in 146, and the quotations inside 49) are inside quotation marks. (Line 146's unquoted use corrected by errata F3.)
3. **Places are named by section, not line number**, because the document's own line numbers mean nothing on the rendered page. TC-023 gives the map: §1 = 20; §2 = 28; §3 = 49, 59; §5 = 146, 164; §8 = 284; §10 = 359, 361, 367.

**A reading added to theory text, flagged.** "where it reads "the observed cells"" (for line 28) is my reading under W-018, as a warranted consequence of TC-020's R3 binding reading; it is not a Will decision. CL-186's note already records the line-284 reading ("cells").

## Item 2: the 24 register rows

All 24 rows TC-022 listed were read with their carrier lines. Each got one `tc_applied` field (TC-022's shape: `tc`, `date`, `tracker`, `authority {tc, approvals}`, `effect`, `text`), appended before the line's closing brace. The per-row table (sense, reading, approvals, Lean named) is in TC-023; the full texts are in the rows. `claims-row-comparison.txt` shows, for each of the 24 changed lines, that the only new key is `tc_applied`, the old line is a byte prefix of the new one, and removing the field returns the old row exactly (24 of 24 true). No other line changed. After this pass, no approved row whose statement contains "express" lacks a TC note (scan in this run; the remaining such rows are retired, unapproved, or carry TC-020/TC-022 notes).

**Choices a reviewer should check.**

- **Authority lists go beyond the brief's W-018 (+ W-017/W-025/W-028 for drawings)**, by rule: a note cites a further approval only where TC-020 already ties it to the row's subject (its consequence table, or its dated note on the row's carrier or a neighbouring line). CL-007, CL-140, CL-205, CL-207 cite W-020 (height below 1). CL-016 cites W-024; CL-156 cites W-024 and W-026. CL-159, CL-160, CL-165 cite W-017 and W-025 for TC-020's R2/D3 row, which lists T18-T21 and T26 as standing. The state-space rows CL-195 and CL-198 cite W-029 (containment reopened), plus W-021 and W-028 for the drawing field, and not W-017/W-025, which bear on height across moments rather than a drawing at one moment.
- **CL-195 and CL-198** read "the configuration's expressions" as "the configuration's cells", and say explicitly that this does not settle whether the state space must surround every cell (Will: "Idk yet", W-029).
- **CL-077 (revised by errata F1).** "Gene expression" and "verbal expression" are the everyday sense and are not read as cells. The quoted “expression” is the unit term, and the scope point made through it carries over to cells: `21b654b` rewrote THEORY's matching sentence as "The cell is not restricted to language" (§3 line 51). The first version of the note called the sentence history about a retired word, which changed the row's force; that is withdrawn.
- **CL-024** has both senses: the second sentence ("The observed aggregate expression is distinct from that reference") is not the unit; the last ("fixed by the expressions") is, and reads "the cells". The brief's "first sentence" refers to the first of its two sentences that contain the word.
- **CL-165 (T26)**: no cell-form theorem states T26; the note says so and names the cell forms of its recorded basis (T20 as `Cells.irv_eq_zero_iff`; T22's place taken by `exprInterior_tiltDom`).
- **CL-193**: the carrier (CURRENT-POSITION line 31) already reads "the cells present at the moment ...; "expressions" before TC-020", while the statement keeps S54's words. The note records the reading; it leaves the agent sentences alone (D4 open).

## Unresolved (listed, not decided)

1. **What "the aggregate expression" now reads** (CL-024 sentence 2, CL-197). It is not the unit, so no reading as "cell" applies, and both notes say so. But the formalization uses it for the expression points of a state taken together, the collection whose enclosing region is the state space (SIGNATURE Σ-F10; GAPS G08; ONTOLOGY line 11). Whether it now reads "the cells of a state taken together" is not decided. The same phrase stands, unannotated by this pass, in SIGNATURE Σ-F10, ONTOLOGY line 11 and GAPS (files outside my brief).
2. **THEORY line 11**, "the system's expressed state" (§1). It uses the verb, outside line 49's scope ("the word "expression""), so the qualification says "the noun". Whether it needs its own note is open. Line 59's "expressed" is inside Will's W-008 definition, already marked by its referent note.
3. **The "observed cells" reading of line 28** (above) is a research consequence placed in theory text; the reviewer may prefer the qualification to name line 28 without a reading.

No row was withheld as unsure: the doubt in 1 is about the successor of a non-unit phrase, which the notes leave open explicitly.

## Item 3: the Lean comment

`theory/proofs/lean/Obelisk/NeverRaisesInstances.lean` line 1051, docstring of `sweepForm_deriv`:

- before: ``above the floor (`0 < t ≤ 1`) outside the cone (`t < r`). -/``
- after: ``below A's level, floor included (`0 < t ≤ 1`, floor `t = 1`; #47), outside the cone (`t < r`). -/``

Comment only; the theorem's statement, hypotheses and proof are byte-identical (`lean-comment-diff.txt` shows one changed line); line count unchanged at 1075.

**Build record.**

| item | value |
|---|---|
| toolchain | Lean 4.34.0 (commit 293d5d0c0c3f), Lake 5.0.0-src+293d5d0; `lean-toolchain` = leanprover/lean4:v4.34.0 |
| commit | `298ef8a` (work), `9dc19f7` (errata), `9fe56e4` (recheck) |
| command | `export PATH="$HOME/.elan/bin:$PATH"; cd theory/proofs/lean; lake env lean Obelisk/NeverRaisesInstances.lean` |
| result | exit 0; no output (no errors, no warnings); 54.8 s wall |
| jobs | single-file elaboration; no lake job count (`lake build` not run, as the brief specified this command) |
| axiom report | `lake env lean check/NeverRaisesInstancesAxioms.lean`: exit 0; 114 declarations, every one `[propext, Classical.choice, Quot.sound]`, including `Obelisk.Interior.sweepForm_deriv`. This reads the module's existing built `.olean` (built before the comment edit, since `lake env lean` writes none); the declarations are unchanged, so the report applies |
| sorry / admit / axiom | none in the file (`grep`) |
| logs | `lean-module-check.txt` sha256 `5300b41c5a2069c3c7524da1943920d71a905e6bed6f2b209a365e5dc9fb90c4`; `axioms-NeverRaisesInstances.txt` sha256 `c46612326361eb0442bab9f794048a3e52beb6d64c4521850a690a8e66bfda99` |

## Checks

| check | before | after |
|---|---|---|
| `python3 -I .github/scripts/claims_register.py check` | "theory/CLAIMS.jsonl is stale", exit 1 | same single error, exit 1 (outputs byte-identical) |
| `python3 .github/scripts/check_proofs.py` | PASS, exit 0 | PASS, exit 0 |

`claims_register.py build` was **not** run. While "stale" stands, the check cannot see statement edits; the evidence that no statement changed is `claims-row-comparison.txt`. The check did accept TC-023's header and its README index row.

## For the contract refresh (ratchet, after this)

- `theory/THEORY.md`: sha256 before `8450c6ba5907aa5c80d3ab17f5305ccc7b81dffb294ea674da3c98976d909f9b`, after `9f8f964ff57026aaf0999012d0b47dd2dcffc3db0dbab38a25a98159b7aa652e`. **Changed line: 49 only.** Line count 413 before and after; no other line moved.
- `theory/CLAIMS.jsonl`: before `29a2b6d2918fa8fb8cd0b9cd65544b6b41c7f4ade2b624a55b5de4cfd3d0220e`, after `50e0198e1841bd848b98266eefe84d64189c311700d35a08f6b28f73754cea1a`. Changed lines 7, 16, 21, 24, 31, 39, 77, 79, 140, 146, 147, 149, 155, 156, 159, 160, 165, 193, 195, 197, 198, 199, 205, 207; 285 lines before and after.
- `theory/changes/README.md`: before `121071247b0a69d68b5d7cf8ecb8ba1c8065713b2bd8ec098fb458b62b3ba622`, after `a6692fce97c11154fbfbb6e7d9eb7a55d585a40ca9d7705b98c6f9bc524e524d` (one index row appended).
- `theory/changes/TC-023-expression-outside-quotation-and-register-notes.md`: new; sha256 `7ed72b99a900c90c4ad9bf84ba1a2284e1103c908c35f7bb582df48894d9bc3c` (also in `sha256-after.txt`).
- `NeverRaisesInstances.lean`: before `667487189d8e9267044a84281876daa815a6d43495a2113157d369acfc8492e1`, after `aea49019545d33a9be3650f72cd4a978b56e16d17807fa2a362bcb17184b02b3`.

## What this does not establish

- No Will decision. Every reading is TC-020's R3 (W-018) applied, labelled as annotation; nothing is adopted, revised or retired.
- Not whether "the aggregate expression" survives, or what it reads (unresolved 1).
- Not a sweep of carriers outside THEORY.md and CLAIMS.jsonl (SIGNATURE, ONTOLOGY, GAPS, CURRENT-POSITION and RULES prose were read where a row pointed to them and not edited).
- The Lean step verifies that the module still elaborates after a comment edit; it proves nothing new.

## How to check

```bash
cd <worktree>
python3 -I .github/scripts/claims_register.py check     # expect only "CLAIMS.jsonl is stale"
python3 .github/scripts/check_proofs.py                  # expect PASS
git diff -- theory/THEORY.md                             # one line, 49
git diff -- theory/proofs/lean/Obelisk/NeverRaisesInstances.lean   # one docstring line, 1051
git diff -U0 -- theory/CLAIMS.jsonl | grep -c '^+{'      # 24
grep -n -i express theory/THEORY.md                      # compare with the qualification's list
export PATH="$HOME/.elan/bin:$PATH"; cd theory/proofs/lean; lake env lean Obelisk/NeverRaisesInstances.lean; echo $?
```

## Files written (committed at `298ef8a`; errata at `9dc19f7`)

`theory/THEORY.md` (line 49), `theory/CLAIMS.jsonl` (24 rows), `theory/changes/TC-023-expression-outside-quotation-and-register-notes.md` (new), `theory/changes/README.md` (one row), `theory/proofs/lean/Obelisk/NeverRaisesInstances.lean` (one docstring line); in this folder: `brief.md`, `RESULTS.md`, `sha256-before.txt`, `sha256-after.txt`, `register-check-before.txt`, `register-check-after.txt`, `check-proofs-before.txt`, `check-proofs-after.txt`, `claims-row-comparison.txt`, `theory-diff.txt`, `lean-comment-diff.txt`, `lean-module-check.txt`, `axioms-NeverRaisesInstances.txt`.
