# Review: how the inside of the cone reaches an outside cell

Agent-written 2026-11-10 by Starscream (independent reviewer, Sonnet 5.5). No tracker issue (the brief says Will's rules for this work do not use the tracker). Reviewed: working tree on top of HEAD `ce12dcf`, which is NOT a committed version. `InsideToOutside.lean`, `check/InsideToOutsideAxioms.lean`, `CylinderModel`, `SlideLaw`, `StaleFactspace` and `Expressionspace` are untracked, and `Cells.lean` and `Geometry.lean` are modified, so the result depends on files as they stand on disk.

## Verdict: pass with changes

The Lean is sound and says what its docstrings say on Obelisk's own objects. I found no blocking problem in the Lean. The changes are all wording and framing in RESULTS (and a few docstrings). Three claims are stated more strongly than the evidence: "influence", "T7 read literally", and the identification of T6's "edges". None needs new Lean.

## Reproduction

- `lake build Obelisk.InsideToOutside` from `theory/proofs/lean`: "Build completed successfully (8952 jobs)". Warnings are deprecations in other files only.
- `lake env lean check/InsideToOutsideAxioms.lean`: 88 reports, every one `[propext, Classical.choice, Quot.sound]` (counted by parsing the output). Coverage: all 77 theorem/lemma/def names in the file appear in the report, and the other 11 are auto-generated `.eq_1` lemmas. Nothing is missing.
- `sorry`, `admit` (as a tactic), `axiom` and `native_decide` do not occur in the file. The grep hits for "admit" are prose only.
- Existing statements: I did not diff the modified tracked files (`Cells`, `Geometry`, `MoveKinds`, `CellAdmissibility`). This module only imports them, so nothing here weakens a theorem, but the diff in those files is not covered by this review.

## Findings, by severity

None blocking. 1 to 3 should be fixed before RESULTS is relied on. 4 to 9 are smaller.

1. **(Non-blocking, should fix) "Influence" is not established; only exclusion is.** `influence_without_meeting` (InsideToOutside.lean:662) is a conjunction. Its first half, "the cell never enters the cone", is a property of the slide law alone and does not mention F. Its second half, "admitted from some moment on", follows because the slide moves every cell toward the surface whether or not any fact exists. RESULTS' "What works" says "The influence acts across the gap ... the slide brings them into the region". The facts do nothing to the cell here, and RESULTS' own failure 4 says exactly that. T6 says the outside is massively influenced "in a first order way". Only `orientStep`, proved for one step (line 770), changes any motion, and that law is the agent's. Reword the bullet and the theorem name or docstring to "exclusion without contact", and say plainly that T6's "influence on the dynamics" is not shown.

2. **(Non-blocking, should fix) "T7 read literally gives versions no effect" is true by encoding, not a finding.** `factDual` takes `Set Point` and never reads content, so `admittedHeld_iff_of_const` (line 318) is a one-line rewrite once the fact places are equal. The conclusion "versions do nothing if only contents update" was put in by choosing to model facts by place only. Also, T7 is Will's question ("is it that they just occupy the same inner cone cells ... ?"), not a statement. His T8 answer is "definitely cell memory", that is, layering and accumulating inside a cell. The assistant reply he was answering says a claim "comes to occupy a higher constitutive cell", so content moves between places. RESULTS calls this "his T7 wording" and builds fork 1 on it. Fix: quote T8 next to T7, say the encoding makes content invisible by construction (RESULTS notes weights are shown "only to show what contents could do", but not that the failure follows from that choice), and word fork 1 so Will is asked about places, not told his words imply a null result.

3. **(Non-blocking, should fix) The identification of T6's "edges" with a half-space boundary is the agent's reading and is not in the "agent's reading" list.** T6 in context (lines 79 to 105 of the transcript excerpt) is about the outer space and the cone's surface not touching, an asymptote. `edges_never_meet_iff` (line 625) is a clean iff, with hypothesis only `q ∈ cone`, and it quantifies over `p ∈ cone, p.2 < 1`. It shows that a fact's dividing plane stays strictly clear of the cone below A iff the fact is strictly inside. It says nothing about cells or the cone surface meeting. Failure 3 ("T5 with facts on the surface and T6 cannot both hold") depends on this identification and on reading T5's "and indeed the surface" as "facts may sit on the surface". Add both to the agent's-reading list, and soften failure 3 to "under this reading of T6".

4. **(Non-blocking) The Galois claim is correct but thin; say so.** Checked: same pairing and sign. `factDual` uses `pair (fromA q) (fromA p)` with q the fact, p the place, and `0 ≤`. `Interior.exprInterior` (Interior.lean:329) uses `pair (fromA q) (fromA p)` with q the interior place, p the expression, and `0 ≤`. `Opp p q := pair (fromA q) (fromA p) < 0`, so `not_mem_factDual_singleton_iff` is exact. `factDual_singleton_symm` (line 678) is pointwise symmetry through `pair_comm`, as stated. `mem_factDual_iff_subset_exprInterior` (684), `accord_iff` (697) and `mem_interiorResidual_iff` (721) need `F ⊆ cone` where `exprInterior` requires membership in the cone, and they have it. They are quantifier swaps over one symmetric bilinear form. "Clean connection" is fair. It is not a result about activation or the project. The step the module adds is applying "opposes" to fact against cell, and that is in the agent's list. Nothing enters L3, V or the State Law; I grepped the file and none of those is used.

5. **(Non-blocking) The slide-from-facts results need the footing stated.** `slide_eventually_admitted` (568) takes κ < 1, `‖q.1‖ ≤ κ(1−q.2)`, so it admits the apex as a fact. That is harmless (it pairs to zero), but "strictly interior" in the docstring is slightly wider than the hypothesis. `influence_without_meeting` uses the strict `<`, so it is correct. `surfaceFact_never_admits` (609) holds only for rates in `[0,1)`. At rate 1 the cell reaches the surface and is admitted. RESULTS states "[0,1)" in the table, but fork 2 should say the never-meeting depends on that asymptotic condition.

6. **(Non-blocking) Staleness witnesses are structurally thin.** `stale_admitted_current_excludes` (413) takes held version 0 as the empty set, so "admitted by the held version" is `factDual_empty`. That is the same as `admittedHeld_of_admittedCur` with one example. It is a witness inside the cylinder (`twoCellsModel.inWall`), as claimed. Both witnesses go through the one fact `qOpp`. The expected one-directional result follows from `factDual_anti` alone, which RESULTS says openly. No complaint beyond not presenting it as discovery.

7. **(Non-blocking) The picture's numbers check out by hand**, with two wording points. Fact at h = 1/2, 2/5 from the axis, direction π: pairing with a place (x₁ on the direction-0 side, height h) is −(2/5)x₁ + (1/2)(1−h) ≥ 0, so x₁ ≤ (5/4)(1−h). That gives 5/8 at h = 1/2. The wall reaches radius 1 at h = 1/5, so nothing is excluded below. The wall meets the cone only at A. Tilt is 4/5. A cell at 3/4 on the global side is excluded. For the slide, "within 5/8 takes half its departure" holds for `basePlace` (axis distance 3/4, departure 1/4, needs ≤ 1/8) but not for a cell starting at the cylinder wall (departure 1/2, needs 3/4 of it). The picture should say the cell starts at 3/4. "Seen on the far side it is a wider cone" is true only in the vertical section through the fact's direction. The wall is a plane. For a surface fact at 1/2 the wall is x₁ ≤ 1/2 = the surface, as stated.

8. **(Non-blocking) Motion results.** `factDual_tiltDom` (518) is `pair_tiltDom` applied fact by fact, with `TiltDom p p'` meaning p' has at least p's tilt at the same azimuth, which is the stated direction. `slide_run_admits` follows from `admits_of_inward`. Results 1 and 4 are fine. `outerDual_cone` (188) is `exprRegion ∩ cone`, which unfolds to the surface below A, as claimed. "Facts on the axis exclude nothing" is correct only for the slab (`axis_fact_admits`, q.2 ≤ 1), and `negative_axis_fact_excludes` is for weights nobody ruled. No leakage found.

9. **(Non-blocking) Labelling is mostly right.** "Admitted" is used, not "compatible". Every definition is marked ADDED. `orientStep` is labelled the agent's and proved for one step only. The T5, T6, T7 and W-089 quotations are verbatim (checked against transcript lines 535 and 79). No drawings. The lead's reading that "orient about" means membership in the dual is flagged. Nothing is called adopted, verified or original. The module is outside the build root and unlisted in `check_proofs.py`, and RESULTS says so.

## Adversarial check

Bad input tried: a fact off the cone (below the base or outside it). `admits_of_inward` and `factDual_tiltDom` assume only `q.2 ≤ 1`, so they apply to such facts, but the cone-specific results (`cone_subset_factDual`, `accord_iff`, `edges_never_meet_iff`) all demand `F ⊆ cone` or `q ∈ cone` and would not accept it. A reversed-sign weight is caught by `negative_axis_fact_excludes`. A surface fact with rate 1 is excluded by the `[0,1)` hypothesis. I did not find an input that makes a theorem pass falsely.

## What I did not check

- The diff of the modified tracked Lean files (`Cells`, `Geometry`, `MoveKinds`, `CellAdmissibility`) for weakened theorems.
- Proofs inside `SlideLaw`, `CylinderModel`, `StaleFactspace` and `Expressionspace`, including `FollowsSlide.departure_tendsto_zero`. I relied on their compiling and being axiom-clean through this build.
- Whether the full file's prose headers match RESULTS line for line beyond the items above, and `check_proofs.py` / `reproduce.sh` integration.
- Anything about meaning (whether the dual is what Will means by "project"). That is his decision.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The untracked working tree over `ce12dcf`. The fixes are in `RESULTS.md` ("Revised after review … findings 1 to 4 applied") and in `InsideToOutside.lean`, first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. "Influence" not shown | closed | The theorem is renamed `exclusion_without_contact` (line 744), and `influence_without_meeting` has 0 hits. RESULTS line 55 says: "T6's influence on the dynamics 'in a first order way' is **not** shown". |
| 2. T7 versions null by encoding | closed | RESULTS lines 60 and 80 quote T8 beside T7, and fork 1 now asks about places. |
| 3. "Edges" is the agent's reading | closed | It is in the agent's-reading list. Line 55 and fork 2 say "Under the agent's reading of T6's 'edges'", and line 62 says "Under these two readings". |
| 4. Galois connection "thin" | **not closed** (low) | RESULTS said findings 1 to 4 were applied, but the "What works" first bullet (line 52) still reads "The two sides connect cleanly … This is the connection to state plainly". It does not say the connection is thin. Since W-091 the pairing it rests on is archived (the seal's `PROVED-SUMMARY.md`: "Rests on the angle test"). Fix, as a dated note on that bullet: "The connection is a swap of quantifiers over one symmetric bilinear form; it is not a result about activation or the project; since W-091 (2026-11-10) the pairing it uses is archived, so it stands as mathematics only." |
| 5. Footing of the slide results | closed | The `slide_eventually_admitted` docstring now says "within a tilt κ < 1 … (the apex itself is allowed as a fact …)". Fork 2 and row 3 state the [0, 1) condition. |
| 6. Thin staleness witnesses | closed | Row: "Thin by construction: the old version is the empty set, and both witnesses use the one fact `qOpp`". |
| 7. Picture wording | closed | The picture now says the cell starts 3/4 from the axis, and that the wall is "a plane, not a cone … In the vertical section … it looks like a wider cone". |
| 8, 9 | no action asked | — |

RECHECK: 1 open
