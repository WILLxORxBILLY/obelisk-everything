# W1 / P09: reality, representation, expression, record — the four layers made exact

**Status: PROPOSED research (wave 1, diverge). Nothing here is Obelisk theory** (CANON §0 rule 1). Every assumption that no ruling supplies is marked **ADDED**. The pairing, "oppose", the dual interior I(σ), IRV and ι are RULED, not ratified (CANON §3b). No Lean file was written in this wave. The inequalities below have short paper proofs (given), and were checked numerically in pure Python (no failures in about 1,900 random states; the closest cases are listed).

Lens: Will's ontology (CANON §3b, explanation, wording open): **reality** = the interior; **representation** = the cone surface; **expression** = the outside; **record** = a point-in-time observation of state (S25/S26). A stays at the apex, given, never computed (S41).

---

## 0. In plain words

- **The layers pair up.** Pass 1 fixed the inside from the outside: the accounted reality is the part of the cone that no expression opposes. Run the same rule in reverse and the outside gets fixed from the inside: the **polar state space** is every place (between the base and A's level) that no accounted part of reality opposes. The two regions determine each other. The surface is the one place where they meet: if every expression is on the surface, both regions equal the cone.
- **The new result (a): the inside can never be more than twice the outside.** If the state space is drawn this way, the unaccounted part of reality is at most **twice** the gap. The factor 2 is exact and cannot be lowered. It is approached by a single expression very close to the surface, and reached only when both are zero. Under the two drawing rules proposed in pass 1 (hull, shadow) there is no such bound: one expression near A's level can carve a large share of the inside while adding almost no gap.
- **What a record then tells you (b).** A record shows a gap and some of the expressions. Under this drawing, the record brackets the unseen layer: the inside residual computed from the sampled expressions ≤ the true inside residual ≤ twice the recorded gap. Between two records, if the gap more than doubles (or more than halves), the inside residual must move the same way. The two residuals can disagree only when the gap changes by less than about a factor of 2.
- **A new measure (c).** The ratio (inside residual)/(gap) lies between about 1 and 2 for small departures. It is 2 when the departing contents are isolated in direction, and 1 when departure is spread evenly around all directions. So the ratio measures how isolated or how collective a state's departure is. A precise two-sided formula pins it to one roughness number of the outer front.
- **What I need from you: nothing yet.** These are candidates. The polar state space would be a third drawing-rule candidate, not a selection.

---

## 1. Shared notation (used by all three candidates)

| # | Line | Plain gloss | Basis |
|---|---|---|---|
| N1 | q̂ := (x_q, 1 − h_q); ⟨⟨q,p⟩⟩ := ⟨x_q,x_p⟩ + (1−h_q)(1−h_p); Opp(p,q) :⟺ ⟨⟨q,p⟩⟩ < 0 | places read from A; the ruled pairing; "oppose" | RULED (3b); Lean `fromA`, `pair`, `Opp` |
| N2 | I(σ) := {q ∈ cone : ∀ e ∈ config σ, ⟨⟨q, place e⟩⟩ ≥ 0}; IRV(σ) := vol(cone \ I(σ)); ι := IRV/(π/3) | accounted reality, its residual, its share | RULED (3b); Lean `exprInterior`, `irv`, `iotaE` |
| N3 | for a place q with h_q < 1: y_q := x_q/(1 − h_q) ∈ ℝ² | where the line from A through q meets the base plane (central projection from A) | derived (pass-1 L01 a7; also P05's base-disk reduction) |
| N4 | D := unit disk; for a state σ with every expression below A's level, P(σ) := conv(D ∪ {y_e : e ∈ σ}) | the state's "picture from A" on the base: the disk plus the projected expressions, made convex | derived |
| N5 | for a convex body K ∋ 0 in ℝ², K° := {u : ∀ v ∈ K, ⟨u,v⟩ ≤ 1}; h_K(θ) := max_{v∈K} ⟨v, u_θ⟩ | the polar body and the support function (classical) | classical |
| N6 | f_σ(θ) := h_{P(σ)}(θ) − 1 ≥ 0; δ(σ) := max_θ f_σ(θ) = max_e d_e/(1 − h_e) | the outer front's excess over the disk in each direction; its maximum is the largest **relative departure** (departure over the cone radius at that height) | derived; d_e = departure (D2) |
| N7 | S♯(σ) := dualIn(I(σ)) = {q ∈ slab : ∀ r ∈ I(σ), ⟨⟨r, q⟩⟩ ≥ 0} | **the polar state space**: every place between base and A's level that no accounted part of reality opposes | **ADDED** (candidate drawing rule; Lean `dualIn ∘ exprInterior`) |
| N8 | gap♯(σ) := vol(S♯(σ)) − π/3 | the gap under the polar drawing | D3 applied to N7 |

Three identities used throughout (derived; the first is pass-1 L01 a7, the others are new here):
- **(I1)** I(σ) = {A} ∪ {q ∈ cone : h_q < 1, −y_q ∈ P(σ)°}, so IRV = (π − area(P°))/3. *Reason:* ⟨⟨q,e⟩⟩ = (1−h_q)(1−h_e)(⟨y_q,y_e⟩ + 1), and P(σ)° = D ∩ {u : ⟨u, y_e⟩ ≤ 1 ∀e} since D° = D.
- **(I2)** S♯(σ) = {A} ∪ {q ∈ slab : h_q < 1, y_q ∈ P(σ)} (the bipolar of the cone and the expressions, cut at the slab), so gap♯ = (area(P) − π)/3. *Reason:* the dual of I(σ) is the closed conic hull from A of cone ∪ σ (bipolar theorem); in the slab that is the cone from A over P(σ), whose volume is area × height/3 with height 1.
- **(I3)** (polarity of the layers) S♯ and I are a Galois-closed pair: I(σ) = cone ∩ dualIn(S♯(σ)) and S♯(σ) = dualIn(I(σ)). Under central projection from A: **expression side = P, reality side = −P°, representation = the unit circle, the only convex body equal to its own polar.**

So with E := area(P) − π and C := π − area(P°): **gap♯ = E/3, IRV = C/3.**

---

## P09-four-layers-a: the polar state space and the exchange law IRV ≤ 2·gap

**Kind:** object (one candidate drawing rule) + theorem.

### Plain statement
Draw the state space as everything that no accounted part of reality opposes. Then:
1. It is the **widest** admissible drawing that carves no more of reality than the expressions already do. Every drawing that keeps the ruled interior unchanged lies inside it, including the hull and shadow candidates.
2. **Exchange law.** The unaccounted part of reality is at most twice the gap: IRV ≤ 2·gap♯. Equality holds only when both are 0, which happens exactly when every expression sits on the surface.
3. The constant 2 is sharp. A single expression approaching the surface drives IRV/gap♯ → 2 from below.
4. A reverse bound holds when departures are small: IRV ≥ (1 − 4δ)·gap♯, with δ the largest relative departure.
5. So under this drawing the inside and outside residuals are comparable, within a factor of 2, whenever departures are small. Under the hull and shadow drawings the ratio is unbounded.

### Formal statement (theory terms; gloss on every line)

| # | Line | Plain gloss | Status |
|---|---|---|---|
| a1 | S♯(σ) := dualIn(I(σ)) | the polar state space (N7) | **ADDED** candidate drawing rule |
| a2 | every expression of σ has h_e < 1 ⇒ S♯(σ) is admissible: cone ⊆ S♯, places(σ) ⊆ S♯, S♯ ⊆ slab, vol(S♯) = area(P(σ))/3 < ∞ (A5–A8) | with nothing at A's level, the polar drawing obeys every ruled condition on a state space | derived (I2); finiteness needs the ADDED "below A's level" |
| a3 | some e has h_e = 1 and departure > 0 ⇒ vol(S♯(σ)) = ∞ | an expression at A's own level makes the polar drawing unbounded, so it is inadmissible for such states (A8) | derived |
| a4 | (maximality) S ⊆ slab, cone ∪ places(σ) ⊆ S, cone ∩ dualIn(S) = I(σ) ⇒ S ⊆ S♯(σ) | any drawing that leaves the accounted interior as the expressions fix it lies inside the polar drawing | derived (one line: S ⊆ dualIn(dualIn S)) |
| a5 | shadow(σ) ⊆ hull(σ) ⊆ S♯(σ), so gap_shadow ≤ gap_hull ≤ gap♯ | the three candidates are nested; the polar one is the widest | derived (S♯ is convex and contains cone ∪ σ) |
| a6 | **IRV(σ) ≤ 2·gap♯(σ)** | the unaccounted part of reality is at most twice the polar gap | **derived, proof below; not in Lean** |
| a7 | IRV(σ) = 2·gap♯(σ) ⟺ IRV(σ) = 0 ⟺ gap♯(σ) = 0 ⟺ ∀e, departure(e) = 0 | equality only at the reference | derived |
| a8 | sup over σ with gap♯ > 0 of IRV/gap♯ = 2, not attained | 2 is the best constant | derived: one expression, R := 1 + δ, t := √(R²−1): C/E = (arctan t − t/R²)/(t − arctan t) → 2 as t → 0 |
| a9 | IRV(σ) ≥ (1 − 4δ(σ))·gap♯(σ) | reverse bound for small relative departures | derived, proof below |
| a10 | for the hull and shadow drawings, sup IRV/gap = ∞ | no exchange law for the pass-1 candidates | derived: in pass-1's table, one expression at h = 0.8, d = 0.1 has interior share 0.110 against an outside-gap share near 0.0015 (Monte Carlo), a ratio of order 10². With the relative departure d/(1−h) held fixed, IRV does not change (W7) while the hull's added sliver shrinks to nothing as h → 1, so the ratio is unbounded. The shadow drawing is contained in the hull, so the same holds for it. |

**Proof of a6–a7** (h := h_P, f := h − 1 ≥ 0; all integrals over θ ∈ [0, 2π)):
1. The radial function of P° is 1/h, so area(P°) = ½∫h⁻². Since x ↦ (1+x)⁻² is convex with tangent 1 − 2x at 0, (1+f)⁻² ≥ 1 − 2f. Hence **C ≤ ∫f**, with equality only if f = 0 a.e.
2. Since D ⊆ P, every support value is ≥ 1, so area(P) = ½∮ h dS ≥ ½·perimeter(P) = ½∫h (Cauchy's formula). Hence **E ≥ ½∫f**.
3. So C ≤ ∫f ≤ 2E, i.e. IRV ≤ 2·gap♯. Equality forces f = 0, i.e. P = D, i.e. every relative departure is 0. ∎

**Proof of a9:** (1+f)⁻² ≤ 1 − 2f + 3f² for f ≥ 0 gives C ≥ ∫f − (3/2)∫f². The support-function area formula gives E = ∫f + ½∫f² − ½∫f'² ≤ ∫f + ½∫f². So C − E ≥ −2∫f² ≥ −2δ∫f ≥ −4δE. ∎ (Numerically the sharp form looks like IRV ≥ gap♯/(1+δ)², with equality for a uniformly dilated front; this is a conjecture: the minimum of (C/E)(1+δ)² over 400 random states was 1.20 > 1.)

### What it adds
- **A drawing-rule candidate derived from the ruled interior, not chosen for convenience.** It is the closure that makes the outside the exact polar partner of the inside, with the surface as the fixed point. That is Will's three layers as one structure.
- **The first quantitative link between the ruled interior and the gap.** Pass 1 had only sign and zero-set links, and only under the hull and shadow rules. This one bounds the size of what cannot be observed directly (reality's unaccounted part) by twice what the records show (the gap).
- **A discriminator among drawing candidates.** Polar: the residuals are comparable. Hull and shadow: they are not.

### What it requires
The ruled pairing and I(σ) (3b); A5–A8 for admissibility; G10/S49 (the 45° cone, so that the base disk is self-polar). For a9 and a10: departure (D2).

### ADDED assumptions
1. **ADDED:** S♯ as a candidate drawing rule. It stays a candidate (§12, S50). Nothing selects it.
2. **ADDED:** every expression lies below A's level (h_e < 1) wherever S♯ is used. Otherwise S♯ breaks A8 (a3).
3. **ADDED (a9, a10 only):** finitely many expressions per state, so that P is a polygon-with-arcs.
4. The common unit for height and horizontal distance is carried by the ruled pairing (3b). Nothing further is added.

### Rulings touched or conflicted
- §12, G08/S50 (drawing rule open): **served, not closed.** A third candidate is proposed, characterized as the widest drawing that adds no carving. Nothing is selected.
- A8: compatible only under ADDED 2.
- §2/C05 sentence (already reopened by 3b): unchanged by this candidate.
- 3b limits: ι never enters L3, V or the State Law. a6 relates levels, not readings. **No conflict.**
- S41: A is only the origin of the polarity. No A is computed.
- S45: no normalization is used. gap♯ is a gap, so L3 under this drawing is S45's L3.
- G25/S50, T17 (H1): under S♯, gap♯ = 0 ⟺ IRV = 0 (a7). So "the gap is never zero" ⟺ "IRV is never zero". And with δ bounded, gap♯ → 0 ⟺ IRV → 0 (a6 with a9). **The limit forms of H1 now also agree** across the two layers. Pass 1 had only the never-zero form. H1 stays a hypothesis.

### Open items served
Drawing rule (a principled third candidate with a characterization); the interior and its residual (a size law tying it to the gap); H1 (all three pending encodings transfer between layers under S♯); measurement (the record's gap bounds ι); meaning of 45° (the 45° is exactly what makes the base disk its own polar, so that representation = fixed point. This **relocates** the question and does not close it).

### Theorem it enables (Lean-precise)
```lean
-- in namespace Obelisk.Deep.Breakthrough
def polarDrawn (X : Set Point) : Set Point := dualIn (exprInterior X)
noncomputable def gapPolar (X : Set Point) : ℝ := (volume (polarDrawn X)).toReal - Real.pi / 3

theorem polarDrawn_maximal (X S : Set Point) (hS : S ⊆ slab) (hc : cone ∪ X ⊆ S)
    (hI : cone ∩ dualIn S = exprInterior X) : S ⊆ polarDrawn X

theorem irv_le_two_gapPolar (X : Set Point) (hX : X.Finite)
    (hpl : ∀ p ∈ X, 0 ≤ p.2 ∧ p.2 < 1 ∧ 1 - p.2 ≤ ‖p.1‖) :
    irv X ≤ 2 * gapPolar X

theorem irv_eq_two_gapPolar_iff (X : Set Point) (hX : X.Finite)
    (hpl : ∀ p ∈ X, 0 ≤ p.2 ∧ p.2 < 1 ∧ 1 - p.2 ≤ ‖p.1‖) :
    irv X = 2 * gapPolar X ↔ ∀ p ∈ X, ‖p.1‖ = 1 - p.2
```
`polarDrawn_maximal` is short (symmetry of `pair`). `irv_le_two_gapPolar` needs (I1) and (I2) as volume lemmas (`volume_slices`-style integration over the cone from A), then the two 1-D inequalities of the proof. A Lean route that avoids mixed areas is to prove step 2 per boundary piece: the polygon-with-arcs boundary of P is a finite union of segments and arcs, each with support value ≥ 1.

### Falsifier (observation, and kind of system)
**HY-P09a (HYPOTHESIS):** in a system whose outer envelope is measured directly, the measured gap is at least half the interior residual computed from the mapped expressions, *if* that system's state space is polar-drawn.
- *Observation that refutes the polar reading:* records in which a content near A's level departs (h ≥ 0.8, relative departure ≥ 0.5), and the independently measured gap is below IRV/2. Under the hull drawing this is expected, since the hull gap is tiny there. So the test **discriminates polar from hull/shadow**.
- *Kind of system:* multi-component systems with a declared mapping and an independently measurable occupied volume. Examples: tracked facets of a growing crystal against a reference form; a probe array in a stratified column with an independently imaged envelope.
- A refutation rules out the polar candidate for that application. It leaves the theorem a6 untouched, because a6 is a theorem.

### Nearest prior work (no search in this wave)
- Polar bodies; the bipolar theorem; support and radial functions (Minkowski; Rockafellar 1970 §14; Schneider, *Convex Bodies*).
- Blaschke–Santaló and Mahler **product** inequalities. Pass-1 L01-a used Mahler: vol(shadow)·vol(Ī) ≥ 3/4.
- Cauchy's perimeter formula; monotonicity of mixed areas.
- Stability forms of Santaló near the ball.
- Where it differs:
  - a6 is **additive**, not a product;
  - it is **sharp at the reference** with equality only there;
  - its constant is the dimension of the direction plane;
  - it holds for every convex body containing the disk, with no Santaló-point condition.

  Mahler's bound does not even force the two residuals to vanish together (at rest the product is π² ≫ 27/4).
- The inequality |B \ K°| ≤ n·|K \ B| for K ⊇ B (n = dimension) may exist as an exercise. I do not know a source for it.

### Why it could be a breakthrough
It turns Will's three layers into one structure: the expression side and the reality side are polar partners, and the representation is their common fixed point. From that structure comes the theory's first **size law** linking the unobservable layer to the recorded one: unaccounted reality ≤ 2 × gap. It also gives the drawing-rule question a principled third answer, the widest drawing that adds no carving, and a test that separates it from the other two.

### Why it is not known mathematics relabelled
- The polarity itself is classical, and I do not claim it.
- New for the theory:
  1. Using the bipolar of the ruled interior **as the state space**, a drawing rule characterized by maximality (a4) and shown inadmissible exactly when an expression reaches A's level (a3).
  2. The exchange inequality a6/a7, with its sharp constant, its equality case at the reference, and its failure for hull and shadow (a10).
  3. The reverse band a9, which makes H1's limit forms equivalent across layers.
- The proof uses two classical facts (polar radial function, Cauchy perimeter). The statement and its use as a bound between residuals were not found in pass-1 prior work, and pass-1 L01-a's Mahler product does not imply it.

### Self-score: 7 / 10
Risk: an attack may call a6 a two-line exercise in convex geometry. Defence: it is short, but it is sharp, specific to the self-polar 45° reference, and it creates a law the theory did not have.

---

## P09-four-layers-b: the record bracket — what two records certify about the unobservable layer

**Kind:** theorem (record layer), built on (a).

### Plain statement
A record carries a gap value and some of the state's expressions: all of them, or a sample of a part of the system (S35). Under the polar drawing, with an accurate gap:
1. **Bracket.** IRV(sampled expressions) ≤ IRV(state) ≤ 2 × recorded gap. One record bounds reality's unaccounted part from both sides without showing the whole state.
2. **Integrity check.** If the sampled expressions alone carve more than twice the recorded gap, the record contradicts itself. Either the gap or the sample is wrong, or the system is not polar-drawn.
3. **Direction transfer.** Between two records, suppose the gap rises by more than the factor κ_δ := 2/(1 − 4δ). Then the interior residual rose too, so some content appeared or moved out (two routes). The mirror statement holds for a fall.
4. **The two residuals can move in opposite directions only when the gaps at the two records are within a factor κ_δ of each other.** Pass 1 showed such windows must be mixed. This adds a size limit.

### Formal statement (gloss on every line)

| # | Line | Plain gloss | Status |
|---|---|---|---|
| b1 | a record at moment s carries g_s (gap shown) and Σ_s ⊆ config σ_s (expressions shown) | what a snapshot holds | D7 (gap in the record); S35 (sampling a part); **ADDED** formalization of "expressions shown" |
| b2 | accurate: g_s = gap♯(σ_s) | the recorded gap is the polar gap of the true state | **ADDED** (G13 leaves accuracy to the application) |
| b3 | IRV(Σ_s) ≤ IRV(σ_s) ≤ 2 g_s | the record brackets the unaccounted part of reality | derived: I is antitone (ruled), plus a6 |
| b4 | IRV(Σ_s) > 2 g_s ⇒ ¬(b2) ∨ the drawing is not S♯ | a self-contradicting record | derived |
| b5 | W = (t′, t]: g_t > κ_{δ_t} · g_{t′} ⇒ IRV(σ_t) > IRV(σ_{t′}) ⇒ ∃c, appeared ∨ moved out | a large enough gap rise forces an interior rise, and so a growth event | derived: (1−4δ_t)g_t ≤ IRV_t (a9) and IRV_{t′} ≤ 2g_{t′} (a6); then `interior_growth_routes` |
| b6 | g_{t′} > κ_{δ_{t′}} · g_t ⇒ IRV(σ_t) < IRV(σ_{t′}) ⇒ ∃c, ceased ∨ moved in | the mirror | as b5, with `interior_two_routes` |
| b7 | (Δgap > 0 ∧ ΔIRV < 0) ⇒ g_t/g_{t′} < κ_{δ_t}; (Δgap < 0 ∧ ΔIRV > 0) ⇒ g_{t′}/g_t < κ_{δ_{t′}} | opposite movement is confined to gap ratios near 1 | derived (contrapositive of b5/b6) |
| b8 | IRV(Σ_{t′}) > 2 g_t ⇒ ∃c, ceased ∨ moved in | a sample at the start and a gap at the end certify a shrink event, which may lie among unsampled contents | derived: IRV(σ_t) ≤ 2g_t < IRV(Σ_{t′}) ≤ IRV(σ_{t′}) |

### What it adds
The record layer gets a job beyond carrying gaps for L3. Two snapshots can certify things about a layer that is never observed directly: the direction of change of reality's unaccounted part, and the existence of a content event, possibly among contents no record showed. That is "approximated through an interface", made exact. Readings are untouched: ι still never enters L3 or V (3b).

### What it requires
(a) [a6, a9]; the ruled two-routes theorems; D7; S35; A10 across moments (ruled in 3b).

### ADDED assumptions
1. b1: a record may carry a sample of expressions as well as a gap.
2. b2: the recorded gap is accurate, and the application declares the polar drawing.
3. δ is known or bounded at the relevant record (the application declares a bound δ̄; then use κ_{δ̄}). It needs δ̄ < 1/4.
4. Content identity across records (as in pass 1).
5. The sharper constant 2(1+δ)² is available only if the conjecture in (a) is proved.

### Rulings touched or conflicted
- G13/S44 (record accuracy is the application's): kept. b2 is declared per application.
- G16 (L3 from two records only): untouched. b5–b8 also use two records only.
- 3b (ι never a reading): kept. b-results are certificates, not readings and not verdicts. The State Law and T1–T4 are unchanged.
- S28 item 2 (a record is a snapshot, not a reading): kept.
- S35: used as is.
- **No conflict.**

### Open items served
Measurement (a consistency check between two parts of one record; bounds on an unobserved quantity); the interior and its residual (its direction is certified from records); governing dynamics (any law S27 admits must respect b7: under S♯, the residuals cannot disagree across a window in which the gap more than doubles).

### Theorem it enables (Lean-precise)
```lean
theorem interior_rises_of_gap_ratio (X Y : Set Point) (hX : X.Finite) (hY : Y.Finite)
    (hplX : ∀ p ∈ X, 0 ≤ p.2 ∧ p.2 < 1 ∧ 1 - p.2 ≤ ‖p.1‖)
    (hplY : ∀ p ∈ Y, 0 ≤ p.2 ∧ p.2 < 1 ∧ 1 - p.2 ≤ ‖p.1‖)
    (δ : ℝ) (hδ : 0 ≤ δ) (hδ4 : δ < 1/4) (hδY : ∀ p ∈ Y, ‖p.1‖ ≤ (1 + δ) * (1 - p.2))
    (h : 2 * gapPolar X < (1 - 4 * δ) * gapPolar Y) :
    irv X < irv Y
-- and, composing with `interior_growth_routes` on a Placement, a window whose end gap exceeds
-- 2/(1-4δ) times its start gap contains a GrowthEvent.
```

### Falsifier (observation, and kind of system)
**HY-P09b (HYPOTHESIS, a test of the declared mapping plus the polar drawing):** an application that declares the polar drawing produces no self-contradicting records (b4), and no window with a gap ratio above κ_δ in which the computed interior residual moves the other way (b7).
- *Refuting observation:* such a record or window, on data whose records pass the application's own accuracy checks. It refutes the polar drawing for that system, or the declared mapping.
- *Kind of system:* tracked multi-component systems sampled in part, where the occupied volume is measured as a whole but only some components are tracked individually. Examples: a probe subset in an instrumented fluid column with an imaged envelope; a tracked subset of particles in a granular pile with a measured outer surface.

### Nearest prior work
- Interval (bracketing) estimation from partial observations; sandwich theorems in convex geometry; monotone set functions (coverage). These are standard.
- New for the theory:
  - the bracket goes **across layers** (sample → state → reality, bounded by the record's own gap);
  - the size-limited opposition law (b7) adds a quantitative limit to pass-1's qualitative mixed-window law.

### Why it could be a breakthrough
It is the first result in which the record layer certifies something about the interior that no single quantity shows. It also turns pass-1's "the two residuals may disagree in mixed windows" into "they may disagree only by a bounded factor". That is a usable constraint on any future governing dynamics.

### Why it is not known mathematics relabelled
Each step is elementary: antitonicity, then a6 and a9, then two routes. The content is the composition through the four layers. Its two non-classical inputs (a6/a9 and the two-routes law) are theory-specific, so the result is not a relabelled classical statement. The honest weakness is that it inherits every ADDED item of (a).

### Self-score: 6 / 10

---

## P09-four-layers-c: the exchange ratio κ = IRV/gap♯ measures isolated versus collective departure

**Kind:** measure + theorem.

### Plain statement
Define the exchange ratio κ(σ) := IRV(σ)/gap♯(σ) for any state with a positive gap. For small departures, κ lies between about 1 and 2, and its value is fixed by one number: the **directional roughness** ε of the outer front, which says how sharply departure varies with direction:
- **κ ≈ 2**: the departing contents are isolated in direction (each one's opposition arc touches no other's);
- **κ ≈ 1**: departure is spread evenly around the directions, like a uniform swelling of the front.

The pinning holds as a two-sided inequality, so κ can be read from the two residuals alone. Numerically, at relative departure 0.02:
- 1, 3 or 8 equally spaced departing directions give κ ≈ 1.95 (arcs disjoint);
- 40 give 1.02 (arcs overlap);
- 200 give 0.96 ≈ 1/(1.02)².

### Formal statement (gloss on every line)

| # | Line | Plain gloss | Status |
|---|---|---|---|
| c1 | κ(σ) := IRV(σ)/gap♯(σ) when gap♯(σ) > 0 | the exchange ratio | **ADDED** name; needs (a) |
| c2 | ε(σ) := ∫(f_σ′)² dθ / ∫f_σ dθ | directional roughness of the outer front (N6) | **ADDED** name; f_σ is Lipschitz, so f_σ′ exists a.e. |
| c3 | 0 ≤ ε(σ) ≤ 1 + δ(σ) | the roughness is bounded | derived: ∫f′² = −∫f f″ ≤ ∫f(1+f), because h + h″ ≥ 0 as a measure (convexity) |
| c4 | **(1 − 3δ/2)/(1 + (δ − ε)/2) ≤ κ ≤ 2/(2 − ε)** | κ is pinned by ε, up to the relative departure δ | derived: C ≤ ∫f, C ≥ ∫f − (3/2)∫f², E = ∫f + ½∫f² − ½∫f′²; checked on 400 random states, 0 violations |
| c5 | δ → 0: κ = 2/(2 − ε) + O(δ), i.e. ε = 2 − 2/κ + O(δ) | for small departures, the measured κ gives the roughness | derived from c4 |
| c6 | if the opposition arcs {θ : \|θ − θ_e\| < arccos(1/(1+δ_e))} of the departing expressions are pairwise disjoint, then κ ≥ min_e φ(1 + δ_e), φ(R) := (arctan t − t/R²)/(t − arctan t), t = √(R²−1); φ(R) = 2 − (6/5)(R²−1) + O((R²−1)²) | isolated departure gives κ near 2 | derived: E and C are additive over disjoint arcs, and each arc contributes a single-expression pair |
| c7 | f_σ constant (a uniformly dilated front, P = (1+δ)D) ⇒ κ = 1/(1+δ)² | evenly spread departure gives κ near 1 | derived, exact |

### What it adds
- A measure of how departure is spread across directions, read from the two residuals only. It needs no per-content inspection and no extra measurement beyond the residuals.
- It is the first quantity in the theory that tells "many contents departing together along a continuous front" from "isolated contents departing alone", and it is general (geometric).
- It never enters a reading (3b).

### What it requires
(a); departure (D2); N6.

### ADDED assumptions
1. Every ADDED item of (a) (the polar drawing; expressions below A's level; finitely many expressions).
2. The names κ and ε.
3. For c6: the arcs are computed from relative departures; nothing else is added.

### Rulings touched or conflicted
- 3b: κ is a companion quantity, never a reading, never compatibility.
- A12/T12: κ is not a compatibility measure and does not rank expressions.
- S48 (agents): κ is not used to define agents.
- S28 item 5: language is geometric. "Collective" here means "spread along a continuous front of directions", a geometric property.
- **No conflict.**

### Open items served
- Internal motion: κ changes when the same total departure redistributes over directions. So it sees angular reorganization that the gap's size and sign miss. Example: at fixed gap, κ moving from 2 toward 1 means isolated departures merged into a front.
- Stigmergy: a candidate observable for whether departures in one direction spread to neighbouring directions, as a test quantity only. No law is selected.
- Measurement.

### Theorem it enables (Lean-precise)
```lean
-- support excess of the projected state, as a function of angle
noncomputable def frontExcess (X : Set Point) (θ : ℝ) : ℝ :=
  max 0 (⨆ p ∈ X, (inner ℝ p.1 (dirVec θ) - (1 - p.2)) / (1 - p.2))

theorem kappa_upper (X : Set Point) (hX : X.Finite) (hpl : ...) (hpos : 0 < gapPolar X) :
    irv X / gapPolar X ≤ 2 / (2 - (∫ θ in (0:ℝ)..2*π, (deriv (frontExcess X) θ)^2) /
                                 (∫ θ in (0:ℝ)..2*π, frontExcess X θ))
```
This is harder in Lean than (a) because it needs the support-function area formula. The two-arc additivity (c6) for a single expression pair is the realistic first target.

### Falsifier (observation, and kind of system)
**HY-P09c (HYPOTHESIS):** in systems where departures come from independent, localized perturbations of separate components, κ stays near 2. In systems where departure comes from one coherent mode spread over all directions (for example a uniform expansion of the front), κ stays near 1.
- *Refuting observation:* a system with an independently established coherent mode (all directions departing together, as confirmed by component tracking) whose records give κ ≈ 2, or the reverse.
- *Kind of system:* ring-arrayed probes around an expanding or relaxing front, with probe bearing mapped to direction. Examples: a combustion or reaction front in a dish, or a droplet spreading on a surface with angular probes.
- The direction mapping is the application's (G18/S49). A refutation counts against that mapping or against the polar drawing, not against a6.

### Nearest prior work
- Wirtinger/Poincaré-type ratios of ∫f′² to ∫f; second-order expansions of area and polar area near the disk (stability of Santaló); isoperimetric deficits written in support-function form. All are classical as tools.
- What differs:
  - the measure is the ratio of two **theory residuals** under one drawing;
  - its range [≈1, 2] and its two extremes (isolated arcs, dilated front) come from this ratio;
  - the pinning c4 ties it to a single roughness number.

  I know no source that pairs an exterior excess with a polar deficit in this way.

### Why it could be a breakthrough
It gives the theory a way to see how departure is arranged across directions, using only its own two residuals. This bears on internal motion and on stigmergy, the two open items that the gap's size and sign cannot reach.

### Why it is not known mathematics relabelled
- Its tools (support-function expansions, an integration-by-parts bound) are classical.
- The object, the ratio of the ruled interior residual to the polar gap, does not exist outside this theory.
- Its pinning by ε and its two named extremes are derived here.
- Weakness: it is only as natural as the polar drawing of (a).

### Self-score: 5.5 / 10

---

## Summary table

| id | kind | one line | depends on | score |
|---|---|---|---|---|
| P09-four-layers-a | object + theorem | widest drawing that adds no carving (the polar state space); IRV ≤ 2·gap♯, sharp, equality only at the reference; reverse band IRV ≥ (1−4δ)gap♯; hull and shadow have no such bound | ruled interior; ADDED candidate drawing; expressions below A's level | 7 |
| P09-four-layers-b | theorem | a record brackets reality's unaccounted part; a gap change by more than 2/(1−4δ) forces the interior to move the same way; opposite movement is confined to near-equal gaps | (a); two routes | 6 |
| P09-four-layers-c | measure + theorem | κ = IRV/gap♯ is pinned by the front's directional roughness: about 2 for isolated departures, about 1 for an evenly spread front | (a) | 5.5 |

**Numerical checks (pure Python, scratch only):**
- a6: 700 random states, then the 73 with C/E > 1.9 re-checked at 200,000-point resolution. The largest C/E was 1.9945 (always below 2), and single expressions approach 2: 1.99976 at R = 1.0001.
- a9: no violation in 700 states.
- c4: no violation in 400 states.
- Conjectured sharp reverse bound: min of (C/E)(1+δ)² was 1.20 over 400 states.
