# P04 · Lens: the 45 degrees without the pairing (deep pass 2, wave 1)

Status: everything here is PROPOSED research. None of it is Obelisk's theory. Rulings are cited by number; every assumption no ruling supplies is marked ADDED. Lean file: `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep2/P04Gauge.lean`. It checks with exit 0, has no `sorry`, and uses only `propext`, `Classical.choice` and `Quot.sound`.

## Summary of the lens result

The lens asked for a meaning of 45° that uses only ruled structure without the pairing, or else a list of the ruled results that break at any other angle. The answer is a theorem, and on its first half it is negative:

- **No pairing-free characterization of 45° exists.** A horizontal stretch by any factor k > 0 keeps height and direction and multiplies axis distance by k. It carries every pairing-free ruled object and result at 45° to the same object and result at slope k. Departure is multiplied by k, so its zero and its order are kept. Volumes are multiplied by k². Ray dominance is kept. Every admissible normalization n becomes an admissible n_k that gives the same L3. So no statement built from volumes, slices, true scales, departure order, the gap, the State Law or the two-routes events can tell 45° from any other slope. (Proved in Lean: `stretch_mem_coneK`, `depK_stretch`, `rayDom_stretch`, `volume_stretch_image`, `residual_stretch`, `volume_coneK`, `transportN_apply`.)
- **Exactly one ruled ingredient breaks the symmetry:** the ruled pairing's clause "height and axis distance in one unit" (3b). Under the stretch, the ruled pairing does not stay itself. It becomes a weighted pairing (`pairK_stretch`), and it equals its own transport only at k = 1 (`pairK_one`). With the ruled pairing held fixed, the zero-coincidence (IRV = 0 ⇔ every departure is 0) fails on both sides of 45°. Above 45°, two places on the surface oppose each other (`surface_opposed_of_gt`). Below 45°, a place at positive departure opposes nothing (`dead_zone_of_lt`). Every other 3b theorem holds at every slope.
- **Consequence.** In G10, "45° sides" carries exactly one piece of information beyond "unit height, base radius 1": that height and horizontal distance are measured in one unit. That is the same information as 3b's "in one unit" clause. The two rulings are one fact stated twice. The meaning of 45° is commensurability: one step of the material/constitutive scale equals one step of departure. Its only ruled consequence is that the interior and the exterior reach zero together at the surface.

The three candidates below are: (a) the gauge theorem with its exact breaking classification (the deep one); (b) a positive characterization through the hemisphere identity, which lifts Archimedes' slice identity to a point map under which departure becomes a focus–directrix excess (Pythagoras inside it, literally); (c) a filter for the open items that says where the 45° can and cannot enter a reading.

---

## P04-45-free-a. The slope gauge: 45° is a unit, not a shape

### Plain statement
Stretch A's space sideways by any factor and every ruled statement that does not use the pairing still holds, word for word, of the stretched cone. The surface, departure's zero and order, the gap's sign, the State Law's verdicts, L3 and V, ray dominance, the appear/cease/in/out events and the two routes are all unchanged. So none of them can say what is special about 45°. The one ruled item that notices the stretch is the pairing at A, because it adds height and horizontal distance in one unit. With that pairing fixed, only 45° makes the interior and the exterior vanish together: a state lies flush on the surface exactly when nothing inside the cone is opposed. At any other slope, one direction of that equivalence fails. Hence "45° sides" and "one unit" are one ruling. The angle means that the material/constitutive scale and the departure scale are commensurable.

