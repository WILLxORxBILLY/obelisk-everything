# W1 / L01: Convex geometry and duality

**Wave 1 (diverge). Lens: convex geometry and duality. Every candidate here is PROPOSED. None is Obelisk's theory.** Will's standing rule: "Do not present your added laws as my theory." Anything no ruling supplies is labelled **ADDED**. Prior work named below is never theory (§7; S31). No web search was used; prior-work citations are from memory and marked UNVERIFIED where the details are not already checked in PRIOR-WORK.md.

**Lean.** Most of the key statements below are proved in `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep/L01Duality.lean` (namespace `Obelisk.Deep.L01`). The file checks clean with `leancheck.sh` (EXIT_STATUS=0, warnings only). Every `#print axioms` shows only `propext`, `Classical.choice`, `Quot.sound`. No `sorry`.

## Shared set-up (one ADDED item, used by all three candidates)

Read A's space downward from A. Write `s = 1 − h` for the depth below A, and `x` for the horizontal position (direction plus distance from the axis). A sits at the origin `(0, 0)`. The cone is then the slope-1 round cone `‖x‖ ≤ s`, cut off at the base `s = 1` (proved: `mem_cone_iff_roundCone`).

```
⟪q, p⟫ := ⟨x_q, x_p⟩ + (1 − h_q)(1 − h_p)     ADDED: the ordinary dot product of the two places' positions measured from A
⟪q, p⟫ ≥ 0                                    the directions from A to q and to p make an angle of at most 90°
⟪q, p⟫ < 0                                    the two directions make an obtuse angle at A: one points against the other ("opposes")
```

- **Why this is only half an addition.** G10/S49 ("45° sides") already presumes one common unit for height and horizontal distance (PRIOR-WORK, Part 1). The dot product needs that unit, and nothing else. It uses A as its origin. No ruling selects it, so it is ADDED.
- **Already proved (Research.lean):** with this dot product, the round cone of slope `k` has the slope-`1/k` cone as its dual; only `k = 1` (45°) is its own dual (`dual_roundCone`, `selfDual_iff`).
- **The matrix picture (PW3):** the same cone is the 2×2 real symmetric matrices with no negative eigenvalue; departure = −(smaller eigenvalue).
- **A physical system with exactly this geometry (prior work, ANALOGY, §7):** linearly polarized light. The Stokes numbers (S0, S1, S2) of any beam satisfy S0 ≥ √(S1² + S2²): a 45° cone with intensity on the axis. Light on the surface is fully polarized; light inside is partly polarized; light on the axis is unpolarized; zero intensity is the tip. Malus's law makes the light passed by a polarizer equal to the dot product above (up to ½), and that is never negative between physical beams and physical polarizers. That fact is the self-duality. I use polarization only as a *kind of system* where predictions can be checked, never as theory.

---

## L01-duality-a. The dual interior: the expressions fix an inner boundary, and the gap becomes "how far the state space is from being its own dual"

### Plain statement

Will asked for the interior and its residual to be accounted for, measured against the cone's total volume. The self-duality of the 45° cone gives the interior an inner boundary with no new primitive. **The dual interior of a state is the set of places inside A's slab whose direction from A makes no obtuse angle with the direction from A of any point of the state space.** It always lies inside the cone (a theorem; it needs A5 and the 45°). At the resting state, when the state space is the cone itself, the dual interior is the whole cone. As expressions move out beyond the surface, they carve wedges out of it. The **interior residual** is the part of the cone so carved away. Its volume, divided by the cone's volume π/3, is a number in [0, 1]. That number is "the interior with its residual vs the cone's total volume", in Will's words.

Three facts make this the natural candidate rather than one of many:
1. It needs only the expressions and the state space the theory already has. Nothing inside the cone has to be observed, which fits Will's remark that the inside "cannot be observed directly, only approximated or constructed".
2. It leaves A5 ("the state space surrounds the cone") untouched. Option (b) of INTERIOR-PROMPT, "two boundaries", is realised, and the inner boundary is fixed by the state.
3. **It explains why 45° is forced.** The construction returns the cone itself at rest only when the cone is at 45°. A wider cone would show an interior residual with nothing beyond its surface. A narrower cone's dual spills outside the cone.

### Formal statement (gloss on every line)

