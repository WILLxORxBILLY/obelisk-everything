# P05 — Lens: MEASUREMENT AND RESOLUTION (Wave 1, deep pass 2)

**Status: PROPOSED. Nothing here is Obelisk theory.** Every assumption no ruling supplies is marked **ADDED**. Rulings are cited by number; "ruled core" means the 2026-10-12 interior ruling (CANON §3b: pairing, opposition, dual interior I(σ), IRV, ι, two-routes law, A10 across moments). No web search was used. No Lean file was written in this wave; the numerical checks were run in the scratchpad (pure Python, grid on the base disk) and are reported as checks, not proofs.

## 0. One shared lemma (builds on pass-1 W5/W7, not claimed as new)

**Base-disk reduction.** Send each place q of the cone below A to u(q) := x_q / (1 − h_q), its central projection from A onto the base plane. Then u(q) lies in the unit base disk D. For an expression e at height h_e, direction θ_e and axis distance R_e, set

- **rim ratio** a_e := (1 − h_e)/R_e = coneRadius(h_e)/axisDist(e) ∈ [0,1]. It is 1 on the surface and 0 at A's own level (h_e = 1).
- **relative departure** δ_e := d_e/(1 − h_e) ∈ [0, ∞], with δ = ∞ at A's level. Then a_e = 1/(1 + δ_e).
- **carved cap** K(e) := {u ∈ D : ⟨u, −dir θ_e⟩ > a_e}.

Then q is opposed by e ⇔ u(q) ∈ K(e). The subcone over a region U ⊆ D has volume area(U)/3. So **ι(σ) = area(⋃_e K(e)) / π**. This is the pass-1 circle-segment computation (W7), extended to many expressions; one expression gives f(a) = (arccos a − a√(1−a²))/π. Checked on a grid: f(0)=0.500 (grid 0.499), f(0.3)=0.312 (0.311), f(0.7)=0.094 (0.092).

*Why it matters for this lens:* in the pair (θ_e, a_e), an expression at A's own level is an ordinary point (a = 0). The pass-1 discontinuity "one expression at A's level carves exactly ½ however close to the axis" is a singularity of the map (h, d) ↦ a near A, not of ι itself. Everything below uses that split.

---

## P05-measurement-a — The resolution law of the interior (a quantitative two-routes law)

### Plain statement
The ruled two-routes law says only which way the interior residual can move. This candidate says **how far** it can move, and how precisely places must be known to fix it. The bound is the same for any number of expressions.

- Between two records, the interior share can rise by at most twice the largest outward move of a persisting content, plus what the newly appeared contents carve on their own. The same holds for falls, with inward moves and ceased contents.
- Moves are measured in the theory's own scale, the **relative departure**: departure divided by the cone's radius at that content's height.
- The instability near A is located exactly. A content at A's own level carves the same half whatever its departure, so its departure carries no information to ι. Near A, ι is sensitive only to errors in **height**, and the sensitivity is the height error divided by the distance from the axis. That error ratio, and the distance from the axis, are the principled resolution scale.

### Formal statement (gloss on every line)

