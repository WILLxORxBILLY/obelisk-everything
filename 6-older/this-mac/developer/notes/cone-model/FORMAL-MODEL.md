> **Superseded for the space by `THE-SPACE.md` (model version 7, 2026-11-08).** That document is the model: one meaning for every coordinate, inside and outside the cone, with proofs and `py/test_space.py`. This file is kept as the history of versions 1 to 6; its Lemmas 1-2 and §12 are cited there.

# The cone model of a localized social system: definitions, theorems, proofs

Agent-written, 2026-11-07, in the Raphael Rooms session. This is this session's own model, kept apart from the playground session's files in `notes/ontology-cube/`. Billy's rulings it rests on are recorded verbatim in `notes/ontology-cube/RULINGS-cone-20261107.md`.

Version 2, same day: the equidistant-cone gap is closed (§4B), and results from the two playground sessions are folded in where they bear on the cone (§3A, §4C, §6B), each with its provenance. Their files are `notes/ontology-cube/BLM-DYNAMICS-RESEARCH.md`, `FORMAL-FOUNDATIONS-PASS-2.md`, `README.md`, `layouts/DENSITY-MODEL.md` and the page `cube.html`.

Version 3, 2026-11-08, on Billy's order: "why don't we update it to reflect both what we built as well as some semblance of obelisk?" Two stipulations are added (S8, S9) and a new section, §10, folds in what of Obelisk fits, says what does not, and records how each open conflict in `../reconciliation-20261107/CONFLICTS.md` is treated. Version 2 is kept unchanged as `legacy/FORMAL-MODEL-v2.md`. Obelisk was read from the public preview and local files only; the private repository `Obelisk_real` was not reachable.

Version 4, 2026-11-08, same day, on Billy's word. Asked "Should I rework version 3 this way, so facts sit inside and their projected expressions sit on or outside the cone?", he answered: "yes. where the outside of the cone is the hyperbolic space". Facts now sit inside the cone; each is projected outward to its expression; the inside of the cone is flat and the outside is the hyperbolic space. S6 and S9 are revised in place and §11 gives the new geometry, the projection, and which earlier results it supersedes. Version 3 is kept unchanged as `legacy/FORMAL-MODEL-v3.md`.

Version 5, 2026-11-08, same day: §12 proves Billy's hypothesis that reality shares an asymptotic surface with the ordinal space, under the light-cone reading of the inside (Premise L), and shows it fails under the Euclidean reading. Version 4 is kept as `legacy/FORMAL-MODEL-v4.md`.

Version 6, 2026-11-08: Billy took the light-cone reading ("Yes, take it"), after the six-strand literature survey in `survey-20261108/`. §13 records it and the survey's corrections to §12; §12's text below is kept with correction notes inline. Version 5 is kept as `legacy/FORMAL-MODEL-v5.md`.

Every statement below carries one of four tags.

- **[S]** Stipulated. Billy's ruling, taken as an axiom of the model. Not argued.
- **[M]** Mathematical. Proved here from the stipulations and standard mathematics, or a named theorem cited with its source.
- **[E]** Empirical. A finding from the research reports (scratchpad folder `cone-research`, files A to H). Could be false without touching the mathematics.
- **[I]** Interpretation. A reading of a theorem in the model's vocabulary. The theorem holds whether or not the reading is accepted.

A reader checking the proofs needs only the [S] statements and standard mathematics. Nothing tagged [E] or [I] is used in any proof.

---

## 0. Notation

- F: the set of facts, actual and possible. A fact is a bearer having a property.
- c = (x, y, z): F → [0,1]³, the coordinate map. x answers "how firmly does the fact hold" (0 contingent, 1 necessary). y answers "what makes it correct" (0 material: it answers to something independent; 1 constitutive: other things answer to it). z answers "who bears it" (0 one individual, 1 an irreducible plurality).
- A ∈ F: the axiom of the localized social system under study.
- d = 1 − y: depth below the constitutive ceiling.
- log is the natural logarithm.

## 1. Stipulations

**S1 (clean axes).** c is total, and no coordinate is a function of the other two. Billy, 2026-11-07: "presuming that x y and z represent a perfectly clean set of ontological dimensions."

**S2 (the apex).** c(A) = (1/2, 1, 1/2). Billy: "A is maximally constitutive and at the center of the other two axes." Two parts of this are no longer bare stipulation. (i) y(A) = 1 follows from the playground's pass-2 theorem once A is read as the system's reference, which is how Billy defined it: "what the activation of the space is oriented about" (Theorem 6B.1 below). (ii) The centre position in z is no longer in tension with the literature: pass 2 shows a single-bearer control system has a y = 1 component with z = 0, so a maximally constitutive fact need not sit at the many end (§6B, item 2). Only "at the center" in x and z remains a pure ruling. In the playground's centred coordinates on [−1, 1] the apex is (0, 1, 0); this document keeps [0, 1] and the map is v′ = 2v − 1.

**S3 (the axiom is contingent).** x(A) < 1. This is contained in S2 and is the only part of S2 that the proofs use.

**S4 (the surface is ideal).** The cone surface is not the system's actual facts. It is the locus of what would follow from A if carried perfectly down from constitutive to material. Billy: "the cone surface is a reference point. it is a representation."

**S5 (width is a count).** The cross-section area at depth d is proportional to N(d), the number of distinct facts at that depth that represent A. Billy: "the number of representations of the axiom itself as it approaches the apex is fewer and fewer."

**S6 (geometry).** Each horizontal slice (fixed y) of the cube carries the hyperbolic metric of constant curvature −1, with the apex's (x, z) as origin, and the shape is a straight cone. Billy, asked "Which geometry for the firmness-bearer plane?": "Hyperbolic, cone."

*Revised in version 4.* Billy, 2026-11-08: "where the outside of the cone is the hyperbolic space". Outside the cone each slice has constant curvature −1; inside it each slice is flat; the two are joined smoothly at the cone's surface (Definition 11.1). The flat inside was first the agent's reading; Billy confirmed it on 2026-11-08: "yeah i would say the inside is ordinary space" (§11, Reading 11.0). Results of §§3 to 6A that assume the whole slice is hyperbolic describe version 2's geometry; §11.2 lists which still describe the model.

**S7 (depth is flat).** The vertical coordinate y keeps the scale of its declared measure, and the three-space is the product H² × R. Formerly an agent assumption awaiting a ruling. Billy, 2026-11-07, declined to rule by fiat: "we'll let the formally proven work do the talking." Section 4A proves that the alternative, stretching depth the way the plane is stretched, contradicts S4 and S6, and that within product geometries the depth scale is a matter of the declared measure for y, not of geometry. S7 is therefore a theorem plus a definition, kept here as a labelled item so the dependency table still reads.

**S8 (45°, from Obelisk).** Measured in the product metric of H² × R, with depth in curvature units, the cone's sides make 45° with its axis: the cone's radius at depth equals that depth. Billy, 2026-09-30, in Obelisk: "okay what i had in my head is that it is a perfect right cone, where the two acute angles are each 45 degrees." This fixes the slope and leaves one number free: H, the depth of the material floor in curvature units. In this document's coordinates (d in [0, 1]) the cone of Definition 4.1 then has κ = H; on the page (d in [0, 2]) its slope is H/2. See §10.1.

**S9 (no fact inside the cone, from Obelisk).** Every fact of the system lies on or outside the cone; the interior is accounted, never occupied. Billy, 2026-10-09, in Obelisk (S13): "'Expression' is the fundamental unit within the geometric space that is being filled outside of the theoretical cone." The origin record of 2026-09-30: inside the cone is impossible because the surface is optimal, and Billy named the alternative "negative scaffolding" and rejected it. Version 2 let facts lie anywhere, which was an agent construction; a ruling stands over an agent construction under the reconciliation protocol, so version 3 adopts S9. The apex A is on the cone (ρ = 0 = depth 0). See §10.3.

*Revised in version 4.* Billy, 2026-11-08: "i'm wondering if what is true is that facts sit inside the cone and then they are somehow mathematically projected into the outerspace, where things are normative and deontic in a sense", then "yes". Facts sit on or inside the cone. Their expressions, Obelisk's unit, sit on or outside it. Obelisk's ruling that nothing sits inside is kept as a ruling about expressions, which is what its words name ("'Expression' is the fundamental unit ... being filled outside of the theoretical cone"). Definition 11.4.

## 2. The coordinate map carries no content

**Lemma 1 [M] (points are shared).** There exist distinct facts f ≠ g with c(f) = c(g).

*Proof.* By S3, x(A) < 1. By the definition of x, a fact with x below 1 fails under some counterfactual supposition. So there is a supposition S under which A does not hold and some other positing A′ orients the local system in A's place. A′ is a positing, so y(A′) = 1. A′ is fixed inside its own system and could be otherwise from outside, which is the same standing A has, so x(A′) = x(A). A′ is borne as A is, so z(A′) = z(A). Hence c(A′) = c(A) and A′ ≠ A. ∎

**Lemma 2 [M] (consequence is not a coordinate).** Let C(A) ⊆ F be the set of facts that follow from A. There is no set S ⊆ [0,1]³ with C(A) = c⁻¹(S).

*Proof.* Suppose such S exists. Then c(f) = c(g) implies f ∈ C(A) iff g ∈ C(A). Take f = A and g = A′ from Lemma 1. A ∈ C(A). A′ replaces A under the supposition, so A′ is incompatible with A and A′ ∉ C(A). But c(A) = c(A′). Contradiction. ∎

**Corollary 2.1 [M].** The cone surface is a locus of positions, not a set of facts. Every point on it is shared by facts that follow from A and facts that do not.

*Proof.* Immediate from Lemma 1 applied at any point: the construction in Lemma 1 uses only that the three coordinate questions take stability, direction of answerability and bearer structure as inputs, never content, so it runs at any point of the cube. ∎

**Corollary 2.2 [M] (what "outside" can mean).** For a fact f of the system at depth d, the only statement about f's relation to the cone that is readable from c(f) is whether the distance of (x(f), z(f)) from the apex's (x, z), in the slice's metric, exceeds the cone's radius at depth d.

*Proof.* By Lemma 2 no content relation to A is a function of c(f). The cone at depth d is, by definition, the disc of a certain radius about the origin in that slice. Membership of a point in a disc about the origin is decided by its distance from the origin and nothing else. ∎

## 3. Hyperbolic geometry of a slice

Standard facts about the hyperbolic plane H² of curvature −1, each with a one-line derivation.

**Fact 3.1 [M] (circumference).** A circle of hyperbolic radius ρ has length 2π sinh ρ.

*Derivation.* In geodesic polar coordinates about any point, the metric of curvature −1 is ds² = dρ² + sinh²ρ dθ². The circle ρ = const has length ∫₀^{2π} sinh ρ dθ = 2π sinh ρ. (Any text on hyperbolic geometry; for example Anderson, *Hyperbolic Geometry*, 2nd ed., §5.)

**Fact 3.2 [M] (area of a disc).** The disc of hyperbolic radius ρ has area

  Area(ρ) = ∫₀^ρ 2π sinh t dt = 2π(cosh ρ − 1) = 4π sinh²(ρ/2).

*Derivation.* Integrate Fact 3.1 in ρ. ∎

**Fact 3.3 [M] (asymptotics).** Area(ρ) = π e^ρ (1 + O(e^{−ρ})) as ρ → ∞, and Area(ρ) = πρ² (1 + O(ρ²)) as ρ → 0.

