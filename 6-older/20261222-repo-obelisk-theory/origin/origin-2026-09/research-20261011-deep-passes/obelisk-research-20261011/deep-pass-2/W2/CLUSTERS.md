# W2: Clusters of the Wave 1 candidates (deep pass 2, 2026-10-12)

**Status: PROPOSED. Nothing here is Obelisk theory.** Will's standing rule applies: "Do not present your added laws as my theory." Every assumption no ruling supplies is marked **ADDED**, and rulings are cited by number (CANON §0). This file merges the 30 Wave 1 candidates (W1/P01–P10, three per lens) into **11 clusters, D01–D11**. It does **not** score them. Each cluster is flagged where it repeats a pass-1 cluster (CANON 3c). The structured result's source of truth is `W2/clusters.json`; the cluster sections below are rendered from it.

Lean status is as reported by Wave 1. Here it was checked only by grep: `lean-test/Obelisk/Deep2/` holds four files, each with **0 `sorry`** and 40 `#print axioms` lines in total. `leancheck.sh` was not re-run in this wave.

## Common notation (harmonized across lenses)

The Wave 1 lenses used one symbol for several different things (ρ alone had four meanings). The clusters use the symbols below, with s := 1 − h (depth below A's level) and r := axis distance.

| Symbol | Meaning | Names used in Wave 1 |
|---|---|---|
| δ = r − s | departure (D2) | d (P01-b, P05, P10), δ |
| ρ = δ/s | relative departure (h < 1); ρ = tan(angle at A) − 1 | x (P02-b), ρ (P03-b, P07, P10), δ (P05-a), τ − 1 (P01-b) |
| a = s/r = 1/(1 + ρ) | rim ratio: chord distance of a content's carved segment in the base disk; 0 at A's level, 1 on the surface | a (P03-a, P05-a, pass-1 C01), d (P01-b), ρ (P02-b) |
| ψ = arccos a | opposition half-angle: half-width of the carved arc | ψ (P03), arccos d (P01-b), θ*/2 (P07-a) |
| R = r/s = 1 + ρ | relative reach (slope from A) | τ (P01-b), ρ (P08-a), K (P07-c) |
| u(q) = x_q/s_q | flat chart: projection from A onto the base disk D | u (P05-a), y (P09-a) |
| n_e | unit direction arrow of expression e | u_e, û, dir θ_e |
| f(a) = (arccos a − a√(1 − a²))/π | share of the cone carved by one expression | C01 D11; f(ψ) (P03); (1/3)Seg (P01-b) |
| C_p = cone ∖ I({p}) | carving of place p | carvedBy (P07), carve (P01) |
| κ_load, κ_ex | the two overlap ratios (load/ι in D02; IRV/gap# in D10) | both κ in Wave 1 |

`∖` denotes set difference throughout.

## Membership map

| W1 candidate | Lens | Cluster |
|---|---|---|
| P03-poles-a | P03 The four poles under the ruled pairing | D01 |
| P01-agents-interior-b | P01 Agents meet the interior | D01 |
| P03-poles-b | P03 The four poles under the ruled pairing | D01 |
| P07-stigmergy-dual-a | P07 Stigmergy through the ruled interior | D02 |
| P07-stigmergy-dual-b | P07 Stigmergy through the ruled interior | D02 |
| P05-measurement-b | P05 Measurement and resolution | D02 |
| P02-dynamics-class-c | P02 The admissible class of governing dynamics | D03 |
| P07-stigmergy-dual-c | P07 Stigmergy through the ruled interior | D03 |
| P02-dynamics-class-b | P02 The admissible class of governing dynamics | D04 |
| P05-measurement-a | P05 Measurement and resolution | D04 |
| P10-critic-a | P10 Critic of the extended theory | D04 |
| P02-dynamics-class-a | P02 The admissible class of governing dynamics | D05 |
| P05-measurement-c | P05 Measurement and resolution | D05 |
| P03-poles-c | P03 The four poles under the ruled pairing | D05 |
| P04-45-free-a | P04 The 45° without the pairing | D06 |
| P04-45-free-b | P04 The 45° without the pairing | D06 |
| P04-45-free-c | P04 The 45° without the pairing | D06 |
| P01-agents-interior-a | P01 Agents meet the interior | D07 |
| P06-L2-geometry-c | P06 L2 meets the geometry | D07 |
| P01-agents-interior-c | P01 Agents meet the interior | D07 |
| P06-L2-geometry-a | P06 L2 meets the geometry | D08 |
| P10-critic-c | P10 Critic of the extended theory | D08 |
| P06-L2-geometry-b | P06 L2 meets the geometry | D08 |
| P08-cross-axiom-a | P08 The cross-axiom frame | D09 |
| P08-cross-axiom-b | P08 The cross-axiom frame | D09 |
| P08-cross-axiom-c | P08 The cross-axiom frame | D09 |
| P09-four-layers-a | P09 Reality, representation, expression, record | D10 |
| P09-four-layers-b | P09 Reality, representation, expression, record | D10 |
| P09-four-layers-c | P09 Reality, representation, expression, record | D10 |
| P10-critic-b | P10 Critic of the extended theory | D11 |

## Clusters at a glance

| Cluster | Title | Members |
|---|---|---|
| D01 | The opposition chart and the coupling law: the interior is a covering problem on one disk, and two contents interact in it exactly when their directions are closer than the sum of their opposition half-angles | P03-poles-a, P01-agents-interior-b, P03-poles-b |
| D02 | The opposition depth field: stigmergy through the interior (leverage, locality, sign law, release order) and what a sample of contents can certify | P07-stigmergy-dual-a, P07-stigmergy-dual-b, P05-measurement-b |
| D03 | Ceilings of the interior: a protected core and a protected wedge, full carving only at A's level, and silencing by a surrounding ring | P02-dynamics-class-c, P07-stigmergy-dual-c |
| D04 | Relative departure is the interior's unit of closeness: sharp Lipschitz laws, the singular level at A, and where H1's limit forms split (proposed rule R-a) | P02-dynamics-class-b, P05-measurement-a, P10-critic-a |
| D05 | Carving is a coverage: the turnover distance, the part-to-whole law, and the only place where the hull and shadow drawings part ways (coupled pairs) | P02-dynamics-class-a, P05-measurement-c, P03-poles-c |
| D06 | The 45° is a unit, not a shape: the slope gauge, the focal form of departure, and the covariance label for open items | P04-45-free-a, P04-45-free-b, P04-45-free-c |
| D07 | Agents meet the interior: the reference carve, the floor it sets at rest, the restoring sign law, and the carve band of cycling references (conditional on Q1) | P01-agents-interior-a, P06-L2-geometry-c, P01-agents-interior-c |
| D08 | Void accounting: an unexpressed moment carries no gap and no interior number, and the geometry fixes exactly one bit of L2 | P06-L2-geometry-a, P10-critic-c, P06-L2-geometry-b |
| D09 | The cross-axiom frame: the opposition pattern as a frame-free invariant, its capacity law across axioms, the one-way record test of 'same A', and the sign-only floor for readings | P08-cross-axiom-a, P08-cross-axiom-b, P08-cross-axiom-c |
| D10 | The polar state space and the exchange law: IRV ≤ 2 × gap, sharp, equality only at the reference; what two records then certify about the interior; and the exchange ratio | P09-four-layers-a, P09-four-layers-b, P09-four-layers-c |
| D11 | Compatibility is ranked along one ray: the approved global encoding reverses the interior's order across heights; narrow A12/T12 to S51's words (proposed rule R-b) | P10-critic-b |

## Duplicates and near-duplicates resolved

- **The coupling criterion, found three times** (P01-b b4, P03-b Couple, P07-a Lorentz test): one criterion. With a = s/r = cos ψ, the Lorentz condition κ ≤ −LL′ is cos Δθ ≤ cos(ψ₁ + ψ₂), and P07-a's interaction range θ*(ρ) = 2·arccos(1/(1 + ρ)) is 2ψ. Proved once in **D01**; P07-a stays in **D02** for its leverage theorems.
- **The protected core / never-full ceiling, proved twice in Lean**: `innerCone_subset_interior`, `irv_le_never_full` (P02DynamicsClass.lean) and `core_subset_exprInterior`, `carved_le_ceiling` (P07Stigmergy.lean), with innerCone ρ = core(1/ρ). P03-a states the same bound as ι ≤ 1 − a_min², and the upper half of P10-a's pinch (≤ 2ρ_max) is its small-ρ form. All are in **D03**.
- **Exhaustion only at A's level, found three times** (P02-c, P03-a, P07-c), and once more as P10-a's example (two opposite contents at A's level give ι = 1). In **D03**.
- **The opposition depth = the opposition load**: P07-b's depth m_σ(q) is P05-b's load ω_σ(q) with unit weights. Merged in **D02**.
- **IRV is a coverage / submodular, twice**: P02-a's `irv_submodular` and P07-b's crowding/cooperation (corollary of `lev_mono`). The theorem lives in **D05**; D02 cross-references it.
- **The void state, twice** (P06-a, P10-c): the same finding and the same rule (EC = R-c). Merged in **D08** with P06-b, whose 'support direction' is P10-c's falsifier.
- **The reference carve, twice** (P01-a κ_G, P06-c ι(ref g)): the same quantity. Merged in **D07**.
- **The flat chart, four times** (P03-a's opposition chart, P01-b's segment law, P02-b's disk form, P05-a's rim-ratio chart), plus P09-a's polar picture, which is the same figure in polar form. The chart is stated in **D01** and used in D04 and D10.
- **The near-A instability (pass-1 C01-attack H4) answered twice** (P02-b summed form, P05-a uniform form), with complementary sharp constants. Merged in **D04**.
- **The hull's R² counterexample, twice** (P02-a's 'two far places a quarter-turn apart', P05-c's amplification pair): both are coupled pairs, which P03-c's decoupled agreement explains. Merged in **D05**.
- **Name collisions**: κ (P05-b and P09-c) is renamed κ_load and κ_ex. Λ (P01-c carve offset, P05-b load share, pass-1 C13 offset) is left for Wave 3 to rename.

## Pass-1 repeats flagged (CANON 3c)

| Cluster | Repeats or builds on | What is new over pass 1 |
|---|---|---|
| D01 | C01 (single-expression f(a), 3/2 onset coefficient 0.600); W5 (only directions from A matter) | multi-content chart, coupling law, decoupled additivity, masking, √2 cross-axis threshold, four-pole decomposition |
| D02 | builds on C06 (two routes); C07/C08 worked in the drawn exterior | stigmergy in the interior with no drawing rule; leverage locality and sign law; order law; sampling theorems; the light-set/shallow-region link |
| D03 | **silencing = ruled certificate (C06/W11) = interior form of C07's 'buried expressions are silent'**; the conserved wedge overlaps C14's half-plane lemma | radial ceiling with tightness, angular ceiling, exhaustion criterion at A's level, quarter-turn ¾ |
| D04 | W5 / exprInterior_ray (contraction invariance); C01 (3/2); C10 and W16 (H1 encodings) | sharp Lipschitz constants, quantitative two routes, height-error law, A's level as the unique singular set, H1 limit split and rule R-a |
| D05 | **T = vol(carved X Δ carved Y) is C12's 'total motion' for the interior, and the activity floor is C12's no_shortcut in interior form**; the symmetry no-go repeats C12/C13/C14; union-form rules appeared in C10 | A10 makes single-content histories pure, so the floor binds every law; the hull–shadow agreement on decoupled states; unbounded hull amplification; sorting of candidates by sample-locality |
| D06 | builds on C04 (characterizations of 45°, all assuming the common unit) and L08 (O(2) invariance) | the slope gauge with the State Law transported; the slope-free / 45°-only split; G10's angle = 3b's one-unit clause; the focal map; the covariance label |
| D07 | **partly C10 in interior form** (surface-anchored agents, floor under an off-surface reference, Lyapunov-type iff anchored) | the restoring sign law (event type forced by the disturbance's sign); the carve band of cycles under Q1 |
| D08 | none; shows pass-1 `model_strict_shrink` is a cessation to the empty configuration | void accounting rule; L3 sign error at onset and cessation; H1 operativity consequence; the one-bit L2 flag |
| D09 | none (the up-set law is the pairwise analogue of C06) | the cross-axiom capacity law, the one-way record test, the sign-only floor |
| D10 | builds on C01 (residual identity; Mahler product left out) and C03 (two-number interface) | the polar drawing, its maximality, the exchange law IRV ≤ 2·gap#, record bracket, κ_ex |
| D11 | the reversal fact is C01's caution (1) and W8 | the encoding is stronger than S51's words; the reversal holds for every CompatFn; fix R-b; uniqueness of the ρ order |

## Cross-cluster links worth keeping in view

- **One figure, many uses.** D01's chart (the base disk minus one segment per content) is the computation rule behind D03's ceilings, D04's Lipschitz laws, D07's per-direction decomposition and D10's polar picture (−P° = D ∖ ⋃Seg_e).
- **The overlap structure of carvings is the common object** of D01 (coupling: whether two carvings overlap), D02 (depth: how many overlap at a place), D05 (turnover: what differs between two coverings) and D10 (κ_ex: isolated versus spread fronts). D02's κ_load and D10's κ_ex measure it with opposite orientation.
- **Coupling is where the drawing rule matters.** D05 shows that hull and shadow agree on decoupled states, so D01's coupling test tells an application which windows are drawing-sensitive.
- **A's level is singular everywhere.** It is the only place ι can reach 1 (D03), the only discontinuity of ι (D04), where the polar drawing fails (D10), and where D11's reversal is sharpest. Rule R-a (D04) would remove it. Its cost: D03's exhaustion criterion and the 3b remark that input opposes output at A's level would become statements about a limit only.
- **Relative departure is the interior's unit** (D04). D11 applies it to compatibility, D03's radial ceiling is written in it, and D06 explains why a unit exists at all (45° = height and departure share a unit).
- **Records and samples.** D02 bounds the interior from below by a sample (with an ε-net sandwich); D10 bounds it from above by twice the recorded gap under the polar drawing; D08 says what a record must show for ι to be read at all (the outermost profile). Together they give a two-sided estimate of a layer never recorded directly.
- **H1 is touched by four clusters, and none decides it.** D03: the interior is never fully carved below A's level (a theorem, not H1). D04: the limit forms split inside/outside unless R-a holds. D07: a returning offset agent excludes 'limit zero'. D08: H1 over every moment hides a 'no void moment' clause.

## Drawing-rule ledger (no rule is selected; §12, S50)

| Property | shadow | hull | polar S# (D10) | ε-offset (D06 contrast only) |
|---|---|---|---|---|
| sample-local, cone ∪ ⋃B(x) (D05) | yes | no | no (its chart figure is a convex hull; clusterer's observation, to check) | — |
| inherits the turnover floor (D05) | yes | no, fails on coupled pairs | not analysed | — |
| equals the shadow on decoupled states (D05) | — | yes (two places argued; induction to check) | not analysed | — |
| exchange law IRV ≤ c·gap (D10) | no (unbounded) | no (unbounded) | yes, c = 2, sharp | — |
| stretch-covariant: 45° does no work in readings (D06) | yes | yes | not analysed | no |
| admissible (A5–A8) | yes | yes (finite states) | only with no expression at A's level | yes |
| nesting | smallest | between | largest drawing that leaves I(σ) unchanged | — |

## Decisions these clusters would put to Will (none is taken here)

- **R-a (D04):** reserve A's level, not only A's point, for A. This makes the inside and outside limit forms of H1 agree and makes the polar drawing admissible. Its cost: expressions at A's level, now allowed, would be excluded.
- **R-b (D11):** rank compatibility by departure along one content's ray only, as S51 words it, instead of across all contents.
- **EC / R-c and ExprFlag (D08):** an unexpressed moment carries no gap and no interior number; H1 is read over expressed moments; one geometric flag is added beside G02.
- **A third drawing candidate (D10):** the polar state space, beside hull and shadow, with a test that separates them. A sorting property (sample-locality, D05) and a covariance label (D06) are offered for every candidate.
- **The reading of stigmergy's 'work' (D02):** a content's shrink or growth event, with 'affects subsequent work' read as a change in another content's leverage.
- **Q1 (D07):** the carve-band lines are conditional on Q1 and do not answer it.
- **The meaning of 45° (D06):** an interpretation is offered (one exchange constant between the material/constitutive scale and the departure scale, acting only at the zero-coincidence). G10's remark stays OPEN unless Will rules.

## Lean status (Wave 1 reports; grep check here)

| File (lean-test/Obelisk/Deep2/) | Clusters | Key proved names (0 sorry) |
|---|---|---|
| P02DynamicsClass.lean | D05, D03 | carved_union, irv_submodular, turnover_triangle, abs_sub_le_turnover, hidden_turnover, rise_ge, fall_ge, join_route_sharp, mirror_relocation; wedge_subset_interior, innerCone_subset_interior, volume_innerCone, irv_le_never_full |
| P04Gauge.lean | D06 | image_stretch_cone, depK_stretch, rayDom_stretch, volume_stretch_image, residual_stretch, transportN_apply, pairK_stretch, surface_opposed_of_gt, dead_zone_of_lt, zero_coincidence_iff |
| P06L2Geometry.lean | D08, D07 | empty_collides_surface, extinction_reads_positive, activation_reads_negative, empty_end_unreadable, positive_needs_survivor, H1_all_moments_forces_expression, H1_all_moments_forces_operative, H1_expressed_consistent, exprFlag_none, triangle, one_bit, V_fiber; reference_floor, rest_keeps_interior_residual, returning_agent_blocks_limit_zero |
| P07Stigmergy.lean | D02, D03 | carvings_disjoint_of_compensate, carved_insert, lev_mono, lev_of_inward; core_subset_exprInterior, volume_core, carved_le_ceiling |

D01, D04, D09, D10 and D11 have no Lean yet. Their targets are named in each cluster's notes.

---

## D01. The opposition chart and the coupling law: the interior is a covering problem on one disk, and two contents interact in it exactly when their directions are closer than the sum of their opposition half-angles

**Members:** P03-poles-a, P01-agents-interior-b, P03-poles-b

### Plain statement (merged)

Seen from A, the accounted interior I(σ) is a cone over one flat figure: the base disk minus one circular segment per content. Each content's segment lies on the side of the axis opposite its direction, and its arc spans an angle ψ on either side of that opposite direction. ψ is the content's opposition half-angle: 0 on the surface, 90° at A's own level, and fixed by relative departure alone. ι is the fraction of the disk the segments cover. Only each content's outermost expression counts, and on a shared direction only the expression with the largest half-angle counts. Two contents carve overlapping parts of the interior exactly when their directions are less than ψ₁ + ψ₂ apart. Equivalently, the straight segment joining them misses the reference cone; equivalently, in Lorentzian form, r₁r₂cosΔθ − s₁s₂ > −L₁L₂. Call such contents coupled. Consequences: (1) Contents on opposite poles of one axis never couple, so their interior residuals add exactly. (2) Contents on adjacent poles couple only when ψ₁ + ψ₂ > 90°. At equal relative departure this means an axis distance greater than √2 times the cone radius at that height. (3) When no two contents couple, ι is an exact sum of one-content terms, one per occupied direction. Near the surface each term is (4√2/(3π))ρ^{3/2} to leading order. (4) With the contents on the four pole directions all inside the √2 band, ι splits into four independent pole terms totalling at most 1 − 2/π ≈ 0.363. (5) A content whose segment lies inside another's is masked: its motions inside the mask change no interior residual.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `s_q := 1 − h_q;  r_q := axisDist q;  u(q) := x_q / s_q  (h_q < 1)` | Depth below A's level, distance from the axis, and the flat chart: each interior place is projected from A onto the base disk D (ADDED names; gnomonic projection). |
| `expression e with h_e < 1: a_e := s_e / r_e = 1/(1 + ρ_e) ∈ (0,1],  ψ_e := arccos a_e,  n_e := (cos θ_e, sin θ_e);  h_e = 1: a_e := 0, ψ_e := π/2` | Rim ratio, opposition half-angle and direction arrow; ρ_e = departure/s_e is the relative departure (ADDED names). |
| `Seg_e := {y ∈ D : ⟨y, n_e⟩ < −a_e}` | The circular segment that e cuts off the disk, on the side opposite its direction. |
| `q ∈ cone, h_q < 1:  q ∈ I(σ) ⟺ u(q) ∉ ⋃_{e ∈ config σ} Seg_e` | Opposition read in the chart: dividing ⟨⟨q,e⟩⟩ < 0 by s_q·r_e gives ⟨u(q), n_e⟩ < −a_e (derived from the ruled pairing). |
| `IRV(σ) = area(⋃_e Seg_e)/3;  ι(σ) = area(⋃_e Seg_e)/π` | The interior residual is a third of the covered area (a cone of height 1 over the figure); ι is the covered fraction of the disk. |
| `area Seg_e = ψ_e − sin ψ_e cos ψ_e;  one content: ι = f(a_e) = (2ψ_e − sin 2ψ_e)/(2π)` | The single-expression law (pass-1 C01 D11/W7), written as a function of the half-angle alone. |
| `Seg_e meets the circle exactly in the arc of half-width ψ_e about θ_e + π, and Seg_e = conv(that arc)` | Antipodal law: a content carves only within ψ_e of its exact opposite; A's axis is never carved. |
| `C_p := cone ∖ I({p});  Couple(p,q) :⟺ vol(C_p ∩ C_q) > 0` | Two places couple when their carvings overlap in volume (ADDED word). |
| `Couple(p,q) ⟺ \|θ_p − θ_q\|_circ < ψ_p + ψ_q` | Coupling law: two segments overlap exactly when their arcs overlap, i.e. when the directions are closer than the sum of the half-angles. |
| `both departing: ¬Couple(p,q) ⟺ [p,q] ∩ cone ≠ ∅ ⟺ r_p r_q cos(θ_p − θ_q) − s_p s_q ≤ −L_p L_q,  L² := r² − s²` | Two equivalent forms: the segment joining the places meets the reference cone (Gordan alternative), and the Lorentzian test (the 45° cone is the light cone of r² − s²). This is the same criterion as P07-stigmergy-dual-a, which sits in D02. |
| `\|θ_p − θ_q\|_circ = π ⇒ ¬Couple(p,q) ⇒ IRV({p,q}) = IRV({p}) + IRV({q})` | Opposite poles never couple, so their residuals add exactly. Two opposite contents at A's level give ½ + ½ = 1. |
| `\|θ_p − θ_q\|_circ = π/2: Couple ⟺ ψ_p + ψ_q > π/2;  equal ρ: Couple ⟺ ρ > √2 − 1 ⟺ r > √2·s` | Adjacent poles couple only past the slant ratio √2 (T15's slant). |
| `no two contents on distinct directions couple ⇒ ι(σ) = Σ_θ f(a*_θ),  a*_θ := min{a_e : e on direction θ}` | Closed form on decoupled states: one term per occupied direction, and only the largest half-angle on each direction counts. |
| `ι(σ) ≤ Σ_e f(a_e), with equality ⟺ no coupled pair` | Coupling is exactly what makes ι sub-additive. |
| `σ on the four pole directions, every ψ ≤ π/4 ⇒ ι(σ) = Σ_poles f(a*_pole) ≤ 4 f(1/√2) = 1 − 2/π` | Four-pole decomposition and its ceiling. |
| `Masked(p\|q) :⟺ C_p ⊆ C_q ⟺ arc_p ⊆ arc_q ⟺ p ∈ Cdir({q});  then p's motions inside the mask leave IRV unchanged` | Masking. One direction is the ruled certificate, the other is the bipolar theorem (P07-a, P01-b b8). |
| `G ⊆ H (nested agents) ⇒ carved(X_G) ⊆ carved(X_H)` | Nesting orders carvings (ruled antitonicity of the dual interior). |
| `ρ ≪ 1: f(a) = (4√2/(3π))·ρ^{3/2}·(1 + O(ρ)),  ψ ≈ √(2ρ)` | Near the surface the carve grows as the 3/2 power of relative departure and the half-angle as its square root (coefficient from pass-1 C01). So near-surface contents in different directions decouple. |

### How the members combine, duplicates, pass-1 flags, cautions, falsifiers carried

**HOW THE MEMBERS COMBINE.** P03-a supplies the chart: the interior is a cone from A over one flat figure. P01-b supplies the multi-expression closed form, the overlap criterion, antipodal additivity and masking. P03-b supplies the pole consequences: opposite poles are independent, adjacent poles couple only past √2, and states on the four poles decompose into four pole terms. Merged, these give one computation rule for the ruled interior, with the coupling relation as its only source of interaction.

**DUPLICATES.** The coupling criterion was found three times: P01-b (b4), P03-b (Couple), and P07-stigmergy-dual-a (Lorentz test κ ≤ −LL′, with interaction range θ*(ρ) = 2·arccos(1/(1+ρ)) = 2ψ at equal height and ρ). They are one criterion: with a = s/r = cos ψ, κ ≤ −LL′ reads cos Δθ ≤ cos(ψ₁ + ψ₂). P07-a stays in D02, where its leverage theorems live. Wave 3 should prove the criterion once (Lean target carve_overlap_iff / indep_iff_lorentz) and share it. The disk form used by P02-dynamics-class-b and the rim-ratio chart of P05-measurement-a are this chart (D04). P09-four-layers-a's polar picture is its polar partner (D10): the interior figure D ∖ ⋃Seg_e equals −P°, the reflected polar of P = conv(D ∪ {u_e}), because ⟨y, u_e⟩ ≤ 1 ⟺ ⟨y, n_e⟩ ≤ a_e (clusterer's check). P03-a's ceiling and exhaustion lines (ι = 1 iff the A-level directions surround the axis; ι ≤ 1 − a_min²) are moved to D03, where two other lenses found them as well.

**PASS-1 FLAGS (CANON 3c).** The single-expression law (line 6) and the 3/2 onset (last line) repeat pass-1 C01 (D11, W7, coefficient ≈ 0.600). 'Only directions from A matter', the cone form of the chart, is pass-1 W5. These are inputs, not new results. New for the theory: the multi-content chart, the coupling law, decoupled additivity and its closed form, masking, the √2 cross-axis threshold and the four-pole decomposition.

**CAUTIONS.** The method is classical (Gordan/Farkas, circular arcs, inclusion–exclusion). The claim rests on the pole consequences, which need S49's placement, G10's cone and the ruled pairing together. The four-pole decomposition is a scenario (contents exactly on the pole directions), not a claim that content concentrates at poles. The √2 threshold is a characterization of 45° that depends on the pairing, so it does not close the 45° question (3b).

**FALSIFIERS CARRIED.** Model-level Monte Carlo agreement was reported: 0.0606/0.0607, 0.256/0.257, 0.365/0.363, and zero overlap at ψ₁ + ψ₂ = 90°. HY-P03a (antipodal transfer): outward motion at one pole degrades only the opposite side of the interior. It can be checked in mapped feed-forward machines with declared input and output poles, or in cells with declared uptake and secretion poles. HY-P03b: cross-axis interference appears only beyond the √2 band. It can be checked in mapped modular networks and in ecosystems with declared poles. HY-b: any estimator of ι shows exact additivity for antipodal agents and the 3/2 near-surface exponent.

**NEAREST PRIOR WORK:** the polar of a finitely generated cone; gnomonic projection; Archimedes' segment area; Gordan/Farkas; self-duality of the Lorentz cone; coverage functions and inclusion–exclusion; visibility cones.

**LEAN:** nothing proved yet. Targets: exprInterior_chart, carve_disjoint_iff, irv_antipodal, irv_four_poles (P03), and irv_add_of_opposed via carve_contralateral (P01-b).

### Open items served

- the interior and its residual (exact computation rule, composition, masking)
- measurement (ι from two numbers per content; the 3/2 scaling any estimator must reproduce)
- meaning of the 45° angles (a pairing-dependent √2 characterization only; stays open)
- the quarter-turn pole spacing (S49's 'a placement, not a claim of independence' gets computable content)
- internal motion (masked motion that changes no interior residual)

### ADDED assumptions

- ADDED names: flat chart u, rim ratio a, opposition half-angle ψ, segment Seg_e, couple, masked, separated, direction band
- ADDED: finitely many expressions per state, for the closed forms
- ADDED flag: expressions at A's own level (h = 1, axisDist > 0) are admitted with ψ = 90°; A7 and A13 allow them, and several results depend on it
- ADDED scenario restriction for the four-pole decomposition: contents sit exactly on the four pole directions
- ADDED: an agent's direction band is the set of its contents' ray directions, constant across moments by A10

### Rulings touched

- CANON 3b ruled interior (used; ι stays out of L3, V and the State Law)
- G29/S49 pole placement (given a computable consequence; no independence claim)
- G10/S49 and T15 (the √2 slant reappears; the meaning of 45° stays OPEN)
- A10 across moments (outermost expression per content)
- A13 and S49 review item 3 (on or beyond the surface, never the apex)
- S48 nesting (carvings ordered by nesting)
- §2 'no additional modeled interior' (respected: nothing is placed inside the cone)

---

## D02. The opposition depth field: stigmergy through the interior (leverage, locality, sign law, release order) and what a sample of contents can certify

**Members:** P07-stigmergy-dual-a, P07-stigmergy-dual-b, P05-measurement-b

### Plain statement (merged)

Give each interior place a depth: the total weight of the contents that oppose it (with unit weights, their number). This depth field is one object with several faces. (1) Its support is the carved region, so ι is the share of the cone with positive depth. (2) Its mean over the cone, the load share, is a plain sum of one-content carves and lies in [0, ½] per unit weight. (3) Its depth-1 part belongs to single contents. A content's leverage is the residual that content alone holds, which is exactly what its ceasing would release. The depth ≥ 2 part is held residual, which no single content's event can release. Through this field, one content's events affect another's later events only when the two are coupled (D01) inside the interior the rest leaves. Then others moving in or ceasing never lower a content's leverage, and others moving out or appearing never raise it. This is stigmergy in the theory's own terms, with no drawing rule and no driving law. Carving crowds: a new content carves less where others have already carved. Release cooperates: a content frees more after coupled contents have released. A window in which a set J of contents shrinks and none grows releases only places all of whose carvers lie in J. When contents cease one per window, the total release is fixed but its distribution depends on the order, and the order effect is exactly the coupled overlap. Samples split the field. A sample of contents bounds ι only from below, with worst-case error 1. But it estimates the load share without bias, at a rate independent of system size, and a random sample of size O((1/ε) log(1/ε)) carves every place of depth at least ε of the total weight. Combined: the residual a sample cannot certify (depth below ε) is the same residual that a light set of contents (total weight below ε) can release on its own.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `C_c := cone ∖ I({outermost place of c in σ});  w_c ≥ 0 declared weights;  W := Σ_c w_c` | Each content's carving. Weights are fixed through an invocation; unit weights are allowed; weights are not L2 (ADDED). |
| `m_σ(q) := Σ_c w_c · 1[q ∈ C_c]` | The opposition depth: P07-b's count with unit weights, P05-b's opposition load ω in general. |
| `{q ∈ cone : m_σ(q) > 0} = cone ∖ I(σ);  ι(σ) = vol{m_σ > 0}/(π/3)` | Positive depth is exactly the carved region. |
| `Λ(σ) := (3/π)∫_cone m_σ = Σ_c w_c f(a_c);  0 ≤ Λ/W ≤ ½;  Λ/W = ½ ⟺ all weight at A's level;  Λ = 0 ⟺ every weighted content on the surface` | Load share: linear in contents, with its range fixed by the ruled one-expression bound ½. |
| `Λ/W ≤ ι;  ι_ε := vol{m_σ ≥ εW}/(π/3) ≤ Λ/(εW);  ∫₀¹ ι_ε dε = Λ/W;  κ_load := Λ/(W·ι) ∈ [0,1]` | Comparison, Markov and layer-cake. κ_load measures how much the carvings overlap (ADDED name; renamed from P05-b's κ to avoid a clash with D10's κ). |
| `lev(c; σ) := vol(C_c ∩ I(σ∖c));  IRV(σ) = IRV(σ∖c) + lev(c; σ)` | Leverage: what c alone holds. The screening identity: c acts on the shared residual only through the rest's interior (Lean carved_insert). |
| `Held(σ) := vol{m_σ ≥ 2} (unit weights) = IRV(σ) − Σ_c lev(c; σ)` | Held residual: what no single content's event can release (derived identity). |
| `I(R₀) ⊆ I(R₁) ⇒ lev(c; R₀) ≤ lev(c; R₁);  RayDom d d′ ⇒ lev(c; insert d′ R) ≤ lev(c; insert d R)` | Sign law: others moving in or ceasing never lower c's leverage; others moving out or appearing never raise it (Lean lev_mono, lev_of_inward). |
| `vol(C_c ∩ C_d ∩ I(R)) = 0 = vol(C_c ∩ C_d′ ∩ I(R)) ⇒ lev(c; insert d R) = lev(c; insert d′ R)` | Locality: a move of d from d to d′ changes c's leverage only if c couples with d's old or new place inside the rest's interior (target lev_unchanged_of_uncoupled). |
| `μ_σ(p) := IRV(σ ∪ {p}) − IRV(σ);  σ ⊆ σ′ ⇒ μ_σ′(p) ≤ μ_σ(p);  S ⊆ T ⊆ N∖{c} ⇒ lev(c; N∖S) ≤ lev(c; N∖T)` | Crowding and cooperation: coverage submodularity, the same fact as D05's irv_submodular (target release_supermodular). |
| `shrink set J, no growth event in W:  IRV(t′) − IRV(t) ≤ vol{q : ∅ ≠ carvers_t′(q) ⊆ J}` | Window release bound: a window frees only places all of whose carvers shrank in it (from the ruled two-routes law, pointwise). |
| `one content ceases per window:  Σ_k release_k = IRV(σ₀) − IRV(σ_n) for every order;  release_c(after d) − release_c(before d) = vol(C_c ∩ C_d ∩ I(still carving))` | Order law: the total is fixed, the shares depend on order, and the order effect is the coupled overlap. |
| `S ⊆ σ ⇒ ι(S) ≤ ι(σ);  sup over states σ and proper samples S of ι(σ) − ι(S) = 1` | No sampling law for ι: two unsampled opposite contents at A's level carve the whole cone. |
| `m independent draws with probabilities w_c/W:  E L̂ = Λ/W,  P(\|L̂ − Λ/W\| ≥ t) ≤ 2·exp(−8mt²)` | Unbiased estimate of the load share, independent of system size (Hoeffding on [0, ½]). |
| `the ranges {c : Opp(q, place c)} have VC dimension ≤ 3 ⇒ m = O((1/ε)(log(1/ε) + log(1/η))) draws give ι_ε(σ) ≤ ι(sample) ≤ ι(σ) with probability ≥ 1 − η` | Sample sandwich at every depth level ε (ε-net). |
| `J with Σ_{c ∈ J} w_c < εW ⇒ every place J alone can release lies in {0 < m_σ < εW}` | Combined (the clusterer's composition of the window release bound and the sample sandwich, to be checked in Wave 3): the shallow region a sample does not certify is exactly where a light set of contents can release residual on its own. |
| `fixed weights ⇒ each ι_ε and Λ rises only by appearance or outward motion, and falls only by ceasing or inward motion` | Spectral two-routes law (from ruled ray dominance). |

### How the members combine, duplicates, pass-1 flags, cautions, falsifiers carried

**HOW THE MEMBERS COMBINE.** P07-a and P07-b read stigmergy ('work changes a shared object or environment, and that change affects subsequent work', S34/S37) inside the ruled interior. 'Work' is a content's shrink or growth event; 'affects subsequent work' means changing another content's leverage. Both readings are ADDED accounting readings, not a law of motion. P05-b grades the interior by an opposition load. With unit weights that load is P07-b's depth, so the two lenses built the same field. Merged, one field carries stigmergy (leverage is the depth-1 part, held residual the depth ≥ 2 part, plus the release bound and the order law), measurement (the sampling theorems) and a companion invariant (κ_load). The composite line on light sets is the new link between them: the region a sample cannot certify and the region a light set of contents can release coincide.

**DUPLICATES AND LINKS.** P07-a's coupling test (Lorentz form, θ*(ρ)) is D01's coupling law, found three times and proved once there. P07-b's crowding and cooperation are coverage submodularity, the same fact as D05's irv_submodular; it is proved in P02DynamicsClass.lean and follows from lev_mono in P07Stigmergy.lean. P07-c's silencing moved to D03.

**NAME COLLISIONS.** P05-b's κ (load/ι; near 1 means coherent overlap) and P09-c's κ (IRV/gap#; near 2 means isolated) both measure carve overlap, with opposite orientation. They are renamed κ_load here and κ_ex in D10. The Λ here (load share) differs from P01-c's carve offset Λ and from pass-1 C13's offset Λ; Wave 3 should rename one of them.

**PASS-1 FLAGS.** This is not a repeat. Pass-1 C07 (shared medium, ratchet) and C08 (stigmergy as non-modular cost) worked in the drawn exterior and needed a drawing rule or a work law; this cluster needs neither. C07's 'buried expressions are silent' has its interior analogue in D03 (silencing), not here. Crowding is a standard coverage fact and is stated as such.

**CAUTIONS.** The reading of 'work' is ADDED and must not be presented as the theory's stigmergy. ι, Λ, ι_ε and κ_load are companion quantities: never readings, never compatibility (3b). Weights are declared by the application and are not L2 (S19, S44, S48).

**FALSIFIERS CARRIED.** HY-P07a: lagged co-movement of departures concentrates on pairs coupled through the interior, and its angular range widens with relative departure. Systems: molecular species against a reference profile, multi-robot construction toward a target form, coupled-oscillator arrays. HY-P07b: depth-k residual is released in fewer windows than the independent-maximum prediction when contents coordinate through the medium. Systems: collective construction or repair, network or community relaxation after a pulse. HY-P05b: common-mode disturbances give κ_load near 1, and independent local disturbances of the same total size give κ_load well below 1. Systems: probe arrays in a fluid column, coupled-oscillator lattices. Design check: sub-sample estimates of Λ/W must converge at rate 1/√m.

**NEAREST PRIOR WORK:** Gordan/Farkas; coverage submodularity (Nemhauser–Wolsey–Fisher 1978; Fujishige); supermodular games (Topkis 1979); Shapley values; the Funk hemispherical transform; angular halfspace depth (Small 1987; Liu–Singh 1992); Hoeffding 1963; VC dimension and ε-nets (Haussler–Welzl 1987); the stigmergy literature (Grassé 1959; Theraulaz–Bonabeau 1999; Heylighen 2016).

**LEAN:** P07Stigmergy.lean (carvings_disjoint_of_compensate, carved_insert, lev_mono, lev_of_inward; 0 sorry). Targets: lev_unchanged_of_uncoupled, release_supermodular, loadShare_eq_sum.

### Open items served

- stigmergy (locality and sign law for leverage, release bound, order law)
- the interior and its residual (depth field, held residual, load share)
- measurement (first sampling theorems for the interior; what a part can and cannot certify, S33/S35)
- internal motion (the order of releases and changes in overlap leave totals unchanged)

### ADDED assumptions

- ADDED reading: 'work' = a content's shrink or growth event between two records; 'affects subsequent work' = changes another content's leverage (accounting reading, not a law of motion)
- ADDED names: carving, depth, load share Λ, load spectrum ι_ε, κ_load, leverage, held residual, release, marginal carving, coupled/independent/masked
- ADDED: content weights w_c declared by the application, fixed through an invocation (uniform allowed); not L2
- ADDED: finitely many expressions per state
- ADDED, for the order law only: in each window nothing else changes
- ADDED, for the sampling theorems only: independent draws with known probabilities, as a declared design
- Flagged as in pass 1: content identity across records

### Rulings touched

- S34/S37 stigmergy wording (served, not changed)
- CANON 3b (core only; ι and Λ never readings, never compatibility)
- S27 (no driving law; no order of events predicted)
- S19/S44/S48 (weights are not L2; L2 is never computed from them)
- §8/S33/S35 (sampling expressions from part of a system)
- S41 (A only as the origin of directions)
- A10 across moments

---

## D03. Ceilings of the interior: a protected core and a protected wedge, full carving only at A's level, and silencing by a surrounding ring

**Members:** P02-dynamics-class-c, P07-stigmergy-dual-c

### Plain statement (merged)

However the contents move, two parts of the cone are never carved. The protected core: if no content's relative departure exceeds ρ_max, the inner cone under A with slope 1/(1 + ρ_max) is never carved. So ι ≤ 1 − 1/(1 + ρ_max)², which is ¾ at ρ_max = 1 and about 2ρ_max when ρ_max is small. The bound is tight: rings of contents around the axis approach it. The protected wedge: places within a right angle of every departing content's direction are never carved. If those directions fit in an arc of angle Θ ≤ π, the wedge has angle π − Θ and ι ≤ (π + Θ)/(2π). So contents lying within one quarter-turn between adjacent poles never carve more than ¾ of the interior; approaching full carving needs opposed directions. Full carving happens only at A's own level. For finitely many expressions, ι = 1 exactly when the expressions at A's level have directions that fit in no open half-turn; the minimal case is one opposed pair at A's level, such as input and output there. With nothing at A's level the interior is never fully carved. Once a ring of contents surrounds the axis at relative departure ρ, any later content with relative departure at most ρ carves nothing new: it is silenced. The protected wedge depends only on which directions are departing. So every law that only moves contents along their rays, with no appearance, no ceasing and no crossing of the surface, leaves the wedge unchanged.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `K ≥ 1,  ∀ p ∈ X: p.2 ≤ 1 ∧ ‖p.1‖ ≤ K(1 − p.2)  ⇒  core K := {q : 0 ≤ h_q ≤ 1, ‖x_q‖ ≤ s_q/K} ⊆ I(X)` | Protected core: nothing whose slope from A is at most K opposes the inner cone of slope 1/K (Lean core_subset_exprInterior in P07Stigmergy.lean; the same lemma is innerCone_subset_interior in P02DynamicsClass.lean, with ρ = 1/K). |
| `vol(core K) = π/(3K²);  IRV(X) ≤ (1 − 1/K²)·π/3` | Its volume and the ceiling (Lean volume_core, carved_le_ceiling; volume_innerCone, irv_le_never_full). |
| `K = 1 + ρ_max:  ι(X) ≤ 1 − 1/(1 + ρ_max)² = 1 − a_min²` | Radial ceiling in relative departure (the real-number assembly iotaE_le_ceiling remains to be done). |
| `sup{ι(X) : X finite, ρ_max(X) ≤ ρ} = 1 − 1/(1 + ρ)²` | The ceiling is tight, via rings around the axis (derived; Monte Carlo 0.751 against 0.750 at ρ = 1). |
| `q ∈ cone ∧ ∀ p ∈ X, ⟨x_q, x_p⟩ ≥ 0 ⇒ q ∈ I(X)` | Protected wedge, set form (Lean wedge_subset_interior). |
| `D(σ) := {θ_c : δ_c > 0};  Θ(σ) := length of the shortest closed arc containing D(σ);  Θ ≤ π ⇒ ι(σ) ≤ (π + Θ)/(2π)` | Angular ceiling, derived from the wedge's volume share (the cone-sector volume is not in Lean). |
| `D(σ) inside one quarter-turn between adjacent poles ⇒ ι(σ) ≤ ¾` | Pole form: contents between adjacent poles never carve more than three quarters. |
| `X finite:  ι(X) = 1 ⟺ {x_p : p ∈ X, h_p = 1} lies in no open half-plane` | Exhaustion happens only at A's level (Gordan). Found by P02-c, P07-c and P03-poles-a. |
| `X finite, ∀ p ∈ X, h_p < 1 ⇒ ι(X) < 1` | Never fully carved below A's level. |
| `Cdir(X) ⊇ roundCone(1 + ρ) ∧ ρ(p) ≤ ρ ⇒ IRV(X ∪ {p}) = IRV(X)` | Silencing: a corollary of the ruled certificate (no new direction at A means no IRV growth). |
| `no appearance, no ceasing and no crossing of δ = 0 on W ⇒ D(σ_t) and the protected wedge are constant on W` | Conserved by every motion-only law (A10 fixes directions). |
| `target: ι ≤ ι_max(ρ_max, Θ) := (1/π)·area{y ∈ D : ∃ n in an arc of length Θ with ⟨y, n⟩ < −1/(1 + ρ_max)}` | Joint sharp ceiling in both quantities (clusterer's target). The radial ceiling (Θ ≥ π) and the angular ceiling (ρ_max → ∞) are its special cases. |

### How the members combine, duplicates, pass-1 flags, cautions, falsifiers carried

**HOW THE MEMBERS COMBINE.** P02-c and P07-c proved the same protected-core theorem independently in Lean (innerCone ρ = core (1/ρ)). P02-c adds the angular side: the wedge, the Θ-ceiling and the conserved wedge. P07-c adds tightness and silencing. Together they give two independent ceilings: a radial one, set by the most departed content, and an angular one, set by the spread of departing directions. The joint target (last line) contains both. The exhaustion criterion was found three times (P02-c, P07-c, P03-poles-a) and appears once more as an example in P10-critic-a: two opposite contents at A's level give ι = 1 at any departure.

**THE PAIRING WITH H1.** On the gap side the theory has H1 as a hypothesis ('never zero'). On the interior side it now has a theorem: never fully carved below A's level. These are different statements, and neither implies H1.

**PASS-1 FLAGS.** Silencing (the Cdir line) is a corollary of the ruled certificate (pass-1 C06/W11) and is the interior form of pass-1 C07's 'buried expressions are silent': not new. The conserved wedge overlaps pass-1 C14's half-plane lemma (no turning past a half-plane without turnover): partly a repeat. The ruled one-expression bound ι ≤ ½ (pass-1 C01) is the case Θ = 0 of the angular ceiling. New: the radial ceiling with its tightness, the angular ceiling, the exhaustion criterion located at A's level, and the consequence for the quarter-turn (¾).

**CAUTIONS.** The geometry is elementary (polar cones, positive spanning, Gordan); the claim is about this residual and this pole placement. Tightness and the wedge's volume share are derived, not in Lean.

**FALSIFIERS CARRIED.** Data consistency: records that report places together with ι above the radial or angular ceiling are inconsistent. HY-P02c: when the departing expressions stay within one quadrant, ι stays ≤ ¾, and every change of the wedge coincides with a recorded appearance, ceasing or surface crossing. HY-P07c: near the ceiling the share of new expressions that carve anything falls to zero, and further growth needs a higher ρ_max or a release. Systems with ι near 1 should show expressions at or near A's level in opposed directions. Systems: regulatory networks whose constitutive-level components carry declared directions; molecular populations against a reference profile.

**NEAREST PRIOR WORK:** polar cones of direction sets; the dual of a round cone (Research.lean dual_roundCone); Gordan; Davis 1954 on positive spanning; spherical cap coverings.

**LEAN:** proved in two files (0 sorry). Targets: iotaE_le_ceiling, iota_le_spread.

### Open items served

- the interior and its residual (capacity laws; exact criterion for ι = 1)
- governing dynamics (reachability limits for subclasses of laws; a quantity conserved by motion-only laws)
- stigmergy (silencing by earlier contents)
- H1 discussion (the dual question 'is ι ever 1' answered exactly)
- internal motion (the interior's angular structure changes only through turnover or surface crossings)
- meaning of the quarter-turn pole spacing (adjacent poles ¾, opposed poles 1)

### ADDED assumptions

- ADDED names: protected core (inner cone), protected wedge, D(σ), Θ(σ), radial and angular ceiling, silencing, motion-only subclass
- ADDED: finitely many expressions per state, for tightness and the exhaustion criterion
- ADDED: bounded reach (finite axis distance), for the strict never-full form
- Derived, not in Lean: the wedge's volume share (π − Θ)/(2π), from rotational symmetry
- ADDED interpretation: reading the certificate corollary as 'silencing'

### Rulings touched

- CANON 3b (bounds on ι only; the ruled ½ bound recovered at Θ = 0)
- CANON 3b remark that at A's own level input opposes output (the exhaustion criterion shows such pairs are exactly what saturates)
- S49 pole placement (an interior consequence of angular separation; no independence claim)
- S49 review item 3 (A's level means h = 1 off the axis, never the apex)
- A10 across moments (conservation)
- G25/S50 (H1 untouched; the never-full theorem concerns the interior)
- S27 (no law selected)

---

## D04. Relative departure is the interior's unit of closeness: sharp Lipschitz laws, the singular level at A, and where H1's limit forms split (proposed rule R-a)

**Members:** P02-dynamics-class-b, P05-measurement-a, P10-critic-a

### Plain statement (merged)

The theory has two natural measures of closeness to the surface. Departure is measured from the axis. Relative departure ρ is departure divided by the cone's radius at that height; equivalently, the excess of the angle at A over 45°. The gap follows departure; the interior follows relative departure. Pulling every expression toward A along its line through A shrinks every departure and the gap, but leaves the interior exactly unchanged. ι is regular in ρ with sharp constants. Summed over contents, |Δι| ≤ K·Σ|Δρ_c| with K = 4/(3√3π) ≈ 0.245, attained by one content near ρ* = √(3/2) − 1 ≈ 0.22. Uniformly, a move of at most s in every content's rim ratio and direction changes ι by at most 2s, whatever the number of contents. This makes the two-routes law quantitative: between two records, ι rises by at most twice the largest outward move of a persisting content, plus what newly appeared contents carve alone; falls are bounded the same way. In true departure, a unit move at height h counts 1/(1 − h) times as much. So the only true singularity is A's own level. A content there carves exactly half the interior at any departure. Near A, an error ε in the assigned height at axis distance r changes ι by about (2/π)ε/r, while departure errors never trigger the singularity. Hence the interior and the gap tend to zero together only away from A's level. Two opposite contents at A's level give ι = 1 at any departure, and a ring crowding toward A keeps ι near 0.586 while all departures go to zero. Proposed rule R-a: A's level, not only A's point, is reserved for A (every content ray has height below 1). Under R-a, with a fixed finite set of contents, ι ≤ 2·δ_max/(1 − h_top). Then the inside and outside forms of every H1 encoding (never zero, liminf zero, limit zero) coincide. Without R-a only 'never zero' does.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `δ := r − s;  ρ := δ/s (h < 1);  a := 1/(1 + ρ) = s/r` | Departure (D2), relative departure and rim ratio. ρ = tan(angle at A) − 1 (ADDED names). |
| `τ_t := towardA t:  fromA(τ_t p) = t·fromA(p);  I(τ_t[σ]) = I(σ);  δ(τ_t p) = t·δ(p);  ρ(τ_t p) = ρ(p),  t ∈ (0,1]` | Pulling toward A leaves the interior unchanged and scales departure (homogeneity of the pairing; pass-1 W5). |
| `X finite in the slab, δ ≤ D on X ⇒ gap_hull(X) ≤ π·D·(1 + D);  gap_shadow ≤ gap_hull` | The gap is controlled by plain departure (departure is convex). |
| `F(ρ_max) ≤ ι(σ) ≤ 1 − 1/(1 + ρ_max)² ≤ 2ρ_max,  F(ρ) := f(1/(1 + ρ))` | ι is pinched by the largest relative departure; the upper half is D03's radial ceiling. |
| `∂ι/∂ρ_c = (1/π)·ℓ_c^exp·a_c²  a.e.,  ℓ_c^exp ≤ 2√(1 − a_c²)` | Rate form: the exposed chord length of c's segment times a². Needs differentiable departures, which S46 leaves to the application. |
| `K := max_a (2/π)·a²·√(1 − a²) = 4/(3√3π);  all h_c < 1 ⇒ \|ι(σ′) − ι(σ)\| ≤ K·Σ_c \|ρ_c(σ′) − ρ_c(σ)\|` | Summed Lipschitz law, sharp at a² = 2/3, ρ* = √(3/2) − 1. Absent content counts as ρ = 0. |
| `‖χ(e) − χ(e′)‖ := \|a_e − a_e′\| + 2\|sin((θ_e − θ_e′)/2)\|;  σ ≈_s σ′ ⇒ \|ι(σ) − ι(σ′)\| ≤ 2s` | Uniform Lipschitz law in the chart (a convex figure in the disk has perimeter ≤ 2π). Sharp for dense rings at a → 1; independent of the number of contents. |
| `ι(σ_t) − ι(σ_t′) ≤ 2·max_{c persisting}(a_c(t′) − a_c(t))₊ + Σ_{c appeared} f(a_c(t));  falls: the mirror form with inward moves and ceased contents` | Quantitative two-routes law. It reduces to the ruled sign law when the moves are zero. |
| `h_c = 1 ⇒ a_c = 0 and c carves a half-disk for every δ_c > 0;  height error ε at axis distance r:  Δι = (2/π)·ε/r + O((ε/r)²)` | The singular set is A's own level. Near A only height errors matter, at rate 1/r (answers pass-1 C01-attack H4). |
| `under A10: \|Δa_c\| ≤ \|Δρ_c\| ≤ \|Δδ_c\|/s_c` | Departure moves never trigger the singularity; the leverage of true departure is 1/(1 − h). |
| `Σ_c ∫_W \|dρ_c\| ≥ τ(W)/K,  τ := T/(π/3)` | Minimum motion: with D05's turnover T, every admissible history moves its contents at least this far along their rays. This is a distance, not work. |
| `two expressions at h = 1 in opposite directions, any axis distances > 0: ι = 1;  a 3-ring at height 1 − δ, axis distance 2δ: ι ≈ 0.586 as δ → 0` | Without R-a the interior need not vanish when departures do. |
| `R-a (ADDED rule): every content ray has height < 1` | A's level is reserved for A. This widens S49 review item 3 from the apex point to the apex level. |
| `R-a, fixed finite content set, h_top := max ray height < 1:  ι_s ≤ 2·δ_max,s/(1 − h_top);  ι_s → 0 ⟺ δ_max,s → 0 ⟺ gap_hull,s → 0` | Under R-a the inside and outside limit forms of every H1 encoding coincide, with an explicit rate. |

### How the members combine, duplicates, pass-1 flags, cautions, falsifiers carried

**HOW THE MEMBERS COMBINE.** P02-b and P05-a independently answered pass-1's open attack point (C01-attack H4: ι has no continuity bound near A). They give two complementary sharp Lipschitz laws: P02-b in summed form with the universal constant 4/(3√3π), and P05-a in a uniform max form with constant 2, independent of the number of contents, plus the place-error law. Both locate the only singularity at A's own level. P10-a supplies the reason ι is scale-free toward A (contraction invariance), the pinch by ρ_max, and the consequence for H1's limit encodings, with rule R-a as the cure. Merged into one statement: relative departure is the interior's unit; the interior is regular in it everywhere except A's level; and the theory must decide whether contents may sit at A's level.

**DUPLICATES AND LINKS.** The disk form used by P02-b and P05-a is D01's chart. The upper half of P10-a's pinch is D03's radial ceiling (1 − 1/(1+ρ)² ≈ 2ρ). P02-b's minimum-motion line uses D05's turnover. D11 applies the same unit to compatibility.

**PASS-1 FLAGS.** Contraction invariance and 'only directions from A matter' are pass-1 W5 and exprInterior_ray (known; an input here). The 3/2 onset is pass-1 C01. H1 encodings were discussed in pass-1 C10 (H1-full) and W16 (where 'never zero' already coincides). New: the sharp constants, the quantitative two-routes law, the height-error law, the identification of A's level as the unique singular set, and the inside/outside split of H1's limit forms, with R-a.

**CAUTIONS.** Once the disk form is granted, the Lipschitz laws are calculus; their value lies in what they settle (H4) and in the universal constant. R-a is a rule change: S49 review item 3 reserves only the apex point. It needs Will's yes and it has a cost. Expressions at A's level are currently allowed, and some results live there: D03's exhaustion criterion, and the 3b remark that input opposes output at A's level. Relative departure must never be called compatibility (A12, 3b; see D11).

**FALSIFIERS CARRIED.** HY-P02b: the variance of ι is dominated by contents at high height and by contents near ρ* ≈ 0.22, while surface contents contribute almost nothing. Systems: spectral components with frequency as the ray and amplitude as departure; species abundances with a declared trophic height. Consistency check: |Δι| > K·Σ|Δρ| exposes an A10 violation. P05-a's theorem-backed check: in a window with only outward moves bounded by m, a rise of ι above 2m refutes the records. P05-a's hypothesis: record-to-record jitter of ι concentrates on small axis distances and falls as 1/r. Systems: probe arrays in a stratified column, vibrating plates. HY-P10a: systems approach their reference uniformly in relative departure. It is refuted by ≥ 50 records in which δ_max → 0 while ρ_max stays above some c > 0 (self-similar contraction toward A). Systems: needle-tip crystal growth, stratified columns whose top layers map near A.

**NEAREST PRIOR WORK:** circular-segment area; Reynolds transport and moving-boundary derivatives of union areas; the Lipschitz property of coverage functions; inner parallel bodies and the Steiner, Bonnesen and Cauchy perimeter inequalities; degree-0 homogeneity of solid angles; Hausdorff continuity of convex hulls.

**LEAN:** nothing proved. Targets: iota_lipschitz_rel, iota_growth_bound, contraction_split, Alevel_pair.

### Open items served

- the interior and its residual (regularity, limit behaviour, the unique singular set)
- measurement (the principled resolution scale; a precision certificate for ι; the pass-1 near-A caveat closed)
- governing dynamics (a speed limit and a minimum-motion bound for every law, no law selected)
- H1 encodings (when the inside and outside limit forms agree; rule R-a)
- meaning of the 45° angles (data point only: the maximal response sits at tan = √(3/2), about 50.8° at A)

### ADDED assumptions

- ADDED names: relative departure ρ, rim ratio a, chart χ and its metric, constant K, m_out/m_in, contraction τ_t
- ADDED convention: absent content counts as ρ = 0
- ADDED restriction h_c < 1 for the Lipschitz forms (at h = 1 one expression carves exactly a half-disk)
- ADDED regularity (differentiable departures) for the rate form only
- ADDED: finitely many contents, or countably many with summable motion
- ADDED: hull or shadow candidate drawing, the same at every moment (gap lines only)
- ADDED, corollary only: application-declared precisions ε, α and a minimum axis distance r
- ADDED rule R-a: every content ray has height < 1 (a rule change)
- ADDED: a fixed finite content set across a run (for the rate)

### Rulings touched

- CANON 3b (ι not a reading; answers pass-1 attack H4)
- S49 review item 3 / A13 (R-a would widen the reservation from the apex point to the apex level)
- G18/S49 (height a true scale; the leverage 1/(1 − h) is read off it)
- S49 (departure a true scale; ρ is a derived ratio, not a new scale or axis)
- A10 across moments
- G25/S50, T17 (H1 encodings pending; none chosen)
- S46 (continuous or step moments)
- §5/S30 (minimum motion is ray distance, not work or energy)
- S41 (A only as the centre of τ_t)

---

## D05. Carving is a coverage: the turnover distance, the part-to-whole law, and the only place where the hull and shadow drawings part ways (coupled pairs)

**Members:** P02-dynamics-class-a, P05-measurement-c, P03-poles-c

### Plain statement (merged)

The part of the cone carved by a set of places is the union of the parts each place carves. Three consequences follow, and they line up. First, turnover. Superpose two records: the turnover T between them is the volume carved in one record but not the other. T is a distance and bounds the net change of the interior residual. It is also a sharp floor on activity. Any history between the two records that runs through single-content events (pure steps, which A10 makes the natural histories) changes the interior residual by a total of at least T, whatever the governing dynamics. Zero net change can carry positive T, for example content ceasing in one direction while equal content appears in the opposite direction. Second, the part-to-whole law. The interior is sample-local: the carving of a union is the union of the carvings. So if the rest of a system holds still and a part only grows (or only shrinks), the whole changes the same way and by no more than the part. A drawing rule for the state space is sample-local exactly when it is the cone plus one region per place; the shadow candidate is, the hull is not. Third, where the two drawing candidates differ. On states where no two contents couple (D01), the hull drawing equals the shadow drawing, so every rule between them gives the same gap and the same L3. Differences arise only through coupled pairs, and so do the hull's unbounded part-to-whole amplification and its failure to inherit the turnover floor. Pole labels never enter any reading built from the ruled objects or from a drawing rule that turns with the state.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `carved X := cone ∖ I(X);  I(X ∪ Y) = I(X) ∩ I(Y);  carved(X ∪ Y) = carved X ∪ carved Y` | The interior is a coverage, union-additive with no drawing rule (Lean exprInterior_union, carved_union). |
| `irv(X ∪ Y) + irv(X ∩ Y) ≤ irv X + irv Y` | Submodular (Lean irv_submodular). |
| `T(X,Y) := 2·irv(X ∪ Y) − irv X − irv Y = vol(carved X Δ carved Y)` | Turnover. The second form is the clusterer's identity from the first line: T is the symmetric-difference volume of the two carvings. |
| `T ≥ 0;  T(X,X) = 0;  T(X,Y) = T(Y,X);  T(X,Z) ≤ T(X,Y) + T(Y,Z);  \|irv Y − irv X\| ≤ T;  X ⊆ Y ⇒ T = irv Y − irv X` | A pseudometric that bounds the net change and equals it on nested states (Lean turnover_triangle, abs_sub_le_turnover, turnover_of_subset). |
| `PureDomStep P S S′ :⟺ OuterLE P S S′ ∨ OuterLE P S′ S;  (∀ i < k, pure) ⇒ T(σ₀, σ_k) ≤ Σ_{i<k} \|irv σ_{i+1} − irv σ_i\|` | Activity floor for every law on pure-step histories (Lean hidden_turnover; separate bounds rise_ge and fall_ge). |
| `X → X ∪ Y → Y is pure with variation exactly T;  p ∈ slab ∖ cone ⇒ irv{mirror p} = irv{p} and T({p},{mirror p}) = 2·irv{p} > 0` | Sharpness, and zero net change with positive turnover (Lean join_route_sharp, mirror_relocation). |
| `Turn(σ•; W) := sup over finite record sets in W of Σ_j T(σ_{t_j}, σ_{t_{j+1}})` | Intrinsic turnover of a trajectory: a length in the turnover metric, monotone under refinement, for discrete or continuous moments (ADDED; not in Lean). |
| `D sample-local :⟺ D(X ∪ Y) = D X ∪ D Y and D ∅ = cone;  finite X: D sample-local ⟺ D X = cone ∪ ⋃_{x ∈ X} B(x);  dominance-respecting ⟺ B monotone along rays` | Every sample-local drawing rule is fixed by a single-place region (ADDED property). |
| `shadowSpace is sample-local; hullSpace is not;  sample-local D:  max(gap σ_P, gap σ_Q) ≤ gap(σ_P ∪ σ_Q) ≤ gap σ_P + gap σ_Q` | The whole is bracketed by its parts (likewise for IRV, with no drawing rule). |
| `complement frozen and D(σ_P,t′) ⊆ D(σ_P,t) ⇒ 0 ≤ Δgap_whole ≤ Δgap_part (likewise IRV; mirror for shrink);  mixed part windows can reverse the sign` | Attenuation: a frozen rest can mask a part's change but never amplify or reverse it (target sampleLocal_attenuation). |
| `X finite, ∀ p,q ∈ X: [p,q] ∩ cone ≠ ∅ (no coupled pair) ⇒ hull(cone ∪ X) = cone ∪ ⋃_{p ∈ X} hull(cone ∪ {p}) = shadow drawing` | On decoupled states the hull equals the shadow (target hull_eq_shadow_of_decoupled). The two-place case is argued; the induction to three or more places must be checked. |
| `shadow ⊆ Dr ⊆ hull and both records of W decoupled ⇒ gap_Dr = gap_hull = gap_shadow at both records, and L3(W) is the same under every such Dr` | The choice of drawing rule can change a reading only through coupled pairs. |
| `x, q at height ½, directions φ apart, axis distance R:  gap_hull({q,x}) − gap_hull({q}) ≥ R²·sin φ/6 − (2R + π),  while gap_hull({x}) − gap_hull(∅) ≤ 2R + π` | On a coupled pair the hull amplifies a part's change without bound. The same pair breaks the turnover floor for the hull gap (R² against O(R)); the shadow gap inherits the turnover lines. |
| `R ∈ O(2) about the axis:  I(Rσ) = R·I(σ),  ι(Rσ) = ι(σ);  Dr(RX) = R·Dr(X) ⇒ gap and L3 unchanged` | Pole labels never enter a reading (symmetry; repeats pass-1 C12/C14). |
| `conjecture: a coupled, non-dominated pair at equal height ⇒ vol hull > vol shadow drawing` | Converse of the decoupled agreement (unproved). |

### How the members combine, duplicates, pass-1 flags, cautions, falsifiers carried

**HOW THE MEMBERS COMBINE.** All three rest on one fact: the interior's carving is a union of per-place pieces. P02-a draws the activity floor (turnover). P05-c draws the part-to-whole law and a test that sorts drawing rules. P03-c proves that hull and shadow agree on decoupled states. They meet at the same counterexample: P02-a's two far places a quarter-turn apart and P05-c's hull-amplification pair are both coupled pairs in D01's sense, and P03-c proves that without coupling the hull already behaves like the shadow. Merged claim: union-additivity is the property that separates the drawing candidates, and coupling (D01) is exactly where the hull loses it. This turns the open drawing-rule question (§12, S50) into a concrete design: windows containing coupled pairs are the only ones in which hull and shadow readings can differ.

**DUPLICATES.** irv_submodular (P02-a) is the same coverage fact as P07-b's crowding and cooperation (D02). P05-c's carved_union target is P02-a's proved carved_union.

**PASS-1 FLAGS (important).** T = vol(carved X Δ carved Y) is pass-1 C12's 'total motion' (retreat plus advance, a Fréchet–Nikodym distance) applied to the interior. The activity floor is C12's no_shortcut in interior form, and P02-a's route through submodularity re-derives that metric. New over C12: A10 makes single-content histories pure steps, so the floor binds every law; the mirror example; and the asymmetry that the hull gap does not inherit the floor. The symmetry line repeats pass-1 C12 (TurnEquivariant, gap_draw_turn) and C13/C14 (mirror symmetry, Curie type): not new. Union-form drawing rules appeared in pass-1 C10 (one region per agent) and closure rules in C06; the classification of sample-local rules and the attenuation law are close to definitional. New: the decoupled hull–shadow agreement, the explicit unbounded hull amplification, and the sorting of candidates by sample-locality.

**CAUTIONS.** The hull–shadow agreement is argued for two places by convexity; for three or more places, the union of single-place hulls must be shown convex (Wave 3). The pure-step condition is on histories, not on laws. Continuous simultaneous counter-motion satisfies it only in the limit, and Turn is the right object there. The superposition σ₀ ∪ σ₁ is a set of places, not a state (it has no moment, A9).

**FALSIFIERS CARRIED.** HY-P02a ('events serialize'): per-step purity |Δirv|/T tends to 1 as records are refined. It is falsified if purity stays bounded below 1 down to the instrument limit. Systems: crystal faces under alternating growth and etching, censuses at nested resolutions, sand piles. Consistency check: fine records whose summed |Δirv| falls below the coarse T show an A10 or content-identity violation. HY-P05c: with the rest frozen, the change in a directly measured envelope never exceeds the part's own change. Systems: an elastic membrane over posts (expected hull-like) against independently inflated cells (expected shadow-like). HY-P03c: in an application that computes L3 under both drawings, the windows where the values differ are exactly those with coupled pairs. Systems: mapped learning machines logged over training windows.

**NEAREST PRIOR WORK:** the Fréchet–Nikodym metric; valuation metrics on lattices (Birkhoff; Monjardet 1981); coverage submodularity; the Jordan decomposition; join-preserving operators and the failure of the convex hull to preserve joins; Curie-type symmetry.

**LEAN:** P02DynamicsClass.lean (0 sorry): hidden_turnover, irv_submodular, turnover_triangle, rise_ge, fall_ge, join_route_sharp, mirror_relocation. Targets: hull_eq_shadow_of_decoupled, sampleLocal_attenuation, iotaE_isometry.

### Open items served

- drawing rule for the state space (sample-locality test; the locus where hull and shadow can differ)
- governing dynamics (an activity floor every law must pay between two records)
- internal motion (zero net change with positive turnover)
- measurement (part-to-whole law under §8; which windows are insensitive to the drawing rule)
- the interior and its residual
- stigmergy (pointer: non-locality is one part's change reshaping the residual around the rest)

### ADDED assumptions

- ADDED names: carved, turnover T and share τ, PureStep, PureDomStep, rayDown, intrinsic turnover Turn, sample-local, single-place region B(x), frozen complement
- ADDED condition on histories (not on laws): the history resolves into pure steps
- ADDED construction: the superposition σ₀ ∪ σ₁ is used only inside T; it is not a state
- Flagged as in pass 1: content identity across records (dominance form)
- ADDED premise: frozen complement, and a part/complement split fixed per window (an application declaration under §8)
- ADDED: the hull and shadow drawing rules stay candidates; both turn with the state
- ADDED conjecture: coupled, non-dominated pairs give a strictly positive hull joint term

### Rulings touched

- CANON 3b (T is never a reading and never enters L3, V or the State Law)
- A10 across moments (pure-step reading of histories)
- S27 (no law selected)
- S46 (Turn works for continuous or step moments)
- S25/S26 (records are instances)
- §4 zero-net-change sentence (quantified, not changed)
- §12, G08/S50 (drawing rule open; candidates sorted, none selected)
- §8/S33/S35 (part-to-whole law)
- G29/S49 and S40 (pole labels never enter a reading; no lean is forced)
- G16/S44 (L3 still reads only the two gaps)

---

## D06. The 45° is a unit, not a shape: the slope gauge, the focal form of departure, and the covariance label for open items

**Members:** P04-45-free-a, P04-45-free-b, P04-45-free-c

### Plain statement (merged)

Stretch A's space sideways by any factor k > 0, keeping height and direction. Every ruled statement that does not use the pairing holds word for word for the stretched cone at slope k. That covers the surface, departure's zero and order, the gap's sign, the State Law verdicts, L3 and V (with the normalization carried along), ray dominance, the appearance, ceasing and in/out events, and the two-routes laws. So no pairing-free ruled structure can single out 45°. The only ruled item that changes is the pairing, which adds height and horizontal distance in one unit. With the pairing fixed, only at 45° do the interior and the exterior reach zero residual together. Above 45°, two surface places oppose; below it, a place at positive departure opposes nothing. So G10's '45° sides' and 3b's 'in one unit' are one fact: height and departure share a unit. Its single ruled consequence is that the interior and the exterior vanish at the same place, the surface. The same fact has a positive picture. At 45°, a volume-preserving map that keeps height and direction carries the exterior onto the slab. It sends the surface onto the axis below A, the cylinder candidate's wall onto the unit sphere around A, and the room onto A's unit half-ball. Under it, departure becomes distance from A minus depth below A (Pythagoras), and places of equal departure become paraboloids with focus A. This holds at no other slope. Finally, any candidate for an open item (drawing rule, normalization, driving law) either commutes with the stretch or it does not. If it commutes, the 45° does no work in readings made with it. If it does not, it silently uses the common unit and must say so. The hull, shadow and direction-closure rules commute; a Euclidean-offset rule does not.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `S_k(x,h) := (k·x, h), k > 0;  cone_k := {0 ≤ h ≤ 1, ‖x‖ ≤ k(1 − h)};  dep_k(p) := ‖x_p‖ − k(1 − h_p)` | Comparison devices only (ADDED); k = 1 gives the ruled cone (Lean coneK_one, depK_one). |
| `S_k '' cone = cone_k;  dep_k(S_k p) = k·dep(p);  RayDom(S_k p, S_k q) ⟺ RayDom(p, q)` | The stretch carries the cone, departure's zero and order, and ray dominance (Lean image_stretch_cone, depK_stretch, rayDom_stretch). |
| `vol(S_k '' E) = k²·vol E;  gap_k(S_k '' S) = k²·gap(S);  n_k(x) := n(x/k²) satisfies A11 and L3_{n_k}(k²Δ) = L3_n(Δ)` | Every gap scales by k² and the normalization transports, so verdicts, L3 and V are the same at every slope (Lean volume_stretch_image, residual_stretch, transportN_apply). |
| `pair transported by S_k = pair_k(y,q) := ⟨y₁,q₁⟩/k² + y₂q₂;  pair_k = pair ⟺ k = 1` | The pairing is the only ruled item that is not stretch-invariant (Lean pairK_stretch, pairK_one). |
| `k > 1 ⇒ ∃ surface places p, q of cone_k with pair(fromA q, fromA p) < 0;  0 < k < 1 ⇒ ∃ p with dep_k p > 0 opposing nothing in cone_k` | The zero-coincidence holds only at 45° (Lean surface_opposed_of_gt, dead_zone_of_lt, zero_coincidence_iff). |
| `slope-free: A1–A13, D1–D10, State Law, T1–T14, T16–T17, H1, ray dominance, outermost-only, both two-routes laws, the certificate, carving ≤ ½, height-independence of carving, vol(S Δ I) = gap + IRV;  45°-only: irv_eq_zero_iff, zero_sets_agree_*, H1_iff_interior_*, T15` | Exact split of the ruled results, checked item by item (not a metatheorem over a formal language). |
| `Φ(x,h) := (√(r² − s²)/r · x, h) on slab ∖ int(cone), r = ‖x‖ > 0;  at fixed h, ρ_Φ dρ_Φ = r dr` | The focal map: same height and direction, volume-preserving on each level (ADDED object; it moves places, not expressions). |
| `Φ(surface) = axis below A;  Φ(cylinder wall) = {‖q − A‖ = 1};  Φ(room) = lower unit half-ball at A;  ‖Φ(p) − A‖ = axisDist(p)` | Archimedes' slice identity made pointwise (Lean room_slice_eq_hemisphere_slice is its slice form). The last equation is Pythagoras: axis distance² = new horizontal distance² + depth². |
| `departure(p) = ‖Φ(p) − A‖ − (1 − h_p);  {departure = δ} ↦ the paraboloid with focus A and directrix δ above A's level` | Departure is a focal excess, and equal-departure sets are confocal paraboloids (pass-1 C04's apex rise as a focus–directrix law). |
| `slope k: dep_k = ‖Φ_k(p) − A‖ − depth for all p ⟺ (1 − k)(ks − r) ≡ 0 ⟺ k = 1` | The focal law holds only at 45° (numerical error 4e-16 at k = 1, 0.21 and 0.25 at k = 0.7 and 1.4). |
| `Covariant(F) :⟺ F_k ∘ S_k = S_k ∘ F;  convexHull, shadowCl, Cdir and slope-matched reachCl are covariant;  Off_ε(X) := slab ∩ ((X ∪ cone) + B_ε) is not` | Covariance label (ADDED predicate): candidates for which the angle does no work versus candidates that use it. |
| `Covariant(Dr) ⇒ for every window: verdict_k = verdict, L3_{n_k} = L3_n, V_k = V` | Under a covariant drawing rule the 45° does no work in any reading (core proved; the hull instance follows from LinearMap.image_convexHull). |

### How the members combine, duplicates, pass-1 flags, cautions, falsifiers carried

**HOW THE MEMBERS COMBINE.** P04-a proves the negative half: pairing-free structure has a one-parameter gauge of slopes, and only the pairing breaks it, only through the zero-coincidence. P04-b gives a positive picture that also needs the common unit (the focal map). P04-c turns the gauge into a label every future candidate must carry. Together they settle what the 45° can and cannot do. It is the theory's single exchange constant between the material/constitutive scale and the departure scale. It acts in exactly one place, where interior and exterior vanish together at the surface, and it does no work in any reading made with a covariant rule. The G10/S49 remark ('Maybe Pythagorus knew') gets a literal reading in the focal map: axis distance² = new horizontal distance² + depth².

**LINKS.** D01's √2 cross-axis threshold and D04's ρ* (about 50.8° at A) are further pairing-dependent 45° facts, and D10's self-polar disk is another. The polar drawing (D10) was not analysed for covariance.

**PASS-1 FLAGS.** This builds on pass-1 C04 (three characterizations of 45°, all assuming the common unit) and pass-1 L08 (O(2) invariance; 'departure: identity only'). The focal paraboloid is C04's apex rise restated as a focus–directrix law. New: the gauge across slopes with the State Law transported, the exact split into slope-free and 45°-only results, the identification of G10's angle with 3b's one-unit clause, the pointwise focal map and its uniqueness at 45°, and the covariance label.

**CAUTIONS.** The classification is checked item by item. P04-b uses the pairing's norm, which P04-a shows is unavoidable. The filter labels and selects nothing (S27). The interpretation of the angle is offered, not ruled: G10's meaning stays OPEN until Will says otherwise.

**FALSIFIERS CARRIED.** Mathematical: a pairing-free ruled result whose truth changes with k. Mapping check: rescaling the departure unit in an application changes only ι, never a verdict, an L3 sign, V or a two-routes event. Test by re-analysing expression-panel or ecological-abundance mappings with the departure unit doubled. Systems where both axes share one physical quantity should show a reference boundary of slope 1: the Stokes cone of partially polarized light in intensity units, or 2×2 positive forms in eigenvalue units. Focal check: departure measured along the ray agrees with distance from A minus depth only under 45° calibration. Hull-pipeline L3 signs stay invariant under a doubled departure unit; offset-pipeline signs need not.

**NEAREST PRIOR WORK:** natural units and c = 1; Buckingham Π; Klein's Erlangen programme; Stevens's scale types; Archimedes' Method; Cavalieri; Apollonius's focus–directrix property; general covariance and Curie's principle.

**LEAN:** P04Gauge.lean (0 sorry): stretch, coneK, depK, transportN, pairK and the zero-coincidence theorems. Targets: focal_departure, slice_measurePreserving, focal_iff_slope, hull_covariant, reading_gauge_hull.

### Open items served

- meaning of the 45° angles (what the angle can and cannot do; one exchange constant acting only at the zero-coincidence)
- the interior and its residual (why the zero-coincidence is where the angle acts)
- drawing rule for the state space (covariance label for candidates)
- normalization (transport of n; the cylinder candidate reads as A's unit sphere)
- governing dynamics (label for candidate laws)
- measurement (an application must declare one unit for height and departure, or its ι is not the theory's)
- cross-axiom frame (one exchange rate for every A)

### ADDED assumptions

- ADDED comparison devices only: stretch S_k, cone_k, dep_k, n_k, pair_k (not a proposal to change G10)
- ADDED reading: a 'pairing-free statement' is one built from the listed ruled structures; the classification is proved item by item
- ADDED object: the focal map Φ (moves places, keeps rays; its images are places, not expressions)
- ADDED: Euclidean distance from A (the pairing's norm) as the length in 'distance from A'
- ADDED, focal gap form only: a radial drawing rule (pass-1 C05's class), a candidate
- ADDED predicate Covariant and the labelling convention
- ADDED: the ε-offset rule only as a contrasting example, not proposed

### Rulings touched

- G10/S49 (a meaning is offered; nothing changes; the remark stays OPEN)
- CANON 3b pairing, 'height and axis distance in one unit' (identified as the carrier of the angle)
- G18/G29 true scales (the free height-to-departure unit ratio is exactly the gauge)
- D2 (a second, equal formula for departure)
- S45/G11 (the cylinder candidate transports and becomes A's unit sphere)
- S13/S49 (Φ undefined at the apex; its images are places)
- S27 and §12/S50 (the label selects nothing)
- S31 (added laws stay outside the general theory)

---

## D07. Agents meet the interior: the reference carve, the floor it sets at rest, the restoring sign law, and the carve band of cycling references (conditional on Q1)

**Members:** P01-agents-interior-a, P06-L2-geometry-c, P01-agents-interior-c

### Plain statement (merged)

Read an agent's reference state (S48) as a configuration of expressions of the agent's own content. Its interior residual is the agent's reference carve κ. The carve is zero exactly when every reference expression is on the surface (a surface agent) and positive otherwise (an offset agent). Three laws follow, with no driving law and no drawing rule. Floor: whenever an agent rests at its reference, the whole state's interior residual is at least κ. So an agent that keeps returning to an offset reference keeps the interior residual from tending to zero. That excludes the 'limit zero' reading of H1 for such a system, and the surface can be reached only if every offset agent leaves its reference or ceases. Restoring sign law: if an agent is disturbed so that its own content carves less than κ, its return must contain an appearance or an outward move of its own content; if it carves more, the return must contain a ceasing or an inward move. A surface agent's reference is the minimum of its carve, so its returns contain only ceasing or inward moves. An offset agent can always be pushed below its reference carve, and must then restore by growth. Cycles (only if Q1 allows a repeating reference): the reference carve sweeps a band [κ_min, κ_max]. A band of positive width forces both event types in every period. Disturbances outside the band are restored as above, and nothing is forced inside it. A cycle lying on the surface has band {0}.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `ref g ⊆ Ex,  ∀ e ∈ ref g, expresses e ∈ cluster g` | An agent's reference is a configuration of its own content's expressions (ADDED reading of S48 with S47 and A10). |
| `κ_g := irv(placesOf P (ref g));  Surface(g) :⟺ ∀ e ∈ ref g, departure e = 0 ⟺ κ_g = 0` | Reference carve; surface versus offset agent (ruled irv_eq_zero_iff). |
| `Rest g s :⟺ ref g ⊆ config s ⇒ irv(σ_s) ≥ κ_g;  DomResp Dr ⇒ gap(σ_s) ≥ gap(ref g)` | Floor at rest (Lean reference_floor, rest_keeps_interior_residual; the gap form follows from drawn_mono and is not formalized). |
| `κ_g > 0 ∧ (∀ N, ∃ s ≥ N, Rest g s) ⇒ ¬ Tendsto (irv ∘ σ) atTop (nhds 0)` | An offset agent that keeps returning blocks 'the interior residual tends to 0' (Lean returning_agent_blocks_limit_zero). |
| `irv(σ_s) = 0 ⇒ ∀ g present at s, ¬Rest g s ∨ Surface(g)` | At the surface, every agent present is off its reference or is a surface agent. |
| `Returns(S₀,S₁,R) :⟺ OuterLE P S₁ R ∧ OuterLE P R S₁` | Returned: each content's outermost departure equals the reference's (ADDED reading; by exprInterior_outermost, inner expressions do not matter). |
| `Returns ∧ irv(S₀) < κ_g ⇒ GrowthEvent P S₀ S₁;  Returns ∧ κ_g < irv(S₀) ⇒ ShrinkEvent P S₀ S₁` | Restoring sign law on the agent's own configuration (target restoring_growth; from the ruled interior_growth_routes and interior_two_routes). |
| `Surface(g) ⇒ ∀ S, κ_g ≤ irv S;  Surface(g) ∧ Returns ∧ 0 < irv S₀ ⇒ ShrinkEvent ∧ irv S₁ = 0` | A surface agent's reference minimises its carve, and it returns only through shrink (target surface_return_is_shrink). |
| `¬Surface(g) ⇒ ∃ S of g's content with irv S < κ_g` | An offset agent can be pushed to carve less (move one off-surface reference expression to the surface). |
| `E1/Q1 (ADDED, pending): ref g = (R₀, …, R_{p−1}) periodic;  κ_k := irv(R_k);  band [κ_min, κ_max]` | Cycling reference and its carve band (P01-c's 'breathing band'; void if Q1 is answered no). |
| `κ_min < κ_max ⇒ every p consecutive steps contain a GrowthEvent and a ShrinkEvent of g's content;  Σ_period Δκ = 0;  Σ_period \|Δκ\| ≥ 2(κ_max − κ_min)` | A cycle with a band of positive width grows and shrinks the interior every period (target breathing_needs_both). |
| `irv S₀ < κ_min ⇒ the return to the cycle contains growth;  κ_max < irv S₀ ⇒ it contains shrink;  all R_k on the surface ⇒ band = {0}` | Restoring law for cycles; a surface cycle carves nothing. |
| `decoupled at every R_k (D01) ⇒ κ_{k+1} − κ_k = (1/3)·Σ_θ [area Seg(a*_{k+1}(θ)) − area Seg(a*_k(θ))];  masked agent (D01) ⇒ its motions inside the mask change no κ` | Per-direction decomposition and masking for agents. |
| `single-lobe cycle: carve offset Λ_k := ∫_{carved R_k} x_q dq = −λ_k·n(θ_k), λ_k > 0 ⇒ winding(Λ) = winding(n(θ_·)) under SmallSteps` | The carved region's horizontal offset points opposite the agent and winds with it, half a turn out of phase (links pass-1 C14). |
| `continuous moments: the sign laws hold on some window (t₀, t₁] if irv is continuous in outermost departures and the agent's convergence controls them` | Asymptotic form (the continuity lemma is to be proved; the controlling distance is ADDED, E2). |

### How the members combine, duplicates, pass-1 flags, cautions, falsifiers carried

**HOW THE MEMBERS COMBINE.** P01-a and P06-c independently defined the same quantity: P06-c's ι(ref g) is P01-a's κ_g/(π/3). They drew complementary laws from it. P06-c gives a floor on the whole state at rest and a test that separates H1 encodings. P01-a gives the kind of event a return must contain, fixed by the sign of the disturbance relative to κ. P01-c extends both to cycling references under Q1. Merged: one per-agent number, two laws about it (floor and restoring sign), and a classification of agents (surface/offset) and of cycles (band zero/positive).

**PASS-1 FLAGS (important).** This cluster partly repeats pass-1 C10 in interior form. C10 had surface-anchored agents; 'an off-surface reference puts a positive floor under the gap' (union-form drawing); and 'the agent's residual is Lyapunov-type iff anchored'. The reference-carve, floor, surface-condition and surface-minimum lines are those results for the ruled interior; they now need no drawing rule, by antitonicity of the dual. The restoring sign law and the cycle band are not in C10 and are the new part. Their proofs are short given the ruled two-routes law, as both members say. The carve-offset line connects to pass-1 C13/C14 (offset, circulation).

**CAUTIONS.** The reading of a reference as a configuration is ADDED. S48 says 'reference state' and S47 says a state is a set of expressions, so the reading is close, but it is not ruled. 'Returned' is read through outermost departures. Q1 is pending, so the cycle lines are conditional and must not be presented as answering Q1. S47 leaves agent persistence empirical, so the blocking line is conditional on it. ι and κ are never readings, and L2 is never computed from agents (S48). Name clash: P01-c's carve offset Λ differs from D02's load share Λ and from pass-1 C13's offset Λ.

**FALSIFIERS CARRIED.** HY-a: an agent whose reference is mapped onto the surface never restores through net interior growth, and an offset agent pushed toward the surface restores by appearance or outward motion. It is refuted by a full return in which none of the agent's own contents moved outward or appeared. Systems: damped oscillators; regulated temperature or concentration with a set point; homeostatic gene-expression levels; populations at carrying capacity. From P06-c: an agent returning repeatedly to the same reference while a declared mapping shows ι → 0 refutes the fixed-configuration reading. Systems: limit-cycle chemical oscillators, thermostatted bodies, self-repairing lattice defects. HY-c: a mapped limit cycle with a positive band shows both event types every period, and a surface cycle shows ι ≡ 0. Systems: chemical oscillators, circadian expression cycles, driven-damped oscillators.

**NEAREST PRIOR WORK:** Le Chatelier's principle and Lenz's law (response against a displacement, but needing a specific dynamics); Lyapunov stability; boundary equilibria of projected dynamical systems and replicator dynamics; set-point regulation and allostasis; ω-limit sets and recurrence (Birkhoff, Poincaré); limit cycles and Milnor attractors. Difference: no vector field or energy. The forced event type comes from ray dominance of the ruled interior plus S48's attractor, and the floor asymmetry comes from A13's floor at departure 0.

**LEAN:** P06L2Geometry.lean (reference_floor, rest_keeps_interior_residual, returning_agent_blocks_limit_zero; 0 sorry). Targets: restoring_growth, surface_return_is_shrink, breathing_needs_both.

### Open items served

- governing dynamics (a necessary condition on any law with an offset attractor; no law selected)
- internal motion, directional circulation and endogenous cycles (S34; restoring growth as an endogenous motion; carve band under Q1)
- the interior and its residual (per-agent reference carve)
- H1 encodings (limit zero excluded for systems with a returning offset agent; nothing decided)
- measurement (a drawing-free sign test for whether a reference lies on the surface)

### ADDED assumptions

- ADDED: an agent's reference is a configuration of expressions of its own content
- ADDED: Rest = every reference expression is present
- ADDED: 'returned' read through outermost departures (OuterLE both ways), or asymptotically through an unselected controlling distance (E2)
- ADDED: 'keeps returning' = rests at arbitrarily late moments
- Flagged as in pass 1: content identity across records
- ADDED names: reference carve κ, surface agent, offset agent, restoring growth, carve band
- ADDED, pending Q1 (cycle lines only): an agent's reference may be a repeating cycle of configurations
- ADDED, carve-offset line only: single-lobe condition and C14's winding definitions
- ADDED, asymptotic form only: continuity of irv along convergent departures, to be proved
- ADDED, gap floor only: a dominance-respecting drawing rule (candidate)

### Rulings touched

- S48 (used; wording unchanged; L2 never computed from agents)
- S47 (agent persistence stays empirical; conditional lines depend on it)
- Q1 pending (cycle lines conditional; not answered)
- A10 across moments
- A12, A13 (the surface as a floor for departure)
- CANON 3b two-routes law and irv_eq_zero_iff
- S27 (no driving law selected)
- S34 (internal motion and endogenous cycles served, not changed)
- S46 (step-by-step moments; continuous form needs the continuity lemma)
- G25/S50, T17 (one H1 encoding excluded for a class of systems; none chosen)

---

## D08. Void accounting: an unexpressed moment carries no gap and no interior number, and the geometry fixes exactly one bit of L2

**Members:** P06-L2-geometry-a, P10-critic-c, P06-L2-geometry-b

### Plain statement (merged)

When nothing at all is expressed at a moment, nothing opposes anything. The whole cone counts as accounted (ι = 0), and under the hull or shadow candidate the gap is 0 too. The encoded theory then cannot tell 'nothing expressed' from 'everything exactly on the surface', and three errors follow. Total cessation of expression reads L3 > 0 under every normalization: the disappearance of what is measured counts as approach to A. Onset reads L3 < 0. And H1, encoded over every moment, silently demands that something be expressed at every moment; with the bridge 'inoperative implies nothing expressed', it also demands that A be operative at every moment. One rule removes all three errors, in the idiom of S24 ('if not expressed, stateless') and S28 item 2 ('absence has no number'): an empty configuration is not a state, and a record at that moment shows no gap and no interior number. Then a window with an unexpressed end record is never a reading. A positive reading needs expressed records at both ends and a content that ceased while others stayed, or that moved in. Zero interior residual means expressed and all on the surface. H1 is read over expressed moments, which is consistent with inoperative stretches. The same S24 link gives the State Law one more consistency check. A window whose L2 is known to be zero but in which something is expressed, or whose L2 is known positive with nothing expressed at any moment, is flagged as contradictory data, like G02's pairings. Proved: with L2 missing, nothing is flagged, so the geometry never fills L2 and never reaches L1. With A fixed and L2 known, the data pass every check exactly when 'L1 = 1 on W', 'L2 > 0' and 'something is expressed in W' agree. Changing L2 among positive values changes no check and not V's sign, and V can take any value in (0, L3]. Finally, a record that shows only the gap number does not fix ι, while a record that shows each content's outermost departure fixes ι and both candidate gaps.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `I(∅) = cone;  IRV(∅) = 0;  gap_hull(∅) = gap_shadow(∅) = 0;  (∀ e ∈ S, departure e = 0) ⇒ irv(S) = gap_hull(S) = 0` | The void and the all-on-surface state give the same numbers (Lean empty_collides_surface). |
| `S₀ finite with a departing expression, S₁ = ∅, records = hull gaps ⇒ L3 n W > 0 for every admissible n;  S₀ = ∅, S₁ departing ⇒ L3 < 0` | Without a rule, cessation reads as approach and onset as recession (Lean extinction_reads_positive, activation_reads_negative). |
| `(∀ s, 0 < gap_hull(config s)) ⇒ ∀ s, config s ≠ ∅;  with the bridge (L1 a s = 0 ⇒ config s = ∅): ⇒ ∀ s, L1 a s = 1` | H1 over every moment forbids void moments and, with the bridge, inoperation (Lean H1_all_moments_forces_expression, H1_all_moments_forces_operative). |
| `EC = R-c (ADDED): gapRec Dr P S := if S.Nonempty then some (gapOf Dr (placesOf P S)) else none;  ι and IRV are defined only on non-empty configurations` | An empty configuration is not a state: no gap and no interior number (S24 applied at the configuration level; S28 item 2). |
| `EC ∧ (S₀ = ∅ ∨ S₁ = ∅) ⇒ ¬L3Readable W` | No reading spans an unexpressed end record (Lean empty_end_unreadable). |
| `EC ∧ DomResp Dr ∧ L3 = some y ∧ 0 < y ⇒ S₀ ≠ ∅ ∧ S₁ ≠ ∅ ∧ ((∃ c, Ceased c) ∨ (∃ c, Persists c ∧ Inward c))` | A positive reading needs survivors and a shrink event (Lean positive_needs_survivor). |
| `EC: ι(σ) defined and 0 ⟺ config σ ≠ ∅ ∧ ∀ e, departure e = 0;  H1_E := ∀ s, config s ≠ ∅ ⇒ 0 < gap s is consistent with inoperative, unexpressed stretches` | Zero now means the surface was reached; H1 is read over expressed moments (Lean H1_expressed_consistent). |
| `Expressed W :⟺ ∃ s ∈ W, config s ≠ ∅;  ExprFlag W :⟺ (L2Zero W ∧ Expressed W) ∨ (L2Pos W ∧ ¬Expressed W)` | The S24 consistency flag (ADDED; checked first, alongside G02's Incompatible). |
| `L2 W = none ⇒ ¬ExprFlag W` | Missing L2: nothing is filled and nothing is flagged (Lean exprFlag_none). |
| `A fixed, L2 = some x ⇒ ((WellFormed ∧ ¬ExprFlag) ⟺ ((OpThroughout ⟺ 0 < x) ∧ (0 < x ⟺ Expressed W)))` | Agreement triangle: L1, L2 and the geometry must agree whenever L2 is known; the geometry reaches L1 only through L2 (Lean triangle). |
| `0 < x, 0 < x′ ⇒ WellFormed, ExprFlag, ReadingDefined and sign(V) agree for L2 = x and L2 = x′;  0 < v ≤ y ⇒ ∃ x ∈ (0,1], x·y = v` | L2's size enters no check; given the geometry, V is identified only up to (0, L3] (Lean one_bit, V_fiber). |
| `Prof(σ) : c ↦ outermost departure of c;  Prof(σ₁) = Prof(σ₂) ⇒ I(σ₁) = I(σ₂) ∧ equal hull and shadow gaps;  ∃ finite non-empty σ₁, σ₂ with equal hull gap and different ι` | The outermost profile suffices for both residuals; the gap number alone does not fix ι (targets profile_sufficient, gap_not_sufficient). |

### How the members combine, duplicates, pass-1 flags, cautions, falsifiers carried

**HOW THE MEMBERS COMBINE.** P06-a and P10-c are the same finding from two lenses: the void state cannot be told from the surface state, any void moment refutes H1, and one rule fixes both. P06-a supplies the forced L3/V sign errors and the H1 operativity consequence. P10-c supplies the interior-side wording (zero means expressed and on the surface) and the record-sufficiency lines. P06-b reads the same S24 link as a check on L2 data; its 'support direction' (known L2 > 0 with nothing expressed) is exactly P10-c's falsifier HY-c. Merged: one consistency layer between L2, L1 and the geometry, built from S24's two sentences. It removes a sign error, cleans the H1 encoding, and proves that G14's 'received, never computed' and C02's 'no operativity detector' survive: exactly one bit of L2, its zero class, is fixed by the geometry.

**PASS-1 FLAGS.** This is not a repeat. It shows that pass-1's model_strict_shrink (in the ruled 3b package) is a cessation to the empty configuration, which under EC is not a reading; a two-content model should replace it (routine). It is related to pass-1 C11 (L2 does not glue across sub-windows), but C11 compares L2 with itself, not with the geometry.

**CAUTIONS.** The mathematics is light (vacuous duals and a case split on non-emptiness); the content is a consistency result about this rule set. EC and ExprFlag are rule proposals and both need Will's yes. EC changes how H1 is encoded (G25/S50 wording unchanged; encoding narrowed to expressed moments), and ExprFlag extends G02's check. The bridge 'inoperative implies nothing expressed' is used only as a hypothesis. ExprFlag's support direction is the more exposed one (burst-type systems); it can be dropped while keeping the missing-L2 line, the one-bit line and half of the triangle.

**FALSIFIERS CARRIED.** Stigmergic and constructional media (sediment channel networks, lattice deposition, pheromone-trail lattices): a persistent medium that gives, during a void interval, a reproducible residual that later readings need would refute EC for that class. Quench-and-reonset systems (lasers pumped across threshold, chemical oscillators switched off and on): 'cessation is approach' would require post-onset departures systematically below pre-quench ones, while EC predicts no such relation. Burst-type expression (transcriptional bursting, intermittent firing in driven excitable cells, single pumped emitters): verified windows with known L2 > 0, L1 = 1 and nothing expressed refute the support direction at those window lengths.

**NEAREST PRIOR WORK:** structural versus sampling zeros (Lambert 1992); absence versus non-detection in occupancy models (MacKenzie et al. 2002); SQL NULL versus 0 (Codd); free logic; the vacuous dual; partial identification (Manski); Stevens's scale types; sufficient statistics.

**LEAN:** P06L2Geometry.lean (0 sorry): empty_collides_surface, extinction_reads_positive, activation_reads_negative, gapRec, empty_end_unreadable, positive_needs_survivor, H1_all_moments_forces_expression, H1_all_moments_forces_operative, H1_expressed_consistent, ExprFlag, exprFlag_none, triangle, one_bit, V_fiber. Targets: void_indistinct, profile_sufficient, gap_not_sufficient.

### Open items served

- the interior and its residual (its domain: expressed states only)
- measurement (record sufficiency for ι; exactly what the geometry fixes about L2)
- H1 encoding (the void clause separated; H1 read over expressed moments)
- State Law flagging step (a geometric consistency flag beside G02)
- governing dynamics (a forced sign error at onset and cessation removed)
- receptor scope (no measured population is named)
- stigmergy (via the falsifier for persistent media)

### ADDED assumptions

- ADDED rule EC / R-c: an empty configuration is not a state; a record at that moment shows no gap and no interior number (the ADDED step applies S24's 'stateless' to the whole configuration)
- ADDED bridge, used only as a hypothesis: L1 = 0 at s implies nothing is expressed in A's space at s
- ADDED flag ExprFlag. Zero direction: known L2 = 0 with an expression in W is contradictory. Support direction: known L2 > 0 with nothing expressed in W is contradictory. The flag is a check only, never a source of values
- ADDED: a record that supports ι shows the outermost profile (an application's measurement declaration, not a State Law change)
- ADDED: hull or shadow candidate drawing for the gap lines
- ADDED: finitely many expressions per state

### Rulings touched

- S24 (applied at the configuration level)
- S47, S26 (a state is the expressions present; an instance records a state)
- S28 item 2 (absence has no number)
- S44/G14 (L2 received, never computed: preserved)
- G02 (extended with one geometric flag; needs approval)
- §1 C02 (no operativity detector: preserved)
- S28 item 3 (no measured population named)
- G25/S50, T17 (H1 wording untouched; encoding narrowed to expressed moments; needs Will's yes)
- CANON 3b (the domain of ι restricted to expressed states; no value changed on non-empty states)
- S42/S44/G16 (the State Law calculation is unchanged; only which records exist changes)
- D7 (the profile is an optional richer record)
- §4/S29 (no relation between L2 and L3 beyond the sign)
- A5/A6 (no state space where there is no state)

---

## D09. The cross-axiom frame: the opposition pattern as a frame-free invariant, its capacity law across axioms, the one-way record test of 'same A', and the sign-only floor for readings

**Members:** P08-cross-axiom-a, P08-cross-axiom-b, P08-cross-axiom-c

### Plain statement (merged)

Whether two contents oppose in A's space (more than a right angle apart at A, under the ruled pairing) is a fact about a pair of contents. It needs no frame, no choice of 0°, no unit and no A, so it can be compared across local spaces, and it obeys one law in every space. In one space at most three contents can be pairwise opposed: four would force every one to A's level, where only three fit. Two expressions in the same quarter-turn sector between adjacent poles never oppose, and two surface expressions never oppose. Across m spaces, call contents jointly opposed when every pair opposes in at least one space. At most 4^m and at least 3^m contents can be jointly opposed, and two spaces already hold 11, more than 3 × 3. So k pairwise jointly opposed contents force more than log₄ k distinct local spaces. This counts axioms; it never names, ranks or selects one. Within one space, A10 locks each content's ray. So opposition between two persisting contents can end only if one of them moves inward or ceases, and the heights and direction angles of a set of contents cannot change. Two records showing an opposition lost without inward motion, or a changed angle pattern, cannot both be accurate records of one A's space: either a record is wrong or the space, and so A, changed (S23). No records can establish that A did not change. Readings compare across spaces only as far as shared structure allows. Geometry (departure, gap, ι) compares as numbers, because every A has the same cone. Directions need an added alignment of poles. With independently declared normalizations and L2 measurements, L3 and V compare across A by sign only.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `Opp p q :⟺ ⟨x_p, x_q⟩ + s_p s_q < 0;  h_p, h_q < 1: Opp p q ⟺ R_p R_q cos Δθ < −1,  R := r/s = 1 + ρ` | Opposition between two expressions depends only on the angle between them and the product of their relative reaches (from the ruled pairing; A7 gives s ≥ 0). |
| `R_p = R_q = 1 ⇒ ¬Opp p q;  directions in one half-open quarter-turn sector Q_k between adjacent poles ⇒ ¬Opp p q` | Surface expressions never oppose, and the four pole sectors are opposition-free. |
| `¬∃ p₁ … p₄ in the slab, pairwise Opp` | One space holds at most three pairwise-opposed contents (four pairwise obtuse vectors are positively dependent, which forces s = 0, where at most three fit). |
| `JointOpp(c,d) :⟺ ∃ k ≤ m, Opp(place_{A_k} c, place_{A_k} d);  N(m) := the largest size of a pairwise JointOpp set` | Cross-axiom relation and joint capacity (ADDED definition). |
| `N(1) = 3;  3^m ≤ N(m) ≤ 4^m;  N(2) ≥ 11;  Θ_Ob := lim N(m)^{1/m} ∈ [√11, 4]` | Super-multiplicative capacity with one open growth constant. N(2) ≥ 11 was checked numerically; N(2) = 11 is conjectured via Hales 1973, still to verify. |
| `k pairwise JointOpp contents ⇒ m ≥ log k / log Θ_Ob ≥ log₄ k` | Counting law: an opposition pattern forces a minimum number of local spaces. |
| `Φ_A(C) := ((h_c)_c, (cos Δθ(c,d))_{c,d}) is constant across moments for persisting C` | The ray fingerprint is invariant within one A's space (A10 across moments). |
| `same contents, dep e ≤ dep e′, dep f ≤ dep f′, Opp(e,f) ⇒ Opp(e′,f′)` | Opposition is an up-set in departure on locked rays, so it ends only by inward motion or ceasing (the pairwise two-routes law; target opp_persists_outward). |
| `Witness(r₀,r₁) :⟺ Φ differs on shared content ∨ some opposition lost with no inward move;  Witness ⇒ ¬∃ one Placement realising r₀ and r₁ accurately` | Two records can be inconsistent with one A's space. |
| `records realisable in one space are realisable with r₀ in space a and r₁ in space b, for any b ≠ a` | No records establish sameness of A, or which A (Padoa-style; S41 kept). |
| `Meaningful(Φ) :⟺ Φ is invariant under every admissible change of the unshared structure;  isometries fixing apex, height and pairing preserve departure, gap and IRV;  rotations about the axis change directions` | Rungs: geometry compares across A (S49, same cone); directions need an ADDED pole alignment. |
| `Rel on L3 pairs invariant under independent admissible n_A, n_B (A11) ⇒ Rel depends only on (sign y₁, sign y₂);  the same for V under independent L2 measurements` | Sign-only floor for readings across A (target cross_L3_sign_only). |
| `common n:  L3_A < L3_B ⟺ rawChange_A < rawChange_B` | With a shared normalization, L3 order reduces to raw-change order, which is already comparable. |

### How the members combine, duplicates, pass-1 flags, cautions, falsifiers carried

**HOW THE MEMBERS COMBINE.** P08-c's ladder places the opposition pattern on its frame-free rung. P08-a gives that invariant its capacity law. P08-b gives its change law inside one space and turns it into a one-way consistency test between records. Merged: one invariant (which pairs of contents oppose), with a capacity law across spaces, a monotone change law within a space, and a map of everything else that can or cannot be compared across A. These are the first statements whose subject is a family of axioms, and they respect S41.

**DISTINCTION.** Opp here is opposition between two expressions. D01's Couple is overlap of two carvings (some interior place opposes both). They are different relations: Opp ⟺ cos Δθ < −a_p·a_q, while ¬Couple ⟺ cos Δθ ≤ cos(ψ_p + ψ_q). The quarter-sector line overlaps D01's 'a quarter-turn apart never opposes'.

**PASS-1 FLAGS.** This is not a repeat. The up-set line is the pairwise analogue of the ruled two-routes law (pass-1 C06 concerns volume, not pairs). The rung structure and the common-n line use known meaningfulness theory (Suppes–Zinnes).

**CAUTIONS.** The capacity bounds are known combinatorics: pairwise obtuse vectors, Shannon zero-error capacity, the strong power of a circular graph. The theory-level content is the reading across congruent spaces that the rulings keep distinct. JointOpp is one of several possible combinations (ADDED). The witness reads more than L3 (places, or at least opposition and inward/outward motion), so it must stay outside the State Law (G16/S44), and it never decides between record inaccuracy and a change of space. P08-b's asymmetry is near-tautological as mathematics; its value is in fixing scope. P08-c is scaffolding (self-score 4); its sign-only floor is a joint consequence of S45 and S28 item 3. The lower-bound constructions use large departures or heights near 1; they survive a cylinder cutoff by using heights near 1.

**FALSIFIERS CARRIED.** Mathematical: four pairwise-opposed places in one slab; a 12-content jointly opposed set for two spaces would refute N(2) = 11. HY-P08a: an application that declares m local spaces finds more than N(m) contents pairwise opposed. Then the coordinate assignment violates the pairing, or more spaces are needed. Systems: mutual-repression cliques in gene-regulatory networks, competitive ecological communities, multi-objective controllers. HY-P08b: witnessed record pairs cluster at logged reference changes or instrument faults. Frequent witnesses in independently certified stable stretches falsify the fit of A10 and the pairing to that mapping. Systems: set-point controlled physical systems, cell populations switched between media. HY-P08c: two independently calibrated instrument suites, under two declared axioms, show a cross-axiom ordering of V magnitudes that survives every admissible re-declaration. That would reveal hidden shared structure, which must then be declared.

**NEAREST PRIOR WORK:** pairwise obtuse vectors (Rankin); Shannon zero-error capacity and the Lovász theta function; Hales 1973 on strong products of circular graphs; Popper's falsification asymmetry; Padoa's method; incomplete invariants; meaningfulness in measurement theory (Suppes–Zinnes 1963; Krantz–Luce–Suppes–Tversky; Narens); Klein's Erlangen programme.

**LEAN:** nothing proved. Targets: joint_capacity_le, no_four_opposed, joint_capacity_two, opp_persists_outward, cross_L3_sign_only.

### Open items served

- cross-axiom frame (a frame-free invariant, its capacity law, and the comparability rungs)
- meaning of the quarter-turn pole spacing (it is exactly the opposition threshold; the pole sectors are opposition-free)
- measurement (a records audit; what a common n or a common L2 measurement would buy)
- normalization formula (what a shared n would buy across A)
- internal motion (opposition changes ride on departure, never on rotation)
- the interior and its residual (caps how many directions can carve against each other pairwise)

### ADDED assumptions

- ADDED: one content may be expressed in several A's spaces, with an independent placement in each
- ADDED definition: JointOpp = opposed in at least one of the spaces (other combinations give other counts)
- ADDED: records show, for shared content, its places or at least its oppositions and inward/outward motion (more than L3 reads; not a reading)
- ADDED: 'accurate records' as in T11; accuracy stays an application matter
- ADDED: meaningfulness with a stated admissible group per rung; independent L2 measurements modelled as strictly increasing rescalings of (0,1]
- ADDED, only if wanted: pole alignment (R3), a common n (R4), a common L2 measurement (R5); none selected
- ADDED empirical reading: an application declaring several spaces declares its opposition measurement per space

### Rulings touched

- A1/S10/S11/S23 (distinct spaces; S23's dichotomy made checkable in one direction)
- A2/S41 (counts axioms, never selects, confirms or identifies A)
- S49 (the same cone and pole spacing for every A)
- CANON 3b pairing and opposition
- A7, A13
- A10 across moments
- A11/S45, S28 item 3 (the sign-only floor)
- G16/S44 (the witness stays outside the State Law)

---

## D10. The polar state space and the exchange law: IRV ≤ 2 × gap, sharp, equality only at the reference; what two records then certify about the interior; and the exchange ratio

**Members:** P09-four-layers-a, P09-four-layers-b, P09-four-layers-c

### Plain statement (merged)

Draw the state space as every place, between base and A's level, that no accounted part of the interior opposes: the bipolar of the ruled interior. In the flat chart from A, this is the cone over P, the convex hull of the base disk and the expressions' chart points. The accounted interior is the cone over the reflected polar of P. The disk, which is the representation, is the only figure equal to its own polar. So the expression side and the interior side are polar partners, with the surface as their common fixed point. This polar drawing contains the hull and shadow candidates. It is the widest admissible drawing that carves no more of the interior than the expressions already do, and it is admissible exactly when no expression sits at A's own level. Under it, the interior residual is at most twice the gap. The factor 2 is exact (one expression approaching the surface), and equality holds only when both are zero, that is, with every expression on the surface. For small relative departures a reverse bound also holds: IRV ≥ (1 − 4ρ_max)·gap. Under the hull and shadow drawings no such bound exists. Records then bracket the interior. A sample of expressions bounds IRV from below, and twice the recorded gap bounds it from above. A record whose sample carves more than twice its own gap contradicts itself. A large enough gap rise between two records forces an interior rise, and hence some appearance or outward move, possibly by unsampled content. The two residuals can move in opposite directions only while the gap ratio stays below 2/(1 − 4ρ_max). The exchange ratio κ_ex = IRV/gap lies between about 1 and 2 for small departures. It is fixed by one number, the directional roughness of the outer front: near 2 when departing contents are isolated in direction, near 1 when departure is spread evenly, like a uniform swelling.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `S#(σ) := dualIn(I(σ)) = {q ∈ slab : ∀ r ∈ I(σ), ⟨⟨r,q⟩⟩ ≥ 0}` | The polar state space (ADDED candidate drawing rule; not selected). |
| `u_e := x_e/s_e;  P(σ) := conv(D ∪ {u_e});  S# = cone from A over P;  I(σ) = cone from A over −P(σ)°;  −P° = D ∖ ⋃_e Seg_e` | In the chart, the expression side is P and the interior side is its reflected polar (D01's figure); the representation is the self-polar disk. |
| `gap#(σ) = (area P − π)/3;  IRV(σ) = (π − area P°)/3` | Both residuals are areas in the base picture. |
| `all h_e < 1 ⇒ S# satisfies A5–A8;  some h_e = 1 with δ_e > 0 ⇒ vol S# = ∞` | Admissible exactly when no expression sits at A's level. |
| `S ⊆ slab, cone ∪ places(σ) ⊆ S, cone ∩ dualIn(S) = I(σ) ⇒ S ⊆ S#(σ);  shadow ⊆ hull ⊆ S#` | Maximality: every drawing that leaves the ruled interior unchanged lies inside the polar drawing. |
| `IRV(σ) ≤ 2·gap#(σ), with equality ⟺ every departure is 0;  sup IRV/gap# = 2` | Exchange law, sharp. For one expression the ratio tends to 2 as it approaches the surface; the constant is the dimension of the direction plane. |
| `ρ_max := max_e δ_e/s_e < 1/4 ⇒ IRV(σ) ≥ (1 − 4ρ_max)·gap#(σ)` | Reverse band for small relative departure (conjectured sharp form gap#/(1 + ρ_max)²). |
| `hull, shadow: sup IRV/gap = ∞` | The pass-1 candidates have no exchange law. |
| `record at s: g_s and Σ_s ⊆ config σ_s;  accurate: g_s = gap#(σ_s) ⇒ IRV(Σ_s) ≤ IRV(σ_s) ≤ 2g_s;  IRV(Σ_s) > 2g_s ⇒ the record is inaccurate or the drawing is not S#` | Record bracket and self-contradiction test (ADDED: a record may carry a sample of expressions). |
| `g_t > (2/(1 − 4ρ_max,t))·g_t′ ⇒ IRV(σ_t) > IRV(σ_t′) ⇒ ∃ c appeared or moved out;  IRV(Σ_t′) > 2g_t ⇒ ∃ c ceased or moved in` | A gap ratio certifies the interior's direction and a content event (with the ruled two-routes law). |
| `Δgap > 0 ∧ ΔIRV < 0 ⇒ g_t/g_t′ < 2/(1 − 4ρ_max,t);  mirror for falls` | Opposite movement is confined to gap ratios near 1 (sharpens pass-1's mixed-window law). |
| `κ_ex := IRV/gap#;  f_σ(θ) := h_P(θ) − 1;  ε := ∫(f′)²/∫f ∈ [0, 1 + ρ_max]` | Exchange ratio and the directional roughness of the front (ADDED names; renamed from P09-c's κ). |
| `(1 − 3ρ_max/2)/(1 + (ρ_max − ε)/2) ≤ κ_ex ≤ 2/(2 − ε);  ρ_max → 0: ε = 2 − 2/κ_ex + O(ρ_max)` | κ_ex is pinned by the roughness (0 violations in 400 random states). |
| `pairwise disjoint opposition arcs ⇒ κ_ex ≥ min_e φ(1 + ρ_e), φ(R) = 2 − (6/5)(R² − 1) + O((R² − 1)²);  uniform front P = (1 + ρ)D ⇒ κ_ex = 1/(1 + ρ)²` | Isolated departure gives κ_ex near 2; evenly spread departure gives κ_ex near 1. |

### How the members combine, duplicates, pass-1 flags, cautions, falsifiers carried

**HOW THE MEMBERS COMBINE.** P09-a is the core: the polar drawing and the exchange law. P09-b composes it with the ruled two-routes law into certificates read from records. P09-c reads the ratio of the two residuals as a shape measure. One lens, one structure: the four layers (interior, representation, expression, record) made exact, with records bracketing the layer that is never recorded directly.

**LINKS.** The interior figure is D01's chart (clusterer's check: ⟨y, u_e⟩ ≤ 1 ⟺ ⟨y, n_e⟩ ≤ a_e, so −P° = D ∖ ⋃Seg_e). The lower half of the record bracket is D02's sampling monotonicity, so D02's ε-net sandwich and the record bracket combine into a two-sided estimate: the sample from below at every depth level, the recorded gap from above. κ_ex and D02's κ_load are two overlap measures with opposite orientation. The polar drawing is not sample-local (its chart figure is a convex hull; clusterer's observation), so in D05's sorting it falls with the hull, yet it alone has an exchange law. Its admissibility fails exactly at A's level, which D04's rule R-a would make automatic. See the drawing-rule ledger in the file header.

**PASS-1 FLAGS.** This builds on pass-1 C01 (the residual identity vol(S Δ Ī) = gap + IRV; the Mahler/Blaschke–Santaló product noted by L01-a and left out of C01) and on C03 (the two-number interface). It is not a repeat: the bipolar as a drawing rule, its maximality, and the additive exchange law with its sharp constant were not in pass 1.

**CAUTIONS.** S# is a third drawing candidate, not a selection (§12, S50). It needs every expression below A's level (an ADDED assumption, or R-a). κ_ex and the bracket inherit every ADDED item of the polar drawing. The exchange law relates levels, not readings: ι never enters L3, V or the State Law. The 45° meaning is relocated (to the self-polar disk), not closed. The candidate itself notes that a short exercise form of the exchange inequality may exist in the literature.

**FALSIFIERS CARRIED.** HY-P09a: with an independently measured envelope under the polar drawing, the measured gap is never below IRV/2. A content near A's level departing (h ≥ 0.8, relative departure ≥ 0.5) while the measured gap is below IRV/2 refutes polar and fits hull. Systems: tracked crystal facets, probe arrays with imaged envelopes. HY-P09b: no self-contradicting record, and no window with gap ratio above 2/(1 − 4ρ_max) in which the interior moves the other way. Systems: probe subsets in a fluid column, tracked grains in a granular pile. HY-P09c: independent localized perturbations give κ_ex near 2, and one coherent mode gives κ_ex near 1. Systems: ring-arrayed probes around a reaction front or a spreading droplet.

**NEAREST PRIOR WORK:** polar bodies and the bipolar theorem; support and radial functions; Cauchy's perimeter formula; mixed areas; the Blaschke–Santaló and Mahler inequalities; stability near the ball; Wirtinger-type ratios; interval estimation and sandwich theorems.

**LEAN:** nothing proved. Targets: polarDrawn, gapPolar, irv_le_two_gapPolar, polarDrawn_maximal, interior_rises_of_gap_ratio, kappa_upper. The first realistic target is additivity on disjoint arcs.

### Open items served

- drawing rule for the state space (a third, derived candidate with a discriminating test)
- the interior and its residual (a size law linking it to the gap)
- H1 encodings (under S#, the never-zero and limit-zero forms transfer between gap and IRV at bounded ρ_max; H1 stays a hypothesis)
- measurement (record bracket, a record self-consistency check, bounds on a quantity never recorded directly)
- governing dynamics (a size-limited opposite-movement law any S27 law must respect under S#)
- internal motion (κ_ex responds to angular redistribution at a fixed gap)
- stigmergy (κ_ex as a test quantity for departure spreading to neighbouring directions; no law selected)
- meaning of the 45° angles (relocated to the self-polar disk, not closed)

### ADDED assumptions

- ADDED: the polar state space S# as a candidate drawing rule (not selected; §12/S50 stays open)
- ADDED: every expression lies below A's level (h_e < 1) wherever S# is used, else A8 fails
- ADDED: finitely many expressions per state (reverse band; unboundedness claims)
- ADDED: a record may carry a sample of expressions as well as a gap
- ADDED: the recorded gap is accurate and the application declares the polar drawing
- ADDED: a declared bound ρ_max < 1/4 at the relevant record
- Flagged as in pass 1: content identity across records
- ADDED names: κ_ex, roughness ε, front excess f_σ

### Rulings touched

- §12, G08/S50 (drawing rule served by a third candidate, not closed)
- A8 (compatible only below A's level)
- CANON 3b limits (ι never enters L3, V or the State Law; the law relates levels, not readings)
- G25/S50, T17 (H1 stays a hypothesis)
- S41 (A only as the origin of the polarity)
- G10/S49 (the 45° remark relocated, not closed)
- G13/S44 (record accuracy stays the application's declaration)
- G16 (still two records only)
- S28 item 2 (a record is a snapshot, not a reading)
- S35 (sampling used as is)
- A12/T12 (κ_ex ranks nothing)
- S28 item 5 ('collective' read as spread along a continuous front of directions)

---

## D11. Compatibility is ranked along one ray: the approved global encoding reverses the interior's order across heights; narrow A12/T12 to S51's words (proposed rule R-b)

**Members:** P10-critic-b

### Plain statement (merged)

The approved encoding ranks compatibility by departure across all contents, as one function of departure (CompatFn). S51's own words rank it 'across all potential expressions of that content', that is, along one ray. Under the global encoding, for every admissible compatibility function, an expression at A's level with a tiny departure counts as more compatible than a base expression with a larger departure. Yet it leaves half the interior unaccounted, while the base expression leaves less. Between any two heights a whole band of pairs is reversed this way, because one expression's carve depends only on its relative departure. Proposed fix R-b: compare compatibility by departure only within one content's ray, exactly as S51 says, keeping full compatibility at zero departure. Then compatibility and interior carving agree on every ray. If a cross-content order is ever wanted, the only one consistent with the interior is the order by relative departure.

### Formal statement (merged; plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `compat(e) = c.f(departure e),  c : CompatFn (f strictly decreasing on [0,∞), f 0 = 1, f > 0)` | The current approved encoding: one function of departure for all contents (A12/T12). |
| `∀ c : CompatFn, 0 < ε < D:  p := (h = 1, r = ε),  q := (h = 0, r = 1 + D) ⇒ c.f(δ p) > c.f(δ q) ∧ ι({p}) = ½ > ι({q}) = F(D)` | The more compatible expression leaves more of the interior unaccounted (target compat_vs_interior). |
| `h₁ > h₂, both < 1:  pairs with δ₂(1 − h₁)/(1 − h₂) < δ₁ < δ₂ have δ₁ < δ₂ but ρ₁ > ρ₂` | The reversal occurs between any two heights, on a band of positive measure. |
| `ι({p}) = F(ρ(p)) with F strictly increasing;  ρ(p) = ρ(q) ⇒ irv{p} = irv{q}` | One expression's carve depends only on its relative departure (pass-1 W7/W8; target irv_single_eq_of_rho). |
| `R-b (proposed narrowing): e₁, e₂ of one content: δ(e₁) < δ(e₂) ⇒ compat(e₁) > compat(e₂);  δ(e) = 0 ⇒ compat(e) = 1;  no cross-content order from departure` | Compatibility ranks the potential expressions of one content, as S51 words it. |
| `under R-b, e₁, e₂ of one content, h < 1:  compat(e₁) > compat(e₂) ⟺ ι({e₁}) < ι({e₂})` | After the fix, compatibility and interior carving agree on every ray. |
| `optional, ADDED: a cross-content preorder with p ≼ q ⟺ ι({p}) ≥ ι({q}) is the ρ preorder;  g(ρ), g strictly decreasing with g(0) = 1, satisfies R-b` | The only cross-content order consistent with the interior is relative departure. |

### How the members combine, duplicates, pass-1 flags, cautions, falsifiers carried

**SINGLETON.** No other Wave 1 candidate addresses the compatibility encoding. It stays separate because it is a rule-change proposal on an approved encoding (S52), with its own decision for Will.

**LINKS.** The nearest cluster is D04: relative departure as the interior's unit, of which the optional cross-content order is an application to compatibility. D10's κ_ex and D02's measures rank nothing (A12/T12).

**PASS-1 FLAGS.** The reversal fact itself is in pass-1 C01's caution (1) and in W8, where it was used only to forbid calling ι compatibility. New: the observation that the approved encoding is stronger than S51's words; the proof that the reversal holds for every admissible CompatFn; the fix drawn from S51's wording; and the uniqueness of the ρ order.

**CAUTIONS (clusterer).** There is no formal inconsistency. ι is ruled never to be called compatibility (3b), so a disagreement between the two orders contradicts no rule. The finding is a mismatch between two notions of closeness to A's ideal, and between an encoding and its source words; whether that matters is Will's call. R-b narrows an approved encoding (a rule change); the cross-content order is optional and ADDED.

**FALSIFIERS CARRIED.** HY-P10b: where an application declares a cross-content compatibility ranking from an independent criterion (for example, how often a content's expressions return to the surface after disturbance), the ranking follows ρ, not departure. It is refuted if, over ≥ 30 tracked contents spanning ≥ 3 heights, the rank correlation with departure exceeds the correlation with ρ by more than 0.2, especially in the reversal band. Systems: granular material settling against a conical wall with tracked grains at fixed heights and bearings; crystal facets relaxing toward a reference form.

**NEAREST PRIOR WORK:** absolute (Löwner/eigenvalue) versus scale-invariant (Hilbert projective metric) comparisons on cones; the cone as 2×2 positive semidefinite matrices with departure = −λ_min.

**LEAN:** nothing proved. Targets: compat_vs_interior, irv_single_eq_of_rho.

### Open items served

- the interior and its residual (its relation to compatibility)
- measurement (a consistency requirement for any cross-content compatibility ranking)

### ADDED assumptions

- ADDED rule R-b: a proposed narrowing of the approved encoding (a rule change, not a new law)
- ADDED and optional: the cross-content order by ρ
- ADDED name ρ (relative departure)

### Rulings touched

- G24/S51 (its wording is the source of the fix)
- A12, T12, CompatFn (S52 geometry item): narrowed from global to per ray
- CANON 3b limit 'ι is never called compatibility' (respected: orders compared, quantities not identified)
- S31 (compatibility is not entailment; untouched)
- D10 Applicable (untouched)
- A10

---
