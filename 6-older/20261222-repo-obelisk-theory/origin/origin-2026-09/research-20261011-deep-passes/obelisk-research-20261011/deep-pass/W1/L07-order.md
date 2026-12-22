# W1 / L07: Order and causal structure

**Wave 1 (diverge), lens 7. Every candidate here is PROPOSED. None is Obelisk theory.** Will's standing rule: "Do not present your added laws as my theory." Every assumption no ruling supplies is marked **ADDED**. No web search was used. Lean: `lean-test/Obelisk/Deep/L07Order.lean` (research copy only; status at the end of this file).

## The one object behind all four candidates

The 45° cone carries an order. Put any place `p` at the apex of a copy of the reference cone's shape, pointing down toward the material end. A place `q` is **within reach of** `p` when it lies in that copy:

```
q ≼ p  :⟺  ‖x_q − x_p‖ ≤ h_p − h_q        q is lower than p by at least their horizontal distance      ADDED (the relation)
```

- `≼` is reflexive, transitive and antisymmetric: a partial order on places (Lean: `reach_refl`, `reach_trans`, `reach_antisymm`).
- With height read like time, it is the causal order of 2+1-dimensional Minkowski space, and the reference cone is the past light cone of the apex (PRIOR-WORK PW4). **Height is not time and the order is not the order of moments** (G04/S46): it is a relation between places inside A's space at one moment. Nothing below introduces a fourth axis.
- **The reference cone is exactly A's reach** above the material end: `cone = {q : h_q ≥ 0, q ≼ A}` (Lean: `mem_cone_iff_reach`). So the cone is not an extra input to the order; it is what the order gives at A.
- Every place on or beyond the surface is outside A's strict reach: on the surface it is reached only along the boundary; beyond it, it is not comparable with A at all ("spacelike" in the physics word).
- **Every horizontal level is an antichain** (Lean: `level_antichain`): two different places at one height never reach each other. By A10 all expressions of one content sit at one height, so **expressions of one content are never comparable with each other**. The order relates different contents only, through their height differences.
- Each place's reach is the reference cone shrunk by the place's height and moved under it: `↓p = p + h_p·(cone − A)` (cut at the base). The 45° shape repeats at every place.

The relation itself uses only the cone's own shape and the common unit for height and horizontal distance that G10's 45° sides already presume (PW1 note). Its use for anything other than the reference cone is ADDED.

---

## L07-order-a. The reach rule: draw the state space as the reach of A and the state's expressions

**Plain.** Draw the state space by the same rule that gives the cone: take everything above the material end that lies within reach of A or of some expression of the state. The cone is A's reach; each expression adds its own reach, a smaller copy of the cone hanging under it. Then four of the current axioms (A5–A8) stop being separate assumptions and become consequences of one rule. Its upper boundary is the lowest roof, nowhere steeper than 45°, that passes over A and over every expression.

**Formal.**

```
↓p := {q : h_q ≥ 0, q ≼ p}                                  the reach of place p, above the material end
S_reach(σ) := ↓A ∪ ⋃_{e ∈ config σ} ↓place(e)                ADDED candidate drawing rule: A's reach plus each expression's reach
cone ⊆ S_reach(σ)                                           A5 follows: the cone is A's own reach
place(e) ∈ S_reach(σ)                                       A6 follows: each expression is in its own reach
∀ q ∈ S_reach(σ), 0 ≤ h_q ≤ 1                               A7 follows: reaches only go down, and nothing sits above A's level
σ finite (or bounded) ⇒ vol S_reach(σ) < ∞                  A8 follows for bounded states
place(e) ≼ A ∨ place(e) ≼ place(e′) ⇒ S_reach(σ) = S_reach(σ \ {e})
                                                            shadowing: an expression already within reach adds nothing
S_reach(σ) = S_reach(max σ)                                 only the state's maximal expressions (reached by nothing else) matter
∀ e, departure e = 0 ⇒ S_reach(σ) = cone                    a state entirely on the surface has zero gap
gap(σ) = 0 ⇔ every expression with h_e > 0 has departure 0  (DERIVED, not yet in Lean) material-end expressions never move the gap
S_reach(σ) = {(x, z) : 0 ≤ z ≤ u_σ(x)},  u_σ(x) = max(1 − ‖x‖, max_e (h_e − ‖x − x_e‖))
                                                            (DERIVED) the region under the lowest 45°-slope roof over A and every expression
gap(σ) = ∫_{ℝ²} ( u_σ(x)⁺ − (1 − ‖x‖)⁺ ) dx                 (DERIVED, by vertical slices) the gap as the roof's excess over the cone's roof
```

