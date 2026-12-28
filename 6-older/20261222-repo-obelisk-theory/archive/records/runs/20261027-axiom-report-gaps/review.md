# Review: axiom-report gaps in added reports (tracker #71)

Reviewer: starscream. Owner: alpha-trion (Lean and script work), with the head's claim-map edit.
Date: 2026-10-27.

**What I reviewed:**
- `f5fab6b`: five `check/*Axioms.lean` files, `check_proofs.py`, `test_check_proofs.py` and the run folder.
- `3f3f6d8`: the head's claim-map edit in `CLAIM-MAP.md` and `claim-map.json`. This replaces the brief's item (5), following the lead's correction.

Branch HEAD was `6e12120` when I reviewed. `git diff --stat f5fab6b^ 6e12120 -- theory .github` lists exactly nine files:
- the five check files;
- the two scripts;
- `CLAIM-MAP.md` and `claim-map.json`.

Nothing in `theory/` or `.github/` was uncommitted in the worktree.

## Verdict

**Pass with changes (3 findings, all low).** I reproduced every substantive claim:

- Both commits leave the Lean sources unchanged.
- The rebuild succeeds.
- The five reports print 5, 7, 6, 4 and 10 lines. Every line lists only `propext`, `Classical.choice` and `Quot.sound`.
- The exception list is exactly the 12 Interior gaps.
- check_proofs passes and all 31 tests pass.
- Deleting any newly added line makes the check fail and name that line.

The three findings concern the record and how precisely the claim map points to the reports. None affects the Lean results or the check.

## Checks reproduced

1. **No Lean statement or proof changed.** `git diff --stat f5fab6b^ 6e12120` is empty for `theory/proofs/lean/Obelisk`, `Obelisk.lean`, `lakefile.toml`, `lake-manifest.json` and `lean-toolchain`. No added line contains `sorry`, `admit` or `axiom ` as a token. The only hits are the claim-map prose "No sorry, no axiom declaration".

2. **Lean.** I ran `export PATH="$HOME/.elan/bin:$PATH"`, then `lake build` from `theory/proofs/lean/`.
   - Toolchain: Lean 4.34.0, commit `293d5d0c`.
   - Result: "Build completed successfully (8932 jobs)". The warnings are the existing deprecations in Interior.
   - I then ran `lake env lean check/<X>Axioms.lean` for the five changed reports. All exited 0:

   | Report | Lines | Lines naming only the three kernel axioms |
   |---|---|---|
   | Aperture | 5 | 5 |
   | CircleSegment | 7 | 7 |
   | Lipschitz | 6 | 6 |
   | RelDeparture | 4 | 4 |
   | Consequences | 10 | 10 |

   The eight new names print exactly as written:
   - `Obelisk.Interior.apertureA`
   - `.segA`, `.baseCap`, `.volume_baseCap`
   - `.relDepPlace`, `.F`, `.L`
   - `.segA_eq_aOf`

   They match the claim-map entries the checker resolves. The SHA-256 of each committed file matches `outputs/13-hashes.txt`.

3. **Coverage of `volume_room`.** The RESULTS.md account is honest:
   - `check/Axioms.lean` line 17 prints `volume_room`, under `open Obelisk`.
   - That file's SHA-256 is `4451c9c7…0d28`, which equals the pin in `upstream/SOURCE-MANIFEST.json`.
   - `reproduce.sh` line 34 runs it.
   - The run folder's `07-AllAxioms.txt` shows `Obelisk.volume_room` with the three kernel axioms only.

   RESULTS.md also states the limit correctly: Geometry has no report of its own and stays outside the rule that every module's declarations appear in that module's report. `cylinder` in E7c is not printed anywhere, but `volume_room`'s statement uses it (`volume (cylinder \ cone)`), so `cylinder`'s axioms fall within that report. See F3.

4. **check_proofs and the tests.**
   - `python3 -I .github/scripts/check_proofs.py` passes in the worktree and in a clean `git archive 6e12120` export.
   - The unittest suite runs 31 tests, all OK, in the worktree. In the export, one test failed only because the export has no `.git`. That is a harness artifact, not a regression.
   - `AXIOM_REPORT_UNPRINTED` holds only the 12 Interior names, and `AXIOM_REPORT_FOREIGN` is `{}`.
   - The test asserts `len == 12` and that the list is a subset of a pinned set of exactly those 12, so the pin is an identity.

   **The two re-based tests are acceptable.** Each now patches the old exception back into the module constant with `mock.patch.object` and runs the real checker on the real tree. I checked this by mutation:
   - Replacing the "is now printed" stale-gap branch (`check_proofs.py:280`) with `pass` makes `test_closed_gap_must_leave_the_pinned_list` fail.
   - Replacing the "no longer prints" foreign branch (`:285`) with `pass` makes `test_removed_foreign_line_must_leave_the_pinned_list` fail.
   - Each test catches only its own mutant.

   So they test the checker's logic, not the mock. The cost: they now depend on the live tree being otherwise clean, as the three existing `check_project(ROOT)` tests already do. If the real tree changes they fail loudly rather than silently.