```
σ: a state, S(σ) its state space (A5: cone ⊆ S(σ); A7: inside 0 ≤ h ≤ 1)

Ī(σ) := { q : 0 ≤ h_q ≤ 1 ∧ ∀ p ∈ S(σ), ⟪q, p⟫ ≥ 0 }     ADDED: the dual interior; slab places that no point of the state space opposes at A
IR(σ) := cone \ Ī(σ)                                      ADDED: the interior residual; the part of the cone that some point of the state space opposes
IRV(σ) := vol(IR(σ)) ∈ [0, π/3]                           ADDED: its volume
ι(σ) := IRV(σ) / (π/3) ∈ [0, 1]                           ADDED (candidate, like the cylinder): the interior residual against the cone's total volume
TG(σ) := vol(S(σ) Δ Ī(σ)) = residualVolume(σ) + IRV(σ)    ADDED: total gap; the volume by which the state space differs from its own dual interior
```

Theorems (proved in `L01Duality.lean` unless marked):

| # | Statement | Plain | Lean |
|---|---|---|---|
| a0 | For the slope-`k` reference cut at the base, `{q in the slab : q ∈ dual(reference)} = reference ⇔ k = 1` | At rest, the dual interior is the reference itself only at 45° | `restingInterior_iff` |
| a1 | `cone ⊆ C ⇒ Ī(C) ⊆ cone` | The dual interior always lies inside the cone | `dualIn_subset_cone` |
| a2 | `Ī(cone) = cone` | At rest, nothing is carved away | `dualIn_cone` |
| a3 | `C ⊆ C′ ⇒ Ī(C′) ⊆ Ī(C)` | A larger state space leaves a smaller dual interior | `dualIn_anti` |
| a4 | `cone ⊆ C ⇒ (Ī(C) = C ⇔ C = cone)` | The only state space that equals its own dual interior is the cone | `dualIn_eq_self_iff` |
| a5 | `p ∈ C`, `0 ≤ h_p ≤ 1`, `p` strictly beyond the surface ⇒ the base point at the opposite direction, `(−x_p/‖x_p‖, h = 0)`, is in the cone but not in `Ī(C)` | One expression strictly off the surface always carves the interior, and the carving starts at the opposite side of the base | `dualIn_detects` |
| a6 | `cone ⊆ C ⇒ C Δ Ī(C) = (C \ cone) ∪ (cone \ Ī(C))` | Total gap region = outer residual ∪ inner residual | `symmDiff_dualIn` |
| a7 | IR(σ) is a cone from A over a region of the base disk, so `IRV = (area carved from the base disk)/3` and `ι = (area carved)/π` | The interior residual is measured on the base disk | not yet in Lean (standard: the dual of a set is a cone) |
| a8 | One expression at height `h < 1`, distance `ρ(1−h)` from the axis (`ρ ≥ 1`), carves the cap of the base disk beyond the chord at distance `1/ρ` on the opposite side: `IRV = (arccos(1/ρ) − (1/ρ)√(1 − 1/ρ²))/3`. That runs from 0 on the surface to π/6 (half the cone) as `ρ → ∞`. At `h = 1`, any distance > 0 carves exactly half. | The carving depends on *relative* departure `d/(1−h)`, the angle of the expression seen from A | derived; checked by Monte Carlo (300,000 cone points; three cases agree to within 0.003); not in Lean |
| a9 | `Ī(S)` depends on `S` only through the convex cone that `S` spans from A. Under the hull rule (E3), `Ī(S_hull) = Ī(cone ∪ expressions)`. For every admissible drawing rule, `Ī(S) ⊆ Ī(cone ∪ expressions)` | The dual interior needs no drawing rule; the expressions alone fix its largest possible value | follows from a3 and the standard fact that a dual ignores convex and conic hulls |

Line a5 is the sharpest. Today a state space may be the cone plus finitely many expression points. Then its residual volume is 0 even though expressions sit off the surface, because points have no volume. The dual interior cannot miss them. So **H1 read through the interior** ("the interior residual is never zero") holds exactly when, at every moment, some expression sits strictly beyond the surface. That holds under every drawing rule.

