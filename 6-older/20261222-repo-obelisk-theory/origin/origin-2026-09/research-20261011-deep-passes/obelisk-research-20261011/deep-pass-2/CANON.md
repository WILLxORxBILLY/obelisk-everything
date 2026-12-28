# CANON PACKET for deep research PASS 2 (frozen 2026-10-12)

You are one agent in a multi-wave research pass on **Obelisk**, a formal geometric theory of systems and dynamics. The pass has one goal: **a breakthrough** — a new property, object, rule or theorem that fits the current paradigm and takes the theory fundamentally further. Read this whole packet before working. It is the shared ground truth for every agent.

## 0. Non-negotiable rules

1. **Nothing you produce is Obelisk's theory.** Everything is PROPOSED (extensions) or HYPOTHESIS (testable claims) until Will says yes. Will's standing rule: "Do not present your added laws as my theory."
2. **Label every assumption no ruling supplies as ADDED.** Cite rulings by number (S10–S52, G-numbers, §-numbers of the approved text below).
3. **Language must extend to any system in the universe** (S28 item 5). Use geometric terms where optimal; classical physics terms are fine. Never use people, participants, receptors, beliefs, text, corpus, "who", "someone", or human-only verbs in theory statements. **Never use "feedback"** in a theory statement (it borrows the input/output axis words). Literature vocabulary may be quoted as the source's own word and then mapped into theory words.
4. **Prior work is never theory.** §7: an origin in another discipline does not show its laws apply unchanged. S31: compatibility is not entailment; an analytical law added for a construction does not enter the general theory.
5. **The governing dynamics are unselected (S27); no driving law, normalization formula, drawing rule, measurement method or work/energy law is selected.** You may propose one as a candidate, labelled, never as theory.
6. **The model never selects or sets A** (S41). Nothing may compute an A from states, expressions, records or quantities.
7. **Write only inside** `~/exports/obelisk-research-20261011/deep-pass-2/` and Lean files inside `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep2/`. Never write to `~/exports/obelisk-formalization-20261011/`, `~/exports/obelisk-record-*`, `~/Developer/`, or anywhere else. Never contact Hermes or any external service except public web search when your wave allows it.
8. **Web search** (only in waves that allow it): public scientific literature only; never put Obelisk, Canonicle, Hermes or Will in a query. Respect your wave's search quota.
9. **Lean**: Lean 4 v4.34.0 + Mathlib is installed. To check a file run:
   `~/exports/obelisk-research-20261011/deep-pass/tools/leancheck.sh Obelisk/Deep2/<YourFile>.lean`
   (path relative to lean-test; the wrapper allows at most 4 concurrent checks — it may wait for a slot; one check takes ~1 minute). Start your file with `import Obelisk.Deep.Breakthrough` (which imports all approved modules, the research theorems, and the pass-1 interior result, namespace `Obelisk.Deep.Breakthrough`). Never edit any existing .lean file; create only your own file under `Obelisk/Deep2/`. Do not run `lake build` (it would rebuild shared targets). Add `#print axioms <name>` lines for your key theorems; only `propext`, `Classical.choice`, `Quot.sound` are acceptable. `sorry` is allowed only for statements you explicitly report as unproved.

## 1. The bar: what counts as a breakthrough

A candidate must pass all five tests:
1. **Fits:** uses existing primitives, or one new primitive defined geometrically; conflicts with no ruling, or names exactly which ruling it would change and why that is worth it.
2. **Moves the theory:** yields a non-trivial theorem provable in Lean from the current rules + the candidate, OR closes an open item (governing dynamics, stigmergy, internal motion, drawing rule for the state space, the interior and its residual, measurement, cross-axiom frame, receptor scope, the meaning of the 45° angles).
3. **General:** statable for any system (rule 3).
4. **Testable:** implies at least one hypothesis with a stated falsifier and the kind of system where it could be checked.
5. **New:** not a known law relabelled; its nearest prior work is named and where it differs is stated.
Prefer depth over breadth: one object that unlocks several open items beats several cosmetic additions. Trivial restatements, tautologies, and "add a parameter" moves fail test 2.

## 2. The current theory in one screen