5. **Claim-map edit (`3f3f6d8`).**
   - It changes one assumption string of claim `e7c-room-hemisphere-slices`, identically in `CLAIM-MAP.md:312` and `claim-map.json:930`, to "(check/ConsequencesAxioms.lean; `volume_room` in check/Axioms.lean)".
   - It is not a summary or a statement, and no claim status, approval or declaration list changed.
   - check_proofs passes with it.
   - The brief expected the `claim-map.json` diff to be empty. Changing both files is correct, because they must agree.

6. **Adversarial cases** (scratch exports of `6e12120`):

   | Case | Result |
   |---|---|
   | Delete the `segA_eq_aOf` line | check_proofs fails with one error that names it |
   | Delete the `volume_baseCap` line | Same: fails with one error that names it |
   | Delete the `F` line **and** re-add `Obelisk/Lipschitz.lean: {"F"}` to the exceptions | check_proofs **passes**, but `test_exceptions_are_fixed_at_the_12_interior_gaps` fails (13 != 12) |
   | Print `Obelisk.L` or `Obelisk.Interior.Foo.L` instead of `Obelisk.Interior.L` | Fails twice: once for a name not declared in the module, once for the missing `L` |

   The re-pin case behaves as #70 designed: the test is the guard against quietly re-pinning, not check_proofs alone. A bad edit that changes both the exception list and the test still gets through, and only review can catch that.

## Findings (by severity)

**F1 (low): RESULTS.md is stale after the commits.**
- It still says "Nothing here is committed".
- Its STATUS line ends "uncommitted".
- The claim-map change appears only as a candidate ("Edit only on the head's say") and "no claim-map entry changed".

The record should name `f5fab6b` (the Lean and script work) and `3f3f6d8` (the head's claim-map edit in both files). It should also say that the e7c locator now names `check/Axioms.lean`.

**F2 (low): the commit message of `f5fab6b` describes a change that is not in that commit.** It ends "CLAIM-MAP.md locator for volume_room updated", but `f5fab6b` does not touch `CLAIM-MAP.md`; the edit is in `3f3f6d8`. History should not be rewritten. Note the correction in RESULTS.md (with F1) and in the FINISHED tracker comment, so nobody looks for the edit in the wrong commit.

**F3 (low, optional; existed before this change): claims e7a and e7d point at the Consequences report for declarations from other modules, the same way e7c used to.**
- e7a lists `StateSpace` and `residualVolume` (Residual) under "(check/ConsequencesAxioms.lean)".
- e7d lists `roundCone`, `pair` and `dual` (Interior; all three are among the 12 locked gaps) under the same pointer.

None of these is printed in the Consequences report. Their axioms are covered only indirectly, through the Consequences theorems whose statements use them, as with `cylinder` in e7c. This is not a regression and not a false axiom claim. But the pointer is now precise for e7c and not for e7a or e7d. Either:
- add a short note that definitions are covered through the theorems that use them, or
- leave it as is and record that the asymmetry is deliberate.

## What I did not check

- `reproduce.sh` end to end. I did not run `lake exe cache get` or the per-module reports outside these five.
- I did not re-run `check/Axioms.lean`. I relied on the run folder's `07-AllAxioms.txt` for the `volume_room` output, after confirming that file is hash-pinned and unchanged and that the default target rebuilt cleanly.
- `python -m pytest package/tests` and `check_all.py`. This change touches no package file.
- Whether the definitions printed here (`apertureA`, `segA`, `baseCap`, `relDepPlace`, `F`, `L`) mean what the theory intends. An axiom report says nothing about that.
- The 12 Interior gaps. They are locked by the preserved report's hash, and closing them is out of scope.
- The concurrent edits under `records/runs/20261027-real-motion-scope-v2/` and the untracked `records/runs/20261027-ident-test-v5/work/`, which this review ignores as instructed.

REVIEW: pass with changes (3 findings)
`/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-axiom-report-gaps/review.md`
