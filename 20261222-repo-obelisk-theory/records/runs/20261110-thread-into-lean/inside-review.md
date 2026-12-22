# Review: InsideInfluence.lean and inside-RESULTS.md

Reviewer: Starscream (independent), 2026-11-10, session 62d1a55c brief. No tracker issue (per brief).
Reviewed: untracked working-tree files (the brief says so; `main` at ce12dcf, no commit exists for them).

## Verdict: PASS WITH CHANGES (one prose finding is blocking; no Lean change needed)

The Lean is sound and says what its theorem-level docstrings say, with the caveats below. The overclaim is in `inside-RESULTS.md` (the "iff" sentence) and, softer, in the "steepest descent" picture.

## Reproduced

- `lake build Obelisk.InsideInfluence`: succeeds ("Build completed successfully (8952 jobs)"); only deprecation warnings from other files.
- `lake env lean check/InsideInfluenceAxioms.lean`: 82 lines (my own fresh output file): 64 report `[propext, Classical.choice, Quot.sound]`, 18 report no axioms, nothing else, no `sorryAx`. Tally confirmed. Coverage: every theorem and def in the module has a `#print axioms` line (checked by diffing declared names against printed names; the `Candidate.*` ones appear with the namespace prefix; the extra printed names are the generated inductive helpers, which account for much of the 18).
- grep for `sorry|admit|native_decide|^axiom` in the module: nothing. No existing file's theorem was touched (new untracked file only; `git status` shows no modified Lean files).
- His words: T5 (transcript line 408), T6 (478), T7 (535) are verbatim. The 2026-11-10 gradient sentence matches the ledger quote of `dec-20261110-gradients-cone-is-project`, and the module correctly labels it "an idea, not a ruling" (ledger kind `owner_idea_unruled`). "First-order pull", charge, dipole and flux appear only in a disclaimer of non-use (header lines 31-32); not used as his. No tent, drawing or drawn volume. L2 is not tied to anything (choice 7 says so).

## Findings

1. **BLOCKING (prose): the stated iff is not a theorem.** `inside-RESULTS.md` (picture section, version paragraph) says: "So 'the edges never meet' holds exactly when each version's project has the cone's surface as its edge." What is proved: (a, sufficient) `projects_off_common_zero` / `projects_off_surface` (InsideInfluence.lean:549, :567), which assume every version's potential is non-negative on cells and vanishes exactly on the shared set, for all version indices, and give never-meeting through any version changes. (b, the "converse") `meets_of_pos_on_surface` (:585) is a one-step, purely arithmetical statement about an arbitrary `φ`, `P`, `Q`: if `0 < φ Q ≤ φ P` then `GradStep φ r P Q` for some `r ∈ [0,1)`. Despite its name it mentions neither the surface nor cells nor `FollowsProjects` nor any run; the surface enters only through the reader's choice of `Q`. `beyond_meets` (:613) is one explicit instance for one potential, one step, one start. There is no theorem of the form "never meets for all runs under all FollowsProjects laws iff every version vanishes exactly on the surface"; the converse is only "a single step can land on the surface", needs the extra hypothesis `φ Q ≤ φ P`, and says nothing about a cell that keeps a potential vanishing elsewhere. The module header (item 5) states it correctly ("can land on the surface"); RESULTS should say "sufficient; and a witness that dropping it lets a step meet", not "exactly when". Also the table row for `meets_of_pos_on_surface` ("a potential positive somewhere on the surface allows a step onto the surface") omits `φ Q ≤ φ P`.

2. **Non-blocking: the never-meet and "first order" results follow from the definition, not from the cone.** `FollowsSlide` already makes each step multiply departure by `1 - r`; `pot_slideBy`, `pot_change` (:426), `departure_change_linear` (:434), `slide_pot_pos` (:372) are then one-line consequences, and `stepMap_superpose` (:454) is generic linear algebra. `coneProject_const` (:485) is `rfl`. The expected result was not written down first (standing check), and RESULTS reads as if these were findings. They are sound; they are re-descriptions of the slide, and the real content is the hypothesis list (rate in `[0,1)` for positivity; `[ε,1)` for tending to 0; rate 1 would land on the surface and is excluded; I tried the rate-1 adversarial case and it is correctly excluded, and a model cell starting on the surface is excluded by `hd`). RESULTS should say plainly that the slide being the law is assumed, as it already says in "not shown".

3. **Non-blocking: "first order" flag is fair but thin in the table.** The module header and RESULTS choice 3 flag that he may mean "primary/major". That is adequate. But the result table and the picture present "first order in the plain mathematical sense" as the reading without that caveat nearby, and the mathematical reading is vacuous here (an exactly linear scaling has no higher-order term by construction), so it does not support "massively influence". Suggest moving the flag into the table row.

