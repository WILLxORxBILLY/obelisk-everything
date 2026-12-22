# W1 / L02: Measure and integral geometry

**Wave 1 (diverge), lens 2. Everything here is PROPOSED. None of it is Obelisk's theory.** Will's standing rule: "Do not present your added laws as my theory." Every assumption no ruling supplies is marked **ADDED**. No web search was used in this wave. Nearest prior work is named from memory.

**The lens question.** The gap is proved to be the symmetric-difference distance from the state space to the cone (`residualVolume_eq_symmDiff`). That distance is a single number: the total mass of the residual. It cannot say where the residual sits, what moved, or how the inside of the cone compares. Each candidate below keeps more of the residual's measure than the scalar does, and says something new about L3 or the State Law.

**Lean status.** All four candidates have at least one theorem checked in the research copy. Every file uses only `propext`, `Classical.choice` and `Quot.sound`, and none uses `sorry`:
- `lean-test/Obelisk/Deep/L02Measure.lean`: candidate a, all 6 theorems.
- `lean-test/Obelisk/Deep/L02Steiner.lean`: candidate c, the Steiner shell.
- `lean-test/Obelisk/Deep/L02Interior.lean`: candidate d, the "between" identity and the bounded interior change.

| ID | Candidate | Kind | Lean | Self-score |
|---|---|---|---|---|
| L02-measure-a | Retreat and advance: L3's raw change splits into two parts; **internal motion** is the motion the gap cannot see | measure + theorems | **6 theorems proved** | 7 |
| L02-measure-b | The residual's lean: the gap's balance point on the three primitive axes | object + theorems | target stated | 5.5 |
| L02-measure-c | The boundary-departure field: the gap as an exact integral of departures (Steiner-type) | theorem | uniform case **proved** | 6 |
| L02-measure-d | The two-sided residual: the cone lies metrically *between* an inner region and the state space, and the inside needs no chosen cutoff | object + theorems | **2 theorems proved** | 6.5 |

Notation used throughout:
- S′ is the state space drawn from the record at t′, and S the one drawn from the record at t.
- R = S \ cone is the residual space.
- vol is volume.
- A Δ B is the symmetric difference: the points in one set but not the other.

---

## L02-measure-a. Retreat and advance; internal motion

### Plain statement

Over a window, the residual can disappear in some places and appear in others at the same time.
- The **retreat** is the residual present at the start and gone by the end.
- The **advance** is the residual absent at the start and present at the end.

L3 reads only the difference, retreat minus advance. The total amount the state space moved is the sum, retreat plus advance. What separates the two numbers is twice the smaller of retreat and advance. That part of the motion changes nothing the gap can register. We call it **internal motion**.

Two consequences follow:
- Turning the state space about the axis, which is the theory's only symmetry, is entirely internal motion, so L3 = 0.
- Closing a gap takes at least as much motion as the gap removed. Every advance and every internal motion comes on top of that.

### Formal statement (each line glossed)

```
ret(W) := vol(S′ \ S)                 residual present at t′ and gone by t
adv(W) := vol(S \ S′)                 residual absent at t′ and present at t
mot(W) := vol(S′ Δ S)                 everything the state space moved over W
raw(W) := gap(t′) − gap(t)            the raw change L3 reads (S45)

T-a1  raw(W) = ret(W) − adv(W)        L3's raw change is retreat minus advance           [Lean]
T-a2  mot(W) = ret(W) + adv(W)        the total motion is retreat plus advance           [Lean]
int(W) := mot(W) − |raw(W)|           the motion the gap does not register
T-a3  int(W) = 2·min(ret, adv) ≥ 0    internal motion is twice the smaller part          [Lean]
dir(W) := raw(W) / mot(W) ∈ [−1,1]    directedness, defined when mot > 0
      sign dir(W) = sign L3(W)        directedness always has L3's sign (A11)
T-a4  S ⊆ S′ ⇒ adv = 0, raw = mot,    a pure shrink: all motion closes the gap, dir = 1   [Lean]
             int = 0
T-a5  S = T⁻¹(S′), T volume-preserving ⇒ raw = 0, int = mot
                                      any volume-preserving reshaping is invisible to L3   [Lean]
T-a6  T = rotation about the axis     the relabelling of 0° (G29) is volume-preserving,
      ⇒ L3 = 0 for every n, V = 0       so circulation alone always reads zero           [Lean]
T-a7  Σ_k mot(W_k) ≥ gap(t₀) − gap(tₙ)  no shortcut: closing a gap takes at least that      [Lean]
                                        much motion along any chain of windows
```

