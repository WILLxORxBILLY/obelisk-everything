# W1 / L06: the interior and its residual (wave 1, diverge)

**Status: PROPOSED. None of this is Obelisk theory.** Will's standing rule applies: "Do not present your added laws as my theory." Every assumption that no ruling supplies is marked **ADDED**. Rulings are cited by number (S10–S53, G-items, §-numbers of the approved text, RULES.md A/D/T ids).

**Lens.** Will's newest words (CANON §3, 2026-10-11, explanation and direction, not ruled in wording) direct that "the interior with its residual vs the cone's total volume" be accounted for. Expressions are all outside the cone (S47, S49, A13). So the question is: what geometric object inside the cone is fixed by a state whose expressions are all outside, and how does it relate to the exterior residual (the gap)?

**Three candidates, each a different answer to "what fixes the interior":**

| id | Interior fixed by | Gap (L3) changed? | Main theorem | Self-score |
|---|---|---|---|---|
| L06-interior-a | Whatever region the drawing rule gives, no longer forced to contain the cone | Yes: Will must pick net or two-sided | G08's formula = exterior − interior; distance = exterior + interior (**proved**) | 6 |
| L06-interior-b | The **span** of the state: every weighted mixture of its expressions | Yes (two-sided) | Finitely many expressions can never close both residuals; A is reached only as a mixture (statement given; Lean **unproved**) | 8.5 |
| L06-interior-c | **Exclusion seen from A**: each expression rules out the interior lying more than a right angle away from it | No: the gap stays as ruled | Departure off the cone ⇔ some interior is excluded, for every place, **exactly at 45°** (**proved**) | 8 |

b and c make **opposite predictions** on one observation (a state whose expressions all sit on the surface): b says interior residual > 0, c says = 0. That gives a sharp test between them (see the falsifiers).

Lean: `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep/L06Interior.lean`. Proved with only `propext`, `Classical.choice`, `Quot.sound`: `twoSided_eq`, `net_eq`, `A5_iff_intRes_empty`, `intRes_le_cone`, `pair_comm`, `excludes_iff_not_mem_dual`, `mirror_iff`, `inner_antitone`. Stated and **reported unproved** (`sorry`): `span_twoSided_pos`. The exclusion-fraction formula in c is checked by Monte Carlo (300,000 cone points; six test places; agreement within 0.001), not in Lean.

**Words.** I avoid "reality", "observation" and "resources" in theory statements. "Observation" already names records (S25/S26); "reality" and "resources" are Will's explanation and an application reading (§8). The theory words used are geometric: *interior residual*, *span*, *mixture*, *reach*, *excludes*, *inner region*. The mapping to Will's words is given in each candidate's "what it adds", as a reading only.

---

## L06-interior-a. The two-sided gap: exterior and interior residuals of one region

