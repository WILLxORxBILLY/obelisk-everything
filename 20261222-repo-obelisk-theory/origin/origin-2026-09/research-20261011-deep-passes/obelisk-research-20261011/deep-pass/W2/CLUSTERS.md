# W2 — Clusters of the Wave 1 candidates (deep pass, 2026-10-11)

**Status: PROPOSED. Nothing here is Obelisk theory.** Will's standing rule applies: "Do not present your added laws as my theory." Every assumption no ruling supplies is marked **ADDED**; rulings are cited by number (CANON §0). This file merges the 35 Wave 1 candidates (W1/L01–L10) into 14 clusters. It does **not** score them. Lean status is as reported by Wave 1 and checked here only by listing theorem names and `sorry` uses in `lean-test/Obelisk/Deep/` (one `sorry`: `span_twoSided_pos`, reported UNPROVED).

Source of truth for the structured result: `W2/clusters.json` (this file is rendered from it).

## Membership map

| W1 candidate | Lens | Cluster |
|---|---|---|
| L01-duality-a | Convex geometry and duality | C01 |
| L06-interior-c | The interior and its residual | C01 |
| L01-duality-c | Convex geometry and duality | C01 |
| L06-interior-b | The interior and its residual | C02 |
| L07-order-b | Order and causal structure | C02 |
| L07-order-a | Order and causal structure | C02 |
| L06-interior-a | The interior and its residual | C03 |
| L02-measure-d | Measure and integral geometry | C03 |
| L01-duality-b | Convex geometry and duality | C04 |
| L07-order-d | Order and causal structure | C04 |
| L08-symmetry-c | Scales and symmetry | C04 |
| L02-measure-c | Measure and integral geometry | C05 |
| L10-critic-b | Critic: structural holes | C05 |
| L05-stigmergy-b | Shared-state coordination (stigmergy) | C06 |
| L10-critic-c | Critic: structural holes | C06 |
| L07-order-c | Order and causal structure | C06 |
| L05-stigmergy-a | Shared-state coordination (stigmergy) | C07 |
| L05-stigmergy-c | Shared-state coordination (stigmergy) | C07 |
| L04-work-a | Work, energy, information | C08 |
| L04-work-b | Work, energy, information | C08 |
| L09-windows-b | Windows, gluing and scale | C09 |
| L04-work-c | Work, energy, information | C09 |
| L03-dynamics-a | Dynamics and attractors | C10 |
| L03-dynamics-b | Dynamics and attractors | C10 |
| L09-windows-a | Windows, gluing and scale | C11 |
| L03-dynamics-c | Dynamics and attractors | C11 |
| L09-windows-c | Windows, gluing and scale | C11 |
| L02-measure-a | Measure and integral geometry | C12 |
| L08-symmetry-a | Scales and symmetry | C12 |
| L02-measure-b | Measure and integral geometry | C13 |
| L10-critic-a | Critic: structural holes | C13 |
| L08-symmetry-d | Scales and symmetry | C13 |
| L09-windows-d | Windows, gluing and scale | C13 |
| L03-dynamics-d | Dynamics and attractors | C14 |
| L08-symmetry-b | Scales and symmetry | C14 |

| Cluster | Title | Members |
|---|---|---|
| C01 | The interior fixed from A by the self-dual pairing: dual interior, exclusion, and opposition coordinates | L01-duality-a, L06-interior-c, L01-duality-c |
| C02 | One closure, two boundaries: the interior the expressions generate themselves (span or reach), with a two-sided H1 theorem | L06-interior-b, L07-order-b, L07-order-a |
| C03 | The two-number interface: exterior and interior residuals, net versus distance, and the interior's own scale | L06-interior-a, L02-measure-d |
| C04 | What the 45° means: the surface bisects the quarter-plane between the axis and A's level (three characterizations) | L01-duality-b, L07-order-d, L08-symmetry-c |
| C05 | The gap as an integral of boundary departures (Pappus/Steiner form): compatibility and height enter L3 with a definite weight | L02-measure-c, L10-critic-b |
| C06 | The erasure law: a positive reading needs an earlier place to be uncovered, and A10 says what that can be | L05-stigmergy-b, L10-critic-c, L07-order-c |
| C07 | The state space as the shared medium: buried expressions are silent, and monotone coordination has a self-consistent end state | L05-stigmergy-a, L05-stigmergy-c |
| C08 | Required work as a measure on the residual: the density field and the removal potential (stigmergy as non-modular cost) | L04-work-a, L04-work-b |
| C09 | The surface at infinite distance: the log-gap, closure work, and two independent routes to H1 | L09-windows-b, L04-work-c |
| C10 | The reference gap: what settled agents make the gap read, and H1 read in full (approached and never reached) | L03-dynamics-a, L03-dynamics-b |
| C11 | Composing readings across windows: the n-sum, the forced linear form under a container, and L2 as the only datum that does not glue | L09-windows-a, L03-dynamics-c, L09-windows-c |
| C12 | Internal motion as the motion the gap cannot see: retreat and advance, and turning about the axis | L02-measure-a, L08-symmetry-a |
| C13 | The residual's lean: the first directional mode, its forced form, the four-pole profile, and circulation as swept area | L02-measure-b, L10-critic-a, L08-symmetry-d, L09-windows-d |
| C14 | What circulation requires: locked rays and a handed law | L03-dynamics-d, L08-symmetry-b |

## Duplicates and near-duplicates resolved

