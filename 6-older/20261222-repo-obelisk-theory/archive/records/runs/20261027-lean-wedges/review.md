# Review: Lean wedges (tracker #66)

```text
tracker:   #66        owner: alpha-trion        reviewer: starscream
reviewed:  commit ec4d19c3a5fa62f586f57d2b1b1bf60ed1189ea5 (branch claude/obelisk-head-handover-a8d468)
scope:     theory/proofs/lean/Obelisk/Wedges.lean, check/WedgesAxioms.lean, the registration
           (claim-map.json, CLAIM-MAP.md, claims-bindings.json, reproduce.sh), this run folder
verdict:   PASS WITH CHANGES (3 findings, all wording or bookkeeping; no change to any Lean statement)
```

## Verdict

The Lean result holds as worded. I rebuilt it from a clean export of ec4d19c and got 59 of 59
declarations reporting kernel axioms only. No existing statement changed. The encodings say what the
prose says. The proof idea is sound for all three drawings. A numerical cross-check against the
package's all-cells-at-once integrators agrees to machine precision, and an overlapping control
case shows that the check can tell the difference. The three findings below fix stale record
lines, one unqualified sentence about floating point, and the register re-pin that must land with
the merge. Nothing is adopted: the binding is `unapproved`, no Will ruling is encoded, and no
drawing is selected.

## What I reproduced

1. **Build.** I ran `git archive ec4d19c theory/proofs/lean` into a scratch directory, with
   `.lake/packages` (the Mathlib cache) symlinked from the worktree and no `.lake/build`, so every
   Obelisk module compiled fresh. `lake build` (the default target) took 3m20s, exit 0, 8932 jobs.
   `lake build Obelisk.Wedges` gave exit 0, and Wedges.lean produced no warnings. The default
   target does not build Wedges because `Obelisk.lean` does not import it. `reproduce.sh` builds
   it explicitly, as earlier added modules do.
2. **Axioms.** `lake env lean check/WedgesAxioms.lean` gave exit 0 and 59 lines, each
   `[propext, Classical.choice, Quot.sound]`. The 59 names match the 59
   `def`/`lemma`/`theorem` lines of Wedges.lean exactly, and they also match the claim map's
   declaration list in order. The source has no `sorry`, `admit` or `axiom`. The committed files'
   sha256 match the hashes RESULTS records (Wedges.lean 6a7bd4a6…, WedgesAxioms.lean fcc6d3a3…,
   both logs), so what was built before the commit is what was committed.
3. **No existing statement changed.** `git diff c27c2f7 ec4d19c -- theory/proofs/lean` adds only
   the two new files. In `theory/`, the only removed lines are three trailing-comma rewrites in
   claim-map.json (the CellAdmissibility entries). `check_proofs` also rejects a weakened
   `slab` in Interior.lean ("Preserved bytes differ").
4. **Encodings against the package** (`package/src/obelisk/regions.py` 219–258, read in full):
   - `halfWidth` matches `wedge_half_width` exactly: `0 if r <= t else acos(t/r)` with
     `t = 1 − h`, and `‖p.1‖ ≤ 1 − p.2` takes the same branch.
   - `wedge` is `cos(bearing difference) > (1−h)/r = 1/R`, the inner-product form.
     `mem_wedge_iff_angle` (hypothesis `p.2 ≤ 1` only) proves it equivalent to
     `y.1 ≠ 0 ∧ angle y.1 p.1 < halfWidth p`, including the zero-width branch, where both sides
     are empty.
   - `WedgesApart` is exactly the negation of `components`' join test `d < half_i + half_j` for
     nonzero horizontal parts. The package's `d` is the unoriented angle in exact arithmetic.
   - `unionGap_biUnion` (finite family, finite groups, every cross pair apart) is the right
     shape for union-find groups: two cells in different groups were never joined, so every cross
     pair is apart. The lone-cell closed forms and the in-group quadrature are outside the theorem,
     and RESULTS says so.
5. **Proof idea.** The prose picture is sound and matches the Lean. The touching plane through A
   along a point's own bearing separates that point from the closed cone (`mem_wedge_of_tan`).
   `TanClosed` holds for each drawing:
   - tent: a convex half-space holding the cell and the cone holds their hull;
   - sector: the plane is one of `Cdir`'s half-spaces, with `r = (−n, 0)`; I checked by hand that
     `pair (fromA r) (fromA x)` expands to `⟪−n, x.1⟫ + (1 − x.2)`;
   - sweep: Cauchy–Schwarz on the offset from `s·p.1`.

   By the contrapositive, the cell lies beyond the same plane, which is the wedge inequality.
   `measure_union_add_of_separated` is a correct Carathéodory split across a measurable open
   separator, and it needs no measurability of the regions. Finiteness is proved for each drawing.
