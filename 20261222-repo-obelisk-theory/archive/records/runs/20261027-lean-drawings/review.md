# Review: never-raises instances for the tent, the sector and the sweep (tracker #42)

```text
tracker: #42     owner: alpha-trion     reviewer: starscream
reviewed: commit 7708f8a on claude/obelisk-head-handover-a8d468
files:    theory/proofs/lean/Obelisk/NeverRaisesInstances.lean
          theory/proofs/lean/check/NeverRaisesInstancesAxioms.lean
          records/runs/20261027-lean-drawings/{brief.md, RESULTS.md, *.log, toolchain.txt} as committed
not reviewed: the claim-map registration being written in the worktree at the same time
          (working-tree edits to WeekFacts.lean comments, WeekFactsAxioms.lean, CLAIM-MAP, claim-map.json,
          CLAIMS.jsonl, reproduce.sh, and the untracked registration-*.log files in this folder)
date: 2026-10-27
```

## Verdict: pass with changes (6 findings)

The Lean passes every gate. The six findings concern RESULTS.md wording only. None of them touches a Lean statement.

## What I reproduced

- **Clean build of the committed version.** Midway through my review the owner's registration work changed comments in the worktree's `WeekFacts.lean` (blob 61681fb became 3770e2b). A build in the worktree would therefore not have built the commit. I exported `git archive 7708f8a theory/proofs/lean` into my scratchpad, linked the worktree's `.lake/packages`, and built there: `lake build Obelisk.WeekFacts Obelisk.NeverRaisesInstances` printed `Build completed successfully (8937 jobs)` with exit 0. Both modules were recompiled from source (WeekFacts 30 s, NeverRaisesInstances 15 s). There were 43 warnings, all in Interior (29), Cells (9) and CircleSegment (5); none came from either module under review. This matches RESULTS §6.
- **Axioms.** `lake env lean check/NeverRaisesInstancesAxioms.lean` exited 0 and printed 114 lines. All 114 read `depends on axioms: [propext, Classical.choice, Quot.sound]`. There is no `sorryAx` and no other axiom. The check file prints axioms for exactly the 114 `theorem`/`lemma`/`def` names in the module, with nothing missing or extra (checked with `comm`).
- **Source scan.** The added lines of the diff contain no `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern` or `unsafe`. The only matches were prose in RESULTS.md and brief.md.
- **WeekFacts untouched by the commit.** `git diff 7708f8a~1 7708f8a -- theory/proofs/lean/Obelisk/WeekFacts.lean` is empty. The commit adds 8 files and modifies none, so no existing statement or hypothesis was weakened.
- **Log receipts.** The SHA-256 hashes of the three committed logs match those printed in RESULTS §6. The toolchain is Lean 4.34.0, commit 293d5d0, the same as `toolchain.txt`.
- **Adversarial Lean check** (scratchpad file `adv/Adv.lean`, built against the committed build, exit 0). (i) The tent's straight-down refutation still holds under the stricter admissibility of the rulings: cells in the slab, outside the cone, and below height 1. Every witness cell qualifies. (ii) A move whose target leaves the slab (to height 2) fails the `hM` hypothesis, so it cannot be fed to the equivalences.

## Answers to the brief's questions

