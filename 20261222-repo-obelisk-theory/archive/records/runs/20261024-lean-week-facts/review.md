# Review: tracker #23, Lean statements of this week's candidate-rule facts

Reviewer: starscream. Date: 2026-10-24. Owner: alpha-trion. Brief: the lead session "Obelisk main takeover".
Checkout: worktree `.claude/worktrees/lean-week-facts-577842`, branch `claude/lean-week-facts-577842`, tip `5bd1952` (Lean commit `aea14e6`, record commit `5bd1952`), base `e482549`. The worktree was clean at the tip. I edited nothing except this file and did not commit. My adversarial Lean snippet lives in the session scratchpad, not in the repo.

Labels: **required** means the erratum must be applied before merge. **Advisory** means no change is required.

## Verdict: pass with changes

The build is clean and I reproduced it myself. Every declaration reports only the three kernel axioms. The diff adds no `sorry`, `admit` or `axiom` and edits no existing Lean file. All five proved items say what the corrected prose claims, and I found no statement that is vacuous or stronger than its proof. The one required change is a wording fix. The docstring of `mem_ray_of_starConvex`, and the RESULTS sentence that repeats it, credit the theorem with two consequences it does not state. The remaining findings are advisory.

## What I reproduced

1. **Build.** From `theory/proofs/lean/` with `export PATH="$HOME/.elan/bin:$PATH"`, I ran `lake build Obelisk.WeekFacts`. The final line was `Build completed successfully (8936 jobs).` The only warnings are the existing deprecation warnings in `Cells.lean`. Lake can reuse a cached olean, so I also elaborated the source directly with `lake env lean Obelisk/WeekFacts.lean`. That ran in 22 s, exited 0, and printed no errors or warnings.
2. **Axiom report.** `lake env lean check/WeekFactsAxioms.lean` exited 0 and printed 50 lines. All 50 say `depends on axioms: [propext, Classical.choice, Quot.sound]`, and no line says anything else. My output is byte-identical to the recorded `week-facts-axioms-report.txt`. Its sha256 is `a840f879…1581`, as RESULTS states. The `build.log` sha256 `e611bc5f…6ca6` also matches.
3. **Coverage of the check file.** I listed every top-level `theorem`, `lemma` and `def` in `WeekFacts.lean` (50) and every name in `check/WeekFactsAxioms.lean` (50). The two lists are identical, and the printed report covers the same 50 names.
4. **Forbidden tokens.** `grep -nE "sorry|admit|axiom|sorryAx"` on `WeekFacts.lean` finds nothing. On the added lines of the whole diff, it finds only prose in RESULTS and brief.md that says "sorry-free" or "no sorry".
5. **Diff scope.** `git diff e482549..5bd1952 --stat` shows only the two new Lean files, the four lines appended to `reproduce.sh` (which build the module and run its check, after the CellRules step) and the run record. No existing theorem or hypothesis was touched.
6. **Adversarial and non-vacuity checks** (a scratch file that imports `Obelisk.WeekFacts`; it compiles with exit 0):
   - For the floating cell `(2,0,0.5)`, the point straight above it at height 0.9 is **not** in `sweep`. Neither is the far-side floor point `(−3,0,0)`. So the encoding does not accept everything, and it does not hang upward.
   - Every hypothesis of `not_convex_cone_union_Sec` holds for #10's cell `(0.25,0,0.875)`, so item 4 is not vacuous.
   - `lpair (fromA c) (fromA p) = (1 − c.2)(1 − p.2) − ⟪c.1, p.1⟫` holds by `rfl`. That is η = t_c t_p − x_c·x_p with t the depth below A, as #19 defines it.

## Statement-by-statement check