| # | Line | Plain gloss |
|---|---|---|
| a.1 | χ(e) := (θ_e, a_e) ∈ S¹ × [0,1], with distance ‖χ(e) − χ(e′)‖ := \|a_e − a_e′\| + 2\|sin((θ_e − θ_e′)/2)\| | Each expression gets a chart point: its direction and its rim ratio. Distance in the chart adds the rim-ratio difference to the chord between the two directions. **ADDED** chart and metric. |
| a.2 | σ ≈_s σ′ :⇔ every e ∈ σ has e′ ∈ σ′ with ‖χ(e) − χ(e′)‖ ≤ s, and every e′ ∈ σ′ has such an e ∈ σ | Two states are s-close when each one's chart points lie within s of the other's. |
| a.3 | **Theorem (uniform stability).** σ ≈_s σ′ ⇒ \|ι(σ) − ι(σ′)\| ≤ 2s | Chart-close states have close interior shares. The constant 2 does not depend on how many expressions there are. |
| a.4 | Sharpness: a dense ring of expressions at rim ratio a, each moved by s, changes ι by 2as + O(s²) → 2s as a → 1 | No smaller constant works. Grid check: ratio 0.69 at a = 0.9 and 0.92 at a = 0.97, tending to 1. |
| a.5 | For a content c, a_c(σ) := the rim ratio of c's outermost expression in σ (ruled: only the outermost matters, W9) | Each content's chart point is set by its outermost expression. |
| a.6 | m_out := max over persisting c of (a_c(t′) − a_c(t))₊; m_in := max over persisting c of (a_c(t) − a_c(t′))₊ | The largest outward move and the largest inward move between the records at t′ and t, in rim ratio. |
| a.7 | **Theorem (quantitative two routes).** ι(σ_t) − ι(σ_t′) ≤ 2·m_out + Σ_{c appeared} f(a_c(t)) | The interior share can rise by at most twice the largest outward move, plus what the appeared contents carve on their own. |
| a.8 | ι(σ_t′) − ι(σ_t) ≤ 2·m_in + Σ_{c ceased} f(a_c(t′)) | The mirror bound for falls: inward moves and ceased contents. |
| a.9 | The ruled two-routes law is the case m_out = 0 with no appearance (respectively m_in = 0 with no cessation) | The ruled law is recovered exactly. |
| a.10 | A10 (ruled across moments): h_c and θ_c are fixed, so \|Δa_c\| = \|Δδ_c\|/((1+δ_c)(1+δ′_c)) ≤ \|Δδ_c\| ≤ \|Δd_c\|/(1 − h_c) | For a persisting content only the departure moves. Rim-ratio moves are bounded by relative-departure moves. The unit of departure is the cone's radius at the content's height. |
| a.11 | h_c = 1 ⇒ a_c ≡ 0 for every departure > 0; such a content contributes f(0) = ½ and its moves contribute 0 to a.7–a.8 | A content at A's level carves exactly half however far out it is. ι cannot register its departure, only its presence. |
| a.12 | **Place-error law.** If a place is assigned with height error ε_h, axis-distance error ε_R and direction error α, then \|Δa\| ≤ (ε_h + ε_R)/R and the chart moves by at most (ε_h + ε_R)/R + α, where R is the smaller of the two axis distances | Converts place errors into chart errors. The only blow-up is the factor 1/R: small axis distance, which outside the cone happens only near A. |
| a.13 | **Corollary (declared resolution).** If every expressed content has axis distance ≥ r and places are known within ε (height and axis distance) and α (direction), the measured ι is within 2(2ε/r + α) of the true ι | A finite-precision statement: what a declared precision guarantees about ι. |
| a.14 | Sharpness near A: a content at axis distance r assigned height 1 instead of 1 − ε changes ι by (2/π)(ε/r) + O((ε/r)²) | The 1/r factor is real. Grid check: r = 0.1, ε = 0.002 gives Δι = 0.0127 = (2/π)(ε/r); r = 0.02 gives 0.0637. |

*Proof sketch (by hand; not yet in Lean).* Under the reduction, the accounted region P(σ) = D ∩ ⋂_e {⟨u, n_e⟩ ≤ a_e} is convex and lies in D. If every constraint is shifted by at most s (a.2), then P(σ′) contains P(σ) eroded by a disk of radius s. Eroding by s commutes with intersecting half-planes. For a convex set K, area(K) − area(K ⊖ sB) ≤ s·perimeter(K). Also perimeter(K) ≤ 2π, because K is convex and contained in D. So the accounted area changes by at most 2πs, and ι by at most 2s. For a.7, split σ_t into persisting and appeared contents and use the union bound for the appeared caps. Then apply the erosion bound to the persisting contents, with s = m_out and the direction fixed (A10). The rim-ratio bounds in a.10 and a.12 are elementary derivatives of a = (1 − h)/R together with 1 − h ≤ R outside the cone. Grid check of a.7: over 40 random A10 windows with outward moves only, the largest value of Δι/(2·max Δδ) was 0.25, inside the bound 1.