Because the cone lies inside every state space (A5), S′ Δ S = R′ Δ R. All the motion happens in the residual, and the cone never moves.

### What it adds

- **A measure for internal motion** (retained statement, S34), which the theory leaves unmapped: "Internal motion … appear[s] as [a] strong unproved implication". Internal motion becomes the part of the state space's motion that the gap cannot see. Directional circulation becomes the special case produced by rotation about the axis (T-a6).
- **A theorem behind §4's sentence.** §4 says: "Zero net change is a valid reading … It does not establish that no dynamics occurred." T-a5 and T-a6 prove this, and int(W) measures what such a reading misses.
- **A geometric reason for §5's ruled sentence** "The same change in residual volume can require different work." Two windows can have the same ret − adv but very different ret + adv. No work law is selected: this is a mechanism compatible with S30, not a law.
- **Chained windows.** Raw change adds up across chained windows, but motion does not: motion is a metric, so it only satisfies the triangle inequality. T-a7 is a lower bound on the motion of any path that closes a gap. It is the measure-theoretic form of "the gap is a distance" (E7a).
- **Two readings with the same L3 can now be told apart.** One is "still" (int = 0). The other is "turnover" (int large). The State Law is unchanged: dir and int are companion quantities, not part of the verdict.

### What it requires

- Records rich enough to draw the state space at both ends of the window, not only the gap number. This is still two records only (G16/S44): nothing between t′ and t is read.
- A drawing rule declared by the application (§12 open; E3 candidates qualify).

### ADDED

1. The records carry the state space, or the expressions plus a declared drawing rule. The theory's records need only show the gap.
2. The *identification* of int(W) with the retained phrase "internal motion" is an interpretation. The record leaves the mapping unresolved (S34).
3. dir and int are companion quantities alongside a reading. They are not added to the State Law's verdict or its number.

### Rulings touched or conflicted

- **No conflict.**
- A5 / G08 / S50: used.
- S42, S44 (G16): the State Law and its two records are unchanged.
- S45: L3 is unchanged; T-a6 holds for every admissible n.
- S27: no dynamics selected.
- S30 / §5: no work law selected.
- S46: only finite chains of moments are needed.
- S34: internal motion gets a candidate mapping.
- G29 / S49: rotation is exactly the labelling freedom.

### Open items served

Internal motion and directional circulation; governing dynamics (T-a7 constrains every dynamics); measurement; §5 work and residual; E6 (circulation).

### Theorem it enables (Lean, proved)

`Obelisk.Deep.L02.rotation_invisible`:

```
(S₀ S₁ : StateSpace) (R : Plane ≃ₗᵢ[ℝ] Plane) (h : S₁.carrier = rotate R ⁻¹' S₀.carrier)
  ⊢ raw S₀ S₁ = 0 ∧ internal S₀ S₁ = motion S₀ S₁
```

The other proved theorems are `raw_eq_retreat_sub_advance`, `motion_eq_retreat_add_advance`, `internal_eq_two_min`, `nested_pure` and `no_shortcut`.

### Falsifier

**Hypothesis HY-a: work tracks motion, not net change.** Where an application declares supplied work and drawable state spaces, windows with equal raw change need more supplied work the more internal motion they carry.

**Observation against it.** Pairs of windows with equal L3 and very different int(W), with no difference in recorded supplied work.

**Where to look.** Any system with a declared work measure whose state space can be drawn at two moments. Examples:
- a deformable body relaxing toward a reference form;
- a growing colony or crystal boundary, placed against the cone by a declared mapping.

**A second falsifier**, given E1. In systems with an independently established endogenous cycle, short windows should show |dir| ≪ 1, meaning motion is mostly internal. If |dir| stays near 1 there, the cycle is not internal motion in this sense.

### Nearest prior work

- The Jordan–Hahn decomposition of a signed measure.
- The Fréchet–Nikodym distance vol(A Δ B) (Halmos 1950, §40; PW11).
- In ecology, Baselga's (2010) split of beta diversity into a turnover part and a nestedness part.
- In image analysis, gain/loss change maps.
- In unbalanced optimal transport, the split between mass created or destroyed and mass moved.