- **Encodings.** `vcone = {v | ‖v.1‖ ≤ −v.2}` is C, the directions within 45° of straight down (height is `.2`, so down means negative). `sweep` is written through the points `towardA t p` of the segment, and `sweep_eq` proves `sweep p = (segment ℝ apexPt p + vcone) ∩ slab`. That is W_M(p) = ([A,p] + C) ∩ Σ, with Mathlib's own `segment` and pointwise sum. `lpair` matches η (see above). `exprInteriorL` is `exprInterior` with `lpair` in place of `pair` and the same argument order. `exprInterior` is the adopted I(σ) (CURRENT-POSITION, interior section), and `irv` is the adopted IRV.
- **Item 1 (#19 T1).** Star-shapedness is proved for the tent, the sector and the sweep, and for `unionRule` with each of them. The sector instance uses `unionRule Sec`, not `secW` or `drawn sectorCl`. That is true for every X, and by `drawn_sector_eq` it equals the drawn sector region when X ⊆ slab. The restriction is real: for a cell outside the slab, `secW` adds the bare point, and the drawn region is then not star-shaped. RESULTS states this correctly. See finding 2. The polar volume formula is honestly reported as not stated.
- **Item 2 (#17 F1, F4 ⇐).** `straightDown_of_vertical` states only the ⇐ half. No theorem states the converse. `mem_sweep_below` allows any height in [0, h_p] and does not require the lowered cell to stay outside K, so it is more general than the packet. `sweep_straightDown` and `volume_sweep_straightDown` prove F1 for any other cells `Y`. One hypothesis, `hc` (regions of points in the cone stay in the cone), is not in the packet's wording. See finding 3.
- **Item 3 (#18 T2(c)).** `Sec_isGreatest` carries both the fan condition (`W ⊆ Cdir {p}`) and the distance condition, as review F1 on #18 requires. The proof is definitional, as it is in the prose. `ball_not_subset_Sec` correctly shows that the distance condition alone is not enough.
- **Item 4 (#18 T3, near half).** `shadowOf_not_subset_Sec` needs no slab hypothesis. `shadowOf_subset_Sec_iff` combines it with the existing far half. `not_convex_cone_union_Sec` adds `p ∉ cone`, which is necessary: for p in K, Sec p ⊆ K and the union is K, which is convex. RESULTS discloses the added hypothesis and the reason for it.
- **Item 5 (#19 T3).** The pairing identity, the interior as a preimage, the carved region as a mirror image, and IRV equality for every configuration are all present. The volume step uses det = 1 of the linear reflection. This matches the corrected wording: the theorems say only that no IRV number differs, and nothing in them adopts η.
- **Item 6 (#17 F2).** This is a comment only, with no theorem and no `sorry`. The closed form it cites (`t·E(r/t)`, with derivative −arccos(t/r)) agrees with the packet's −arccos(1/R) for R = r/t.

## Findings

1. **Required: `mem_ray_of_starConvex` is credited with more than it states.** The docstring (WeekFacts.lean lines 160–162) says: "So the region is determined by its reach in each direction (`sup {ρ | A + ρ • u ∈ S}`), and a union's reach is the largest of the reaches." RESULTS item 1 repeats this: "so it is fixed by its reach in each direction, and a union's reach is the largest reach". The theorem proves only the initial-segment property along each ray. It does not say that S equals {A + ρu : 0 ≤ ρ ≤ reach}; that also depends on whether the sup is attained, which needs closedness and is not proved here. No Lean statement says anything about the reach of a union. Both facts are elementary, but the record should not present them as checked by the build.
   **Erratum.** In the docstring, replace "So the region is determined … largest of the reaches." with "(Not stated in Lean: that S is recovered from its reach, which needs S closed along the ray, and that a union's reach is the largest reach.)" In RESULTS item 1, replace "so it is fixed by its reach in each direction, and a union's reach is the largest reach" with "the recovery of S from its reach, and the union-is-max rule, are prose consequences and are not stated in Lean". Then rerun the build and the axiom report. The change is to a comment, so the report should not change.

2. **Advisory: the sector instance is not tied to the drawn operator in Lean.** `starConvex_unionRule_Sec` is about `unionRule Sec X`, with no slab hypothesis, while the prose claim is about the drawn region. The bridge, `drawn_sector_eq`, exists but is not composed with it. **Suggested addition:** `theorem starConvex_drawn_sectorCl {X : Set Point} (hX : X ⊆ slab) : StarConvex ℝ apexPt (drawn sectorCl X) := by rw [drawn_sector_eq hX]; exact starConvex_unionRule_Sec X`, and likewise `drawn shadowCl X` via `drawn_shadow_eq_unionRule`. Add both to the check file. If this is not done, the current RESULTS wording is accurate and can stay.

3. **Advisory: item 2's added hypothesis `hc` is not disclosed.** `straightDown_of_vertical` assumes `hW` (heredity relative to the cone) and also `hc : ∀ q ∈ cone, W q ⊆ cone`. Neither appears in #17 F4's wording ("for a hereditary union rule"), and RESULTS does not mention `hc`. `hc` replaces the packet's restriction that the lowered cell stays outside K. It holds for all three candidates, and together with `hW` it makes up two of the three clauses of the existing `ConeHereditary`, so nothing the packet meant is lost. **Erratum for RESULTS item 2:** after "(F4's ⇐: …)", add "The hypotheses are heredity relative to the cone (`hW`) and that a point of the cone draws nothing outside the cone (`hc`), two clauses of `ConeHereditary`; `hc` stands in for the packet's requirement that the lowered cell stay outside the cone."

4. **Advisory: the share ι is not stated as a theorem.** The docstring of `irvL_eq_irv` says "the residual interior volume, hence the accounted share, is the same". Only `irvL P = irv P` is proved. The share version, `irvL P / (π/3) = iotaE P`, is immediate but not stated. Either add a one-line `iotaL_eq_iotaE` or reword to "hence, by dividing by π/3, the accounted share". Also note that the drawing-dependent `IRV`/`iota` (on `dualIn` of a drawn region) are not covered. The adopted IRV is `irv`, so this is a scope note only.

5. **Advisory: the baseline CellRules build is not in the retained log.** RESULTS says `lake build Obelisk.CellRules` gave "Build completed successfully (8935 jobs), 270 s (`baseline-build-tail.log` keeps the tail)". The retained tail contains only the default-target run: "Build completed successfully (8932 jobs).", 266 s. **Erratum:** either append the CellRules tail to `baseline-build-tail.log`, or change the sentence to "`baseline-build-tail.log` keeps the tail of the default-target run only; the CellRules baseline line is from the session transcript".

6. **Advisory: integration bookkeeping.** As with CellRules, `Obelisk.lean` does not import the module, so plain `lake build` skips it, and it is built only through `reproduce.sh`. `claim-map.json` and `CLAIM-MAP.md` are not updated. RESULTS says both are left to the lead, which is the right division of work. The lead should register the module when merging, following the CellRules entry.

7. **Advisory: the item 6 label.** The comment says "conjectured, not proved (in Lean)" for a derivative that #17 proved in prose and the 2026-10-23 review confirmed. The parenthesis and the next sentence make this clear, so a careful reader is not misled. "Proved in prose (#17 F2), not stated in Lean" would say it more plainly.

No adoption language appears anywhere. Every item is marked as a candidate-rule fact, the drawing rule is described as not selected, the tent is called a testing default only, and #20 is excluded. Nothing is called "original" or verified beyond what the build shows, apart from finding 1. Nothing comes from the application side.

## Not checked

- I did not run the full `theory/proofs/reproduce.sh`, including `lake exe cache get` and the earlier modules. I rebuilt only `Obelisk.WeekFacts` on the existing `.lake`, together with its dependencies as Lake judged them.
- I did not do a cold rebuild of Mathlib or of the earlier Obelisk modules. Their oleans were reused.
- I did not re-derive the packets' prose proofs beyond what the Lean statements formalize, or recheck any Monte Carlo or quadrature numbers. Those were reviewed on 2026-10-23.
- I did not check `python -m pytest package/tests`, because no package file changed.
- I did not check the tracker issue state, which is outside the repo.
- I did not judge whether `sweep`'s encoding should be adopted. That is Will's decision, and the build proves only that the encoding is consistent.
