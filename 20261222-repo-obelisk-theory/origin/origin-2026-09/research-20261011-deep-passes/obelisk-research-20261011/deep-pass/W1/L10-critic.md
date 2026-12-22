# W1 / L10: Critic — structural holes

**Wave 1 (diverge). Lens L10. Every item here is PROPOSED. None of it is Obelisk theory** (CANON §0 rule 1; Will's standing rule: "Do not present your added laws as my theory."). Every assumption no ruling supplies is marked **ADDED**. No driving law, drawing rule, normalization or work law is selected (S27, §12, S45, S30). Nothing here computes, selects or sets A (S41). No web search was used. Lean file: `lean-test/Obelisk/Deep/L10Critic.lean` (namespace `Obelisk.Deep.Critic`; status at the end).

## The holes this lens found

Reading the approved rules for structure that is placed but never used:

| # | Hole | Where it shows |
|---|---|---|
| H1′ | **Direction is decorative.** Every quantity the theory reads (gap, L3, V, departure, compatibility, the State Law's verdict) is unchanged by any rotation about the axis *and by any mirror* (input ↔ output). So the S49 placement "global 0°, output 90°, local 180°, input 270°", which fixes an orientation (counterclockwise from global you meet output first), has no consequence anywhere. The theory cannot tell input from output except by label. | D2, D3, D7; S49 (G29) |
| H2′ | **Height enters L3 only through volume, and compatibility enters it not at all.** Departure (compatibility, S51) is defined per place; the gap is a volume; nothing states how the one becomes the other. | D3, A12; S50, S51 |
| H3′ | **A10 has an unread consequence.** Content fixes the ray (height and direction), so a persisting content can only move in and out along a horizontal ray. No content ever changes height or direction. "Internal motion, directional circulation" (S34) therefore cannot be content moving around the axis. The theory has not said what it is instead. | A10; S51; S34 |
| H4′ | L2 never meets geometry; agents never meet readings. (Not pursued as a candidate: S44 forbids computing L2, and L03 already relates agents to the gap. Noted for the clusterer.) | S44, S48 |

The three candidates close H1′, H2′ and H3′. They interlock: **a** gives direction a quantity, **b** gives height and compatibility an exact place in the gap, **c** says how any change of the gap can be carried given A10, and so what any circulation found by **a** must be.

| ID | Candidate | Changes a ruling? | Key theorem | Lean | Self-score |
|---|---|---|---|---|---|
| L10-critic-a | The residual's **lean** (directional moment) and its **circulation** (signed swept area) | No | The State Law is blind to circulation: there are histories with L3 = 0 in every window and non-zero circulation; circulation is the only quantity that changes sign under input ↔ output | `lean_eq_zero_of_halfTurn` (see end) | 7.5 |
| L10-critic-b | The **boundary departure field**: the gap as a height-weighted integral of the aggregate expression's departure on each ray (Pappus form) | No | gap = ∫∫ δ(1 − h + δ/2) dθ dh for every radial drawing rule; pointwise compatibility gain ⇒ L3 ≥ 0; the gap is first-order blind to departure near A | `pappus_symm`, `band_mono` (see end) | 7 |
| L10-critic-c | **Two routes only**: re-expression and turnover. A shrink needs content re-expressed closer to the surface, or content that ceased to be expressed | No | Under any dominance-respecting drawing rule (hull, shadow), L3 > 0 ⇒ inward re-expression ∨ cessation; and no content ever migrates in height or direction | `hull_mono_of_dominated` (see end) | 6.5 |

---

## L10-critic-a. The residual's lean and its circulation

### Plain statement

The gap says how much residual space there is. It does not say *where around the axis* the residual sits. Give the residual a **lean**: add up, over every point of the residual, the unit arrow from the axis toward that point. The result is one arrow in the plane of the two horizontal axes. Its component toward output (90°) says how much more residual lies on the output side than the input side. Its component toward global (0°) does the same for global against local.

Across a window, the lean can turn. The **circulation** of a window is the signed area swept by the lean between the record at t′ and the record at t. It is positive when the lean turns the way the S49 poles are placed (global → output → local → input) and negative the other way.

Three facts follow, all by geometry alone:
1. The cone, the cylinder and any state space symmetric about the axis have zero lean. The lean sees only one-sided residual.
2. Turning a state space about the axis leaves its gap unchanged but turns its lean. So there are histories in which **every** window reads L3 = 0 (V = 0 with L2 > 0) while the residual circulates steadily. The State Law cannot see circulation. This turns the approved sentence "Zero net change … does not establish that no dynamics occurred" (§4) into a theorem with an explicit witness.
3. Mirroring (swapping input and output) changes nothing the theory now reads, and reverses the sign of circulation. Circulation is the **first quantity in the theory that tells input from output** by more than a label. It is what makes the ruled orientation of the poles carry consequence.

With L10-critic-c: since content never moves in direction (A10), any circulation is a pattern that travels across contents (a wave of re-expression and turnover around the axis), never content carried around the axis.

### Formal statement (gloss on each line)

```
u(p) := p₁ / ‖p₁‖  for p off the axis                          the unit horizontal arrow from the axis toward p
lean S := ∫_{S \ cone} u(p) dp   ∈ ℝ²                           ADDED: the residual's directional moment
leanOut S := ⟪lean S, e(90°)⟫;  leanGlob S := ⟪lean S, e(0°)⟫     its output-over-input and global-over-local components
balance S := ‖lean S‖ / gap S   ∈ [0,1]  (gap S > 0)              how one-sided the residual is
circ W := ½ · (lean S_{t′} × lean S_t)                            ADDED: signed area of the triangle (0, lean at t′, lean at t),
                                                                 read from the two records only, as L3 is (G16)
                                                                 × is the 2-D cross product, its sign fixed by the S49 orientation
wind (over a chain of windows) := Σ angle turned by the lean / 2π   net turns, defined while the lean is never zero
```

Theorems (stated for Lean):

```
T-a1  halfTurn⁻¹ S = S → lean S = 0                          symmetric residual has no lean       [PROVED: lean_eq_zero_of_halfTurn]
T-a2  ‖lean S‖ ≤ gap S                                       the lean never exceeds the gap (norm of an integral)
T-a3  cone ⊆ S₁, S₂ → ‖lean S₁ − lean S₂‖ ≤ vol(S₁ Δ S₂)       the lean moves no more than the state space moved
T-a4  R_φ := rotation by φ about the axis:
        gap (R_φ S) = gap S  ∧  lean (R_φ S) = R_φ (lean S)    rotation keeps the gap, turns the lean
      ⇒ for S with lean S ≠ 0 and 0 < φ < π, the history S_k := R_{kφ} S has
        rawChange = 0 on every window, and circ = ½‖lean S‖² sin φ > 0 on every window
                                                             blind-spot theorem: L3 = 0 everywhere, circulation ≠ 0
T-a5  M := reflection across the global–local line (input ↔ output):
        gap, height, departure, compat, outcome unchanged;  circ ↦ −circ
                                                             circulation is mirror-odd; nothing else is
```

### What it adds

- The first role for the direction axes (local/global, input/output) in any quantity, and the first role for the ruled orientation of the poles (S49).
- A geometric home for "directional circulation" (S34) that needs no agent, no aggregate-direction rule for an agent (E6 needed one) and no cycle reference (E1). It is read from the same records as the gap.
- A precise statement of what the State Law cannot see.

### What it requires

- A drawn state space at each record (as the gap already does; the drawing rule stays open).
- Lebesgue integration of a vector field over the residual (the gap already uses Lebesgue volume).

### ADDED assumptions

1. The lean (the residual's first directional moment) as an object of the theory.
2. Circulation as the signed area between the leans at the two records.
3. Using the S49 orientation (global → output → local → input counterclockwise) as the sign convention for circulation. S49 fixes the placement; using it in a law is ADDED.
4. Weighting every residual point equally (unit volume, as the gap does). A density-weighted lean (L04-work-a) is a variant.

### Rulings touched or conflicted

- **S49 (G29):** "This is a placement, not a claim of independence." The lean claims no independence of the two horizontal axes; it reads both components at once. "Which pole is at 0° is labelling only": relabelling rotates the lean's components together; circulation is unchanged by any relabelling that keeps the orientation.
- **S42/S44 State Law:** unchanged. Lean and circulation are not part of any verdict. They are a separate reading of the same two records, held as a candidate.
- **§4/S29:** "Separate quantities need not be causally or statistically independent." Circulation is a separate quantity; T-a4 shows it is not determined by L3.
- **S27:** no dynamics selected; T-a4 is a model, not a law.
- **S46:** circ uses two records, like L3; wind uses a chain of windows.
- No conflict found.

### Open items served

Internal motion and directional circulation (S34); the meaning of the direction axes; measurement (a second record-level quantity); governing dynamics (any proposed law must now account for circulation as well as gap change); cross-axiom frame (the lean is the first quantity whose comparison across A needs the poles to be aligned, so it sharpens that question).

### Theorem it enables (Lean)

```lean
theorem rotation_blind (S : StateSpace) (φ : ℝ) (hφ : 0 < φ ∧ φ < π) (hl : lean S.carrier ≠ 0) :
  ∃ hist : ℕ → StateSpace, (∀ k, (hist (k+1)).residualVolume = (hist k).residualVolume) ∧
    ∀ k, 0 < cross (lean (hist k).carrier) (lean (hist (k+1)).carrier)
```
(History k = rotation of S by kφ; needs that rotations about the axis preserve volume and fix the cone, and that the lean is rotation-equivariant.) Proved: `lean_eq_zero_of_halfTurn` (T-a1). `rotation_blind` is stated, not proved.

### Falsifier

HYPOTHESIS (not theory): **in systems with endogenous cycles, the residual circulates with a fixed sign.** Where an application has a declared gap and the system has an independently established stable cycle (e.g. a chemical clock, a circadian or cardiac rhythm, a limit-cycle mechanical oscillator, each mapped under a declared coordinate assignment), the lean winds a non-zero whole number of turns per cycle, with the same sign on every cycle.
- **Counts against it:** the lean swings back and forth along a line (net winding 0 per cycle), or its winding sign changes from cycle to cycle, in such a system.
- A second, weaker check: windows with |L3| near zero carry circulation more often than in shuffled controls of the same records.

### Nearest prior work (from memory; no search in this wave)

- First moments and centroids; the dipole term of a multipole expansion.
- The mean resultant vector of circular statistics (Rayleigh's R̄ is the analogue of `balance`).
- Kepler's areal velocity and angular momentum (signed swept area); the winding number and Poincaré's rotation number.

**Where it differs.** These are moments of a mass distribution in an otherwise featureless plane. Here the moment is of the *residual* between a fixed 45° reference cone and a drawn state space, it is taken in the plane of two named axes with a ruled orientation, and its point is a separation theorem: it is exactly the part of the state the State Law's scalar cannot see.

### Why it could be a breakthrough

It is the smallest object that ends the direction axes' decorative status. Today the theory places four poles and an orientation and then reads only rotation- and mirror-invariant scalars, so input and output could be swapped with no observable change. The lean makes the poles observable, and circulation makes the orientation observable. Together with A10 (candidate c) it predicts that circulation is always a travelling pattern across contents, which is a strong structural claim about what "internal motion" can be.

### Self-score: 7.5

---

## L10-critic-b. The boundary departure field: the gap in Pappus form

### Plain statement

The aggregate expression (the outer boundary of the state space) sits at some departure on every horizontal ray, that is, at every height h and direction θ. Call it δ(h, θ). Suppose the state space meets each horizontal ray from the axis in one stretch starting at the axis. This holds for **every convex drawing rule and for E3's shadow rule**, because the cone already contains the axis. Then the gap is exactly

> gap = ∫₀¹ ∫₀^{2π} δ(h, θ) · (1 − h + δ(h, θ)/2) dθ dh.

Each ray's departure counts with a weight: the height still remaining to A (1 − h) plus half the departure. That weight is the radius of the middle of the residual stretch on that ray (Pappus's centroid rule).

Consequences:
1. **Compatibility enters the gap.** The gap is zero exactly when the boundary departure is zero almost everywhere. If the boundary's departure falls (weakly) on every ray between t′ and t, then L3 ≥ 0; equivalently, for every admissible compatibility function, the boundary became at least as compatible on every ray. (The converse fails: a gain near the material end can outweigh a loss near A.)
2. **Height enters L3 by a definite weight.** The same change of departure counts with weight (1 − h) + mean departure. Near the material end it counts at first order. Near A it counts only at second order: as h → 1, a small departure δ adds only δ²/2 per unit of angle and height. **The gap is first-order blind to departures near A.**
3. **A reading of the 45° sides.** The weight 1 − h is the cone's radius at height h. Only because the sides are at 45° does that radius equal the height remaining to A. So at 45°, horizontal departure and height remaining to A trade one-for-one in the gap. For sides of slope k the weight would be k(1 − h), not (1 − h).

### Formal statement (gloss on each line)

```
ray(h,θ) := { (r·e(θ), h) : r ≥ 0 }                              the horizontal ray from the axis at height h, direction θ
Radial(S) :⟺ ∀ h θ, S ∩ ray(h,θ) = { r ∈ [0, ρ_S(h,θ)] }          ADDED (a class, not a selection): one stretch per ray, from the axis
δ_S(h,θ) := ρ_S(h,θ) − (1 − h)  ≥ 0                               the boundary place's departure on that ray (Place.departure of that place)
gap S = ∫₀¹ ∫₀^{2π} δ_S (1 − h + δ_S/2) dθ dh                      THEOREM under Radial (Pappus form)
rawChange W = ∫₀¹ ∫₀^{2π} (δ_{t′} − δ_t)(1 − h + (δ_{t′} + δ_t)/2) dθ dh
                                                                 L3's argument as a weighted sum of departure decreases
```

Theorems:

```
T-b1  Radial S ∧ measurable ⇒ gap S = ∫∫ δ_S (1 − h + δ_S/2)       Pappus form
T-b2  convex S ⊇ cone ⇒ Radial S;  ⋃ of convex sets each ⊇ axis segment ⇒ Radial
                                                                 the hull and shadow rules are in the class
T-b3  δ_t ≤ δ_{t′} on every ray ⇒ rawChange W ≥ 0 ⇒ L3 ≥ 0          pointwise compatibility gain gives a non-negative reading
                                                                 [PROVED, symmetric case: band_mono]
T-b4  δ ≤ η on heights [1−ε, 1] only ⇒ gap ≤ 2π ε η (ε + η/2)     near A the gap is second-order in departure
T-b5  δ independent of θ, continuous:
        gap = 2π ∫₀¹ δ(h)(1 − h + δ(h)/2) dh                      [PROVED: pappus_symm]
      (constant δ gives π(δ + δ²), matching L02's uniform shell)
```

### What it adds

- An exact bridge from per-place departure (compatibility, S51) to the aggregate gap (S50) for a whole class of drawing rules, without selecting one.
- A definite role for height in L3: the weight 1 − h.
- A candidate geometric meaning for the 45° sides (an open item): the gap trades horizontal departure against height remaining to A at exactly 1 : 1.
- A sharp form of H1 under Radial: the gap is never zero ⇔ at every moment the boundary departure is positive on a set of rays of positive measure.

### What it requires

- The Radial class (a stated condition on the drawing rule, as the hull-type class in L05 is).
- Measurability of the boundary departure field.

### ADDED assumptions

1. The Radial class of drawing rules.
2. Applying departure to the boundary of the state space, which is a place but not an expression. Place.departure is defined for every place; reading it on the boundary as "the aggregate expression's departure" is ADDED.

### Rulings touched or conflicted

- **S50/G08, §12:** the drawing rule stays open; Radial is a class satisfied by the hull and shadow candidates (E3), not a selection.
- **S51/G24:** departure measures compatibility. The boundary is not an expression; the candidate reads departure there and says so (ADDED 2). Compatibility is not entailment (S31): nothing here says the boundary *follows from* A.
- **S49:** uses the 45° sides and the true scales; no change.
- **S45:** L3 unchanged; only its argument is rewritten.
- No conflict found.

### Open items served

Drawing rule (an exact formula for a class); meaning of the 45° angles; measurement (the gap from per-ray boundary departures); the interior and its residual (the same formula with δ < 0 gives the interior shortfall on each ray, −∫∫ |δ|(1 − h − |δ|/2), so a two-sided version is immediate if Will rules one in; L06 territory).

### Theorem it enables (Lean)

`pappus_symm` (proved, symmetric case):
```lean
theorem pappus_symm (δ : ℝ → ℝ) (hδ : Continuous δ) (h0 : ∀ z ∈ Set.Icc (0:ℝ) 1, 0 ≤ δ z) :
  (volume (bandSpace δ)).toReal - (volume cone).toReal =
    ∫ z in (0:ℝ)..1, 2 * π * (δ z * (1 - z + δ z / 2))
```
The full T-b1 needs integration in cylindrical coordinates over (h, θ); stated, not yet proved.

### Falsifier

The formula is a theorem; what can fail is whether a kind of system's aggregate expression is radial.
- HYPOTHESIS (not theory): **for systems whose state spaces are drawn by a declared rule from mapped places, the aggregate expression is radial**, so recorded rawChange equals the Pappus integral of the recorded per-ray boundary departures, and every window in which the boundary departure fell on every ray reads L3 ≥ 0.
- **Counts against it:** a window in which every ray's recorded boundary departure fell but the recorded gap grew. That shows overhangs or hollows (a non-radial aggregate expression, e.g. under an alpha-shape rule), and then T-b3 does not apply to that kind of system.
- Where to look: any application that records both per-place departures and a drawn state space; growth of a physical structure measured against a fixed conical reference form is the plainest case.

### Nearest prior work (from memory)

- Pappus–Guldinus centroid theorem (volume of revolution = area × path of centroid).
- The radial function of star bodies and the dual Brunn–Minkowski theory (volume = (1/n)∫ρⁿ).
- Steiner's formula for parallel bodies; L02's uniform shell π(δ + δ²) is the constant-δ case.

**Where it differs.** The integrand is in the theory's own compatibility coordinate (departure) measured from a fixed 45° reference, not in the radius; the result is a *sign* theorem for L3 from pointwise compatibility gains, and the weight's identity with "height remaining to A" holds only at 45°.

### Why it could be a breakthrough

It closes two holes at once: compatibility had no route into the gap, and height entered the gap only as a volume. It does so without choosing a drawing rule. It also yields the first non-trivial candidate meaning of the 45° sides that is a statement about the gap, and the striking corollary that the gap is first-order blind to departure near A.

### Self-score: 7

---

## L10-critic-c. Two routes only: re-expression and turnover

### Plain statement

Content fixes its ray (A10). So a content's expressions can only lie further out or closer in along one horizontal ray; **no content ever changes its height or its direction**. Between the record at t′ and the record at t, the expressed places can therefore change in only two ways:
- **re-expression:** content expressed at both records now sits at a different departure on its own ray;
- **turnover:** content is expressed at one record and not the other.

Then, for every drawing rule that respects "further out on the same ray" (the hull rule and the shadow rule do):

> **A positive L3 needs at least one content re-expressed closer to the surface, or at least one content that ceased to be expressed.**

If neither happened, every place at t′ has a partner at t on the same ray at least as far out, the state space at t′ lies inside the one at t, and the gap cannot have shrunk.

Two further consequences:
1. **Nothing migrates.** Any change in where the expressed places sit in height or around the axis is carried by turnover alone. Directional circulation (candidate a) and any drift toward A or toward the material end are travelling patterns across contents, like a wave whose medium moves only radially, never content carried along.
2. **Stigmergy splits in two** (S34, S37). A trace left by work can shrink the gap only by moving existing content inward or by ending some content's expression; adding expressed content never shrinks it (consistent with L05's "shrink needs erasure", which this refines by content identity).

### Formal statement (gloss on each line)

```
X_s := { place e : e ∈ config s }                                       the expressed places at moment s
X ≼ Y :⟺ ∀ p ∈ X, ∃ q ∈ Y, height q = height p ∧ q₁ = c·p₁ with c ≥ 1      ADDED: every place of X has a partner in Y on its own ray, at least as far out
DomResp(Dr) :⟺ ∀ X Y, X ≼ Y → Dr X ⊆ Dr Y                               ADDED class: the drawing rule respects dominance
Persist := contents expressed at t′ and t;  Ceased := expressed at t′ only;  New := expressed at t only
Inward(c) :⟺ max departure of c at t < max departure of c at t′            content c re-expressed closer to the surface
```

Theorems:

```
T-c1  e, e′ express the same content ⇒ height e = height e′ ∧ direction e = direction e′
                                                             no migration (A10, across moments)
T-c2  Ceased = ∅ ∧ (∀ c ∈ Persist, ¬ Inward c) ⇒ X_{t′} ≼ X_t        no cessation and no inward move ⇒ dominance
T-c3  DomResp Dr ∧ X_{t′} ≼ X_t ⇒ gap(Dr X_t) ≥ gap(Dr X_{t′}) ⇒ rawChange W ≤ 0 ⇒ L3 ≤ 0
T-c4  (two routes) DomResp Dr ∧ L3 W > 0 ⇒ Ceased ≠ ∅ ∨ ∃ c ∈ Persist, Inward c
T-c5  conv(· ∪ cone) is DomResp                              [PROVED: hull_mono_of_dominated, hull_gap_mono_of_dominated]
Split (optional): rawChange = Δ_re + Δ_turn, the symmetric (two-order average) split of
      "move persisting content first, then turn over" and "turn over first, then move"
```

### What it adds

- The unread consequence of A10 made explicit: content identity and ray are locked, so motion in height or direction is never transport.
- A general necessary condition for a positive reading, stated in the theory's own objects (content, expression, departure, L3), valid for a class of drawing rules.
- A home for internal motion and for stigmergy that separates two physically different routes to a shrink.

### What it requires

- Content identity across records (which content each expression expresses), already in the signature (`expresses`).
- A drawing rule in the DomResp class (hull and shadow are in it; L07's reach rule should be checked).

### ADDED assumptions

1. The dominance relation and the DomResp class.
2. Using "the outermost departure of a content" as its re-expression measure when a content has several expressions at one moment.
3. (Optional) the symmetric split of rawChange into the two parts.

### Rulings touched or conflicted

- **A10/S51:** used, not changed. T-c1 reads A10 across moments; this assumes a content's ray does not change between moments, which A10's wording ("Content fixes the ray") supports but no ruling states for moments explicitly. Flag for Will if the clusterer keeps this candidate.
- **S24:** "The content, if not expressed, is stateless": cessation is exactly content passing to statelessness.
- **S30:** no work law; the split is of the gap change, not of work.
- **§12:** no drawing rule selected; DomResp is a class.
- No conflict found.

### Open items served

Internal motion and directional circulation (S34); stigmergy (S34, S37); drawing rule (a class with a consequence); governing dynamics (any law must route a shrink through one of the two moves).

### Theorem it enables (Lean)

Proved: 
```lean
theorem hull_mono_of_dominated (X Y : Set Point) (hX : ∀ p ∈ X, 0 ≤ p.2 ∧ p.2 ≤ 1)
    (h : Dominated X Y) : convexHull ℝ (X ∪ cone) ⊆ convexHull ℝ (Y ∪ cone)
```
To be stated next (T-c4 on the signature): for a `Placement` and `Configurations`, if no content ceased and none moved inward, then `Dominated (X t′) (X t)`.

### Falsifier

HYPOTHESIS (not theory): **in systems whose set of expressed content is fixed (no content appears or ceases), every positive reading coincides with at least one content moving closer to the surface.**
- **Counts against it:** a well-formed positive L3 over a window in which every content kept or increased its departure and none ceased, in a system with tracked content identities and a declared drawing rule. That would show the drawing rule is not dominance-respecting, or that the content's ray changed between moments (an A10 violation in that mapping).
- Where to look: systems with fixed, tracked components measured against a fixed reference form, e.g. a fixed set of oscillators or particles relaxing toward a reference configuration; in expression-profile data the same check applies with each component as one content.

### Nearest prior work (from memory)

- Population-dynamics decompositions of a change into within-unit change and composition change (the Price equation; shift-share analysis), and Shapley-value splits of a change between two factors.
- The distinction between material (Lagrangian) motion and pattern (phase) motion in wave physics.
- L05-stigmergy-b ("shrink needs erasure") inside this pass.

**Where it differs.** The decomposition is forced by the theory's geometry (A10's locked rays), not chosen; the routes are signed by the reference cone (inward means more compatible with A); and the result is a necessary condition for the sign of L3 under a whole class of drawing rules. Unlike L05-b, inward re-expression of the same content counts as its own route, not as erasure.

### Why it could be a breakthrough

It turns an axiom everyone reads statically (A10) into a dynamical constraint: the theory's only possible motions are radial moves along fixed rays and appearance or cessation. That single fact fixes what internal motion, circulation and stigmergy can be, and gives the first general necessary condition for a positive reading.

### Self-score: 6.5

---

## Notes for later waves

- a and c compose: circulation (a) is, by c, always turnover travelling around the axis. A combined object "the residual's harmonic decomposition: monopole = gap (what the State Law reads), dipole = lean, plus the two-route split" is a candidate synthesis for wave 5.
- b and L02 overlap only at constant δ (L02's shell). b and L06 meet if a two-sided gap is ruled in (δ < 0 on a ray is interior shortfall).
- H4′ (L2 ↔ geometry) was left as a hole: the only S44-compatible link is a new contradictory-data clause ("known L2 > 0 while every recorded state in W is empty"), which seemed too shallow to list.

## Lean status

`lean-test/Obelisk/Deep/L10Critic.lean` checks cleanly (`leancheck.sh`, EXIT_STATUS=0), no `sorry`. Each key theorem depends only on `propext`, `Classical.choice`, `Quot.sound`:

| Theorem | Candidate | Statement |
|---|---|---|
| `lean_eq_zero_of_halfTurn` | a (T-a1) | A state space symmetric under the half-turn about the axis has zero lean |
| `pappus_symm` | b (T-b5) | Symmetric case of the Pappus form: gap = ∫₀¹ 2π δ(z)(1 − z + δ(z)/2) dz |
| `band_mono` | b (T-b3, symmetric case) | Boundary departure falling at every height ⇒ the gap does not grow |
| `hull_mono_of_dominated`, `hull_gap_mono_of_dominated` | c (T-c5) | The hull rule respects dominance along rays, so a dominated state cannot have the larger hull gap |

Stated but not yet proved: T-a2 to T-a5 (needs rotation equivariance of the lean), T-b1 in full (cylindrical integration over direction), T-b2, T-b4, and T-c2 to T-c4 on the signature (`Placement`, `Configurations`).