6. **Adversarial cases, in Lean** (a scratch file compiled against the built module, exit 0):
   - **Cell exactly on the cone's surface (R = 1), or inside it.**
     `wedge_eq_empty_of_le` together with `diff_cone_subset_wedge` gives `shadowOf p ⊆ cone`
     (slab cell), and likewise for the sweep with no hypothesis on the cell. So the theorem gives
     the right answer: the region outside the cone is empty.
   - **Touching wedges** (half-width sum equal to the angle). These count as apart (`≤`), and
     `Sec_inter_subset_cone` applies. The wedges are open, so this is correct, not a loophole.
   - **Bound on the half-width.** `halfWidth p ≤ π/2` for slab cells. This confirms the RESULTS
     remark that an axis cell is apart from every cell.
   - **Height just below 1 with huge R.** Nothing breaks: the half-width tends to π/2 and the
     wedge tends to the open half-plane on the cell's side.
7. **Numerical cross-check** (package at the worktree, pure Python). I compared the sum of the
   one-cell gaps with `drawing_gap` (which itself uses the decomposition, so on its own it would be
   circular) and with the independent all-cells-at-once integrators (`tent_rule`, `sweep_rule`,
   `polar.sector_rule`, which do not call `components`):

   | pair (h, r, bearing) | half-widths | components | max abs(all-at-once − sum), over the 3 drawings |
   |---|---|---|---|
   | A: (.5, 1, 0°) / (.5, 1, 130°) | 60°, 60° | apart | 3.9e-16 |
   | B: (.2, 1, 0°) / (.7, .6, 100°) | 36.9°, 60° | apart | 4.2e-16 |
   | C: (.95, 1, 0°), R = 20 / (.1, 1.2, 180°) | 87.1°, 41.4° | apart | 2.5e-16 |
   | D: (.5, 1, 0°) / (.5, 1, 120°), touching | 60°, 60° | apart (package agrees) | 3.1e-16 |
   | E (control): (.5, 1, 0°) / (.5, 1, 100°) | 60°, 60° | joined | 2.9e-4 to 6.0e-4 short |

   A Monte Carlo membership check, using the package's `member`, 60k samples per case and drawing,
   agrees. For C and D, no sample of W(p) outside K lies outside p's wedge, and no sample outside K
   lies in both regions. For the control E, 2 to 6 samples lie in both. For the touching pair D,
   the package's floating point happened to decide "not joined", which agrees with Lean.
8. **check_proofs.** PASS at ec4d19c (`python3 -I .github/scripts/check_proofs.py` on a full
   export). Bad inputs:

   | bad input | result |
   |---|---|
   | `sorry` injected into Wedges.lean | FAIL |
   | CLAIM-MAP.md summary edited one word away from the JSON | FAIL |
   | declaration renamed | FAIL ("Missing declaration") |
   | Interior.lean `slab` weakened | FAIL |
   | one `#print axioms` line deleted from WedgesAxioms.lean | PASS (see note N1) |

   The JSON and md summaries are byte-identical.
9. **Register tests.** At ec4d19c, with the committed scripts: 49 tests, 5 failures, 17 errors. At
   c27c2f7: 2 failures, 17 errors. The three new failures are the snapshot tests the new id moves,
   as RESULTS §4 predicts.

## Findings (by severity; none blocks the Lean result)

**F1 (minor, record): stale "pending / uncommitted" lines.** Several lines still read as if the work
had not been committed or reviewed:
- RESULTS header: "reviewer: pending", "nothing committed", "status: … not reviewed";
- the build record: "Commit: worktree HEAD c27c2f7 plus the uncommitted #66 files";
- "Review: pending" in claim-map.json (`added_files` ruling for Wedges.lean and the assumptions'
  Origin line) and in CLAIM-MAP.md (the File paragraph and the Origin bullet).

Name ec4d19c as the committed version and this review (`records/runs/20261027-lean-wedges/review.md`,
pass with changes), as #51 and #59 did. The JSON and md summaries must stay identical after the
edit. The summary itself does not mention review, so it need not change.

