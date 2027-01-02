# Axiom-report coverage in check_proofs (tracker #70)

Owner: ratchet. Base: HEAD `19042381589111c0f7afbb400e41c876cb6b8ac3` on
`claude/obelisk-head-handover-a8d468`. The change was committed by the head at `d108184`. Starscream's
review was committed at `3aecd5e` (`review.md`: pass with changes, 3 low). The review fixes F1-F3 are
committed at `874ab12`; see "Review fixes" below. Source: N1
in `records/runs/20261027-lean-wedges/review.md`. Without this change, `check_proofs.py` passed when
a `#print axioms` line was deleted from a `theory/proofs/lean/check/*Axioms.lean` report.

## What changed

Files: `.github/scripts/check_proofs.py` and `.github/scripts/test_check_proofs.py` only. No Lean,
claim map or report file was touched. The diff is in `outputs/04-diff.patch`.

All the existing checks are unchanged. `check_project` now also calls the new function
`axiom_report_errors(lean_root, claim_map)` before it returns.

- **Which modules are covered.** A module `Obelisk/X.lean` has a check file when
  `check/XAxioms.lean` exists. At HEAD that is 18 modules, Interior included: its report
  `check/InteriorAxioms.lean` is a preserved upstream file. After review F1 the 18 are a fixed
  list, `AXIOM_REPORT_MODULES`; see "Review fixes".
- **Coverage rule.** Every declaration the claim map lists for such a module needs a matching
  `#print axioms` line in that module's check file. Missing line:
  `Axiom report check/<X>Axioms.lean omits #print axioms for Obelisk/<X>.lean:<name> (<qualified name>)`.
- **Stray-line rule, and which version I chose.** Every `#print axioms` line must name a declaration
  of **the module itself**, not just one on the claim-map list. Stray line:
  `Axiom report ... prints a name not declared in Obelisk/<X>.lean: <name>`. Reasons:
  1. The rule "only names on the list" fails at HEAD and conflicts with the reports' own
     convention. Most newer reports print every declaration in their module, which is more than
     the claim map lists. CellRules prints 155 and the map lists 69; Cells 92 and 29;
     NeverRaisesInstances 114 and 45; WeekFacts 62 and 45; DiminishingReturns 31 and 12.
  2. The module rule still catches a misspelled name, a deleted declaration, or a line copied from
     another module's report. The test `test_print_line_from_another_module_fails` covers the
     copied line.
- **Exact name matching.** A new helper, `qualified_declarations`, follows unindented
  `namespace` / `section` / `end` lines and `_root_.` prefixes. It uses the same declaration
  pattern as the inventory check. The report's `open` lines are honoured. Names are matched
  exactly, so they cannot be confused by suffix. At HEAD, for all 18 modules, the qualified count
  equals the existing `declaration_index` count (no collisions). Of the 739 printed lines, 738
  resolve to a declaration of their own module; the remaining one is the pinned exception below.
- **Gaps at HEAD, pinned as a fixed exception list.** With no exemptions, the strict rule fails at
  HEAD with 21 errors. I did not touch any Lean or report file (outside my brief), so I pinned
  these 21 in `check_proofs.py`:
  - `AXIOM_REPORT_UNPRINTED` lists 20 claim-listed names that have no print line:
    - Aperture: `apertureA`.
    - CircleSegment: `segA`, `baseCap`, `volume_baseCap`.
    - Lipschitz: `relDepPlace`, `F`, `L`.
    - RelDeparture: `segA_eq_aOf`.
    - Interior: `pair`, `fromA`, `Opp`, `exprInterior`, `irv`, `iota`, `roundCone`, `trunc`,
      `dual_roundCone_one`, `selfDual_iff`, `dual_trunc`, `dual`.

    Most of these are `def`s.
  - `AXIOM_REPORT_FOREIGN` holds one line: `check/ConsequencesAxioms.lean` prints
    `Obelisk.volume_room`, which is declared in Geometry, not in Consequences.

  A pinned entry that is no longer needed is an error (`Stale axiom-report gap ...` /
  `Stale foreign axiom-report line ...`). Adding the missing print line therefore forces the
  entry out of the list. The script alone does not stop a new entry being added in the same edit
  that deletes a print line (review F2). A test now fixes the list at 21 entries, all from the
  `1904238` baseline; see "Review fixes".
  - The Interior gaps cannot be closed in the report itself, because `check/InteriorAxioms.lean`
    is pinned by hash in `SOURCE-MANIFEST.json`.
  - The other 9 gaps are in added report files. The theory owner can close them by adding
    print lines and removing the entries.

  Whether to close them is the lead's call. I made no change to proof content.

