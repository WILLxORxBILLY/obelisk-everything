# Review: axiom-report coverage in check_proofs (tracker #70)

Reviewer: starscream. Owner: ratchet. Reviewed commit: `d108184a8943e2c17bad0eb7ce479a8e541303a1`
(parent `1904238`), on `claude/obelisk-head-handover-a8d468`. Branch HEAD at review time was
`77c3751`; `theory/`, `check_proofs.py` and `test_check_proofs.py` are identical between `d108184`
and `77c3751` and clean in the worktree. Lean was not run (per brief).

**Verdict: pass with changes (3 findings, all low; no change to the check logic is required to merge).**

## What I reproduced

All writes were in scratch exports (`git archive d108184` and `git archive d108184^`) under the
session scratchpad; the only file written in the worktree is this review.

1. **Existing checks unchanged.** The diff of `check_proofs.py` against the parent is pure addition:
   five regexes, the two pinned dicts, four new functions, and one appended line
   `errors.extend(axiom_report_errors(lean_root, claim_map))` at the end of `check_project`. No
   existing line is removed or edited. The one deletion in the commit is the test file's import line.
   Recorded hashes in `outputs/00-hashes.txt` match `d108184` (`71acdd30…d54a`, `6ac0845e…24f0`).
2. **The two rules.** Missing claim-listed line fails naming module, written name and qualified
   name; a stray line fails naming the printed name. Independent recount over the 18 modules with a
   report: 739 `#print axioms` lines (raw grep agrees), 738 resolve to a declaration of their own
   module, the one that does not is `Obelisk.volume_room` in `ConsequencesAxioms.lean`. CellRules
   prints 155 / map lists 69; Cells 92 / 29; NeverRaisesInstances 114 / 45; WeekFacts 62 / 45;
   DiminishingReturns 31 / 12, so the "only names on the claim map" variant would fail at HEAD; the
   module rule is justified. `qualified_declarations` count equals `declaration_index` count for all
   24 modules (not just the 18). No report uses `open`, so the `open` branch is unexercised at HEAD.
   No `mutual … end` block exists in any module (it would mis-pop the namespace stack; noted, not a
   finding).
3. **The 21 pinned exceptions.** An independent last-component match of every claim-listed name
   against its module's report gives exactly the 20 unprinted names pinned in
   `AXIOM_REPORT_UNPRINTED` (12 Interior, Aperture `apertureA`, CircleSegment `segA`, `baseCap`,
   `volume_baseCap`, Lipschitz `relDepPlace`, `F`, `L`, RelDeparture `segA_eq_aOf`), plus the one
   foreign line. `check/InteriorAxioms.lean` is pinned in `upstream/SOURCE-MANIFEST.json`, so the 12
   Interior gaps cannot be closed in place. Stale-entry detection works: the two owner tests pass, and
   editing the pinned Interior report to print `pair` produced both "Preserved bytes differ" and
   "Stale axiom-report gap … pair is now printed"; deleting `ApertureAxioms.lean` produced
   "Stale axiom-report gap … has no axiom report".
4. **Planted cases.** Old script: PASS / PASS for deleting `tanHalf` and adding `no_such_wedge` in
   `WedgesAxioms.lean`. New script: FAIL naming `tanHalf` / FAIL naming `no_such_wedge`, exit 1 each.
   Matches `outputs/03-scratch-before-after.txt`.
5. **Tests and HEAD.** In the worktree: `test_check_proofs.py` ran 27 tests, OK (parent has 19, so 8
   new); `check_proofs.py` prints PASS, exit 0. In a git-less export one pre-existing test
   (`test_lean_build_cache_is_ignored`) fails because it calls `git check-ignore`; not caused by this
   change.
6. **Limits stated.** The six modules without reports (Core, Coverage, Geometry, Model, Residual,
   StateLaw; 50 claim-listed declarations between them), unindented-only matching, and unflagged
   duplicates are all stated in `RESULTS.md` and confirmed.

## Adversarial cases

- **Rename a line to another real declaration of the same module and drop the original.**
  If the dropped line is claim-listed (CellRules `unionRule` -> `unionRule_mono`): caught, one error
  naming `unionRule`. If the dropped line is not claim-listed (CellRules `mem_unionRule` ->
  `unionRule_mono`, which then appears twice): **passes**. Same for "duplicate one line, delete
  another": caught when the deleted line is claim-listed (Wedges, `tanHalf`), passes otherwise.
  This does not matter for claims: the claim map is the contract, and every claim-listed declaration
  of a covered module is still forced. It means the extra lines CellRules, Cells,
  NeverRaisesInstances, WeekFacts and DiminishingReturns print beyond the map (86 + 63 + 69 + 17 + 19)
  are a convention, not a checked property. Worth one sentence in RESULTS (see F2).
- **Delete a module's whole report.** Alone: caught by the existing file checks. Together with
  removing its two entries from `claim-map.json`: **passes** (see F1).

## Findings