### Formal statement (plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `S_k(x, h) := (k·x, h),  k > 0` | ADDED object: horizontal stretch. It keeps height and direction and multiplies axis distance by k. |
| `cone_k := {0 ≤ h ≤ 1, ‖x‖ ≤ k(1 − h)};  cone_1 = cone` | The round cone of slope k with A's apex and slab. At k = 1 it is the ruled cone (G10/S49). |
| `S_k p ∈ cone_k ⇔ p ∈ cone`;  `S_k '' cone = cone_k` | The stretch carries the reference exactly onto the slope-k reference (`stretch_mem_coneK`, `image_stretch_cone`). |
| `dep_k(S_k p) = k · dep(p)` | Departure is multiplied by k. Zero stays zero and order is kept, so A12 and the ruled compatibility order are untouched (`depK_stretch`). |
| `RayDom(S_k p, S_k q) ⇔ RayDom(p, q)` | "Further out on the same horizontal ray" is kept, so Outermost, OuterLE, Appeared/Ceased/Inward/Outward and DomResp are kept (`rayDom_stretch`). |
| `vol(S_k '' E) = k² vol(E)`;  `vol cone_k = k²π/3` | Every volume is multiplied by k² (`volume_stretch_image`, `volume_coneK`). |
| `vol(S_k '' S \ cone_k) = k² vol(S \ cone)` | Every gap is multiplied by k², for any carrier containing the cone (`residual_stretch`). |
| `n_k(x) := n(x/k²)` is admissible (A11);  `n_k(k²x) = n(x)` | Each admissible normalization has a transport that gives the same L3. So L3, V and all four verdicts are the same, and the set of possible readings is the same (`transportN`, `transportN_apply`). |
| `pair(S_k-transport) = pair_k,  pair_k(y,q) := ⟨y₁,q₁⟩/k² + y₂q₂;  pair_1 = pair` | The ruled pairing travels to a weighted pairing. It equals itself only at k = 1. This is the only ruled item that is not stretch-invariant (`pairK_stretch`, `pairK_one`). |
| `k > 1 ⇒ ∃ p, q ∈ cone_k, dep_k p = dep_k q = 0, pair(fromA q, fromA p) < 0` | With the ruled pairing, a wider cone has opposed surface places: zero departure no longer gives zero interior residual (`surface_opposed_of_gt`). |
| `k < 1 ⇒ ∃ p, dep_k p > 0 ∧ ∀ q ∈ cone_k, pair(fromA q, fromA p) ≥ 0` | With the ruled pairing, a narrower cone has a dead zone: positive departure no longer forces interior residual (`dead_zone_of_lt`; the dead zone is dep ∈ (0, (1/k − k)(1 − h)]). |
| `restingInterior_iff`: the truncated cone equals its own dual interior ⇔ k = 1 | The pass-1 rest-point theorem, re-exported (`zero_coincidence_iff`). |
| **Classification.** Slope-free: A1–A13, D1–D10, the State Law, T1–T14, T16–T17, H1, the cylinder candidate (transported), and from 3b: ray dominance, outermost-only, two routes (interior and gap), the certificate, carving ≤ ½, height-independence of carving, vol(SΔĪ) = gap + IRV. 45°-only: irv_eq_zero_iff, zero_sets_agree_*, H1_iff_interior_*, T15 (90°, √2), the round-hemisphere reading of the room. | Which ruled results break at another angle. The answer is only the zero-coincidences and the metric facts. Every 45°-only item needs the one-unit clause. |

The slope-free half of the classification follows because each listed proof uses the cone only through `‖x‖ ≤ coneRadius h`, slab bounds, `RayDom`, homothety about A, or the mirror `x ↦ −x`. Each of these commutes with S_k when the cone radius becomes k(1 − h). For example, `pair_rayDom` and the mirror argument of `carved_single_le_half` never use the slope. The 45°-only half is proved as the two Lean witnesses plus `restingInterior_iff`.

### What it adds
- A proved independence result: the pairing-free theory has a one-parameter gauge family. 45° cannot be read off anything in it.
- An exact list of the ruled results that would break at another angle (they are few), and the list of those that would not (almost all).
- A reduction of the open "meaning of 45°" to one statement: height and departure share a unit. It also identifies G10's angle with 3b's "one unit" clause.
- The one ruled consequence of the angle, in Will's ontology: reality (interior) and expression (exterior) leave zero residual at the same place, the representation (surface).

### What it requires
Only ruled items: G10/S49 geometry, D2 departure, A10–A13, the State Law, A11 for normalizations, and 3b's pairing for the breaking half. No drawing rule, no normalization formula, no dynamics.

### ADDED assumptions
- ADDED: the stretch S_k, the slope-k cone, dep_k, n_k and pair_k as comparison objects. They are research devices, not proposals to change G10.
- ADDED (reading): "a pairing-free statement" means one built from the listed structures. The classification is proved item by item (Lean for the core lemmas; the rest by the commuting argument above), not as a general metatheorem about a formal language.

### Rulings touched or conflicted
- G10/S49: nothing changes. The candidate interprets the open remark and shows that "45°" and "unit height, base radius 1" coincide only in one unit.
- 3b (pairing, "height and axis distance in one unit"): identified as the carrier of the 45°. No change.
- G18/G29 (true scales): the scales are kept. The stretch changes the departure unit relative to the height unit, which these rulings leave free. That freedom is exactly the gauge.
- S41: untouched. Nothing computes an A.
- No conflict.