### What it adds
- It turns the ruled two-routes law from a sign law into a **magnitude law**, with a constant that does not depend on the number of expressions.
- It gives the theory a **principled measurement scale**, built from what the theory already fixes. Departure is measured in units of the local cone radius (relative departure). Height near A is measured relative to the axis distance. No outside unit is introduced.
- It **locates and bounds the pass-1 instability** (attack H4). The instability is a height-assignment effect, of size about ε/r, and it vanishes for departure changes under A10.
- **A precision certificate:** a declared precision (ε, α, r) bounds the error in ι (a.13).

### Requires
The ruled core (pairing, opposition, I(σ), ι, A10 across moments, outermost-expression lemma); A13 (no expression at the apex); finitely many contents per state for a.7–a.8 (pass-1 ADDED item 8); content identity across records (pass-1 ADDED item 6).

### ADDED assumptions
1. **ADDED** chart χ and its metric (a.1). This is a choice of coordinates; it changes no ruled object.
2. **ADDED** names: rim ratio, relative departure, m_out, m_in.
3. **ADDED** (a.12–a.13 only): the application declares its precisions ε and α and a minimum axis distance r. These are declared measurement quantities (§8: "Each application declares how its quantities are measured"); none is selected.

### Rulings touched or conflicted
- Ruled core, §3b: builds on it, no conflict. a.9 recovers the ruled law exactly.
- A10/S51: used as ruled.
- A12/S51 (compatibility): untouched. Relative departure is **not** compatibility. It reorders departures across heights, so it must never be called compatibility, just as ι must not be (§3b limits).
- §8/S35: realises "each application declares how its quantities are measured" as a bound. It selects no method.
- S41: A is only the corner of the pairing and the origin of the projection; nothing computes A.
- The §3b limits ("ι is never a reading, never enters L3/V/State Law") are kept. This candidate bounds ι; it does not feed ι into L3.