**F1 (low; coverage scope can be dropped).** The rule applies to a module only while
`check/<X>Axioms.lean` exists, and nothing pins which modules must have one. In a scratch copy I
deleted `check/WedgesAxioms.lean` and removed `"check/WedgesAxioms.lean"` from `claim-map.json`
(one JSON file, two entries): `check_proofs.py` prints PASS, so all 59 Wedges declarations lose
report coverage, and `reproduce.sh` still names the deleted file without complaint (pre-existing:
only CircleSegment's line in `reproduce.sh` is checked). This is the whole-file version of the gap
#70 closes for single lines. RESULTS mentions only that a *new* module need not have a report; it
should also say an *existing* module can lose its report this way. A grow-only pin of the 18 covered
modules (the analogue of the shrink-only gap list) would close it; whether to do that is the lead's
scoping call.

**F2 (low; wording).** "Shrink-only" overstates the list. The script makes a no-longer-needed entry
an error, which is real and tested, but nothing prevents adding an entry in the same edit that
deletes a print line; no test pins the 21 to the `1904238` baseline. Reword to "stale entries fail;
additions are visible only in the script diff", or add a test that the pinned sets are subsets of the
recorded baseline. Also add the sentence from the adversarial note above: print lines beyond the
claim map can be dropped or duplicated without failing.

**F3 (low; stale status line).** `RESULTS.md` line 4 says "**Not committed** (the brief says do not
commit)". The work is committed at `d108184`; the status line should name that commit.

## What I did not check

- Lean: no build, no `#print axioms` output; whether the reports compile, import the right module,
  or are run by `reproduce.sh` (the check is textual, as RESULTS says).
- `check_all.py`, `test_check_all.py`, `claims_register.py` (being edited by others) and
  `python -m pytest package/tests` (no package file touched).
- Lean namespace semantics beyond what HEAD exercises: `end A` closing part of `namespace A.B`,
  `mutual` blocks, `open` in reports, same-line attributes. None occurs at HEAD.

## Recheck (tracker #70; commit `874ab121524e7a538999cde95146e5b37447c98d`)

Scope: errata F1-F3 only. `874ab12` touches `check_proofs.py`, `test_check_proofs.py` and this run
folder; `theory/` is identical between `d108184` and `874ab12`, and the worktree matches `874ab12`
for these files. Everything below ran in a scratch `git archive 874ab12` export (re-initialised
as a git repo so the existing `git check-ignore` test can run). Recorded hashes in
`outputs/10-hashes-review-fixes.txt` match the commit (`9c04ef4e…816f0b`, `45a54c55…2c1cb1`).

- **HEAD and tests.** `check_proofs.py`: PASS, exit 0. `test_check_proofs.py`: Ran 31 tests, OK
  (27 + 4 new).
- **F1, fixed list of 18 covered modules (closed).** `AXIOM_REPORT_MODULES` is the same 18 modules I
  counted. The new loop goes over the list plus whatever modules are on disk. Cases:
  - Delete `check/WedgesAxioms.lean` plus its `lean_files` and `added_files` claim-map entries (my
    original F1 case): FAIL, exactly `Axiom report missing for covered module Obelisk/Wedges.lean:
    check/WedgesAxioms.lean`, exit 1.
  - Add an unlisted report `check/CoreAxioms.lean`: FAIL with `… is not covered: add
    Obelisk/Core.lean to AXIOM_REPORT_MODULES`, alongside the existing file-list errors.
  - Remove Wedges from `AXIOM_REPORT_MODULES` in the script: the check FAILs with the "not covered"
    error, and `test_covered_modules_can_only_grow` fails.
- **F2, 21 exceptions pinned by identity (closed).** A clean swap: print `Obelisk.Interior.F` in
  `LipschitzAxioms.lean` and unpin it, pin a new `Obelisk/Wedges.lean: tanHalf` and delete that
  print line. `check_proofs.py` alone prints PASS, which is expected since the script cannot know
  the baseline. `test_exceptions_are_fixed_at_the_baseline_21` fails, naming
  `('Obelisk/Wedges.lean', 'tanHalf')` as outside the baseline. Adding a 22nd entry fails both the
  stale-entry rule and that test. The guard therefore lives in the test suite. `check_all.py`'s
  "proofs-structure guards" step runs it, so the local gate enforces it. Someone could still edit
  the baseline in the test and the list together, but that edit is visible in the diff, and nothing
  textual can prevent it. The wording now says "fixed exception list". The comment and RESULTS state
  that print lines beyond the claim map are a convention, with the right per-module counts
  (86/63/69/17/19).
- **F3, status line (recurred, see R1).**

**R1 (low; stale status line, the F3 pattern again).** RESULTS.md line 6 says the review fixes "are
uncommitted on top of HEAD `b94bb29`". The heading at line 96 says "uncommitted on HEAD `b94bb29`".
Both are committed at `874ab12`. The base statement "`b94bb29` … `git diff --stat` empty" is true
(`b94bb29` is the parent). Only "uncommitted" is stale. It should name `874ab12`.

Not rechecked: anything outside the F1-F3 diff; Lean (not run); `check_all.py` itself (other owners).

Recheck verdict: F1 and F2 closed; F3 closed for its original line but recurred as R1 (wording
only, no logic change needed).

REVIEW: pass with changes (1 finding: R1, stale "uncommitted" in RESULTS.md lines 6 and 96)
records/runs/20261027-check-proofs-axioms/review.md