### Open items served
The meaning of the 45° angles (closed up to the commensurability reading, if Will accepts it); the interior and its residual (why the zero-coincidence is the one place the angle acts); the cross-axis frame (the same exchange rate for every A, because the cone is the same for every A); measurement (an application must declare one unit for height and departure, or its ι is not the theory's ι).

### Enabled theorem (Lean, proved)
`residual_stretch` + `transportN_apply` + `rayDom_stretch` give the **State-Law gauge theorem**. Take any closure-type drawing rule `Dr` with `Dr ∘ S_k = S_k ∘ Dr_k`, and any window with records at t′ and t. The slope-k reading with `n_k` equals the 45° reading with `n`:

`L3 n_k (k²·(gap₀ − gap₁)) = L3 n (gap₀ − gap₁)`, so the verdict, L2, L3 and V are equal.

The breaking half is `surface_opposed_of_gt`, `dead_zone_of_lt` and `zero_coincidence_iff`, all proved.

### Falsifier
- Mathematical: one pairing-free ruled result whose truth changes with k under S_k. This would refute the classification, and the proof attempt would locate it.
- Empirical (HY-a, a claim about mappings, §8). Take an application that measures height and departure with separate procedures and rescales its departure unit by a factor. Every verdict, L3 sign, V and two-routes event it reports must stay the same, and only its ι may change. Check by re-analysis of any recorded mapping, for example an expression panel or an ecological abundance mapping. If a pairing-free output changes, the pipeline hides a metric choice, such as a Euclidean-offset drawing rule (see c). A second, positive check: wherever both axes are naturally measured in one physical quantity, the boundary of fully compatible states should come out at slope 1 in that quantity. Partially polarized light is one case: the Stokes boundary S0 = ‖(S1,S2,S3)‖ has slope 1 in intensity units. Another is 2×2 symmetric positive forms (λ_min = 0 at slope 1 in eigenvalue units). A system whose shared-unit reference boundary has slope ≠ 1 would falsify the reading "45° = one unit" for that kind of mapping.

### Nearest prior work (no search this wave)
- Natural units and c = 1. In a Minkowski diagram the light cone is at 45° because time and space share a unit. The analogue here is exact: the angle is a units statement.
- Dimensional analysis and Buckingham Π: invariance under change of units.
- Klein's Erlangen programme: a property is meaningful when it is invariant under the structure's group.
- Stevens's scale types (G18's true scales). Pass 1's L08 noted O(2) invariance and "departure: the identity only". It did not identify the stretch gauge across slopes or the identity of 45° with the one-unit clause.
- Pass-1 C04 gave three characterizations, all of which assume the common unit.

### Why it could be a breakthrough
It turns the open remark into a settled structural fact. The angle is the theory's single dimensionless exchange constant, the theory's c, and it acts in exactly one place: the coincidence of the interior's zero with the exterior's zero. It also shows that two rulings (G10's angle and 3b's unit) are one, which tightens the axiom base. For every future candidate law it says in advance whether the 45° can matter (c).

### Why it is not known math relabelled
The tools (linear maps, the Haar scaling law) are standard, and the invariance of volume ratios under stretches is folklore. What is new is the content specific to the theory: (1) the transport of the whole ruled State Law, including the admissible-normalization class, the two-routes events and the 3b interior theorems; (2) the exact split of the ruled results into slope-free and 45°-only; (3) the identification of G10's angle with 3b's clause. No prior source states this for this theory, and the classification could have come out otherwise. For example, carving ≤ ½ or height-independence could have been 45°-specific. They are not.

### Self-score: 6/10
It is deep and fully proved at its core, and it answers the lens question exactly. Its risk is that a critic calls the negative half "obvious". The classification and the one-ruling identification are the parts that carry it.

---

## P04-45-free-b. The focal form of departure: the hemisphere identity, lifted to points

### Plain statement
Archimedes' slice identity, already proved here as "the room has a unit hemisphere's slices", is more than a statement about volumes. At 45° there is a map that keeps height and direction and preserves volume. It carries A's whole exterior (the slab outside the cone) onto the slab, and it squeezes the reference surface onto the axis below A. Under this map a place's distance from the axis becomes its straight distance from A, by Pythagoras: axis distance² = new horizontal distance² + depth below A². Departure then becomes "distance from A minus depth below A". The places with equal departure become paraboloids with A as their focus. Will's cylinder wall becomes the unit sphere around A, and the room becomes A's unit half-ball. All of this holds at 45° and at no other slope. In classical-physics terms, each equal-departure surface acts as a mirror that sends lines parallel to the material/constitutive axis to A.