### What it adds
- A canonical inner boundary for Will's interior, fixed by the state, with A5, A6, A13 and S49 left intact.
- A measure against the cone's total volume, ι ∈ [0, 1], as Will asked.
- A reason for the 45° (a0, a4): it is the one angle at which the reference is a fixed point of the duality, so that "no gap outside" and "no gap inside" coincide.
- A total gap, TG = vol(S Δ Ī(S)), that reads as "distance from self-duality". It is zero only at the reference (a4), and it extends the Fréchet–Nikodym reading of the gap (E7a).
- A gap that sees single expressions (a5) and needs no drawing rule (a9). It partly closes the §12 drawing-rule item for the interior side.

### What it requires
- The dot product centered at A (ADDED; it uses only G10's common unit).
- Will's decision on INTERIOR-PROMPT questions 1–3: the structure (this is option b), the role (a separate quantity, or a term in L3), and the normalization (ι as a candidate, like the cylinder).

### ADDED assumptions
1. The dot product ⟪·,·⟫ centered at A.
2. The dual interior Ī as the interior boundary.
3. IR, IRV, ι and TG as named quantities.
4. Any use of IRV or TG inside L3 (not proposed here; L3 stays S45's).

### Rulings touched or conflicted
- **§2 (approved text):** "No additional modeled interior is required merely because the reference cone has an interior." Will's 2026-10-11 direction already reopens this. This candidate needs no *new primitive* inside the cone, so a replacement could read: "The interior is not modelled independently; it is the dual of the state space."
- **M21 history** ("no need to model the interior"): retained as history.
- **G08/S50 and A5:** unchanged. The outer residual stays exactly as ruled.
- **S45 (L3):** unchanged unless Will folds IRV into the gap. If he does, the sign stays S45's: positive when the total gap shrinks.
- **A12/S51 (compatibility falls with departure):** no conflict, provided that the carving's dependence on *relative* departure d/(1−h) is never called compatibility. Along one content's ray the two orderings agree.
- **S41:** nothing computes A. **S27:** no dynamics is selected.
- **Word collision:** "observation" names records (S25/S26), so it is not used. Will's "actual reality / observations / representation" language stays his explanation, not theory wording.

### Open items served
The interior and its residual; the meaning of the 45° angles; the drawing rule (interior side); H1 (a drawing-rule-free reading); measurement (ι is computed from expression places alone).

### Theorem it enables (Lean)
`restingInterior_iff (k) (hk : 0 < k) : {q | q ∈ dual (trunc k) ∧ q.2 ≤ 1} = trunc k ↔ k = 1`: proved. Next target: `volume (cone \ dualIn C) = 0 ↔ C ⊆ cone` for `C` closed with `cone ⊆ C`. It is the volume version of a5, saying the interior residual has zero volume exactly at rest.

### Falsifier
This is a hypothesis that would make the candidate idle, not wrong. **HY-L01a:** the interior residual is not redundant with the outer residual. Over some well-formed windows, IRV and residualVolume change in opposite directions.
- **Why it could happen:** IRV weights expressions near A heavily, because a small departure near A is a large angle seen from A (a8). The outer volume weights expressions near the material end, where the slab is wide.
- **Observation that counts against it:** a large sample of windows, from systems with a declared mapping and any admissible drawing rule, in which the two never disagree in sign. Then the interior adds nothing to L3's sign.
- **Kind of system:** one whose expressions are declared at several heights and change independently near the top and near the base. A stratified fluid column relaxing toward a reference profile is an example: its upper and lower layers depart and return on different timescales. Another is a polarimetry data stream (see set-up), where low-intensity samples sit near the tip.

### Nearest prior work
- Dual cones and polar sets (Minkowski; Fenchel; Rockafellar, *Convex Analysis*, 1970, §14), the bipolar theorem, and Farkas's lemma (a point outside a cone has a separating witness in the dual).
- In polarimetry, the set of analyzer settings that every measured Stokes vector passes with non-negative intensity (UNVERIFIED as a named construction).
- The Fréchet–Nikodym distance (PW11).

**Where it differs:**
- The prior work takes the dual of *one* cone. Here the dual of the *state space* becomes the inner boundary of a *fixed self-dual reference*, so outer and inner residuals are two halves of one distance, vol(S Δ S*).
- Neither the "self-duality defect" as a gap nor the rest-point characterization of the angle (a0) appears in the sources I know.

### Why it could be a breakthrough
It answers Will's open "how do we add it?" with a construction that is forced, not chosen:
- the interior is the dual of the exterior;
- the reference is the unique 45° fixed point of that duality;
- the gap becomes a distance from self-duality.

One move serves three open items (the interior, the meaning of 45°, the drawing rule) and repairs a real blind spot (a5).

There is also an exterior–interior trade-off that follows from known theorems (UNVERIFIED citations, results well known):
- **The "shadow from A".** Project the state space from A onto the base plane, and call the result P. Then the uncarved base region is −P°, the polar of P, reflected.
- **A lower bound (Mahler 1939, the planar case).** area(P) · area(P°) ≥ 27/4. In volumes: vol(shadow from A) × vol(Ī) ≥ 3/4. The interior can shrink only as fast as the shadow grows, and never to nothing while the shadow stays bounded.
- **An upper bound (Blaschke–Santaló), for states balanced around the axis.** The product is at most (π/3)², the value at rest.

**Self-score: 8/10.**

---

## L01-duality-b. What the 45° means: the reference is the largest set of directions at A in which no direction opposes another

### Plain statement

Seen from A, two directions *oppose* each other when they make an obtuse angle. Two facts hold:
- A round cone at A narrower than or equal to 45° contains no opposed pair.
- A round cone at A wider than or equal to 45° leaves out no direction that is unopposed by all of it.

**The 45° cone is the only round cone with both properties.** It is the largest region of directions from A with no internal opposition. Three consequences:
- **The poles of each axis.** The surface lines at opposite poles of one horizontal axis (global and local; output and input) are exactly **perpendicular** at A. They are neither opposed nor aligned. That holds only at 45°.
- **The poles of different axes** make 60° at A. No third pair of poles could be placed at 60° to all four existing poles, so two horizontal axes a quarter-turn apart is the most such a cone can hold.
- **Departure gets a dual meaning.** An expression's departure is the greatest amount by which it opposes a point of the base disk, seen from A. The point it opposes most is the base point at the opposite direction. This formula also holds inside the cone, where it gives *negative* departure.

### Formal statement (gloss on every line)

```
K_k := { ‖x‖ ≤ k·s }                                     the round cone of slope k at A (k = 1: 45°)
K_k ⊆ K_k*  ⇔  k ≤ 1                                     no two of its directions make an obtuse angle at A          (acute_iff)
K_k* ⊆ K_k  ⇔  k ≥ 1                                     every direction unopposed by all of it is already in it     (maximal_iff)
both        ⇔  k = 1                                     45° is the unique maximal unopposed round cone              (acute_and_maximal_iff)
⟪(k·u, 1), (−k·u, 1)⟫ = 1 − k²,  ‖u‖ = 1                 surface lines at opposite directions: the angle's cosine has the sign of 1 − k²
                     = 0 ⇔ k = 1                         opposite poles are perpendicular at A exactly at 45°       (opposite_generators_perp_iff)
∀ y ∈ cone:  −⟪y, p⟫ ≤ s_y · sdep(p)                     no reference point opposes p by more than its depth times p's signed departure (opposition_le)
y* = (−x_p/‖x_p‖, base):  −⟪y*, p⟫ = sdep(p)             equality at the base point opposite p                       (opposition_attained)
sdep(p) = axisDist − (1 − h)                             signed departure: departure outside, 0 on the surface, negative inside
⇒ sdep(p) = max over b in the base disk of −⟪b, p⟫       departure is the greatest opposition from a base point, seen from A
cos∠_A(pole at θ, pole at θ+90°) = ½                     poles of different axes: 60° at A; a third pole pair at 60° to all four is impossible (derived; not in Lean)
```

### What it adds
- A candidate meaning for Will's open remark under G10, "the perfect angles have some meaning". It is precise and provable, and it is stated in geometry only: **at 45° the reference is the largest region of directions from A with no internal opposition.** Equivalently it is self-dual (Research.lean), which makes A's reference *both* the set of places and the set of directions that judge them.
- A meaning for the pole placement. The two poles of one axis are perpendicular at A, neither opposed nor aligned; a wider cone would make them opposed, a narrower one aligned.
- A dual formula for departure: a maximum over the base disk. It extends departure into the interior as a signed quantity with no new primitive.
- A **calibration rule (ADDED, candidate) for measurement:** an application that measures height and horizontal distance in separate units fixes their ratio as the one that makes its reference surface self-dual. "The same for every A" (S49) then reads "every A's space is drawn in its self-dual units".

### What it requires
The dot product centered at A (ADDED, as in the set-up). Nothing else: b1–b6 are consequences.

### ADDED assumptions
1. The dot product ⟪·,·⟫.
2. Reading "obtuse at A" as *opposition* (a word choice; geometric, extends to any system).
3. The calibration rule, if adopted (a candidate only).

### Rulings touched or conflicted
- **G10/S49:** the meaning of the angles is an open remark there. This candidate offers one and changes nothing ruled.
- **G29/S49:** "This is a placement, not a claim of independence." The perpendicularity is between the two *poles of one axis*, seen from A in three dimensions. It is not a claim that the axes are independent, so it should be worded so as not to read as one. Flagged for Will.
- **S40:** untouched; the input pole's relation to height is not involved.
- **PW2 caution:** duality needs an inner product, which the theory does not yet use (that is ADDED item 1).

### Open items served
The meaning of the 45° angles; measurement (the calibration rule); the interior (signed departure inside the cone); the cross-axiom frame (every A gets the same self-dual units, so dual quantities compare across A without a conversion factor).

### Theorem it enables (Lean)
`acute_and_maximal_iff (k) (hk : 0 < k) : (roundCone k ⊆ dual (roundCone k) ∧ dual (roundCone k) ⊆ roundCone k) ↔ k = 1`: proved. With `opposition_le` and `opposition_attained` it gives `sdep p = sSup {−pair y p | y ∈ roundCone 1, y.2 = 1}` (next target, a one-line `IsGreatest` packaging).

### Falsifier
- **Mathematical:** a round cone at A, not 45°, that is both free of opposed pairs and maximal. b3 rules this out (Lean), so this part stands or falls with the proof.
- **Empirical (HY-L01b), about the calibration rule:** in a system whose reference cone has an independently known angle, rescaling the horizontal unit so that the cone becomes 45° (self-dual) should make "departure" agree with the system's own measure of being beyond the cone, at every height, with one constant.
  - **Kind of system:** polarimetry of partly polarized light. Noisy Stokes estimates often fall *outside* the physical cone (S0 < √(S1² + S2²)). In the self-dual units (intensity and polarized intensity in one unit), the most negative intensity any polarizer would report for such an estimate should equal (departure)/2 for every estimate.
  - **Observation that counts against it:** for some estimates, the worst polarizer is not the one at the opposite polarization angle (the opposite direction), or the ratio is not constant.
  - This checks the mapping of opposition onto the geometry, not Obelisk itself (§8).

### Nearest prior work
- **Self-dual cones as maximal "acute" cones:** G. P. Barker & J. Foran, "Self-dual cones in Euclidean spaces", *Linear Algebra Appl.* 13 (1976) (UNVERIFIED details).
- **The circular cone's dual angle 90° − θ:** Zhou–Chen (PW2).
- **Malus's law and the Stokes cone:** Stokes 1852; Malus 1809 (UNVERIFIED pages).
- **Mutually unbiased bases:** Schwinger 1960; Wootters & Fields 1989. The two pole pairs are the two mutually unbiased frames of the real 2×2 picture (PW3), and two is the maximum in the real plane.

**Where it differs:**
- None of these sources reads the property as the meaning of a reference angle in a theory of systems.
- None uses it to give departure a dual formula, or to fix a unit ratio across every A.

### Why it could be a breakthrough
- It turns "the 45° has some meaning" into one sentence with a proof: the reference is the largest unopposed region at A.
- That sentence also explains why the two horizontal axes sit a quarter-turn apart and why there are at most two of them.
- It gives departure a meaning that reaches inside the cone.
- It may be the cleanest answer available to the open item on the angles.

**Self-score: 7/10.**

---

## L01-duality-c. Reference part and opposing part: every expression splits uniquely, and a state has an opposition point inside the cone

### Plain statement

**The split.** Every expression splits in exactly one way into two pieces on the reference surface, perpendicular at A:
- a **reference part** on the surface line at its own direction;
- an **opposing part** on the surface line at the opposite direction.

The expression equals the reference part minus the opposing part. The opposing part's depth below A is exactly half the expression's departure. Dropping the opposing part gives the point of the reference nearest the expression.

**The opposition point.** Add up the opposing parts of all the expressions in a state. The sum is a single point inside the cone, the state's **opposition point**:
- its depth below A is half the total departure;
- its direction is opposite the departure-weighted mean direction of the expressions;
- it sits on the surface exactly when all departing expressions share one direction;
- it sits on the axis exactly when their departures balance around the axis.

**The interior's own coordinates.** Every interior point is a unique balance of two opposite surface lines (except on the axis), with weights (1 − h) ± axisDist. So the interior gets an ontology without a new primitive:
- the surface lines are the elementary pieces;
- interior points are balances of opposite surface lines;
- the axis is the perfectly balanced line;
- A is the empty balance.

### Formal statement (gloss on every line)

```
For p with x_p ≠ 0, r = ‖x_p‖, s = 1 − h_p:
p⁺ := ((r + s)/2) · (x_p/r, 1)                    ADDED name: the reference part, on the surface line at p's direction
p⁻ := ((r − s)/2) · (−x_p/r, 1)                   ADDED name: the opposing part, on the surface line at the opposite direction
p = p⁺ − p⁻,   ⟪p⁺, p⁻⟫ = 0                       the split, with the two parts perpendicular at A                        (split)
p beyond the surface ⇒ p⁻ ∈ cone-at-A, depth(p⁻) = departure(p)/2                                                           (pminus_mem)
Ω(σ) := Σ_{e ∈ σ} p_e⁻                            ADDED: the opposition point of a state with finitely many expressions
Ω(σ) ∈ cone-at-A,  depth(Ω) = (Σ departures)/2    it lies in the cone; its depth is half the total departure                (oppositionPoint)
Ω̂(σ) := Ω/depth(Ω) at the base: horizontal part = −Σ dₑ ûₑ / Σ dₑ    normalized, it is a base-disk point: minus the departure-weighted mean direction
‖Ω̂‖ = 1 ⇔ all departing expressions share a direction; Ω̂ = 0 ⇔ departures balance around the axis
interior point q (off-axis) = λ₊·c(θ) + λ₋·c(θ+π), λ± = (1 − h_q) ± axisDist_q ≥ 0, uniquely
                                                  every interior point is a unique balance of two opposite surface lines
sdep = −λ₋ everywhere                             signed departure is minus the smaller weight; inside the cone it is negative
```

### What it adds
- **An interior ontology made of the theory's own pieces.**
  - Interior points are balances of opposite surface lines; λ₋ > 0 is how deep inside the surface a place sits along its own ray.
  - The inner segment of each content's ray, from the axis out to the surface, is where signed departure is negative.
  - This is one precise reading of Will's "what all possible ways to theoretically map the interior space" that needs no resource or artificial-thing primitive. Such readings remain application readings (§8).
- **A canonical aggregate direction** for E6 (circulation as winding). It is defined whenever departures do not balance, and is weighted by departure, not chosen.
- **An aggregate of departure that lives in the same geometry** (depth(Ω) = half the total departure), alongside the volume gap.
- **The nearest-reference-point map** p ↦ p⁺. It is Euclidean projection onto the cone, a candidate "return" direction for agents (S48) that selects no dynamics.

### What it requires
The dot product centered at A (ADDED); finitely many expressions per state, for Ω (ADDED; otherwise an integral over a declared weighting).

### ADDED assumptions
1. The dot product ⟪·,·⟫.
2. The names p⁺, p⁻, Ω, Ω̂.
3. Summing opposing parts across expressions: a linear aggregation that no ruling selects.
4. Reading interior points as balances: a reading, not a ruling.

### Rulings touched or conflicted
- **S13/S47/A13:** the opposing part lies on or inside the reference, but it is *not* an expression. Expressions stay outside. Ω is a derived point, like the centroid of a shape, and nothing is placed at the apex (S49).
- **S19/S44:** Ω is not L2 and is never used to compute L2.
- **S26:** the aggregate expression stays distinct from single departures. Ω is a second aggregate, not a replacement for the gap.
- **G29/S49:** direction is used only as placed.
- **E6:** supplies E6's missing aggregate direction (ADDED there too).

### Open items served
The interior and its residual (an interior coordinate system); internal motion and directional circulation (Ω̂ winds around the axis when a cycling reference circulates); measurement (Ω is computed from expression places alone).

### Theorem it enables (Lean)
- `split (p) (hp : p.1 ≠ 0) : pplus p - pminus p = p ∧ pair (pplus p) (pminus p) = 0`: proved.
- `oppositionPoint (s) (p) … : (∑ i ∈ s, pminus (p i)) ∈ roundCone 1 ∧ (∑ i ∈ s, pminus (p i)).2 = (∑ i ∈ s, sdep (p i)) / 2`: proved.
- Next target: `pplus p` is the nearest point of `roundCone 1` to `p` (Moreau). Statable as `∀ y ∈ roundCone 1, ‖p − pplus p‖ ≤ ‖p − y‖`.

### Falsifier
**HY-L01c**, conditional on E1 (a cycling reference). In a system whose dominant agents circulate around the axis, the normalized opposition point Ω̂ winds around the axis with the cycle's period, in the reverse sense to the expressions' own winding (it points opposite them).
- **Observation that counts against it:** a system with an independently established rotating cycle in which Ω̂ does not wind, or winds with a different period.
- **Kind of system:** a rotating spiral wave in an excitable chemical medium (the Belousov–Zhabotinsky reaction), with direction declared as the wave's phase angle. Another is a precessing pendulum, with direction declared as the swing azimuth.
- A null result would show that departure-weighted opposition is the wrong aggregate for circulation (§8: it tests the mapping and the candidate, not the theory).

### Nearest prior work
- **The decomposition:** Moreau's decomposition (J.-J. Moreau, 1962): any point is its projection on a cone plus its projection on the polar cone, perpendicular. Also the spectral (Jordan-algebra) decomposition for second-order cones (Faraut & Korányi, *Analysis on Symmetric Cones*, 1994; Alizadeh & Goldfarb, *Math. Program.* 2003; UNVERIFIED details).
- **The positive and negative parts** of a symmetric matrix (PW3).
- **The aggregate:** the mean resultant vector of circular statistics (Mardia & Jupp).
- **The physical analogue:** in polarimetry, "unphysical" Stokes estimates are projected onto the cone.

**Where it differs:**
- The known decompositions are used one point at a time, for projection.
- The aggregate of opposing parts as a point *inside* the reference, its depth equal to half the total departure, is not in any source I know. Nor is the reading of the interior as balances of opposite surface lines as an ontology for a theory of systems.

### Why it could be a breakthrough
- It gives the interior a coordinate system and an ontology using only the surface lines already in the theory.
- It gives E6 its missing aggregate direction.
- It makes the "return" in S48's agent definition geometrically canonical (the nearest reference point) without selecting a dynamics.

It is weaker than (a) because the sum Ω is one aggregation choice among several (ADDED item 3).

**Self-score: 6/10.**

---

## How the three fit together

They are one structure seen three ways. The 45° makes the reference self-dual (b). Self-duality gives every outside point a perpendicular split into a reference part and an opposing part (c). The dual of the whole state space is then an inner boundary that lies inside the reference (a). (b) supplies the meaning, (c) the coordinates, and (a) the residual Will asked for.

If only one is carried into wave 2, carry **(a)**, with (b)'s theorem as its explanation of the angle.

## Lean status

`lean-test/Obelisk/Deep/L01Duality.lean`: checks clean (EXIT_STATUS=0; warnings only, e.g. deprecated `push_neg`). Twelve key theorems carry `#print axioms`, each showing only `propext`, `Classical.choice`, `Quot.sound`. No `sorry`. Proved: `acute_iff`, `maximal_iff`, `acute_and_maximal_iff`, `opposite_generators_pair`, `opposite_generators_perp_iff`, `opposition_le`, `opposition_attained`, `dual_trunc`, `restingInterior_iff`, `dualIn_subset_cone`, `dualIn_cone`, `dualIn_anti`, `dualIn_eq_self_iff`, `dualIn_detects`, `symmDiff_dualIn`, `split`, `pminus_mem`, `oppositionPoint`. Not yet in Lean: a7–a9, the 60° cross-axis fact, the Mahler/Santaló trade-off, the Moreau nearest-point property.
