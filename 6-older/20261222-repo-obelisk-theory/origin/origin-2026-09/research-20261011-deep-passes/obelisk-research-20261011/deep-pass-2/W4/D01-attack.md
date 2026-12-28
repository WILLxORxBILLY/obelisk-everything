# W4 attack on D01: the opposition chart and the coupling law

**Status: PROPOSED research audit (pass 2, wave 4). This is not Obelisk theory.** I did not build D01. I read CANON.md in full, then the dossier `W3/D01.md` and `lean-test/Obelisk/Deep2/G3.lean`, and checked them against pass-1 C01 (`deep-pass/W3/C01.md`, `deep-pass/W4/C01-attack.md`).

Scratch Lean: `lean-test/Obelisk/Deep2/D01Attack.lean`. It builds (EXIT_STATUS=0), has 0 sorry, and depends only on propext, Classical.choice and Quot.sound. G3 has no built .olean, and `lake build` is not allowed, so the file restates `carve`, `Couple` and `lor` word for word.

**Verdict: REPAIRABLE. Score after attack: 4.5 / 10.**

The Lean is clean and the mathematics is correct. The problems are novelty and wording:
- The headline coupling law is textbook hyperbolic geometry (the Beltrami–Klein model) under new names.
- The 60° result follows directly from a known characterization of circular-arc families.
- The chart repeats pass 1.

---

## 0. In plain words

- **What is right.** Every Lean theorem builds with no sorry and no extra axioms. I re-ran the check. The coupling test, the √2 quarter-turn threshold and the 60° pairwise claim are all mathematically true. I re-checked 60° by exact endpoint search on 5,549 random pairwise-overlapping families: 0 failures.
- **What is not new.**
  - **The coupling law is known.** Seen from A, the cone's inside is the classical disk picture of hyperbolic geometry (the Beltrami–Klein model). In that picture each expression's carving is a hyperbolic half-plane. Whether two half-planes overlap is decided by the Lorentz product of their "pole" vectors. That rule is the textbook classification of two hyperbolic lines as crossing, parallel or ultraparallel. D01 calls this the "coupling law".
  - **The 60° result is known too.** Arcs that pairwise overlap all share a point whenever no three arcs cover the circle. This is the published characterization of "normal Helly" circular-arc models. Arcs shorter than 120° can never have three covering the circle.
  - **The chart repeats pass 1.** The disk-and-segment picture is pass-1 C01 (W7).
- **A wording error the Lean catches.** The plain sentence "two contents interact exactly when their directions are less than ψ₁ + ψ₂ apart" is false when a content sits on the surface. I proved a counterexample in Lean. The Lean theorem has the right restriction (strictly beyond the surface); the plain text drops it.
- **Ruling risk.** "Opposite poles never interact" reads like a claim that the axes are independent. S49 says the pole placement is "not a claim of independence". 3b also says the pairing makes input *oppose* output at A's level. So "never interact" next to "oppose" will confuse a reader. The result is only that their carvings do not overlap; it should say exactly that.

---

## 1. Ruling conflicts

| # | Item | Severity |
|---|---|---|
| R1 | **S49 / G29 ("a placement, not a claim of independence").** The plain text and §3.2 say "within an axis there is never interaction", "opposite poles never interact" and "four independent pole terms". What is proved is only that the carvings are disjoint, so the ruled IRV adds. "Interact" and "independent" go beyond that. They also clash with 3b's ruled consequence that at A's level input *opposes* output (a pairing fact). Repair: say "their carvings are disjoint; their interior residuals add". | medium |
| R2 | **3b limits (ι is never a reading; no measurement selected, §8/§12).** The table entry "measurement: partially served … any estimator must reproduce …" treats ι as something an application estimates. HY-D01 asks for "an interior proxy … that should track ι". As a labelled HYPOTHESIS this is allowed, but "measurement: partially served" overclaims. ι is computed from mapped places, so no measurement method is touched. Repair: drop the "measurement" row, or say "not served". | low–medium |
| R3 | **A13 / S49 review item 3 (apex reserved).** "Rulings touched" says places are never the apex. Lean's `InBand` admits the apex point (0,1): 0 ≤ 0 and 0 ≤ 0. `irv_four_poles` with a = 0 lets a "pole place" be the apex. It is harmless, because the apex carves nothing, but the claim that A13 is respected is not enforced in Lean. | low |
| R4 | **S48 (agents).** `irv_add_opposed` is about any two sets of points on opposite rays. Calling them "whole agents" adds the S48 attractor structure, which the theorem never uses. Likewise "S48: nesting orders carvings" is just antitonicity, which is already ruled (`exprInterior_anti`). | low |
| — | Driving law, normalization, drawing rule or L2 selected or computed? **No.** The model selects or computes A? **No.** ι kept out of L3/V/State Law? **Yes.** §2 "no additional modeled interior": respected (carvings are subsets of the reference cone defined by the ruled pairing). | none |