**Proved in Lean (research copy):** `reachStateSpace` (for every finite state between base and A's level the reach rule is an admissible `StateSpace`: A5, A7, A8 and measurability; A6 is `subset_reachRule`), `reachRule_insert_shadowed`, `reachRule_of_all_in_cone`.

**A cost, stated plainly: the gap is not monotone in single departures.** Under the hull and shadow rules (E3 P2), moving an expression toward the surface never enlarges the gap. Under the reach rule it can. Worked example (checked numerically): `p₂` at height 0.5, distance 1 from the axis (departure 0.5); `p₁` directly below it at height 0.4 (departure 0.4), so `p₁ ≼ p₂` and `p₁` adds nothing. Move `p₁` inward to distance 0.8 (departure 0.2). It leaves `p₂`'s reach and adds its own: the gap grows (≈ 0.0975 → ≈ 0.0990 on a slice grid). An expression shadowed by a more constitutive expression contributes nothing of its own; moving it out of that shadow exposes it. No ruling requires monotonicity (S26 keeps the aggregate distinct from single departures), but this is the rule's most testable difference from E3.

**What it adds.**
- The first drawing-rule candidate that uses no shape other than the cone and no parameter (the cylinder is a chosen cutoff, G11/S45; alpha shapes need a radius; hulls fill hollows with a new shape).
- Four axioms (A5–A8) become theorems of one definition plus boundedness.
- A and the expressions become instances of one object: an apex of a 45° reach.
- A structural fact: only the maximal expressions shape the gap; the rest are "shadowed".

**What it requires.** The reach relation (ADDED); finite or bounded states; the existing approved geometry.

**ADDED.** (1) The reach relation applied to places other than A. (2) The reach rule as a drawing rule (a candidate only, like the cylinder). (3) Finiteness or boundedness of the expression set (A8 is ruled; this is how the rule meets it).

**Rulings touched.** §12 and G08/S50 (the drawing rule stays open; this is a candidate). A5–A8 (unchanged; they become consequences under the candidate). G04/S46 (the order is not an order of moments). S49 ("the same for every A": the shape is reused at every place, ADDED). S26/S50 (aggregate distinct from single departures: consistent with the non-monotonicity). No conflict found.

**Open items served.** Drawing rule for the state space (directly). The interior and its residual (through L07-order-b). Measurement (through L07-order-c).

**Theorem it enables (Lean, stated precisely).** `reachStateSpace (E) (hfin : E.Finite) (hE : ∀ p ∈ E, 0 ≤ p.2 ∧ p.2 ≤ 1) : StateSpace` with carrier `reachRule E` — proved. Next target: `(reachStateSpace E _ _).residualVolume = 0 ↔ ∀ p ∈ E, 0 < p.2 → ‖p.1‖ = 1 - p.2` for finite `E` of outside places.

**Falsifier.** The rule predicts (i) expressions at the material end never move the gap; (ii) an expression lying within reach of a more constitutive expression can move freely without changing the gap; (iii) moving such an expression toward the surface can enlarge the gap. In a system whose application declares both placements and an independent measure of the work required to reduce residual space (§5 density), a finding that required work tracks the departures of shadowed or material-end expressions one-for-one counts against the reach rule as that system's drawing rule. Kind of system: physical relaxation or construction toward a fixed reference form, where the reference shape, the parts' placements and the work spent can all be declared.

**Nearest prior work (from memory, UNVERIFIED in this wave).** The causal past `J⁻` of a set in Minkowski space (Zeeman 1964, PW4); down-sets (order ideals) in order theory; the lower (Hoare) powerdomain; morphological dilation of a point set by a cone structuring element (Matheron, Serra); the McShane–Whitney minimal Lipschitz extension, `sup_e (h_e − L‖x − x_e‖)` (McShane 1934), which is exactly the roof `u_σ` with `L = 1`. **Where it differs:** none of these uses the down-set relative to a fixed reference cone to define a residual, derive containment axioms, or read shadowing as "contributes nothing".

**Why it could be a breakthrough.** It closes the drawing rule (as a candidate) with nothing borrowed: the cone's own order draws the state space, the cone falls out as the case of A, and four axioms become one definition. Every later quantity (gap, interior residual, L3's sign) becomes computable from the expressions' places alone.