### Formal statement (plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `s := 1 − h` (depth below A);  `r := ‖x‖` | Depth below A's level and distance from the axis. |
| `Φ(x, h) := (√(r² − s²)/r · x, h)` on `E := slab \ interior(cone)` (r ≥ s, r > 0) | ADDED object (the Archimedes–Pythagoras map): same height, same direction, new axis distance ρ = √(r² − s²). |
| `ρ dρ = r dr` at fixed h, so `Φ` is volume-preserving from `E` onto `slab \ axis` | On each level, the annulus outside the cone maps onto a disk with the same area. This is Cavalieri's principle made pointwise. |
| `Φ(refSurface) = axis below A`;  `Φ(cylinder wall) = {‖q − A‖ = 1}`;  `Φ(room) = A's lower unit half-ball` | The representation collapses to the axis. Will's cylinder becomes the sphere around A. The room becomes the hemisphere (the proved slice identity, now pointwise). |
| `‖Φ(p) − A‖ = axisDist(p)` | Pythagoras: ρ² + s² = r². Axis distance becomes distance from A. |
| `departure(p) = ‖Φ(p) − A‖ − (1 − height(p))` | Departure is the focal excess: how much farther from A the image is than its depth below A. |
| `{dep = δ} ↦ {q : ‖q − A‖ = dist(q, plane h = 1 + δ)}` | Equal-departure sets become paraboloids with focus A and directrix the level δ above A. This is C04's "apex rise", now as a focus–directrix law. |
| `gap(S) = vol{q ∈ slab : ‖q − A‖ − depth(q) ≤ D_S(h(q), θ(q))}` for radial S with boundary departure D_S | For radial drawings (C05's class), the gap is the volume of a focal region around the axis below A. |
| At slope k, with the same Euclidean metric: `dep_k(p) = ‖Φ_k(p) − A‖ − depth(p)` for all p ⇔ k = 1, where `Φ_k` uses ρ² = r² − k²s² | The focal law holds only at 45°. Squaring gives `(1 − k)(ks − r) = 0`, so it holds off the surface only when k = 1. |

### What it adds
- A positive characterization of 45° through the hemisphere identity named in the lens: 45° ⇔ the slice identity lifts to a map under which departure is a focal excess (equivalently, under which axis distance becomes distance from A).
- A pointwise reading of Archimedes' "room = hemisphere": the room is A's unit half-ball, point for point and volume for volume.
- A plain answer to "Maybe Pythagoras knew". The 45° is the angle at which the Pythagorean relation r² = ρ² + s² turns axis distance into distance from A, and departure becomes "distance from A minus depth".
- A new geometric picture of the residual: under Φ, a radial state's residual is a region around the axis below A, bounded by confocal paraboloids with focus A. The H1 statement "the gap is never zero" becomes "the focal region never collapses onto the axis".

### What it requires
G10 geometry, D2 departure, the slab (A7), and the research hemisphere identity (`room_slice_eq_hemisphere_slice`). It uses straight distance from A, which is the norm of the ruled pairing (3b), so the common unit is used. By candidate (a), this cannot be avoided.

### ADDED assumptions
- ADDED: the map Φ as an object. It moves places, not content. It keeps rays (height and direction) and so is compatible with A10, but its images are places, not expressions (S13/S49).
- ADDED: Euclidean distance from A (the 3b pairing's norm) as the length used in "distance from A".
- ADDED (for the gap line only): a radial drawing rule (C05's class), which is a candidate, not a selection.

### Rulings touched or conflicted
G10/S49 (gives a meaning, changes nothing); D2 (gives departure a second, equal formula); 3b (uses its norm); S45/G11 (the cylinder becomes the sphere around A, a geometric reason for the candidate, not a ruling); S13/S49 (images are places; the apex is fixed: Φ(A) is not defined, and A stays reserved). No conflict.

### Open items served
The meaning of the 45° angles; the normalization (the cylinder candidate is "A's unit sphere" under Φ); the drawing rule (radial rules become focal regions); the interior and its residual (the room is the exterior mirror of A's ball, as a counterpart of the dual interior).

### Enabled theorem (precise for Lean, not yet proved here)
`focal_departure`: for every `p : Point` with `0 ≤ p.2 ≤ 1` and `1 − p.2 ≤ ‖p.1‖`, `0 < ‖p.1‖`, put `ρ := √(‖p.1‖² − (1 − p.2)²)` and `q := ((ρ/‖p.1‖) • p.1, p.2)`. Then `‖q.1‖² + (1 − q.2)² = ‖p.1‖²` and `‖p.1‖ − (1 − p.2) = √(‖q.1‖² + (1 − q.2)²) − (1 − q.2)`. Also `slice_measurePreserving`: at each height, Φ maps the annulus {s ≤ r ≤ R} onto the disk {ρ ≤ √(R² − s²)} with equal area. The iff at slope k is `(1 − k)(k s − r) = 0` (checked numerically: error 4e-16 at k = 1 and 0.21 / 0.25 at k = 0.7 / 1.4).

### Falsifier
- Mathematical: a slope k ≠ 1 at which a height- and direction-keeping, volume-preserving map makes departure a focal excess. This is ruled out by the algebra above.
- Empirical (HY-b, a mapping claim). Take an application that embeds expressions isotropically, with height and horizontal in one unit, and measures departure two ways: along the ray, and as "straight distance from A minus depth below A" after flattening each level. The two estimates should agree only when the embedding is 45°-calibrated. Systematic disagreement means the application's units are not the theory's. Kind of system: any mapping with an isotropic embedding, for example polarization states (the Stokes cone is natively 45°) or covariance-type data (2×2 positive forms).

### Nearest prior work
Archimedes, *The Method* (sphere + cone balance the cylinder, by slices); Cavalieri's principle; Apollonius's focus–directrix property of the parabola and the reflective property of the paraboloid; the Pythagorean theorem; pass-1 C04 ("apex rise" and the fold); C05 (radial gap form). The difference: none of these give a pointwise, volume-preserving lift of the slice identity to the whole exterior of the reference, under which the theory's ruled departure becomes a focal excess.

### Why it could be a breakthrough
It gives Will's remark a concrete, picturable meaning without self-duality. At 45°, "how far beyond the reference" turns into "how much farther from A than straight below", and the equal-departure sets become mirrors focused on A. It joins three ruled or proved objects (departure, the cylinder candidate, the hemisphere identity) into one map.

### Why it is not known math relabelled
The ingredients are classical. The joint statement is not something in the literature: the specific map, its ray-preserving form (A10-compatible), the identity departure = focal excess, and the proof that this holds only at 45° are specific to this theory's ruled departure. Its weakness is that it uses the common unit, as every characterization must by (a).

### Self-score: 4.5/10
It is a real characterization with a clear picture, but it is interpretive more than generative. Its main payoff is to explain the angle; it does not drive new dynamics.

---

## P04-45-free-c. The covariance filter: where the 45° can enter a reading

### Plain statement
Candidate (a) shows that the ruled State Law never sees the angle. Any future choice for an open item (a drawing rule, a normalization, a driving law, a work law, a compatibility formula) either commutes with the sideways stretch or does not. If it commutes, the 45° stays invisible to every reading made with it. If it does not, the choice secretly sets the angle's meaning, because it measures height against horizontal distance, and it must say so. The convex-hull, shadow and direction-closure rules commute, so under them L3 is the same at every slope. A Euclidean-offset rule ("everything within distance ε of the state") does not commute, so under it the 45° enters L3. This filter selects nothing. It labels which candidates carry the angle.

### Formal statement (plain gloss on every line)

| Line | Plain gloss |
|---|---|
| `Covariant(F) :⇔ F_k ∘ S_k = S_k ∘ F` for the slope-k instance `F_k` | ADDED predicate: a candidate commutes with the stretch. |
| `Covariant(convexHull)`, since `S_k '' convexHull X = convexHull (S_k '' X)` (S_k is linear) | The hull rule commutes. |
| `Covariant(shadowCl)`, `Covariant(Cdir)` | The shadow rule (hulls with the cone) and the direction closure at A commute, because S_k fixes A and the axis and is linear. `Cdir` is written with the pairing twice, but a double dual is the closed conic hull at A, which is the same for every nondegenerate pairing. So `Cdir` is pairing-free in content, and covariant. |
| `Reach_k(q,p) :⇔ ‖q₁ − p₁‖ ≤ k(p₂ − q₂)`;  `Covariant(reachCl)` with the slope-k reach | The reach rule commutes when its hung cone is the reference's own slope. |
| `Off_ε(X) := slab ∩ ((X ∪ cone) + B_ε)`;  `¬Covariant(Off_ε)` | The Euclidean ε-offset rule does not commute. For the no-expression state, gap(Off_ε, k)/k² → ∞ as k → 0. |
| Theorem: `Covariant(Dr) ⇒ ∀ window, verdict_k = verdict ∧ L3_{n_k} = L3_n ∧ V_k = V` | Under a covariant rule, every reading is the same at every slope (from a). |
| Theorem: `Covariant(rate law f) ⇒` H1-type conclusions (`H1_of_lipschitz`) transport | Covariant candidate dynamics keep their conclusions at every slope. |
| Label: a non-covariant candidate must state "uses one unit for height and horizontal distance (45° active)" | ADDED bookkeeping rule for candidates. It selects nothing (S27). |

### What it adds
A selection-free admissibility label for every open item. It says in advance whether a proposed law is blind to the angle or quietly uses it. It answers "where would the 45° matter?" for the drawing rule, the normalization and the governing dynamics.

### What it requires
Candidate (a) (proved core), the existing candidate drawing rules (`hullSpace`, `shadowSpace`, `Cdir`, `reachCl`), and A11.

### ADDED assumptions
- ADDED: the predicate Covariant and the labelling convention.
- ADDED: the ε-offset rule, only as a contrasting example. It is not proposed.

### Rulings touched or conflicted
S27 (no law selected: the filter labels, it does not choose); §12 and S50 (the drawing rule stays open); G11/S45 (the cylinder candidate is covariant once transported); S31 (a candidate's added law stays outside the general theory). No conflict.

### Open items served
Drawing rule; governing dynamics; normalization; measurement; the meaning of 45° (it locates where the angle can act).

### Enabled theorem (precise for Lean)
`hull_covariant`: `S_k '' convexHull ℝ X = convexHull ℝ (S_k '' X)`, via `LinearMap.image_convexHull` with `stretchL`. Then `reading_gauge_hull`: for finite expression sets X₀, X₁ and any admissible n, `L3 (transportN k hk n) (k²·(gapOf hull X₀ − gapOf hull X₁)) = L3 n (gapOf hull X₀ − gapOf hull X₁)`, with `gapOf` at slope k computed against `coneK k`. The core pieces (`volume_stretch_image`, `residual_stretch`, `transportN_apply`) are proved in P04Gauge.lean. Unproved here: the offset non-covariance in its divergent form, which is stated as a claim.

### Falsifier
- Mathematical: a hull-rule window whose L3 sign differs between slopes under transported n. This is excluded by the theorem.
- Empirical (HY-c). Take two applications that map the same system, one with a covariant drawing rule (hull) and one with a Euclidean-offset rule. Their L3 signs should agree under a change of the departure unit only in the hull pipeline. Re-analyse recorded mappings (for example ecological community snapshots or expression panels) with the departure unit doubled. A sign flip under the hull rule would falsify the theorem's applicability, meaning the pipeline is not computing what it declares.

### Nearest prior work
Equivariance and covariance principles in physics (general covariance; Curie's principle as used in pass-1 C14); affine invariance of convex hulls; pass-1 L08's O(2)-invariance of readings. The difference: the group here is the stretch family across slopes, which changes the reference itself, and the output is a labelling of open-item candidates by whether they use the angle.

### Why it could be a breakthrough
It makes the 45° operational for the open items. Before a drawing rule or a dynamics is ever ruled, Will can see whether that choice gives the angle any work to do. A finding of note: the two drawing candidates already on the table (hull, shadow) give it none.

### Why it is not known math relabelled
Covariance is a standard idea. Applying it to the theory's open items, with the specific verdict that hull, shadow, Cdir and the slope-matched reach are angle-blind while offset rules are not, is new. So is the theorem that readings under covariant rules are slope-invariant.

### Self-score: 3.5/10
It is useful bookkeeping that follows from (a). It is not deep on its own.

---

## Notes for wave 2
- (a) is the lens's main result. (b) and (c) depend on it: (b) is the positive face (what the one-unit clause buys geometrically), and (c) is the operational face.
- It does not re-propose C04. C04's three characterizations all assume the common unit; (a) proves that they must, and that the angle carries nothing beyond it.
- Side computation for C01 (checked by Monte Carlo): a ring state (one height h, every direction, axis distance r) carves ι = 1 − ((1 − h)/r)². Under (b)'s map this is sin² of the polar angle of the ring's image seen from A.
