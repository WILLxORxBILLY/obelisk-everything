# W1 / P03: the four poles under the ruled pairing

**Status: PROPOSED research (wave 1, diverge). Nothing here is Obelisk theory** (CANON §0 rule 1). Every assumption that no ruling supplies is marked **ADDED**. The pairing, "oppose", the dual interior I(σ), IRV and ι are RULED, not ratified (CANON §3b). No Lean was written in this wave. The numerical checks below are pure-Python Monte Carlo runs (120,000 uniform points in the cone), and every result agreed with the closed forms to within sampling error.

Lens: what the ruled pairing says about the direction axes (global 0°, output 90°, local 180°, input 270°; G29/S49).

---

## 0. In plain words

- **One angle per expression.** Seen from A, every expression gets a single **opposition half-angle** ψ = arccos((1 − h)/axisDist), between 0° and 90°.
  - ψ = 0° exactly on the surface.
  - ψ = 90° exactly at A's own level (h = 1).
  - Height and departure enter the interior account only through ψ.
- **The interior is a flat picture (a).** The accounted interior I(σ) is the cone from A over a flat figure in the unit disk. Each expression cuts one circular segment off the disk:
  - the segment sits on the side **opposite** the expression's direction;
  - its arc spans ψ on either side of that opposite direction.
  ι is the share of the disk these segments cover. So direction enters the interior's account directly. A content expressed toward output carves the input side of the interior and nothing within a quarter-turn of output.
- **When two expressions interact (b).** The carvings of two expressions overlap exactly when their directions are less than ψ₁ + ψ₂ apart. This is the same as the segment joining them missing the cone. It follows that:
  - opposite poles (input/output, local/global) never interact, so their carvings simply add;
  - adjacent poles start to interact exactly when ψ₁ + ψ₂ exceeds 90°. For equal departures this is when the axis distance exceeds **√2 × the cone's radius at that height**;
  - below that threshold, ι splits exactly into four independent pole terms. The four terms can total at most **1 − 2/π ≈ 0.363**.
- **Direction and readings (c).** No quantity built from the ruled objects can tell one pole from another. Every one of them is unchanged by turning or mirroring about the axis. Relative direction does enter, through coupling:
  - under the two candidate drawing rules (hull and shadow), the gap and so L3 agree exactly when no two expressions couple;
  - the drawing-rule choice therefore matters only for coupled pairs of directions.

---

## 1. Shared notation (used by all three candidates)

| # | Line | Plain gloss | Basis |
|---|---|---|---|
| N1 | p̂ := (x_p, 1 − h_p) | a place read from A: horizontal position and depth below A | RULED (3b), Lean `fromA` |
| N2 | ⟨⟨q,p⟩⟩ := ⟨x_q, x_p⟩ + (1 − h_q)(1 − h_p); Opp(p,q) :⟺ ⟨⟨q,p⟩⟩ < 0 | the pairing measured from A; "oppose" means more than a right angle apart at A | RULED (3b), Lean `pair`, `Opp` |
| N3 | for an expression e with axisDist r_e > 0, direction θ_e: u_e := (cos θ_e, sin θ_e) | e's unit horizontal arrow | G29/S49, Lean `dirVec` |
| N4 | a_e := (1 − h_e)/r_e ∈ [0,1] | the **surface ratio**: cone radius at e's height over e's axis distance; 1 on the surface, 0 at A's level | derived; pass-1 W7's `a` (A13 gives r_e ≥ 1 − h_e and r_e > 0) |
| N5 | ψ_e := arccos a_e ∈ [0°, 90°] | the **opposition half-angle** of e | **ADDED name** (derived quantity) |
| N6 | D := {y ∈ ℝ² : ‖y‖ ≤ 1} | the unit disk: the cone's base read at unit depth below A | derived (G10/S49) |
| N7 | Seg_e := {y ∈ D : ⟨y, u_e⟩ < −a_e} | the circular segment that e cuts off D, on the side opposite u_e | **ADDED name** |
| N8 | ρ_e := departure_e/(1 − h_e) = 1/a_e − 1 | departure relative to the cone radius at e's height | derived |

