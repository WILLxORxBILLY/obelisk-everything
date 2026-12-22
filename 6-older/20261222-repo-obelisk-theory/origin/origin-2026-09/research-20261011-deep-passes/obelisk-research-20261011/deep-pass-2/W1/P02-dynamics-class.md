# W1 · P02 · The admissible class of governing dynamics

**Status: PROPOSED research. Nothing in this file is Obelisk theory** (CANON §0 rule 1). Every assumption no ruling supplies is marked **ADDED**. No driving law, drawing rule, normalization, measurement method or work/energy law is selected (S27, §12, S45, S30). Nothing computes or sets A (S41). None of the quantities below is a reading. None enters L3, V or the State Law, and none is called compatibility (CANON §3b limits).

**Lean:** `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep2/P02DynamicsClass.lean` (namespace `Obelisk.Deep2.P02`, imports `Obelisk.Deep.Breakthrough`). `leancheck.sh` gives **EXIT_STATUS=0** and the file has **no `sorry`**. All 10 `#print axioms` lines show only `[propext, Classical.choice, Quot.sound]`.
**Numerics:** `/private/tmp/claude-502/-Users-founder-Developer-canonicle-oversight/0a7ed6aa-0643-4fcc-b4f4-937bbd926c3a/scratchpad/p02/num.py` (pure Python). It is a scratch check only, not a deliverable.

---

## 0. The lens in plain words, and what the class looks like

A governing dynamics (S27) is any law that takes the state from one moment to the next. None is selected. What every such law must respect is already ruled:
- A10 across moments: a content keeps its ray at every moment.
- A13: expressions are on or beyond the surface.
- The interior rulings of 2026-10-12 (CANON §3b): the pairing measured from A, the dual interior, IRV and ι, and the two-routes law.

**The class, seen from the interior.** Fix the contents. By A10 each content c has a fixed height h_c and direction θ_c. Pass 1 showed that only each content's outermost expression matters (W9). So the part of any state that the interior depends on is a single profile: one number per content, its outermost departure δ_c, with "not expressed" counting the same as departure 0. Expressions on the surface carve nothing (`irv_eq_zero_iff`). Any admissible law, whatever it is, therefore moves through the **dominance order** on these profiles: contents appear, cease, move out or move in along their own rays. The two-routes law says IRV is *monotone* in that order.

**This pass adds one structural fact and draws three consequences from it.**
- **The fact.** IRV is also *submodular* (Lean: `irv_submodular`). Carving is a coverage: the carved part of the cone is the union of one carved piece per content. Each piece grows along its content's ray, and pieces overlap.
- **The exact picture behind it** (derived, checked numerically, not in Lean). The interior is a cone with its apex at A. So ι equals the fraction of the unit base disk covered by a union of circular segments. Content c contributes the segment cut off by a chord on the side opposite θ_c, at distance ρ_c = (1 − h_c)/axisDist_c = 1/(1 + x_c) from the centre. Here x_c := δ_c/(1 − h_c) is c's departure measured in units of the cone's radius at its height. Pass 1's one-expression law f(a) is the one-segment case (C01 W7). The union form follows because the interior is a cone from A. A 3-D Monte Carlo matches the disk computation on random configurations: 0.2023 vs 0.2019, 0.0173 vs 0.0174, 0.2764 vs 0.2750.

Three candidates, one per kind of statement the lens asks for:
- **a: a structure theorem with a lower bound.** Between any two records, every admissible history must carve and refill a minimum amount of the interior, the *turnover*. Turnover is a distance between records, computed from the two records alone. Finer records can only show more of it, and the bound is sharp. Lean-checked.
- **b: a speed limit.** No admissible law can change ι faster than the sharp constant K = 4/(3√3·π) ≈ 0.2450 per unit of relative departure. A unit of true departure counts 1/(1 − h) times more near A. This repairs pass 1's open attack point that ι "has no Lipschitz bound" (C01-attack H4).
- **c: a ceiling and a never-full theorem.** No law that keeps content directions within an arc of angle Θ ≤ π can make ι exceed (π + Θ)/(2π). Contents between two adjacent poles never carve more than ¾. ι reaches 1 only through expressions at A's own level in directions spanning at least a half-turn. The set-level wedge and the never-full bound are Lean-checked.

---