## Commands and outputs (2026-10-27, Python 3.9.6, macOS)

| What | Command | Result | Log |
|---|---|---|---|
| Hashes, status | `shasum -a 256 ...`, `git status --short theory/ <two files>` | HEAD `1904238`; `theory/` clean; only the two scripts modified | `outputs/00-hashes.txt`, `outputs/00-status.txt` |
| Script test suite | `python3 -I -B -c "<check_all TEST_SUITE loader>" .github/scripts test_check_proofs.py` | **Ran 27 tests, OK** (19 existing + 8 new) | `outputs/01-test_check_proofs.txt` |
| check_proofs at HEAD + change | `python3 -I .github/scripts/check_proofs.py` | **PASS**, exit 0 | `outputs/02-check_proofs-head.txt` |
| Before/after on scratch copies | old (HEAD) and new script on copies of `theory/proofs` with `Obelisk.Interior.tanHalf` deleted from, or `Obelisk.Interior.no_such_wedge` added to, `WedgesAxioms.lean` | old: PASS / PASS (the gap). New: FAIL naming `tanHalf` / FAIL naming `no_such_wedge` | `outputs/03-scratch-before-after.txt` |

Hashes:
- `check_proofs.py`: HEAD `28c41194…1ce3e` → `71acdd30…4d54a`.
- `test_check_proofs.py`: HEAD `757a6eb1…62f8d` → `6ac0845e…24f0`.

The full values are in `outputs/00-hashes.txt`.

New tests (`AxiomReportCoverageTests`):
- HEAD passes.
- The namespace-qualification unit test.
- For each of Heredity, CellAdmissibility, Wedges, NeverRaisesInstances and WeekFacts, deleting
  the print line of the first claim-listed declaration fails, with exactly one error naming that
  declaration.
- A commented-out line fails.
- A stray name fails, with exactly that error.
- A line copied from another module (CircleSegment's `interior_share_single` added to Heredity's
  report) fails.
- A closed gap (adding `apertureA`) must leave the pinned list.
- A removed foreign line (`volume_room`) must leave the pinned list.

## Review fixes (starscream `review.md` at `3aecd5e`; committed at `874ab12` (recheck pass))

`theory/proofs`, `theory/PROOFS.md` and both scripts were identical between `d108184` and
`b94bb29` before these edits (`git diff --stat` empty). The diff against `d108184` is in
`outputs/14-review-fixes.patch`.

- **F1: covered modules are a fixed list that can only grow.** The new
  `AXIOM_REPORT_MODULES` in `check_proofs.py` lists the 18 modules that had a report at `1904238`.
  - A covered module whose report disappears fails:
    `Axiom report missing for covered module Obelisk/<X>.lean: check/<X>Axioms.lean`.
  - A covered module whose source file disappears fails.
  - A module with a report that is not on the list fails until it is added by editing the list:
    `Axiom report check/<X>Axioms.lean is not covered: add Obelisk/<X>.lean to AXIOM_REPORT_MODULES ...`.
  - `test_covered_modules_can_only_grow` requires the list to contain the 18 baseline modules.
  - The reviewer's case is now a test, `test_covered_module_losing_its_report_fails`: a scratch
    copy has `check/WedgesAxioms.lean` deleted and its `lean_files` and `added_files` entries
    removed from `claim-map.json`. It gives exactly one error, naming Wedges.
  - `test_report_of_an_unlisted_module_fails` drops Wedges from the list and expects the "not
    covered" error at HEAD.