---

## P03-poles-a: the opposition chart. The interior is a flat picture, and each expression carves the side opposite its direction

**Kind:** theorem + object.

### Plain statement
Every accounted interior I(σ) is the cone from A over one flat convex figure P(σ) in the unit disk. That figure is the disk minus one circular segment per expression, and each segment lies opposite its expression's direction. The interior residual share is the fraction of the disk the segments cover. Consequences:
- an expression carves only on the side opposite its direction, within ψ of the exact opposite;
- expressions a quarter-turn apart never oppose each other at any height;
- expressions at opposite directions oppose each other exactly when at least one of them is off the surface;
- the interior is fully carved (ι = 1) **exactly when** the expressions at A's own level have directions that do not all fit inside one open half-plane. The simplest case is an input–output or local–global pair at A's level;
- with no expression at A's level, ι ≤ 1 − a_min² < 1, and an inner core of the cone is never carved.

### Formal statement (gloss on every line)

| # | Line | Plain gloss |
|---|---|---|
| a1 | For q ∈ cone with h_q < 1, write y_q := x_q/(1 − h_q) ∈ D | read an interior point by its horizontal position per unit depth below A |
| a2 | q ∈ I(σ) ⟺ y_q ∈ P(σ) := D \ ⋃_{e ∈ σ} Seg_e | a point of the cone is in the accounted interior exactly when its flat reading lies in no expression's segment |
| a3 | I(σ) = {A} ∪ {q ∈ cone : y_q ∈ P(σ)} (a cone from A over P(σ)) | the accounted interior is a cone with apex A; its height profile is fixed and only its flat cross-section varies |
| a4 | IRV(σ) = area(⋃_e Seg_e)/3, so ι(σ) = area(⋃_e Seg_e)/π | the interior residual is a third of the covered area; its share is the covered fraction of the disk |
| a5 | area(Seg_e) = ψ_e − sin ψ_e cos ψ_e; so for one expression ι = f(ψ) := (2ψ − sin 2ψ)/(2π) | the single-expression law (pass-1 W7) as a function of the one angle ψ |
| a6 | Seg_e ⊆ {y : ⟨y, u_e⟩ < 0}, and the azimuths Seg_e reaches are exactly those within ψ_e of θ_e + 180° | **antipodal wedge law**: an expression carves only within ψ of its exact opposite direction |
| a7 | θ_q − θ_p = ±90° ⇒ ⟨⟨q,p⟩⟩ = (1 − h_q)(1 − h_p) ≥ 0, so ¬Opp(p,q) | expressions a quarter-turn apart never oppose, at any heights and departures |
| a8 | θ_q − θ_p = 180° ⇒ (Opp(p,q) ⟺ departure_p > 0 ∨ departure_q > 0) | opposite-direction expressions oppose exactly when at least one is off the surface |
| a9 | ι(σ) = 1 ⟺ the arrows {u_e : h_e = 1} lie in no open half-plane | the interior is fully carved exactly when the expressions at A's own level surround the axis. The minimal case is two at opposite poles |
| a10 | if every e has h_e < 1, then the disk of radius a_min := min_e a_e lies in P(σ), and ι(σ) ≤ 1 − a_min² | with nothing at A's level, an inner cone of slope a_min is never carved |

Checked numerically: single-expression ι against f(ψ) at four places (0.0606 vs 0.0607; 0.1103 vs 0.1096; 0.2538 vs 0.2523; 0.5029 vs 0.5). An input/output pair at A's level gives ι = 1.000.