**Where it differs.** Those split the difference between two arbitrary sets. Here one fixed set, the cone, lies inside every state space (A5). That has three consequences:
- The split decomposes the *signed number L3 reads*.
- The gap-blind part is identified with the theory's open "internal motion".
- The theory's one symmetry is *proved* invisible to every admissible L3.

### Why it could be a breakthrough

- It is the first quantity that sees what L3 cannot.
- It ties the theory's only symmetry to its open "internal motion and circulation" item.
- It turns ruled sentences of §4 and §5 into a theorem and a testable mechanism.
- All of it is proved in Lean from the approved rules, with no new primitive.

**Self-score: 7.**

---

## L02-measure-b. The residual's lean: where the gap sits on the three axes

### Plain statement

The gap says how much residual there is, but not where it is. The residual's **balance point** (its centroid) says where:
- how high it sits between the material end and A;
- how far it leans toward global or local;
- how far it leans toward output or input.

The cone is perfectly round, so its own horizontal balance point lies on the axis. The residual's horizontal lean is therefore exactly the whole state space's lean, and the cone drops out. When 0° is relabelled, the lean turns with the label, but its length stays the same. Direction, which plays no role in L3 or the gap's sign, enters at the next order: the first moment.

### Formal statement (each line glossed)

```
m₀(σ) := vol(R_σ) = gap(σ)                 the residual's mass is the gap (zeroth moment)
m_h(σ) := ∫_{R_σ} h dV                     how high the residual sits (first height moment)
ℓ(σ)  := ∫_{R_σ} x dV ∈ ℝ²                 the residual's horizontal lean (first horizontal moment)
ℓ₁ = ∫_{R_σ} ρ cos θ dV                    + leans global (0°), − leans local (180°)   (G29)
ℓ₂ = ∫_{R_σ} ρ sin θ dV                    + leans output (90°), − leans input (270°)  (G29)
T-b1  ∫_cone x dV = 0,  so  ℓ(σ) = ∫_{S_σ} x dV      the cone drops out of the lean
      ∫_cone h dV = π/12, so m_h(σ) = ∫_{S_σ} h dV − π/12
                                                     the cone's centroid is at h = 1/4
T-b2  ℓ(Rot_φ S) = Rot_φ ℓ(S); |ℓ|, m₀, m_h unchanged
                                                     relabelling 0° turns the lean, nothing else
T-b3  |ℓ(S₁) − ℓ(S₂)| ≤ ∫_{S₁ Δ S₂} ρ dV ≤ ρ_max · vol(S₁ Δ S₂)
                                                     the lean moves no faster than the state space
κ(σ) := |ℓ(σ)| / ∫_{R_σ} ρ dV ∈ [0, 1]               how one-sided the residual is
T-b4  S axially symmetric ⇒ ℓ = 0, κ = 0             a round state space has no lean
T-b5  S axially symmetric ⇒ gap = 2π · r̄_M · area(M)  Pappus: M = residual's half-section,
                                                     r̄_M = its centroid's distance from the axis
β(σ) := arg ℓ(σ), defined when ℓ ≠ 0                the residual's bearing on the direction circle
wind := (1/2π) Σ_cycle Δβ ∈ ℤ                       net turns of the bearing over a cycle (for E6)
Δℓ(W) := ℓ(S) − ℓ(S′)                               which way the residual moved over W
```

Checked facts:
- **The room** (cylinder minus cone):
  - its half-section is a triangle of area ½ whose centroid is at r̄ = 2/3, so Pappus gives 2π/3;
  - its centroid is at height 5/8;
  - its mean departure is 3/8 (numerical check).
- **The cone:**
  - its half-section is a triangle of area ½ whose centroid is at r̄ = 1/3, so Pappus gives π/3.
- **The two half-sections are mirror images** across the 45° line r + h = 1 (see d). The 1 : 2 volume ratio comes entirely from the centroid's distance from the axis.

### What it adds