**Self-score: 7/10.**

---

## L07-order-b. The reach budget: what an expression reaches inside A's cone, and the interior residual

**Plain.** Each expression reaches a fixed amount of space, set by its height alone: one third of π times the cube of its height. Its departure does not change that amount; it only decides where the amount lies. At zero departure all of it lies inside A's cone. As departure grows, less of it lies inside and more lies outside, where it is residual. At departure twice its height or more, none of it lies inside. The highest point of A's cone that an expression reaches is half its departure below its own height. So the interior gets a residual of its own with no new primitive: the part of the cone that no expression reaches. A's neighbourhood is never reached by any finite state.

**Formal.**

```
budget(e) := vol(↓place(e)) = π h_e³ / 3                       its reach volume depends only on its height, hence only on its content (A10)
in(e)  := vol(↓place(e) ∩ cone)                                 what it reaches inside A's cone
out(e) := vol(↓place(e) \ cone)                                 what it reaches outside the cone: its own residual
in(e) + out(e) = π h_e³ / 3                                     conservation: departure only moves volume between inside and outside
d_e = 0 ⇒ in(e) = π h_e³/3, out(e) = 0                          on the surface its whole reach is inside (Lean: reach_mem_cone)
in(e) > 0 ⇔ d_e < 2 h_e;   ↓place(e) meets the cone ⇔ d_e ≤ 2 h_e
                                                                it reaches into the cone exactly while departure is under twice its height
                                                                (Lean: reaches_cone_iff, as ‖x‖ ≤ 1 + h)
in(e) is non-increasing in d_e along the content's ray          (DERIVED: overlap of two convex bodies is log-concave in the shift; checked numerically)
q ∈ cone ∧ q ≼ place(e) ⇒ h_q ≤ h_e − d_e/2                     half-departure ceiling: it reaches A's cone no higher than h − d/2
                                                                (Lean: reach_ceiling); h − d/2 is the height of the surface point nearest to e
reachedInterior(σ)   := cone ∩ ⋃_e ↓place(e)                    the part of A's cone reached by the state's expressions
interiorResidual(σ)  := cone \ ⋃_e ↓place(e)                    the part of A's cone no expression reaches
interiorFraction(σ)  := vol(interiorResidual σ) / (π/3) ∈ [0, 1]
                                                                measured against the cone's total volume (Will's words, §3 of CANON)
σ finite ⇒ ∃ c < 1, {q ∈ cone : h_q > c} ⊆ interiorResidual(σ)  A's neighbourhood is never reached (Lean: apex_neighbourhood_unreached)
σ finite ⇒ interiorFraction(σ) ≥ (1 − c)³ > 0                   so the interior residual is never zero for a finite state (DERIVED)
vol(reachedInterior σ) ≤ Σ_e in(e);   gap_reach(σ) ≤ Σ_e out(e) union bounds: overlaps only reduce both
```

**Numerical check (slice integration).** For `h = 0.6` (budget 0.2262): `d = 0 → in 0.2262`; `d = 0.3 → in 0.1393, out 0.0869`; `d = 0.6 → in 0.0562, out 0.1700`; `d = 1.0 → in 0.0040`; `d ≥ 1.2 = 2h → in 0`. Same pattern at `h = 0.3` and `h = 0.9`.