### What it adds
- **A dimension reduction.** The accounted interior is fixed by a flat figure. Each content contributes one direction and one angle ψ (under A10, its outermost expression's ψ; pass-1 W9). Height, departure and the three-dimensional geometry collapse into (θ, ψ).
- **Direction enters the interior account for the first time.** The deficit pattern of the interior is the antipodal image of the expressions' directions.
- **A characterization of full exhaustion** that singles out the pole pairs: only expressions at A's own level can carve a half-disk, so only an opposing set at A's level can exhaust the interior. This also explains the attack's continuity caveat (pass-1 H4): ι jumps where ψ reaches 90°.

### Requires
The RULED pairing, opposition and I(σ) (3b); A13 (expressions on or beyond the surface, not the apex); A10 (for the per-content reading); G10/S49 (cone).

### ADDED assumptions
1. The names "opposition half-angle", "surface ratio", "segment", "opposition chart". No new primitive is added.
2. An expression at A's own level (h = 1) is admitted with ψ = 90°. A7 and A13 allow it; it is flagged here because a9 depends on it.

### Rulings touched
3b (builds on the ruled interior and does not alter it); G29/S49 (gives "a placement, not a claim of independence" a computable content: a quarter-turn apart never opposes, half a turn apart opposes off the surface). §2's "no additional modeled interior" is respected: nothing new is placed inside the cone. ι stays out of L3, V and the State Law.

### Open items served
The interior and its residual (an exact computation rule, plus a characterization of ι = 1); the meaning of the poles' quarter-turn spacing under the pairing (a7, a8); measurement (ι from two numbers per content, no cutoff).

### Enabled theorem (Lean-precise)
```
theorem exprInterior_chart (X : Set Point)
    (hX : ∀ p ∈ X, p.2 ≤ 1 ∧ 1 - p.2 ≤ ‖p.1‖ ∧ p.1 ≠ 0)
    {q : Point} (hq : q ∈ cone) (hq1 : q.2 < 1) :
    q ∈ exprInterior X ↔
      ∀ p ∈ X, -((1 - p.2) / ‖p.1‖) ≤ inner ℝ ((1 - q.2)⁻¹ • q.1) (‖p.1‖⁻¹ • p.1)
-- and the volume form, with chips X := {y : Plane | ‖y‖ ≤ 1 ∧ ∃ p ∈ X, inner ℝ y (‖p.1‖⁻¹ • p.1) < -((1 - p.2)/‖p.1‖)}:
theorem irv_eq_chart (X : Set Point) (hX : …) : irv X = (volume (chips X)).toReal / 3
theorem iotaE_eq_one_iff (X : Finset Point) (hX : …) :
    iotaE X = 1 ↔ ¬ ∃ v : Plane, ∀ p ∈ X, p.2 = 1 → 0 < inner ℝ v p.1
```
The first is pure algebra: divide the pairing by (1 − h_q)·‖x_p‖ > 0. The second needs a cone-over-a-planar-set volume lemma, which generalizes `volume_slices`. This also closes pass-1's "not attempted" W7 formula.

### Falsifier
- *Model-level:* a configuration where the brute-force carved volume differs from area(⋃ Seg_e)/3. The Monte Carlo above found none.
- *Empirical hypothesis HY-P03a (antipodal transfer):* under a declared application mapping, moving content outward at one pole degrades the parts of the interior read on the **opposite** side and leaves the same-side quadrant untouched. Falsifier: in a mapped system (for example, a mapped feed-forward learning machine with declared input and output poles, or a mapped cell with declared uptake and secretion poles), an outward shift of output-pole content is followed by interior degradation concentrated on the output side.

### Nearest prior work
- Polar (dual) of a finitely generated cone as an intersection of half-spaces.
- Central (gnomonic) projection of a cone to its cross-section, and the fact that a cone's volume is ⅓ × base area × height.
- Archimedes' circular-segment area.
- Gordan-type alternatives for a9.

### Why it could be a breakthrough
It turns ι from a three-dimensional volume of a dual into a flat covering problem on one disk. Every interior question about direction becomes a question about arcs on a circle, which can be computed and drawn. It answers the lens directly: direction enters the interior, antipodally.

### Why it is not known mathematics relabelled
The tools are textbook (projection, polar, segment area). The theorem is about the theory's own objects: the ruled interior has exactly two effective dimensions, its deficit is the antipodal image of the expression directions, and its exhaustion happens only at A's level. No prior source has this cone, this pairing or these poles, so none of these statements exists before the 3b ruling. The honest risk: an attacker will call a2–a4 "slicing a cone", and they are right about the method.

**Self-score: 6/10.**

---

## P03-poles-b: the coupling angle and the √2 threshold. Opposite poles never interact; adjacent poles interact only beyond √2

**Kind:** theorem (with a derived measure).

### Plain statement
- Two expressions carve overlapping parts of the interior **exactly when their directions are less than ψ₁ + ψ₂ apart**. Equivalently, this happens when the straight segment joining them misses the cone.
- Opposite poles are 180° apart and ψ never exceeds 90°, so input and output never interact, and local and global never interact. Their carvings add exactly.
- Adjacent poles (a quarter-turn apart) interact exactly when ψ₁ + ψ₂ > 90°. At equal heights and departures this means departure > (√2 − 1) × cone radius, i.e. axis distance > √2 × the cone's radius at that height.
- Below that threshold, the interior residual of any state whose content sits on the four poles splits exactly into four independent pole terms, one per pole:
  - each pole term is f(ψ) of that pole's outermost expression;
  - the total is at most 4 f(45°) = **1 − 2/π**;
  - past the threshold, the axes couple and the sum overcounts.

### Formal statement (gloss on every line)

| # | Line | Plain gloss |
|---|---|---|
| b1 | Couple(p,q) :⟺ ∃ r ∈ cone, Opp(r,p) ∧ Opp(r,q) | p and q **couple**: some interior point opposes both (their carvings overlap) | 
| b2 | ¬Couple(p,q) ⟺ [p̂, q̂] ∩ cone̅ ≠ ∅ (cone read from A) | they do not couple exactly when the segment joining them, read from A, meets the cone |
| b3 | for r_p, r_q > 0: Couple(p,q) ⟺ |θ_p − θ_q|_circ < ψ_p + ψ_q | they couple exactly when their directions are closer than the sum of their half-angles |
| b4 | |θ_p − θ_q|_circ = 180° ⇒ ¬Couple(p,q); hence IRV({p,q}) = irv(p) + irv(q) | opposite poles never couple; their carved volumes add exactly |
| b5 | |θ_p − θ_q|_circ = 90° ⇒ (Couple(p,q) ⟺ ψ_p + ψ_q > 90° ⟺ ρ_p(2+ρ_p)·ρ_q(2+ρ_q) > 1) | adjacent poles couple exactly past one joint threshold on their relative departures |
| b6 | equal ρ: adjacent couple ⟺ ρ > √2 − 1 ⟺ axisDist > √2·(1 − h) | the symmetric threshold is the slant ratio √2 (T15) |
| b7 | σ on the four poles, every ψ ≤ 45°: ι(σ) = Σ_{π ∈ poles} f(ψ̄_π), ψ̄_π := max ψ at pole π | the **four-pole decomposition**: the interior share is a sum of four independent terms |
| b8 | under b7: ι(σ) ≤ 4 f(π/4) = 1 − 2/π | four decoupled poles can carve at most 1 − 2/π of the interior |
| b9 | generally ι(σ) ≤ Σ_e f(ψ_e), with equality ⟺ no two expressions of σ couple | coupling is exactly what makes the interior residual sub-additive |

Checked numerically. Four poles at h = 0.4:

| ρ | ψ | Monte Carlo ι | 4 f(ψ) |
|---|---|---|---|
| 0.3 | 39.7° | 0.256 | 0.257 |
| √2 − 1 | 45° | 0.365 | 0.363 |
| 0.6 | 51.3° | 0.504 | 0.519 (coupled, so it overcounts) |

Adjacent pairs at mixed heights with ψ₁ + ψ₂ = 90.0° and 89.3° gave overlap exactly 0.

### What it adds
- **The first law of interaction between the axes.** Within an axis (input/output, local/global) the two poles are always independent. Across axes, coupling switches on at one sharp threshold.
- **An exact four-term decomposition** of the interior residual by pole.
- **A new appearance of √2** (the slant, T15) as the cross-axis coupling threshold. This is a fourth role of the 45° geometry that pass 1's three characterizations (C04) do not contain: it combines the ruled quarter-turn pole spacing (S49) with the ruled pairing. It does **not** close the meaning of 45°. It shows that the 90° pole spacing, the 90° apex angle and the right-angle opposition threshold all coincide under the pairing.

### Requires
P03-poles-a (the chart); the RULED pairing and I(σ); S49's pole placement; A10 for b7's per-pole maximum.

### ADDED assumptions
1. The word "couple" for overlapping carvings (b1).
2. b7 restricts to states whose contents sit exactly on the four pole directions. This is a scenario, not a claim that content concentrates at poles.

### Rulings touched
- G29/S49 ("a placement, not a claim of independence"). b4–b6 state exactly how the axes depend on each other under the pairing: within an axis never, across axes beyond √2.
- 3b's limit that the meaning of 45° stays OPEN is respected.
- No conflict with S40: nothing here makes input lean.

### Open items served
The interior and its residual (exact additivity rules); meaning of the 45° angles (a new characterization, flagged as dependent on the pairing); measurement (ι from per-pole data when decoupled).

### Enabled theorem (Lean-precise)
```
theorem carve_disjoint_iff (p q : Point) (hp : p.2 ≤ 1) (hq : q.2 ≤ 1) :
    Disjoint (cone \ exprInterior {p}) (cone \ exprInterior {q}) ↔
      ∃ t ∈ Set.Icc (0:ℝ) 1, (1 - t) • fromA p + t • fromA q ∈ trunc 1
theorem irv_antipodal (p q : Point) (v : Plane) (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hp : p.1 = a • v) (hq : q.1 = (-b) • v) (h1 : p.2 ≤ 1) (h2 : q.2 ≤ 1) :
    irv {p, q} = irv {p} + irv {q}
theorem irv_four_poles (pG pO pL pI : Point) (hpoles : …directions 0°, 90°, 180°, 270°…)
    (h45 : ∀ p ∈ ({pG, pO, pL, pI} : Set Point), ‖p.1‖ ≤ Real.sqrt 2 * (1 - p.2)) :
    irv {pG, pO, pL, pI} = irv {pG} + irv {pO} + irv {pL} + irv {pI}
```
- `irv_antipodal` reuses the mirror-disjointness argument already in `carved_single_le_half`.
- `carve_disjoint_iff` (⇒) uses `cone_accepts` (self-duality). (⇐) uses separation of the truncated cone from a compact segment.

### Falsifier
- *Model-level:* any pair with |Δθ| ≥ ψ₁ + ψ₂ and a positive-volume overlap, or a pole state with all ψ ≤ 45° where ι ≠ Σ f. The checks above found none.
- *Empirical hypothesis HY-P03b (axis independence below √2):* under a declared mapping, perturbing content on one axis (say local/global) does not change the interior-side effects attributed to the other axis (input/output) while every expression's axis distance stays within √2 × cone radius, and cross-axis interference appears once it is exceeded. Falsifier: in a mapped multi-module dynamical system (for example, a mapped modular network or a mapped ecosystem with declared poles), cross-axis interference measured with all expressions well inside the √2 band.

### Nearest prior work
- Gordan's and Farkas' alternatives and the self-duality of the Lorentz cone (b2).
- Overlap of circular arcs and segments (b3).
- Inclusion–exclusion for unions of segments (b9).

### Why it could be a breakthrough
It is the first result that distinguishes "same axis" from "different axis" using only the ruled pairing. It gives the quarter-turn pole spacing a quantitative consequence (a sharp coupling threshold) instead of a label. It makes ι exactly decomposable by pole, which a pole-resolved measurement could use.

### Why it is not known mathematics relabelled
The alternative theorem is known. Three things in it are not:
- that the ruled interior's carvings decouple exactly along the ruled axes;
- that the cross-axis threshold is the slant √2;
- that four decoupled poles carve at most 1 − 2/π.

Each depends jointly on S49's pole placement, G10's 45° cone and the 3b pairing, and none exists outside this theory. The constant 1 − 2/π is new to it. The risk is that a strict test 5 calls b2 "Gordan relabelled". The pole consequences b4–b8 are what carries the claim.

**Self-score: 6.5/10.**

---

## P03-poles-c: which pole never enters a reading, but relative direction does: drawing-rule agreement on decoupled states

**Kind:** theorem (one no-go + one positive law), conditional half labelled.

### Plain statement
- **No-go.** The ruled cone, pairing, interior, ι, and the gap under any drawing rule that turns with the state are all unchanged when the state is turned or mirrored about the axis. So no ruled quantity, and no L3 under such a rule, can tell input from output, or the input/output axis from the local/global axis. The pole names enter only through where contents' rays sit (the application's mapping, G18) and through the unselected dynamics (S27). This agrees with S40 ("does not necessarily lean").
- **Positive law.** Relative direction does enter L3. The two candidate drawing rules (hull and shadow) give the **same state space**, and so the same gap and the same L3, exactly on states where no two expressions couple. Coupling means directions less than ψ₁ + ψ₂ apart, so the drawing-rule choice can change a reading only through pairs of nearby directions. The same is true of every drawing rule between shadow and hull.