## P02-dynamics-class-a: Turnover between records (a distance every admissible history must pay)

### Plain statement
Take two records of a system, at the start and the end of a window. Superpose them: put every expression place from both records into one set of places. The superposition carves at least as much of the interior as either record alone. Define:
- **irreducible growth**: carving of the superposition minus carving of the start record;
- **irreducible shrink**: carving of the superposition minus carving of the end record;
- **turnover**: their sum.

**Theorem.** Whatever the governing dynamics, any history between the two records that resolves into pure steps has these properties. A pure step is one where nothing moves in or ceases while something else moves out or appears; any history of single-content events qualifies. On any such history the interior residual rises by at least the irreducible growth in total, falls by at least the irreducible shrink in total, and so varies by at least the turnover. The bound is exact: the history "all appearances and outward moves first, then all ceasing and inward moves" pays exactly the turnover.

Turnover is a distance between records: it is symmetric, it is zero from a record to itself, and it obeys the triangle inequality. So adding records inside a window can only increase the summed turnover, never decrease it. A zero net interior change can still carry positive turnover. In the Lean model, content ceases at one direction while content appears at the opposite direction, at the same height and departure. The net change is zero and the turnover is twice that content's carving.

### Formal statement (theory terms; gloss on every line)

| # | Line | Gloss | Basis |
|---|---|---|---|
| a1 | `carved X := cone \ I(X)`; `irv X = vol(carved X)` | The carved part of the cone for the places X; IRV is its volume. | R (CANON §3b); name ADDED |
| a2 | `carved (X ∪ Y) = carved X ∪ carved Y`; `carved (X ∩ Y) ⊆ carved X ∩ carved Y` | Carving is a union of per-place pieces (a coverage). | proved (`carved_union`, `carved_inter_subset`) |
| a3 | `irv (X ∪ Y) + irv (X ∩ Y) ≤ irv X + irv Y` | **IRV is submodular**: the carving added by more places is never larger once other places have already carved. | proved (`irv_submodular`) |
| a4 | `T(X, Y) := 2·irv(X ∪ Y) − irv X − irv Y`; share `τ := T/(π/3)` | **Turnover**: carving of the superposition counted against each record. | ADDED name |
| a5 | `T ≥ 0`, `T(X,X) = 0`, `T(X,Y) = T(Y,X)`, `T(X,Z) ≤ T(X,Y) + T(Y,Z)` | Turnover is a pseudometric on states. The triangle inequality needs a3. | proved (`turnover_nonneg`, `turnover_self`, `turnover_symm`, `turnover_triangle`) |
| a6 | `|irv Y − irv X| ≤ T(X, Y)`, with equality iff one record's carving contains the other's (up to null sets) | Turnover bounds the net change. They are equal exactly in pure windows. | inequality and the nested case proved (`abs_sub_le_turnover`, `turnover_of_subset`); the "only if" direction is derived, not in Lean |
| a7 | `PureDomStep P S S' :⟺ OuterLE P S S' ∨ OuterLE P S' S` | A pure step: every start expression is matched at least as far out at the end (no shrink event), or the reverse (no growth event). Any single-content event is one. | ADDED name; uses pass 1's `OuterLE` |
| a8 | `(∀ i < k, PureDomStep P (S i) (S (i+1))) → T(σ₀, σ_k) ≤ Σ_{i<k} |irv σ_{i+1} − irv σ_i|` | **Between-record turnover** (theory form): every pure-step history between two records varies the interior residual by at least the turnover of its end records. No dynamics is selected. | proved (`hidden_turnover`, through the ray-down-closure `rayDown`) |
| a9 | `irv(σ₀ ∪ σ_k) − irv σ₀ ≤ Σ max(Δ_i, 0)`; `irv(σ₀ ∪ σ_k) − irv σ_k ≤ Σ max(−Δ_i, 0)` | Irreducible growth and irreducible shrink: separate lower bounds on total rise and total fall. | proved (`rise_ge`, `fall_ge`; set form) |
| a10 | The path `X → X ∪ Y → Y` has pure steps and variation exactly `T(X,Y)` | The bound is sharp: the join route attains it. | proved (`join_route_sharp`) |
| a11 | `p` in slab, `p ∉ cone` ⇒ `irv{mirror p} = irv{p}` ∧ `T({p},{mirror p}) = 2·irv{p} > 0` | Model: zero net change with positive turnover (relocation to the opposite direction). | proved (`mirror_relocation`) |
| a12 | `Turn(σ_•; W) := sup over finite record sets in W of Σ T(σ_{t_j}, σ_{t_{j+1}})` | Intrinsic turnover of a trajectory over a window: a length in the turnover metric. It is well-defined for discrete or continuous moments (S46), and refinement-monotone by a5. | ADDED definition (follows from a5; not in Lean) |