**F2 (minor, wording): "never fewer" holds only in exact arithmetic, and the package's gap path
uses no margin.** This concerns the claim-map assumption bullet ("the package's grouping can only
join more cells than WedgesApart requires, never fewer") and RESULTS §2.
- In floating point, a pair whose exact angle is a rounding error below the half-width sum can be
  left unjoined. That is "fewer" than the exact rule requires.
- RESULTS §1 presents `margin` as the safe widening. But `_group_terms` calls `components(cells)`
  with the default `margin = 0.0`, so `drawing_rule`, `drawing_gap` and the flow use no margin.

The error this can cause is tiny: the shared region grows from zero at exact tangency, and the
touching case D agreed exactly. Still, the sentence should say "in exact arithmetic", and §1 should
add that the gap path uses margin 0, so edge pairs are decided by rounding. This matters for #56,
whose exact test inherits it.

**F3 (process, merge condition): the register snapshot re-pin must land with the merge.** At
ec4d19c the committed `test_claims_register.py` has three failures that the new claim id causes
(confirmed above). RESULTS §4 gives the new hashes and count (57 differences; rebuild map 9da114f5…)
and the interaction with #68's uncommitted edits. The head should fold the re-pin into whichever
of #66 and #68 lands second. Until then, #66 should not be closed. The Lean work needs no change for
this.

## Notes (no change requested of the owner)

- **N1 (pre-existing tooling gap, outside #66).** `check_proofs.py` does not check that an axiom
  report covers every declaration: deleting a `#print axioms` line still passes. The "59 of 59" claim
  here rests on the log, and I reproduced it independently. A coverage check (each declaration in
  a registered module has a `#print axioms` line) would be a small ratchet item for the head to
  scope.
- **N2 (#56).** RESULTS §1 correctly declines to license PROPOSED-RULE.md step 1's "exactly zero
  … over the whole window" (that wording rests on "wedges did not grow over a window in the
  reviewer's checks [F4]"). The theorem is about one configuration only. The zero-gradient reading
  for a strict instant is correctly labelled a research consequence, not Lean. It also needs
  continuity of the half-width and the angle (true for off-axis cells) and differentiability of
  the one-cell gap, which RESULTS does not spell out. Neither point is a defect of #66, but #56's
  owner should carry both.
- Not overstated: RESULTS §1 is in plain words with geometric before/after examples. Sharpness, the
  one-cell closed forms, the package's `essential` selection, motion and tolerances are each
  listed as not covered. `halfWidth` and `WedgesApart` are labelled as application-verification
  encodings in the module header, the docstrings, the claim map and RESULTS. No Canonicle or
  application material supplies a definition.

## What I did not check

- The full `theory/proofs/reproduce.sh`. I ran the default `lake build`, the Wedges target and its
  axiom report, not every module's axiom report.
- Whether the earlier encodings (`shadowOf`, `Sec`, `sweep`, `cone`, `unionRule`) match the
  package's drawings in general. I checked this only through the numerical spot checks above.
- The #68 working-tree versions of the register scripts and tests (another session's uncommitted
  edits). I ran only the committed scripts from exports of ec4d19c and c27c2f7.
- `obelisk.flow.drawn_gap` (not read), the window-motion question, and the sharpness of the
  half-width.
- The tracker itself (no tracker tool in this session). I used the issue number from the brief.

Original verdict, REVIEW: pass with changes (3 findings)
(original review at 2fed29b)

## Recheck (wording only, commit 86cc6767cd38920b534366513b6cec8a44c93fd0)

Scope: the F1 and F2 errata committed by the head at 86cc676 (RESULTS.md, claim-map.json,
CLAIM-MAP.md, two new test-output files). I checked a `git archive 86cc676` export.

- **No Lean change.** `git diff 2fed29b HEAD --stat -- theory/proofs/lean` is empty, and
  86cc676 touches no file under `theory/proofs/lean`. The build and axiom results above therefore
  stand for this commit.
- **F1 closed.** The commits are named: ec4d19c is the commit of the module and registration
  (with the built hashes matching), and 2fed29b is the commit of the review. They appear in the
  RESULTS header, the build record, §4 "After the review" and §5, in the claim-map.json
  `added_files` ruling for Wedges.lean and the Origin assumption, and in CLAIM-MAP.md (the File
  paragraph and the Origin bullet). No "review: pending" or "uncommitted" line remains for #66.
  The errata commit itself is described as "applied after 2fed29b" without its hash, the same
  convention #59 used; no change is needed.
- **JSON and md identical.** I extracted both and compared them: the `wedges` summary is
  byte-identical, and all 6 assumption bullets are byte-identical. The summary text did not
  change, so the statement fingerprint did not move.
- **F2 closed, and the wording is correct against the code.**
  - regions.py:594 is `for group in components(cells):` inside `_group_terms`, which both
    `drawing_rule` and `drawing_gap` use. flow.py:197 is `for group in components(places):`
    inside `_group_of`, and flow.py:171–180 `drawn_gap` adds the same group sum. All three call
    `components` without a `margin`, so margin is 0.
  - The new sentences are accurate: "in exact arithmetic … never fewer" and "a pair at the edge
    … is decided by rounding" in the claim-map Hypotheses bullet; in RESULTS §1, "can be left
    unjoined when the exact rule would join it".
  - The figure "agreed to 3e-16" matches case D of the cross-check table (3.1e-16).
  - The note that #56 inherits this is correct.
- **F3 closed on the branch.** Commit 7668032 (#68) re-pinned the snapshot with `wedges` at
  ec4d19c. At 86cc676, with the committed scripts, the register tests give 58 tests, 2 failures
  and 17 errors. These are exactly the known 19 non-passes; every snapshot test passes. This
  matches the owner's `claims-register-test-after-review-committed-scripts-output.txt`.
- **check_proofs.** PASS at 86cc676 (`python3 -I .github/scripts/check_proofs.py` on the
  export).
- **Nothing adopted.** The binding is still `unapproved`, no Will ruling is encoded, and no drawing
  is selected.

Not rechecked: the owner's working-tree register run (another session's uncommitted script edits),
and anything outside the files 86cc676 changed. N1 (axiom-report coverage in check_proofs) remains
an open tooling note for the head; it is not part of #66.

REVIEW: pass
`/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-lean-wedges/review.md`