### Formal statement (gloss on every line)

| # | Line | Plain gloss |
|---|---|---|
| c1 | R ∈ O(2) acting on the horizontal plane: I(Rσ) = R·I(σ), ι(Rσ) = ι(σ) | turning or mirroring the state about the axis turns or mirrors the interior; its share is unchanged |
| c2 | Dr equivariant (Dr(RX) = R·Dr(X)) ⇒ gap_Dr(Rσ) = gap_Dr(σ) and L3 unchanged | for any drawing rule that turns with the state, the gap and L3 cannot see which pole is which |
| c3 | hence no function of (ι, gap_Dr, L3, V) separates input from output or the two axes | the pole labels never enter a reading under the ruled objects; any asymmetry is in content placement or dynamics |
| c4 | (conditional, ADDED drawing rule) for finite X: (∀ p,q ∈ X, ¬Couple(p,q)) ⇒ hull(cone ∪ X) = cone ∪ ⋃_{p∈X} hull(cone ∪ {p}) | when no pair couples, the hull drawing equals the shadow drawing |
| c5 | shadow(X) ⊆ Dr(X) ⊆ hull(X) and no coupling ⇒ gap_Dr(X) = gap_hull(X) = gap_shadow(X) | every drawing between the two candidates gives the same gap on decoupled states |
| c6 | a window whose two records are decoupled states has the same L3 under every such Dr | the drawing rule matters for a reading only through coupled pairs, i.e. through relative direction |
| c7 | for a coupled pair at equal heights, the hull's extra drawn volume beyond the shadows is positive | coupling is also where the hull's joint term appears (cross-check needed; see below) |