*Derivation.* 2π(cosh ρ − 1) = π(e^ρ + e^{−ρ} − 2). Both limits follow by expansion. ∎

**Fact 3.4 [M] (the Poincaré disc picture).** In the Poincaré disc model {|w| < 1} with metric ds = 2|dw| / (1 − |w|²), a point at hyperbolic distance ρ from the centre sits at Euclidean radius |w| = tanh(ρ/2). The boundary circle |w| = 1 is at infinite hyperbolic distance.

*Derivation.* Along a ray from the centre, ρ = ∫₀^r 2 dt/(1 − t²) = 2 artanh r, so r = tanh(ρ/2). As r → 1, ρ → ∞. ∎

**Fact 3.5 [M] (the unit square as a picture).** There is a conformal bijection from the open unit disc onto the open unit square (Riemann mapping theorem; explicit by a Schwarz–Christoffel integral). Pulling the Poincaré metric back along it makes the open square a model of H² whose four sides and four corners are at infinite distance.

*Remark.* Which bijection is used is a drawing choice. Nothing below depends on it, since every statement is made in hyperbolic distance, not in drawn coordinates.

**Fact 3.5′ [M + definition] (two admissible pictures, and the one the page uses).** Two pictures of a slice are consistent with S6. (a) The conformal square of Fact 3.5: every point of the open square is a position, and the sides and corners are ideal. (b) The Poincaré disc inscribed in the square: positions are the points with x² + z² < 1, the circle is ideal, and the square's corners are outside the model altogether. The rebuilt page (`model/SPEC.md` §2) uses (b), because its formulas (Fact 3.4, the Möbius chart of Theorem 3A.1, the circle formula) are exact in the disc and only exist implicitly in the square. The two pictures are isometric models of the same plane but they assign different drawn coordinates to the same position, so model coordinates written for one are not valid for the other without the conformal map between them. Consequence for data: the playground's coordinates were assigned on the square ([−1, 1]² with no disc constraint), and several of its recorded means lie at x² + z² ≥ 1; under picture (b) those are not positions. This is recorded as open item 11 in `../ontology-handoff-20261107/HANDOFF-CAPSULE-20261107.md` and is a reconciliation decision for Billy, not something either document settles.

**Remark 3.6 [M] (independence survives).** Putting a metric on a slice does not make x a function of z or the reverse. S1 concerns the coordinate functions. The metric concerns distances between points. The two are logically separate.

## 3A. The geometry fixes the numbering of x and z

Pass 2 of the playground finds that the scale of x is conventional: any strictly increasing renumbering of the necessity levels preserves every theorem of possibility theory (their §1.4, open problem 1). The same holds for z. Inside the cone model that freedom shrinks.

**Theorem 3A.1 [M, proof sketched + definition] (the chart is fixed up to isometry).** Declare, as part of S6, that the (x, z) chart of a slice is one in which the hyperbolic metric takes the standard conformal form of the square model (the pull-back of the Poincaré metric along a fixed conformal bijection, Fact 3.5). Then two admissible charts differ by an isometry of H² composed with that bijection. In particular the freedom to renumber x and z independently by arbitrary monotone maps is gone: only the three-parameter isometry group remains, and by Theorem 6.3 every isometry preserves the cone's slope.

*Proof.* If two charts both put the metric in the same standard form, the transition map between them is an isometry of H² written in the standard model. The isometries of H² form a three-parameter Lie group (PSL(2, R)). A coordinate-wise monotone renumbering (x, z) ↦ (f(x), g(z)) with f, g arbitrary is an isometry only in the trivial cases that are already in that group, since isometries of the Poincaré model are Möbius maps and do not act coordinate-wise except for reflections and the identity. ∎

**Consequence 3A.2 [M].** Pass 2's open problem 1, that 0.7 on x "carries its rank and nothing more", is answered inside this model for the pair (x, z) jointly: once S6 is declared, the numbers carry distance. What the model cannot do is justify S6 from the axis measures themselves. S6 is a ruling, and 3A.1 says what it buys.

**Caution 3A.3 [M].** The theorem fixes the joint chart of the slice, not the vertical axis. Depth keeps the scale of its declared measure (§4A).

## 4. The cone

**Definition 4.1 [S6, S7].** Fix κ > 0. The cone K_κ is the set of points (x, y, z) in the cube, with d = 1 − y, whose hyperbolic distance from the apex's (x, z) in the slice at height y is at most κ d. Its surface ∂K_κ is where equality holds. κ is the slope; the half-angle at the apex is arctan κ in the product metric of H² × R.

**Theorem 4.2 [M] (the count law of a straight hyperbolic cone).** Under S5 and Definition 4.1, with a representations occupying unit hyperbolic area each,

  N(d) = Area(κ d) = 2π(cosh(κ d) − 1),

so N(d) = π e^{κ d}(1 + O(e^{−κ d})). The exponential rate of representations is

  λ := lim_{d→∞} (1/d) log N(d) = κ.

*Proof.* S5 says area is proportional to N; choose the unit so the constant is 1. Definition 4.1 says the cross-section at depth d is a hyperbolic disc of radius κ d. Fact 3.2 gives the area. Fact 3.3 gives the asymptotics, and (1/d) log(π e^{κ d}(1 + o(1))) → κ. ∎

**Theorem 4.3 [M] (the same cone in a Euclidean slice has zero rate).** If the slice carried the Euclidean metric instead, a straight cone of slope κ would give N(d) = π κ² d², and λ = 0.

*Proof.* Euclidean disc area is πr² with r = κ d. (1/d) log(π κ² d²) → 0. ∎

**Corollary 4.4 [M] (cone versus horn is a choice of metric, given λ > 0).** Let N(d) have exponential rate λ > 0. In a Euclidean slice its radius r(d) = √(N(d)/π) grows as e^{λ d / 2}, a horn. In a hyperbolic slice the same N(d) is a straight cone of slope λ, up to a bounded correction.

*Proof.* Euclidean: immediate from πr² = N. Hyperbolic: invert Fact 3.2, ρ(d) = 2 arsinh(√(N(d)/4π)). For N = π e^{λ d}(1 + o(1)), ρ(d) = λ d + o(1). ∎

**Theorem 4.5 [M] (no saturation).** For every finite depth d, the cone's cross-section has finite area 2π(cosh(κ d) − 1), while the slice has infinite area. So at every depth the set of positions outside the cone is non-empty and has infinite area. In the drawn cube the cone's radius at depth d appears as tanh(κ d / 2) times the drawn radius of the slice, which is below 1 for every finite d.

*Proof.* Finite area from Fact 3.2. Infinite area of H²: Area(ρ) → ∞ as ρ → ∞. Complement has infinite area. Drawn radius from Fact 3.4. ∎

**Corollary 4.6 [M] (the corners are ideal points).** The positions x ∈ {0, 1} and z ∈ {0, 1} are at infinite hyperbolic distance from any interior point. No fact at finite distance from the apex occupies them.

*Proof.* Fact 3.5: the sides and corners of the square are the ideal boundary. ∎

**Interpretation 4.7 [I].** Pure necessity, pure contingency, pure singularity and pure plurality are limits, not positions. The necessary-constitutive corner, which earlier analysis found populated only on a contested assumption, is here a limit point by construction.

## 4A. Why depth is not stretched: a theorem, not a ruling

The plane at each level is hyperbolic (S6). Should the vertical axis be hyperbolic too, making the whole space H³, or stay a flat factor, making it H² × R? This section shows that only the second is consistent with S4 and S6.

**Theorem 4A.1 [M] (a straight cone in H³ has bounded reach).** In hyperbolic 3-space, let a cone be the union of geodesic rays from an apex making angle θ ∈ (0, π/2) with a fixed axis geodesic. Then the foot of the perpendicular from any point of the cone onto the axis lies at axial distance s with

  tanh s = tanh t · cos θ,

where t is the point's distance from the apex. Hence s < s_max := artanh(cos θ) for every point of the cone, and the perpendicular distance r from the axis grows without bound, sinh r = sinh t · sin θ.

*Proof.* Use the hyperboloid model: points of H³ are vectors P with ⟨P, P⟩ = −1 in Minkowski form ⟨a, b⟩ = −a₀b₀ + a₁b₁ + a₂b₂ + a₃b₃, and cosh of the distance between P and Q is −⟨P, Q⟩. Put the apex at p₀ = (1, 0, 0, 0), the axis direction u = (0, 1, 0, 0), and a perpendicular direction v = (0, 0, 1, 0). The axis is Q(s) = cosh s · p₀ + sinh s · u. A ray at angle θ has direction w = cos θ · u + sin θ · v, and its point at distance t is P = cosh t · p₀ + sinh t · w. Then

  −⟨P, Q(s)⟩ = cosh t cosh s − sinh t cos θ sinh s.

The foot of the perpendicular minimises this over s. Differentiating in s and setting to zero gives cosh t sinh s = sinh t cos θ cosh s, that is tanh s = tanh t cos θ. Since tanh t < 1, s < artanh(cos θ). At that s the minimal value is cosh r with cosh r = cosh t cosh s − sinh t cos θ sinh s; substituting tanh s = tanh t cos θ and simplifying with cosh² − sinh² = 1 gives sinh r = sinh t sin θ. ∎

(Checked numerically on 2026-11-07 for θ = 0.3, 0.7, 1.2 and t up to 12: the axial foot converges to artanh(cos θ) to four decimals and the perpendicular distance matches arsinh(sinh t sin θ).)

**Corollary 4A.2 [M] (H³ is excluded).** Suppose the three-space were H³ with the apex at a point and depth measured along the axis geodesic. By S6 the shape is a straight cone, hence a geodesic cone of some half-angle θ. By Theorem 4A.1 no point of it lies at axial depth beyond s_max = artanh(cos θ), a finite number. Depths below s_max have no ideal surface at all. That contradicts S4, which requires the surface to run from the apex down the whole continuum to the material floor. Therefore the depth axis cannot be stretched hyperbolically along with the plane. ∎

**Remark 4A.3 [M].** The contradiction is not an artefact of the choice of angle. s_max is finite for every θ in (0, π/2). It tends to infinity only as θ → 0, the degenerate cone that is a single line, which has zero width and violates S5.

**Remark 4A.4 [M] (what a stretched depth would need instead).** One could save a hyperbolic depth by replacing "straight cone" with a surface of constant distance from the axis that widens by a rule, a cone built from equidistant curves rather than geodesics. That is a different stipulation from S6, and nothing in Billy's rulings asks for it. It is recorded here so a panel sees the door and sees that it was not taken.

**Theorem 4A.5 [M] (in a product geometry, depth scale is the declared measure).** Let the three-space be H² × R with any smooth monotone reparametrisation of depth, d′ = φ(d), φ(0) = 0, φ′ > 0. A straight cone in the (d′) coordinates, ρ = κ′ d′, is the set ρ = κ′ φ(d) in the original depth. Its count law is N(d) = 2π(cosh(κ′ φ(d)) − 1), and its exponential rate in d is κ′ · lim φ′(d) when that limit exists. In particular, if φ is affine, φ(d) = a d, the cone is straight in both coordinates with κ = κ′ a.