### Plain statement
Let the state space be any finite region between base and apex levels that contains every expression (A6–A8), but **no longer require it to contain the cone** (drop A5). Then it can leave part of the cone uncovered. Two residuals appear:
- the **exterior residual**, the part of the state space outside the cone (today's residual space);
- the **interior residual**, the part of the cone the state space does not reach.

Two facts follow by logic alone. First, Will's own G08 formula, "the difference in volume between the state space and the axiomatic domain space", vol(S) − vol(cone), becomes **exterior minus interior**: a net balance that can be negative. Second, the standard distance between the state space and the cone (PW11) becomes **exterior plus interior**. Under A5 the interior residual is empty and both collapse to today's gap. So the current theory is exactly the special case "interior residual = 0". The interior residual "vs the cone's total volume" is literally the fraction ι = interior residual / (π/3), always in [0, 1].

### Formal statement (gloss on each line)
```
S(σ) ⊆ {0 ≤ h ≤ 1}, measurable, vol S(σ) < ∞, place e ∈ S(σ) for e ∈ σ   A6–A8 kept: S holds the expressions, sits in the slab, is finite
-- A5 (cone ⊆ S(σ)) dropped                                           ADDED: the change Will's direction asks about
ext(σ) := vol(S(σ) \ cone)                                            exterior residual: state space beyond the cone
int(σ) := vol(cone \ S(σ))                                            interior residual: cone the state space leaves uncovered
ι(σ)   := int(σ) / (π/3) ∈ [0, 1]                                     interior fraction: "vs the cone's total volume"
vol(S Δ cone) = ext + int                                             the two-sided distance is the sum      [twoSided_eq, proved]
vol S − π/3   = ext − int                                             G08's formula is the net balance        [net_eq, proved]
cone ⊆ S  ⇔  cone \ S = ∅                                             A5 holds exactly when there is no interior residual [A5_iff_intRes_empty]
int ≤ π/3                                                             the interior residual never exceeds the cone [intRes_le_cone]
for S inside Will's cylinder: vol S / π = 1/3 + (2/3)·ε − (1/3)·ι,    the state space's share of the cylinder, written as
  with ε := ext / (2π/3)                                              cone share + exterior share of the room − interior share of the cone
```

### What it adds
- The minimal, conservative way to "account for the interior with its residual vs the cone's total volume": one region, two residuals, one fraction ι of π/3.
- An exact reading of G08's wording: Will's formula already *is* the net of the two residuals; the distance reading is the sum. Under A5 the two agree, which is why the question never arose.
- A decision Will must make, made precise: if L3 stays "n(gap at t′ − gap at t)" (S45), is the gap the **net** (G08's formula) or the **two-sided distance** (PW11)? They can disagree in sign. Example: exterior 0.3 → 0.1 while interior 0 → 0.3. The net goes 0.3 → −0.2 (it shrank, so L3 > 0). The distance goes 0.3 → 0.4 (it grew, so L3 < 0).

### What it requires
- Will's yes to drop or weaken A5 (cone ⊆ S).
- A choice between net and two-sided for L3 (or keeping L3 on the exterior residual only and reading int separately).
- It does **not** say what fixes S inside the cone: expressions are outside, so with A5 dropped, the interior boundary is still set only by the (open) drawing rule. Candidates b and c each supply one answer.

### ADDED assumptions
1. A5 dropped (or replaced).
2. ext, int, ι as named objects.
3. The choice of net versus two-sided reading of the gap (either one is ADDED until ruled).

### Rulings touched or conflicted
- **A5 / G08 / S50** ("the state space surrounds the cone"): dropped. Needs Will's word.
- **T9** ("residualVolume ≥ 0"): under the net reading it fails; the net can be negative. Under the two-sided reading it holds.
- **§2** "No additional modeled interior is required merely because the reference cone has an interior" and M21 history ("We have no need to model the interior of the cone"): superseded by Will's 2026-10-11 direction, if he rules it.
- **S45 / T5 / T6** (L3's sign): unchanged in form; their meaning depends on the reading chosen.
- No conflict with S47/S49/A13: expressions stay outside.

### Open items served
The interior and its residual (directly); the drawing rule (it states what any drawing rule must now report: two numbers instead of one); measurement (ι is a bounded, cutoff-free fraction).

### Theorem it enables (Lean)
Proved: `twoSided_eq`, `net_eq`, `A5_iff_intRes_empty`, `intRes_le_cone`. Next, the **split-motion bound** (stated, not yet in Lean):
```
theorem split_motion (S₁ S₂ : Set Point) (h₁ : MeasurableSet S₁) (h₂ : MeasurableSet S₂)
    (f₁ : volume S₁ ≠ ⊤) (f₂ : volume S₂ ≠ ⊤) :
    |ext S₁ − ext S₂| + |int S₁ − int S₂| ≤ (volume (symmDiff S₁ S₂)).toReal
```
In plain words: a move of the state space splits into a part outside the cone and a part inside it. Each part bounds the change in its own residual. This sharpens the proved `gap_change_le`.

### Falsifier
Hypothesis HY-a: "in mapped systems, the exterior and interior residuals can move in opposite directions within one window." Falsified by: across many windows of a system with a declared drawing rule and repeated records (for example, a growing or eroding physical boundary such as a crystal face, a biofilm front or a coastline, mapped against a reference cone), the two residuals never move in opposite directions. Then the net and two-sided readings never disagree in sign, and Will's choice between them would have no effect in that kind of system.

### Nearest prior work
The symmetric-difference (Fréchet–Nikodym) metric (Halmos 1950, §40; PW11); the textbook identity μ(A) − μ(B) = μ(A \ B) − μ(B \ A). In image segmentation and shape analysis, "false positive / false negative volume" against a reference shape is the same split (the Dice and Jaccard scores). **Where it differs:** there the reference is the truth to be matched. Here the reference cone is fixed by A and the same for every A (S49), and the split meets a ruled one-sided definition (G08) that becomes the *net*.

### Why it could be a breakthrough
On its own it is bookkeeping (score 6). Its value is that it turns Will's direction into one exact decision: net or two-sided. It also shows his G08 words already contain the interior term with a minus sign. Every other interior candidate must report through these two numbers.

**Self-score: 6/10.**

---

## L06-interior-b. The span: the interior is reached only by mixtures of expressions

### Plain statement
No expression sits inside the cone, but **mixtures** of expressions can. Take every weighted average of the places of a state's expressions. Together these form the **span** of the state, a convex region. (The weighted average is meaningful because height, direction and departure are true scales, G18/G29/S49.) Read the span as the state space, **without** adding the cone to it. The part of the cone that the span reaches is the **interior reach**. The part it misses is the **interior residual**.

Three facts follow from geometry alone:
1. **The two residuals trade.** If the exterior residual is zero, every expression sits exactly on the surface. Then the span is a many-sided solid inscribed in the round cone, so the interior residual is positive. With finitely many expressions, **both residuals can never be zero together**: the round cone has infinitely many corner points (its whole base rim), and a span of finitely many points has only finitely many. So "the gap is never zero" (H1, today only a hypothesis, G25/S50) becomes a **theorem** for the two-sided gap of any finite state. The surface can only be approached as the number of expressions grows.
2. **A is reached only as a mixture.** No expression sits at the apex (S49). The span reaches the apex only if some expressions sit at the top level (height 1) and surround the axis there, so that A is their balance point. All such expressions lie off the cone, so reaching A forces exterior residual.
3. **Zero exterior residual means A is unreached.** If every expression is on the surface, none is at height 1, so the span stays strictly below A.

This matches Will's explanation as a reading, not as theory: what is inside "cannot be observed directly, only approximated or constructed". Inside points are *constructed* as mixtures of outside expressions, and A itself only ever as a balance point.

### Formal statement (gloss on each line)
```
P(σ) := { place e : e ∈ config σ }                         the places of the state's expressions (finite, ADDED: finite states)
span(σ) := convexHull P(σ)                                 every weighted average of those places
S(σ) := span(σ)                                            ADDED drawing rule: the state space IS the span (E3's hull, without the cone added)
reach(σ) := span(σ) ∩ cone                                 the interior the state reaches by mixtures
int(σ) := vol(cone \ span(σ)), ext(σ) := vol(span(σ) \ cone)   the two residuals (as in L06-interior-a)
(i)   ext(σ) = 0 ∧ span has interior ⇒ ∀ e, departure(e) = 0      no exterior residual ⇒ every expression on the surface
(ii)  P(σ) finite ⇒ ext(σ) + int(σ) > 0                     finitely many expressions never close both residuals
(iii) apexPt ∈ span(σ) ⇔ 0 ∈ convexHull { horizontal position of e : height e = 1 }   A is reached only as the balance of top-level expressions
(iv)  apexPt ∈ span(σ) ∧ span has interior ⇒ ext(σ) > 0     reaching A forces exterior residual
(v)   ext(σ) = 0 ⇒ apexPt ∉ span(σ)                         all on the surface ⇒ A is not reached
```
Proof sketch of (ii): if vol(span Δ cone) = 0, then two closed convex bodies agree up to zero volume, so they are equal (each is the closure of its interior; if the span has empty interior, the interior residual is the whole cone, π/3 > 0). But the span has at most |P| corner points (extreme points), while every point of the cone's base rim is a corner point. Contradiction. Proof of (iii): height 1 is the top of the slab (A7), so a weighted average reaches height 1 only from places at height 1. Then (v) follows from S49: on the surface, height 1 means the apex, which is excluded.

### What it adds
- **What fixes the interior** although expressions are all outside: the expressions themselves, through their mixtures. No new primitive is needed beyond the drawing rule.
- **H1 as a theorem** (for the two-sided gap, for finite states) instead of a hypothesis. This is the first route by which "the surface is an asymptotic limit" follows from geometry rather than from a rate law (compare E4, which needs an added Lipschitz law).
- A **trade-off law** between the exterior and interior residuals. Exterior zero forces interior positive. Reaching A forces exterior positive.
- A geometric meaning for "A is reserved" (S49): A is never an expression and is reachable only as a balance point of top-level expressions surrounding the axis.
- An application reading (§8, not theory) for Will's "space of resources" and "artificial things": the span is what the state can *construct* by combining its expressions. The interior residual is what it cannot construct.

### What it requires
- A drawing rule (the convex span), selected only as a **candidate** (§12 stays open, like the cylinder).
- Finite states for (ii). Infinite states can close both residuals in the limit.
- A5 dropped (as in a).

### ADDED assumptions
1. Drawing rule S(σ) = convexHull(places), cone not added.
2. Finitely many expressions per state (for (ii)).
3. Weighted averages in the Cartesian embedding of (height, direction, axis distance) are meaningful (supported by the true-scale rulings G18/G29, but the embedding is ADDED).
4. The two-sided gap of L06-interior-a.

### Rulings touched or conflicted
- **A5 / G08 / S50**: dropped, as in a.
- **§2** "no additional modeled interior" and M21 history: superseded if ruled.
- **G25 / S50** "no rule on whether the gap reaches zero": no conflict. The *ruled* exterior gap can still reach zero. What becomes a theorem is the positivity of the *two-sided* gap under an added drawing rule. H1 itself stays Will's hypothesis for the ruled gap (T17 kept).
- **S49 / A13** (apex reserved, expressions outside): used, not changed.
- **E3** (convex hull candidate): refines it. E3 kept the cone inside, which hides every result above.

### Open items served
The interior and its residual; the drawing rule (gives a candidate with consequences); H1 (a conditional derivation); measurement (int is computable from expression places alone); the meaning of "A is the apex" (A reachable only as a balance point).

### Theorem it enables (Lean)
Stated in `L06Interior.lean`, **unproved** (`sorry`):
```
theorem span_twoSided_pos (E : Finset Point)
    (hE : ∀ p ∈ E, p ∉ interior cone ∧ 0 ≤ p.2 ∧ p.2 ≤ 1) :
    0 < volume (symmDiff (convexHull ℝ (E : Set Point)) cone)
```
Easier companions to prove next: (iii) `apexPt ∈ convexHull E → apexPt ∈ convexHull {p ∈ E | p.2 = 1}` for E in the slab; and (v).

### Falsifier
Mathematical companion hypothesis HY-b1: the least two-sided gap reachable with n expressions falls no faster than about c/n (the polytope-approximation rate n^(−2/(d−1)) for d = 3; the cone's rim and apex may change the constant or add a logarithm). It is falsified by a numerical construction of n-point spans whose two-sided gap falls faster than any c/n.

Empirical hypothesis HY-b2 (the reading): in a system whose state space is well described by the span rule, a finite set of maximally compatible (zero-departure) expressions always leaves some interior unreached. **Falsifier:** a mapped system where finitely many surface expressions demonstrably reach every interior point. A good kind of system is **mixing**: color reproduction from primaries, chemical blending of feedstocks, or diets built from foods in nutrient space. If a declared mapping places the mixable components as expressions and an independent measure shows full reach, the span reading is wrong for that system. The mathematics stays true.

**Discriminating test with c:** observe states whose expressions all sit on the surface. b predicts interior residual > 0; c predicts interior residual = 0.

### Nearest prior work (from memory; no search in this wave)
- Carathéodory's theorem and Krein–Milman (every point of a compact convex set is a mixture of extreme points).
- Polytope approximation of convex bodies (Macbeath 1951; Gruber; Böröczky; Schneider, *Convex Bodies*), which gives the n^(−2/(d−1)) rate.
- **Color science:** no finite set of real primaries reproduces every visible color, because the spectral locus is curved. A display's gamut is the convex hull of its primaries, and "gamut coverage" is an interior fraction.
- Quantum state spaces: mixed states are mixtures of pure states, and the Bloch ball is not a polytope (PW3).
- Nutritional geometry (Simpson & Raubenheimer): an intake target is reachable only inside the hull of the available foods. Citation UNVERIFIED.

**Where it differs:** in all of these the generating points are *inside or on* the target body and the target is the set to fill. In Obelisk the generators lie *outside or on* a reference cone fixed by A. The apex is reserved and never a generator, and the result is a **trade-off** between overshoot (exterior) and undershoot (interior), plus the special status of A as a pure balance point. None of these sources has an apex reserved for the defining reference, or an exterior/interior trade law.

### Why it could be a breakthrough
It answers the lens's hardest question, "what fixes the interior when every expression is outside?", with no new primitive. It converts H1 from a hypothesis into a theorem for the two-sided gap. It gives the apex/A a geometric role (a balance point that can only be constructed). And it ties directly to Will's own words ("only approximated or constructed").

**Self-score: 8.5/10.**

---

## L06-interior-c. Exclusion seen from A: the inner region is the dual of the outer one

### Plain statement
Stand at A (the apex) and look down into the cone. Every place has a direction from A. Say an expression **excludes** an interior point when, seen from A, the two directions are **more than a right angle apart**. The **inner region** of a state is the part of the cone that no expression of the state excludes. The **interior residual** is the part excluded by at least one expression.

The 45° cone has a property no other round cone has: it is its own dual (proved: `selfDual_iff`). From this:
1. **Mirror theorem (proved).** A place excludes some of the interior **exactly when it lies off the cone**, and a place on the surface excludes nothing. This holds for every place **if and only if the sides are at 45°**. So at 45°, and only at 45°, exterior departure and interior exclusion are one and the same fact. That is a candidate meaning for the 45° angles (Will's open remark under G10/S49).
2. **No departure, no interior residual.** At 45°, the interior residual is empty exactly when every expression has zero departure.
3. **One expression's share (closed form, checked numerically).** An expression at height h and axis distance r excludes a fraction of the cone's volume equal to the share of a unit disc cut off by a chord at distance a = (1 − h)/r from the centre:
   f(a) = (arccos a − a·√(1 − a²)) / π.
   This is 0 on the surface (a = 1) and rises to 1/2 as a → 0 (an expression at the top level, or very far out). Along a ray (fixed content, S51) it **strictly rises with departure**, since a = 1/(1 + departure/(1 − h)).
4. **The axis is never excluded.** Points on the central axis (pure height, no direction) pair non-negatively with every place, so the inner region always contains the axis.
5. **More expressions, smaller inner region (proved).** The inner region is the cone intersected with the dual of the expressions, so adding expressions can only shrink it.

The gap (exterior residual) **does not change**. A5, T9, L3 and the State Law stay exactly as ruled. The interior residual is a second, separate quantity fixed by the same expressions.

### Formal statement (gloss on each line)
```
v(p) := (horizontal position of p, 1 − height p)           ADDED: place p seen from A (A as origin, depth below A as 2nd coordinate)
⟨v, w⟩ := v₁·w₁ + v₂·w₂                                    ADDED: angle comparison, using G10's common unit for height and distance
Excludes(e, y) :⟺ ⟨v(y), v(place e)⟩ < 0                   seen from A, y and e are more than a right angle apart
I(σ) := { y ∈ cone : ∀ e ∈ σ, ⟨v(y), v(place e)⟩ ≥ 0 }      inner region: the cone no expression excludes
     = cone ∩ (cone ∪ P(σ))*                                (self-duality) the dual of the outer conic hull, cut at the base
intRes_c(σ) := cone \ I(σ),  ι_c(σ) := vol(intRes_c σ) / (π/3)   interior residual and its fraction of the cone
mirror:  (∀ p, p ∉ K_k ↔ ∃ y ∈ K_k, ⟨y, p⟩ < 0) ↔ k = 1   "off the cone ⇔ excludes something" holds for all places only at 45° [mirror_iff, proved]
antitone: P₁ ⊆ P₂ ⇒ I(P₂) ⊆ I(P₁)                         more expressions, smaller inner region   [inner_antitone, proved]
single:  vol(cone excluded by e) / (π/3) = f((1 − h_e)/r_e)  one expression's share, f(a) = (arccos a − a√(1−a²))/π   [Monte Carlo]
bounds:  max_e f(a_e) ≤ ι_c(σ) ≤ min(1, Σ_e f(a_e))         the union lies between the largest single share and the sum
axis:    ∀ t ∈ [0,1], (0, t) ∈ I(σ)                          the axis is never excluded
```

### What it adds
- **What fixes the interior** while every expression is outside: the expressions, through angle comparison from A. The inner boundary is the **dual** of the outer conic hull, which answers INTERIOR-PROMPT Q1(b) ("two boundaries") with a rule, not a choice.
- **A provable link between interior and exterior** (the lens's request): at 45°, departure > 0 ⇔ exclusion ≠ ∅, per place. The excluded share is a strictly increasing function of departure along each ray, in closed form.
- **A candidate meaning of the 45° angles** (an open item): the unique round cone where exterior departure and interior exclusion coincide. This turns PW2's "observation about the shape" into a statement about the theory's own objects (expressions and residuals).
- **Bounded, cutoff-free:** ι_c ∈ [0, 1] with no chosen cylinder. A single expression never excludes more than half the cone.
- A matrix reading (PW3), not theory: with M(p) the 2×2 symmetric matrix of a place, ⟨v(y), v(p)⟩ = ½·trace(M(y)M(p)). Exterior places are indefinite matrices. "Excludes" is "has negative trace-pairing with", the structure of a *witness* in convex duality.
- Application reading (§8, not theory) of Will's "actual reality inside": the inner region is the part of the interior that no present expression contradicts. It is consistent with every expression of the state.

### What it requires
- A as origin and an angle comparison (inner product) on the whole space, using G10's common unit (PW2 notes the theory has none yet).
- Nothing about the drawing rule: A5 can stay.

### ADDED assumptions
1. The inner product, with A as origin and depth as the second coordinate.
2. "Excludes" as the right-angle criterion.
3. I(σ), intRes_c, ι_c as named objects.

### Rulings touched or conflicted
- **§2** "no additional modeled interior" / M21 history: superseded if ruled (as for every candidate).
- **A5 / T9 / L3 / State Law: untouched.** This is c's main structural advantage over a and b.
- **A12 / T12 (compatibility):** f is **not** an admissible compatibility formula. It depends on departure *relative to* the cone radius (1 − h), so across heights it can order places differently from departure: a place at h = 0.9 with departure 0.1 excludes more than one at h = 0 with departure 0.2. The candidate keeps f as a separate measure and does not touch compatibility. If Will ever wanted compatibility read as interior exclusion, T12's "function of departure alone" would have to change. Flagged, not proposed.
- **G10 / S49:** used. The result depends on 45° and on the common unit.
- **S49 (apex reserved):** consistent. A is the origin of the angle comparison, not an expression.

### Open items served
The interior and its residual; the meaning of the 45° angles; measurement (ι_c is computable from expression places alone); the cross-axiom frame (the construction is the same for every A, since the cone is, S49).

### Theorem it enables (Lean)
Proved in `L06Interior.lean`:
```
theorem mirror_iff (k : ℝ) (hk : 0 < k) :
    (∀ p, p ∉ roundCone k ↔ Excludes (roundCone k) p) ↔ k = 1
theorem inner_antitone (K : Set (Plane × ℝ)) (E₁ E₂ : Set (Plane × ℝ)) (h : E₁ ⊆ E₂) :
    {y ∈ K | ∀ p ∈ E₂, 0 ≤ pair y p} ⊆ {y ∈ K | ∀ p ∈ E₁, 0 ≤ pair y p}
```
Next: the volume formula `volume {y ∈ truncCone | pair y p < 0} = ofReal ((arccos a − a√(1−a²))/3)` with `a = p.2/‖p.1‖` for `‖p.1‖ ≥ p.2 ≥ 0`. This would go through `volume_slices`-style slicing: each depth slice is a disc minus a circular segment, and scale invariance gives the factor t²).

### Falsifier
Hypothesis HY-c: the interior residual of a state is fixed by **relative** departure, a = (1 − h)/r, not by absolute departure. Two expressions with equal departure at different heights should leave different interior residuals, with the higher one leaving more.

**Falsifier:** in a mapped system with an independent interior measure, interior effects track absolute departure across heights rather than relative departure. A natural test bed is **two-level physical systems**: real 2×2 density matrices, where the cone is literally the PSD cone (PW3) and "excludes" is negative trace-pairing. A second test bed is any system whose mapping has many expressions near the top level.

**Discriminating test with b:** a state whose expressions all sit on the surface. c predicts no interior residual; b predicts some.

### Nearest prior work (from memory; no search in this wave)
- Self-duality of the second-order (Lorentz) cone and of the PSD cone (Boyd & Vandenberghe 2004; PW2/PW3).
- Bipolar theorem and Farkas's lemma (a point off a closed convex cone is separated from it by an element of the dual cone).
- Entanglement witnesses (Horodecki 1996; Terhal 2000): an operator with negative expectation on some states detects them.
- The circular-segment area formula (classical).

**Where it differs:** in duality theory the dual cone is a separate object in a dual space. Here self-duality at 45° puts it *in the same space, inside the same cone*, so each exterior expression acts on the interior directly. Witnesses detect states outside a convex subset; here exterior places exclude interior points. The per-expression share formula and the "only at 45°" mirror are, to my knowledge, not stated anywhere.

### Why it could be a breakthrough
It fixes the interior from the outside with no new region, no drawing rule and no change to the gap. It links exterior and interior residuals by a proved theorem. It gives the 45° angles a meaning stated in the theory's own objects, and it is uniform across every A. It is the strongest candidate for Will's question "how do we add it?" that leaves every ruled item (A5, T9, L3, State Law) untouched.

**Self-score: 8/10.**

---

## Notes for later waves
- a is the accounting layer that b needs. c does not need it (c keeps A5).
- b and c are rivals with a sharp discriminating observation (all expressions on the surface). Both could also coexist as two named interior residuals, the "unreached" interior (b) and the "excluded" interior (c), but that doubles the vocabulary. Will should choose.
- Open in all three: the sign convention if an interior residual enters L3. "Positive when the gap shrinks" (S45) extends naturally to the two-sided gap. It does not extend to the net. A separate interior reading would need its own sign ruling.
- Not explored: weighted interior residuals (for example, weighting by depth inside the cone, −λ_min in the matrix picture, the mirror of departure). That is a candidate measure, not a structure.