### What it adds
- A second window quantity beside the net change. The net change is additive when windows are glued (pass 1 L09). Turnover is subadditive when windows are glued and superadditive under refinement.
- The theory already says, in words, that zero net change "does not establish that no dynamics occurred" (§4). This gives that sentence a number computed from the two records alone: the minimum carving and refilling any law must have done.
- A measure of motion the net change does not show. In continuous moments it is the exposure-weighted counter-motion of contents (see b's rate form): Turn − TV(ι) = ∫(Σ_c w_c|ẋ_c| − |Σ_c w_c ẋ_c|)dt.

### What it requires
The ruled pairing, dual interior and IRV (CANON §3b). A10 across moments (ruled) and pass 1's `OuterLE`/dominance lemmas, for the theory form a8. The set form (a3–a6, a9–a11) needs no content identity at all.

### ADDED assumptions
1. ADDED names: `carved`, `T`/`turnover`, `τ`, `PureStep`, `PureDomStep`, `rayDown`, `Turn`.
2. **ADDED condition on histories (not on laws):** the history resolves into pure steps. This holds for any history made of single-content events. With continuous moments and simultaneous opposite motions it holds only in the limit, and a12 is then the right object.
3. ADDED construction: the superposition σ₀ ∪ σ₁ is a set of places, **not a state** (it has no moment, A9). It is used only inside T.
4. Flagged, as in pass 1: content identity across records, used only by the dominance form a8. It is arguably entailed by the ruled A10 across moments. The set form needs only the places.

### Rulings touched or conflicted
- Touched: A10 (ruled across moments), CANON §3b (pairing, I(σ), IRV, ι, two routes), S27 (no law selected), S46 (a12 works for either moment type), S25/S26 (records are instances; T uses the places shown in two instances), §4 "zero net change" sentence, S48 (an agent's disturbance and return: T(σ*, σ_disturbed) is paid twice), G16/S44 (L3 still reads only the two gaps; T is not L3).
- Conflicts: none. T is never a reading and never enters V.

### Open items served
Governing dynamics: a theorem true of every law. Internal motion: a quantity for motion the net change does not show (builds on pass-1 C12, which treated the gap). Measurement: what two records certify about activity between them. The interior and its residual: a metric on states induced by the ruled interior. Drawing rule: a discriminating property (below).

### Theorem it enables (precise enough for Lean; **proved**)
```lean
theorem hidden_turnover (P : Placement Ct Ex) (S : ℕ → Set Ex) (k : ℕ)
    (hpure : ∀ i < k, PureDomStep P (S i) (S (i + 1))) :
    turnover (placesOf P (S 0)) (placesOf P (S k)) ≤
      ∑ i ∈ Finset.range k, |irv (placesOf P (S (i + 1))) - irv (placesOf P (S i))|
```
With `rise_ge`, `fall_ge`, `join_route_sharp` and `mirror_relocation`, all checked.

**Discriminating corollary for the open drawing rule (derived, not in Lean).**
- **Shadow rule:** the drawn state space is a union of per-place pieces, so the gap is again a coverage, again submodular, and a1–a12 hold for the outside gap.
- **Hull rule:** this fails. Take two places at the material end, far out (distance R) a quarter-turn apart. The base slice of the joint hull has area ≈ R²/2, while each single hull has area O(R). The hull-gap analogue of T then grows like R². But the history "first content ceases, then the second appears" varies the gap by only O(R). So under the hull rule the gap cannot certify turnover.
- This gives a property that separates the two candidate rules and that observation of a system's envelope at nested record times could check.

### Falsifier (observation; kind of system)
- **Hypothesis HY-P02a, "events serialize".** Take a system recorded at nested resolutions. Examples: a crystal face under alternating growth and etching; a population census taken daily and monthly; a chemical reaction network sampled at nested intervals; a sand pile under avalanches. As records are refined, the per-step purity |Δirv|/T tends to 1: at fine resolution, each step is all-growth or all-shrink.
- **Falsifier.** In such a system, under a mapping declared in advance, per-step purity stays bounded below 1 at every resolution down to the instrument limit. That would show genuinely simultaneous counter-motion of exposed contents, which puts the system outside the serialized subclass of laws. This is a real fork inside the unselected class.
- **Consistency falsifier.** Fine records each show pure steps, yet the sum of their |Δirv| falls below the coarse T. The theorem forbids this, so observing it would show that the mapping breaks A10 or content identity.

### Nearest prior work (no web search in this wave)
- Birkhoff, *Lattice Theory*: metric lattices, where valuations induce metrics.
- Monjardet (1981), metrics on partially ordered sets: for an isotone submodular valuation, 2v(x∨y) − v(x) − v(y) is a metric.
- Submodularity of coverage functions: Fujishige, *Submodular Functions and Optimization*; Krause & Golovin's survey.
- The Jordan decomposition of bounded-variation functions.
- Pass 1: C06 (the two routes, monotonicity only), C07 (ratchet; order-theory facts), C12 (internal motion the gap cannot see), L09 (net change additive under gluing).

### Why it could be a breakthrough
It is the first statement in the theory that bounds the *amount* of activity of an unselected law between two records, not only its sign or its existence. Before it, the theory could say only that something happened (two routes). Now it can say that at least T happened, that T can be computed from two instances, and that T is exact. It also gives internal motion and "zero net change is not no dynamics" a number. And it separates the drawing-rule candidates by a structural property instead of by taste.

### Why it is not known math relabelled
- The tools are known, and are named above: coverage submodularity, and the valuation metric with its triangle inequality.
- What is new is a fact about the theory: the *ruled* interior residual is such a valuation on the *dominance order of A10 histories*. That needed three ruled pieces together: the pairing measured from A, ray dominance, and A10.
- Its consequence is a lower bound on what every governing dynamics must do. It also does *not* transfer to the outside gap under the hull rule, so it is not a property of residuals in general.
- No prior result states the between-record activity bound for this object.
- Honest limit: the core inequality chain is short once submodularity is in hand, and an attacker will say "metric lattice, renamed". The defence is the theory-specific content above, plus the asymmetry between the two residuals.

### Self-score: 6/10

---

## P02-dynamics-class-b: The interior speed limit and constitutive leverage

### Plain statement
Measure each content's departure in units of the cone's radius at its own height: x = δ/(1 − h). Equivalently, x = tan(angle at A between the axis and the content's place) − 1, so the 45° surface is x = 0.

**Theorem.** Under every admissible law, between any two states, the interior share changes by at most K = 4/(3√3·π) ≈ 0.2450 times the total relative departure motion of the contents. Appearing or ceasing counts as motion from or to x = 0. The constant is sharp. One content changing its relative departure near x* = √(3/2) − 1 ≈ 0.2247 attains it, where its chord sits at distance √(2/3) from the centre of the base disk.

In true departure (S49's true scale), one unit of motion at height h counts 1/(1 − h) times as much. Contents near A carry more leverage on the interior, without bound as h → 1. Exactly at A's own level, an off-axis expression carves a half-disk at any departure. This is the only true discontinuity, and it is exactly the instability that pass 1's attack H4 found.

Contents on the surface have zero first-order effect: carving starts as x^{3/2}, with coefficient 4√2/(3π) (pass 1, C01). Combined with candidate a, every admissible history between two records moves its contents by a leverage-weighted total of at least τ/K. This is a dynamics-free lower bound on motion along rays. It is not work: no work law is selected (§5).

### Formal statement (gloss on every line)

| # | Line | Gloss | Basis |
|---|---|---|---|
| b1 | `x_c(σ) := δ_c^out(σ)/(1 − h_c)` for `h_c < 1`; `x_c := 0` if c is not expressed | Relative departure of content c's outermost expression; absent counts as on the surface. | ADDED name and convention (justified by `irv_eq_zero_iff`: surface places carve nothing) |
| b2 | `ρ_c := 1/(1 + x_c) = (1 − h_c)/axisDist_c` | The chord distance of c's carved segment in the base disk (ρ = cot of the angle at A). | derived (C01 W7, extended) |
| b3 | `ι(σ) = (1/π)·area(⋃_c Seg(θ_c + π, ρ_c))`, `Seg(φ, ρ) := {y : ‖y‖ ≤ 1, ⟨y, (cos φ, sin φ)⟩ > ρ}` | **Disk form**: ι is the covered fraction of the unit disk. Each content cuts a segment on the side opposite its direction. | derived (I(σ) is a cone from A; homogeneity), numerically checked; not in Lean |
| b4 | `∂ι/∂x_c = (1/π)·ℓ_c^exp(σ)·ρ_c²` a.e., `ℓ_c^exp ≤ 2√(1 − ρ_c²)` | Rate form: the rate in x_c is c's *exposed* chord length (the part not inside other contents' segments), times ρ². The weights are fixed by the configuration alone. | derived (moving chord; Reynolds-type) |
| b5 | `max_{ρ∈[0,1]} (2/π)ρ²√(1 − ρ²) = 4/(3√3π) =: K`, attained at `ρ² = 2/3` | The single-content maximum gives the universal constant. | derived (calculus); numerics: max 0.245035 at x = 0.2251 vs K = 0.245035, x* = 0.2247 |
| b6 | `|ι(σ') − ι(σ)| ≤ K·Σ_c |x_c(σ') − x_c(σ)|` (all `h_c < 1`) | **Speed limit**: Lipschitz in relative departure, with a sharp constant. | derived from b4–b5 by changing one coordinate at a time; numerics: worst ratio 0.878 ≤ 1 over 25 random configurations |
| b7 | `τ(σ, σ') ≤ K·Σ_c |x_c(σ') − x_c(σ)|` | Turnover (a4) obeys the same bound: growth part ≤ K × outward motion, shrink part ≤ K × inward motion. | derived (apply b6 to σ → σ∨σ' and σ' → σ∨σ'); numerics: worst ratio 0.878 |
| b8 | `Σ_c ∫_W |dδ_c|/(1 − h_c) ≥ τ(σ_{t′}, σ_t)/K` | **Minimum motion**: every admissible history between two records moves its contents by at least this leverage-weighted distance along their rays. | b7 with a5 (refinement) |
| b9 | `ι = (4√2/(3π))·x^{3/2} + O(x^{5/2})` for one content near the surface | Surface onset: zero first-order sensitivity at the surface. | pass 1 C01 (re-expressed in x) |

### What it adds
- A sharp continuity theorem for ι: the theory's first quantitative regularity statement about the interior.
- The exact price of the instability near A: a factor 1/(1 − h).
- A dynamics-free lower bound on motion along rays.
- A rate decomposition, valid for every law with continuous moments: the interior's rate is a nonnegative combination of contents' radial speeds, with weights fixed by the configuration (b4).
- A distinguished relative departure x* where the interior responds most per unit of relative motion.

### What it requires
The ruled pairing and IRV; A10 (heights fixed, so x is proportional to δ along each ray); pass 1's outermost-expression lemma; candidate a for b7–b8. For b4: continuous moments chosen by the application (S46) and differentiable departures.

### ADDED assumptions
1. ADDED name and convention: relative departure x, with absent content counted as x = 0.
2. ADDED restriction: h_c < 1 for the Lipschitz form. At h = 1, an expression carves exactly a half-disk, which is a jump of up to ½.
3. ADDED regularity for b4 (differentiable departures). b6–b8 need none.
4. Finitely many contents, or countably many with summable motion.

### Rulings touched or conflicted
- Touched: S49 (departure as a true scale; x is a derived ratio, not a new scale or axis); G18 (height a true scale; the leverage 1/(1 − h) is read off it); A10; CANON §3b; §5 (minimum motion is ray distance, not work or energy, and no work law is implied); C01-attack H4 (answered: ι is not Lipschitz in raw departure, but it is Lipschitz in relative departure, with a sharp constant).
- Conflicts: none.

### Open items served
Governing dynamics: a speed limit every law obeys. Measurement: a continuity bound, so small record errors in departure give bounded ι errors away from A's level; this restores a `gap_change_le`-type bound for ι. The interior and its residual. **The meaning of 45°**: x = tan(angle at A) − tan 45°, so the surface is where the slope from A is 1. The speed limit's maximiser sits at a fixed angle above it (tan = √(3/2), about 50.8°). This is offered only as a data point for the open remark, not a meaning.

### Theorem it would enable (Lean target; **not proved**: the circular-segment integral is not formalized, as in pass 1)
```lean
theorem iota_lipschitz_rel {n : ℕ} (θ : Fin n → Real.Angle) (h : Fin n → ℝ)
    (hh : ∀ c, 0 ≤ h c ∧ h c < 1) (x x' : Fin n → ℝ) (hx : ∀ c, 0 ≤ x c) (hx' : ∀ c, 0 ≤ x' c) :
    |iotaE (profile θ h x') - iotaE (profile θ h x)| ≤ 4 / (3 * Real.sqrt 3 * π) * ∑ c, |x' c - x c|
-- profile θ h x := {toPoint ⟨h c, θ c, (1 - h c) * (1 + x c)⟩ | c with 0 < x c}
```

### Falsifier (observation; kind of system)
- **Hypothesis HY-P02b.** Consider systems whose contents span many heights and whose departures fluctuate with comparable true amplitude at every height. There, the window-to-window variance of ι is dominated by contents at high h (weight ∝ 1/(1 − h)²) and by contents whose relative departure sits near x* ≈ 0.22. Contents near the surface (x ≈ 0) contribute almost nothing.
- **Falsifier.** In such a system, ι's variance is dominated by low-h contents, or by contents on the surface.
- **Kind of system.** Any system with independently fixed rays and an amplitude-like departure. Examples: spectral components whose frequency fixes the ray and whose amplitude fixes the departure; species abundances in a community with a declared trophic height.
- **Consistency falsifier.** Two records with |Δι| > K·Σ|Δx|. The theorem forbids this, so observing it shows that the mapping moved a content off its ray (an A10 violation).

### Nearest prior work
- Circular-segment area (classical).
- The Reynolds transport theorem, and derivatives of union areas with respect to moving boundaries (union-of-balls work in computational geometry, e.g. Edelsbrunner).
- The Lipschitz property of coverage functions.
- Pass 1: C01 W7 (the f(a) law, the 3/2 onset and its coefficient) and C01-attack H4 (no Lipschitz bound in raw departure).

### Why it could be a breakthrough
It turns the interior from a fragile quantity into a regular one with a universal, sharp constant. It names the exact geometric source of the fragility: leverage near A, and a discontinuity only at A's own level. And it gives every admissible law a speed limit and a minimum-motion bound without selecting a law. Those are the first dynamics-independent rate statements in the theory.

### Why it is not known math relabelled
- The segment area and the moving-boundary derivative are classical.
- The constant 4/(3√3π) is not a known constant of any prior object. It comes from the ruled pairing and the 45° cone: through ρ = r/axisDist and the max of ρ²√(1 − ρ²).
- The leverage law 1/(1 − h), the restriction of the singular set to A's own level, and the minimum-motion bound are statements about this theory's unselected dynamics. No prior work makes them.
- Honest limit: once the disk form b3 is granted, b5–b6 are a calculus exercise. The value lies in what they settle for the theory, not in the difficulty of the proof.

### Self-score: 6/10

---

## P02-dynamics-class-c: The angular ceiling and the never-full theorem (impossibilities for whole subclasses of laws)

### Plain statement
**Ceiling.**
- **Protected wedge.** Places of the cone whose horizontal direction lies within a right angle of every content's direction are never carved, at any height or departure. If all content directions lie in an arc of angle Θ ≤ π, those places form a wedge of angle π − Θ around the middle of the arc, on the contents' own side.
- **Ceiling.** Therefore ι ≤ (π + Θ)/(2π) for every state, under every admissible law. Moving contents along their rays, however far, cannot exceed this ceiling. Crossing it requires content to appear (or first depart from the surface) at a direction outside the arc.
- **In the theory's poles** (S49): contents between two adjacent poles (a quarter-turn, e.g. global and output) never carve more than ¾ of the interior. Approaching full carving needs directions spanning at least a half-turn, which means opposed poles (input with output, or local with global).
- **Sharpness.** The ceiling is attained by the two extreme-direction contents at A's own level. It is approached as their departures grow.

**Never full.** If every expression's ray from A is at least as steep as slope ρ, the inner cone of slope ρ is never carved, so ι ≤ 1 − ρ². In particular:
- expressions below A's own level, with bounded reach, never fully carve the interior, under any law;
- ι = 1 requires expressions *at A's own level* whose directions span at least a half-turn;
- the axis from A to the base centre is never carved.

**Conserved quantity.** The protected wedge depends only on the set of directions of contents with positive departure. Every law that moves contents along their rays without any content appearing, ceasing, or reaching or leaving the surface leaves the wedge, and with it the ceiling, exactly unchanged.

### Formal statement (gloss on every line)

| # | Line | Gloss | Basis |
|---|---|---|---|
| c1 | `D(σ) := {θ_c : c expressed in σ with δ_c > 0}`; `Θ(σ) :=` length of the shortest closed arc containing `D(σ)` | The angular support of departing contents, and its spread. | ADDED names |
| c2 | `q ∈ cone ∧ (∀ p ∈ X, 0 ≤ ⟨x_q, x_p⟩) → q ∈ I(X)` | **Protected wedge** (set form): within a right angle of every content direction ⇒ never carved. | proved (`wedge_subset_interior`) |
| c3 | `Θ(σ) ≤ π → ι(σ) ≤ (π + Θ(σ))/(2π)`, with equality iff the two extreme contents lie at h = 1 (or in the limit δ → ∞) | **Angular ceiling.** | derived from c2 and the wedge's volume share (π − Θ)/(2π); numerics: 0 violations in 25 random configurations, max ratio 0.954; quarter-turn pair at h = 0.999, axisDist 50: ι = 0.750 |
| c4 | `(∀ p ∈ X, p.2 ≤ 1 ∧ ρ‖p.1‖ ≤ 1 − p.2) → innerCone ρ ⊆ I(X)` | **Protected core**: the inner cone of slope ρ (apex A) is never carved when every place's ray is at least as steep. | proved (`innerCone_subset_interior`) |
| c5 | `vol(innerCone ρ) = ρ²·π/3`; hence `irv X ≤ (1 − ρ²)·π/3`, i.e. `ι ≤ 1 − ρ²` | **Never full**: the interior is never fully carved unless ρ = 0, i.e. some expression at A's own level. | proved (`volume_innerCone`, `irv_le_never_full`) |
| c6 | `ι(σ) = 1 ⟺` the directions of expressions at h = 1 lie in no open half-turn | Exhaustion iff A's own level spans a half-turn. | derived from c3–c5 (disk form b3); not in Lean |
| c7 | For any law and any window with no appearance, no ceasing, and no content reaching or leaving δ = 0: `D(σ_t)` and the wedge are constant on the window | **Conserved under motion-only laws.** | derived from A10 (directions fixed) and c1 |

### What it adds
- A reachability bound for whole subclasses of laws: those that keep their directions in an arc, and those that stay below A's level.
- An interior role for the quarter-turn placement of the poles: adjacent poles allow ¾, opposed poles allow everything.
- A structural "never full" theorem. It is a counterpart, on the interior side, to the question H1 asks of the gap (whether the gap is ever zero). It is a theorem, not a hypothesis, and it is distinct from H1.
- A quantity conserved by every motion-only law.

### What it requires
The ruled pairing and dual interior (c2, c4 use only the sign of the pairing); A10 for c7; the disk form b3 for c3's exact share and for c6.

### ADDED assumptions
1. ADDED names: D(σ), Θ(σ), protected wedge, `innerCone`, the "motion-only" subclass.
2. The wedge's volume share (π − Θ)/(2π) is derived from rotational symmetry of the cone and is not in Lean.
3. "Bounded reach" (finite axisDist) for the strict never-full form. A8 gives finite state-space volume, which bounds reach under any drawing rule containing the places' segments to the axis. Stated as an assumption, not inferred.

### Rulings touched or conflicted
- Touched: S49 (pole placement "is a placement, not a claim of independence"; c3 gives the placement no independence claim, only an interior consequence of angular separation); A10; CANON §3b; S39/S49 review item 3 (the apex is reserved for A, so "A's own level" means h = 1 off-axis, never the apex itself); G25/S50 (H1 is untouched; c5 is about the interior, not the gap).
- Conflicts: none.
- Language: geometric only. "Protected" means "contained in every I(σ)". No perceptual verbs.

### Open items served
Governing dynamics: impossibility for subclasses, and a conserved quantity. The interior and its residual: an upper bound and an exhaustion criterion. Internal motion: c7 says the interior's angular structure changes only through appearance, ceasing, or reaching or leaving the surface. This is consistent with, and complementary to, pass 1 C14's "circulation needs spread". Meaning of the 45° angles: not claimed. The pole quarter-turns get an interior consequence (¾ vs 1); that is about the poles, not the cone angle.

### Theorem it would enable (Lean)
- Proved: `wedge_subset_interior`, `innerCone_subset_interior`, `volume_innerCone`, `irv_le_never_full`.
- Target, not proved:
```lean
theorem iota_le_spread (X : Set Point) (hX : ∀ p ∈ X, 0 ≤ p.2 ∧ p.2 ≤ 1)
    (m : Plane) (hm : ‖m‖ = 1) (Θ : ℝ) (hΘ : 0 ≤ Θ ∧ Θ ≤ π)
    (hdir : ∀ p ∈ X, p ∉ cone → Real.cos (Θ / 2) * ‖p.1‖ ≤ inner ℝ p.1 m) :
    iotaE X ≤ (π + Θ) / (2 * π)
```
This needs the volume of a cone sector, from rotation invariance of `volume`.

### Falsifier (observation; kind of system)
- **Hypothesis HY-P02c.** In systems whose recorded expressions stay within one quadrant between adjacent poles over a long record, ι stays at most ¾ for the whole record. Every rise of the protected-wedge boundary coincides with a recorded appearance at a new direction.
- **Falsifier (consistency).** A record with ι > ¾ while all departing directions lie in one quadrant, or a change of the wedge with no appearance, ceasing or surface crossing. Either shows a mapping error in direction or ray assignment, since the theorem forbids both.
- **Empirical edge.** Systems recorded with ι close to 1 should show expressions at or very near A's own level in opposed directions.
- **Kind of system.** Any application with independently measured heights near 1 and declared directions, for example a regulatory network whose constitutive-level components are assigned input/output directions.

### Nearest prior work
- Polar cones of direction sets; Gordan's theorem; Davis (1954) on positive spanning.
- Elementary sector and segment areas.
- Pass 1: C14 (circulation needs positive spanning), L03-d (no turning past a half-plane), W11 (the certificate: no new direction at A, no IRV growth), C01 (one expression carves ≤ ½; c3 at Θ = 0 recovers it).

### Why it could be a breakthrough
It turns the ruled interior into reachability limits for whole families of laws, stated in the theory's own coordinates: the pole quarter-turns and A's own level. It also proves a "never full" theorem for the interior that needs no hypothesis. Together with H1 on the gap side, the theory then has a pair: the gap is never zero (a hypothesis), and the interior is never fully carved below A's level (a theorem).

### Why it is not known math relabelled
- Polar cones and positive spanning are known.
- The ceiling formula (π + Θ)/(2π) for this residual, the exhaustion criterion located exactly at A's own level, and the invariance of the wedge under all motion-only A10 laws are statements about this theory's objects. Each one depends on the ruled pairing measured from A and on A10.
- Honest limit: the geometry is elementary. It is the weakest of the three on depth, and the strongest on crisp, testable impossibility.

### Self-score: 5/10

---

## Summary table

| id | kind | Lean | core new statement | score |
|---|---|---|---|---|
| P02-dynamics-class-a | theorem (structure + lower bound) | proved, 0 sorry (`irv_submodular`, `turnover_triangle`, `hidden_turnover`, `rise_ge`, `fall_ge`, `join_route_sharp`, `mirror_relocation`) | Every pure-step history between two records pays at least the turnover T = 2·IRV(σ∪σ′) − IRV(σ) − IRV(σ′); sharp; T is a metric; zero net change can carry positive T | 6 |
| P02-dynamics-class-b | theorem (speed limit) | derived + numerics; Lean target stated | \|Δι\| ≤ (4/(3√3π))·Σ\|Δ(δ/(1−h))\|, sharp at x* = √1.5 − 1; leverage 1/(1−h); minimum motion ≥ τ/K | 6 |
| P02-dynamics-class-c | theorem (impossibility + conserved quantity) | wedge and never-full proved; ceiling share derived | ι ≤ (π+Θ)/(2π); adjacent poles ≤ ¾; ι ≤ 1 − ρ²; ι = 1 iff A's own level spans a half-turn; wedge conserved by motion-only laws | 5 |