| Element | Statement |
|---|---|
| A | A local axiom. It defines a local space; if A changes, the space changes; the model never selects or sets A (S10, S11, S23, S41). |
| L1 | Whether A is operative, 0 or 1, at each moment (§1). |
| Cone | Right circular cone, unit height, base radius 1, 45° sides, the same for every A: {0 ≤ h ≤ 1, axisDist ≤ 1 − h} (G10/S49). The apex is A (S39); no expression sits at the apex (S49, review item 3). |
| Height | True scale from 0 (material end, base) to 1 (A, constitutive end) (G18/S49). |
| Direction | Angle around the axis; true scale; global 0°, output 90°, local 180°, input 270° (G09, G29/S49). Which pole is at 0° is labelling only. |
| Departure | axisDist − (1 − h): distance beyond the cone surface along the content's ray (G09/S49). |
| Content | What occupies the space; fixes the ray (height, direction) (G24/S51). |
| Expression | How content manifests relative to A at a moment: a point on its content's ray, on or beyond the surface (G07/S47; S51). Expression is the fundamental unit the model maps (S13). |
| Agent | A cluster of content whose expressions together form a pattern with a reference state as an attractor: the pattern tends toward that state and returns to it when disturbed. Agents may nest; no smallest unit (G27/S48). |
| State | The expressions present at a moment (G21/S47). |
| State space | Region enclosed by the aggregate expression; contains the cone and every expression point; within 0 ≤ h ≤ 1; finite volume. Drawing rule OPEN (§12; G08/S50). |
| Residual / gap | Residual space = state space minus cone; residual volume = vol(state space) − vol(cone) ≥ 0 (G08/S50). |
| L2 | The expression of the state of the content filling the space (S24); one system-level number in [0,1]; operative ⇒ (0,1]; received per window, never computed by the theory (S19, G03, G14/S44). |
| L3 | n(gap at t′ − gap at t), positive when the gap shrinks; n unselected but n(0)=0, strictly increasing, values in [−1,1] (S20, S27, G11/G12/S45). Will's fixed cylinder (base circle, apex height) is the first CANDIDATE normalization, a chosen cutoff, not theory. |
| V | L2 × L3 (§4). |
| State Law | Window W = (t′, t] inside one invocation; incompatible data flagged first; otherwise exactly one verdict: Absent, Inoperative, Unsigned, or a Reading with V ∈ [−1,1] (S42, S44). |
| Compatibility | Strictly falls with departure, full (1) at zero departure; no formula; not entailment (G24/S51; S31). |
| H1 (Will's hypothesis) | "the surface is an asymptotic limit" (G25/S50); encoded as "the gap is never zero"; used only as a stated hypothesis. |
| Moments | A linear order of moments, nothing more; not a fourth axis (G04/S46). |
| §5 | L2, available capacity, supplied work, required work and change in residual volume are distinct. "Density describes the energy required to reduce a unit of residual space." No laws selected (S30). |
| Open | Governing dynamics; normalization formula; drawing rule; stigmergy; internal motion; measurement; cross-axiom frame; receptor scope (§12); meaning of the 45° angles; **the interior and its residual (new, below)**. |

## 3. Will's newest words (2026-10-11, this research session) — explanation and direction, NOT yet ruled in wording

- "3 ontological things: actual reality, observations of reality, and representations of reality, or the cone. observations (expressions) are outside the cone. that means actual reality must be inside the cone. this makes sense because actual reality cannot be observed directly, only approximated or constructed through some sort of interface or "thin client layer""
- "the language is up for determination."
- "the interior also has residual space. i'm wondering actually what all possible ways to theoretically map the interior space is.. it could be something like the space of resources, or non-natural or artificial things, idk, what is a proper ontology for this?"
- "yeah, the interior with its residual vs the cone's total volume is itself something that needs to be accounted for in the theory. how do we add it?"
Status: Will directs that the interior and its residual (measured against the cone's total volume) be accounted for; HOW is not ruled. This touches A5/G08/S50 (cone ⊆ state space), §2 ("No additional modeled interior is required merely because the reference cone has an interior"), and M21 history ("We have no need to model the interior of the cone"). Note: "observation" already names records (S25/S26: a record is a point-in-time observation of state) — a word collision to avoid.


## 3b. NEW SINCE PASS 1 — RULED 2026-10-12 (Will): the interior, accounted from outside

Pass 1 (33 agents) produced `~/exports/obelisk-research-20261011/deep-pass/BREAKTHROUGH.md`. Will: "okay i want to rule on this now. this was a valid pass and it belongs in the theory formally", then, on the scope question, "this is all right". **RULED, not ratified (option 1)** — being encoded by the formalization session now:
- **Core (theory):** pairing ⟨⟨q,p⟩⟩ := ⟨x_q, x_p⟩ + (1 − h_q)(1 − h_p) (dot product measured from A; height and axis distance in one unit); p, q **oppose** iff ⟨⟨q,p⟩⟩ < 0 (more than a right angle apart at A); **dual interior** I(σ) := {q ∈ cone : ∀ e ∈ config σ, ⟨⟨q, place e⟩⟩ ≥ 0}; **interior residual** IRV(σ) := vol(cone \ I(σ)), share ι := IRV/(π/3) ∈ [0,1]. Theorems: IRV = 0 ⇔ every departure is 0; ray dominance (further out on a ray opposes more); under A10 only each content's outermost expression matters; **two-routes law**: IRV rises only if some content appeared or moved out, falls only if some content ceased or moved in (no drawing rule needed); a certificate (no new direction at A ⇒ IRV did not grow); one expression carves ι ≤ ½, depending only on departure relative to the cone radius at its height.
- **Conditional theorems** (only under a dominance-respecting drawing rule, e.g. the hull or shadow candidates, which stay candidates): the gap obeys the same two routes; gap and IRV move strictly opposite only in mixed windows; gap = 0 ⇔ IRV = 0 ⇔ all departures 0; vol(S Δ Ī) = gap + IRV; H1 ⇔ "IRV never zero".
- **Limits:** ι is never a reading, never enters L3/V/State Law, never called compatibility. The meaning of 45° stays OPEN (self-duality depends on the pairing). A5 unchanged. A10 across moments is now ruled (a content keeps its ray at every moment). The pairing implies at A's own level input opposes output and local opposes global.
- **Will's ontology (explanation, wording open):** reality = interior; representation = the cone surface (the ideal, fully compatible mapping); expression = outside; "record" (= instance = snapshot) = a point-in-time observation of state. A stays at the apex, given from outside, never computed (S41).

## 3c. Pass-1 lessons (read before proposing)

- All 8 pass-1 finalists survived attack only as "repairable", scored 3–5.5/10. The main criticism: **most mathematics was known results under new names** (dual cones, closure operators, convex hulls, Steiner, order theory). Pass 2 must push for results that are *new for the theory and non-trivial*, not re-labellings.
- Pass-1 clusters (do not re-propose them as new; you may build on them): C01 dual interior (WON, ruled); C02 reach/span interior (runner-up; rival on surface-only states); C03 two-number interface; C04 three characterizations of 45°; C05 gap as integral of boundary departures; C06 erasure/two-routes law (WON with C01); C07 state space as shared medium / monotone ratchet; C08 work as a measure on the residual; C09 log-gap, two routes to H1; C10 reference gap and H1 encodings (runner-up); C11 composing readings across windows (forced linear form under a container); C12 internal motion the gap cannot see; C13 residual offset/first directional mode, circulation as swept area; C14 circulation needs locked rays and a handed law. Dossiers: `~/exports/obelisk-research-20261011/deep-pass/W3/*.md`; attacks: `.../deep-pass/W4/*-attack.md`.
- Pending questions for Will (do not answer them for him): Q1 may an agent's reference be a repeating cycle; Q2 height as an absolute scale; the H1 encoding (never zero / liminf 0 / limit 0); drawing rule candidates.
- Lean names now available (namespace `Obelisk.Deep.Breakthrough`, file `lean-test/Obelisk/Deep/Breakthrough.lean`, read it for signatures): `fromA`, `pair` (from Obelisk.Research), `Opp`, `opp_symm`, `dualIn`, `exprInterior`, `irv`, `iotaE`, `IRV`, `iota`, `toPoint`, `dirVec`, `RayDom`, `Dominated`, `pt`, `placesOf`, `ExpressedIn`, `Ceased`, `Appeared`, `Persists`, `Inward`, `Outward`, `ShrinkEvent`, `GrowthEvent`, `OuterLE`, `Outermost`, `carvedCore`, `towardA`, `mirror`, `drawn`, `gapOf`, `Encloses`, `DomResp`, `Cdir` (ClosureOperator), `shadowCl`, `reachCl`, `shadowOf`, `hullSpace`, `shadowSpace`; theorems `irv_eq_zero_iff`, `interior_two_routes`, `interior_growth_routes`, `interior_certificate`, `irv_certificate`, `two_routes`, `residuals_oppose_needs_mixed`, `zero_sets_agree_hull`, `zero_sets_agree_shadow`, `totalGap_hull`, `totalGap_shadow`, `H1_iff_interior_hull`, `H1_iff_interior_shadow`, `carved_single_le_half`, `exprInterior_rayDom`, `exprInterior_outermost`, models `model_strict_shrink`, `model_strict_growth`, `model_surface`.

## 4. What this research session already found (PROPOSED/derived, not theory)

Files in `~/exports/obelisk-research-20261011/`: PRIOR-WORK.md (PW1–PW29), CITATIONS.md, EXTENSIONS.md (E1–E8), HYPOTHESES.md (HY1–HY5), QUESTIONS.md (Q1 pending: may an agent's reference be a repeating cycle?). Read them for depth; do not duplicate them as "new".
Proved in Lean (lean-test/Obelisk/Research.lean, namespace Obelisk.Research):
- `symmDiff_cone_eq_residual`, `residualVolume_eq_symmDiff`, `gap_change_le`: the gap equals vol(S Δ cone) and |gap σ₁ − gap σ₂| ≤ vol(S₁ Δ S₂).
- `hemisphere`, `volume_hemisphere`, `volume_room_eq_hemisphere`, `room_slice_eq_hemisphere_slice`: the room between cone and Will's cylinder has a unit hemisphere's slices; volume 2π/3.
- `roundCone k`, `pair`, `dual`, `dual_roundCone` (dual of slope k is slope 1/k), `selfDual_iff` (self-dual ⇔ k = 1, i.e. 45°), `mem_cone_iff_roundCone`.
- `gap_lower_bound`, `H1_of_lipschitz`: a Lipschitz gap rate law with f(t,0) ≥ 0 keeps a positive gap positive (sufficient condition for H1).
Derived, checked numerically: departure = √2 × distance to the cone extended past the base; via M(x,y,h) = [[1−h+x, y],[y, 1−h−x]], the cone ≅ 2×2 real symmetric PSD matrices with trace ≤ 2, apex ↦ 0, departure = −λ_min(M); departure = (r + h) − 1.
Observations worth attacking: direction (input/output, local/global) plays no role in L3 or the gap's sign; rawChange is additive across chained windows but L3 (through n) is not; the theory's symmetry is rotation about the axis only (labelling of 0°).

## 5. Lean API cheat sheet (namespace `Obelisk`; all modules imported by `import Obelisk.Research`)

- Geometry.lean: `structure Place` (height ∈ [0,1], direction : Real.Angle, axisDist ≥ 0); `coneRadius h = 1 - h`; `Place.Outside` (on/beyond surface, not apex); `Place.departure`; `Place.departure_nonneg`; `Place.not_apex`; `globalDir outputDir localDir inputDir`; `structure Placement` (expresses, place, ray, outside, on_ray); `structure CompatFn` (f, at_zero, anti, pos); `CompatFn.more_compatible`; `Applicable`; `abbrev Point := EuclideanSpace ℝ (Fin 2) × ℝ` (horizontal plane × height; NOTE the product norm is a sup norm — use ‖p.1‖ for horizontal Euclidean distance); `cone`, `cylinder`, `apexPt`, `cone_isClosed`, `cylinder_isClosed`, `cone_subset_cylinder`, `cone_top`; `volume_slices (r) (hr : Continuous r) (hr0)` gives volume of {0 ≤ z ≤ 1, ‖x‖ ≤ r z} = ofReal (∫ z in 0..1, r z ^ 2 * π); `volume_cone = ofReal (π/3)`, `volume_cylinder = ofReal π`, `volume_room = ofReal (2π/3)`.
- Residual.lean: `structure StateSpace` (carrier, measurable, cone_subset, slab, finite); `StateSpace.residual`, `residualVolume` (real), `residualVolume_eq` (= vol residual, ≥ 0), `residualVolume_le_room`, `cylinderNorm`, `cylinderNorm_props`, `change_within_room`.
- Core.lean: `structure Spaces` (space, axiomOf, axiomOf_space), `Spaces.space_injective`, `structure Invocation`, `structure Agents` (cluster, cluster_nonempty, nestedIn, GoalDirected), `structure Configurations` (expresses, moment, config, config_moment), `HasState`, `stateless_of_unexpressed`, `Dynamics M St := (M → St) → Prop`, section-5 types `Capacity SuppliedWork RequiredWork Density`, `H1_SurfaceAsymptoticLimit gap := ∀ s, 0 < gap s`.
- StateLaw.lean: `L2Val := Set.Icc 0 1`; `structure Normalization` (toFun, map_zero, strictMono, bounded); `structure Window M` (start, stop, lt), `Window.Mem`; `structure WindowData M Ax` (W, axiomA, L1, L2 : Option L2Val, gapStart gapStop : Option ℝ, cut); `rawChange`, `L3`, `ReadingDefined`, `Incompatible`, `WellFormed`, `outcome`, `exactly_one`, `L3_pos_iff`, `L3_eq_zero_iff`, `reading_props_wf`, `wellFormed_iff_agree`, `L3_of_accurate`. Coverage.lean: `window_cover`.
Read the actual files in `~/exports/obelisk-research-20261011/lean-test/Obelisk/` for exact signatures before using them.

## 6. Approved formal rules (RULES.md, verbatim)

# Obelisk — rules (draft 1; encoding APPROVED by Will in five items, 2026-10-11, not ratified: see REVIEW.md)

Axioms, definitions, the State Law as a type rule, and the theorems Lean is to prove. Each item cites its source. **R** means the content is fixed by a ruling: S1–S43, the approved text, or Will's answers in this session (GAPS.md, 2026-10-11). **ADDED** means no ruling supplies it. The encoding itself stays PROPOSED until Will approves it.

**In plain words:**
- **Axioms** are what the theory assumes.
- **Definitions** name things built from other things, and add no assumptions.
- **The State Law** is a definition: it computes a verdict for each window. It is not a claim about the world (brief; S42).
- **Target theorems** are what must then follow by logic alone.

Inference rules are those of Lean 4's logic, with classical reasoning. Nothing is added to them.

## A. Axioms

| ID | Axiom | Plain | Source | Basis |
|---|---|---|---|---|
| A1 | `space a = space b → a = b` | Different A, different space. | S10, S11, S23 | R |
| A2 | `axiomOf (space a) = a` | Each space has the A that defines it. | S41 | R |
| A3 | `start W ∈ invSpan (inv W) ∧ stop W ∈ invSpan (inv W)`, and the span is an interval | A window lies inside one invocation. | S42; G06 | R |
| A4 | `∀ W, CutOK W` | Windows are cut at every change of L1. | S42 | R |
| A5 | `cone ⊆ stateSpace σ` | The state space surrounds the cone. | G08 (Will: "difference in volume between the state space and the axiomatic domain space") | R |
| A6 | `e ∈ config σ → place e ∈ stateSpace σ` | The state space contains every expression of the state. | G08 | R |
| A7 | `stateSpace σ ⊆ {p : 0 ≤ height p ≤ 1}` | Nothing lies below the material end or above A. | S40; G08 | R |
| A8 | `vol (stateSpace σ) < ∞` | The gap is finite. | G08 | R (asked as part of Q14) |
| A9 | `e ∈ config (stateAt S s) → exprMoment e = s` | A state holds the expressions present at its moment. | G07, G21 | R |
| A10 | `expresses e = c → height (place e) = (ray c).1 ∧ direction (place e) = (ray c).2` | Content fixes the ray; expressions differ only in departure. | G24 (Q20b) | R |
| A11 | `n 0 = 0 ∧ StrictMono n ∧ ∀ x, −1 ≤ n x ≤ 1`, for every admissible `n` | What any normalization must do. | S20; G11 | R |
| A12 | `compat` strictly decreases in departure, and `departure e = 0 → compat e = 1` | Closer to the surface means more compatible. | G24 (Q20c) | R |
| A13 | `place e` is on or beyond the reference surface and is not the apex (by type) | Expressions lie outside the cone; the apex is reserved for A. | S13; S39; G07; review item 3 (Will 2026-10-11) | R |

**Deliberately not axioms:**
- the input pole's relation to height (S40);
- whether the gap reaches zero (G25);
- H1, stigmergy and internal motion (each is used only as a stated hypothesis);
- any normalization formula, compatibility formula or drawing rule for the state space (§12);
- any driving law (S27);
- any law linking L2 with L3, departure or work (§4, S29, S30).

## B. Definitions

| ID | Definition | Source |
|---|---|---|
| D1 | `cone := {p : 0 ≤ height p ≤ 1 ∧ axisDist p ≤ 1 − height p}`; `apexPt := (0,0,1)`; `baseDisk := cone ∩ {height = 0}`; `refSurface := {axisDist = 1 − height, 0 ≤ height ≤ 1}`; `exterior := univ \ interior cone` | §2; S39; S40; G10 |
| D2 | `height`: a true scale [0,1], 0 = material end, 1 = A. `direction`: an angle, global 0°, output 90°, local 180°, input 270°. `departure p := axisDist p − (1 − height p)` | S15, S39, S40; G09, G18, G29 |
| D3 | `residual σ := stateSpace σ \ cone`; `residualVolume σ := vol (stateSpace σ) − vol cone` | S26; G08 |
| D4 | `OpThroughout W := ∃ a, A(W) = some a ∧ ∀ s ∈ (t′, t], L1 a s`. `OffSomewhere W := ∃ a, A(W) = some a ∧ ∃ s ∈ (t′, t], ¬ L1 a s`. `L2Pos W := ∃ x, L2 W = some x ∧ 0 < x`. `L3Readable W := rawChange W ≠ none` | S42; G05, G16 |
| D5 | `ReadingDefined n W := A(W) ≠ none ∧ OpThroughout W ∧ L2Pos W ∧ L3Readable W` | S42 |
| D6 | `Incompatible W := (OpThroughout W ∧ L2 W = some 0) ∨ (OffSomewhere W ∧ L2Pos W)`; `WellFormed W := ¬ Incompatible W` | S28 item 3; G01; G02 |
| D7 | `rawChange W := gap in the record at t′ − gap in the record at t` (when both are shown); `L3 n W := n <$> rawChange W` | S26, S27; G12, G13, G16 |
| D8 | `V x y := x * y` | §4 |
| D9 | `HasState c s := ∃ e ∈ config (stateAt S s), expresses e = c` | S24; G07 |
| D10 | `Applicable c := ∃ p ∈ exterior, height p = (ray c).1 ∧ direction p = (ray c).2`: the content can be placed on a trajectory in A's space | G24 (Q20c line 5) |

## C. The State Law (type rule)

The State Law is a **total function on well-formed windows**. It is not an axiom about the world.

```
outcome n ⟨W, wf⟩ :=
  match A(W) with
  | none   => absent                                        -- no A fixed
  | some a =>
    if OpThroughout W then
      match L2 W, L3 n W with
      | some x, some y => reading x y (V x y)                -- x > 0 is guaranteed by wf
      | _, _           => unsigned                           -- L2 or L3 evidence missing or unreadable
    else inoperative                                         -- by A4, L1 = 0 throughout W; by wf, L2 is not known positive
```

| Clause | Source |
|---|---|
| The domain is well-formed windows only; an incompatible window gets no verdict and is flagged as contradictory data | G02 |
| absent ⇔ no A fixed | S42 |
| inoperative ⇔ A fixed ∧ L1 = 0 at some moment of W ∧ L2 not known positive | S42; G01 makes the last conjunct automatic under wf |
| unsigned ⇔ A fixed ∧ L1 = 1 throughout W ∧ (L2 or L3 missing or unreadable) | S42 |
| reading ⇔ all four conditions; it carries L2, L3 and V | S42 |
| Only `reading` carries a number | S42; S28 item 2 |

## D. Target theorems (for Lean)

| ID | Statement | Plain | Source | Needs |
|---|---|---|---|---|
| T1 | For well-formed W, exactly one of reading / absent / inoperative / unsigned holds, and it matches S42's wording clause by clause | Every window with consistent data gets exactly one verdict. | S42; G01, G02 | A4 |
| T2 | `(outcome n W).number ≠ none ↔ ReadingDefined n W` | Only a reading has a number. | S42 | — |
| T3 | `ReadingDefined → −1 ≤ V ≤ 1` | V's bound. | S42 | G03 (L2 ≤ 1) |
| T4 | `ReadingDefined → (V = 0 ↔ L3 = 0) ∧ (0 < V ↔ 0 < L3) ∧ (V < 0 ↔ L3 < 0)` | V has L3's sign; zero iff zero. | S42 | L2 > 0 |
| T5 | `L3 n W = some 0 ↔ rawChange W = some 0` | L3 is 0 exactly at zero net change. | §4; G11 | A11 |
| T6 | `L3 n W = some y → (0 < y ↔ gap shrank)` | Positive means the gap shrank. | G12 | A11 |
| T7 | If A is fixed and L2 is known: `WellFormed W ↔ (L1 = 1 on W ↔ L2 > 0)` | L1 and L2 must agree. | S28; G01 | A4 |
| T8 | A is constant on every window | A cannot change within a window. | S42; G06 | A3 |
| T9 | `residualVolume σ ≥ 0` and `residualVolume σ = vol (residual σ)` | The gap is a genuine volume. | G08, G25 | A5, A8 |
| T10 | `vol cone = π/3`; the cylinder room is `2π/3`; the candidate `n x = x / (2π/3)` satisfies A11 on gaps within the cylinder | Will's cylinder candidate works. | G10, G11 | Mathlib volume |
| T11 | If the records are accurate, `L3 n W = n (true gap at t′ − true gap at t)` | Faithful records give the true L3. | G13 | — |
| T12 | `departure e₁ < departure e₂ → compat e₁ > compat e₂` | More departure means less compatibility. | G24 | A12 |
| T13 | There is a model where input-direction expressions occur at every height | No necessary input lean (consistency). | S40 | a model |
| T14 | The axioms have a model, with nonempty windows, a reading, and each of the three reports | The theory is not vacuous. | — | a model |
| T15 | The apex angle is 90° and the slant is √2 | Facts behind Will's open remark. | G10 remark | — |
| T16 | If L1 switches finitely often in each bounded stretch, the cut windows cover every moment | The conditional coverage theorem. | G28 | added condition, stated |
| T17 | Every result that uses H1, stigmergy or internal motion states it as a hypothesis | Hypotheses stay labelled (§6). | S31; G25 | by construction |


## 7. Approved theory text (CURRENT-POSITION.md §1–§12, verbatim)

## 1. The reference that makes a mapping meaningful

Obelisk is a formal geometric representation. It represents a local space defined with respect to an operative axiom. The axiom is not a parameter that the model adjusts inside an otherwise unchanged mapping. The model does not select the axiom. [C01–C03]

The axiom is deterministic and invariant with respect to the space it defines. If the axiom under operative observation changes, so too does the interior space, definitionally. Holding an axiom as operatively constant (L1 = 1) while varying the edges of the local domain space would either invalidate that application of the model or reveal that the operatively constant and observed axiom was not actually operative. [C01; S23]

L1 concerns whether that axiom is operative with respect to the mapped space. If it is not operative, the model turns it off rather than modifying it to preserve the mapping. An axiom’s identity, its identification, and its operation should not be collapsed into one observation. The record does not supply an automatic identification or operativity detector. [C02]

- an invocation is one use of the model on one A's space over a stretch of moments. It names that A, or none (Absent). [S44]

## 2. What the formal representation contains

Expression is the fundamental unit in the geometric space being filled outside the theoretical cone. The term is deliberately broader than verbal expression. Expression is preferred to content because it suggests a state rather than a unit of matter (S14). [C03]

Content occupies the space through its expressions. An expression is how content manifests relative to A at a moment, located at a point outside the cone, with coordinates on the three axes. [S47]

- expressions may sit exactly on the surface, except at the apex, which is A itself and reserved for A. [S49]

An instance is a point-in-time observation of state. [S25–S26]

A state is the set of expressions present at its moment. Agents, L1 and L2 are not inside a single state. Whether agents persist across moments is empirical. [S47]

The general theory uses moments in order and nothing more; each application chooses continuous or step-by-step. Moments are not a fourth axis. [S46]

- an agent is a cluster of content whose expressions together form a pattern with a reference state as an attractor: the pattern tends toward that state and returns to it when disturbed. [S48]

Agents may contain smaller agents. The theory names no smallest unit of content. [S48]

The formal mapping concerns coordinates across three axes:

- **material/constitutive**;
- **local/global**;
- **input/output**.

The input pole does not necessarily lean toward constitutive. [S40]

These are the primitive pairs. Other descriptions remain in their histories with their original status. They are not automatically exact synonyms or additional axes. [C04]

- direction around the axis gives the local/global and input/output mix. Distance beyond the cone's surface is the expression's departure. [S49]

- direction and departure are true scales too. The poles sit a quarter-turn apart: global 0°, output 90°, local 180°, input 270°. This is a placement, not a claim of independence. [S49]

Height is the continuum between materiality and constitutiveness. [S15; S39]

The apex is A. [M31, primitive reading of 2026-10-01; S39]

Height runs from material at the base toward constitutive at the apex. A is the constitutive end. [S40]

- height is a true scale from 0 (material end) to 1 (A); equal steps are equal amounts. Where expressions land on it is the application's mapping. [S49]

Content fixes the ray (height and direction); its expressions differ only in departure along it. Departure measures compatibility: zero departure is full, and greater departure is lower. Content is compatible with A when it can be placed in A's space at all. [S51]

The formal model and its applications must remain distinguishable. An application may translate the primitive language into its domain's vocabulary. Such translations do not narrow the general model. “Which phenomena?” is the empirical question. It is not answered merely by choosing a helpful domain vocabulary. [C03, C17]

The cone and its interior are theoretical reference geometry. The observed aggregate expression is distinct from that reference. The record specifies a right-cone reference and distinguishes it from later enclosing or diagnostic shapes. No additional modeled interior is required merely because the reference cone has an interior. [C05]

- the cone has unit height, base radius 1 and 45° sides, the same for every A. [S49]

- the residual space is the state space minus the cone. The residual volume is volume(state space) − volume(cone). The state space surrounds the cone and the state's expressions, stays between base and apex levels, and has finite volume. Its drawing rule stays open (§12). [S50]

The early account treats the reference surface as theoretical and approachable, rather than a completion that must actually occur. The record does not establish that every trajectory approaches it. Nor does it equate a lack of feasible improvement with reaching the reference surface. Historical geometric constructions retain their own premises and limits. [C05, C13]

- no rule on whether the gap reaches zero. H1 (hypothesis): "the surface is an asymptotic limit." [S50]

## 3. Activation is not result

**L2 represents the expression of the state of the content filling the space. The content, if not expressed, is stateless.** [S24]

The earlier approved explanation is: “L2 is how strongly the system takes A as its reference.” Activation is L2's magnitude. High activation can occur without work output and with negative L3. The earlier state language and the later expression/state clarification remain linked source history, not competing definitions introduced by this draft. This last relation is editorial interpretation; it is not a claimed mathematical equivalence. [C07; S34; `L2-SOURCE-CHECK/FINDING.md`]

L2 therefore does not mean correctness or achieved progress. A system can be highly activated with positive, zero, or negative L3. Evidence of activation remains an empirical matter, declared by each application. [C07, C12; S34]

**L2 itself is the system-level scalar.** S19 closes the earlier scalar-versus-pattern question. Detailed activation patterns, distributions, associations, and histories remain separate evidence or application state. Different patterns can produce the same L2. Those differences can matter to explanation without becoming another definition of L2. [C08]

The definition names no measured population (S28 item 3). Each application declares its measurement, weighting, aggregation, and calibration. Older measurement constructions remain application history. Known zero and missing evidence are not interchangeable. A sampled statistic that does not satisfy the declared system-level conditions must not be repaired by inventing observations. [C09, C23; S28, S34]

- known L2 lies in [0, 1]; while A is operative, 0 < L2 ≤ 1. [S44]

- the theory receives L2 as one value per window, or missing, and never computes it. [S44]

Agents are where an application may break L2 down and measure it; L2 is never computed from agents in the theory. [S48]

## 4. Signed change and the product

**L3 is the normalized signed change in residual volume. The governing dynamics are a separate object: the law that drives that change.**

Formal L3 is bounded to `[-1,1]`. Raw signed change supplies the measurement. An explicit normalization produces L3. No normalization formula, units convention, calibration, or particular driving law is selected here.

- if the gap has shrunk, L3 is positive. L3(W) = n(gap at t′ − gap at t). [S45]

- every normalization gives 0 for no change, rises strictly, and stays in [−1, 1]. No formula is selected. [S45]

The product is:

`V = L2 × L3`

The State Law governs whether a reading is defined. A reading represents state over a window. A single record is an instance, also called a snapshot. It is not a reading.

The general theory uses moments in order and nothing more; each application chooses continuous or step-by-step. Moments are not a fourth axis. [S46]

- a known positive L2 means the window's A is operative. With S28: wherever L2 is known, L1 = 1 exactly when L2 > 0.

- an incompatible pairing (L1 = 1 with known L2 = 0, or L1 = 0 with known L2 > 0) is contradictory data. It gets no verdict and is flagged; this is checked first.

- known L2 lies in [0, 1]; while A is operative, 0 < L2 ≤ 1.

- W = (t′, t] as written. The conditions hold after t′ up to and including t, and the record at t′ supplies only the starting gap.

- an invocation is one use of the model on one A's space over a stretch of moments. It names that A, or none (Absent).

- L3 is read from what the two records show; record accuracy is each application's measurement matter.

- the theory receives L2 as one value per window, or missing, and never computes it.

- L3 is read from the record at the start and the record at the end of the window only.

[S44]

**State Law**

Let W = (t′, t] be a window. A window lies inside one invocation.

Reading(W) is defined **if and only if** all four conditions hold:

1. A is fixed over W.
2. L1 = 1 throughout W.
3. L2(W) is known and positive.
4. L3(W) is readable from records at t′ and t.

If defined: V(W) = L2(W) · L3(W) ∈ [−1, 1], and V(W) = 0 ⇔ L3(W) = 0.

Otherwise there is no number. The report is:

- **Absent:** no A fixed.
- **Inoperative:** A fixed; L1 = 0 at some time in W; L2(W) not known to be positive.
- **Unsigned:** A fixed; L1 = 1 throughout W; L2 or L3 evidence missing or unreadable, including fewer than two records.

Windows are cut at every change of L1, so L1 is constant on every window.

[S28; S41; S42]

No reading without a fixed A, L1 = 1, L2 > 0, and a readable change between two records. Known L2 = 0 with L1 = 1 is an incompatible pairing, not a reading.

Zero net change is a valid reading. With positive L2, a measured V of zero corresponds to L3 of zero. It does not establish that no dynamics occurred. Absence has no number. Missing evidence, inoperation, and measured zero remain distinct.

The product does not specify the law that drives the change. Nor does it replace the geometric representation. Separate quantities need not be causally or statistically independent. A relation between L2 and L3 needs its stated assumptions; the product alone does not supply them.

[S29]

## 5. Work, energy, and residual

L2, available capacity, supplied work, required work, and change in residual volume are distinct quantities. The same change in residual volume can require different work. A reduction in the work required does not, by itself, reduce the residual volume.

Density describes the energy required to reduce a unit of residual space. This does not by itself select an energy unit, an aggregation rule, or a law that drives the change. Mathematical constructions that connect L2, work, and geometric change retain their stated assumptions.

Geometric residual and hypotheses about its forms remain distinct but linked. The geometry alone does not establish exhaustion, inactivity, shock, or another cause. A proposed cause does not redefine the geometry.

The earlier blister, boyle, bruise, and bomb discussion proposes forms associated with exhaustion near a boundary, inactivity and atrophy, shock, and cataclysm. These remain historical hypotheses. They are not formal primitives or an exhaustive classification of residual forms.

[S30]

## 6. Formal claims and their limits

Obelisk is a geometry, conditioned on mathematics, about systems and dynamics. Its supplied premises, definitions, added analytical assumptions, proved results, and hypotheses must remain distinguishable.

Compatibility is not entailment. A statement can be compatible with A without following from A. Each formal result retains its specified logic, domain, and assumptions. A proof under stated conditions establishes its stated conclusion under those conditions, not every intended application of the model.

Compatibility is not entailment (S31); the geometry supplies no entailment. [S51]

An analytical law added for a particular construction does not become part of the general theory merely because the construction uses it. An unresolved correspondence remains unresolved, not disproved. A research pass that finds no new theorem does not establish that the framework lacks value.

This review records meanings and reconciles their scope. It makes no new claim of mathematical proof or empirical validation.

**Formal encoding — S52**

> I approved the formal encoding (RULES.md) in five items: A, space and windows; the State Law as a calculation; the geometry; states and the gap; what is left out and the encoding choices.
>
> APPROVED, not ratified.

[S52]

[S31]

## 7. Theoretical roots without an automatic transfer of laws

The development of Obelisk draws on theoretical physics, thermodynamics, neural systems, collective consciousness, quantum mechanics, system architecture, and other disciplines. These sources remain part of the account even where a particular relationship has not been proved.

This origin does not establish that a law from one discipline applies unchanged to every represented system. Each proposed correspondence retains its stated conditions and limits. Convictions, hypotheses, analogies, and formal results remain distinguishable. The connections are not all reduced to analogies merely because some remain unproved.

The general framework is not restricted to human or social systems. Gene expression and verbal expression illustrate the intended scope of “expression”; they do not establish a common measurement instrument. “Consciousness” does not specify what is conscious. General theory language must extend to any system. Which phenomena a particular application represents remains an empirical question.

The earlier whole-universe example remains a scaling discussion with its original qualifications. It does not define Obelisk exclusively as the universe or replace its local applications.

[S32]

## 8. Empirical work can be partial without becoming meaningless

Empirical work tests which phenomena the formal representation can describe, under a declared mapping. Geometric meaning comes before domain-specific language. This does not exclude sampling expressions from part of a system, when the sample represents only that part.

Observation, interpretation, coordinate assignment, temporal readings, prediction, and empirical validation test different things. Reliable extraction alone does not establish coordinates. A constructed geometric example does not validate a method for assigning coordinates to observations. A result in one domain does not, by itself, establish general applicability.

Each application declares how its quantities are measured. Useful partial evidence must remain distinguishable from a complete mapping or validation. Measurement, normalization, calibration, and proof questions remain open where the record leaves them open. None is selected merely to complete this account.

L3 is read from what the two records show; record accuracy is each application's measurement matter. [S44]

Agents are where an application may break L2 down and measure it; L2 is never computed from agents in the theory. [S48]

[S35]

## Retained theory statements and open conjectures

### Invariant axiom and application scope

The record also rejects allowing a particular experiment’s locked axiom to become the model’s axiom. A fixed reference for an experiment and the general rule that a mapped space has an invariant operative axiom are different scopes. [C19; S34]

### Stigmergy — open conjecture

Work changes a shared object or environment, and that change affects subsequent work. Its formal integration and proof remain open. [C21; S34]

### Internal motion — unproved implications

Internal motion, directional circulation, and endogenous cycles appear as strong unproved implications in the source. Their mapping remains unresolved. [C20; S34]

## 12. What this edition leaves open

The record retains the earlier conscious-receptor and Tenet condition. Whether that condition is required for every application of the general formal model remains an open scope question. Keeping it open does not select a human measured population or specify what is conscious.

Open work includes empirical mappings, measurement and calibration, reconstruction of the aggregate expression, governing dynamics and work/energy laws, and the correspondence between particular mathematical constructions and the general model. These are open where no particular method or law has been selected; they do not reopen the settled meanings of L2, L3, state, instance, or reading.

No formula is selected. [S45]

The state space surrounds the cone and the state's expressions, stays between base and apex levels, and has finite volume. Its drawing rule stays open (§12). [S50]

The separation of geometry and L2/L3 into reading sections does not assert independent mechanisms. Their connecting source passages remain part of the account. The shared opening establishes the operative axiom, local space, and L1. This is reading organization, not an additional primitive structure.

Source coverage has separate limits. Indexing a source does not establish that every statement in it has been interpreted. Unreachable, filtered, counted-only, and uncertain material remains identified. The record does not claim complete recovery or complete interpretation of every historical source.

Open research does not authorize an invented measurement method, assumption, or result merely to finish the record.

[S39]

**Record status:** PTQ-01 through PTQ-09 are applied under S53 using S44–S52. No new ruling or ratification is inferred. The build statement is retained as the S52 report; no build was rerun here. No repository or formal model file was changed.


## 8. Will's rulings S10–S52 (answer_verbatim)

### S10 (axiom invariance relative to the mapped local space)

the second quote i just meant that the domain local space that was defined by the axiom initially, in order for the axiom to change so must the space, or else the original axiom was not the axiom the model was using to map the space in the first place, and so the space mapping is meaningless ... this is sloppily writtn but you get my drift. the axiom is deterministic. the model should consider is totally invariant, or just turn that axiom off if it is not operative with respect to the mapped space

### S11 (confirmation of S10 interpretation)

yep

### S12 (shared opening section and deferred formalization)

okay this is good i think, maybe the language can be tightened up and formalized but later

### S13 (formal geometric representation versus domain application)

Obelisk is the formal geometric representation. It is the model that says only something about a representation of a theorem or whatever. the reason it gets confused is because obelisk applied to canonicle type stuff takes on a human social system property and thus the primitive language is translated for clarity. "Expression" is the fundamental unit within the geometric space that is being filled outside of the theoretical cone. Expression is a good word because it travels well across formal domains like gene expression or verbal expression, and more. 

The question of "what is being mapped" is a question of hypothesis being tested on the theory and indeed an empirical question. Quite literally in the formal model we are mapping the coordinates across three axes.

### S14 (empirical question wording and expression terminology)

Yes, particularly the "which phenomena" part. That is precisely the language to use on the empirical question that captures the meaning. 

Expression is better than "content" because it hints more at a "state" rather than a unit of matter.

### S15 (vertical-axis primitive language and single lineage)

yes. the primitive language is material/constitutive

### S16 (carry forward recorded local/global language)

okay then

### S17 (input/output primitive language and essay means/ends reading)

yes

### S18 (geometric residual and empirical residual-form hypotheses)

indeed

### S19 (L2 is the system-level scalar)

Yes this is correct, 1. L2 itself is the scalar at the system level

### S20 (formal L3 bound and normalization)

1 is correct.

### S21 (campaign completion planning and phase 2 proposal)

Continue from S20. Keep this session as the working session for the Obelisk laid-bare campaign.

Before another theory question, account for the remaining work against the original prompt.

Use the existing staged sources, cards, cuts, lineages, and rulings. Do not restart staging or readers.

Produce a compact completion plan. Distinguish:
- subjects already covered and decisions already settled;
- subjects not yet covered;
- genuine status, scope, or supersession decisions that need me;
- research questions that can remain open;
- source-coverage gaps.

Do not make me classify the extracted surface names. Organize them into provisional subjects with source references. Mark your organization as agent interpretation. Preserve unplaced material and explain exclusions.

Do not ask me to confirm meanings that the record already settles. Preserve S19 and S20. Do not select measurement, normalization, or proof methods to finish this record.

Recommend a phase 2 method that produces:
1. A sorted corpus with source histories.
2. Connected prose stating my current position, with uncertainty preserved.
3. An exact reconciliation against a named repository commit.

Recommend where my current-position record should live. Ask for my approval of the method and destination together. Do not change the repository yet.

First show the compact completion plan and your recommendation. Do not append another theory question.

### S22 (phase 2 method, destinations, and drafting authority)

Approved: the proposed phase 2 method and both destinations.

Proceed with the source histories, sorted corpus, connected current-position draft, and exact repository reconciliation. Draft in the existing export directory. Do not change the repository yet.

Keep CURRENT-POSITION.md marked as an agent-written draft until I review it. This approval does not approve unwritten contents.

Complete the work without routine approval questions. Ask me only when a source-backed conflict prevents an accurate account. Leave open research and source-coverage limits explicit.

Return the connected draft and reconciliation for review, with a short list of any decisions still needed from me.

### S23 (Section 1 wording: operative observation, interior space, and domain boundaries)

Draft edits:
- "If the axiom changes, the defined domain space must also change. Keeping the old mapping while changing its asserted basis would either invalidate that mapping or reveal that the stated axiom was not its actual basis." ... 

i want it to say something closer to "If the axiom under operative observation changes, so too does the interior space, definitionally. Holding an axiom as operatively constant (L1 = 1) while varying the edges of the local domain space would either invalidate that application of the model or reveal that the operatively constant and observed axiom was not actually operative."

### S24 (Section 2: formal/application boundary, expression and content state, L2/L3 wording, scaffolding terminology)

these a few things that are generally in response to 2.:
 
- the theoretical framework is separate from the application of the model. "page encloses..." is language around the application of the formal representation of Obelisk. 

L2 represents the expression of the state of the content filling the space. The content, if not expressed, is stateless. 
- (not part of the formal theory, but commentary/example: an LLM with zero parameters cannot express inference, therefore has no state)

L3 represents the volume of latent space between the geometric boundaries and the aggregate expression of the state of the content filling the space. 

i remain iffy on the language of "scaffolding" being anywhere in the formal theory. "scaffolding" fundamentally implies an enveloping around a surface.

### S25 (L3 remains normalized signed volume change; instance means point-in-time observation of state)

L3 is the normalized signed change in volume. I meant that... the "change in volume" of the.... what? is "latent space" the right way to phrase it?

also regarding the above earlier: an "instance" means a point in time observation of state

### S26 (Approval of residual-space, residual-volume, L3 and instance wording)

These proposals are correct

### S27 (L3 is the normalized signed change; governing dynamics are the separate driving law)

1. "L3 is the normalized signed change in residual volume (S26). The governing dynamics are a separate object: the law that drives that change."

### S28 (State, instance, reading; L2 measurement scope; universal language; separate companion delta)

S27 is recorded correctly. Record items 2, 3 and 5 below verbatim as my words. I drafted them with my Claude advisor, checked them, and cosign every word. RULED, not ratified. Record only: no repository, model file, PR, issue or reader changes without my order.

2. INSTANCE AND STATE (RULED)
They are different objects. State is the configuration at a time. An instance is a point-in-time observation of state (S26). A single record is an instance, also called a snapshot.
The State Law governs readings. A reading is a representation of state over a window, and it needs records at two different times. Wherever the State Law says "state" for its object, read "reading": Reading(W) is defined under the same four conditions. A single record is a snapshot, not a reading. Zero net change is a reading. Absence is not a reading, and absence has no number. A reading requires time.
The law keeps the name State Law. S26 stands as written.

3. L2 MEANING AND MEASUREMENT (RULED)
L2's meaning is S24: L2 represents the expression of the state of the content filling the space. While A is operative, L2 > 0. L1 = 1 with a known L2 = 0 is an incompatible pairing: no reading. How L2 is measured is declared by each application; the definition names no measured population.
The line "L2 is over participants, not expressions" is removed from the theory. In Inoperative, the parenthetical "(no receptor holds A as a tenet)" is removed; the rest of that line stands. The plain-words line reads: "No reading without a fixed A, L1 = 1, L2 > 0, and a readable change between two records."

4. COMPANION FILES
Keep the S22 package unchanged as an earlier edition. Build a separate delta from S23 onward, including S27 and items 2, 3 and 5. R00349's old instance definition is superseded by S26 and stays as history. Note the repository manifest defect; do not repair it without my order.

5. LANGUAGE (RULED)
Theory language must extend to any system. Obelisk is not to have language implying human contexts that doesn't extend to any context in the universe. It is a geometry, conditioned on math, about systems and dynamics. When a geometric term is optimal, use it; classical physics terms also work. "Consciousness" says nothing about what is conscious. Use this session's existing language conventions.

This completes the theory changes from my Claude sessions. Then continue to section 4.

### S29 (Section 4 content approval with the L2/L3 wording correction)

Section 4 is accurate. One wording change: "A relation between activation and change" becomes "A relation between L2 and L3". Continue to section 5.

### S30 (Section 5 content approval and continuation to section 6)

Section 5 is accurate. Continue to section 6.

### S31 (Section 6 content approval with the S12 deferral line)

Section 6 is accurate. Keep one line for S12: "Tightening and formalizing this wording remains deferred (S12)." Continue to section 7.

### S32 (Section 7 content approval and continuation to section 8)

Section 7 is accurate. Continue to section 8.

### S33 (Section 8 sampling wording, corpus application scope, and exact source citation)

Section 8: replace "extracting meaningful expressions from a corpus when that extraction represents only part of the system" with "sampling expressions from part of a system, when the sample represents only that part." "Corpus" is text-specific; it belongs to text applications, not the general theory. Also add the message ID and exact quote for the October 2 source. Then continue to section 9.

### S34 (Language sweep under S28 item 5 and separation of applications/source history)

Before section 9: a language sweep under S28 item 5. These are wording instructions, not new theory. Apply them to the working draft, keep the old bytes as history, and show me every changed line.

1. Sections 4–8: assemble only from the approved texts (S29–S32, and section 8 once approved). The working draft's older copies of these sections are superseded.

2. Header:
- "Formalization remains deferred." becomes "Tightening and formalizing this wording remains deferred (S12)."
- "The instance/state and L2 measurement-scope questions from the continuation check remain for the Claude update." is out of date: S28 resolved them. Update the status lines through S32.

3. Section 1:
- "The model does not decide what the axiom ought to be." becomes "The model does not select the axiom."
- "An axiom’s identity, our identification of it, and its operation should not be collapsed into one observation." becomes "An axiom’s identity, its identification, and its operation should not be collapsed into one observation."
- Move the paragraph beginning "The earlier mathematical treatment uses conscious receptors and a Tenet predicate…" to section 12 as the open receptor-scope question.

4. Section 2:
- "Will prefers it to content because it suggests a state rather than a unit of matter." becomes "Expression is preferred to content because it suggests a state rather than a unit of matter (S14)."
- Move "In particular, means/ends is retained as an essay-domain reading against A, not a replacement for input/output across all domains." to the applications companion (item 7).
- "In a human social application, primitive language can be translated for clarity. Such translations do not make the general model exclusively social or linguistic." becomes "An application may translate the primitive language into its domain's vocabulary. Such translations do not narrow the general model."
- "The observed scaffold is distinct from that reference." becomes "The observed aggregate expression is distinct from that reference." (S26 wording)
- Move the paragraph beginning "The earlier corpus instruction provides a specific relation between an expression and the reference surface." to the applications companion. Its general use is not ruled.
- "The early account treats the ideal boundary as theoretical and approachable" becomes "The early account treats the reference surface as theoretical and approachable". "Nor does it equate a lack of feasible improvement with arrival at the ideal." becomes "Nor does it equate a lack of feasible improvement with reaching the reference surface."

5. Section 3 (keep the title and keep "activation" as the plain-language name for L2's magnitude; L2's definition stays S24):
- "Will described this as activation magnitude and expressly allowed high activation without work product and with negative L3." becomes "Activation is L2's magnitude. High activation can occur without work output and with negative L3."
- "L2 therefore does not mean endorsement, correctness, confidence, persuasive success, or achieved progress." becomes "L2 therefore does not mean correctness or achieved progress."
- Delete "This does not imply that every mention of A or every hostile remark establishes substantial activation."
- "Evidence of activation remains an empirical matter." becomes "Evidence of activation remains an empirical matter, declared by each application."
- "No universal carrier population, weighting scheme, aggregation method, or calibration is selected. Older per-participant formulations and example readouts remain bounded measurement constructions." becomes "The definition names no measured population (S28 item 3). Each application declares its measurement, weighting, aggregation, and calibration. Older measurement constructions remain application history."

6. Section 12: "scaffold reconstruction, causal and cost laws" becomes "reconstruction of the aggregate expression, governing dynamics and work/energy laws". The receptor-scope question (from item 3) stays here as an open item.

7. Sections 9, 10 and 11 are applications and source history, not theory. Move them whole to a separate companion, "Applications and source history". Keep in the theory only these, with their sources:
- "The record also rejects allowing a particular experiment’s locked axiom to become the model’s axiom. A fixed reference for an experiment and the general rule that a mapped space has an invariant operative axiom are different scopes."
- Stigmergy, as an open conjecture: "Work changes a shared object or environment, and that change affects subsequent work. Its formal integration and proof remain open."
- "Internal motion, directional circulation, and endogenous cycles appear as strong unproved implications in the source." Their mapping remains unresolved.

8. In theory text, attribute positions by ruling number, not by name.

### S35 (Section 8 approval and assembly; move application research program; section 5 title)

Section 8 is approved with three changes:
- "Source capture, interpretation, coordinate assignment, temporal readings, prediction, and empirical validation test different things." becomes "Observation, interpretation, coordinate assignment, temporal readings, prediction, and empirical validation test different things."
- Move the paragraph beginning "A scaled machine-learning testing program is an intended means of investigating mappings across domains." to the applications companion. It names an application and a research program, not theory.
- Keep the October 2 source as text-application history, as you have it.
Also, section 5's title "Work, cost, and residual" becomes "Work, energy, and residual"; the approved body is unchanged. Then assemble section 8 and continue.

### S36 (Companion section 9 approval with the authored-expression wording correction)

Companion section 9 is accurate. One change: "preserve the authored expression, its content, and the context needed to interpret it" becomes "preserve the authored expression, what it carries, and the context needed to interpret it". "Content" already has a theory meaning (S24). Continue.

### S37 (Companion section 10 approval and matching stigmergy wording)

Companion section 10 is accurate. One change: "an action changes a common object or environment, and that change affects subsequent actions" becomes "work changes a shared object or environment, and that change affects subsequent work", matching the theory's wording of the same conjecture. Continue.

### S38 (Companion section 11 content approval and continuation to theory section 12)

Companion section 11 is accurate. Continue.

### S39 (Section 12 approval; proposed height and apex additions; falsifiability application scope)

Section 12 is accurate. One gap: the theory does not yet state what height is or where A sits. Add to section 2, for my approval:
- Height is the continuum between materiality and constitutiveness (S15).
- The apex is A (M31, primitive reading of 2026-10-01).
Falsifiability is not the theory's definition of height. Falsifiability is an invocation of the theory, a causal-logical application. Put the record's falsifiability material in the applications companion as that application: height read as inverse falsifiability (M5, M30 erratum, row 7420); falsifiability Inapplicable at the apex (M1, IC1001); and the open question whether practical difficulty of checking enters that reading (M31). Then show me the revised section 2.

### S40 (Section 2 approval, height direction, and input-pole relation)

Section 2 is approved with three changes:
- "rather than an exact material completion that must occur" becomes "rather than a completion that must actually occur". "Material" is now an axis term.
- Add after "The apex is A.": "Height runs from material at the base toward constitutive at the apex. A is the constitutive end."
- Add after the three axes: "The input pole does not necessarily lean toward constitutive." This settles the lean M31 left unresolved.

### S41 (Sections 1, 3, and retained statements approved; full State Law requested for approval)

Sections 1 and 3 and the retained statements are approved with two changes:
- Section 1: "Its application concerns a local space defined with respect to an operative axiom." becomes "It represents a local space defined with respect to an operative axiom." The local space belongs to the theory, not to applications.
- Section 3: "A system can be highly activated with positive, zero, or negative result." becomes "A system can be highly activated with positive, zero, or negative L3."
One addition for my approval: section 4 summarizes the State Law but does not state it. Add its full theory statement as corrected by S28: Reading(W) is defined if and only if A is fixed over W, L1 = 1 throughout W, L2(W) is known and positive, and L3(W) is readable from records at t′ and t; otherwise there is no number and the report is Absent (no A fixed), Inoperative (A fixed; L1 = 0 at some time in W; L2(W) not known to be positive) or Unsigned (L1 = 1 throughout W; L2 or L3 evidence missing or unreadable, including fewer than two records); L1 = 1 with known L2 = 0 is an incompatible pairing; windows are cut at every change of L1. Show me the revised section 4.

### S42 (Section 4 approved with the complete corrected State Law)

Section 4 is approved with four corrections, all from my cosigned 22:48 text and its 23:10 refinement:
- Before the four conditions add: "Let W = (t′, t] be a window. A window lies inside one invocation."
- After the four conditions add: "If defined: V(W) = L2(W) · L3(W) ∈ [−1, 1], and V(W) = 0 ⇔ L3(W) = 0."
- Unsigned becomes: "A fixed; L1 = 1 throughout W; L2 or L3 evidence missing or unreadable, including fewer than two records."
- "Windows are cut at every change of L1." becomes "Windows are cut at every change of L1, so L1 is constant on every window."

### S43 (Theory review complete; section status check; corrected OS State Law comparison; stop)

That completes the theory review. Confirm the status of every theory section and companion section, and confirm that nothing in the theory draft conflicts with the corrected State Law in the OS record (m136805). Record only: no ratification and no repository change. We stop here for now.

### S44 (State Law completions)

1. State Law completions (GAPS G01, G02, G03, G05, G06, G13, G14, G16)
- G01: a known positive L2 means the window's A is operative. With S28: wherever L2 is known, L1 = 1 exactly when L2 > 0. My words: "If L2 is known and positive, then there must exist a corresponding A such that L1 = 1." Then "yes" to the reading that it is the window's own A.
- G02: an incompatible pairing (L1 = 1 with known L2 = 0, or L1 = 0 with known L2 > 0) is contradictory data. It gets no verdict and is flagged; this is checked first. My words: "yes, 'If L1 = 1 and L2 = 0 are both reported, they can't both be true, so one of the two observations is wrong.' i suppose that means option 1".
- G03: known L2 lies in [0, 1]; while A is operative, 0 < L2 ≤ 1. My words: "your recommendation is correct."
- G05: W = (t′, t] as written. The conditions hold after t′ up to and including t, and the record at t′ supplies only the starting gap. My words: "1".
- G06: an invocation is one use of the model on one A's space over a stretch of moments. It names that A, or none (Absent). My words: "yes, 1".
- G13: L3 is read from what the two records show; record accuracy is each application's measurement matter. My words: "yeah 1 is correct".
- G14: the theory receives L2 as one value per window, or missing, and never computes it. My words: "Yeah, receive. L2 is essentially the degree of possible expression, so it scales from zero to one." The second sentence is explanation.
- G16: L3 is read from the record at the start and the record at the end of the window only. My words: "recommended".

### S45 (L3 sign and normalization)

2. L3 sign and normalization (G12, G11)
- G12: if the gap has shrunk, L3 is positive. L3(W) = n(gap at t′ − gap at t). My words: "if the space has shrunk, that would imply a positive reading of L3."
- G11: every normalization gives 0 for no change, rises strictly, and stays in [−1, 1]. No formula is selected. My fixed cylinder (base = the cone's base circle, height = the apex height) is the first candidate normalization and a chosen cutoff. It is not theory. My words: "your recommendation is correct", and "the cylinder itself is a chosen cutoff". The base remark is explanation, not theory wording.

### S46 (Moments)

3. Moments (G04)
- The general theory uses moments in order and nothing more; each application chooses continuous or step-by-step. Moments are not a fourth axis. My words: "i think the general theory should be independent of 'time' itself. it should be moments, so yes, 1 is correct."

### S47 (Content, expression, state)

4. Content, expression, state (G07, G21)
- Content occupies the space through its expressions. An expression is how content manifests relative to A at a moment, located at a point outside the cone, with coordinates on the three axes. My words: "the content is what actually occupies the 'space', while expression represents some sort of 'how' that content manifests in the context of A", and "yes".
- A state is the set of expressions present at its moment. Agents, L1 and L2 are not inside a single state. Whether agents persist across moments is empirical. My words: "yes. whether the agents can be thought of as present across moments is sort of an empirical question, right?"

### S48 (Agents)

5. Agents (G27)
- Formal wording: "an agent is a cluster of content whose expressions together form a pattern with a reference state as an attractor: the pattern tends toward that state and returns to it when disturbed. This replaces 'goal-directed pattern'; 'goal-directed' means the same thing. Do not use 'feedback': it borrows the input/output axis words."
- Agents may contain smaller agents. The theory names no smallest unit of content. Agents are where an application may break L2 down and measure it; L2 is never computed from agents in the theory.
- The theory's "agent" is not the OS's agents; OS uses stay labelled as application vocabulary. My words: "agent it is", and "yes" to the cluster revision.

### S49 (Geometry)

6. Geometry (G09, G10, G18, G29, review item 3)
- G10: the cone has unit height, base radius 1 and 45° sides, the same for every A. My words: "yes, the perfect angles have some meaning. i don't know what that meaning is yet. Maybe Pythagorus knew. so, yes, your rec is correct". The meaning of the angles is an open remark.
- G09: direction around the axis gives the local/global and input/output mix. Distance beyond the cone's surface is the expression's departure. My words: "1 is correct".
- G18: height is a true scale from 0 (material end) to 1 (A); equal steps are equal amounts. Where expressions land on it is the application's mapping. My words: "the scale needs to carry meaning and be a true scale. it is a separate matter of where the expressions end up mapping to that scale", then "yes".
- G29: direction and departure are true scales too. The poles sit a quarter-turn apart: global 0°, output 90°, local 180°, input 270°. This is a placement, not a claim of independence. My words: "yes".
- Review item 3: expressions may sit exactly on the surface, except at the apex, which is A itself and reserved for A. My words: "yeah A itself is exactly the apex, no?", then "right".

### S50 (The gap and H1)

7. The gap and H1 (G08, G25)
- G08: the residual space is the state space minus the cone. The residual volume is volume(state space) − volume(cone). The state space surrounds the cone and the state's expressions, stays between base and apex levels, and has finite volume. Its drawing rule stays open (§12). My words: "in the simplest terms, it is the difference in volume between the state space and the axiomatic domain space", then "yes".
- G25: no rule on whether the gap reaches zero. H1 (hypothesis): "the surface is an asymptotic limit." My words: "1, no rule either way. my hypothesis is that the surface is an asymptotic limit".

### S51 (Compatibility)

8. Compatibility (G24)
- Content fixes the ray (height and direction); its expressions differ only in departure along it. Departure measures compatibility: zero departure is full, and greater departure is lower. Content is compatible with A when it can be placed in A's space at all. Compatibility is not entailment (S31); the geometry supplies no entailment. My words: "I think what the criteria should be is something like whether any potential expression of some content could be applicable to the given A. the cone surface becomes the most pure and true-to-A mapping of an expression along a radial trajectory. the further out means further departure means lower degree of compatibility across all potential expressions of that content", then "yes" to the ray structure and "yes" to the six-line phrasing.

### S52 (Formal encoding)

9. Formal encoding
- I approved the formal encoding (RULES.md) in five items: A, space and windows; the State Law as a calculation; the geometry; states and the gap; what is left out and the encoding choices. My words for each are in REVIEW.md. APPROVED, not ratified.
- The Lean 4 project builds without sorry or added axioms. I approved installing Lean in my user folder.

### S53 (Apply PTQ-01 through PTQ-09 from existing S44–S52 rulings)

These are already ruled. Don't ask me again. Apply PTQ-01 through PTQ-09 now, using the exact wording of S44–S52, placed where you proposed. Add nothing they don't say. Then show me the changed draft once.