## 2. Hidden assumptions not labelled ADDED

1. **The plain coupling sentence needs "strictly beyond the surface".** The dossier's plain line and the JSON "plain" field state the law with no restriction. It fails for ψ = 0: Δθ = 0 < 0 + ψ₂, yet a surface place carves nothing. Proved in `D01Attack.surface_breaks_plain_law`: `pS = (e0,0)` on the surface and `pB = (2e0,0)` beyond it satisfy the Lorentz inequality but do not couple. Lean's `couple_iff_lorentz` carries the strict hypotheses, so the Lean is right and the prose is not.
2. **Exact pole directions.** Antipodal additivity, the quarter-turn law and the four-pole decomposition need contents *exactly* on the pole lines. ADDED item 4 labels this for the four-pole case only, not for T9 or HY-D01(a). In fact antipodal decoupling holds whenever Δθ ≥ ψ₁ + ψ₂, which is the general law; the poles are not special.
3. **Same-direction nesting** (a*_θ in §3.1). This uses chart_iff plus a nested-segments fact that is not in Lean. It is correct (carvings with equal direction nest), but it is unproved and unlabelled.
4. **Points versus expressions.** Every theorem is about `irv` of sets of `Point`s. Nothing is restated for `IRV`/`iota` of a state built through `placesOf` (A10 rays, the Outside type). The bridge is routine but missing.
5. **Lebesgue volume as the measure of the interior residual.** This is ruled in 3b ("vol"), so it is fine. It is noted only because the inclusion–exclusion results depend on it.

## 3. Language

- **"invisible to the interior"** (T14, plain text) and **"Internal motion the interior cannot see"** (§3.3 heading) use perceptual or human verbs (S28 item 5; CANON §0 rule 3). Repair: "leaves the interior residual unchanged".
- **"interact" / "interaction" / "independent"**: see R1. "Interaction" in the physics sense is allowed, but here it collides with S49's ruled caveat.
- "Lorentz length" and "Lorentz pairing" are classical-physics terms and are allowed.
- No "feedback", "who", "someone" or "participants" in theory statements. The HY-D01 system kinds (learning machines, metabolic networks, ecosystems) are application examples and are allowed.

## 4. Triviality and known results (pass 1's main failure, repeated)