- **Dual interior found twice** (L01-a, L06-c → C01): same pairing at A, same region, same one-expression formula (L01-a's IRV with ρ = 1/a equals (π/3)·f(a)), same 45° rest-point theorem.
- **Two-sided accounting found twice** (L06-a, L02-d → C03): the same (exterior, interior) interface in its two placements (A5 dropped / inner region with A5 kept).
- **Pappus/Steiner form of the gap found twice** (L02-c, L10-b → C05); the near-A bound is tightened to πεη(ε + η).
- **Rotation invisibility proved twice** (`rotation_invisible` in L02Measure.lean and `L3_rigid_turn` in L08Symmetry.lean → C12).
- **Return neutrality = additivity** (L03-c, L09-a → C11): return-neutral lists are equivalent to Cauchy additivity; both prove the global no-go and the linear form under a cutoff, and both land on the cylinder as the full-scale member.
- **Log-gap found twice** (L09-b, L04-c → C09): the required work under an inverse-gap density is exactly c·ℓ.
- **The A10 split into radial motion and turnover found twice** (L03-d → C14; L10-c → C06). Each stays where its main theorem lives; the shared split is cross-referenced in both.
- **The 45° fold seen three times** (L08-c's fold; the mirror across r + h = 1 noted in L02-b and L02-d) → C04.
- **Domination = enclosure** (L07-c, L05-b → C06): the reach rule's domination order is L05-b's `Encloses` for the reach closure.

## Cross-cluster links worth keeping in view

- **C01 vs C02 — one discriminating test.** For a finite state with every expression on the surface, C01 (dual interior) predicts interior residual 0; C02 (span or reach) predicts > 0. Both report through C03's interface.
- **C02 → C06/C07.** The reach rule is a closure rule, so the erasure law (C06) and the silent-buried theorem (C07) apply to it; its shadowing is `buried_silent` in that instance. It is **not** radial (C05's formula does not apply) and **not** dominance-respecting (`level_antichain`), so under it a positive reading can come from a pure outward move.
- **C04 is the common root of several 45° facts** used elsewhere: C01's rest-point theorem (self-duality face), C05's weight 1 − h = cone radius and C02's half-departure ceiling (exchange face), C03/C02 mirror remarks (fold face).
- **C06 + C07 together:** to approach A through a shared medium, a system must both build and erase (monotone coordination only grows the residual; any shrink exhibits an uncovered earlier place).
- **C07 vs C08:** two formal faces of the stigmergy conjecture — through the response to the drawn state space (no form for work needed) and through the configuration-dependent cost of removal (a form for work).
- **C09 ↔ C10 ↔ C11:** ℓ is the second exit from the gluing trilemma (composes with no container); H1 in full (C10) is 'ℓ from the start is unbounded above'; E4 and closure work are two bounds on ℓ.
- **C12 → C13 → C14:** what L3 cannot see (gap-blind motion, turning) → the instrument that sees direction (the lean, the four-pole profile, circulation) → what any circulation requires (locked rays, a handed law).

## Decisions these clusters would put to Will (none is taken here)

- Whether the interior is fixed from A by duality (C01), generated by the expressions' own closure (C02), or declared (C03 option a); and whether A5 stays (C03 a) or goes (C03 b, then net versus distance for L3).
- Whether H1's encoding should be strengthened to H1-full, 'approached and never reached' (C10).
- Whether readings should compose across windows (C11: forces a container and a linear n, the cylinder at full scale) or a cutoff-free companion such as ℓ (C09) is wanted beside L3.
- Whether A10 is read across moments (a content's ray never changes between moments) — used by C06 and C14.
- Whether 'internal motion' maps to all gap-blind motion or only to its turning core (C12).
- Whether n must be continuous at 0 (C10 side finding: A11 admits a discontinuous n under which tiny changes read L3 > ½).

---

## C01. The interior fixed from A by the self-dual pairing: dual interior, exclusion, and opposition coordinates

**Members:** L01-duality-a, L06-interior-c, L01-duality-c

### Plain statement (merged)

Take A as the origin and compare places by the angle between their directions from A, measured in the common unit of height and distance (G10). Two places oppose each other when that angle is more than a right angle. The dual interior of a state is the part of the cone that no expression of the state opposes; the interior residual is the rest of the cone. The expressions fix it from outside: it needs no new primitive, no new region and no drawing rule. (Computed from the whole state space instead of the expressions alone, it can only be smaller, and under the hull and shadow rules the two agree.) Because the 45° cone is its own dual: the dual interior always lies inside the cone; it is the whole cone exactly when every expression sits on the surface; it shrinks as expressions are added or move outward; any expression off the surface carves a wedge out of it, even one that adds no exterior volume, so the interior registers single expressions the gap can miss; the central axis is never carved. One expression at height h and distance r from the axis carves the fraction f(a) = (arccos a − a√(1−a²))/π of the cone, with a = (1−h)/r: 0 on the surface, rising to ½. Exterior residual plus interior residual equals the volume of the symmetric difference between the state space and its dual interior: the total gap is the state space's distance from being its own dual. The same pairing gives the interior coordinates. Every off-axis place splits in exactly one way into a reference part, on the surface line in its own direction, minus an opposing part, on the surface line in the opposite direction; the two are perpendicular at A, and the opposing part lies inside the cone at a depth below A of half the departure. Summing the opposing parts of a state gives an opposition point inside the cone, at a depth of half the total departure, pointing opposite the departure-weighted mean direction. Only at 45° does the reference equal its own dual interior. A5, T9, L3 and the State Law are untouched.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `⟨⟨q,p⟩⟩ := ⟨x_q, x_p⟩ + (1 − h_q)(1 − h_p)` | ADDED: the pairing at A, the dot product of two places' positions measured from A (horizontal position, depth below A) |
| `Opp(p, q) :⟺ ⟨⟨q, p⟩⟩ < 0` | p and q oppose: seen from A their directions are more than a right angle apart (L06-c's word: p excludes q) |
| `I(σ) := {q ∈ cone : ∀ e ∈ config σ, ⟨⟨q, place e⟩⟩ ≥ 0} = cone ∩ (cone ∪ P(σ))*` | ADDED: the dual interior, the part of the cone no expression opposes; by self-duality it is the dual of the cone plus the expressions, cut to the cone |
| `Ibar(S) := {q : 0 ≤ h_q ≤ 1, ∀ p ∈ S, ⟨⟨q,p⟩⟩ ≥ 0};  cone ⊆ S ⇒ Ibar(S) ⊆ cone;  Ibar(S(σ)) ⊆ I(σ), equal under the hull and shadow rules` | the same construction from the whole state space lies in the cone (proved: dualIn_subset_cone) and is never larger than the expressions-only version (derived) |
| `Ibar(cone) = cone;  S ⊆ S′ ⇒ Ibar(S′) ⊆ Ibar(S);  P₁ ⊆ P₂ ⇒ I(P₂) ⊆ I(P₁)` | the whole cone at rest; it shrinks as the state space or the set of expressions grows (proved: dualIn_cone, dualIn_anti, inner_antitone) |
| `cone ⊆ S ⇒ (Ibar(S) = S ⇔ S = cone)` | only the reference equals its own dual interior (proved: dualIn_eq_self_iff) |
| `slope k:  {q ∈ dual(K_k) : h_q ≤ 1} = K_k ⇔ k = 1;   (∀ p, p ∉ K_k ⇔ p opposes some point of K_k) ⇔ k = 1` | both rest-point properties hold only at 45° (proved: restingInterior_iff, mirror_iff; two forms of Research.lean's selfDual_iff) |
| `p strictly beyond the surface ⇒ (−x_p/‖x_p‖, h = 0) ∈ cone \ Ibar(S)` | one expression off the surface always carves the interior, even when it adds no exterior volume (proved: dualIn_detects) |
| `S Δ Ibar(S) = (S \ cone) ∪ (cone \ Ibar(S));   TG := vol(S Δ Ibar S) = gap + IRV` | total gap = exterior residual + interior residual = distance from self-duality (proved: symmDiff_dualIn) |
| `IRV := vol(cone \ I);   ι := IRV/(π/3) ∈ [0, 1]` | ADDED: interior residual volume and its fraction of the cone's total volume; no cutoff needed |
| `one expression: ι = f(a),  a = (1 − h)/r,  f(a) = (arccos a − a√(1 − a²))/π` | the carved share depends on departure relative to the height remaining to A: 0 on the surface, up to ½ (derived; Monte Carlo agreement in both lenses) |
| `max_e f(a_e) ≤ ι(σ) ≤ min(1, Σ_e f(a_e));   (0, h) ∈ I(σ) for every h ∈ [0,1]` | the union's share lies between the largest single share and the sum; the axis is never carved |
| `p = p⁺ − p⁻,  p⁺ := ((r+s)/2)(x_p/r, 1),  p⁻ := ((r−s)/2)(−x_p/r, 1),  ⟨⟨p⁺, p⁻⟩⟩ = 0   (r = ‖x_p‖, s = 1 − h_p)` | ADDED names: reference part and opposing part, perpendicular at A (proved: split; Moreau's decomposition against the self-dual cone) |
| `p beyond the surface ⇒ p⁻ ∈ cone,  depth(p⁻) = departure(p)/2` | the opposing part is an interior place half the departure below A (proved: pminus_mem) |
| `Ω(σ) := Σ_e p_e⁻ ∈ cone,  depth(Ω) = (Σ_e departure e)/2,  direction(Ω) = − (departure-weighted mean direction)` | ADDED aggregate, the opposition point: on the surface iff all departing expressions share a direction, on the axis iff departures balance (proved: oppositionPoint) |
| `interior q off the axis:  q = λ₊ c(θ) + λ₋ c(θ+π),  λ± = (1 − h_q) ± axisDist_q` | each interior place is a unique balance of two opposite surface lines (c(θ) is the surface line's unit generator); signed departure is −λ₋ (a reading, not a ruling) |

### How the members combine, cautions, falsifiers carried

DUPLICATE: L01-a's dual interior and L06-c's exclusion region are the same object found by two lenses: same pairing, same region, same 45° characterization, same one-expression formula (L01-a writes IRV = (arccos(1/ρ) − (1/ρ)√(1 − 1/ρ²))/3 with ρ = 1/a, which is (π/3)·f(a)). WHAT THE MERGE ADDS: L06-c shows the region depends on expression places alone, so no drawing rule is needed; L01-a adds the total-gap identity (outer + inner residual = distance from self-duality) and the detection of zero-volume expressions; L01-c adds coordinates for the interior and one aggregate point, from the same pairing. CAUTIONS: (1) f depends on relative departure a = (1−h)/r, so across heights it can reverse the departure order (h = 0.9, d = 0.1 gives f ≈ 0.196; h = 0, d = 0.2 gives f ≈ 0.040). It must never be used as compatibility (A12/T12). (2) Ω is one aggregation choice (a linear sum) among several. (3) L01-a's Mahler/Blaschke–Santaló trade-off, vol(shadow) × vol(Ibar) ≥ 3/4, is stated by that lens and was not re-checked here. (4) Ω̂ is a candidate aggregate direction for E6; C13's residual lean is a different aggregate. (5) The nearest-reference map p ↦ p⁺ is a canonical 'return' direction for S48 agents that selects no dynamics. H1 READING: under the hull or shadow rule with finitely many expressions, the interior residual is zero exactly when the gap is zero (E3 P3), so H1 has a reading on the interior side that needs no drawing rule: the interior residual is never zero. DISCRIMINATING TEST against C02: for a finite state whose expressions all sit on the surface, C01 predicts interior residual 0 and C02 predicts > 0. Reports through C03's two-number interface with A5 kept. FALSIFIERS CARRIED: HY-L01a (interior and exterior residuals change in opposite directions over some windows; stratified fluid columns, polarimetry streams); HY-L06c (interior effects track relative, not absolute, departure; test bed: real 2×2 density matrices, where the cone is the PSD cone); HY-L01c (Ω̂ winds opposite to the expressions in rotating media, e.g. spiral waves in excitable chemical media). PRIOR WORK: dual cones, bipolar theorem, Farkas; Moreau 1962; second-order-cone spectral decomposition; entanglement witnesses; Fréchet–Nikodym distance. Will's words 'actual reality inside the cone' fit only as an application reading (§8), not theory.

### Open items served

- the interior and its residual
- meaning of the 45° angles
- measurement
- drawing rule for the state space (the interior side needs none)
- H1 (Will's hypothesis)
- internal motion / directional circulation / endogenous cycles
- cross-axiom frame

### ADDED assumptions

- ADDED: Euclidean pairing with A as origin and depth below A as the second coordinate (uses G10's common unit)
- ADDED: reading 'more than a right angle apart at A' as opposition/exclusion (word choice)
- ADDED: the dual interior I(σ) (or Ibar(S)) as the interior's inner boundary
- ADDED: IR, IRV, ι and TG = vol(S Δ Ibar S) as named quantities
- ADDED: reference part p⁺, opposing part p⁻, opposition point Ω and its direction Ω̂ as named objects
- ADDED: linear summation of opposing parts as the aggregate
- ADDED: reading interior places as balances of opposite surface lines (a reading, not a ruling)
- ADDED (not proposed): any use of IRV or TG inside L3

### Rulings touched

- §2/C05 'No additional modeled interior is required merely because the reference cone has an interior' (reopened by Will's 2026-10-11 direction; the candidate adds no interior primitive)
- M21 history 'no need to model the interior' (kept as history)
- A5, G08/S50, T9, S45 and the State Law: untouched
- A12/T12: the carved share f must never be called compatibility
- G10/S49: used (the result depends on 45° and on the common unit)
- S41, S49: A is only the origin; nothing computes A; no expression at the apex
- S13/S47/A13: opposing parts and Ω are derived interior places, not expressions
- S19/S44: Ω is not L2 and never computes L2
- S27: no dynamics selected
- S25/S26: the word 'observation' avoided

---

## C02. One closure, two boundaries: the interior the expressions generate themselves (span or reach), with a two-sided H1 theorem

**Members:** L06-interior-b, L07-order-b, L07-order-a

### Plain statement (merged)

Let one closure rule act on the state's expression places. Applied to the places together with the cone, it draws the state space, the outer boundary. Applied to the places alone, it draws what the expressions themselves generate, and the part of the cone this misses is the interior residual. Two closures come from the geometry with no parameter. The span is all weighted mixtures of the expressions, meaningful because height, direction and departure are true scales; its outer version is E3's hull rule. The reach is the cone's own 45° order: q is within reach of p when q lies in the downward copy of the cone hung from p. This is a partial order, and the reference cone is exactly A's reach. Its outer version (A's reach plus each expression's reach) makes A5–A8 consequences of one definition. An expression already within reach of A or of another expression changes nothing (shadowing), so only maximal expressions shape the gap, and the upper boundary is the lowest 45°-slope roof over A and the expressions. Under the reach, each expression reaches a fixed volume πh³/3 set by its content's height alone; departure only moves that volume between inside the cone and the residual outside. All of it is inside at zero departure, some of it while departure ≤ 2h, and the reach into the cone stops at height h − d/2. No expression is at the apex (A13), so a finite state never reaches a neighbourhood of A, and its interior residual is always positive: an interior counterpart of H1, proved. Under the span, A is reached only as the balance point of top-level expressions that surround the axis, which forces exterior residual, and finitely many expressions can never close the exterior and interior residuals together (stated, not yet proved). Both results hold with A5 kept, because the outer boundary includes the cone and the inner one does not. As an application reading only (§8), not theory, this matches 'only approximated or constructed': interior places are generated from outside expressions, and A is never one of them.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `D : Set Point → Set Point, extensive, monotone, idempotent` | ADDED class: a closure rule on sets of places; two instances, conv (span) and ↓ (reach) |
| `q ≼ p :⟺ ‖x_q − x_p‖ ≤ h_p − h_q` | ADDED: q is within reach of p (inside the 45° downward cone hung from p); a partial order (proved: reach_refl, reach_trans, reach_antisymm) |
| `cone = {q : h_q ≥ 0, q ≼ A}` | the reference cone is exactly A's reach (proved: mem_cone_iff_reach) |
| `S_D(σ) := D(P(σ) ∪ cone) ∩ slab;   I_D(σ) := D(P(σ)) ∩ cone` | ADDED: outer boundary (with the cone) and inner region (without it) from one closure |
| `ext(σ) := vol(S_D(σ) \ cone);   int(σ) := vol(cone \ I_D(σ));   ι := int/(π/3)` | the two residuals, reported through C03's interface |
| `S_↓(σ) = ↓A ∪ ⋃_e ↓place(e) satisfies A5–A8 for finite σ` | the reach rule draws an admissible state space (proved: reachStateSpace, subset_reachRule, reachRule_finite_volume) |
| `place(e) ≼ A ∨ place(e) ≼ place(e′) ⇒ S_↓(σ) = S_↓(σ \ {e})` | shadowing: a covered expression adds nothing (proved: reachRule_insert_shadowed; the general closure form is C07's buried_silent) |
| `S_↓(σ) = {(x, z) : 0 ≤ z ≤ max(1 − ‖x‖, max_e (h_e − ‖x − x_e‖))}` | the region under the lowest 45°-slope roof over A and the expressions (derived; McShane extension with constant 1) |
| `vol(↓p) = π h_p³/3;   in(e) + out(e) = π h_e³/3` | each expression's reach volume is fixed by its height; departure only splits it between inside and outside the cone (derived; Lean target) |
| `↓p ∩ cone ≠ ∅ ⇔ d_p ≤ 2h_p;   q ∈ cone ∧ q ≼ p ⇒ h_q ≤ h_p − d_p/2` | reach into the cone stops at departure twice the height; departure lowers the reach ceiling by half its amount (proved: reaches_cone_iff, reach_ceiling) |
| `P finite, outside, no apex ⇒ ∃ c < 1, {q ∈ cone : h_q > c} ⊆ cone \ I_↓(σ);   so int ≥ (π/3)(1 − c)³ > 0` | a finite state never reaches A's neighbourhood: the interior counterpart of H1 (proved: apex_neighbourhood_unreached) |
| `apexPt ∈ conv P ⇔ 0 ∈ conv{x_e : h_e = 1};   apexPt ∈ conv P ⇒ ext > 0` | under the span, A is reached only as the balance of top-level expressions around the axis, and those lie off the cone (derived) |
| `P finite, outside ⇒ 0 < vol(conv P Δ cone)` | finitely many expressions never close both residuals (stated in L06Interior.lean as span_twoSided_pos; UNPROVED, sorry) |
| `A5 kept: ext(S_hull) = 0 ⇒ every departure is 0 (E3 P3) ⇒ conv P is an inscribed polytope ⇒ int > 0` | the two-sided result survives with A5 kept (derived; needs the same unproved polytope step) |
| `under ↓ the gap is not monotone in a single departure` | cost: an expression moving toward the surface can enlarge the gap by leaving a higher expression's reach; moving outward into such a reach can shrink it (see C06) |

### How the members combine, cautions, falsifiers carried

L06-b and L07-b answer the same question (what inside the cone does a state fix when every expression is outside?) with the same structure: the expressions' own generated region, drawn without the cone, whose shortfall of the cone is the interior residual. Both obtain a positivity theorem from A13. L07-a supplies the matching outer boundary for the reach, so the reach order draws both boundaries from one relation; the span's outer version is E3's hull. WHAT THE MERGE ADDS: L06-b as written drops A5, but its two-sided positivity holds with A5 kept (outer boundary with the cone, inner without). So the merged form touches only §2's 'No additional modeled interior...' sentence and M21 history, not A5. DIFFERENCES between the two instances: under the reach the interior residual is positive for every finite state whatever the exterior; under the span it can vanish, but only at the price of exterior residual. The reach rule is a closure rule, so C06 and C07 apply to it. It is NOT radial (a far expression's reach can form a separate stretch on one horizontal ray), so C05's formula does not apply to it. It is not dominance-respecting (level_antichain), which changes C06's routes. DISCRIMINATING TEST against C01: a finite state with every expression on the surface. C02 predicts interior residual > 0; C01 predicts 0. FALSIFIERS CARRIED: HY-b2 (finitely many zero-departure expressions always leave some interior unreached; mixing systems such as colour reproduction from primaries or feedstock blending); HY-b1 (the best n-expression two-sided gap falls no faster than about c/n); HY-L07b (a part's coverage of the reference falls as departure rises and is zero beyond twice its height; covering or growth toward a fixed form); L07-a's three predictions (base-level expressions never move the gap; a shadowed expression can move without changing it; moving toward the surface can enlarge it). PRIOR WORK: Carathéodory, Krein–Milman, polytope approximation (Macbeath, Gruber, Böröczky), colour gamuts; the causal past J⁻ and the McShane–Whitney extension (from memory, unverified); covariogram log-concavity.

### Open items served

- the interior and its residual
- drawing rule for the state space
- H1 (Will's hypothesis)
- measurement
- meaning of the 45° angles
- the apex as A (its geometric role)

### ADDED assumptions

- ADDED: closure-rule class for drawing (extensive, monotone, idempotent)
- ADDED: the span, convex hull of places in the Cartesian embedding of (height, direction, axis distance); true scales (G18/G29) support it, the embedding is added
- ADDED: the reach relation applied to places other than A
- ADDED: the reach rule as a candidate drawing rule (a candidate, like the cylinder)
- ADDED: the inner region I_D and the names ext, int, ι
- ADDED: finitely many (or bounded) expressions per state
- ADDED (span-only variant as L06-b wrote it): A5 dropped and the two-sided gap

### Rulings touched

- §2/C05 'No additional modeled interior is required...' and M21 history (superseded only if Will rules)
- §12, G08/S50: drawing rule stays open; candidates only
- A5–A8: kept; under the reach rule they become consequences
- A13/S49: used (the apex is reserved for A)
- S41: nothing computes A
- G25/S50 and T17: H1 stays a hypothesis for the ruled gap; the interior counterpart is a separate theorem
- G04/S46: the reach order is within a moment; height is not time
- S26/S50: aggregate distinct from single departures (the reach rule's non-monotonicity is consistent with this)
- E3: refined
- S25/S26: the word 'observation' avoided

---

## C03. The two-number interface: exterior and interior residuals, net versus distance, and the interior's own scale

**Members:** L06-interior-a, L02-measure-d

### Plain statement (merged)

Whatever fixes the interior (C01, C02 or a declared inner region), the theory then carries two residuals: the exterior residual (state space beyond the cone, today's gap) and the interior residual (the part of the cone not filled). There are two places to put the interior. (a) Keep A5 and add a separate inner region inside the cone. Then, in the volume distance that already makes the gap a distance, the cone sits exactly between the inner region and the state space: distance(inner region, state space) = interior residual + exterior residual. (b) Drop A5 and let the state space itself leave part of the cone uncovered. Then G08's own formula, vol(state space) − vol(cone), becomes exterior minus interior, a net that can be negative, while the distance to the cone is exterior plus interior. The two can disagree in sign within one window, so the choice is Will's. Today's theory is exactly the case 'interior residual = 0'. The interior side has its own scale. The interior residual can never exceed the cone's volume π/3, so ι = interior residual/(π/3) lies in [0, 1], and any change in it divided by π/3 lies in [−1, 1] with no chosen cutoff, unlike the exterior, which needed the cylinder. Signed departure, axis distance + height − 1, extends inside the cone (0 on the surface and at A, −1 at the centre of the base). One volume function V(s) = (π/3)[(1 + s)³ − max(s, 0)³] gives the volume of all places with signed departure at most s, on both sides of the surface.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `ext(σ) := vol(S(σ) \ cone) = gap;   int(σ) := vol(cone \ I(σ)) ∈ [0, π/3]` | exterior and interior residuals; I is the inner region in (a), or the state space itself in (b) |
| `ι(σ) := int(σ)/(π/3) ∈ [0, 1]` | the interior residual against the cone's total volume |
| `(a)  I ⊆ cone ⊆ S ⇒ vol(I Δ S) = vol(S Δ cone) + vol(cone Δ I)` | with A5 kept, the cone lies metrically between inner region and state space: the distances add (proved: between) |
| `(b)  A5 dropped: vol(S Δ cone) = ext + int;   vol S − π/3 = ext − int;   cone ⊆ S ⇔ int = 0` | with A5 dropped, the distance is the sum and G08's formula is the net; A5 holds exactly when there is no interior residual (proved: twoSided_eq, net_eq, A5_iff_intRes_empty) |
| `ext 0.3 → 0.1 and int 0 → 0.3:  net 0.3 → −0.2 (shrank),  distance 0.3 → 0.4 (grew)` | under (b) the net and the distance can give L3 opposite signs in one window |
| `int ≤ π/3;   −1 ≤ (int(I_{t′}) − int(I_t))/(π/3) ≤ 1` | the interior side is bounded by the cone itself, so its change needs no chosen cutoff (proved: intRes_le_cone, interior_le_cone, interior_change_bounded) |
| `L3_int(W) := (int_{t′} − int_t)/(π/3)` | CANDIDATE interior reading, positive when the interior residual shrinks (same sign convention as G12); outside the State Law |
| `S ⊆ cylinder ⇒ vol S/π = 1/3 + (2/3)ε − (1/3)ι,   ε := ext/(2π/3)` | the state space's share of the cylinder = cone share + exterior share of the room − interior share of the cone |
| `\|ext S₁ − ext S₂\| + \|int S₁ − int S₂\| ≤ vol(S₁ Δ S₂)` | a move of the state space splits into an outside part and an inside part, each bounding its own residual's change (target: split_motion; sharpens gap_change_le) |
| `s(p) := axisDist p + height p − 1;   V(s) = (π/3)[(1 + s)³ − max(s, 0)³],  s ≥ −1;   s(A) = 0,  s(base centre) = −1` | ADDED: signed departure inside the cone and one volume function across the surface; V(0) = π/3 |
| `V′ and V″ continuous at s = 0;  V‴ jumps from 2π to 0` | in volume the surface first shows at third order (the slab ceiling cuts off the apex cap) |

### How the members combine, cautions, falsifiers carried

L06-a and L02-d are the same accounting layer in its two possible placements. L02-d keeps A5 and adds a separate inner region; the cone then sits metrically between inner region and state space. L06-a drops A5; G08's own formula then reads as a net, and T9 fails under the net reading. WHAT THE MERGE ADDS: one interface (ext, int, ι) through which C01, C02 or any declared inner region reports, plus a list of exactly the decisions it leaves to Will: (1) placement (a) or (b); (2) under (b), whether L3 reads the net, the distance, or the exterior only; (3) whether an interior reading exists at all (it sits outside the State Law; S45 selects no n). SHARED FINDING: the interior is bounded by the cone itself (π/3), so it needs no chosen cutoff, while the exterior needed the cylinder. C04's fold gives a third, fold-invariant scale (dvol/r) on which cone and room weigh the same (π each). STRUCTURAL PARALLEL: C12's retreat/advance is the same kind of split of a symmetric difference, across time instead of across the surface; together they make a signed residual measure whose total variation is motion. FALSIFIERS CARRIED: HY-a (exterior and interior residuals move in opposite directions in some windows of eroding or growing boundaries; if they never do, the net/distance choice changes nothing); the betweenness test (strict inequality vol(I Δ S) < vol(I Δ cone) + vol(cone Δ S) shows the inner region reaches outside the cone or the state space fails to contain it). PRIOR WORK: Fréchet–Nikodym metric; metric betweenness (Menger); false-positive/false-negative volumes in segmentation scoring; Archimedes' cone : hemisphere : cylinder.

### Open items served

- the interior and its residual
- normalization formula (a cutoff-free interior side)
- measurement
- drawing rule for the state space (every rule must now report two numbers)

### ADDED assumptions

- ADDED: either an inner region I ⊆ cone (one new geometric primitive, A5 kept) or A5 dropped
- ADDED: ext, int, ι as named objects
- ADDED: the choice of net versus distance reading of the gap (under b)
- ADDED: L3_int as a candidate interior reading, outside the State Law
- ADDED: signed departure inside the cone (S49 defines departure only on or beyond the surface)
- ADDED: the name 'inner region' (avoids the 'observation' collision with records, S25/S26)

### Rulings touched

- A5/G08/S50: kept under (a), dropped under (b)
- T9 (residual volume ≥ 0): fails under the net reading in (b), holds under the distance reading
- §2/C05 'No additional modeled interior is required...' and M21 history: superseded only if Will rules
- S45/G11: no n selected; the interior reading is a candidate only
- A13/S49: no expression placed inside the cone
- S41: nothing computes A
- S25/S26: 'observation' avoided

---

## C04. What the 45° means: the surface bisects the quarter-plane between the axis and A's level (three characterizations)

**Members:** L01-duality-b, L07-order-d, L08-symmetry-c

### Plain statement (merged)

In any vertical plane through the axis, the region between the axis and A's level is a quarter-plane, measured by distance from the axis and depth below A. The cone's surface is the line where these two are equal, and at 45° (only there) that line bisects the quarter-plane. Three properties follow, and each is proved to hold only at 45°. (1) Self-duality. Seen from A, the cone is the largest region of directions in which no two directions make more than a right angle. A narrower cone leaves out directions that nothing in it opposes; a wider one contains opposed pairs. Departure is then the greatest opposition from a point of the base, reached at the opposite direction, and it extends inside the cone as a negative number. (2) Exchange. Departure is equally three things: the horizontal excess beyond the surface; the drop in height that would bring the place within A's reach; and the rise of the apex needed to reach the place. These agree only at 45°, so height and horizontal distance trade one for one. Departure's level sets are copies of the surface (a null coordinate). (3) Fold. Swapping depth below A with distance from the axis, keeping direction, is a symmetry only at 45°. It fixes the surface (A included), turns departure into its negative, sends the axis to A's level and the base disk to the cylinder wall, and exchanges the cone's interior with the room between cone and cylinder. Within the slab it is defined exactly on the cylinder candidate {departure ≤ height}. Consequences: the cylinder is the fold-closed part of the slab, midway in departure between the cone {d ≤ 0} and the anchored shell {d ≤ 2h}, inside which an expression's reach still meets the cone. On the fold's own scale (volume divided by distance from the axis) the cone and the room weigh the same. The surface lines of opposite poles meet at A at a right angle (already T15); the surface lines of poles a quarter-turn apart meet at 60°.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `meridian coordinates (r, s) := (axisDist, 1 − h),  r ≥ 0, s ≥ 0;   slope-k surface r = k·s;   45° ⇔ k = 1 ⇔ the surface is the bisector r = s` | the quarter-plane between the axis and A's level, and the surface line in it |
| `K_k ⊆ K_k* ⇔ k ≤ 1;   K_k* ⊆ K_k ⇔ k ≥ 1;   both ⇔ k = 1` | no two directions opposed / no unopposed direction left out: both hold only at 45° (proved: acute_iff, maximal_iff, acute_and_maximal_iff; cf. selfDual_iff) |
| `∀ y ∈ cone: −⟨⟨y, p⟩⟩ ≤ s_y · d(p),  equality at y* = (−x_p/‖x_p‖, base)` | departure is the greatest opposition from a base point, reached at the opposite direction (proved: opposition_le, opposition_attained) |
| `d(p) = ‖x_p‖ − (1 − h_p) = min{δ ≥ 0 : (x_p, h_p − δ) ≼ A} = min{δ ≥ 0 : p ≼ (0, 1 + δ)}` | departure = horizontal excess = height drop needed = apex rise needed (derived; at slope k the excess is k times the shortfall, so they agree only at k = 1) |
| `{d = c} = surface of ↓(0, 1 + c)` | departure's level sets are copies of the reference surface (a null coordinate) |
| `anchored(p) :⟺ ∃ q ∈ cone, q ≼ p ⟺ d(p) ≤ 2h_p` | ADDED predicate: p's reach still meets the cone (proved: reaches_cone_iff) |
| `{d ≤ 0} ⊂ {d ≤ h} ⊂ {d ≤ 2h};  volumes π/3, π, 7π/3;  rooms 0, 2π/3, 2π` | cone ⊂ cylinder ⊂ outer edge of the anchored shell; the cylinder is midway in departure |
| `fold(h, θ, r) := (1 − r, θ, 1 − h),  defined on {r ≤ 1} = {d ≤ h}` | ADDED object: swap depth below A with distance from the axis, keep direction; its domain in the slab is exactly the cylinder (proved: fold_domain, cylinder_iff_departure_le_height) |
| `fold ∘ fold = id;   d(fold p) = −d(p);   fold p = p ⇔ d(p) = 0;   r = 0 ⇒ height(fold p) = 1` | the fold is its own inverse, negates departure, fixes exactly the surface, sends the axis to A's level (proved: fold_fold, departure_fold, fold_eq_self_iff, fold_axis) |
| `reflection across r = k·s keeps the quarter-plane ⇔ k = 1` | the fold exists only at 45° (proved: reflMer_quadrant_iff) |
| `μ_fold := dvol/r is fold-invariant;   μ_fold(cone) = μ_fold(room) = π` | ADDED scale: on it the cone's interior and the room balance (by plain volume the room is twice the cone) |
| `angle at A between surface lines of opposite poles = 90°;   of poles a quarter-turn apart: cos = 1/2, angle 60°` | the first is T15 (apex angle 90°) restated; the second follows from (u₁·u₂ + 1)/2 with u₁ ⊥ u₂ |
| `fold correspondence (HYPOTHESIS): residual ∩ cylinder = fold(interior residual)` | ADDED hypothesis: what is unfilled at depth δ inside shows as residual at departure δ outside |
| `calibration (candidate): an application sets its height-to-horizontal unit ratio so that its reference is self-dual` | ADDED candidate rule for measurement; the same self-dual units for every A |

### How the members combine, cautions, falsifiers carried

Three lenses found three characterizations of 45°. Merged, they are three faces of one fact: the surface line bisects the meridian quarter-plane between the axis and A's level. The dual-cone face is L01-b, which is also C01's rest-point theorem and Research.lean's selfDual_iff; the new part of L01-b is the reading (largest unopposed region from A) and the opposition formula for departure, not the self-duality itself. The order face is L07-d; it appears again as C05's Pappus weight (the height remaining to A equals the cone's radius only at 45°) and as C02's half-departure ceiling (at slope k the ceiling is h − d/(2k)). The reflection face is L08-c; L02-b and L02-d noticed the same mirror (the half-sections of cone and room are mirror triangles across r + h = 1). HONESTY: L01-b's 'opposite poles' surface lines are perpendicular at A' is T15 restated, not new. 'No third pole pair fits at 60° to all four' is L01-b's claim and was not re-checked here. COST of the fold: it does not keep content rays (A10), so it is a map of places, not of content, and fold images are interior places, not expressions (S13/S49). FALSIFIERS CARRIED: mostly mathematical (a non-45° cone with any of the three properties; ruled out in Lean). Empirical: HY-L01b (polarimetry: in self-dual units the most negative intensity of a noisy Stokes estimate is departure/2, at the opposite polarization angle; this checks a mapping, §8); HY-L08c (persistent expressions satisfy departure ≤ height); L07-d's check (departure measured as a horizontal excess and as a height deficit should have ratio 1). Will's G10 remark ('the perfect angles have some meaning... Maybe Pythagorus knew') gets candidate meanings only. PRIOR WORK: Barker & Foran on self-dual cones as maximal acute cones (details unverified); null coordinates and c = 1; Kelvin inversion (closest analogue to the fold); Stokes cone and Malus's law.

### Open items served

- meaning of the 45° angles
- normalization formula (a geometric reason for the cylinder cutoff)
- the interior and its residual (a fold-invariant scale)
- measurement (self-dual calibration)
- cross-axiom frame (the same units for every A)
- drawing rule for the state space (the cylinder as the fold-closed extent of the slab)

### ADDED assumptions

- ADDED: Euclidean pairing with A as origin
- ADDED: reading 'more than a right angle at A' as opposition (word choice)
- ADDED: the reach relation applied to places other than A
- ADDED: the anchored predicate
- ADDED: the fold as an object and its invariant scale μ_fold = dvol/r
- ADDED (hypothesis): the fold correspondence between interior residual and residual inside the cylinder
- ADDED (candidate only): self-dual calibration of the height-to-horizontal unit ratio
- ADDED: reading the cylinder against the anchored shell

### Rulings touched

- G10/S49: candidate meanings for the open remark on the angles; nothing ruled changes
- T15 (apex angle 90°, slant √2): the perpendicular-poles statement is T15 restated
- G29/S49 'a placement, not a claim of independence': perpendicularity is between the surface lines of one axis's poles at A, not an independence claim; wording must stay careful
- G11/S45: the cylinder stays a candidate; it gains a geometric reason, not a ruling
- G09/S49, A10/G24: why departure is horizontal is explained, not changed
- §2/C05: the fold needs no modeled interior; it supplies a map if the interior is pursued
- S13/S49: fold images are interior places, not expressions; the apex is fixed
- A10/S51: the fold does not keep content rays
- S40: untouched

---

## C05. The gap as an integral of boundary departures (Pappus/Steiner form): compatibility and height enter L3 with a definite weight

**Members:** L02-measure-c, L10-critic-b

### Plain statement (merged)

Consider drawing rules whose state space meets each horizontal ray from the axis in one stretch starting at the axis. Every convex rule containing the cone qualifies, so both E3 rules do. For these rules the state space is described by one number per ray of the surface: how far its boundary sits beyond the surface, the boundary's departure (the same quantity as an expression's departure, read at a boundary place). The gap is then exactly the integral over rays of: departure × (height remaining to A + half the departure). This joins the separately ruled gap (S50) and departure/compatibility (S51) in one formula. Consequences: (1) If the boundary departure falls (compatibility rises) on every ray, L3 ≥ 0 for every admissible normalization, and L3 > 0 if it falls on a positive-measure set of rays. The converse fails. (2) Height enters the gap with weight 1 − h. Departures near the material end count at first order; those near A count only at second order, so the gap is first-order blind to departures near A. (3) Uniform departure δ gives gap πδ(1 + δ); the slab ceiling removes exactly the apex cap. (4) For a fixed first-order load, the least gap comes from departure proportional to 1 − h, i.e. a wider cone through A. (5) H1 reads per ray: the gap is never zero iff, at every moment, the boundary departure is positive on a positive-measure set of rays. (6) Only at 45° does the weight 1 − h equal the cone's radius, so horizontal departure and height to A trade one for one in the gap.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `Radial(S) :⟺ ∀ h θ, S ∩ ray(h, θ) = {r ∈ [0, ρ_S(h, θ)]}` | ADDED class, not a selection: one stretch per horizontal ray, starting at the axis |
| `convex S ⊇ cone ⇒ Radial(S)` | the hull and shadow rules are in the class (the reach rule is not; see C02) |
| `D_S(h, θ) := ρ_S(h, θ) − (1 − h) ≥ 0` | the boundary's departure on each ray (S49's departure, read at a boundary place) |
| `Radial(S) ⇒ gap(S) = ∫₀¹ ∫₀^{2π} D_S · (1 − h + D_S/2) dθ dh` | Pappus form of the gap (proved for axisymmetric continuous D: pappus_symm; the full (h, θ) form is a target) |
| `D ≡ δ ⇒ vol(S) = π/3 + πδ + πδ²,  gap = πδ(1 + δ)` | uniform departure: a Steiner-type polynomial; the slab ceiling removes exactly the apex cap πδ³/3 (proved: volume_shell, shell_gap) |
| `rawChange W = ∫∫ (D_{t′} − D_t) · (1 − h + (D_{t′} + D_t)/2)` | L3's argument as a weighted sum of departure decreases |
| `D_t ≤ D_{t′} on every ray ⇒ rawChange ≥ 0 ⇒ L3 ≥ 0;  strict on a positive-measure set ⇒ L3 > 0` | a compatibility gain on every ray gives a non-negative reading; the converse fails (band_mono proves the monotonicity in the axisymmetric case) |
| `e on ray (h, θ) ⇒ departure(e) ≤ D_S(h, θ)` | every expression lies within the boundary (A6) |
| `D ≤ η, supported in heights [1 − ε, 1] ⇒ gap ≤ πεη(ε + η)` | near A the gap is second-order in departure (tight form; L10-b states the looser 2πεη(ε + η/2)) |
| `Λ := ∫∫ (1 − h) D ⇒ gap ≥ Λ + (3/(4π)) Λ²,  equality iff D = c(1 − h)` | for a fixed first-order load the least gap is a wider cone through A (Cauchy–Schwarz) |
| `gap = 0 ⇔ D = 0 a.e.;   H1 ⇔ at every moment D > 0 on a positive-measure set of rays` | H1 read per ray |
| `δ*(σ) := (√(1 + 4·gap/π) − 1)/2` | the uniform departure with the same gap: the gap on the departure scale; not a normalization |

### How the members combine, cautions, falsifiers carried

DUPLICATE: L02-c (measure lens) and L10-b (critic lens) derived the same integral independently. WHAT THE MERGE ADDS: L02-c brings the uniform-shell polynomial (proved), the extremal profile, the per-ray H1 and δ*; L10-b brings the near-A blindness, the 45° remark, and the axisymmetric Lean proofs (pappus_symm, band_mono). CORRECTION: the near-A bound is tightened to πεη(ε + η); L10-b's bound is valid but loose. CLASS: Radial holds for convex rules containing the cone. It fails for the reach rule (C02), whose far expressions can make a second stretch on one ray; there the formula needs a sum over stretches. LINKS: the weight 1 − h equalling the cone's radius is C04's exchange face; negative D (inside the cone) gives an interior shortfall per ray if C03's two-sided gap is ruled; the monotone theorem here is a per-ray special case of C06's two-sided certificate. FALSIFIERS CARRIED: HY-c (in systems settling at a steady gap, the steady boundary departure is closer to proportional to 1 − h than to any profile rising with height; under the ADDED variational reading only); the consistency check (a window where D fell on every ray but the recorded L3 ≤ 0 shows records and declared drawing rule are inconsistent; alpha-shape rules with overhangs are the natural counterexample class). PRIOR WORK: Steiner's formula, quermassintegrals, mixed volumes; radial functions of star bodies (Lutwak's dual Brunn–Minkowski theory); Pappus–Guldinus. Difference: the offset is horizontal departure (S49) truncated by the ruled slab, so the polynomial is quadratic, and the output is a sign theorem for L3.

### Open items served

- drawing rule for the state space (a class with a computable gap)
- measurement
- H1 (Will's hypothesis)
- meaning of the 45° angles
- the interior and its residual (negative boundary departure, if a two-sided gap is ruled)

### ADDED assumptions

- ADDED: the Radial class of drawing rules (both E3 candidates meet it)
- ADDED: reading Place.departure at the state space's boundary places (not expressions) as the aggregate expression's departure
- ADDED: a measurable boundary-departure field
- ADDED: δ* as a companion quantity
- ADDED (not a law, S27): any variational or dynamic reading of the extremal profile

### Rulings touched

- S49/G09: departure, used on the boundary
- S50/G08: the gap
- §12: drawing rule stays open; only a class is assumed
- S51/A12/G24: compatibility; no formula selected; S31, compatibility is not entailment
- G25/S50: H1 stays a hypothesis
- S45: L3 unchanged; only its argument is rewritten
- G10/S49: the 45° sides

---

## C06. The erasure law: a positive reading needs an earlier place to be uncovered, and A10 says what that can be

**Members:** L05-stigmergy-b, L10-critic-c, L07-order-c

### Plain statement (merged)

Take any closure-type drawing rule: the state space is the closure of the expressions' places together with the cone, where closing keeps what it is given, is monotone, and changes nothing when repeated. The hull, shadow and reach rules all qualify. Then the gap can shrink across a window only if some place occupied at the window's start lies outside the state space at its end: some earlier trace is uncovered ('erased'). The shrink is at most the volume of the earlier state space that the later one no longer covers. The same lemma read in both directions gives a two-sided certificate that needs no volumes: if every end place lies in the start state space, the gap did not grow (L3 ≥ 0); if every start place lies in the end state space, the gap did not shrink (L3 ≤ 0). This holds for every admissible normalization, and V has the same sign. A history in which every later state space still covers every earlier place ('sedimentary') never shrinks its gap, so every reading along it is ≤ 0. Under the reach rule each check is a single inequality between two places, height difference against horizontal distance. A10 says what erasure can be made of. Content fixes its ray, so between two records places change only by re-expression along the same ray or by turnover (a content expressed at one record only); no content migrates in height or direction. For rules in which a place further out on the same ray covers the nearer one (the hull and shadow rules: 'dominance-respecting'), a positive reading therefore needs a content that ceased to be expressed, or a content re-expressed closer to the surface. The reach rule is closure-type but not dominance-respecting: at one height no place reaches another. So even an outward move of one content uncovers its old place, and a positive reading can come from an outward move into a higher expression's reach. This splits the drawing-rule candidates into two families with different observable consequences.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `D closure operator on sets of places;  drawn(X) := D(X ∪ cone)` | ADDED class: hull, shadow and reach are instances |
| `Encloses(Y, X) :⟺ X ⊆ drawn(Y)  ⇒  drawn(X) ⊆ drawn(Y)` | covering the old places covers the whole old state space (proved: drawn_subset_of_encloses) |
| `Encloses(Y, X) ∧ vol(drawn Y) < ∞ ⇒ gap(X) ≤ gap(Y)` | no erasure, no shrink (proved: no_shrink_of_encloses) |
| `gap(Y) < gap(X) ⇒ ∃ p ∈ X, p ∉ drawn(Y);   gap(X) − gap(Y) ≤ vol(drawn X \ drawn Y)` | every shrink exhibits an uncovered earlier place, and the shrink is at most the uncovered volume (proved: shrink_needs_erasure, shrink_le_erased) |
| `W = (t′, t]:  P(t) ⊆ drawn(P(t′)) ⇒ L3 ≥ 0;   P(t′) ⊆ drawn(P(t)) ⇒ L3 ≤ 0` | two-sided ordinal certificate for every admissible n (proved: sedimentary_window_L3_nonpos; gap_le_of_dominated for the reach rule) |
| `Sedimentary(P) :⟺ ∀ k, Encloses(P(k+1), P(k))  ⇒  k ↦ gap(P k) monotone and every reading has L3 ≤ 0` | ADDED name for a history property; such histories never read positive (proved: sedimentary_gap_monotone, sedimentary_L3_nonpos) |
| `reach rule: σ ⊑ τ :⟺ ∀ e ∈ σ, place e ≼ A ∨ ∃ e′ ∈ τ, place e ≼ place e′` | domination under the reach rule is Encloses, checked pair by pair (proved: reachRule_mono_of_dominated) |
| `σ_t ⊑ σ_t′ ∧ ∃ maximal start place e′ with h > 0, d > 0, place e′ ∉ S_↓(σ_t) ⇒ L3 > 0` | strict version under the reach rule (derived) |
| `A10: expresses e = expresses e′ ⇒ height and direction of e and e′ agree (at any moments)` | no migration: between records only re-expression along a ray, or turnover |
| `Persist, Ceased, Appeared;  Inward(c) :⟺ c's outermost departure fell` | ADDED bookkeeping of contents between the two records |
| `X ≼_ray Y :⟺ ∀ p ∈ X ∃ q ∈ Y, same height and direction, ‖q₁‖ ≥ ‖p₁‖;   DomResp(D) :⟺ (X ≼_ray Y ⇒ drawn X ⊆ drawn Y)` | ADDED: dominance along rays, and the rules that respect it; hull (proved: hull_mono_of_dominated, hull_gap_mono_of_dominated) and shadow (derived) |
| `DomResp(D) ∧ L3(W) > 0 ⇒ Ceased ≠ ∅ ∨ ∃ c ∈ Persist, Inward(c)` | the two routes to a positive reading (target on the Placement level) |
| `h_q = h_p ∧ q ≼ p ⇒ q = p` | each height is an antichain of the reach order, so the reach rule is not DomResp (proved: level_antichain) |
| `rawChange = Δ_re + Δ_turn` | optional exact split of the change between re-expression and turnover (ADDED, symmetric two-order form) |

### How the members combine, cautions, falsifiers carried

L05-b (erasure for closure rules), L07-c (domination certificate for the reach rule) and L10-c (the A10 routes) are one result at three levels of generality. L07-c's domination is exactly L05-b's Encloses for the reach closure, applied in the other direction to certify L3 ≥ 0. L10-c says what an erased trace must be under dominance-respecting rules. WHAT THE MERGE ADDS: (i) a two-sided certificate valid for every closure rule; (ii) an answer to L10-c's open item 'L07's reach rule to be checked': it fails (level_antichain), and a pure outward move can give a positive reading there; (iii) agreement of vocabularies: inward re-expression and cessation are exactly the ways a persisting place gets uncovered under DomResp rules, so L10-c's two routes are L05-b's erasure made concrete. EMPIRICAL FORK: under hull or shadow, positive readings require a ceased content or an inward move; under the reach rule, outward moves can also produce them. Observed windows therefore discriminate between drawing-rule families. LINKS: C07 (deposition-only stigmergy reads L3 ≤ 0; approaching A through a shared medium requires erasure); C08 (erased volume could be charged against density if density gets a form; a pointer, not a law); C05 (per-ray monotone case); C14 (the same A10 split constrains circulation). H1 is independent: this is about the direction of change, not whether the gap reaches zero. FLAG FOR WILL: A10 is read across moments (a content's ray does not change between moments); its wording supports this, but no ruling states it. FALSIFIERS CARRIED: a well-formed positive L3 in a window where every start place still lies in the end state space refutes that application's declared closure rule or its record accuracy; HY-b (deposition-only systems read positive only in windows with removal or inward motion of frontier expressions); L10-c's HY (with no content appearing or ceasing, every positive reading coincides with some content moving closer to the surface); L07-c's (a reach-dominated window whose independently observed gap grew counts against the reach rule). Systems: deposition-only collective construction, sediment or crystal growth against a fixed reference form, tracked oscillators relaxing toward a reference, staged assembly recorded part by part. PRIOR WORK: closure operators and antimatroids (Edelman–Jamison); ACO pheromone evaporation (Dorigo); Landauer erasure; Price equation and shift-share splits; Hoare powerdomain order.

### Open items served

- stigmergy
- drawing rule for the state space (a classification with observable consequences)
- governing dynamics (a constraint every law must meet under a class of rules)
- measurement (an ordinal certificate: what measurement must place)
- internal motion / directional circulation / endogenous cycles (the A10 split)
- §5 work/energy laws (a geometric face of 'reducing residual costs')

### ADDED assumptions

- ADDED: closure-operator (hull-type) class of drawing rules
- ADDED: the state space as a function of the state's places (S50 says it surrounds them, not that they determine it)
- ADDED: 'sedimentary' as a named property of a history, never asserted of all systems
- ADDED: the dominance relation along rays and the DomResp class
- ADDED: a content's ray does not change between moments (A10 read across moments; flag)
- ADDED: a content's outermost departure as its re-expression measure when it has several expressions at one moment
- ADDED: the reach rule, for the pairwise certificate
- ADDED: finitely many expressions per state; finite volume of each drawn state space
- ADDED (optional): the symmetric two-order split of rawChange

### Rulings touched

- §12, G08/S50: drawing rule stays open; a class, not a selection
- S45/A11/G12: holds for every admissible normalization
- S42/T4: V's sign follows L3's
- S44/G16, G13/T11: read from the two records only; accurate records assumed
- S30/§5: residual change linked to geometry only; no work law
- G25/S50: H1 independent
- S27: no driving law selected
- A10/S51: used across moments (flag)
- S24: cessation is content passing to statelessness
- S34/S37: stigmergy and internal motion stay conjectures
- G04/S46: no time axis

---

## C07. The state space as the shared medium: buried expressions are silent, and monotone coordination has a self-consistent end state

**Members:** L05-stigmergy-a, L05-stigmergy-c

### Plain statement (merged)

Read the stigmergy conjecture's 'shared object' as the state space that everything in one A's space shares; its boundary is the aggregate expression (S24/S50). A cluster is screened when its next places depend on everything else only through that shared state space. Stigmergy is screening plus real dependence: a step changes the state space, and that change alters what the cluster does next. Under any closure-type drawing rule three things follow. (1) Buried expressions are silent. An expression already inside the state space drawn around the rest leaves no trace: it changes neither the state space nor the gap, so it cannot steer any screened cluster. Only frontier expressions carry coordination. The drawing rule fixes which expressions are silent, so observed silence identifies the rule. (2) Joint residual. Clusters that coexist can enclose residual that neither encloses alone, so the gap is not a sum over agents. (3) End state of monotone coordination. If the response is monotone (more enclosed structure never leads to fewer places; 'positive' stigmergy in the literature's word), a least self-consistent configuration exists: it reproduces itself when its state space is drawn and responded to. Building up from the cone alone climbs toward it and stays inside it, and the gap never decreases along the way. Every reading along the build is therefore ≤ 0, and the gap is capped by the self-consistent configuration's gap. So a system whose coordination through the medium ever brings its aggregate closer to A must contain a non-monotone (inhibiting) response or an erasure (C06). The same non-monotonicity is necessary for cycles carried by the medium. The self-consistent configuration is a candidate reference state for the joint pattern (S48); whether it attracts is not proved.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `P_g(s) := {place e : e ∈ config s, expresses e ∈ cluster g};   S(s) := drawn(P(s)) = D(P(s) ∪ cone)` | the places of agent g's expressions at moment s, and the shared state space drawn by a closure rule (ADDED) |
| `Screened(g) :⟺ ∃ next_g, ∀ s ⋖ s⁺, P_g(s⁺) = next_g(P_g(s), S(s))` | ADDED: g's next places depend only on its own places and the shared state space (step moments) |
| `Stigmergic(g) :⟺ Screened(g) ∧ ∃ X, S₁ ≠ S₂, next_g(X, S₁) ≠ next_g(X, S₂)` | the shared state space actually changes what g does next |
| `Buried(Q \| R) :⟺ Q ⊆ drawn(R)  ⇒  drawn(Q ∪ R) = drawn(R) ∧ next_g(X, drawn(Q ∪ R)) = next_g(X, drawn R)` | buried places leave no trace in the medium, the gap or any screened response (proved: buried_silent, buried_cannot_steer) |
| `Exposed(p \| X) :⟺ drawn(X \ {p}) ≠ drawn(X)` | frontier places: the only ones whose change can carry coordination |
| `drawn(X) ∪ drawn(Y) ⊆ drawn(X ∪ Y)` | joint residual: coexisting clusters can enclose residual that neither encloses alone |
| `Rsp : Set Point →o Set Point (monotone);   Φ(X) := Rsp(drawn X)` | ADDED: one step, draw the shared state space and respond to it; Φ is monotone |
| `X* := lfp Φ,   Φ(X*) = X*` | a self-consistent configuration exists (Tarski) (proved: stigmergic_fixed_point) |
| `X_k := Φ^k(∅) ⊆ X*;   k ↦ gap(X_k) monotone;   gap(X_k) ≤ gap(X*)` | the build from the cone alone stays inside X*, and its gap only grows, up to X*'s (proved: build_le_lfp, build_gap_monotone, build_gap_le_lfp) |
| `L3 > 0 on a step ⇒ a non-monotone response or an uncovered earlier place on that step` | approaching A through the medium needs inhibition or erasure (corollary, with C06) |
| `multi-agent:  Φ(X)_g := Rsp_g(drawn(⋃_h X_h)) on the product lattice` | ADDED: each agent responds to the state space all agents draw together; the fixed point is a joint configuration |

### How the members combine, cautions, falsifiers carried

L05-a gives the medium and its silent set; L05-c gives its end state and the direction of change. They share the closure class and the screening hypothesis, so merged they state stigmergy end to end: what carries it (frontier expressions), where monotone coordination ends (the self-consistent configuration), and what it cannot do without inhibition or erasure (shrink the gap). LINKS: C02's reach-rule shadowing is buried_silent in that instance. C06 supplies the erasure half: 'to approach A through a shared medium, a system must both build and erase'. C08 is the other formal face of the same conjecture (the cost of removal depends on the residual configuration). C10 can use the fixed point as a candidate reference state. Unlike E5, this needs no form for work: it reads 'work changes a shared object' as 'a step changes the state space' (ADDED reading). The closest formal relative of the cycle corollary is the monotone-systems result (Hirsch, Smith): monotone flows have no attracting non-trivial cycles. FALSIFIERS CARRIED: buried-steering test (a cluster's next placements change when another cluster's buried expressions change: screening fails or the drawing rule is finer than declared); a monotone-response system with a positive reading during its build; sustained positive readings in shared-structure coordination with no inhibiting or erasing response to be found. Systems: termite or robotic collective construction, trail systems where the decay rate can be set to zero, self-assembly by irreversible attachment. PRIOR WORK: Heylighen (PW23); Theraulaz–Bonabeau; aggregative games and mean-field coupling; Markov-blanket screening; Tarski–Knaster and Kleene; niche construction. Difference: the aggregate is a geometric closure around a fixed cone, not a sum, so it silences every buried point exactly and creates joint residual no part owns.

### Open items served

- stigmergy
- drawing rule for the state space (silence identifies the rule)
- measurement (silence as an observable)
- governing dynamics (a theorem about a class of dynamics, none selected)
- internal motion / directional circulation / endogenous cycles (non-monotonicity is necessary for medium-carried cycles)
- the interior and its residual (the cone is always enclosed: part of the medium, never a trace)

### ADDED assumptions

- ADDED: the state space as a function of the state's places
- ADDED: the closure-type (hull-type) drawing-rule class
- ADDED: screening, i.e. the dynamics factors through the drawn state space
- ADDED: step moments (S46 allows them) or a continuous analogue
- ADDED: monotone response (a hypothesis about a system, the 'positive stigmergy' case)
- ADDED: product lattice for the multi-agent form
- ADDED: reading 'work changes a shared object' as 'a step changes the state space'; no form for work is defined

### Rulings touched

- S34/S37: stigmergy conjecture served, not changed
- S50/§12: drawing rule a class, not a selection
- A5, A6: kept by construction
- S27: next_g and Rsp arbitrary within their classes; no law selected
- S46: step moments
- S47: screening is across moments; agents are not inside one state
- S48: the fixed point is offered only as a candidate reference state; nothing computed from agents; L2 untouched
- S30: no work law

---

## C08. Required work as a measure on the residual: the density field and the removal potential (stigmergy as non-modular cost)

**Members:** L04-work-a, L04-work-b

### Plain statement (merged)

S30 says that density describes the energy required to reduce a unit of residual space. Give that sentence a definite mathematical form: a density field over the exterior. The energy required to remove a region of residual is then the density added up over that region, and the 'work gap' is the energy to bring the whole residual down to the cone. S30's two prose sentences become exact theorems: 'the same change in residual volume can require different work' and 'a reduction in the work required does not, by itself, reduce the residual volume' each hold exactly when the density is not uniform. Next, let the cost of removing a piece of residual depend on what residual remains: the removal potential. Three cases separate exactly. With no interaction, each piece has a fixed cost. With interaction through a potential, removing one piece changes later costs, but the total work between two configurations does not depend on the order; required work is the drop of a potential, and equivalently every two-step square of removals closes. With no potential, order matters, and a closed cycle of configurations carries net work. The stigmergy conjecture ('work changes a shared object or environment, and that change affects subsequent work') becomes exactly a failure of modularity: a removal changes the cost of later removals. The shared object is the residual configuration. The curvature of the cost splits 'approach gets dearer' (consonant with H1) from 'approach gets cheaper' (self-reinforcing). Lack of a potential gives internal motion and endogenous cycles a work signature: net work per cycle. No driving law, drawing rule or normalization is used.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `ρ : exterior → [0, ∞), measurable, locally integrable;   ν_ρ(E) := ∫_E ρ dvol` | ADDED: a density field, energy per unit residual volume at each place; ν_ρ(E) is the energy to remove region E |
| `Req(S → S′) := ν_ρ(S \ S′) for S′ ⊆ S;   Γ_ρ(σ) := ν_ρ(S_σ \ cone);   ΔΓ(W) := Γ_ρ(t′) − Γ_ρ(t)` | required work of a reduction, the work gap, and its change over a window (positive when it fell, like L3) |
| `ρ uniform ⇒ sign ΔΓ = sign rawChange;   ρ non-uniform ⇒ ∃ windows with ΔΓ > 0 and rawChange < 0` | S30's two sentences hold exactly when density is not uniform (proved in finite-cell form: uniform_density_same_sign, nonuniform_opposite_signs) |
| `(equal residual removed ⇒ equal work, for all reductions) ⇔ ∃ k, ρ = k a.e.` | the continuum characterization (target) |
| `\|∇ departure\| = √2 off the axis;   vol(E) = (1/√2) ∫ Area(E ∩ {d = δ}) dδ` | departure shells are evenly spaced parallel 45° surfaces (coarea); a departure-only density sees a state space only through its shell-area profile |
| `optional: ρ(p) = φ(height p, departure p)` | ADDED: a density fixed by the cone alone cannot depend on direction (rotation is the only symmetry) |
| `cells C, volumes v(c) > 0, X ⊆ C;   ρ(X, c) ≥ 0` | ADDED: a partition of the residual into cells, and the energy to remove cell c when configuration X remains |
| `pathWork(X, [c₁ … c_m]) := Σ_k ρ(X_k, c_k),  X_{k+1} = X_k \ {c_k}` | total required work of removing cells in that order |
| `Sq(X, a, b) :⟺ ρ(X, a) + ρ(X \ a, b) = ρ(X, b) + ρ(X \ b, a)` | the two-step square closes: a then b costs what b then a costs |
| `Pot(Φ) :⟺ ∀ X c, ρ(X, c) = Φ(X) − Φ(X \ c)  ⇒  pathWork depends only on the end configurations` | with a potential, order does not matter (proved: pathWork_potential, pathWork_order_free) |
| `¬ Sq(X, a, b) ⇒ pathWork is order-dependent;   (∀ squares close) ⇒ ∃ Φ  [target: potential_of_squares]` | a failed square shows path dependence (proved: square_failure_path_dependent); the converse is the remaining target |
| `NoStig :⟺ ∀ X Y c, ρ(X, c) = ρ(Y, c)  ⇔  Φ modular;   Stig :⟺ ∃ X a b, ρ(X \ a, b) ≠ ρ(X, b)` | no interaction is case a's fixed density; stigmergy is a removal changing a later removal's cost |
| `Dearer :⟺ ρ(X \ a, b) ≥ ρ(X, b);   Cheaper :⟺ ρ(X \ a, b) ≤ ρ(X, b)` | each removal makes the rest no cheaper, or no dearer (the curvature of Φ) |
| `ADDED reversible regrowth: regrowing c from X \ c to X releases ρ(X, c);  then net work around a closed cycle ≠ 0 ⇔ no potential` | the work signature of cycles (used only for the cycle statement) |

### How the members combine, cautions, falsifiers carried

L04-b generalizes L04-a: a's configuration-independent density is b's no-interaction case, with the modular potential Φ(X) = Σ_{c ∈ X} ρ(c)·v(c). Merged, one object carries the §5 work form, the stigmergy conjecture and a work invariant for cycles. CAUTION (CANON rule 5): A-a1 (required work is additive over disjoint regions) and A-a2 (no energy to remove a zero-volume region) are work/energy structure the theory does not select, so the whole cluster stays a candidate. LINKS: C07 is the response-mediated face of stigmergy, this is the cost-mediated face; C06's erased volume is what a density would be charged against; C09 aggregates the density over the gap (the energy route to H1); E5 gets the form for work it was blocked on, without choosing E5's F or Π. FALSIFIERS CARRIED: interface-dominated systems (droplets, foams, soap films, crystal facets) where required work scales with boundary area swept, not volume removed (A-a2 fails, no volume density exists); two orders of the same reduction requiring different work (A-a3 fails; b applies); a system with independently established stigmergy in which every removal cost is unchanged by neighbouring removals (the identification with non-modular cost fails there): collective construction, crystal growth at step edges, channel incision. PRIOR WORK: pressure-volume work, Radon–Nikodym, Federer's coarea formula, exergy (PW26); gradient theorem and exact differentials; Carathéodory integrability; Monderer–Shapley potential games (an exact potential exists iff every 4-cycle closes, the same square condition); submodular set functions. Difference: the state graph is the lattice of residual configurations of one A's space bounded by the cone, and the costs are required energies.

### Open items served

- §5 work/energy laws
- stigmergy
- internal motion / directional circulation / endogenous cycles (net work per cycle)
- governing dynamics (conservative versus non-conservative classes, none selected)
- measurement
- the interior and its residual (possible extension: available capacity as a measure on the interior; flagged only)

### ADDED assumptions

- ADDED A-a1: required work is additive over disjoint swept regions (a measure)
- ADDED A-a2: removing a zero-volume region requires no energy (absolute continuity, so a density exists)
- ADDED A-a3: density independent of the rest of the state space (dropped in the removal-potential part)
- ADDED A-a4 (optional): rotation symmetry ρ = φ(height, departure)
- ADDED A-b1: a partition of the residual into cells (or the continuum form over measurable subsets)
- ADDED A-b2: the configuration-dependent cost rule ρ(X, c)
- ADDED A-b3: reversible regrowth, for the cycle-work statement only; otherwise an HY2-type 'supplied ≥ required' bookkeeping, also ADDED

### Rulings touched

- S30: density given a form; the five quantities (L2, capacity, supplied work, required work, residual change) kept distinct
- Core.lean Density (would become a field)
- S34/S37: a formal statement of the stigmergy conjecture, not a proof and not adopted
- S27: no driving law
- S31: added constructions do not enter the general theory
- G08/S50, A5, A8, T9: used
- E5: supplies its missing form for work
- S48 and Q1/E1: only if cycle work is used as an agent invariant

---

## C09. The surface at infinite distance: the log-gap, closure work, and two independent routes to H1

**Members:** L09-windows-b, L04-work-c

### Plain statement (merged)

Measure a window's change by how many times the gap was divided: ℓ(W) = ln(gap at t′ ÷ gap at t). ℓ adds exactly over chained windows. It is unchanged when all gaps are rescaled by one factor, so it compares windows, regions and nested agents of very different size. For every admissible normalization it has L3's sign and is zero exactly when L3 is. It is finite on every window exactly when no record shows a zero gap: H1 is precisely its domain, and the surface lies at infinite ℓ-distance. Two independent routes to H1 then read as bounds on ℓ. Dynamic route: E4's Lipschitz condition is exactly a linear speed limit, ℓ(W) ≤ L·|W| (this needs a metric on moments). Energetic route: if the energy required per unit of gap reduced grows like c/g as the gap g closes, the required work of a window is exactly c·ℓ(W). Each halving of the gap then costs the same c·ln 2, closing the gap needs unbounded energy, and any history with finite work budget B keeps the gap above g₀·e^(−B/c). The exponent is sharp: with density ~ g^(−α), closure costs unbounded energy exactly when α ≥ 1. So 'approached, never reached' becomes 'bounded ℓ-speed' or 'bounded ℓ-budget'. Approach in every tail (H1 in full, C10) means ℓ measured from the start is unbounded above. Across disjoint regions, the whole's ℓ lies between the parts'. ℓ is a companion quantity, not L3: it depends on both end gaps, not on their difference alone, so it can never be an admissible normalization, and S45 is unchanged.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `ℓ(W) := ln gap(t′) − ln gap(t),  defined iff both gaps > 0` | the log-gap change of a window |
| `ℓ(W₁ ∪ W₂) = ℓ(W₁) + ℓ(W₂);   ℓ(c·g₀, c·g₁) = ℓ(g₀, g₁), c > 0` | adds over chained windows and is unit-free (proved: logGap_glue, logGap_scale) |
| `∀ admissible n:  (0 < ℓ ⇔ 0 < L3) ∧ (ℓ = 0 ⇔ L3 = 0)` | never disagrees with L3 in sign (proved: logGap_sign_eq_L3) |
| `H1 on records ⇔ ℓ finite on every window;   gap(t) → 0 ⇔ ℓ((t₀, t]) → +∞` | the surface is a boundary at infinite ℓ-distance (reads H1, asserts nothing) |
| `H1Full ⇔ (∀ s, gap s > 0) ∧ sup_t ℓ((t₀, t]) = +∞` | approach in every tail, in ℓ terms (with C10) |
| `ADDED metric on moments:  gap(t) ≥ gap(t′)·e^(−L\|W\|) ⇔ ℓ(W) ≤ L·\|W\|` | E4's bound and HY1 are a linear speed limit on ℓ (proved: logGap_le_iff_retention) |
| `ρ̄ : (0, g_max] → [0, ∞);   Req(g₀ → g₁) := ∫_{g₁}^{g₀} ρ̄(g) dg;   W*(g₀) := lim_{ε→0⁺} Req(g₀ → ε)` | ADDED: aggregate density at gap g, required work between two gaps, and the closure work |
| `ADDED: supplied work over a stretch ≥ required work of its net reduction` | bookkeeping candidate (HY2-type), not a law |
| `W*(g₀) = ∞ ⇒ ∀ B < ∞ ∃ δ > 0: every history from g₀ with supplied work ≤ B keeps gap ≥ δ` | finite work leaves a positive floor (proved: gap_floor_of_divergent) |
| `ρ̄ = c/g ⇒ Req = c·ln(g₀/g₁) = c·ℓ,  gap ≥ g₀·e^(−B/c);   ρ̄ ~ g^(−α): W* = ∞ ⇔ α ≥ 1` | inverse-gap density: required work is c times the log-gap; exponent 1 is the sharp boundary (proved: work_inverse_density, gap_floor_of_budget) |
| `e^(−ℓ(W)) = Σ_C w_C · e^(−ℓ_C(W)),  w_C = gap_C(t′)/gap(t′)  ⇒  min_C ℓ_C ≤ ℓ ≤ max_C ℓ_C` | across regions the whole lies between its parts (proved for two regions: mediant_between) |
| `ADDED ratio dependence: f(gap(t)/gap(t′)) strictly monotone and additive over chains ⇒ f(ρ) = −k·ln ρ, k > 0` | ℓ is the unique additive ratio measure up to a factor (target, unproved) |

### How the members combine, cautions, falsifiers carried

L09-b and L04-c reached the same quantity from two lenses: L09-b as the unique unit-free reading that composes, L04-c as the required work under an inverse-gap density. Merged, one quantity has two physical readings, and the two known sufficient conditions for H1 (E4's dynamic one and the energetic one) become two bounds on ℓ. L04-c also supplies the reason the scale-free log-ratio cannot be an admissible n (it depends on both gaps). The information reading (Szilard/Landauer, the residual as the volume of positions not yet excluded) uses an ideal-gas pattern the theory does not select (§7); it is ADDED and only a reading. LINKS: C11 (ℓ is the second exit from the gluing trilemma, composing with no container); C10 (H1 in full stated in ℓ); C08 (ρ̄ aggregates C08's density over states with gap g). FALSIFIERS CARRIED: HY-b (ℓ per window stays bounded on equal windows of a run approaching the surface; against it, a run whose ℓ per window grows without bound, e.g. a square-root law g′ = −c√g); a system approaching its reference asymptotically while measured required work per unit gap stays bounded (the asymptote is not energetic there); a gap that closes with finite recorded supplied work while measured density diverged (contradicts the bookkeeping). Systems: pore closure in sintering, relaxation of a deformed body, gas compression against a fixed reference volume, cooling toward a ground state, bit-reset experiments, annealing toward a perfect lattice. PRIOR WORK: log returns, Grönwall, rapidity, Hilbert and hyperbolic metrics (boundary at infinite distance), Nernst unattainability (Masanes–Oppenheim 2017), Landauer and Szilard, isothermal ideal-gas work, Bhat–Bernstein finite-time arrival (PW25).

### Open items served

- H1 (Will's hypothesis)
- normalization formula (a composing companion that needs no cutoff)
- §5 work/energy laws
- governing dynamics (E4 classes become ℓ-speed classes)
- measurement (across windows, regions and nested scales)

### ADDED assumptions

- ADDED (uniqueness claim only): the change measure depends on the end gaps only through their ratio
- ADDED (speed-limit statements only): a metric on moments, the same added condition as E4 (S46 gives order only)
- ADDED A-c1: density depends on the state only through the gap, or is bounded below by such a function
- ADDED A-c2: supplied work ≥ required work of the net reduction (HY2-type bookkeeping)
- ADDED A-c3 (information reading only): the inverse-gap pattern ρ̄ = c/g
- ADDED: ℓ as a companion quantity beside L3, never a replacement

### Rulings touched

- S45/G12: L3 unchanged; ℓ matches its sign convention; the log-ratio is NOT an admissible n (it depends on both gaps, not on rawChange alone)
- G25/S50: H1 stays Will's hypothesis; only sufficient conditions are given
- T9: gaps are non-negative
- S46: any metric on moments is added
- S30: the supplied/required link is a hypothesis, not selected
- §7, S31: Landauer and Nernst are prior work
- E4: restated as an ℓ-speed limit

---

## C10. The reference gap: what settled agents make the gap read, and H1 read in full (approached and never reached)

**Members:** L03-dynamics-a, L03-dynamics-b

### Plain statement (merged)

Put every agent at its reference state; the gap of that configuration is the reference gap. Consider a drawing rule that builds the state space as the cone plus one region per agent, each drawn from that agent's own expressions (union form; E3's shadow rule is one instance). Then the actual gap differs from the reference gap by at most the sum of each agent's volume displacement from its reference region. Agents tend toward their references (S48), so the gap tends to the reference gap, with no driving law selected. Late windows read almost no raw change, or the change of the references themselves. A sustained reading over long windows therefore reads reference motion (or cycles, unclustered content, or a non-local drawing rule), not the relaxation of expressions. An agent is surface-anchored when every expression of its reference state lies on the surface. Its own residual is a Lyapunov-type quantity (zero exactly at its reference) iff it is anchored. H1's words, 'the surface is an asymptotic limit', say both 'approached' and 'never reached'; the current encoding (the gap is never zero) keeps only the second, and also holds for a system that stays far from the surface forever. The full reading, H1-full: the gap is never zero, and in every tail it comes below every positive bound. Under the union form, H1-full forces every settling agent's reference onto the surface; an off-surface reference puts a positive floor under the gap. The long-run gap is then one of three cases: floor (some reference off the surface); asymptotic (all anchored, gap stays positive: H1 in full); or arrival (all anchored, gap reaches zero: H1 fails, which by E4 needs a non-Lipschitz rate or a jump).

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `S(σ) = cone ∪ ⋃_{g ∈ G} R_g(σ),  R_g(σ) built from g's own expressions only` | ADDED union-form drawing rule: the cone plus one region per agent |
| `Gref(s) := vol(cone ∪ ⋃_g R_g(r_g(s))) − π/3;   δ_g(s) := vol(R_g(σ_s) Δ R_g(r_g(s)))` | the reference gap, and how far agent g's region sits from its reference region (ADDED distance, E2 candidate 3) |
| `\|gap(σ_s) − Gref(s)\| ≤ Σ_g δ_g(s)` | the gap's distance from the reference gap is at most the sum of the agents' displacements (proved: gap_dev_le_sum_agents) |
| `∀ g, δ_g → 0 ⇒ gap − Gref → 0` | agents settling (S48 attraction) makes the gap settle on the reference gap |
| `Gref constant ⇒ ∀ ε > 0 ∃ T ∀ t′ ≤ t, T ≤ t′ ⇒ \|rawChange(t′, t)\| < ε;   in general \|rawChange − (Gref(t′) − Gref(t))\| < ε` | late windows read almost nothing, or the change of the references (proved: late_windows_small, late_windows_track) |
| `n continuous at 0 ⇒ late L3 → n(ΔGref);   \|V\| ≤ \|L3\|` | ADDED continuity at 0: the late reading is set by the references |
| `A11 admits n(x) = (x/(1 + \|x\|) + sign x)/2, discontinuous at 0` | side finding: under such an n any small positive change reads L3 > ½, so 'small change, small reading' needs continuity at 0 |
| `SurfaceAnchored(g) :⟺ ∀ e ∈ x_g(r_g), departure(place e) = 0` | the agent's reference sits on the surface (never at the apex, S49) |
| `res_g(σ) := vol(R_g(σ) \ cone) ≤ gap(σ);   \|res_g(σ_s) − res_g(r_g)\| ≤ δ_g(s)` | each agent's own residual bounds the gap from below and stays within its displacement of its reference value |
| `P3_g: res_g(σ) = 0 ⇔ every expression of g in σ has departure 0;  then SurfaceAnchored(g) ⇔ res_g(r_g) = 0` | ADDED P3 (holds for the shadow rule with finitely many expressions): the residual is Lyapunov-type exactly for anchored agents |
| `H1Full(gap) :⟺ (∀ s, 0 < gap s) ∧ ∀ ε > 0 ∀ T ∃ s ≥ T, gap s < ε` | ADDED reading of H1's words: never zero, and approached in every tail |
| `H1Full ∧ δ_g → 0 ⇒ res_g(r_g) = 0 ⇒ SurfaceAnchored(g)` | H1 in full forces every settling agent onto the surface (proved: refResidual_le_zero_of_approach, refResidual_eq_zero_of_H1Full) |
| `floor (∃ g not anchored)  \|  asymptotic (all anchored, gap > 0)  \|  arrival (all anchored, gap hits 0)` | the three long-run behaviours of the gap, classified by where the references sit |

### How the members combine, cautions, falsifiers carried

L03-a and L03-b share one setting (union-form rule, volume displacement δ_g, settling agents); b's floor result uses a's bound. Merged: the gap's long run is fixed by where the references sit (floor / asymptotic / arrival) and how they move (ΔGref). This splits 'governing dynamics' into relaxation, already fixed in kind by S48, and reference motion, the genuinely open part. QUESTIONS FOR WILL: (1) H1-full is a stronger encoding of his own H1 words; it needs his yes, and H1 stays a hypothesis. (2) Continuity of n at 0 is a question, not a conflict with A11. LINKS: C09 (H1-full in ℓ terms; the arrival case is E4's non-Lipschitz signature); C07 (the stigmergic fixed point as a candidate reference); E1/Q1 (cyclic references, pending); E8 (drifting references). The negative-L3-on-return corollary needs R_g monotone in departure (ADDED). FALSIFIERS CARRIED: every δ_g decays, yet L3 on equal late windows stays bounded away from 0 (a non-local drawing rule or unclustered content moves the gap): granular settling, lattices after strain, ecological communities or cell regulatory networks after a pulse, chemical networks approaching steady state. A declared gap tends to zero while an independently identified agent's reference has positive departure for some content (the rule is not union-form, P3 fails, or the agent is misidentified). HY-b: gaps approach zero exactly when all agents are anchored (template-guided assembly, crystal growth toward a lattice, error-correcting decoding converging to a codeword). PRIOR WORK: Lyapunov and LaSalle, Tikhonov singular perturbation and adiabatic tracking, small-gain sum bounds, Fréchet–Nikodym metric; persistence and permanence theory (Hofbauer–Sigmund, Hutson); Bhat–Bernstein finite-time arrival. Difference: no vector field; the bound holds for every dynamics; the floor is attributed to an identifiable off-surface reference.

### Open items served

- governing dynamics (relaxation versus reference motion; a long-run classification with no law)
- H1 (Will's hypothesis)
- internal motion / directional circulation / endogenous cycles (cycles, drifting references)
- drawing rule for the state space (union form; P3 as a criterion)
- measurement (what late readings measure)

### ADDED assumptions

- ADDED: union-form drawing rule S = cone ∪ ⋃ R_g
- ADDED: δ_g (symmetric-difference volume) as the distance in which 'tends toward' is read
- ADDED: full agency: top-level agents cover every expressed content
- ADDED: agents persist and settle over the run (S47 leaves persistence empirical)
- ADDED: continuity of n at 0, for the L3 form
- ADDED: P3_g for each agent's region
- ADDED: H1-full as a reading of H1's words
- ADDED: R_g monotone in departure (for the negative-L3-on-return corollary)
- ADDED: a run with a tail (moments unbounded above)

### Rulings touched

- S48/G27: used as is; attraction read in a chosen distance
- S47: agent persistence empirical; theorems conditional on it
- §12, G08/S50: drawing rule stays a candidate
- S27: no law selected
- S45/G11/A11: continuity at 0 added; a question, not a conflict
- G25/S50: proposes a stronger encoding of Will's H1 words; needs his yes; H1 stays a hypothesis (T17)
- S49, A13: anchoring on the surface, nothing at the apex
- A10/S51: used
- S44/S48: L2 never computed from agents (untouched)

---

## C11. Composing readings across windows: the n-sum, the forced linear form under a container, and L2 as the only datum that does not glue

**Members:** L09-windows-a, L03-dynamics-c, L09-windows-c

### Plain statement (merged)

Over chained windows raw change adds exactly. L3 does not. For every admissible normalization the whole window's L3 is fixed by the parts' L3 values through the n-sum (undo n on each part, add, apply n again), which is never plain addition. Asking L3 to add over chained windows is the same as asking that a cycle whose gap returns to its starting value read net zero across its windows. Both are impossible for every normalization meeting A11 on all real changes, because additivity plus a bound contradicts strict increase. Both become possible on a bounded range. If one fixed finite region (a container) holds every state space of the invocation, raw changes stay within [−R, R], with R = vol(container) − π/3, and on that range L3 adds exactly when n(x) = x/K with K ≥ R. Only K = R uses the whole scale; with the cylinder as container (R = 2π/3, the room), that is the cylinder candidate (S45). So any reading that composes needs a cutoff, which explains why the cylinder had to be a chosen cutoff. The full-scale form also needs A11's bound read on the container's range. Under a curved normalization, a pure cycle shows a net L3 that depends on where the window cuts fall. The other way out is C09's ℓ, which composes with no cutoff but is a companion, not an n. The rest of the State Law glues as well. Over a cover of a window by chained pieces, the verdict class (Absent, Inoperative, or operative) is locally constant, and the signs of L3 and V glue. L2 is the only datum that does not glue: it is received per window and never computed. With one added condition (L2 betweenness: the whole window's L2 lies between the pieces' values), V's magnitude is bracketed, and a whole-window L2 outside the pieces' range becomes cross-scale contradictory data, flagged as G02 flags incompatible pairings.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `W₁ = (t₀, t₁], W₂ = (t₁, t₂], W = (t₀, t₂]:  raw(W) = raw(W₁) + raw(W₂)` | raw change telescopes over windows chained through a shared record (proved: raw_glue, rawChange_glue) |
| `x ⊕ₙ y := n(n⁻¹x + n⁻¹y);   L3(W) = L3(W₁) ⊕ₙ L3(W₂)` | L3 glues through the n-sum; the parts' L3 alone determine it (proved: L3_glue_determined) |
| `0 ≤ L3(W₁), 0 ≤ L3(W₂) ⇒ 0 ≤ L3(W)  (strict if one is strict);  likewise V` | the sign glues (proved: L3_glue_nonneg, L3_glue_pos, V_glue_nonneg) |
| `ReturnNeutral n :⟺ ∀ lists, Σ xᵢ = 0 ⇒ Σ n(xᵢ) = 0   ⇔   n additive` | net zero over every return is the same as additivity (proved: additive_of_returnNeutral) |
| `∀ n meeting A11:  ¬ (∀ a b, n(a + b) = n a + n b)` | no admissible normalization is additive over windows, nor return-neutral (proved: no_additive_normalization, not_returnNeutral) |
| `ADDED container: ∃ K ⊇ cone, vol K < ∞, ∀ σ in the invocation, S(σ) ⊆ K;   R := vol K − π/3` | every gap lies in [0, R], every raw change in [−R, R] |
| `n(x) = x/K on [−R, R] with K ≥ R  ⇒  additive and return-neutral on [−R, R]` | linear forms compose inside their range (proved: linear_returnNeutralOn) |
| `n strictly increasing and additive on [−R, R] ⇔ ∃ c > 0, n x = c·x there;  the bound gives c ≤ 1/R` | additive means linear (target: additive_on_container_iff) |
| `K = cylinder, c = 1/R = 3/(2π)  ⇒  n = cylinderNorm on [−2π/3, 2π/3]` | the full-scale composing form is the cylinder candidate (T10); it has no extension to all of ℝ meeting A11 |
| `Σᵢ L3(Wᵢ) = L3(W) ∈ [−1, 1] for every chain, under the container normalization` | the readings of any run sum into [−1, 1] (proved: chain_sum_container) |
| `gap ≥ 0 and each of k windows shrinks by ≥ δ ⇒ k·δ ≤ gap(t₀)` | no unending run of uniform shrink, with no container (proved: chain_shrink_bound) |
| `OpThroughout(W) ⇔ ∀ i, OpThroughout(Wᵢ);  likewise L1 = 0 throughout;  so Class(W) = Class(Wᵢ)` | the verdict class is locally constant across a cover (proved for two pieces: throughout_glue, mem_glue) |
| `ADDED L2 betweenness: L2(W) ∈ [minᵢ L2(Wᵢ), maxᵢ L2(Wᵢ)]  ⇒  V(W) ∈ L3(W)·[min, max];  otherwise CrossIncompatible, flagged` | V's magnitude is bracketed; a cross-scale contradiction flag that computes no L2 |

### How the members combine, cautions, falsifiers carried

DUPLICATE: L03-c (motivated by cycles returning) and L09-a (motivated by gluing windows) prove the same theorem. Return neutrality over lists is equivalent to additivity (Cauchy): pairs (x, −x) give oddness, and triples (a, b, −(a+b)) give additivity. Both prove the global no-go and the linear form within a cutoff, and both identify the cylinder as the full-scale (saturated) member. L09-c adds the rest of the gluing calculus. WHAT THE MERGE ADDS: one structural account of the normalization item. There are exactly three exits: keep the n-sum (status quo); a container plus a linear n (the cylinder at full scale); or a companion that composes without a cutoff (C09's ℓ). DECISIONS FOR WILL: adopting composition would narrow S45 to one scale and needs his yes; L2 betweenness sits close to 'computing L2' (S44) and needs his judgment. Monotone Cauchy on an interval is standard but not yet in Lean here. FALSIFIERS CARRIED: HY-c (under the cylinder candidate, the L3 values over the chained windows of one period of a cycling agent sum to zero within record resolution, whatever the cuts; under a curved n the sum depends on the cuts); HY-a (in a fixed rigid enclosure, e.g. a powder compact densifying in a rigid die, the cylinder-type readings of consecutive windows sum to the whole run's reading and stay in [−1, 1]); raw changes larger than 2π/3 count against the cylinder's adequacy; HY-c of L09-c (find a whole-window L2 above both halves': natural for reach-type L2 measurements, e.g. 'fraction of a lattice's sites active at some moment in the window', but not for mean-type ones; this forces applications to declare which type their L2 is). PRIOR WORK: Cauchy's functional equation, Aczél 1948 (associative operations as addition through a generator), relativistic velocity addition (rapidity adds), Fisher's circularity test, Kolmogorov's cycle criterion, state functions (∮dU = 0), sheaves on intervals, Kolmogorov–Nagumo means.

### Open items served

- normalization formula
- meaning of the cylinder cutoff
- internal motion / directional circulation / endogenous cycles (pure cycles read net zero per period only under a linear n)
- measurement (records agreeing at shared moments; L2 at several window lengths)

### ADDED assumptions

- ADDED: a container K ⊇ cone of finite volume holding every state space of the invocation (stronger than A8)
- ADDED (full-scale form only): A11's bound read on the container's range [−R, R], not on all of ℝ
- ADDED: return neutrality / additivity as a property asked of readings
- ADDED: saturation n(R) = 1 for the cylinder identification
- ADDED: L2 betweenness across a cover
- ADDED: records of chained pieces agree at shared moments

### Rulings touched

- S45/G11 'No formula is selected': nothing selected here; adopting composition would narrow S45 to one scale and needs Will's yes
- S20/A11: global bound versus reachable range
- S42, A3, A4: chained windows inside one invocation, cut at every change of L1
- S44/G14: L2 received, never computed; betweenness constrains without computing (near the line)
- G02/S44: a new cross-scale contradiction flag
- A8/S50: a container is stronger than finite volume
- T10: the cylinder candidate
- Q1/E1: cycles as the motivating case
- S27: no driving law used

---

## C12. Internal motion as the motion the gap cannot see: retreat and advance, and turning about the axis

**Members:** L02-measure-a, L08-symmetry-a

### Plain statement (merged)

Over a window the state space can lose residual in some places (retreat) and gain it in others (advance). L3 reads only retreat minus advance. The total motion, the volume the state space moved, is retreat plus advance, and twice the smaller of the two is motion the gap cannot register. Part of that is pure turning about the central axis, the theory's only symmetry: turning maps the cone onto itself and preserves volume. So a pattern that turns rigidly reads L3 = 0 on every window for every normalization, and V = 0 whenever L2 > 0. Taking away the best turn leaves the shape distance, which bounds the net change. Total motion therefore splits exactly into three non-negative parts: net change (seen by L3), reshaping that cancels in volume, and turning. Proposal: 'internal motion' maps to the gap-blind part (cancelling reshaping plus turning), with turning as its rigid core; both readings are candidates for S34's open mapping. Closing a gap along any chain of windows takes at least that much total motion. This turns §4's 'zero net change ... does not establish that no dynamics occurred' into a theorem with a measure of what was missed. It gives §5's 'the same change in residual volume can require different work' a geometric mechanism: the same retreat − advance with a different retreat + advance. Because content fixes its ray (A10), a turning pattern is a pattern travelling across contents, never content carried around the axis.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `ret(W) := vol(S_{t′} \ S_t);   adv(W) := vol(S_t \ S_{t′});   mot(W) := vol(S_{t′} Δ S_t)` | residual gone by t; residual new by t; everything the state space moved |
| `raw(W) = ret − adv;   mot(W) = ret + adv;   int(W) := mot − \|raw\| = 2·min(ret, adv) ≥ 0` | L3's argument, total motion, and the gap-blind part (proved: raw_eq_retreat_sub_advance, motion_eq_retreat_add_advance, internal_eq_two_min) |
| `S_t ⊆ S_{t′} ⇒ adv = 0 ∧ raw = mot ∧ int = 0` | a pure shrink: all motion closes the gap (proved: nested_pure) |
| `turn L p := (L p.1, p.2),  L a linear isometry of the horizontal plane` | a rotation about the axis, or a reflection through a vertical plane containing it; height unchanged |
| `turn L p ∈ cone ⇔ p ∈ cone;   turn L preserves volume;   gap(turn L S) = gap(S)` | turning maps the cone to itself and cannot change the gap (proved: turn_mem_cone, measurePreserving_turn, residualVolume_turn) |
| `S_t = L·S_{t′} ⇒ raw = 0 ∧ int = mot;   L3 n W = some 0 for every n` | a rigid turn reads zero net change under every normalization (proved twice: rotation_invisible, L3_rigid_turn) |
| `\|raw(W)\| ≤ d_shape(W) := inf_L vol(S_{t′} Δ L·S_t) ≤ mot(W)` | the gap changes by at most the volume moved once turning is removed (proved: gap_change_le_turn) |
| `mot = \|raw\| + (d_shape − \|raw\|) + (mot − d_shape)` | total motion = net change + cancelling reshaping + turning, all ≥ 0; the gap-blind part int is the last two |
| `Σ_k mot(W_k) ≥ gap(t₀) − gap(t_n)` | no shortcut: closing a gap costs at least that much motion (proved: no_shortcut) |
| `TurnEquivariant(draw) :⟺ draw(L·X) = L·draw(X)  ⇒  gap(draw(L·X)) = gap(draw X)` | ADDED constraint on the open drawing rule (hull and shadow meet it): turning every expression leaves the gap unchanged (proved: gap_draw_turn) |
| `dir(W) := raw/mot ∈ [−1, 1];   drift(W) := a turn attaining d_shape` | ADDED companions beside the reading: how directed the window was, and how far it turned the pattern |
| `Σ_C \|Δ(W, C)\| ∈ [\|raw\|, mot], increasing to mot as the partition C refines` | with region-resolved records (C13), the per-region changes interpolate between net change and total motion |

### How the members combine, cautions, falsifiers carried

DUPLICATE: L02-a's rotation_invisible and L08-a's L3_rigid_turn are the same fact, proved twice. WHAT THE MERGE ADDS: L02-a supplies the retreat/advance split and the gap-blind part int; L08-a supplies the turning orbit and the shape distance. Nesting them gives the three-way split of motion (net, cancelling reshaping, turning), and their two candidate mappings of 'internal motion' become nested readings for Will to choose between: everything gap-blind, or only the turning core. LINKS: C13 (turning rotates the lean, so the lean sees what L3 cannot); C14 (circulation is turnover travelling across contents, by A10); C03 (the same kind of symmetric-difference split, across the surface instead of across time); C11 (for a circulating cycle, L3 follows the shape period, not the circulation period). Records must carry the state space (or the expressions plus a declared drawing rule), still only two records per window (G16/S44). FALSIFIERS CARRIED: HY-a (work tracks motion, not net change: equal L3 but very different int with no difference in supplied work counts against it; deformable bodies relaxing toward a reference form, growing colonies or crystal boundaries); HY-L08a (for a circulating agent under a turn-equivariant gap, L3 oscillates only at the shape period; strong L3 swings at the circulation frequency in a pattern rigid up to a turn are impossible by the theorem, so seeing them shows the declared rule or gap measure is not turn-equivariant: a diagnostic). Systems: rotating spiral waves in excitable media, rotating activity bumps in ring networks, rotating convection in an annulus. PRIOR WORK: Jordan–Hahn decomposition, Fréchet–Nikodym metric, Baselga's turnover/nestedness partition, unbalanced optimal transport; symmetry reduction to shape space (Marsden–Weinstein, Field), relative equilibria and relative periodic orbits (Krupa, Golubitsky–Stewart, Barkley's meandering spirals). Noether does not apply: there is no variational dynamics.

### Open items served

- internal motion / directional circulation / endogenous cycles
- governing dynamics (a lower bound on motion that every dynamics must meet)
- measurement
- §5 work/energy laws (a geometric mechanism for 'the same change can require different work')
- drawing rule for the state space (turn-equivariance as a constraint)

### ADDED assumptions

- ADDED: records carry the state space (or expressions plus a declared drawing rule), not only the gap number
- ADDED: identifying int(W), or its turning part, with 'internal motion' is an interpretation (S34 leaves the mapping open)
- ADDED: dir, int, d_shape and drift are companion quantities beside a reading, not part of the State Law verdict
- ADDED: the drawing rule commutes with turns about the axis
- ADDED: a turn-closed family of contents (A10 fixes each ray, so what travels is the departure pattern across contents)
- ADDED: a turn attaining d_shape exists (for drift)
- ADDED (cycle statement only): dynamics that commute with turns

### Rulings touched

- A5/G08/S50: used
- S42, S44/G16: State Law and two-record rule unchanged
- S45/G11–G12: L3 unchanged; the rotation result holds for every admissible n
- §4/S29: 'zero net change does not establish that no dynamics occurred' gets a class of examples and a measure
- S30/§5: no work law selected
- S34: internal motion gets candidate mappings
- G29/S49: rotation is labelling freedom
- A10/S51: rays fixed
- S27: no dynamics selected
- S46: finite chains only
- §12: drawing rule stays open; only a constraint is added

---

## C13. The residual's lean: the first directional mode, its forced form, the four-pole profile, and circulation as swept area

**Members:** L02-measure-b, L10-critic-a, L08-symmetry-d, L09-windows-d

### Plain statement (merged)

The gap says how much residual there is, not where around the axis it sits, and L3 sees no direction at all. Symmetry makes this exact: any single linear number unchanged by turning is a weighted total over directions (the zeroth angular mode), and the gap is one such number. Direction first enters at the first mode. The residual's lean is the arrow obtained by adding up, over the residual, the horizontal arrow from the axis toward each point, weighted by a function of height and distance from the axis. Unit weight and distance weight are the two versions this pass found. The lean's components read global minus local and output minus input. The cone has zero lean, so the lean is the same whether or not the cone is subtracted. Turning the state space about the axis keeps the gap and turns the lean, and relabelling 0° turns the lean and changes nothing else. Symmetry also forces the form: any linear arrow that turns with the state is a weighted first mode, leaving only the weight free, and if the arrow must also treat input and output alike, the weight is a plain real number. The next mode compares the global–local axis with the input–output axis. Sampled at the four poles, the same forced form applies to a window's raw change split over four quarter-turn sectors centred on the poles. This four-pole profile sums to the raw change and adds over regions and over sub-windows; its forced arrow is α·(Δ_global − Δ_local, Δ_output − Δ_input). A window's circulation is the signed area the lean sweeps between the two records (sign from the ruled order global → output → local → input), and over a cycle its bearing winds a whole number of turns. Swapping input and output leaves every quantity the theory now reads unchanged and reverses circulation, so circulation is the first quantity that tells input from output by more than a label. A history can have L3 = 0 in every window and steady non-zero circulation (a turning pattern).

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `u(p) := p.1/‖p.1‖ off the axis;   Λ_w(S) := ∫_{S \ cone} w(h, r)·u(p) dV ∈ ℝ²` | ADDED: the residual's lean, weighted; w = 1 is L10-a's lean, w = r is L02-b's first moment |
| `∫_cone w(h, r)·u dV = 0  ⇒  Λ_w(S) = ∫_S w·u dV` | the cone has no lean, so the lean is cone-free (proved for unit weight and half-turn-symmetric sets: lean_eq_zero_of_halfTurn) |
| `⟨Λ, e(0°)⟩ = global − local;   ⟨Λ, e(90°)⟩ = output − input` | the lean's components on the ruled quarter-turn placement (coordinates, not independence claims) |
| `Λ_w(R_φ S) = R_φ Λ_w(S);   gap and \|Λ_w\| invariant` | turning, or relabelling 0°, turns the lean and nothing else |
| `a(h, θ) := ∫ 1_residual · r dr;   gap = ∫₀¹ ∫₀^{2π} a dθ dh` | the residual's angular density; the gap is its mode 0 |
| `Φ linear and turn-invariant ⇒ Φ(a) = ∫ c(h) ∫ a(h, θ) dθ dh` | an invariant number sees only the total at each height (Haar uniqueness): L3 is blind to every other mode |
| `Ψ linear, complex-valued, Ψ(f ∘ rot_{−φ}) = e^{iφ} Ψ(f)  ⇒  Ψ(f) = ∫ k(h, r) e^{iθ} f dV;   Ψ also commutes with R_IO ⇒ k real` | a turning arrow is forced to be a weighted first mode (Schur); treating input and output alike removes the twist |
| `Q(h) := ∫ a(h, θ)(cos 2θ, sin 2θ) dθ` | mode 2, the axis contrast: global–local axis against input–output axis, and the diagonals |
| `Q_θ := {direction ∈ [θ − 45°, θ + 45°)}, θ ∈ {0°, 90°, 180°, 270°};   Δ(W, C) := gap_C(t′) − gap_C(t)` | ADDED: four sectors centred on the poles, and a window's raw change per region (needs region-resolved records) |
| `Σ_C Δ(W, C) = raw(W);   Δ(W₁ ∪ W₂, C) = Δ(W₁, C) + Δ(W₂, C)` | the profile sums to the raw change and adds over regions and over sub-windows (proved: raw_regions, raw_glue) |
| `Ψ ∘ quarterShift = J ∘ Ψ and Ψ commutes with swapIO ⇒ Ψ(Δ) = α·(Δ_G − Δ_L, Δ_O − Δ_I)` | the sampled four-pole version of the forced form (target; elementary linear algebra) |
| `L3(W) > 0 ⇒ ∀ partition ∀ cover ∃ region C ∃ piece i, Δ(Wᵢ, C) > 0` | witness: some region shrank in some sub-window (target, pigeonhole) |
| `circ(W) := ½ · Λ(S_{t′}) × Λ(S_t);   β := arg Λ;   wind := (1/2π) Σ_cycle Δβ ∈ ℤ` | ADDED: circulation as the signed area swept between the two records, and the bearing's net turns per cycle (E6) |
| `mirror R_IO: gap, height, departure, compatibility, outcome unchanged;  circ ↦ −circ` | circulation is the only quantity here that reverses when input and output are swapped |
| `κ := \|Λ_r\| / ∫_{residual} r dV ∈ [0, 1];   S axisymmetric ⇒ κ = 0 and gap = 2π · r̄_M · area(M)` | how one-sided the residual is; for axisymmetric state spaces Pappus gives the gap from the half-section M |

### How the members combine, cautions, falsifiers carried

Four lenses built pieces of one object. L02-b and L10-a defined the lean with different weights (distance and unit). L08-d proved that symmetry forces any direction-sensitive linear measure into this form, and that L3 is exactly the mode-0 projection. L09-d built the per-region current whose four-sector sampling is the discrete version of the same forced form. WHAT THE MERGE ADDS: one family with a forced form and a single free weight; the four-pole profile as its window-level, sampled instrument; and circulation (swept area, winding) as its mirror-odd invariant. Together these give the direction axes and the ruled pole order their first role in any quantity. CHOICES LEFT OPEN: the weight w (unit or distance; a density-weighted lean is a further variant); records must be region-resolved for the profile (ADDED). LINKS: C12 (turning rotates the lean, so the lean sees part of what L3 misses); C14 (circulation constraints and handedness use this as the instrument); C01 (Ω̂ is a different aggregate direction, taken from the expressions rather than the residual); E6 (the lean replaces the circular mean of expressions with a direction derived from the residual measure; it is undefined only when the lean is zero). The orthogonal modes are coordinates on G29's placement, not claims of independence. FALSIFIERS CARRIED: HY (in systems with an independently established stable cycle the lean winds a non-zero whole number of turns per cycle with constant sign; against it, a lean that swings back and forth along a line, or a winding sign that changes from cycle to cycle: chemical clocks, circadian or cardiac rhythms, limit-cycle mechanical oscillators); HY-L08d (a system whose dynamics treat input and output as mirror images and that has a unique attractor has zero long-run mean output − input lean); HY-d (in systems with established stigmergy, a region's shrink in one window correlates positively with its shrink in the next, after removing a common trend: collective construction, lattice deposition favouring earlier sites). PRIOR WORK: centroids and dipole terms, Pappus–Guldinus, circular statistics (mean resultant vector), Hu moment invariants, Schur's lemma and multipole expansions, Landau order parameters (PW14), Kepler's areal velocity, winding and rotation numbers, continuity equations and block-spin coarse-graining. Difference: the moment is of the residual between a fixed 45° cone and a drawn state space, in a plane of two named axes with a ruled orientation, and its purpose is to separate exactly what L3 cannot see.

### Open items served

- internal motion / directional circulation / endogenous cycles
- role of the direction axes (input/output, local/global)
- measurement
- stigmergy (regional persistence of shrink)
- cross-axiom frame (the same instrument for every A)

### ADDED assumptions

- ADDED: the lean family Λ_w as an object, with the weight w(h, r) a choice (unit or distance)
- ADDED: finite first moment of the state space (A8 gives only finite volume; bounded axis distance suffices)
- ADDED: circulation as the signed area between the leans at the two records, and the bearing's winding over a cycle
- ADDED: the S49 pole order as the sign convention for circulation
- ADDED: linearity and turn-covariance as the requirements on a direction-sensitive measure
- ADDED: region-resolved end records under a fixed measurable partition (the four sectors are a measurement choice, §8)
- ADDED: Λ, Q, κ, β, the profile and circ as companion quantities; L2 stays the only system-level scalar (S19)

### Rulings touched

- G29/S49: placement only; orthogonal components are not claims of independence
- S16, S17: the primitive pairs get their first quantitative role
- S19: L2 untouched
- S45, §4: L3 unchanged; shown to be the mode-0 projection
- S50: the gap is the residual's mode-0 mass
- S34: directional circulation gets a candidate mapping
- S42, S44/G16: two records, as for L3 (they need richer content for the profile)
- §12: drawing rule open
- §8: the partition is a measurement choice
- S30, S27: no work law, no dynamics selected

---

## C14. What circulation requires: locked rays and a handed law

**Members:** L03-dynamics-d, L08-symmetry-b

### Plain statement (merged)

Content fixes its ray (A10), so no content ever changes height or direction; an expression moves only in and out along its ray. Between records an agent's motion has exactly two kinds: radial (departures change) and turnover (which contents are expressed changes). Directional circulation therefore can never be content carried around the axis; it is a pattern travelling across contents. Two independent necessary conditions follow, one geometric and one from symmetry. Geometric: with no turnover, an agent's aggregate direction (any positive mix of its contents' directions) stays inside an open half-plane whenever those directions fit inside one, so its winding is zero. Circulation without turnover needs contents whose directions positively span the plane: at least three, spread over more than a half-turn, on both sides of both pole diameters. Symmetry: no reading can tell a state from its mirror image with input and output swapped, so the poles can matter only through the governing dynamics. Classify any law by the turns and reflections it commutes with; this gives a short finite list. A law that treats every direction alike is either mirror-blind or handed (it prefers one sense of going around the axis). A mirror reverses winding, so a mirror-blind law cannot have a unique attracting cycle that circulates (a Curie-type result). Together: an agent whose reference is a uniquely attracting circulating cycle (E1) needs a handed law and either turnover or a content spread beyond a half-turn. Handedness gives the input/output pair its first dynamical role: whether, going around, input reaches output through global (+1) or through local (−1).

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `A10 (R):  expresses e = c ⇒ (height, direction)(place e) = ray c` | content fixes the ray; only departure varies |
| `Radial(g, W) :⟺ the set of g's expressed contents is constant over W;  otherwise turnover` | the two kinds of motion: radial and turnover |
| `v_g(s) := Σ_{e ∈ x_g(s)} w_e(s)·u(direction(place e)),  w_e > 0` | ADDED: the agent's aggregate direction as a positive mix of its contents' directions |
| `Radial(g, W) ∧ ∃ a ∀ c expressed, ⟨a, u(ray c)⟩ > 0  ⇒  ∀ s ∈ W, ⟨a, v_g(s)⟩ > 0` | directions inside an open half-plane keep the mix on one side: winding 0 (proved: mix_stays_in_halfplane) |
| `Radial(g, W) ∧ Circulates(g, W) ⇒ 0 ∈ interior(conv{u(ray c)})` | circulation without turnover needs content directions that positively span the plane, so at least 3 (target) |
| `R_IO : θ ↦ −θ;   R_GL : θ ↦ π − θ;   gap, L3, V invariant under both` | no reading tells input from output, or local from global (proved: residualVolume_turn with L a reflection) |
| `Sym(F) := {g ∈ O(2) : F ∘ g = g ∘ F}` | ADDED: the symmetry type of whatever law drives the change (F unselected, S27) |
| `Sym(F) ∈ {O(2), SO(2), D4, Z4, D2 (pole axes), D2 (diagonals), Z2, ⟨R_IO⟩, ⟨R_GL⟩, …, {1}}` | the classes of pole use compatible with the quarter-turn placement |
| `SO(2) ⊆ Sym(F) ⇒ Sym(F) ∈ {SO(2), O(2)}` | a law treating every direction alike is either handed or mirror-blind (target: closed subgroups of O(2) containing SO(2)) |
| `wind(R c) = −wind(c) for every reflection R;   Att(F) = {c} ∧ R ∈ Sym(F) ⇒ wind(c) = 0` | a mirror-blind law cannot have a unique circulating attractor (proved: curie_unique_cycle) |
| `unique attracting circulating cycle ⇒ (Sym(F) contains no reflection) ∧ (turnover ∨ content directions positively span the plane)` | the two necessary conditions together |
| `χ(F) := sign wind(c), against the order global → output → local → input` | ADDED: handedness; +1 when input reaches output through global, −1 through local |

### How the members combine, cautions, falsifiers carried

L03-d (geometric, from A10) and L08-b (symmetry, Curie-type) give two independent necessary conditions for circulation. Merged, they become a two-part test for any circulating agent. The A10 split into radial motion and turnover is shared with L10-c, which sits in C06 because there it decides L3's sign; both lenses derived it independently. C13 supplies the instrument (the lean's winding, the four-pole arrow) for measuring winding and χ. E6's aggregate direction (a circular mean of expressions) is undefined when directions cancel; the positive mix with the half-plane condition avoids that case. CAVEAT: the half-plane result applies directly to a positive mix of content directions. Carrying it to C13's residual lean needs an added bridge, e.g. the shadow rule, under which each expression's shadow has a lean pointing in its own direction. FALSIFIERS CARRIED: an identified agent showing non-zero winding over a stretch with no turnover and content directions within a half-turn (the application's content-to-ray mapping then violates A10): rotating waves in coupled oscillator populations, spiral waves in excitable chemical media, successional cycles. HY-L08b: a system with mirror-symmetric dynamics by construction circulates in both senses equally often across independent starts, and a system that always circulates in one sense shows measurable input/output asymmetry; against it, a verified mirror-symmetric system with a unique circulating attractor that always circulates the same way: a symmetric ring of identical oscillators, an active fluid in a symmetric annulus, bacterial vortices in circular confinement. PRIOR WORK: positive spanning sets (Davis 1954), Gordan's alternative, winding number and degree theory, Kuramoto mean phase; Curie's principle (1894), equivariant Hopf bifurcation with O(2) symmetry (Golubitsky, Stewart & Schaeffer 1988). Difference: A10 freezes each content's angle, so circulation becomes a property of the content set's angular span; and the classification uses the ruled four-pole placement.

### Open items served

- internal motion / directional circulation / endogenous cycles
- role of the direction axes (input/output, local/global)
- governing dynamics (a classification of laws by symmetry, none selected)
- measurement (handedness as an observable)

### ADDED assumptions

- ADDED: positive weights w_e and the aggregate direction as a weighted vector sum of unit directions
- ADDED: Circulates := non-zero winding of the aggregate direction over a cycle (E6)
- ADDED: E1, an agent's reference may be a repeating cycle (Q1 pending)
- ADDED: Sym(F) as an object, and the handedness χ as a measure
- ADDED: uniqueness of the attracting cycle (a hypothesis of the lemma)
- ADDED (for the 'only as handedness' reading): the law commutes with every rotation about the axis
- ADDED: a content's ray does not change between moments (A10 read across moments)

### Rulings touched

- S51/A10: used as is (across moments: flag, as in C06)
- S34: internal motion and directional circulation given precise necessary conditions
- G29/S49: only the placement's cyclic order is used; no independence claim
- S16, S17: the primitive pairs get a dynamical role
- S48/Q1: via E1 (pending)
- S27: no law selected
- S28 item 5 and S48's wording rule: input/output used only as pole names; no word that borrows the axis words
- S40: untouched