- **F2: the exception list is fixed at 21 entries.**
  - `test_exceptions_are_fixed_at_the_baseline_21` counts the pinned entries
    (`AXIOM_REPORT_UNPRINTED` plus `AXIOM_REPORT_FOREIGN`). The count must be 21, and every entry
    must belong to the recorded `1904238` baseline.
  - The baseline condition also stops a swap that keeps the count at 21: closing one gap while
    adding a new entry. A new entry cannot be slipped in with a deletion.
  - Closing a gap now means editing that test as well as the list.
  - The comments in `check_proofs.py` and this file no longer say "shrink-only". They also state
    that print lines beyond the claim map are a convention, not a check (see the "What remains
    unverified" section).
- **F3:** line 4 of this file now names `d108184` and the review commit `3aecd5e`.

| What | Command | Result | Log |
|---|---|---|---|
| Hashes, status | `shasum -a 256 <two scripts>`, `git status --short theory/ <two scripts>` | HEAD `b94bb29`; `theory/` clean; `check_proofs.py` `9c04ef4e…816f0b`, `test_check_proofs.py` `45a54c55…2c1cb1` | `outputs/10-hashes-review-fixes.txt` |
| Script test suite | same loader as above | **Ran 31 tests, OK** (27 + 4 new) | `outputs/11-test_check_proofs-review-fixes.txt` |
| Reviewer's F1 case | `d108184` script and new script on a scratch copy with `WedgesAxioms.lean` and its two claim-map entries removed | `d108184`: PASS (the gap). New: FAIL, `Axiom report missing for covered module Obelisk/Wedges.lean: check/WedgesAxioms.lean`, exit 1 | `outputs/12-scratch-F1-before-after.txt` |
| check_proofs at HEAD + fixes | `python3 -I .github/scripts/check_proofs.py` | **PASS**, exit 0 | `outputs/13-check_proofs-head-review-fixes.txt` |

## What remains unverified / not run

- **Lean was not run** (per the brief). The check is textual. It does not show that a report
  compiles, imports the right module, or that `reproduce.sh` runs it. Only CircleSegment's report
  is required to be in `reproduce.sh`, as before.
- **Modules with no check file of their own are outside the rule.** These are Core, Coverage,
  Geometry, Model, Residual and StateLaw; the preserved `check/Axioms.lean` imports all of
  `Obelisk`. Nothing yet requires a newly added module to have a check file. Either would be a
  separate scoping question. (Since F1, an existing covered module can no longer lose its report
  silently.)
- **Print lines beyond the claim map are a convention, not a check** (review F2). For declarations
  the claim map does not list, a print line can be dropped, or one line duplicated while another
  is deleted, without failing, as long as every remaining line names a declaration of the module.
  This affects 86 such lines in CellRules, 63 in Cells, 69 in NeverRaisesInstances, 17 in WeekFacts
  and 19 in DiminishingReturns. Every claim-listed declaration of a covered module is still
  forced.
- **Indentation.** A `#print axioms` line counts only when it is unindented, and a declaration
  counts only when the inventory pattern sees it (unindented, no same-line attribute). Both fail
  safe: an indented print line counts as missing. A same-line `@[attr] theorem` would be flagged
  as a stray line if printed. No such case exists at HEAD.
- **Duplicate print lines** are not flagged; coverage is checked by set.
- **Not run:**
  - `python -m pytest package/tests` (no package file touched).
  - `check_all.py` and `test_check_all.py`, which other ratchets are editing under #68/#63.
    `check_all.py`'s "proofs-structure" step runs `check_proofs.py` and `test_check_proofs.py`;
    its PASS string is unchanged.

## Reproduce

From the worktree root:

```
python3 -I .github/scripts/check_proofs.py
python3 -I -B -c "import sys,unittest; s=unittest.defaultTestLoader.discover(sys.argv[1], pattern=sys.argv[2]); r=unittest.TextTestRunner(verbosity=2).run(s); sys.exit(not r.wasSuccessful())" .github/scripts test_check_proofs.py
```

To see the gap the change closes, copy `theory/proofs` and `theory/PROOFS.md` into a scratch
tree. Next to them, put `git show 1904238:.github/scripts/check_proofs.py` at
`.github/scripts/check_proofs.py`. Delete one `#print axioms` line from
`theory/proofs/lean/check/WedgesAxioms.lean` and run the scratch script; it prints PASS.