Proof of c4: hull(K ∪ {p,q}) = {(1−t)k + t s : s ∈ [p,q], k ∈ K}. If [p,q] meets K at k₀, every s lies in [p,k₀] ⊆ hull(K∪{p}) or in [k₀,q] ⊆ hull(K∪{q}). Induction over finite X adds one point at a time and uses the pair case. b2 identifies "segment meets cone" with "no coupling".

### What it adds
- **A precise answer to "does direction enter the readings?"** The pole identity never does. Relative direction enters only through coupling, and only through the drawing rule.
- **A reduction of the drawing-rule question** (§12): on decoupled states, the two candidates cannot be told apart by any reading, so a test that separates them must use coupled states.
- A clean statement of where an input/output asymmetry must come from, if one exists: placement or dynamics. The geometry has none.

### Requires
P03-poles-b (b2: no coupling ⟺ segment meets cone); the pass-1 drawing candidates (`convexHull`, `shadowCl`); equivariance of the drawing rule for c2.

### ADDED assumptions
1. c4–c6 assume a drawing rule. Hull and shadow stay **candidates** (3b). No rule is selected.
2. c2 assumes the drawing rule turns with the state. Both candidates do; a rule that singles out a direction would not.
3. c7 is a conjecture. For equal heights it is plausible from the hull's construction, but it is not proved, and dominated pairs (one place inside the other's shadow) are an exception that must be excluded.