**The central identification the dossier misses: the opposition chart is the Beltrami–Klein model of the hyperbolic plane.**
- Write the Lorentz form as ⟨a,b⟩_L = s_a s_b − ⟨x_a, x_b⟩ (D01's κ) and J(x,s) = (−x, s). Then the ruled pairing is ⟨⟨w,p⟩⟩ = ⟨w, Jp⟩_L.
- The ruled 45° cone is the Lorentz (light) cone. The gnomonic chart u = x/s of its inside is the Klein disk.
- An expression beyond the surface is a spacelike vector (the de Sitter / "ultra-ideal" point, outside the disk: |u| = r/s > 1). Its carving is the open hyperbolic half-plane bounded by its **polar chord**. Seg_e is the classical pole–polar construction.
- The "rim ratio" a = s/r = cos ψ is the distance from the centre to the polar chord. In hyperbolic terms a = tanh d, with d the hyperbolic distance from the axis to that geodesic. ψ is the half-angle subtended by the tangents from the pole.
- **The coupling law (T7) is the classical trichotomy for two spacelike vectors.** Their polar lines cross inside the disk when |⟨x,y⟩_L| < ‖x‖‖y‖. They are parallel or ultraparallel otherwise, and then the half-planes are either nested or disjoint by sign. D01's κ < L_pL_q is exactly "crossing or nested". The angle form Δθ < ψ_p + ψ_q is the textbook fact that two Klein half-planes meet exactly when their open ideal arcs overlap.
- So T7, T7′, T8 (rim reduction: half-planes are convex hulls of their ideal arcs; pass-1 `exprInterior_towardA_iff` already made carvings cones with tip at A), T10–T12 (the special case Δθ = 90°) and T16 (the chart) are known mathematics under new names.

**Other items:**
- **H60 (60° pairwise generation)** follows directly from the known characterization (Tucker; Lin–Szwarcfiter; arXiv 1103.3732, 1405.0329): circular-arc models with no three or fewer arcs covering the circle are exactly the normal Helly ones. If every arc is shorter than 120°, three arcs cannot cover the circle, so every pairwise-overlapping subfamily shares a point. The sharp example (three arcs at 120° spacing) is the standard non-Helly triangle. The theory-specific content is only "ψ < 60° ⇔ departure < cone radius at that height", which is one line from a = 1/(1+ρ).
- **T2, T4, T5** are the measure of a union of two sets, positive measure of open sets, and additivity over disjoint finite unions.
- **T9 (antipodal)** is immediate from `carve_contralateral`: carvings lie in opposite open half-planes.
- **T14 (masking, "masked motion is invisible")** is a tautology. `Masked p q` is defined as carve p ⊆ carve q, and the conclusion is `Set.union_eq_right` (shown in D01Attack, example 3).
- **T15** is the ruled antitonicity.
- **The √2 "T15 slant reappears"** is numerology. At a quarter-turn with equal ψ the threshold is ψ > 45°, i.e. a < cos 45° = 1/√2. The 45° here is half of the 90° pole spacing, not the cone's slant. The dossier admits the result depends on the pairing; the T15 link should be dropped.
- **V1 (volume chart) and f(a)** are pass-1 C01 (W7/C6), restated.

**What remains non-trivial and theory-specific:**
1. A full Lean formalization of the converse half of the Lorentz test, with explicit witnesses for both the partial-overlap and nested regimes. This is real formal work, though for a known theorem.
2. The exact pair identity and additivity ⟺ decoupling, packaged for the ruled IRV.
3. The observation that, under the ruled pairing, the ruled interior *is* Klein-model hyperbolic geometry, with each expression a de Sitter point. D01 does not state this. Stated, it would be its most useful contribution, because it imports a whole known toolkit (areas, angles, distances) into the theory with clear provenance.

## 5. Lean audit

- `leancheck.sh Obelisk/Deep2/G3.lean`: **EXIT_STATUS=0**, no errors and no warnings in the output.
- `sorry` count: **0** (grep).
- `#print axioms`: all 26 printed theorems depend only on **[propext, Classical.choice, Quot.sound]**.
- **Statements versus claims:**
  - `couple_iff_lorentz`, `irv_pair_add_iff_lorentz`, `irv_pair_add_inter`, `couple_iff_vol_pos`, `irv_pair_add_iff`, `irv_finset_sum`, `joint_carve_iff_rim`, `irv_add_antipodal`/`irv_add_opposed`, `quarter_couple_iff`, `quarter_couple_iff_ratio`, `irv_four_poles`, the masking trio, `chart_iff` and both models all say what the JSON says.
  - Mismatches: (a) the angle form "Δθ < ψ_p + ψ_q" is not in Lean (it is stated as algebra in the text, which is fine, but it is presented under T7 as if proved); (b) the prose drops the strict hypothesis (§2.1); (c) V1, V2 and H60 are honestly marked not attempted.
- **Satisfiability:**
  - Hypotheses of the main iff are satisfiable: `model_coupled` (both beyond the surface), and my `nested_instance` exercises the nested regime (same direction, axis distances 2 and 6/5) with an explicit rim witness.
  - `model_four_poles` shows four positive pole terms.
  - Nothing is vacuous. One looseness: `InBand` admits the apex (R3).
- **Scratch file** `D01Attack.lean`: `surface_breaks_plain_law` (the counterexample to the unrestricted prose) and `nested_instance`, both with clean axioms.

## 6. Prior art (5 web searches; public literature only)

| Source | Verified | Overlap |
|---|---|---|
| Hyperbolic/de Sitter duality for spacelike vectors: polars of exterior points are hyperbolic lines; for spacelike x, y the polar hyperplanes are secant, parallel or ultraparallel by the Lorentz product, with ⟨x,y⟩ = −‖x‖‖y‖cos∠ in the secant case (arXiv 0712.1877; arXiv 0810.5303; Ratcliffe, *Foundations of Hyperbolic Manifolds*, §3.2, cited via MathWorld) | partly (arXiv statements seen in search results; the Ratcliffe theorem number not confirmed) | **T7, T7′, T10–T12 are this classical trichotomy** applied to J-reflected expression vectors |
| Beltrami–Klein model: points are the open disk, lines are chords, and points outside the disk are poles whose polar is the chord joining the tangent points (Wikipedia "Beltrami–Klein model"; Duke and UChicago course notes) | yes (search results) | **D6–D8 and T16, the opposition chart, segments and arcs**; T8 (half-planes as hulls of ideal arcs) |
| Normal Helly circular-arc graphs: models with no three or fewer arcs covering the circle are exactly the normal Helly ones (arXiv 1103.3732; arXiv 1405.0329; Lin–Szwarcfiter) | yes (search results) | **H60** follows at once (arcs < 120° ⇒ no three cover) |
| Helly circular-arc graphs, Gavril 1974; arXiv 2404.00416 | yes | the 120° triangle is the standard non-Helly example |
| Pass-1 C01 (W7/C6): carved slice = disk cut by ⟨x,u⟩ = −a·s; f(a) = circular segment | yes (local file) | V1, V2 and the "rim ratio" a = cot φ are pass-1 |

## 7. Hypothesis HY-D01

- It is labelled as a hypothesis, has a falsifier and names system kinds, so it passes the form test.
- Its bite depends entirely on an "interior proxy measured independently of the mapping", and nothing in the theory says what that proxy is. As stated it is close to unfalsifiable in practice: a failed test can always be blamed on the proxy. Its clause (c), the 3/2 onset, is pass-1.
- Clause (a) is the general law at Δθ = 180°, so it adds no risk beyond (b).

## 8. Required repairs

1. **State the Klein-model identification explicitly and rewrite §3.6 novelty** (expression = spacelike/de Sitter point; carving = hyperbolic half-plane; coupling = the classical crossing/parallel/ultraparallel trichotomy; a = tanh d). Then retract "coupling law" as a new law and claim only the packaging for the ruled IRV.
2. **Re-label H60** as a corollary of the normal-Helly circular-arc characterization, citing it. The new content is the one-line translation ψ < 60° ⇔ departure < cone radius.
3. **Add "strictly beyond the surface" to every plain statement of the coupling law** (dossier §0, T7 prose, JSON "plain").
4. **Replace "interact / never interact / independent pole terms"** with "carvings overlap / are disjoint; interior residuals add" to keep S49's "no independence" ruling and avoid the clash with 3b's ruled "input opposes output".
5. **Replace "invisible" and "cannot see"** with "leaves the interior residual unchanged" (S28 item 5).
6. **Drop "the T15 slant reappears".** The √2 is 1/cos 45° from half the quarter-turn spacing.
7. **Mark T9, T14 and T15 as immediate corollaries** (contralateral half-planes; the definition of Masked; ruled antitonicity), not as results.
8. **Remove "measurement: partially served"**, or reword it as "not served; ι stays computed, never measured".
9. Optional: restate the key iffs for `IRV`/`iota` of states via `placesOf`, and exclude the apex from `InBand`.

## 9. Score

| Test (CANON §1) | Result |
|---|---|
| Fits | yes, after wording repairs R1 and R2 |
| Moves the theory | modestly: an exact, formal computation tool for the ruled interior; no open item is closed beyond "the interior" being made computable |
| General | yes, after the language repairs |
| Testable | weakly (proxy-dependent) |
| New | **largely fails**: classical hyperbolic geometry plus known circular-arc Helly theory, and the pass-1 chart |

**4.5 / 10.**
- What earns it: a sound, sorry-free Lean formalization of a two-sided law with explicit witnesses, which other finalists use (D04, D05, D10).
- What costs it: the novelty claim. The construction is the Beltrami–Klein model, which is the very failure CANON 3c warns about.
- The cleanest salvage is to say openly that "the ruled interior is the Klein hyperbolic plane and expressions are its de Sitter poles". Recast that way it is an honest bridge that imports a known toolkit with provenance, not a new law.