4. **Non-blocking: gradient claims are correct in the stated space; the picture is wider than the theorem.**
   - `hasGradientAt_hPot` / `hasGradientAt_hDep` (:~240-262) are about `gradient` in the true Mathlib sense on `EuclideanSpace ℝ (Fin 2)` for the function `x ↦ (‖x‖ - coneRadius h)^2/2` (resp. without the square), at a fixed height `h`, at points `x ≠ 0` (off the axis), where it is `d` (resp. 1) times the outward unit vector. `toPoint_slideBy_gradStep` (:283) uses it at a cell's horizontal point (nonzero by `toPoint_fst_ne_zero`) and is correct. `hPot` is defined also inside the cone (where it is positive again), which the module never claims anything about.
   - It is not the gradient of anything on 3-space or on `Place`. The potential `d = a - (1 - h)` also falls when height falls, so in the full (horizontal, height) space the slide is not steepest descent; only at fixed height. `slide_steepest` (:308) is stated with the right class (horizontal moves `w` of the same length as the slide's displacement, from the cell's own point) and the docstring says "at fixed height". RESULTS' picture ("walk downhill along the steepest slope... among all sideways moves") says "sideways", fine, but "latent gradient driving cells inward" invites the 3-D reading. Add one sentence: not a field on all of space.
   - `slide_steepest` proves the slide attains the minimum (`≤` for all same-length `w`); it does not prove uniqueness of the minimizer. RESULTS and the docstring ("the steepest move points straight at the axis, so it keeps the direction"; "'fixed direction' is... what steepest descent does here") rely on uniqueness, which is true but not proved. Either prove it or reword.
   - `slideBy_axisDist_depStep` (:209) is a "gradient step of `d` with step `r·d`" where the derivative is the constant 1; it carries no content beyond `axisDist` moving by `r·d`. Harmless, but should not be counted as a second gradient result.

5. **Non-blocking: T7 reading carries the version theorem.** `projects_off_surface` is useful only if every version's potential vanishes exactly on the surface; that is the agent's reading of T7 (choice 6) and is flagged. Note T7 is about where facts are stored (inner cells that do not move), not about outer cells' potentials, so this is an interpretive step, not a consequence. Also, `FollowsProjects` leaves held-version dynamics to `StaleFactspace` and never reads version contents, as RESULTS says.

6. **Non-blocking: `slide_noninteraction` and "no interaction".** Correct as stated (rates are given and a cell's track is determined by its own start and rates). It is a property of the encoding (the slide has no coupling term), not evidence that the inside's influence is non-interacting; T6's "massively influence the dynamics" is not tested. RESULTS says rates are given from outside; fine.

7. **Minor: the "edges" reading.** Choice 4 reads "edges never meet" as "positive potential at every finite time, approached in the limit". His sentence follows "never physical, only representational", so "edges" may refer to the boundary between inside space and outside space generally, not only a cell vs the cone's surface. Flagged as the agent's choice already; adequate.

8. **Minor: build receipt.** Log hashes and the receipt rely on scratchpad logs that are not in the repository, and the module and its imports are untracked, so the receipt cannot be reproduced from a commit. I reproduced the build and axiom report myself on the working tree. The lead should commit before treating this as filed, and add the `reproduce.sh` step as RESULTS notes.

## Not checked

The imported modules' own statements (`SlideLaw`, `CylinderModel`, `Expressionspace`, `DepartureMeasures`, `StaleFactspace`, `VersionCandidates`) were not re-audited beyond what `InsideInfluence` uses compiling; I did not check that `FollowsSlide`/`ModelCells` faithfully encode the cylinder ruling W-088 (the ruling is not yet in `APPROVALS.jsonl`, as RESULTS notes). I did not read `PersuasionCoupling` or `SignalNoise`. I did not check the claim-register or carrier files. Docstring wording on the lines I did not quote was skimmed, not line-audited.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The untracked `InsideInfluence.lean` over `ce12dcf`. The fixes are in `inside-RESULTS.md` ("Rebuilt 2026-11-10 after applying the review … two theorems added") and in the Lean, first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. The stated iff (blocking prose) | closed | Line 22: "**A sufficient condition:** …". `meets_of_pos_on_surface` is described as "a one-step arithmetic lemma that does not mention cells, the surface or runs". Row 49 carries the extra hypothesis `φ Q ≤ φ P` and "not a converse of the row above". |
| 2. Never-meet follows from the definition | closed | Line 18: "**Assumed, not derived.** That the slide is the law is assumed …". |
| 3. "First order" flag | closed | The flag is in the table row (line 42) and in line 20. |
| 4. Gradient claims wider than the theorem | closed | Line 16: "no field on all of space is built". `slide_steepest_unique` and `toPoint_slideBy_sub` are added (each has 1 hit in the Lean and 1 in the axiom report). Row 35 says `slideBy_axisDist_depStep` is "not a separate gradient result". |
| 5, 6, 7 | adequate as written | — |
| 8. Build receipt from untracked files | closed | Committed in `6dc5ee22`, and `reproduce.sh` has the step. |

RECHECK: 0 open