**(a) Refutations.** `shadowOf_not_neverRaises_down` and `Sec_not_neverRaises_down` instantiate §7's `NeverRaises` with p = `downCell` (2, 0, 1/2), q = `downCell'` (2, 0, 0) and Y = {`downNb`}, where `downNb` = (2.1, 0, 1/2). They close with `.not_gt` against `shadowOf_down_raises` / `Sec_down_raises`. Those two theorems state the comparison as a strict `<` between `volume (unionRule W (insert downCell {downNb}))` and `volume (unionRule W (insert downCell' {downNb}))`, and `unionRule W X = cone ∪ ⋃ p ∈ X, W p` (CellRules.lean:69). So these are the right sets: the union with the cone, exactly as §7 defines NeverRaises.

- **Side conditions.** The side conditions (Y finite, Y admissible, p ∉ Y, q ∉ Y) are all discharged.
- **Arithmetic.** I checked the arithmetic by hand. For the tent, the half-space 5x − 5 ≤ 11h passes through the rim point (1, 0) and the neighbour (2.1, 1/2), contains the cone, and excludes (2, 0), since 5 > 0. For the sector, the squared distances from A are 5 (floor point), 233/50 = 4.66 (neighbour) and 17/4 (cell).
- **Set forms.** `shadowOf_not_containsTargets_down` uses x − 1 ≤ 2h through the rim and the cell, which (2, 0) violates. `Sec_not_containsTargets_down` rests on 5 > 17/4.

Both refutations are correct.

**(b) NeighbourSeparates.** `shadowOf_neighbourSeparates`, `Sec_neighbourSeparates` and `sweep_neighbourSeparates` each quantify over **every** target map `M` with `hM : ∀ p, p ∈ slab → M p ⊆ slab`, and conclude `NeighbourSeparates W (· ∈ slab) M` in §7's unchanged form. That is what RESULTS claims ("every kind of move whose targets stay in the slab"), and the class is not narrower. The exact limits of the statement are these:
- cells are admissible exactly when they lie in the slab;
- one cell moves at a time and the others stay fixed;
- targets depend on the cell only;
- moves whose targets leave the slab are excluded, as RESULTS §4 says.

The admissible class is wider than the rulings' class, not narrower (finding 2).

**(c) T3 equivalences against the #31 prose.**
- **PACKET.md T3.** Setting: "The *volume form* of the property is: in every configuration, moving one cell p to any q ∈ M(p), the others fixed, never raises the gap. The *set form* is: for every p, M(p) ⊆ W(p) ∪ K." Theorem: "For W the tent, the sector or the sweep: volume form ⟺ set form." Section 5: "T3 assumes the move's target is admissible (outside K, in the slab)".
- **Lean.** `theorem shadowOf_neverRaises_iff {M : Point → Set Point} (hM : ∀ p, p ∈ slab → M p ⊆ slab) : NeverRaises shadowOf (· ∈ slab) M ↔ ContainsTargets shadowOf (· ∈ slab) M`. `Sec_neverRaises_iff` and `sweep_neverRaises_iff` have the same form.
- **Match.** They match, with three encoding differences that are visible and acceptable:
  1. Lean compares drawn volumes, not gaps. The two agree because the volumes are finite. Lean proves finiteness for single regions; the step to finite unions is argued in RESULTS §4, not stated in Lean.
  2. "Every configuration" means every finite set Y of slab cells that excludes p and q.
  3. Cells and targets need only lie in the slab, where T3 requires "outside K". The Lean class is broader (finding 2).

**(d) The straight pull.** #10 is `records/runs/20261022-drawing-rule-straight-line/`. Its review (line 56) gives the move as "q = (1−λ)p + λc" for c in K and λ ∈ [0, 1], and says "for cells the statement is for λ up to the surface crossing". `pullTargets p = {x | x ∉ cone ∧ ∃ k ∈ cone, x ∈ segment ℝ p k}` is the same set: K is convex, so a segment that has entered K on its way to c ∈ K never leaves it. The encoding is faithful.

The witness is legitimate. All three points are in the slab and outside the cone:

| Role | Point | Cone radius at its height | Squared distance from A |
|---|---|---|---|
| cell | (3/4, 0, 1/2) | 1/2 | 13/16 |
| target, halfway to the rim point (1, 0, 0) | (7/8, 0, 1/4) | 3/4 | 85/64 |
| neighbour | (0.825, 0, 1/2) | 1/2 | 1489/1600 |

The cell lies inside √2 of A. The proved claim covers this one cell; RESULTS 2c says so, and the commit message ("refuted for sector") does not overclaim.

**(e) Derivatives.** `hasDerivAt_mul_Eform`, `tentForm_deriv` and `sweepForm_deriv` are `HasDerivAt` statements about the closed-form functions `s ↦ s·Eform(r/s)/3` and `sweepForm r`. They match #31 T2's expression with 1/R = t/r. Nothing in the module links `Eform` to `volume`, and RESULTS 2d, §3 and the module docstring all say "formulas only". This is correct as stated.

**(f) RESULTS' plain-words picture.** The geometry in §1 matches the Lean witnesses:
- the tent's lower face runs from the rim to the neighbour;
- the squared distances are 5 against 4.66;
- the sweep's vertical segment is `mem_sweep_below`;
- for the pull, the rim point is (1, 0, 0) and the target is farther from the top point.

Nothing is presented as adopted or Will-approved, and no drawing is selected. The record cites no application, and I found no leakage. Findings 1, 3 and 4 cover the wording problems.

## Findings, by severity

1. **Medium. RESULTS §1, last paragraph, says more than the theorem.** It says: "So the volume questions put to Will about these moves are questions about shapes, for all three drawings. The surviving shape is what decides it; no volume readout carries extra information."
   - **What Lean proves.** For the universal statement "never raises, in any finite arrangement of slab cells" is equivalent to the containment of targets.
   - **What Lean does not prove.** It says nothing about how large a rise is, how often rises occur (#10 measured 49 rises in 125,730 random pulls), or any property short of "never". "No volume readout carries extra information" is false for those readouts.
   - **The ambiguity.** "The surviving shape is what decides it" leaves "it" unclear. A reader can take it to mean the shape decides the drawing, which would cut across W-031 ("let a test on real motion decide the drawing").
   - **Fix.** Reword to the proved scope, e.g.: "the question 'can this move ever raise the drawn volume, in any arrangement?' has the same answer as the question 'does each cell's region already hold every place the move can take it?'".
2. **Low. The admissible class in the Lean is wider than T3's.** `Adm = (· ∈ slab)` admits cells inside the cone and cells at height 1. T3 ("outside K, in the slab") and the rulings behind it (outside the cone; height below 1, W-020) do not.
   - **Specific instances.** For straight-down and pull moves this makes no difference. A cone cell has no targets (`downTargets` and `pullTargets` of a cone point are empty), and cone cells in Y add no volume. The refutation witnesses also satisfy the strict class (my Adv.lean (i)).
   - **General equivalences.** They are proved for the slab class only. The strict-class version is not stated. Its ⇐ half follows from §7. Its ⇒ half needs `NeighbourSeparates` for the strict class; the push neighbour of a cell outside the cone stays outside the cone, so I expect it to go through, but it is unproved.
   - **Fix.** State in RESULTS §2a and §4 which class was used and how it relates to T3's.
3. **Low. W-031 is not quoted, and the record uses older wording.** The header says "the tent is a testing default only", and §3 says "Will's standing preference for the tent is a preference, not a selection". The latest ruling, W-031, reads verbatim: "Keep the tent as the working default; let a test on real motion decide the drawing." Neither phrase contradicts it on selection, but the record should quote the governing ruling in its own words rather than "testing default" or "standing preference".
4. **Low. Labels in the plain-words section.** §1 is not a question to Will, so the rule on questions to Will is not breached. But it is written as the picture for Will, and it uses "#10", "#31 T3", "the gap", "the slab" and "the volume questions put to Will". CLAUDE.md lists "the gap" by name. If the lead lifts §1 for Will, these need replacing with plain words, e.g. "the extra room the drawing adds around the cone" and "between the floor and the height of the top point".
5. **Low, bookkeeping.**
   - **Stale header.** The RESULTS header says "base HEAD 0ddb202, nothing committed (brief: do not commit)", and §6 says "working tree with the two new Lean files uncommitted". The record is now committed at 7708f8a. Add one line naming that commit.
   - **Docstring overtaken.** The WeekFacts docstrings that RESULTS §3 calls out of date are being edited in the worktree by the registration. That work is outside this review, and none of it is in 7708f8a.
6. **Cosmetic.** Two wording slips:
   - **Range of t.** `sweepForm_deriv`'s docstring and RESULTS 2d say "negative for every cell above the floor (0 < t ≤ 1)". But t = 1 is the floor cell itself. The Lean inequality covers 0 < t ≤ 1, which is fine; the words should say "every cell, floor included" or use t < 1.
   - **Cells in the cone.** RESULTS 2a, first row, says "a neighbour just beyond any cell". For cells inside the cone the neighbour is another cone point, as the text says later.

## Adversarial reading tried

I tried to find a weaker true reading that the prose overclaims.
- **"The property fails."** `¬ NeverRaises …` is exactly "some admissible cell, target and finite arrangement raise the volume". One witness refutes the universal property, so "the tent fails the straight-down property" is not an overclaim. RESULTS consistently says "can raise".
- **The sector pull.** This is the place an overclaim would sit, because the packet says the sector fails "for cells within √2 of the apex". RESULTS 2c and §3 narrow this to the one witnessed cell.
- **The real overclaim** is the closing sentence of §1 (finding 1). It turns "the 'never' property is equivalent to a shape property" into "volume readouts carry no extra information".

## What I did not check

- The claim-map registration and the other working-tree edits (excluded by the brief).
- `drawn_sector_eq` and `drawn_shadow_eq_unionRule`, cited in the encoding note, beyond their names and locations.
- Whether the tent, sector and sweep closed forms equal the drawn gaps. Nobody claims this, and Lean does not prove it.
- The numeric values +0.045 and +0.005 that RESULTS attributes to #31 check P4. The packet gives +0.0454 and +0.0051 for the cell at (2, 0, 0.6), and RESULTS correctly says "a similar configuration".
- Whether `python -m pytest package/tests` passes (not affected by this commit).

---

## Recheck (tracker #42): errata at 280ae5b, registration at e78b461

```text
rechecked: 280ae5b (RESULTS.md errata; claim-map wording)  and  e78b461 (registration)
HEAD while rechecking: bc95b42, then 45138ca; neither commit touches theory/, .github/scripts/check_proofs.py
  or this run folder (git diff --stat 280ae5b HEAD over those paths is empty). theory/ had no uncommitted
  changes in the worktree before or after my builds.
date: 2026-10-27
```

### Recheck verdict: pass

All six findings are closed, and the registration is correct. Two leftover pieces of stale status text are listed at the end. They do not block the merge, and the owner may fix them there.

### (a) RESULTS.md against the six findings (`git diff a52ddd9 280ae5b -- RESULTS.md`)

1. **Closed.** The sentences "The surviving shape is what decides it; no volume readout carries extra information" are gone. §1 now pairs two questions: "can this move ever increase the extra room … for some arrangement" and "is there a cell whose own region, together with the cone, misses some place the move can take it". These are the negations of `NeverRaises` and `ContainsTargets`, so "always have the same answer" is exactly the proved equivalence. The text adds "That is all it says", rules out size, frequency (the 49 rises in 125,730 random pulls, attributed to its run) and weaker properties, and closes with W-031 verbatim.
2. **Closed.** §2a has a new paragraph. It says that Adm = slab admits cells inside the cone and at height 1, and that this is wider than T3's class and the rulings'. It says the narrower-class version is not in Lean: the ⇐ half follows from §7 and the ⇒ half is "expected … but … unproved". It explains why the difference does not matter for straight-down and pull moves. The paragraph matches what I verified. The claim-map hypotheses line carries the same note.
3. **Closed.** The header and §3 quote W-031 verbatim. "Testing default only" and "standing preference" are gone. §3 adds "These results do not bear on that test", which is correct.
4. **Closed.** §1 no longer uses "#10", "#31 T3", "the gap", "the slab" or "questions put to Will". It says "the extra room the drawn region adds around the cone" and "the band between the floor and the height of the top point". I checked §1 for other labels Will did not coin and found none. "Tent", "sector" and "sweep" come with their pictures, as the brief asked.
5. **Closed, but the fix itself went stale (note 1).** The header names 7708f8a, e78b461 and a52ddd9.
6. **Closed in RESULTS.** §2d now reads "floor cells (t = 1) included", and the §2a row names the cone-point neighbour. Fixing the `sweepForm_deriv` docstring would need a Lean edit, which the brief forbids, so it is explicitly deferred. I accept the deferral, since the code is not wrong.

### (b) Registration

- **`check_proofs.py`.** `python3 -I .github/scripts/check_proofs.py` gives "PASS: preserved Lean sources, claim map, imports, and proof placeholders", exit 0.
  - **Bad inputs.** I tried three on scratch `git archive HEAD` copies. Each fails the checker:
    - adding a declaration name that does not exist to the entry ("Missing declaration …", "CLAIM-MAP.md omits declaration …");
    - appending a `theorem bogus : True := sorry` to the module ("Declaration inventory mismatch", "Incomplete proof placeholder");
    - removing the `lake build Obelisk.NeverRaisesInstances` line from reproduce.sh ("reproduce.sh does not build added module").
  - **Gap in the checker.** It would not notice a reproduce.sh that keeps the build line but drops the axiom-report line. The current script has both lines.
- **JSON and md identical.** The checker tests only that the summary appears somewhere in the md, so I checked identity independently. The `never-raises-instances` summary (1238 characters) and all 7 assumption strings occur verbatim in CLAIM-MAP.md. The rewritten `week-facts` summary does too.
- **Declarations.** The entry lists 45 declarations. Every one exists in `Obelisk/NeverRaisesInstances.lean` with the stated kind. Together they include all 28 `theorem`s and all 11 `def`s. The 75 `lemma`s are partly listed, which is normal for helpers.
- **Inventory.** I counted with the checker's own regex. `Obelisk/NeverRaisesInstances.lean` has {def 11, lemma 75, theorem 28}, which totals 114 and equals the inventory entry. `check/NeverRaisesInstancesAxioms.lean` has {}, as recorded.
- **WeekFacts comments only.**
  - **Code unchanged.** I stripped every `/- … -/` block and `--` line from both versions: the WeekFacts code at 7708f8a and at 280ae5b is identical (367 non-blank code lines, `diff` empty). The prose changes are accurate. They point to NeverRaisesInstances for `NeighbourSeparates` and for the derivative "of the formula", and they keep "the closed form itself remains unproved".
  - **Axiom check file.** `check/WeekFactsAxioms.lean` changes in one comment only. All 62 `#print axioms` lines are still there.
- **Compilation from worktree source.** `lake env lean Obelisk/WeekFacts.lean` exits 0 with no output. `lake build Obelisk.WeekFacts Obelisk.NeverRaisesInstances` gives "Build completed successfully (8937 jobs)", exit 0. `check/NeverRaisesInstancesAxioms.lean` exits 0 and reports 114 of 114 declarations on `[propext, Classical.choice, Quot.sound]`. `check/WeekFactsAxioms.lean` exits 0 with 62 lines, and every line shows only those three axioms.
- **Bindings.** `never-raises-instances` has `"bound_to": []` and `"status": "unapproved"`, and its note says "Registration only … no drawing rule selected; no carrier adoption or theoretical promotion is asserted". The `week-facts` note was updated to point at the new entry, and its status is still `unapproved`.
- **reproduce.sh.** It adds four lines after the WeekFacts step: the echo, `lake build Obelisk.NeverRaisesInstances`, the echo, and `lake env lean check/NeverRaisesInstancesAxioms.lean`. The script runs under `set -eu` from `theory/proofs/lean`, in the same pattern as every other added module. This is correct. I did not run the whole script.
- **Register check (not attributable to #42).** `claims_register.py check` reports "theory/CLAIMS.jsonl is stale", exit 1, at HEAD. It reports the same on clean archives of 7708f8a and of 7708f8a~1, so the problem predates this work, as RESULTS §7 says. Rebuilding is the head's call.

### Notes (non-blocking)

1. **Errata status is stale again.** The RESULTS header says "the errata of §8 below are uncommitted (the head commits)". §8 says "nothing is committed" and "The errata are uncommitted". They are committed at 280ae5b.
2. **"Review pending" is stale.** The phrase remains in the `never-raises-instances` Origin assumption (claim-map.json and CLAIM-MAP.md, identically) and in the `added_files` ruling for `Obelisk/NeverRaisesInstances.lean`. The review is a52ddd9 plus this recheck. If the text is changed, it must change identically in both files, and check_proofs must be rerun.

### Not rechecked

- The full `reproduce.sh`, including `lake exe cache get` and the cold build.
- The `added_files` "File:" paragraph in CLAIM-MAP.md beyond reading it.
- Commit bc95b42 (#36), whose later-result note cites #42. It is outside this brief.