### Rulings touched
- G29/S49 (labelling); S40 (consistent: no lean is forced); S27 (dynamics unselected; named as the only other source of asymmetry).
- §12 (drawing rule left open; the class of rules is narrowed only for decoupled states).
- 3b (ι stays out of L3; c6 concerns the gap only).

### Open items served
Drawing rule for the state space; measurement (which windows are drawing-insensitive); receptor scope is not touched. The "direction plays no role in L3" observation (CANON §4) is sharpened into what is now a theorem plus its exception.

### Enabled theorem (Lean-precise)
```
theorem hull_eq_shadow_of_decoupled (X : Finset Point)
    (h : ∀ p ∈ X, ∀ q ∈ X, (segment ℝ p q ∩ cone).Nonempty) :
    convexHull ℝ ((X : Set Point) ∪ cone) = shadowFun X
theorem gap_hull_eq_gap_shadow_of_decoupled (X : Finset Point) (h : …) :
    gapOf (convexHull ℝ) X = gapOf shadowCl X
theorem iotaE_isometry (R : Plane ≃ₗᵢ[ℝ] Plane) (X : Set Point) :
    iotaE ((fun p => (R p.1, p.2)) '' X) = iotaE X
```

### Falsifier
- *Model-level:* a decoupled finite state whose hull drawing has strictly more volume than its shadow drawing (refutes c4). No such case exists by the proof sketch; it should be checked in Lean.
- *Empirical hypothesis HY-P03c:* in an application that computes L3 under both candidate drawings, the windows where the two L3 values differ are exactly the windows whose records contain coupled pairs. Falsifier: a measured window with no coupled pair where the two values differ beyond numerical tolerance, which would indicate an encoding or mapping error. Kind of system: any mapped system with a computational pipeline, for example a mapped learning machine logged over training windows.
- *For c3:* any proposed derivation of an input/output asymmetry from the ruled objects alone is refuted by c1–c2. Exhibiting one would falsify the no-go.