### Open items served
Measurement (directly), the interior and its residual (a magnitude law), governing dynamics (any law S27 admits must respect a.7–a.8 as a speed limit on ι, given the contents' moves), and a constraint on drawing-rule-free reasoning.

### Theorem it would enable (precise enough for Lean)
```
theorem iota_growth_bound (P : Placement Ct Ex) (S₀ S₁ : Set Ex) [Finite S₀] [Finite S₁]
    (hNoApp : ∀ c, ¬ Appeared P S₀ S₁ c) (m : ℝ) (hm0 : 0 ≤ m)
    (hm : ∀ c, Persists P S₀ S₁ c → rimRatio P S₀ c - rimRatio P S₁ c ≤ m) :
    iotaE (placesOf P S₁) ≤ iotaE (placesOf P S₀) + 2 * m
```
Here `rimRatio P S c := (1 - h)/axisDist` of c's outermost expression in S. **Lean-feasible first step:** the ℓ¹ version, with the bound 2m replaced by (2/π)·Σ_c (Δa_c)₊. It needs only the base-disk reduction (Fubini over heights, as in `volume_slices`) and "a strip of width w in the unit disk has area ≤ 2w". The uniform version needs the planar bound area(K \ K ⊖ sB) ≤ s·per(K), which Mathlib lacks. Not attempted in W1.

### Falsifier
- **Of a declared mapping (theorem-backed):** in a window with only outward moves bounded by m in relative departure and no appearance, a computed rise of ι above 2m refutes that mapping's records: content identity, A10 or the declared places.
- **Empirical (HYPOTHESIS):** the record-to-record jitter of ι in a system held in a fixed state concentrates on contents with small axis distance. Removing contents with axis distance < r should cut the jitter roughly in proportion to 1/r. The test fails if the jitter does not fall as r grows. *Kind of system:* a fixed array of probes in a stratified fluid column or a vibrating plate, with deviations from a reference profile mapped to departures, repeated records of a stationary state, and probe heights assigned with a known error.

### Nearest prior work (no search this wave)
Inner parallel bodies, Steiner/Bonnesen inequalities, and Cauchy's perimeter monotonicity (Bonnesen–Fenchel; Schneider, *Convex Bodies*). Polar duality and gnomonic (central) projection. Lipschitz stability of polar bodies in the Hausdorff metric. Pass-1 C06 (the qualitative two routes).

### Why it could be a breakthrough
It gives the newly ruled interior its first **quantitative law of change**, with a uniform constant, and closes the pass-1 caveat that ι "has no continuity bound near A". The closure is a precise statement of **where** precision is needed (height, near A) and **where it is not** (departure, at any height). The measurement open item gains a theorem rather than a deferral.

### Why it is not known math relabelled
The erosion and perimeter inequality is classical and is only the tool. What is new for the theory:
1. ι's sensitivity factors through the rim ratio, which degenerates only at A's level. This is a fact about the ruled pairing at a 45° cone.
2. Under ruled A10, departure changes can never trigger the near-A instability, while height errors can, at rate exactly (2/π)/r.
3. The ruled sign law has a magnitude form, with appearance and cessation entering only through the one-expression carve f.

None of these is a known law under new names. They are consequences specific to the ruled objects.

### Self-score: 6.5 / 10

---

## P05-measurement-b — The opposition load: a graded interior, and the sampling dichotomy

### Plain statement
The ruled interior is all-or-nothing: an interior place counts as unaccounted as soon as a **single** expression opposes it. That is why one expression can carve half the cone, and why ι cannot be estimated from a sample.

This candidate grades the interior instead. The **opposition load** at an interior place is the share of the expressed weight that opposes it. Its average over the cone, the **load share Λ**, has four properties:
- it is a plain sum of the one-content carves;
- it lies between 0 and ½;
- it equals ½ exactly when all the weight sits at A's own level;
- it can be estimated from a random sample of contents with an error that does not depend on the size of the system.

The ruled share ι itself cannot be estimated from any proper sample. A sample can only bound it from below. A random sample of modest size guarantees one thing: every place it leaves unaccounted is opposed by only a rare share of the weight.

### Formal statement (gloss on every line)

| # | Line | Plain gloss |
|---|---|---|
| b.1 | Weights w_c ≥ 0 per content, fixed through the invocation; W(σ) := Σ_{c expressed in σ} w_c | Each content gets a weight. **ADDED**; the application declares it, as it declares L2's measurement (S28 item 3). Uniform weights are allowed. |
| b.2 | ω_σ(q) := Σ_{c expressed} w_c · 1[Opp(q, outermost place of c)], for q in the cone | The opposition load at an interior place: the weight of the contents that oppose it. |
| b.3 | Λ(σ) := (1/vol cone) ∫_cone ω_σ; Λ̄ := Λ/W | The load share, and its normalised form. |
| b.4 | ι_ε(σ) := vol{q ∈ cone : ω_σ(q) ≥ ε·W} / (π/3), for ε ∈ (0,1]; ι = lim_{ε→0⁺} ι_ε | The load spectrum: the share of the cone opposed by at least an ε-share of the weight. The ruled ι is its ε → 0 end. |
| b.5 | **Theorem (linearity).** Λ(σ) = Σ_c w_c · f(a_c) | The load share is the weighted sum of the one-content carves. No union is needed, so no interaction between contents enters. |
| b.6 | **Theorem (range).** 0 ≤ Λ̄ ≤ ½; Λ̄ = 0 ⇔ every weighted content is on the surface; Λ̄ = ½ ⇔ every weighted content is at A's level | The graded interior is at most half opposed on average. The extremes are the surface and A's own level. |
| b.7 | **Theorem (comparison).** Λ̄ ≤ ι; ι_ε ≤ Λ̄/ε; ∫₀¹ ι_ε dε = Λ̄ | The load share sits below the ruled share. The spectrum is controlled by it (Markov), and it is the spectrum's integral (layer cake). |
| b.8 | κ(σ) := Λ̄/ι ∈ [0,1] when ι > 0 | **Coherence of opposition**: 1 when every carved place is opposed by all the weight, near 0 when each content carves its own region. **ADDED** name. |
| b.9 | **Theorem (spectral two routes).** With fixed weights, every ι_ε and Λ (unnormalised) rise only if some content appeared or moved out, and fall only if some content ceased or moved in | The ruled law holds at every level of the spectrum, because ray dominance (ruled) makes ω pointwise monotone. |
| b.10 | **Theorem (bounded influence).** One content changes Λ by at most w_c/2; \|ΔΛ\| ≤ (2/π) Σ_c w_c \|Δa_c\| + Σ_{c appeared or ceased} w_c f(a_c) | No single content can move Λ̄ by more than half its share of the weight. Under ι, by contrast, one content can move the share by ½, or by 1 with a second content opposite it at A's level. |
| b.11 | **Theorem (no sampling law for ι).** For any rule that keeps a proper subset S ⊆ σ: ι(S) ≤ ι(σ), and there are states with ι(σ) − ι(S) = 1 (two unsampled contents at A's level, opposite directions; the rest on the surface) | A sample bounds ι only from below. No estimator from a proper sample has worst-case error below ½ unless the sample is certain to contain every content at A's level. |
| b.12 | **Theorem (sampling law for Λ̄).** Draw m contents independently with probabilities w_c/W. Then L̂ := (1/m) Σ_i f(a_{c_i}) has E L̂ = Λ̄ and P(\|L̂ − Λ̄\| ≥ t) ≤ 2·exp(−8mt²) | The load share has an unbiased sample estimate. Its error falls as 1/√m whatever the number of contents (Hoeffding, values in [0,½]). |
| b.13 | **Theorem (ε-net law for ι_ε).** The opposition ranges R_q := {c : Opp(q, place c)} are open half-spaces through the origin of the space of directions from A, so their VC dimension is ≤ 3. Hence m = O((1/ε)(3 log(1/ε) + log(1/η))) independent draws give, with probability ≥ 1 − η: ι_ε(σ) ≤ ι(sample) ≤ ι(σ) | What a sample guarantees about the interior. With high probability, every place the sample leaves unaccounted is opposed by less than an ε-share of the weight. |

Grid checks: Λ computed on the grid matched Σ w f(a) to within 5·10⁻⁴ over 25 random states, and Λ̄ ≤ ι and Λ̄ ≤ ½ held in every case.

### What it adds
- **A graded interior.** It replaces "opposed by something" with "how much of the expressed weight opposes it", without touching the ruled ι, which stays the ε → 0 end of the spectrum.
- **The §8 answer for the interior.** ι is not sample-estimable (b.11). Λ̄ is (b.12). ι_ε is sandwiched by samples (b.13). This states exactly what partial evidence can and cannot show about the interior.
- **A new invariant, κ.** It separates a coherent departure (all contents opposing the same places) from a dispersed one (each content opposing its own places). ι and the gap cannot make this distinction.

### Requires
The ruled core (opposition, outermost lemma, ray dominance, ι); `carved_single_le_half` (for b.6 and b.10); finite states.

### ADDED assumptions
1. **ADDED** weights w_c (declared by the application; uniform allowed), fixed through an invocation.
2. **ADDED** objects and names: ω, Λ, Λ̄, ι_ε, κ.
3. **ADDED** (b.12–b.13 only): independent sampling with known probabilities. This is a declared sampling design, not a method selected by the theory.

### Rulings touched or conflicted
- Ruled core, §3b: extends it; ι is unchanged. The §3b limits are kept: none of Λ, ι_ε or κ is a reading, enters L3 or V, or is called compatibility.
- S19 / S44 / S48: the weights are **not** L2, and L2 is never computed from them. If an application chose w_c from its L2 breakdown over agents, that would be its declared choice (S48: agents are where an application may break L2 down). The theory still never computes L2.
- §8/S33/S35: directly realises "sampling expressions from part of a system, when the sample represents only that part", with stated guarantees.
- No conflict found.

### Open items served
Measurement (sampling theorems), the interior and its residual (a graded form), stigmergy as a pointer (b.9: a history that only adds or moves out never lowers any ι_ε), and internal motion in part. A content set whose individual carves are fixed while their overlap changes keeps Λ constant but changes ι. This is a geometric signature of motion that preserves each content's own carve, which neither the gap nor ι isolates.

### Theorem it would enable (precise enough for Lean)
```
theorem loadShare_eq_sum (P : Placement Ct Ex) (S : Finset Ex) (w : Ct → ℝ) (hw : ∀ c, 0 ≤ w c) :
    (∫ q in cone, load P S w q) / (π / 3)
      = ∑ c in contentsOf P S, w c * iotaE {outerPlace P S c}

theorem loadShare_le_half_and_le_iota : loadShareBar P S w ≤ 1/2 ∧ loadShareBar P S w ≤ iotaE (placesOf P S)
```
This is feasible from Mathlib (an integral of a finite sum of indicators, plus `carved_single_le_half`). b.11 needs only an explicit two-expression model.

### Falsifier
**HYPOTHESIS (coherence separates the kind of disturbance):** in a multi-component system relaxing toward a reference, disturbances applied in common mode give κ near 1, and independent local disturbances of the same total size give κ well below 1. The hypothesis fails if κ does not differ between the two regimes across repeated trials. *Kind of system:* a probe array in a fluid column, or a coupled-oscillator lattice, with each component's deviation from the reference profile mapped to departure. Common mode is a uniform tilt or forcing; local mode is independent random forcing per component. b.12 and b.13 are theorems. They give a check of the sampling design: if sub-sample estimates of Λ̄ fail to converge at 1/√m, the declared weights or the independence premise are wrong.

### Nearest prior work (no search this wave)
- The hemispherical (Funk) transform of a measure on the sphere: ω is that transform of the expressed weight, restricted to cone directions (Funk 1913; Schneider 1969).
- Angular halfspace depth (Small 1987; Liu & Singh 1992).
- Hoeffding (1963); ε-nets and VC dimension (Vapnik–Chervonenkis 1971; Haussler–Welzl 1987; Blumer et al. 1989); the layer-cake formula.
- Boolean-model coverage (union versus sum of random caps).

### Why it could be a breakthrough
It gives the theory its first **sampling theorem**, which §8 has asked for since S33. It answers precisely the question this lens was set: "what a sample of expressions guarantees about IRV". The answer is "a lower bound only, but a high-probability sandwich at every level ε, and an unbiased N-free estimate of the load share". It also adds κ, a quantity none of the current objects can express.

### Why it is not known math relabelled
Hoeffding, ε-nets and the hemispherical transform are tools. What is new for the theory:
1. The ruled interior **cannot** be estimated from samples, with worst case exactly 1 (b.11).
2. The obstruction sits precisely at A's level.
3. The graded load share has the exact range [0,½], with its extremes at the surface and at A's level (b.6). This depends on the ruled pairing at 45°.
4. The ruled two-routes law lifts to the whole spectrum (b.9).
5. κ is new. No relabelled law states (1)–(5).

### Self-score: 6.5 / 10

---

## P05-measurement-c — Sample-locality: the part-to-whole law, and a test that separates the drawing-rule candidates

### Plain statement
§8 allows sampling expressions from part of a system. When can the change measured on the part be trusted for the whole? Call a residual **sample-local** when the residual region of a union of states is the union of their residual regions.
- The interior is always sample-local (ruled construction).
- Of the drawing-rule candidates, the **shadow** rule is sample-local and the **hull** rule is not.

For sample-local residuals, when the rest of the system holds still and the part only grows (or only shrinks), three things hold:
- the whole changes in the same direction;
- the whole changes by **no more** than the part: the rest can hide change but never amplify or reverse it;
- the whole's residual is at least the part's and at most the sum of the parts.

Under the hull rule, a small change in the part can produce an **arbitrarily larger** change in the whole's gap. This gives the open drawing-rule question a concrete selection test, without selecting a rule.

### Formal statement (gloss on every line)

| # | Line | Plain gloss |
|---|---|---|
| c.1 | A drawing D maps sets of places to admissible state spaces (A5–A8); C(X) := cone \ I(X) is the carved region | A drawing rule, and the interior's carved region, for comparison. |
| c.2 | D is **sample-local** :⇔ D(X ∪ Y) = D(X) ∪ D(Y) and D(∅) = cone | The drawn space of two parts together is the union of their drawn spaces. **ADDED** property. |
| c.3 | **Lemma.** C(X ∪ Y) = C(X) ∪ C(Y) (always); shadowSpace is sample-local; hullSpace is not | The interior is sample-local by the ruled construction. The shadow rule is, by definition. The hull rule is not. |
| c.4 | **Theorem (classification).** For finite sets, D is sample-local ⇔ D(X) = cone ∪ ⋃_{x∈X} B(x) for a single-expression region B. Then D respects dominance ⇔ B is monotone along rays | Every sample-local rule is fixed by what it draws for one expression. This narrows the open drawing rule from a rule on sets to a rule on single places. |
| c.5 | **Theorem (bracket).** For sample-local D and σ = σ_P ∪ σ_Q: max(gap σ_P, gap σ_Q) ≤ gap σ ≤ gap σ_P + gap σ_Q; likewise for IRV | The whole's residual lies between the larger part and the sum of the parts. |
| c.6 | **Theorem (frozen complement, attenuation).** If the complement's contents keep their outermost places through W, and D(σ_P,t′) ⊆ D(σ_P,t) (part grows only), then 0 ≤ gap(σ_t) − gap(σ_t′) ≤ gap(σ_P,t) − gap(σ_P,t′); the same for IRV, and the mirror holds for shrink-only parts | If the rest holds still and the part changes one way, the whole changes the same way and by no more. |
| c.7 | In mixed parts (both growth and shrink events), the sign can reverse between part and whole even with a frozen complement | Masking is asymmetric: the rest can hide the part's growth while not hiding its shrink. So sign transfer needs one-directional windows. |
| c.8 | **Theorem (hull amplification).** Take places x, q at height ½, directions φ apart, axis distance R. Then gap_hull({q,x}) − gap_hull({q}) ≥ R² sin φ / 6 − (2R + π), while gap_hull({x}) − gap_hull(∅) ≤ 2R + π. So the ratio of the whole's change to the part's is unbounded as R → ∞ | Under the hull rule, the part's change says nothing about the size of the whole's change. Proof: the tetrahedron (q, x, A, base centre) has volume R² sin φ/6, and each one-point hull lies within horizontal distance 1 of a horizontal segment of length R (volume ≤ 2R + π). |

### What it adds
- The **part-to-whole law** that §8 presupposes but never states: when partial evidence certifies the whole's direction of change, and when it bounds the size.
- A **selection test for the drawing rule** that comes from measurement, not from taste: "sampling a part should never amplify". It separates the shadow candidate (passes) from the hull candidate (fails). It also reduces every passing rule to a single-place region B (c.4), and the reach rule (union-additive, but not dominance-respecting) sits in the classification as a non-monotone B.
- A second reason the ruled interior is well behaved: it is sample-local with **no drawing rule at all**.

### Requires
The ruled core; A5–A8 for drawn spaces; finite states; content identity, and a declared split into part and complement that stays fixed through the window.

### ADDED assumptions
1. **ADDED** property "sample-local" and the selection test it supports. Proposed as a criterion, not a selection.
2. **ADDED** a frozen complement (c.6) as a stated premise of the theorem, never assumed of a system.
3. **ADDED** a fixed part/complement split per window (an application's declaration under §8).

### Rulings touched or conflicted
- §12, G08/S50 (drawing rule open): **served, not closed.** No rule is selected. c.4 and c.8 are facts about the candidates.
- §8/S33/S35: makes "the sample represents only that part" exact. The part's residual is a statement about the part; c.6 states the only conditions under which it transfers.
- Ruled two-routes law: c.6 strengthens it on frozen complements.
- No conflict found.

### Open items served
Drawing rule (a measurement-grounded criterion); measurement (part-to-whole law); stigmergy (pointer: a shared medium is not sample-local exactly when changes in one part change the residual attributable to another part, as in c.8, so hull-like non-locality is the geometric form of one part's change reshaping the residual around the rest).

### Theorem it would enable (precise enough for Lean)
```
theorem sampleLocal_attenuation (D : Set Point → Set Point)
    (hD : ∀ X Y, D (X ∪ Y) = D X ∪ D Y) (hfin : ∀ X, volume (D X) < ⊤)
    (P P' Q : Set Point) (hgrow : D P ⊆ D P') :
    (volume (D (P' ∪ Q))).toReal - (volume (D (P ∪ Q))).toReal
      ≤ (volume (D P')).toReal - (volume (D P)).toReal

theorem carved_union (X Y : Set Point) : cone \ exprInterior (X ∪ Y) = (cone \ exprInterior X) ∪ (cone \ exprInterior Y)
```
Both are short in Lean (set algebra plus `measure_diff`). c.8 needs an explicit tetrahedron volume and a slab bound, which is feasible but longer.

### Falsifier
**HYPOTHESIS (which drawing a physical envelope follows):** in a system whose enclosing envelope can be measured directly, the envelope's volume change under a part-only change, with the rest held fixed, does not exceed the part's own change (shadow-like, sample-local). The shadow reading for that system's declared mapping is falsified if the whole's envelope change exceeds the part's in a growth-only window with a frozen complement. A taut membrane stretched over point supports is the expected hull-like case; independent local bulges are the expected shadow-like case. *Kind of system:* an elastic envelope over an adjustable set of support posts (move one post while holding the others), compared with a set of independently inflated cells.

### Nearest prior work (no search this wave)
Union-additive (join-preserving) operators on lattices of sets, and the fact that convex hull is not union-additive. Mask/occlusion effects in coverage processes. Pass-1 C06 (closure operators; dominance-respecting class) and C07 (shared medium / ratchet). The hull/shadow candidates (E3).

### Why it could be a breakthrough
It turns the open drawing-rule question into a testable one: the shadow and hull candidates make different, falsifiable predictions about partial sampling. It also gives §8's sampling clause its first theorem: certification on frozen complements, attenuation, and an unbounded counterexample for non-local rules.

### Why it is not known math relabelled
That convex hull is not join-preserving is known. What is new for the theory:
1. The ruled interior is sample-local with no drawing rule.
2. Sample-local, dominance-respecting rules are exactly the monotone single-place rules (c.4), which narrows an open item.
3. The hull candidate admits unbounded part-to-whole amplification, with an explicit bound in the cone's slab (c.8).
4. A frozen complement certifies the whole's direction and bounds its size.

The pieces are elementary; the classification and the separation of the two E3 candidates are new.

### Self-score: 5.5 / 10

---

## Summary table

| id | object | key theorem | Lean status | score |
|---|---|---|---|---|
| P05-measurement-a | rim-ratio chart; relative departure as the scale | quantitative two routes: Δι ≤ 2·m_out + Σ_appeared f; N-uniform, sharp constant 2; near-A instability = height error / axis distance | not attempted (ℓ¹ form feasible; uniform form needs a planar perimeter bound) | 6.5 |
| P05-measurement-b | opposition load ω, load share Λ, spectrum ι_ε, coherence κ | Λ = Σ w f(a) ∈ [0,½]; ι not sample-estimable (worst case 1); Λ̄ Hoeffding; ι_ε ε-net sandwich (VC ≤ 3) | not attempted (linearity and bounds feasible) | 6.5 |
| P05-measurement-c | sample-locality | attenuation on frozen complements; classification of sample-local rules; hull amplification unbounded | not attempted (attenuation and carved_union short) | 5.5 |

Scratch checks (not deliverables): `scratchpad/p05check2.py`. Results: single-carve values agree with f; the quantitative two-routes ratio stays ≤ 0.25 in random windows and reaches 0.92 on the sharpness ring; the near-A height law Δι = (2/π)ε/r matches to 4 digits; Λ = Σ w f to within 5·10⁻⁴; sector sampling (deepest expression per sector of width 2π/k) error·k ≤ 0.03 in random states. A two-expression case at A's level gives error·k = 1, so the proved bound 4π/k for that scheme is loose, but its order 1/k is tight.