**What it adds.**
- A direct answer to Will's newest direction ("the interior with its residual vs the cone's total volume"), and to the open question in INTERIOR-PROMPT: "expressions are outside the cone, so say what in a state fixes the interior boundary". Here the expressions fix it, through their reach.
- Will's structure question (a) one region or (b) two boundaries: this is (b). The outer boundary is the state space as now (A5 kept); the inner boundary is the edge of the reached interior.
- An exact per-expression link between departure and the two residuals, at a fixed total set by height. The theory now has none.
- A theorem where the exterior only has a hypothesis: under H1 the exterior gap is never zero (Will's hypothesis, G25/S50); under the reach order the **interior** residual is provably never zero for a finite state, because no expression can reach A or its neighbourhood (A13: the apex is reserved for A).
- Will's explanation (not ruled) that the interior "cannot be observed directly, only approximated": in these terms, the interior is reached only through expressions' reach, never at A, and less the further they depart.

**What it requires.** The reach relation (L07-order-a's first line). It does **not** require adopting the reach rule as the drawing rule for the exterior: the interior quantities can use reach alone while the exterior drawing rule stays open.

**ADDED.** (1) The reach relation. (2) Reached interior, interior residual and interior fraction as named quantities. (3) Finiteness of the state for the "never reached" theorem.

**Rulings touched.** §2 ("No additional modeled interior is required merely because the reference cone has an interior") and M21 history: this adds an interior quantity, which Will's newest words direct but whose form is not ruled. A5/G08/S50 kept (cone ⊆ state space). A13/S49 used (no expression at A). S41 respected: nothing computes A. "Observation" is not used (it names records, S25/S26). Whether the interior residual enters L3 (one combined gap) or gets its own reading is left to Will (INTERIOR-PROMPT question 2).

**Open items served.** The interior and its residual (directly). The meaning of the 45° angles (partly: for a cone and reach of slope k the ceiling is `h − d/(2k)` and the threshold `2kh`; only at 45° is the exchange exactly one half). Measurement (the interior fraction is computable from places alone).

**Theorem it enables (Lean).** Proved: `reach_ceiling`, `apex_neighbourhood_unreached`, `reaches_cone_iff`. Next target: `volume (↓p) = ofReal (π * h_p ^ 3 / 3)` for every place `p`, independent of `‖x_p‖` (via `volume_slices` and translation invariance), giving the conservation law `in + out = π h³/3`.

**Falsifier.** Hypothesis HY-L07b: *for one content (fixed height), the share of its reach lying inside A's cone falls as its departure rises, reaching zero at twice its height.* Under the reach relation this is a theorem, so the empirical test is of the reach relation as the right description: in a system with a declared placement and an independently declared measure of how much of the reference region a part covers, a part whose coverage of the reference region stays high while its departure exceeds twice its height counts against it. Kind of system: spatial covering or growth toward a fixed reference form (e.g. a deposited or grown structure measured against its target shape), where coverage of the target and deviation from it can be measured separately.

**Nearest prior work.** Overlap (covariogram) of a convex body with a translate of another, and its log-concavity (Brunn–Minkowski, Prékopa–Leindler); domains of dependence in Lorentzian geometry; in a Minkowski picture, `h − d/2` is the time of the null ray's first meeting with the past cone. **Where it differs:** none of these splits a fixed reach volume into a part inside a reference cone and a residual outside it, or reads the uncovered part of the reference as a residual of its own.

**Why it could be a breakthrough.** It gives Will's interior a residual with no new primitive, ties it exactly to departure, and proves an interior counterpart of H1 instead of assuming one. It is the only candidate here that turns a hypothesis-shaped statement ("never fully reached") into a theorem of the geometry.

**Self-score: 8/10.**

---

## L07-order-c. Reach-domination: L3's sign from pairwise comparisons

**Plain.** To know whether the gap shrank over a window, one usually needs two volumes. Under the reach rule one needs only comparisons: if every expression at the end of the window lies on the surface or within reach of some expression at the start, the gap did not grow, so L3 is zero or positive for every admissible normalization. If, in addition, some maximal expression at the start (above the material end, off the surface) is reached by nothing at the end, the gap strictly shrank. Each comparison is one inequality between two places: height difference against horizontal distance.

**Formal.**

```
σ ⊑ τ  :⟺  ∀ e ∈ σ, place(e) ≼ A ∨ ∃ e′ ∈ τ, place(e) ≼ place(e′)
                                                       ADDED: σ is reach-dominated by τ (the lower, or Hoare, order on states)
σ ⊑ τ ⇒ S_reach(σ) ⊆ S_reach(τ)                        domination orders the state spaces (Lean: reachRule_mono_of_dominated)
σ ⊑ τ ⇒ gap(σ) ≤ gap(τ)                                domination orders the gaps (Lean: gap_le_of_dominated)
W = (t′, t],  σ_t ⊑ σ_t′ ⇒ rawChange(W) ≥ 0 ⇒ L3(W) ≥ 0   the window's gap did not grow; holds for every normalization n (A11)
σ_t ⊑ σ_t′ ∧ ∃ e′ ∈ max σ_t′, h_e′ > 0, d_e′ > 0, place(e′) ∉ S_reach(σ_t)
     ⇒ rawChange(W) > 0 ⇒ L3(W) > 0                    (DERIVED) strict: a positive volume near e′ was lost and nothing was gained
same content c at t′ and t, place moved inward ⇒ the two places are incomparable (level_antichain)
                                                       a single content moving toward the surface is certified only by A or by
                                                       a more constitutive expression, never by its own earlier place
```

**What it adds.**
- An ordinal reading of L3's sign that needs no volumes and no full state space: only the maximal expressions and pairwise height-versus-distance comparisons.
- A sharper statement of what measurement must supply: placements of maximal expressions.
- A partial order on states (up to shadowing), so runs of windows can be compared as chains.

**What it requires.** L07-order-a (the reach rule as the drawing rule). Without it the certificate fails: under the hull or shadow rule (E3), a reach-dominated state can have the larger gap, because the reach of an outside place is not inside its convex shadow.

**ADDED.** The reach relation; the reach rule; finiteness of states.

**Rulings touched.** S45 (L3 = n(gap at t′ − gap at t), positive when the gap shrinks): used, not changed. S44/G16 (L3 is read from the two records only): respected; the certificate reads the same two records' places. S27: no driving law is selected; domination is a property of two states, not a law. G04/S46: comparisons are within each moment's state and between the two records, no time axis.

**Open items served.** Measurement (a sign certificate from ordinal data). Governing dynamics (a property any candidate law can be tested for: "reach-dominating" dynamics never yield negative L3). Stigmergy, weakly: in E5's form, work that leaves the next state dominated by the current one is certified non-negative.

**Theorem it enables (Lean).** Proved: `gap_le_of_dominated (h₁ : E₁.Finite) (h₂ : E₂.Finite) … (hdom : ∀ p ∈ E₁, ∃ p' ∈ insert apexPt E₂, Reach p p') : (reachStateSpace E₁ …).residualVolume ≤ (reachStateSpace E₂ …).residualVolume`. Next: the strict version, and `L3 n W ≥ 0` stated through `StateLaw`'s `rawChange` for windows whose records carry reach-rule gaps.

**Falsifier.** In an application that declares placements and observes the gap's direction independently (for example through §5's required work, or through a second instrument), a window whose end state is reach-dominated by its start state but whose independently observed gap grew counts against the reach rule as that application's drawing rule. Kind of system: staged assembly or relaxation processes where successive configurations are recorded part by part.

**Nearest prior work.** The lower (Hoare) powerdomain order on subsets of a poset; dominance and Pareto orders; stochastic and majorization orders as ordinal certificates of a scalar's change. **Where it differs:** the scalar here is a residual volume relative to a fixed cone, and the certificate is exact for it only because the drawing rule is the down-set of the same order.

**Why it could be a breakthrough.** It is the first way to read L3's sign without measuring volumes, and it makes plain which expressions measurement must place. Its strength depends on L07-order-a being adopted.

**Self-score: 6/10.**

---

## L07-order-d. Departure as reach shortfall; the 45° exchange and the anchored shell

**Plain.** The order gives departure three equal readings, and the equality holds only at 45°. An expression's departure is (i) how far it lies beyond the surface horizontally, which is Will's G09 reading; (ii) how far its height would have to drop for it to come within A's reach; (iii) how far A's apex would have to sit above its level for its reach to include the expression. At any other slope the three readings differ by the slope factor. The order also splits the outside into two zones. In the **anchored shell** (departure at most twice the height) an expression's reach meets A's cone. Beyond it, in the **detached zone**, an expression is comparable with no point of A's cone at all. Will's cylinder lies exactly halfway: the cone is `d ≤ 0`, the cylinder `d ≤ h`, the shell `d ≤ 2h`. Finally, departure is horizontal because each content's expressions all lie in one level, and every level is an antichain of the order. Departure measures the variation the order cannot see.

**Formal.**

```
d(p) = ‖x_p‖ − (1 − h_p)                                     departure (G09)
d(p) = min{δ ≥ 0 : (x_p, h_p − δ) ≼ A}                       = the drop in height that brings p within A's reach
d(p) = min{δ ≥ 0 : p ≼ (0, 1 + δ)}                           = the rise of the apex point needed to reach p
slope k:  horizontal excess = k × vertical shortfall          the three readings agree for every outside p ⇔ k = 1 (45°)
d is constant along lines parallel to the surface's generators;  {d = c} = surface of ↓(0, 1 + c)
                                                             departure is a null coordinate: its level sets are copies of the reference surface
anchored(p) :⟺ ∃ q ∈ cone, q ≼ p  ⟺  d(p) ≤ 2 h_p              p's reach meets A's cone (Lean: reaches_cone_iff)
{d ≤ 0} ⊂ {d ≤ h} ⊂ {d ≤ 2h}                                 cone ⊂ Will's cylinder ⊂ the anchored shell's outer edge
volumes:  π/3,  π,  7π/3;   rooms beyond the cone: 0,  2π/3,  2π
level(h) := {p : h_p = h} is an antichain of ≼               (Lean: level_antichain) expressions of one content never reach each other
```

**What it adds.** A candidate meaning for the 45° angles in order terms: at 45°, and only there, a unit of constitutive height and a unit of horizontal distance are exchangeable in A's reach, so departure is the same number however the shortfall is measured. It also gives a reason departure is horizontal (A10) in order terms, and places the cylinder candidate (G11/S45) between two order-defined surfaces.

**What it requires.** The reach relation; the slope family `‖x‖ ≤ k(1 − h)` only as a comparison (the theory's slope is fixed at 45°, G10/S49).

**ADDED.** The reach relation; the "anchored" predicate; reading the cylinder against the shell.

**Rulings touched.** G10/S49 (Will's open remark on the meaning of the angles: a candidate meaning only, not a ruling). G09/S49, A10/G24 (departure horizontal; content fixes the ray): explained, not changed. G11/S45 (the cylinder stays a chosen cutoff; the shell is not proposed as a normalization).

**Open items served.** The meaning of the 45° angles. "A reason departure must be horizontal" (this lens's brief).

**Theorem it enables (Lean).** Proved: `reaches_cone_iff`, `level_antichain`. Easy next: for the slope-`k` cone, `(∀ p outside, horizontal excess = vertical shortfall) ↔ k = 1`.

**Falsifier.** Weak by nature, since this is mostly a reading of the geometry. One check: in an application where departure is measured both horizontally and as a height deficit (how much less constitutive an expression would have to be to sit on the surface), a systematic ratio other than 1 between the two counts against the 45° exchange reading for that mapping. Kind of system: any with independently calibrated height and horizontal scales.

**Nearest prior work.** Null (light-cone) coordinates in special relativity; the convention `c = 1` (PW4); self-duality of the 45° cone (E7d, PW2). **Where it differs:** the exchange here is between constitutive height and horizontal departure in A's space, not between time and distance, and the anchored/detached split relative to a cut-off cone has no counterpart there.

**Why it could be a breakthrough.** Probably it is not one on its own. It is an interpretive companion that makes a/b/c read naturally and gives Will a concrete, checkable candidate for "the perfect angles have some meaning".

**Self-score: 4/10.**

---

## Lean status

File: `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep/L07Order.lean` (`import Obelisk.Research`; namespace `Obelisk.Deep.L07`). No existing file was edited.

Theorems: `reach_refl`, `reach_trans`, `reach_antisymm`, `level_antichain`, `mem_cone_iff_reach`, `reach_mem_cone`, `reaches_cone_iff`, `cone_subset_reachRule`, `subset_reachRule`, `reachRule_slab`, `reachRule_mono_of_dominated`, `reachRule_insert_shadowed`, `isClosed_reachRule`, `reachRule_bounded`, `reachRule_finite_volume`, `reachStateSpace`, `gap_le_of_dominated`, `reachRule_of_all_in_cone`, `reach_ceiling`, `apex_neighbourhood_unreached`.

Check result (leancheck.sh, 2026-10-11): EXIT_STATUS=0, no `sorry`, no errors; every `#print axioms` line shows only `propext`, `Classical.choice`, `Quot.sound`. Not proved in Lean and labelled DERIVED above: the per-place reach volume `π h³/3` (hence the conservation law), the monotone fall of `in(e)` with departure, the gap-zero converse, the roof formula, the strict sign certificate, and the volume bound `(1 − c)³`. The non-monotonicity example is checked numerically only.