### Nearest prior work
- Invariance of convex constructions under isometries (c1–c2: Curie-type symmetry arguments, the same family as the pass-1 attack on C13/C14).
- The hull of a convex set and a segment as a union of single-point hulls (c4; standard convexity).

### Why it could be a breakthrough
- It separates two senses of "direction" that the theory had merged:
  - the pole label (provably invisible to every ruled reading);
  - the relative direction (visible, through coupling).
- It also tells the drawing-rule decision where to look. That turns an open choice into a concrete test design.

### Why it is not known mathematics relabelled
The no-go is symmetry bookkeeping (known in kind). The positive law is new for the theory:
- its condition is the theory's own coupling angle ψ₁ + ψ₂ from b3;
- it links the interior's coupling to agreement between two exterior drawing candidates;
- it locates the only place relative direction can enter L3.

This is the weakest of the three on test 5.

**Self-score: 5/10.**

---

## Summary table

| id | Kind | Core result | Self-score |
|---|---|---|---|
| P03-poles-a | theorem + object | I(σ) is a cone from A over the disk minus one opposite segment per expression; ι = covered area/π; ι = 1 ⟺ an opposing set at A's level | 6 |
| P03-poles-b | theorem | coupling ⟺ Δθ < ψ₁ + ψ₂; opposite poles never couple; adjacent poles couple past √2; four-pole decomposition with ι ≤ 1 − 2/π | 6.5 |
| P03-poles-c | theorem (no-go + conditional law) | pole labels never enter a reading; hull and shadow agree exactly on decoupled states, so relative direction enters L3 only through coupling | 5 |

Scratch check script (not a deliverable): `/private/tmp/claude-502/-Users-founder-Developer-canonicle-oversight/0a7ed6aa-0643-4fcc-b4f4-937bbd926c3a/scratchpad/poles2.py`.