- **It fills the structural hole noted in CANON §4:** direction plays no role in L3 or the gap's sign. It now plays a role one order up, in the residual's first moment.
- **The aggregate position of the gap on all three primitive axes.** ℓ₁ and ℓ₂ are the global/local and output/input imbalances. They are coordinates, not independence claims (G29: "a placement, not a claim of independence").
- **E6's ADDED aggregate direction can be replaced.** E6 needed "a circular mean of the expressions' directions". The bearing β is defined from the residual measure itself, so no new averaging rule is needed. Circulation becomes a non-zero winding of β.
- **A first-order companion to L3.** The triple (raw, Δm_h, Δℓ) is the change in the residual's zeroth and first moments over the window.

### What it requires

- A declared drawing rule.
- A finite first moment of the state space.

### ADDED

1. Finite first moment. A8 gives finite volume only; a set of finite volume can still have an infinite first moment. Bounded axis distance is enough.
2. ℓ, m_h, κ and β are companion quantities. L2 stays the only system-level scalar (S19), and none of these is L2.
3. Reading ℓ₁ and ℓ₂ as axis imbalances uses G29's placement of the poles.

### Rulings touched or conflicted

- **No conflict.**
- G29 / S49: used as placement only.
- S19: L2 is untouched.
- S45: L3 is untouched.
- S50: the gap is m₀.
- S34: circulation gets a candidate mapping.

### Open items served

Internal motion and directional circulation (with E6); the noted asymmetry that direction has no role; measurement; the meaning of the 45° angles (the mirror half-sections in T-b5).

### Theorem it enables (Lean target)

`∫ p in cone, p.1 = 0` (in `EuclideanSpace ℝ (Fin 2)`).

**Proof route:** the map (x, h) ↦ (−x, h) preserves volume and maps the cone onto itself, so the integral equals its own negative.

**Corollary:** for every `S : StateSpace` with a finite first moment, `∫ p in S.residual, p.1 = ∫ p in S.carrier, p.1`.

### Falsifier

**Hypothesis HY-b: circulation exists.** Some systems with an established endogenous cycle have a residual bearing that winds a non-zero number of times per cycle, while L3 over whole periods stays near 0.

**Observation against it.** In every examined system with an independently established cycle, the bearing has winding 0. That would mean the cycles only swing back and forth and never go round, so "directional circulation" (S34) gets no support from the residual. Examples to examine: periodic physical or chemical oscillators placed on the cone by a declared mapping.

### Nearest prior work

- Centroids and first moments in mechanics.
- The Pappus–Guldinus theorems.
- Circular statistics: the mean resultant length (Mardia and Jupp).
- Moment invariants in shape analysis (Hu 1962).
- The mode-1 Fourier coefficient on the circle.

**Where it differs.** A fixed round reference is subtracted, and its horizontal moment is zero, so the lean is free of the cone. The components are the theory's primitive axes. The lean is aimed at L3's blind spot, not at shape recognition.

### Why it could be a breakthrough

- It gives direction a role in aggregate readings with no new primitive.
- It gives circulation a derived bearing.
- Its weakness: it is mostly standard moment calculus.

**Self-score: 5.5.**

---

## L02-measure-c. The boundary-departure field: the gap as an integral of departures

### Plain statement

Under most sensible drawing rules, the state space at each height and direction runs from the axis out to one boundary point. This holds for both the hull rule and the shadow rule of E3. Such a state space is described completely by one number per ray of the reference surface: how far its boundary sits beyond the surface along that ray. That number is its **boundary departure**, the same quantity as an expression's departure (S49).

The gap is then an exact integral over the surface. On each ray, add the cone's radius times the departure plus half the departure squared. If every ray has the same departure δ, the gap is πδ(1 + δ). This is proved in Lean.

So the gap (S50) and departure (S49/S51), which are ruled separately, are joined by one formula. Through compatibility, which falls with departure, it also links compatibility to the sign of L3.

### Formal statement (each line glossed)