*Proof.* Substitute d′ = φ(d) into Definition 4.1 and Theorem 4.2. The rate follows from (1/d) log N(d) = (1/d)(κ′ φ(d) + O(1)) → κ′ lim φ(d)/d = κ′ lim φ′(d) by l'Hôpital when the limit exists. ∎

**Consequence 4A.6 [M + definition].** Once a measure for y is declared (the reconciled model takes it as the share of a fact's content that ceases when no bearer treats it as holding, a number in [0,1]), depth d = 1 − y has a definite scale, and "flat" means flat in that scale. Any other spacing of depth is a reparametrisation, and by Theorem 4A.5 it leaves the cone a cone and only rescales κ. So there is no further geometric fact to settle about the vertical axis. What remains is the declared measure for y, which is a measurement question, not a geometric one.

**Why this matters for the model.** The plane's hyperbolic stretch is a substantive choice with consequences (no saturation, corners as ideal points). The depth axis admits no such choice: stretching it hyperbolically destroys the cone, and any milder stretch is a change of units. The material floor is therefore at finite depth from the apex, and the system reaches it, with the cone's cross-section there finite in hyperbolic area and still strictly inside the slice.

## 4B. The gap closed: two readings of "straight", one count law

Remark 4A.4 recorded a door: a cone whose radius grows linearly with axial depth, built from equidistant curves rather than geodesics, might live in a hyperbolic depth. This section walks through that door and shows it leads to the same room.

**Definition 4B.1.** Two readings of S6's "straight cone" with apex a and axis geodesic ℓ:
- (G) the geodesic cone: the union of geodesic rays from a making a fixed angle θ with ℓ;
- (L) the linear cone: at each point of ℓ at axial distance s from a, the disc of radius κ s in the totally geodesic surface through that point orthogonal to ℓ.

**Theorem 4B.2 [M] (the readings coincide exactly in H² × R).** In H² × R with ℓ the vertical line through a, (G) with angle θ and (L) with κ = tan θ are the same set. In H³ no choice of θ and κ makes (G) and (L) coincide, and (G) is not of form (L) for any function of s at all.

*Proof.* In H² × R the metric is a product, so a geodesic from a is (ρ, d) = (t sin θ, t cos θ) in (hyperbolic radius, depth), which gives ρ = tan θ · d, linear. The orthogonal surface at depth d is the slice H² × {d}, and the geodesic cone meets it in the disc of radius d tan θ. So (G) = (L). In H³, by Theorem 4A.1, a geodesic ray at angle θ has axial foot s < s_max and perpendicular distance r with sinh r = sinh t sin θ, so r → ∞ as s → s_max: r is not a function of s that is defined for all s, let alone linear. ∎

**Theorem 4B.3 [M] (the count law does not care).** Under (L) in either H² × R or H³, the cross-section at axial distance s is a hyperbolic disc of radius κ s, so N(s) = 2π(cosh(κ s) − 1) and the exponential rate is κ.

*Proof.* In both spaces the surface orthogonal to the axis geodesic at a point is a totally geodesic copy of H² (in H² × R it is a slice; in H³ it is a hyperbolic plane). The set of points in it at distance at most κ s from the axis point is a hyperbolic disc of that radius. Fact 3.2 gives its area. ∎

**Corollary 4B.4 [M] (the gap is closed).** Every theorem of this document that is stated in terms of N(d) (4.2, 4.5, 6A.1, 6A.2, and the empirical comparisons of §7) holds under either reading of "straight" and in either candidate three-space, provided the cone has linear radius in axial depth. The readings differ only in (a) whether the generators are geodesics and (b) distances between facts at different depths, and no stipulation constrains (b). Reading S6 as (G), the only consistent three-space is H² × R (Corollary 4A.2 and Theorem 4B.2). Reading it as (L), both spaces give identical counts. There is therefore no measurable content in the choice that a panel could demand be settled, and the model adopts H² × R because it is the one space in which "straight" is unambiguous. ∎

(Checked numerically on 2026-11-07: along an H³ geodesic at θ = 0.7 the ratio r/s runs 0.89, 1.05, 1.68, 2.57, 3.54 as t goes 0.5 to 4, confirming non-linearity and the blow-up at s_max ≈ 1.008.)

## 4C. Generalisations the playground's work requires

**Two-part z.** Pass 2 recommends z = (z_G, z_S): a grounding-irreducibility measure over the bearers' joint state and a bearer-standing measure from coalition structure. If adopted, a slice has three coordinates (x, z_G, z_S) and S6 makes it hyperbolic 3-space.

**Theorem 4C.1 [M] (count law in an n-dimensional slice).** If each slice is H^n with the cone of linear radius κ d, then N(d) equals the volume of the hyperbolic n-ball of radius κ d, whose exponential rate is (n − 1)κ. For n = 2 this is Theorem 4.2. For n = 3, N(d) = π(sinh(2κ d) − 2κ d) and λ = 2κ.

*Proof.* The volume of a ball of radius ρ in H^n is Ω_{n−1} ∫₀^ρ sinh^{n−1} t dt, where Ω_{n−1} is the area of the unit (n−1)-sphere; sinh^{n−1} t ~ e^{(n−1)t}/2^{n−1}, so the integral has rate (n − 1). For n = 3: 4π ∫₀^ρ sinh² t dt = π(sinh 2ρ − 2ρ). ∎ (Closed form checked against numerical integration on 2026-11-07 to six figures.)

**Consequence 4C.2 [M].** Splitting z into two coordinates doubles the entropy rate read off a given slope, and nothing else changes. λ, not κ, is the quantity to compare across systems, since λ is what the counts measure.

**Facts as densities.** The playground's timeline mode draws a fact's standing as a mixture of components with weights, means and spreads, not as a point, on the ground that each coordinate is itself a measure (a necessity measure, a content share, an information measure).

**Remark 4C.3 [M].** S5 generalises without change of form: replace "number of distinct facts at depth d" by "mass at depth d of the representation measure", a finite Borel measure μ on the slice. Theorem 4.2 becomes μ(disc of radius κ d) ∝ N(d) with the same right-hand side when μ is the hyperbolic area measure restricted to the cone, and Lemma 2 is unaffected since a measure on positions carries no more content than positions do.

**The octant operator.** The playground estimates a Markov operator over the eight octants of the centred cube from a time series.

**Remark 4C.4 [M].** The octant partition is compatible with S6. In a slice, the lines x = 0 and z = 0 (centred) are geodesics through the apex, since under a conformal bijection chosen to respect the square's symmetries the midlines of the square are images of diameters of the disc. The four quadrants of a slice are thus the four hyperbolic quadrants bounded by two orthogonal geodesics through the origin, and the octants are those times the sign of depth about its midpoint. A Markov chain over octants is a coarse-graining of the fact space that respects the model's geometry. The model does not supply the operator; the playground estimates it from data, and Claim 6.2 is the only dynamical statement made here.

## 5. Why the rate is positive

The theorems of §4 take λ > 0 as given. This section proves it from one further premise and says exactly what that premise is.

**Premise 5.1 [S, from Kelsen; E for its truth].** Representation is a frame relation: a fact that represents A at depth k is itself a frame that admits at least b ≥ 2 distinct fillings at depth k + 1, and fillings of distinct frames are distinct facts. (Kelsen, *Pure Theory of Law*, 2nd ed., ch. V §35, as summarised in report A; the "frame the lower act fills" wording is there from memory and awaits a page check.)

**Theorem 5.2 [M] (tree growth).** Under Premise 5.1, N(k) ≥ b^k for integer depths k, so λ ≥ log b > 0.

*Proof.* Induction. N(0) = 1 (the apex). If N(k) ≥ b^k, each of those frames admits b distinct fillings and fillings of distinct frames are distinct, so N(k + 1) ≥ b · N(k) ≥ b^{k+1}. Then (1/k) log N(k) ≥ log b. ∎

**Remark 5.3 [M].** The proof uses only counting on a rooted tree. It does not use Gromov's theorem on groups of polynomial growth, which the arXiv pass (report F) showed is not an exhaustive dichotomy: groups of intermediate growth exist (Grigorchuk). An earlier draft of this argument leaned on that dichotomy and should not have.

**Theorem 5.4 [M] (what λ = 0 means).** Suppose instead the representations at each depth are described by words of a factorial, extendable language L over a finite alphabet, with p(n) the number of words of length n, and λ = lim (1/n) log p(n). Then:
(a) if p(n) is bounded by a polynomial, λ = 0;
(b) if p(n) ≤ n for some n, the language is eventually periodic (Morse and Hedlund 1938);
(c) if the shift is topologically transitive and p(n) = o(n²), then every automorphism outside the group generated by the shift itself has finite order: Aut(X)/⟨σ⟩ is periodic (Cyr and Kra, arXiv 1403.0238, abstract verified live 2026-11-07);
(d) if the shift is transitive and p(n) grows at most linearly, Aut(X) is virtually Z (Cyr and Kra, arXiv 1411.0180, abstract verified live 2026-11-07).

*Proof.* (a) (1/n) log(C n^k) → 0. (b), (c) and (d) are cited theorems; their proofs are in the sources. ∎

**Interpretation 5.5 [I].** A cone in a Euclidean slice has quadratic N(d), hence λ = 0 by (a), and sits at the edge of (c). Read in the model's vocabulary: an axiom whose representations grow only polynomially leaves nothing to its bearers. Every symmetry of its enactments beyond shifting along themselves is of finite order (c); at linear growth the symmetries are, up to finite index, the shifts alone (d); and if the count ever drops to n they repeat (b). That is the sense in which "the cone is an axiom that dictates everything". The sentence is an interpretation; the theorems are (a) to (c).

**Caution 5.6 [M].** λ = 0 does not imply polynomial growth. Stretched exponentials have λ = 0 and grow faster than any polynomial. So there are three families: positive rate (exponential), zero rate but super-polynomial (intermediate), polynomial. Theorem 5.2 puts any system satisfying Premise 5.1 in the first.

**Theorem 5.7 [M] (counting types instead of tokens).** If tokens at depth d number T(d) = e^{λ d} and distinct types number V(d) = K T(d)^β for constants K > 0 and 0 < β ≤ 1 (Heaps' law), then V(d) = K e^{β λ d} and the type rate is βλ > 0.

*Proof.* Substitute. ∎

**Caution 5.8 [E].** Heaps' law is measured as growth in time against accumulated tokens, not across depth (reports D, F, H). Theorem 5.7 is conditional on the law holding across depth with constant β. Report F notes a reading of Heaps' law as a vanishing entropy rate per token; that concerns the per-token rate, not the per-depth rate, and does not contradict 5.7, but the two readings should be kept apart in any defence.

## 6. Time

**Definition 6.1 [M].** A content line is a family {f_t} of facts with one content and one bearer population, indexed by time. The apex is a content line {A_t}. The cone at time t is K_κ with apex at c(A_t).

**Claim 6.2 [E].** x(A_t) is non-decreasing in t while the system persists (entrenchment; playground constraint C5, from Arthur 1989, Pierson 2000, Young 1993). Not proved here. If true, the apex drifts toward necessary along the constitutive ceiling, and the cone family slides with it.

**Theorem 6.3 [M].** The slope κ is invariant under any isometry of the slice. So moving the apex within the slice does not change the shape, only its position.

*Proof.* Definition 4.1 is stated in hyperbolic distance from the apex. Isometries preserve distance. ∎

## 6A. A reading for the Platonic Representation Hypothesis

Huh, Cheung, Wang and Isola, "The Platonic Representation Hypothesis" (arXiv 2405.07987, id, title and authors verified live 2026-11-07; the ICML 2024 venue is from memory), conjecture that representations learned by different neural networks converge, as models scale and tasks multiply, toward a shared statistical model of reality, and name it after Plato's forms. The following is what the cone model proves and what it only suggests about that conjecture. Tags apply.

**Theorem 6A.1 [M] (representations converge upward).** Under S5, S6 and Definition 4.1, the number of distinct representations at depth d is N(d) = 2π(cosh(κ d) − 1), which is strictly increasing in d and tends to 0 as d → 0. So the map from depth to the set of representations is a nested shrinking toward a single point, the apex.

*Proof.* cosh is strictly increasing on [0, ∞) and cosh 0 = 1. ∎

**Theorem 6A.2 [M] (rate of convergence).** The ratio of representation counts at two depths is N(d₁)/N(d₂) = (cosh(κ d₁) − 1)/(cosh(κ d₂) − 1), which for d₁, d₂ large is e^{κ(d₁ − d₂)}. Moving one unit toward the apex divides the number of distinct representations by e^κ.

*Proof.* Theorem 4.2. ∎

**Interpretation 6A.3 [I].** Read with the material floor as the level of raw sensory data and the apex as the shared model, 6A.1 says many representations at the bottom collapse to one at the top, and 6A.2 says the collapse is exponential in how far up one goes. That is the shape the hypothesis describes. The cone model supplies the geometry of the claim, not its truth: whether real learned representations sit in such a cone is empirical, and the hypothesis paper's own evidence (growing alignment of vision and language model kernels with scale) is evidence about representations of a world, not about the social axiom this model was built for.

**Caution 6A.4 [M].** By Lemma 2, nothing in the coordinates says which representations at depth d are representations of the same thing. Convergence toward the apex in the sense of 6A.1 is convergence of counts, not an identification of contents. The hypothesis is a claim about contents converging. To connect them one needs an identity criterion for "same representation", the same gap §8 item 2 names.

**Interpretation 6A.5 [I].** In Plato's image the shadows on the cave wall are many and the form is one. The cone model gives the count of shadows as a function of distance from the form, and the hyperbolic plane makes the wall infinitely wide. Whether the panel wants that image is their call. The theorems stand without it.

## 6B. Folded in from the two playground sessions

Read only; nothing was sent to those sessions. Each item names its source file and what it changes here.

**Theorem 6B.1 [M, imported] (the apex is at y = 1 by theorem).** Pass 2, §3 (file `FORMAL-FOUNDATIONS-PASS-2.md`), proves: for any goal-directed system in the cybernetic sense (a perception map, a reference, an error, an action rule closing a loop that drives the error down under disturbances), the fact "that r₀ is the system's reference" has y = 1 under the declared measure (share of truth-conditions that fail when no bearer treats the fact as holding), and facts about the world have y = 0, with mixtures strictly between. Billy defined A as "what the activation of the space is oriented about", which is the reference role. Hence y(A) = 1.

*Status.* The proof is in that file (Lemmas 1 to 4, Theorem, two corollaries, nine objections answered). Its premises from Nagel, Sommerhoff and Powers were reached by that session through secondary texts and are flagged there as needing a primary check. I have read the proof and find no gap in the derivation from its definitions; the risk is in the definitions' fidelity to the sources, which is their open item 9.

**Item 6B.2 [M, imported] (y high does not force z high).** Pass 2, §4: a single-bearer control system has a y = 1 component with z = 0, so acceptance-dependence does not entail plurality; what forces z high is a collective bearer. This dissolves the pass-1 constraint C3 as a law and removes the tension I raised earlier against the apex sitting at the centre of z. The apex's z stays a ruling, now unopposed.

**Item 6B.3 [M, imported] (x is a necessity measure on a centred total preorder of worlds).** Pass 2, §1: possibility-theoretic necessity, Spohn ranks, Lewis–Grove spheres and epistemic entrenchment are one structure in four notations; the numbering is conventional up to monotone rescaling. In the cone model §3A shows S6 removes that freedom for (x, z) jointly, up to isometry.

**Item 6B.4 [M, imported] (z splits).** Pass 2, §2: a unique multi-source information decomposition is a proven impossibility for three or more sources; adopt z = (z_G, z_S). Folded as §4C, Theorem 4C.1.

**Item 6B.5 [E, imported] (the corners).** Pass 2, Corollary 2: the necessary-constitutive corner holds references the bearers cannot re-set; the contingent-constitutive corner holds references open to re-setting. This matches Corollary 4.6 here, which makes that corner a limit point: a reference infinitely hard to re-set.

**Item 6B.6 [M, imported] (facts as densities; octant operator).** Playground `README.md` and `layouts/DENSITY-MODEL.md`. Folded as Remarks 4C.3 and 4C.4.

**Item 6B.7 [E, imported] (entrenchment).** Pass 1 constraint C5, x rises with time held, is the source of Claim 6.2. Not proved anywhere; carried as empirical.

**Not folded.** The BLM coordinate estimates and trajectories (pass 1 §5) are data about one movement, not about the cone. The Markov operator estimated from them is the playground's; this model makes no dynamical claim beyond Claim 6.2.

## 6C. The wave facet: amplitudes on cells

Billy, 2026-11-07, asked for a facet of the model that is "ML testable" and that "represent[s] sort of a quantum agentic cellular neural network facet that evolves over moments of [variables] (time, probability, etc)". Asked what each cell holds, he ruled: "Wave amplitude". This section builds the smallest such facet that is provable and testable on the same harness as the rest.

**Definition 6C.1 (cells, agents, moments).** The cells are the eight octants of the cube about the apex's axis and the depth midpoint (Remark 4C.4), indexed by three bits: 4 for x above the apex, 2 for y above the midpoint, 1 for z above the apex. The cell graph is the 3-cube Q₃, two cells adjacent when they differ in one bit. A fact's wave state is a complex amplitude ψ ∈ ℂ⁸ over the cells with Σ|ψᵢ|² = 1. (Version 2 called a fact carrying such a state an agent; version 3 keeps "agent" for Obelisk's definition, 10.11.) A moment is a real parameter s along a declared variable: a time slice, a unit of depth, or any index Billy names.

**Stipulation 6C.2 [S] (reading the record as amplitude).** A fact's observed octant masses q (from its density, §4C) are read as the real non-negative amplitude ψᵢ = √qᵢ. Phases are declared zero at each observed slice. This is the one new stipulation; it is what lets slice data test the facet, and Theorem 6C.6 states its cost.

**Definition 6C.3 (the walk).** The generator is local to axes: H = Σ_{a∈{x,y,z}} (J_a σ_x^{(a)} + h_a σ_z^{(a)}), where σ^{(a)} acts on bit a. Because the three terms commute, U(s) = e^{−isH} = ⊗_a exp(−is(J_a σ_x + h_a σ_z)), and each factor is exactly cos(ω_a s) I − i (sin(ω_a s)/ω_a)(J_a σ_x + h_a σ_z) with ω_a = √(J_a² + h_a²). J_a moves amplitude across axis a; h_a shifts phase between its two sides. Six real parameters.

**Theorem 6C.4 [M] (unitarity and conservation).** U(s) is unitary for all parameters and all s, so Σ|U(s)ψ|² = Σ|ψ|² = 1.

*Proof.* Each factor is the exponential of −is times a Hermitian matrix, hence unitary; a tensor product of unitaries is unitary. ∎ (Checked numerically for 100 random parameter sets.)

**Theorem 6C.5 [M] (what the walk does on Q₃).** With h_a = 0 and J_a = J for all a, starting from a single cell, the probability of being at Hamming distance k after s is C(3,k) cos^{2(3−k)}(Js) sin^{2k}(Js). In particular at s = π/(2J) all the mass is at the antipodal cell (perfect state transfer; Christandl, Datta, Ekert and Landahl, Phys. Rev. Lett. 92, 187902, 2004, from memory), and with J_a = 0 for all a the Born masses are unchanged by any h.

*Proof.* The product structure makes each bit an independent two-level rotation with amplitude cos(Js) to stay and −i sin(Js) to flip; k flips out of 3 give the binomial law. With J = 0 each factor is diagonal, so it multiplies ψᵢ by a phase and leaves |ψᵢ|². ∎

**Theorem 6C.6 [M] (the cost of stipulation 6C.2).** Re-reading masses as real amplitudes between moments erases interference. Example: on one axis with J = 1, a single step of length π/2 carries all mass across, but two steps of length π/4 with a Born measurement and re-sqrt between them leave a 50/50 split.

*Proof.* After one half-step the amplitude is (cos π/4, −i sin π/4) = (1/√2)(1, −i); re-sqrt gives (1/√2)(1, 1); a second half-step gives ((1/√2)(cos − i sin), (1/√2)(−i sin + cos)), each of modulus squared 1/2. ∎

**Interpretation 6C.7 [I].** Between recorded slices the facet is a genuine wave: amplitudes interfere and the walk can concentrate or cancel. At each recorded slice the record collapses it. A record with phase information, or finer slices, would let the facet keep its interference across moments; the present data cannot.

**Comparison class 6C.8 [M].** The classical counterpart with the same cell structure is the per-axis Markov chain P = ⊗_a [[1−p₀₁ᵃ, p₀₁ᵃ],[p₁₀ᵃ, 1−p₁₀ᵃ]], also six parameters, row-stochastic by construction. The harness scores wave and classical on the same held-out transitions against the pooled 56-parameter operator, identity and uniform.

**What is and is not "neural" here [I].** The update is local to cells and axes (the cellular part), the parameters are set by least squares on recorded transitions (the learned part), and the state is an amplitude (the wave part). There are no hidden layers; calling it a network is a reading, not a structure the proofs use.

**Status of the tests.** The theorem checks (6C.4 to 6C.6) run in `py/test_wave_facet.py`, eight passing. The least-squares step on Billy's data ran on 2026-11-07 under the ml-pipeline process (`ml_pipeline/`), Gate A approved by Billy and the later gates overridden on his order. **Result [E]:** on 8 validation transitions no candidate beat stay-put; the wave facet scored 2.03 times stay-put's squared error (s = 1) and 2.74 (s = gap in years), the classical per-axis chain 2.21, the pooled operator 1.34; the pooled operator, chosen on validation, scored 1.60 on the single holdout touch. The record as it stands supports none of these dynamics, and Theorem 6C.6 names the structural reason the wave facet cannot show interference on slice data.

## 7. What is empirical

**E1.** US legal instruments per Kelsen level: 1 constitution; about 49,700 federal laws; about 1.08 million regulatory restrictions; about 70 million court cases a year; about 267 million tax filings; about 237 billion payments. Ratios roughly 50,000, 22, 65, 4, 900. Log-linear fit about a factor 100 per level, R² 0.93. (Report A.) Mixes stocks and flows; levels are the researcher's assignment.

**E2.** Catholic Church per level: about a factor 40, R² 0.95. (Report A.)

**E3.** Horton bifurcation ratio in river networks about 4.5; human social layers each 3 to 4 times the one below. (Reports B, F, G.)

**E4.** The lower legal level grows faster than the one above it in the US and Germany over twenty years. (Report G, full text of arXiv 2101.11284.)

**E5.** Within one document, US Code titles to chapters to sections to restrictions have falling ratios, about 54, 50, 20, 20. (Report D.) These are subdivisions of one text, not Kelsen levels.

**E6.** Every quantitative model of distinct-type growth in the literature (Heaps, Zipf, the adjacent possible, urban diversity) gives power-law or logarithmic growth in time or population, not in depth. No paper measures a depth profile of types. (Reports D, H.)

**E7.** The one dataset with enough metric levels to test horn against cone is the versioned US Code hierarchy tree, eleven levels, 1926 to 2023 (arXiv 2507.14342), joined to the regulation-to-statute reference graph (arXiv 2101.11284). With five or six ordinal levels the test has no power (Clauset, Shalizi and Newman, arXiv 0706.1062). (Reports E, H.)

## 8. What a panel should attack, in order

1. **Premise 5.1.** The whole positive-rate result rests on it. Its weakest point is "fillings of distinct frames are distinct facts": real hierarchies share children (report H, arXiv 1303.2503). If sharing is bounded by a constant per node, Theorem 5.2 survives with a smaller b. If sharing grows with depth, it does not. This is the open question.
2. **S5's identity criterion.** "Distinct facts that represent A" needs a rule for when two representations are one. Without it N(d) is undefined. Type versus token is the live version (Theorem 5.7, Caution 5.8).
3. **S7, now §4A and §4B.** Theorem 4A.1 excludes a hyperbolic depth axis given a geodesic cone, and §4B shows the equidistant-curve alternative gives identical counts, so nothing measurable turns on the choice. A panel can still ask why "straight" should mean geodesic; the answer is Theorem 4B.2, that only in H² × R is the word unambiguous.
4. **Lemma 1's witness.** It assumes the counterfactual replacement A′ shares A's x and z. A panel may ask whether x(A′) = x(A) is forced or merely natural. The proof needs only some f ≠ g sharing a point, and any two same-standing positings in different systems supply one.
5. **The level-to-depth map.** E1 and E2 assign discrete levels to y by hand. Until a rule maps instruments to y, the empirical ratios do not test the continuous model (report E).
6. **Theorem 6B.1's premises.** The apex's y = 1 now rests on the playground's cybernetic definitions, three of whose sources were read second-hand. If the definition of goal-directedness is wrong, y(A) = 1 falls back to a ruling (S2), and nothing else in this document changes.
7. **Theorem 3A.1's declaration.** Fixing the chart by the metric is a definition. A panel may prefer to fix the chart by the axis measures and let the metric follow; that is the opposite direction and would make S6 a theorem or a falsehood rather than a ruling. The model does not take that route.
8. **The flat inside (version 4).** With the inside flat, the cone's cross-section is πD², so the count of the axiom's representations (S5) grows polynomially and the exponential growth moves into departure (Theorem 11.3). That reverses version 2's reading of "exponentially covering of more space" and moves Premise 5.1's branching from the cone to the expressions. A panel will ask whether that is what Billy's words meant; it is the open question of §11.6.
9. **Compatibility.** The projection needs one input per fact that geometry cannot supply (Theorem 11.5(c)). Until an application supplies it, no expression can be placed.

## 9. Dependency table

| Result | Depends on |
|---|---|
| Lemma 1, 2; Cor. 2.1, 2.2 | S1, S3 |
| Facts 3.1 to 3.5 | standard hyperbolic geometry |
| Thm 4.2, 4.5; Cor. 4.4, 4.6 | S5, S6, S7, Facts 3.x |
| Thm 4.3 | S5, S7, Euclidean metric (the rejected alternative) |
| Thm 4A.1, Cor. 4A.2 | hyperboloid model of H³; S4, S5, S6 |
| Thm 4A.5, Cons. 4A.6 | Definition 4.1, Thm 4.2, the declared y-measure |
| Thm 6A.1, 6A.2 | S5, S6, Definition 4.1 |
| Thm 3A.1 | S6 plus the chart declaration; isometry group of H² |
| Thm 4B.2, 4B.3; Cor. 4B.4 | Thm 4A.1; product metric of H² × R; Fact 3.2 |
| Thm 4C.1 | hyperbolic ball volumes |
| Thm 6B.1 | pass-2 definitions and lemmas (imported) |
| Thm 5.2 | Premise 5.1 |
| Thm 5.4 | cited theorems (Morse–Hedlund 1938; Cyr–Kra arXiv 1403.0238 and 1411.0180) |
| Thm 5.7 | Heaps' law across depth (conditional) |
| Thm 6.3 | S6 |
| Everything tagged [E] | the eight research reports |
| S8, S9 | Billy's Obelisk rulings of 2026-09-30 and 2026-10-09 |
| Thm 10.2 | S5, S8, Definition 4.1, Fact 3.2 |
| Thm 10.5 | Definition 10.4, Fact 3.4, Theorem 3A.1 |
| Thm 10.7 | S8, S9, Definition 10.4 |
| Prop. 10.12 | Thm 6B.1 and the identification of Obelisk's attractor with a closed loop [I] |
| Definition 10.14 | Obelisk's State Law; Theorem 10.2 for the cone's volume |
| Thm 11.2, 11.3 | Definition 11.1 (S6 and S8 as revised) |
| Thm 11.5 | Definition 11.4, Lemmas 1 and 2, Thm 11.2(c) |
| Prop. 11.6, Thm 11.7 | Definition 11.4 |
| Transfer 11.9 | Thm 11.2(b); Obelisk's Lean statements (not rerun) |

## 10. What version 3 takes from Obelisk

*Version 4 note.* §11 revises 10.1 (the count law: the inside is now flat), 10.3 (S9 now governs expressions, and the bound on H flips), the dual-interior and Euclidean-metric items of 10.7, and the table in 10.8. The rest of §10 stands.

Agent-written 2026-11-08. Obelisk is Billy's earlier model of the same kind (September and October 2026): an axiom A at the apex of a downward-widening right cone, material to constitutive as the height, points that lie on or outside the cone, and a measurement of change against that fixed reference. Sources: `../reconciliation-20261107/INVENTORY-obelisk-research-preview.md`, `OBELISK-LOCAL-SOURCES.md` and `CROSSWALK.md`. Obelisk's own words appear in quotation marks; Obelisk's names for its objects are given beside this model's.

What was already the same and needs no change: the apex is the reference, at the constitutive top; the cone widens toward a shared material floor; equal steps in height are equal amounts; the surface is an ideal, not the system's facts; activation and dynamics are open on both sides.

### 10.1 One slope, one free number (from S8)

**Definition 10.1.** Let H > 0 be the depth of the material floor in curvature units, and D = H · d the depth of a point in those units (d ∈ [0, 1] in this document). By S8 the cone is ρ ≤ D, that is Definition 4.1 with κ = H.

**Theorem 10.2 [M] (what 45° does and does not fix).** Under S8 the count law is N(D) = 2π(cosh D − 1), so representations grow by a factor e per curvature unit of depth (Theorem 6A.2 with κ = 1). The ratio of the floor's cross-section to that of a Euclidean 45° cone of the same height is
  2(cosh H − 1)/H²,
which is 1.009 at H = 0.32, 1.086 at H = 1, 1.381 at H = 2 and 46.5 at H = 8, and tends to 1 as H → 0. The cone's volume is ∫₀^H 2π(cosh D − 1) dD = 2π(sinh H − H).

*Proof.* Theorem 4.2 with κ d = D. The Euclidean cross-section at depth H is πH². The ratio follows; its limit is the Taylor expansion cosh H − 1 = H²/2 + O(H⁴). The volume integral is elementary. ∎ (Numbers computed 2026-11-08.)

**Interpretation 10.3 [I].** Obelisk's "45 degrees" and the cone model's "Hyperbolic, cone" are the same shape once depth is measured in curvature units. Note A in the crosswalk said so; this makes it exact. What 45° cannot settle is H. Obelisk's "unit height" does not fix H, because Obelisk's space has no curvature to measure the unit against. H is how many curvature lengths separate the apex from the floor. A small H is a cone that looks Euclidean; a large H is one where "at the material level it is exponentially covering of more space" (Billy, 2026-11-07) shows. H is a new parameter, declared, not ruled. The page's old default slope of 4 is H = 8.

### 10.2 Direction and departure (Obelisk's polar coordinates)

**Definition 10.4.** For a point at depth D whose slice position w lies in the disc, let g be the apex chart of Theorem 3A.1, g(w) = (w − c)/(1 − c̄w) with c the apex's (x, z). Its **direction** θ is the angle of g(w), measured from the x-axis toward the z-axis. Its **radius** ρ is the hyperbolic distance from the apex's axis, 2 artanh |g(w)|. Its **departure** is δ = ρ − D, the radius minus the cone's radius at that depth. A point is on the cone when δ = 0 and outside when δ > 0. Under S9 every fact has δ ≥ 0.

**Theorem 10.5 [M].** (a) δ is the hyperbolic distance in the slice from the point to the cone's cross-section circle, with a sign: positive outside, negative inside. (b) θ, ρ and δ do not change under any rotation of the slice about the apex. Moving the apex changes them, as it changes the verdict of Corollary 2.2. (c) (y, θ, δ) are coordinates: the point is recovered as w = g⁻¹(tanh((D + δ)/2) e^{iθ}).

*Proof.* (a) In H² the point of a circle about o nearest to p lies on the geodesic ray from o through p, by the triangle inequality, at distance |ρ − D| from p. (b) Rotations about the origin of the apex chart are isometries fixing the apex; they change θ by a constant and preserve ρ. (c) Fact 3.4 and the inverse of g. ∎

**Correspondence 10.6 [I].** Obelisk places an expression by height h, direction around the vertical and departure d = ‖x‖ − (1 − h) ≥ 0, "true scales" all three. Definition 10.4 is the same triple in this model's space: y for h, θ for direction, δ for departure, with δ measured hyperbolically. The page's placement formula r = 1 − h + d becomes D + δ in curvature units. Obelisk's condition that compatibility "is full at d = 0 and strictly decreasing in d" can be stated on δ unchanged.

### 10.3 No fact inside (S9)

**Theorem 10.7 [M] (S9 bounds the cone by the record).** Given a record of facts, S9 holds for the cone of S8 if and only if H ≤ H_max := min over facts f with d_f > 0 of ρ_f/d_f, where ρ_f is the hyperbolic radius of f from the apex's axis and d_f its depth in this document's units.

*Proof.* Fact f is not inside iff ρ_f ≥ D_f = H d_f, iff H ≤ ρ_f/d_f. All facts at once iff H is at most the least ratio. ∎

**Result 10.8 [E] (the BLM record, apex at the centre).** Of the 83 component means in `examples/blm-density.json`, 25 lie beyond the ideal boundary (the open item 11 of the handoff capsule) and 58 are positions. The least ratio is set by "Systemic injustice (public claim)" at 2025, ρ = 0.273 at page depth 1.70, giving H_max = 0.32. At H = 2, 9 of the 58 (15.5%) are inside; at H = 8, 33 (57%). So on this record S9 and a visibly exponential cone (large H) cannot both hold. Either the record's coordinates are wrong under S9, or H is near 0.32, where the cone is within 1% of Euclidean (Theorem 10.2). The record's coordinates are rule-based estimates made before S9 was in the model, so this is a finding about the record, not a test of S9.

**Interpretation 10.9 [I] (two ways of accounting the interior).** S9 makes the interior the place where nothing actual is and S5 makes its cross-section a count of ideal representations. Obelisk accounts the interior by the dual interior and the removed interior share ι, Euclidean constructions with Lean proofs; this model accounts it by N(D). Both say "accounted, not occupied". The dual interior is not carried over (§10.7).

### 10.4 Points carry no content (Lemmas 1 and 2, Obelisk's "compatibility is not entailment")

**Correspondence 10.10 [I].** Obelisk holds that geometry alone does not supply the mapping from observations to coordinates, and that "compatibility is not entailment". Lemma 2 proves the strongest form available here: no set of positions is the set of A's consequences. Corollary 2.1 adds that every surface point is shared by facts that follow from A and facts that do not, which is consistent with S9 since S9 restricts the interior only.

### 10.5 The reference, agents, activation

**Definition 10.11 (agent, from Obelisk).** An agent is a cluster of content whose facts form a pattern with a reference state as an attractor: disturbed, it returns to it. Agents can contain smaller agents. (Obelisk, `THEORY.md`, as quoted in the dossier.) Definition 6C.1's use of "agent" for a fact carrying an amplitude is replaced by "a fact's wave state"; nothing in §6C depends on the word.

**Proposition 10.12 [M, conditional].** If an agent's return to its reference state is a closed loop that reduces an error between a perceived state and the reference under disturbance (the cybernetic definition of pass 2, §3), then the fact "that this is the agent's reference" has y = 1, by Theorem 6B.1. The apex A is the case where the agent is the whole localized system.

*Proof.* Theorem 6B.1 applies to any goal-directed system in that sense. ∎ The condition is the identification of Obelisk's "returns to it when disturbed" with a closed error-reducing loop. That identification is [I]; Obelisk names no detector for agents.

**Stipulation adopted 10.13 [S, from Obelisk] (activation is supplied).** Activation, "the expression of the state of the content filling the space" (Billy, S28, 2026-10-11, in Obelisk), is a degree in [0, 1] supplied by the application, not computed by the model. This model had no measure of activation; it takes Obelisk's.

### 10.6 Readings over time (Obelisk's State Law, carried as structure)

**Definition 10.14 (from Obelisk, restated in this space).** A drawing rule maps the facts present at a moment to a region S of H² × R between the apex and the floor that contains the cone. The gap is g = vol(S) − 2π(sinh H − H) ≥ 0 (Theorem 10.2 for the cone's volume). Over a window of moments: L1 = 1 if A is operative throughout, else 0; L2 = activation (10.13); L3 = n(g_start − g_end), with n strictly increasing, n(0) = 0, values in [−1, 1]; the reading is V = L2 · L3. With no axiom fixed the outcome is Absent; with L1 = 0, Inoperative; with L3 unreadable, Unsigned. Billy, S27, 2026-10-11, in Obelisk: "L3 is the normalized signed change in residual volume (S26). The governing dynamics are a separate object: the law that drives that change."

**Status.** No drawing rule is folded. Obelisk's candidates (HULL, SHADOW; later tent, sector, sweep, fin) are Euclidean and none is selected there; their hyperbolic versions are not yet defined. So V is defined here and not computable until a rule is declared. The wave facet (§6C) and the pipeline result stand as before: they are candidates for "the law that drives that change", and none beat stay-put.

### 10.7 What is not folded, and why

- **Local/global and input/output as the horizontal axes.** Obelisk carries them as one direction around the vertical (poles global 0°, output 90°, local 180°, input 270°). This model spans each slice with contingent/necessary and one/many. Both pairs label directions in the same two-dimensional slice, so they can be two declared labellings of θ, and the page offers both (SPEC §2). Which pair is primitive, and whether local/global is one/many under another name, is Billy's decision (`CONFLICTS.md` C1).
- **The Euclidean metric.** Kept out by Billy's 2026-11-07 ruling "Hyperbolic, cone". S8 keeps the 45°.
- **The dual interior, ι, and the three Lean statements.** They rest on the Euclidean inner product from A and the self-duality of the 45° round cone; in hyperbolic slices they need new definitions and proofs (C3, C7).
- **The ray rule.** Obelisk: "Content fixes a ray: its height and angular direction relative to A. That ray remains the same across moments." Carried as a hypothesis, not a stipulation. On the BLM record (apex at the centre, weighted mean per fact, moments with the mean inside the disc) height mostly holds: four of the five facts with more than one such moment move 0.11 or less in page height, and one, the speech norm, moves 0.68. Direction does not hold: those five sweep arcs of 34° to 119°. [E], 2026-11-08, on rule-based estimates.
- **Social vocabulary.** Obelisk's S28 asks that the general theory "not have language implying human contexts". Every proof in this document uses S1 to S9 and standard mathematics only; social words appear in headings, [I] items and the BLM application. The theorems satisfy S28 as they stand. The title and the page header keep Billy's 2026-11-07 words, "a localized social system" (C5).
- **Obelisk's synthetic studies and the real-text line.** Records of Obelisk, not of this model.

### 10.8 How each open conflict stands in version 3

| Conflict | Version 3 |
|---|---|
| C1 horizontal axes | Both labellings of direction offered; x and z stay the coordinates. Open. |
| C2 points inside the cone | S9 adopted, by the protocol's ranking rule (ruling over agent construction). |
| C3 metric | Hyperbolic (2026-11-07 ruling) with 45° (2026-09-30 ruling), S8. H open. |
| C4 unit | "Fact" kept; Obelisk's "expression" or "cell" named beside it; departure added (10.4); ray rule a hypothesis. |
| C5 vocabulary | Theorems already system-neutral; header unchanged. Open. |
| C6 agents | Obelisk's definition adopted (10.11), linked to Theorem 6B.1 (10.12). |
| C7 proofs | Hand proofs and tests; no Lean. Open. |
| C8 State Law, wave facet | State Law carried as structure (10.14); no drawing rule; wave facet unchanged. |
| C9 Obelisk editions | Not decidable without `Obelisk_real`. |

## 11. Version 4: facts inside a flat cone, expressions in the hyperbolic outside

Agent-written 2026-11-08. Billy's words, verbatim: "i'm wondering if what is true is that facts sit inside the cone and then they are somehow mathematically projected into the outerspace, where things are normative and deontic in a sense"; then, asked whether to rework the model so, "yes. where the outside of the cone is the hyperbolic space".

**Reading 11.0 [S] (the inside is flat; ruled 2026-11-08).** Version 3 already made every slice hyperbolic, outside the cone included, so the ruling has content only if the inside is something else. Billy asked on 2026-11-07 "How could we marry Euclidean core cone with hyperbolic space?" (`../ontology-handoff-20261107/IDEA-euclidean-core-hyperbolic-space.md`, construction 2). The model therefore takes the inside to be flat: Obelisk's Euclidean 45° cone, with the hyperbolic space around it. This was the agent's reading. Billy confirmed it, 2026-11-08, after "flat" was explained to him as ordinary, paper geometry: "yeah i would say the inside is ordinary space". It is now a ruling.

### 11.1 The geometry

**Definition 11.1.** Depth D ∈ [0, H] in curvature units as in Definition 10.1. Around the axis, a point has radius ρ ≥ 0 and direction θ. The metric is
  ds² = dD² + dρ² + f_D(ρ)² dθ²,  f_D(ρ) = ρ for ρ ≤ D,  f_D(ρ) = D cosh(ρ − D) + sinh(ρ − D) for ρ ≥ D.
The cone is ρ ≤ D: radius equal to depth, 45° (S8).

**Theorem 11.2 [M].**
(a) f_D is continuous with continuous first derivative at ρ = D (both sides give f = D, f′ = 1). The slice's curvature, −f″/f, is 0 inside the cone and −1 outside.
(b) The inside, {ρ ≤ D, 0 ≤ D ≤ H}, is isometric to a solid Euclidean right cone of height H and base radius H. Its sides are at 45°, and its volume is πH³/3. At H = 1 this is Obelisk's normalized cone, volume π/3.
(c) At depth D, the outside points within departure δ of the surface fill area 2π(D sinh δ + cosh δ − 1). The whole outside has infinite area, and the walls are at infinite distance.
(d) The vertical lines (fixed ρ and θ) are geodesics. Depth is flat in the sense of S7.

*Proof.* (a) Differentiate. Curvature of ds² = dρ² + f² dθ² is −f″/f: on the inside f″ = 0; on the outside f″ = f.
(b) Inside, the metric is dD² + dρ² + ρ² dθ², which is flat 3-space in cylindrical coordinates. The region ρ ≤ D is the 45° cone; its volume is ∫₀^H πD² dD.
(c) The area element is f_D(ρ) dρ dθ. Integrating from D to D + δ gives 2π[D sinh δ + cosh δ − 1]. That diverges as δ → ∞, and so does radial distance.
(d) g_DD = 1 and g_ρρ = 1 are constant, so the Christoffel symbols Γ^ρ_DD and Γ^θ_DD vanish.
∎ (Checked numerically 2026-11-08: the curvature by finite differences is 0.0000 at ρ = 1, 2 and −1.0000 at ρ = 3, 5 for D = 2.5; the band area matches numerical integration to nine figures for D = 3 and δ = 0.5, 1, 3.)

**Theorem 11.3 [M] (where the exponential went).**
(a) The cone's cross-section at depth D has area πD². Under S5, then, the number of the axiom's representations is N(D) = πD², and its exponential rate is 0.
(b) At every depth, the room outside grows exponentially in departure: 2π(D sinh δ + cosh δ − 1) = π(D + 1)e^δ(1 + o(1)) as δ → ∞, at rate 1. Its coefficient D + 1 is largest at the material floor.

*Proof.* (a) Theorem 11.2(b) and Theorem 5.4(a). (b) Expand sinh and cosh. ∎

**Interpretation 11.3′ [I].** Inside, the model is the zero-rate case that version 2 called "an axiom that dictates everything" (Interpretation 5.5). Outside, it is exponential. Version 2's horn-versus-cone finding now has a place for each shape: the cone is the axiom's own reach, and the exponential room is where facts are expressed against it. Billy's "at the material level it is exponentially covering of more space" (2026-11-07) reads here as the room outside the cone, which is exponential in departure at every depth and largest at the floor. Whether that is what he meant is the question in §11.6.

### 11.2 What earlier results now describe

- **Still about the model.**
  - Lemmas 1 and 2 and their corollaries.
  - §4A and §4B, on why depth is flat.
  - Theorem 4.5 and Corollary 4.6, no saturation and ideal walls. Both hold outside.
  - Theorems 5.2, 5.4 and 5.7 as counting statements, with Premise 5.1 now read as counting expressions (§11.5).
  - §6B. §6C and the pipeline result, unchanged.
  - Theorem 10.5 (direction and departure). δ is still exactly the radial distance to the surface, because the radial lines are still geodesics at fixed depth.
- **Now about version 2's geometry only.**
  - Theorem 4.2, the cone's count 2π(cosh κd − 1). It is now πD².
  - Theorems 6A.2 and 10.2.
  - Theorem 3A.1 and Theorem 6.3, which used the homogeneity of H²: the slice is now symmetric only about the axis.
  - The hyperbolic distance formula between two arbitrary points. Only radial quantities are exact in version 4.
- **The drawing.** The page still draws a slice by the declared picture of drawn radius tanh(ρ/2) about the apex. It is a picture, not an isometry, inside and out, and it draws the cone exactly where version 3 did.

### 11.3 Facts, expressions and the projection

**Definition 11.4 (S9 revised).** Every fact lies on or inside the cone, ρ_f ≤ D_f. Each fact f has a compatibility c_f ∈ (0, 1] with A. This is Obelisk's "compatibility", supplied by the application, as activation is (10.13). The expression of f is the point
  e(f) = (D_f, θ_f, D_f + Δ(c_f)),
on f's own direction, at f's own depth, at departure Δ(c_f) from the surface. Δ is strictly decreasing with Δ(1) = 0 and Δ(c) → ∞ as c → 0. This is Obelisk's "full at d = 0 and strictly decreasing in d", read the other way round. The default, declared and not ruled, is Δ(c) = −ln c: halving compatibility adds ln 2 of departure.

**Theorem 11.5 [M].**
(a) Every expression lies on or outside the cone. It lies on the surface iff c_f = 1.
(b) e(f) depends on f's position only through f's height and direction. f's radius inside the cone is not carried.
(c) No projection computed from the fact's position alone can send a fact that follows from A and one that does not to different expressions. So an input beyond geometry, here c_f, is necessary.
(d) Under the default Δ, the room at depth D for expressions with compatibility at least c is π[(D + 1)/c + (1 − D)c − 2]. As c → 0 this is about π(D + 1)/c, so halving the compatibility bar about doubles the room.

*Proof.* (a) Δ ≥ 0, with equality iff c = 1. (b) By definition. (c) By Lemma 1, some f ≠ g share a position with f ∈ C(A) and g ∉ C(A) (Lemma 2's pair); a map of position alone gives them the same image. (d) Theorem 11.2(c) with δ = −ln c, sinh δ = (1/c − c)/2, cosh δ = (1/c + c)/2. ∎ (Identity checked numerically at c = 0.9, 0.5, 0.1.)

**Proposition 11.6 [M] (the ray rule, corrected).** A content line's expressions keep one ray across moments iff its facts keep one height and one direction. The projection does not make Obelisk's ray rule true. It makes the expression share its fact's ray at each moment. Correction: the coordinating session told Billy on 2026-11-08 that the ray rule "then holds by construction instead of failing on the data". That was wrong across moments, and the BLM record's directions still move 34° to 119° (§10.7).

*Proof.* e(f) has f's height and direction (Definition 11.4). ∎

**Theorem 11.7 [M] (the bound on H flips).** All facts of a record lie on or inside the cone iff three conditions hold:
- no fact lies beyond the ideal boundary;
- no fact sits at the constitutive ceiling (d = 0) off the axis;
- H ≥ H_min := max over the rest of ρ_f/d_f, in this document's depth units.

*Proof.* The cone at depth 0 is the apex alone. A point beyond the boundary has ρ = ∞. Otherwise f is inside iff ρ_f ≤ H d_f. ∎

**Result 11.8 [E] (the BLM record, apex at the centre).** Of the 83 component means:
- 25 are beyond the boundary;
- 6 sit at the ceiling off the axis (the use-of-force statutes and the Juneteenth holiday, at y = 1);
- these 31 cannot be inside for any H.

Of the other 52, all are inside iff H ≥ 32.0. The limit is set by "BLM as a plural subject" at 2016. The share inside is 17% at H = 2, 64% at H = 8, 73% at H = 12 and 83% at H = 20. The record's coordinates were estimated with no cone in view, so this is a finding about the record. Under version 4 only A sits at the constitutive ceiling, which agrees with Theorem 6B.1's picture of y = 1 as the place of a reference.

### 11.4 Obelisk's constructions in version 4

**Transfer 11.9 [M, conditional].** The inside is now literally Obelisk's Euclidean cone (Theorem 11.2(b)). Obelisk's constructions inside it carry over, provided expressions are given their radial coordinates (D, θ, ρ) as Obelisk gives its expressions (h, direction, radius). These are:
- the dual interior I = {q in the cone : B(q, p) ≥ 0 for every expression p}, with B the inner product of vectors from A;
- the removed interior share ι;
- the three Lean statements of the preview (removed interior volume zero iff every departure is zero; one expression removes at most half; the share lies in [0, 1]).

They are statements about those coordinates, so they hold as stated. What does not carry over is any Euclidean length or volume outside the cone. In particular, the gap of a drawing rule (§10.6) must be measured with the outside's volume element f_D(ρ) dρ dθ dD. Obelisk's formulas, which use πR² per height, measure it in the old metric.

### 11.5 The deontic reading

**Interpretation 11.10 [I].** The three regions read as follows:
- **Inside** is what is: facts, at the reach the axiom dictates, flat and polynomial.
- **The surface** is the ideal, compatibility 1, Obelisk's "least loss attainable at each height".
- **Outside** is where each fact stands against A: its expression, at a departure that grades its shortfall from the ideal.

This is the shape of the standard semantics of deontic logic, where what ought to hold is what holds in the best worlds and worse worlds are ranked below them. Kelsen's descent (Premise 5.1) is a descent of norms. Norms are deontic, so under this reading the branching of Theorem 5.2 counts expressions in the exponential outside, not the axiom's representations in the flat cone. One tension: Obelisk's origin record (2026-09-30) read the vertical axis as running from "is" at the floor to "ought" at the apex. Here the outward direction carries is to ought. The two readings agree only if the vertical keeps material/constitutive and the outward direction alone is deontic.

### 11.6 Open, for Billy

1. Settled 2026-11-08: the inside is ordinary space (Reading 11.0). Still open: whether "exponentially covering of more space at the material level" is the room outside (Interpretation 11.3′). If it meant the axiom's own representations, the inside cannot be flat.
2. What supplies compatibility c_f in an application, and whether Δ(c) = −ln c should stand.

### 11.7 The conflicts after version 4

| Conflict | Version 4 |
|---|---|
| C1 horizontal axes | As version 3: both labellings offered. Open. |
| C2 points inside the cone | Decided by Billy, 2026-11-08: facts inside, expressions on or outside. |
| C3 metric | Decided by Billy, 2026-11-08: ordinary (Euclidean) space inside the cone, hyperbolic outside. H is open: facts inside need H ≥ H_min. |
| C4 unit | Both: the fact (the cone model's) inside, the expression (Obelisk's) outside, joined by the projection. |
| C5 vocabulary | As version 3. Open. |
| C6 agents | As version 3. |
| C7 proofs | The Lean statements transfer, conditionally (11.9). Not rerun; the Lean files are in `Obelisk_real`. |
| C8 State Law | Gap measured with the hyperbolic outside volume; no drawing rule yet. |
| C9 Obelisk editions | Open. |

## 12. Billy's hypothesis: reality shares an asymptotic surface with the ordinal space

Agent-written 2026-11-08 on Billy's order. His words: "YES that is actually one of my hypotheses: that "reality" has a sort of asymptotic shared surface with the imaginary "ordinal" space. i want you to prove this now." This came after "and the ontology is determined downstream of the axiom" and "consider the cosmic light cone ... the conformal version is the ordinal space?". It is Obelisk's open H1 ("the reference surface is an asymptotic limit") in this model's terms. Numerical checks: `py/test_asymptote.py`, 8 tests, passing.

### 12.0 What the words are taken to mean

Each reading below is the agent's, made so that the hypothesis can be stated as mathematics. Billy can change any of them, and §12.5 says what then changes.

- **Premise L (the light-cone reading) [S, pending Billy's word].** The inside of the cone is flat 2+1-dimensional Minkowski space: ds² = −dD² + dX² + dZ², with A an event at the origin and depth time-like. The 45° cone is A's light cone. This space is flat, with curvature zero, as Billy's "the inside is ordinary space" requires. It differs from the Euclidean reading of version 4 only in one sign, which makes depth behave like time.
- **Downstream.** q is downstream of p when q lies in p's causal future J⁺(p), that is, within or on p's cone. This is Billy's "the ontology is determined downstream of the axiom", made exact.
- **The ordinal space.** The space as fixed by the downstream order alone. Hawking, King and McCarthy (J. Math. Phys. 17, 1976) and Malament (J. Math. Phys. 18, 1977) prove that this order determines the metric up to a positive factor at each point, its conformal class. So the ordinal space is the conformal picture: Billy's "the conformal version is the ordinal space", which is a theorem under L.
- **Reality.** The space with its actual metric. Its levels are the surfaces of equal light-time τ from A: Σ_τ = {D² − ρ² = τ², D > 0}.
- **The imaginary.** The cone's surface ∂J⁺(A): "the imaginary representation of what follows from the axiom" (Billy, 2026-11-07, S4).

**Lemma 12.0 [M] (the cone is ordinal; the levels are not).** Every metric Ω²g with Ω > 0 has the same cone at A as g. Its levels of equal light-time differ.

*Proof.* A vector v is null for Ω²g iff Ω²g(v, v) = 0 iff g(v, v) = 0, so the null cone at every point is unchanged. Light-time is ∫√(−g(γ′, γ′)), which Ω rescales point by point. ∎

### 12.1 The only surface the ordinal space draws from A is the cone

**Theorem 12.1 [M].** Let G_A be the group generated by the Lorentz transformations SO⁺(2,1) fixing A and the dilations about A. Every map in G_A preserves the downstream order, and its orbits in A's closed future are exactly three: the point A, the cone's surface without A, and the open inside I⁺(A). Hence the cone is the only surface in A's future that G_A keeps.

*Proof.* Lorentz maps preserve −D² + ρ² and the time direction, so they preserve J⁺. Dilations multiply −D² + ρ² by λ² > 0, so they do too.
- SO⁺(2,1) acts transitively on each Σ_τ, the hyperboloid model of the hyperbolic plane, and on the cone without its apex (the standard orbit structure of SO⁺(2,1)).
- Dilations carry Σ_τ to Σ_{λτ}, so they merge all the levels into one orbit, the open inside.
- A union of orbits that is a surface must be the cone, because the inside is three-dimensional and A is a point. ∎

*On "all" order-preserving maps.* Zeeman (J. Math. Phys. 5, 1964) proved that every bijection preserving the causal order is a Lorentz map composed with a translation and a dilation. *Corrected in version 6:* the theorem holds in spacetime dimension three or more, so 2+1 is covered, and it fails in 1+1 (survey S1 and S3; Kim, arXiv 1304.2220, read in full by S1; García-Parrado & Minguzzi, arXiv 1105.2192, for 1+1). So G_A is the whole group of order-preserving maps fixing A, and Theorem 12.1 says the ordinal space, seen from A, has exactly one surface: the cone.

### 12.2 Reality's levels approach the cone and never reach it

**Theorem 12.2 [M].** Parametrise Σ_τ by rapidity η ≥ 0 and direction θ: D = τ cosh η, ρ = τ sinh η. Then:

(a) Σ_τ lies strictly inside the cone and never meets it, for every τ > 0.

(b) The gap is D − ρ = τ e^{−η} = τ²/(D + ρ), which tends to 0 along the level.

(c) The level's own geometry, induced from the Minkowski form, is τ²(dη² + sinh²η dθ²). Each level of reality is a complete hyperbolic plane of curvature −1/τ².

(d) For each direction θ, the level's geodesic from its lowest point in that direction approaches the cone's straight generator in the same direction. The circle at infinity of every level is therefore the same circle: the set of the cone's generators, A's directions.

*Proof.*
- (a) and (b): cosh η − sinh η = e^{−η} > 0.
- (c): Differentiate (τ cosh η, τ sinh η cos θ, τ sinh η sin θ) and apply −dD² + dX² + dZ². The η–η term is τ²(−sinh²η + cosh²η) = τ², the cross term vanishes, and the θ–θ term is τ² sinh²η. This is the metric of the hyperbolic plane scaled by τ.
- (d): The curve η ↦ (τ cosh η, τ sinh η) in the plane of direction θ is a geodesic of Σ_τ, because it is fixed by the reflection in that plane. Its distance to the line D = ρ in that plane is τe^{−η}/√2, which tends to 0. Distinct θ give distinct ideal points of Σ_τ and distinct generators of the cone, and the correspondence is the same for every τ.
∎ (Checked: `test_levels_strictly_inside_never_on`, `test_gap_closes`, `test_level_is_hyperbolic_plane`, `test_rays_of_the_level_approach_the_null_rays`.)

**Theorem 12.3 [M] (one shared circle, in the ordinal picture).** Use the null coordinates u = D − ρ and v = D + ρ, and compactify with U = arctan u and V = arctan v. That is Penrose's conformal treatment of infinity (Penrose 1964, republished in Gen. Rel. Grav. 2011), a conformal change and so the same ordinal space by Lemma 12.0.
- The cone is U = 0, and it runs to V = π/2.
- Every level Σ_τ is uv = τ², and as η → ∞ it runs to (U, V) = (0, π/2), in every direction.
- So in the ordinal picture every level of reality, whatever its τ, ends on the circle 𝒞 = {U = 0, V = π/2}, the cone's own circle at infinity.
- As τ → 0 the levels close onto the cone itself.

*Proof.* On Σ_τ, u = τe^{−η} → 0 and v = τe^{η} → ∞. On the cone u = 0. arctan is continuous, with arctan 0 = 0 and arctan v → π/2. As τ → 0, uv = τ² → 0 locally uniformly. ∎ (Checked: `test_same_circle_at_infinity_in_the_conformal_picture`.)

*Corrected in version 6 (survey S1, S2):* the corollary below is true only in the level's own radius. Measured by depth, the part of a level above depth D has area 2πτ(D − τ), which is linear, not exponential. "The original count law comes back" overstated it.

**Corollary 12.4 [M] (the original count law comes back).** The part of Σ_τ with rapidity at most η has area 2πτ²(cosh η − 1). That is version 2's count law N = 2π(cosh κd − 1), in curvature units, now as the area of a level of reality. Versions 2 and 3 drew each level as a hyperbolic plane. Under L that is exactly what reality's levels are, inside a flat space. Version 4 and Billy's ruling make the inside ordinary. Both hold under L: the space is ordinary (flat) and its levels are hyperbolic.

*Proof.* Integrate the area element τ² sinh η dη dθ. ∎ (Checked: `test_cap_area_is_the_count_law`.)

### 12.3 The hypothesis, proved under L

*Corrected in version 6 (survey S1, S6; the coordinator's own errors):*
- What is shared is a circle at infinity, the cone's end, not the cone's whole surface.
- The asymptote needs depth to run on without bound. With the material floor at a finite depth H, every level stops at the floor a finite gap inside the cone, H − √(H² − τ²).

**Theorem 12.5 [M, under Premise L].** The cone's surface is the one surface that reality and the ordinal space share, and reality reaches it only asymptotically. Precisely:
1. The cone is the only surface the ordinal space determines from A (12.1, and Lemma 12.0 for its independence of the scale factor).
2. Every level of reality lies strictly inside it and never meets it at finite distance (12.2(a)).
3. Every level approaches it without bound (12.2(b)), and every level's circle at infinity is the set of the cone's generators (12.2(d)).
4. In the ordinal (conformal) picture, every level of reality ends on the cone's own circle at infinity, and the levels close onto the cone as light-time from A goes to zero (12.3).

*Proof.* Assemble 12.0 to 12.3. ∎

### 12.4 It fails under the Euclidean reading

**Proposition 12.6 [M].** If the inside is Euclidean (version 4's reading) instead of Minkowski, no level measured from A is asymptotic to the cone.
- The flat level (equal y) meets the cone along the circle at its own depth.
- The level of equal distance from A, the sphere of radius D₀ about A, meets it along the circle at depth D₀/√2.
- Both are at finite distance from A.

*Proof.* Solve ρ = D with D = D₀, and with D² + ρ² = D₀². ∎

So the hypothesis decides between the two readings of "the inside is ordinary space". It holds when ordinary means flat Minkowski (Premise L) and fails when ordinary means flat Euclidean. Both are flat. The difference is whether depth behaves like time.

### 12.5 What this rests on, and what is not proved

- **Premise L** is Billy's to rule. Without it the proof does not apply, and Proposition 12.6 shows the Euclidean alternative refutes the hypothesis.
- **The identification of reality's levels** with equal light-time from A is the agent's reading of "reality" and "downstream of the axiom".
- **Zeeman's theorem in 2+1 dimensions** is cited from memory. Theorem 12.1 holds for the group G_A as defined whether or not that group is all the order-preserving maps.
- **The outside of the cone** is not used. In Minkowski space the outside is not reachable from A, which matches "unreachable from A whatever the content" in the light-cone note. How it squares with the hyperbolic outside of Definition 11.1, where expressions live, is open.
- **Reading 12.7 [I].** Facts sit in reality's levels. Each level is a hyperbolic plane whose horizon is the ideal, the cone. No fact reaches the ideal, but every level ends on it, the same way, in the order-only picture. That is the shape of Obelisk's H1 and of the 2026-09-30 "the surface is optimal" ruling, now as a theorem under L.

## 13. Version 6: the light-cone reading, taken

Agent-written 2026-11-08. Billy saw the reading drawn on both sides in `asymptote.html` (version 2: reality's levels inside, the expressions' expanding levels outside, a fact mirrored across the cone to its expression, every level ending at the cone's end). Asked "Take the light-cone reading as the model?", he answered: "Yes, take it". Before that came a six-strand literature survey, `survey-20261108/SYNTHESIS.md`, which he ordered: "i want to make sure that we aren't just willy nilly building a model here that makes no sense".

### 13.1 What is now ruled

**S10 [S] (Premise L, ruled).** The inside of the cone is flat 2+1-dimensional Minkowski space, with A an event and depth time-like. The 45° cone is A's light cone. Downstream of A means within or on A's cone. Moments stay an index, "not necessarily moments across time" (Billy, 2026-11-08). Depth is the order of derivation from A, not calendar time.

**S6 and S9 restated under S10.**
- **Inside the cone** the space is ordinary: flat, curvature zero, Billy 2026-11-08. Its natural levels, equal light-time τ from A, are hyperbolic planes of curvature −1/τ² (Theorem 12.2(c)). Facts sit on these levels. This is the standard Milne / hyperbolic slicing of a light cone's interior (survey S1).
- **Outside the cone** the natural levels, equal separation σ from A, are two-dimensional de Sitter space: expanding, Lorentzian, with positive curvature 1/σ². Expressions sit there. Each outside level starts as a ring level with A and sweeps downward toward the cone. Its ring grows as cosh of its own parameter, so the room outside grows exponentially toward the material, and its gap to the cone shrinks as σe^{−t} (checked numerically 2026-11-08).
- That inside-hyperbolic, outside-de-Sitter slicing of a flat light cone is standard: de Boer & Solodukhin, Nucl. Phys. B 665 (2003), the geometric base of celestial holography.
- **Superseded wording.** Billy's earlier "the outside of the cone is the hyperbolic space" is superseded by this ruling. Under it, the hyperbolic planes are reality's levels inside, and the outside is expanding space. Version 4's glued metric (Definition 11.1: flat discs inside, curvature −1 annuli outside) is retired. Its results on room in departure (Theorems 11.2, 11.3) describe version 4 only.

**Theorem 13.1 [M] (the hypothesis, as it now stands).** Under S10:
- reality's levels and the expressions' levels both approach the cone and never meet it at finite distance, one from inside and one from outside, each with gap τe^{−t};
- in the order-only (conformal) picture, every level on both sides ends on the same circle, the cone's end at infinity;
- that circle is what reality shares with the ordinal space.

*Proof.* Inside: Theorems 12.2 and 12.3. Outside: with x = σ cosh t and D = σ sinh t, the gap is x − D = σe^{−t}. In the null coordinates u = D − x → 0⁻ and v = D + x → ∞, so in compactified coordinates the level ends at (U, V) = (0, π/2), the same point as the inside levels and the cone, in every direction. ∎ (Inside checked in `py/test_asymptote.py`. Outside checked numerically 2026-11-08 for σ = 0.5, 1, 2 and t up to 6. The literature statement is de Boer & Solodukhin 2003, per survey S1.)

### 13.2 What the survey changed, and what stays open

1. **"Ordinal" means two things.**
   - Each axis is ranked on its own (Stevens's ordinal scale).
   - The ordinal space of §12 is the causal order.
   - Three separately ranked axes give a product order of the 1+1 kind, which is not rigid. So S10's round 45° cone is declared by the ruling, not read off the axes (survey S3).
   - Sorkin's causal-set principle "order + number = geometry" (gr-qc/0309009, read pp. 1–14 by S3) is the established form of the hypothesis: the order fixes everything but scale, and counting supplies the scale.
2. **The material floor.** The asymptote needs depth without bound (correction above). Open: does the floor stay at a finite depth, in which case the closing-in is a limit past it, or does depth run on?
3. **The projection from fact to expression.** The page draws the reflection across the cone that keeps direction (Krioukov et al., Sci. Rep. 2:793, 2012): (D, x) ↦ (|x|, sign(x)·D). It is a candidate, not ruled. As drawn, it puts the expression's gap equal to the fact's gap, so the expression is fixed by the fact's position alone. That conflicts with Theorem 11.5(c), which says position cannot carry accord with A. A form consistent with 11.5(c) keeps the reflection's direction and sets the expression's level σ from the supplied compatibility. Open.
4. **Consequence or authorisation** (survey S4). Kelsen's positive law runs by authorisation, not by content following from the apex. Open for Billy; the Kelsen citations (Premise 5.1, §5) are to be fixed to whichever he chooses.
5. **The wave** (survey S5, S6).
   - The free Schrödinger wave of spec versions 7 and 8 has no finite speed, which contradicts S10.
   - A does not enter its equation.
   - The default dynamics is "stays put" (the pipeline result).

   Open: keep the wave as an illustration only, or replace it with a finite-speed law that has a test a Markov chain cannot pass.
6. **The numbers are unit choices** (survey S3): 45°, H, H_min, the rate in −ln c, curvature −1. They are declared, not measured.
7. **Words.** From version 6, these mean exactly:
   - "hyperbolic": reality's levels inside;
   - "expanding" or "de Sitter": the outside levels;
   - "level": a surface of equal light-time (inside) or equal separation (outside) from A;
   - "outside": the region not reachable from A;
   - "moment": an index;
   - "downstream": within or on A's cone.
8. **Social words in the general theory** (survey S4, Obelisk S28). Open. The survey suggests "evaluative" for the outside, since a Searlean institutional fact is already deontic.

### 13.3 The pages

- `asymptote.html` (the cut-through) shows S10 as ruled, with "like plain distance" kept as the comparison.
- The full 3D page (`model/`, spec versions 1 to 10) still draws version 4's glued geometry and a free Schrödinger wave. It is not yet rebuilt to S10.