```
RadialStar(S) :⟺ for every height h and direction θ, S meets the horizontal ray (h, θ) in a
                 segment starting at the axis                     the class of drawing rules used
D_S(h,θ) := sup { axisDist p − (1 − h) : p ∈ S on ray (h,θ) } ≥ 0
                                                  the boundary departure on each ray (S49's departure)
T-c1  RadialStar(S) ⇒ gap(S) = ∫₀¹ ∫₀^{2π} [ (1 − h)·D_S + ½·D_S² ] dθ dh
                                                  the gap is an exact integral of boundary departures
T-c2  D ≡ δ ⇒ vol(S) = π/3 + π δ + π δ²,  gap = π δ (1 + δ)
                                                  Steiner polynomial under departure        [Lean]
T-c3  e on ray (h,θ) ⇒ departure(e) ≤ D_S(h,θ)    every expression lies within the boundary (A6)
T-c4  D_{S(t)} ≤ D_{S(t′)} on every ray, strictly on a set of positive measure ⇒ raw > 0, L3 > 0
                                                  if departure falls everywhere, L3 is positive
      equivalently, by A12: boundary compatibility rises on every ray ⇒ L3 > 0   (the converse fails)
T-c5  gap = 0 ⇔ D = 0 almost everywhere          the gap closes exactly when the boundary sits on the surface
      H1 ⇔ at every moment D > 0 on a set of rays of positive measure
T-c6  with Λ := ∫∫ (1 − h) D dθ dh:  gap ≥ Λ + (3/(4π))·Λ²,
      with equality iff D = c·(1 − h)            for a fixed linear load, the least gap is a wider
                                                  cone through A (Cauchy–Schwarz; ∫∫(1−h)² = 2π/3)
δ*(σ) := (√(1 + 4·gap/π) − 1) / 2                the uniform departure with the same gap
                                                  (puts the gap on the departure scale; NOT an n)
```

Checks:
- **The cylinder candidate** has D(h, θ) = h, and T-c1 gives 2π ∫₀¹ (h − h²/2) dh = 2π/3. That is the room, as it should be (numerical check).
- **The slab ceiling** (A7) removes exactly the apex cap πδ³/3 from the offset cone, π[(1+δ)³ − δ³]/3. That is why the Steiner polynomial is quadratic, not cubic.

### What it adds

- **The first exact link between the aggregate and single departures.** S26 keeps the aggregate (gap) distinct from single departures, and no formula joins them. T-c1 is that formula, for a whole class of drawing rules.
- **A sufficient geometric condition for a positive L3** (T-c4), stated in compatibility terms.
- **A sharp reading of H1 per ray** (T-c5).
- **T-c6:** among all boundaries carrying the same linear load, the gap is smallest for a wider cone whose apex is A. A residual that pinches toward A is the most economical.
- **δ\* maps the gap onto the departure scale**, which is a true scale (G29), without selecting a normalization.

### What it requires

- RadialStar drawing rules.
- A measurable boundary departure D.

### ADDED

1. The RadialStar class. It is a restriction on drawing rules; §12 leaves the rule open. Both E3 candidates meet it: each shadow is convex and contains the axis segment, so every union of shadows is radially star-shaped.
2. δ\* as a companion quantity.
3. **The variational reading of T-c6 is ADDED** if it is used as a claim about dynamics. It is not a law (S27).

### Rulings touched or conflicted

- **No conflict.**
- S49 / G09: departure, used on the boundary.
- S50: the gap.
- S51 / A12: compatibility; no formula selected.
- S50 / G25: H1 stays a hypothesis.
- §12: the drawing rule stays open; only a class is assumed.

### Open items served

The drawing rule for the state space; measurement (the gap from boundary departures); H1; the link from compatibility to L3; the meaning of 45° (the slab's apex cap).

### Theorem it enables (Lean)

**Proved:** `Obelisk.Deep.L02.volume_shell`:

```
(δ : ℝ) (hδ : 0 ≤ δ) ⊢ volume (shell δ) = ENNReal.ofReal (π/3 + π*δ + π*δ^2)
```

and `shell_gap`: the gap equals π δ (1 + δ).

**Target:** T-c1 for RadialStar state spaces, via Mathlib's polar-coordinate integral (`integral_comp_polarCoord_symm`) on each slice.

### Falsifier

**Hypothesis HY-c: residuals pinch toward A.** This rests on the ADDED variational reading of T-c6. In systems that settle at a steady gap, the steady boundary departure is closer to proportional to (1 − h) than to any profile that grows with height.

**Observation against it.** Steady state spaces whose boundary departure grows with height, cylinder-like (D ∝ h). Any system with drawable state spaces at a steady gap can be checked.

**A separate consistency check, from T-c4.** Suppose, under a declared RadialStar rule, a window shows the boundary departure falling on every ray while the recorded L3 ≤ 0. Then the records and the drawing rule are inconsistent.

### Nearest prior work

- Steiner's formula and the quermassintegrals or mixed volumes of convex geometry (Steiner, Minkowski).
- The radial function of star bodies (the dual Brunn–Minkowski theory of Lutwak).
- The polar-coordinate volume formula.

**Where it differs:**
- The offset is *horizontal departure* (S49), not distance along the normal.
- It is cut off by the ruled slab (A7), which makes the polynomial quadratic.
- The field D is the theory's own ruled departure, so the formula joins two separately ruled quantities.

### Why it could be a breakthrough

- It is the missing bridge between single expressions and the aggregate.
- It gives L3 a sufficient condition stated in compatibility terms.

**Self-score: 6.**

---

## L02-measure-d. The two-sided residual: the cone lies between the inside and the state space

Will's direction (CANON §3, not ruled in wording): "the interior with its residual vs the cone's total volume is itself something that needs to be accounted for in the theory. how do we add it?" His three-part picture names a region inside the cone, the cone itself, and expressions outside it. Here the inside region is called the **inner region**. That avoids "observation", which already names records (S25/S26), and keeps human words out of the theory.

### Plain statement

Let the inner region be any region inside the cone.
- Its **interior residual** is the part of the cone it does not fill.
- The **exterior residual** is the gap.

Two facts then hold:
1. **The cone lies exactly between.** In the same volume distance that makes the gap a distance, the distance from the inner region to the state space is *exactly* the interior residual plus the exterior residual. The cone sits on a straight line between them.
2. **The inside needs no chosen cutoff.** The interior residual can never exceed the cone's total volume, π/3. So any change in it, divided by π/3, already lies in [−1, 1]. Outside, by contrast, Will had to choose a cylinder as a cutoff. On the inside, the cone itself is the cutoff.

Will asked for the interior's residual to be measured against the cone's total volume. That is exactly the measurement that is bounded with no chosen cutoff.

**One scale for both sides.** Departure, (axis distance + height) − 1, also makes sense inside the cone, where it is negative.
- Inside, its level sets are smaller cones that descend the axis.
- On the axis it reads as depth below A.
- It is deepest, at −1, at the base center: the material end of the axis.

One function gives the volume within any signed departure s, on both sides: V(s) = (π/3)·[(1+s)³ − max(s,0)³], and V(0) = π/3 is the cone's total volume.

### Formal statement (each line glossed)

```
I ⊆ cone, measurable                          ADDED: an inner region (one new primitive, geometric)
int(I) := vol(cone \ I) ∈ [0, π/3]            the interior residual
ext(S) := vol(S \ cone) = gap                 the exterior residual (D3, A5)
T-d1  I ⊆ cone ⊆ S ⇒ vol(I Δ S) = vol(S Δ cone) + vol(cone Δ I)
                                              the cone lies metrically between: distances add   [Lean]
T-d2  int(I) ≤ π/3                            the interior residual never exceeds the cone's volume [Lean]
T-d3  −1 ≤ (int(I′) − int(I)) / (π/3) ≤ 1     an interior change over the cone's volume is
                                              always in [−1, 1]: a candidate n with no cutoff    [Lean]
L3_int(W) := (int(I_{t′}) − int(I_t)) / (π/3)  CANDIDATE interior reading: positive when the
                                              interior residual shrinks (G12's sign convention)
s(p) := axisDist p + height p − 1             signed departure; equals departure outside (CANON §4)
V(s) := vol{p in slab : s(p) ≤ s} = (π/3)·[(1+s)³ − max(s,0)³],  s ≥ −1
                                              one volume function for both sides; V(0) = vol(cone)
      V′, V″ are continuous at s = 0; V‴ jumps from 2π (inside) to 0 (outside)
                                              in volume, the surface first shows at third order
s = 0 at A; s = −1 at the base center         inside, departure is depth below A along the axis
```

Two checks:
- For s ≥ 0, V(s) = vol(shell s) from candidate c (proved).
- For s < 0, V(s) = π(1+s)³/3, by the same slicing.

### What it adds

- **A measured answer to "how do we add it?"** It does not settle the ontology, which stays Will's. What it gives is how such an interior would be counted:
  - in the same unit as the gap;
  - against the cone's total volume;
  - with a theorem (T-d1) placing the reference cone exactly between the inside and the outside.
- **An asymmetry the theory did not know it had.** The exterior gap is unbounded, which is why the cylinder cutoff was needed. The interior residual is bounded by the cone itself, so an interior L3 needs no chosen cutoff (T-d3).
- **A choice the theory would then face.** D3's formula vol(S) − vol(cone) is a *net* quantity. The distance vol(S Δ cone) is a *total*. A5 is what makes the two agree. If a state space were ever allowed to dip inside the cone, the theory would have to choose between them. Keeping the interior as a separate inner region under T-d1 avoids that choice and keeps A5.
- **A single departure scale through the surface.** It is smooth to second order, so the surface is not a crease in measure. Its deepest interior point is the material end of the axis, not A.

### What it requires

- A declared inner region in each application.
- Will's ruling on what the inner region *is*. Interior residual as "resources", "non-natural" and similar readings are his open question.

### ADDED

1. The inner region I ⊆ cone. This is the new primitive.
2. L3_int as a candidate reading. It is not part of the State Law, and S45 still selects no n.
3. Signed departure inside the cone. S49 defines departure only on or beyond the surface.
4. The name "inner region".

### Rulings touched or conflicted

- **§2:** "No additional modeled interior is required merely because the reference cone has an interior." There is no conflict: the inner region is added because Will directs it (CANON §3), not merely because the cone has an interior. It still needs his yes.
- **M21** (history): "We have no need to model the interior of the cone". Superseded only if Will rules.
- **A5 / D3 / S50:** kept.
- **S45 / G11:** the interior candidate n is not theory.
- **A13 / S49:** expressions still sit on or beyond the surface; nothing here places an expression inside.
- **S41:** nothing computes A.

### Open items served

The interior and its residual (Will's newest item); normalization (a cutoff-free candidate on the inside); the meaning of 45° (the cone's and the room's half-sections are mirror images across the 45° line r + h = 1, which fixes the surface pointwise and negates signed departure); the cross-axiom frame (not served).

### Theorem it enables (Lean, proved)

`Obelisk.Deep.L02.between`:

```
(I : Set Point) (S : StateSpace) (hIc : I ⊆ cone)
  ⊢ volume (symmDiff I S.carrier) = volume (symmDiff S.carrier cone) + volume (symmDiff cone I)
```

and `interior_change_bounded`: a change in interior residual divided by π/3 lies in [−1, 1].

### Falsifier

**The ordering in Will's three-part picture is testable.** Suppose an application declares an inner region and a state space independently from records. Then the measured distances must satisfy the following equality, and the strict inequality would count against the picture:

```
vol(I Δ S) = vol(I Δ cone) + vol(cone Δ S)    equality is required
vol(I Δ S) < vol(I Δ cone) + vol(cone Δ S)    would count against the picture
```

A strict inequality means either the inner region reaches outside the cone or the state space fails to contain it. Either way, the cone is not "between".

**Where to look.** Any system in which both an internal structure and an outer envelope are mapped to one cone. Physical bodies with a measured core and envelope are the simplest case.

### Nearest prior work

- Metric betweenness: equality in the triangle inequality, as in Menger's metric geometry.
- The Fréchet–Nikodym metric (PW11).
- Inner parallel bodies of convex geometry.
- Archimedes' cone : hemisphere : cylinder = 1 : 2 : 3 (PW1).

**Where it differs.** In none of these does a fixed reference body sit *between* an inner and an outer region by construction, with its own volume as the natural normalization of the inner side.

### Why it could be a breakthrough

- It answers Will's newest direction with a proved structure, not a vocabulary.
- It shows the inside, unlike the outside, comes with its own cutoff.
- It puts the gap and the interior on one departure scale through the surface.

**Self-score: 6.5.**

---

## Composition note for wave 2

a and d share one structure: the Jordan-type split of a symmetric difference.
- In a, the split is across time: retreat and advance.
- In d, the split is across the surface: interior and exterior.

A combined object would be a signed residual measure on the slab, with:
- positive mass outside the cone;
- negative mass in the cone's unfilled interior;
- motion read as its total variation.

L3 would read the exterior mass. c and b are its first two "views":
- c: its density along departure, on each ray;
- b: its first moments.
