# The space: what it is, what every coordinate means, and what is proved

Model version 7. Agent-written 2026-11-08 on Billy's order: "you should just reconcile this all. it can all exist at the same time if you have the right model and the right proofs. or alternatively you tell me what the actual space (which has coordinates) represents. i'm open minded about this. what is not open for discussion is a mapping of the space that does not actually jive with the model".

This document is the model. It replaces the space of `FORMAL-MODEL.md` §§3–4, 10, 11 and 13, which are kept there as history. FORMAL-MODEL's Lemmas 1–2 and §12's Lorentz geometry are used here and cited. Every statement is tagged:
- [S]: stipulated, with Billy's words;
- [M]: proved here or a cited standard theorem;
- [D]: a declared convention, not ruled;
- [I]: an interpretation.

Numerical checks: `py/test_space.py`.

## 0. The answer in one paragraph

The space is the space of facts, described by three ontological coordinates that mean the same thing at every point, inside the cone and outside it.
- **A** is one point in that space.
- **The cone** is A's reach: the places a consequence of A could possibly occupy, given that descending from A can shift firmness and bearer only so fast.
- **Inside** is where A's facts can be. **Outside** is where they cannot be.
- **An expression** is a point outside: a direction leaving A faster than A's reach allows. It is a standard, and each standard draws a dividing line through A's reach.
- **A fact's standing** is how far it sits on one side or the other of the line drawn by the standard that addresses it.

Where a thing sits is its ontology. Which standard addresses which fact is content: a relation, not a coordinate. That is the one thing position cannot carry (FORMAL-MODEL Lemma 2), and the model draws it as a pairing.

## 1. Coordinates: one meaning everywhere

**[S] Axes.** The cube is the same as from the start: Billy, 2026-11-07, "presuming that x y and z represent a perfectly clean set of ontological dimensions". Drawn coordinates are centred on [−1, 1].
- x: how firmly a fact holds, from contingent (−1) to necessary (+1).
- y: what makes it correct, from material (−1) to constitutive (+1).
- z: who bears it, from one (−1) to many (+1).

**[S] A.** A is at (0, 1, 0), at the constitutive top and centred on the other two axes (S2).

**[D] Displacement from A.** For any point p = (x, y, z):
- D = 1 − y is how far below A the point is, its depth;
- X = x and Z = z are how far it leans from A's balance in firmness and in bearer;
- ρ = √(X² + Z²) is the size of the lean, and θ = atan2(Z, X) its direction.

These are the same coordinates, measured from A. Nothing new is added.

**[S, under the light-cone ruling] Reach.** If g is downstream of f, then g lies at or below f and its lean differs from f's by at most c times the extra depth:
  D_g − D_f ≥ (1/c)·|(X_g − X_f, Z_g − Z_f)|.
Billy, 2026-11-08: "Yes, take it" (the light-cone reading) and "the ontology is determined downstream of the axiom". In plain words: going downstream from a fact, toward the material, can change how firmly something holds, or who holds it, only gradually.

**[D] The speed c = 1/2** in drawn units. Over the whole descent from A to the material floor (D = 2), a consequence can lean at most one half-range (ρ = 1). This places the cone exactly inside the cube: it meets the floor in the circle inscribed in the floor square. The value is a unit declaration (survey S3). Every theorem below holds for any c > 0.

**[D] Metric coordinates.** With X′ = X/c and Z′ = Z/c, the reach condition becomes the Minkowski light cone of slope 1, the 45° of Obelisk (S8). The form is ⟨u, v⟩ = −D_u D_v + X′_u X′_v + Z′_u Z′_v. Every formula below is in metric coordinates. The page draws the drawn coordinates, and the two differ only by the constant factor c on X and Z.

## 2. Regions

**Definition 2.1.** A's cone is K = {D ≥ ρ/c}, that is ⟨p, p⟩ ≤ 0 with D ≥ 0. It splits the space into three parts:
- **inside**, ⟨p, p⟩ < 0: places A's consequences can reach;
- **the surface**, ⟨p, p⟩ = 0: the ideal, the fastest reach;
- **outside**, ⟨p, p⟩ > 0: places no consequence of A can reach.

**Theorem 2.2 [M] (facts of A's system are inside).** If every fact of A's system is downstream of A, which is what membership in A's system means here, then by Reach every such fact lies in K. This is version 4's ruling "facts sit inside the cone", now as a consequence of Reach.

*Proof.* Apply Reach with f = A, where D_A = 0 and X_A = Z_A = 0. ∎

**Corollary 2.3 [M] (inside is necessary, not sufficient).** A point inside K need not hold a consequence of A.

*Proof.* FORMAL-MODEL Lemma 2: no set of positions is exactly the set of A's consequences. Theorem 2.2 gives one direction only. ∎

So the space answers "could this follow from A?" by position. It cannot answer "does it follow?", because that is content.

## 3. Inside: reality's levels

**Definition 3.1.** For p inside, its light-time from A is τ = √(−⟨p, p⟩), its rapidity is η = artanh(ρ′/D), where ρ′ = ρ/c, and its direction is θ. A level is a set of equal τ.

**Theorem 3.2 [M].**
(a) (τ, η, θ) are coordinates on the inside: the map is a bijection onto τ > 0, η ≥ 0, θ in the circle.
(b) Each level is a hyperbolic plane of curvature −1/τ².
(c) Each level approaches the surface and never meets it. In Penrose's order-only picture, every level ends on the cone's circle at infinity.

*Proof.* (a) D = τ cosh η and ρ′ = τ sinh η invert uniquely. (b) and (c) are FORMAL-MODEL Theorems 12.2 and 12.3. ∎

**[I] What each coordinate means.** Each of the three is a function of the ontology coordinates and adds nothing to them.
- τ: how far downstream of A the fact is, once its lean is discounted.
- η: how much of its descent it has spent leaning away from A's balance; tanh η = ρ′/D.
- θ: which mix of firmness and bearer it leans toward.

## 4. Outside: expressions

**Definition 4.1.** An expression is a point w outside K. Its separation is σ = √⟨w, w⟩ and its direction is θ_w. Its tilt t_w is given by sinh t_w = D_w/σ. Like every point, it has ontological coordinates: a depth, a lean and a direction. Its lean is greater than A's reach allows at its depth.

**[I] What an expression is.** It is a standard: a combination of firmness, standing and bearer, set in direction θ_w, that A's consequences cannot themselves occupy and are measured against. This is Billy's "projected into the outerspace, where things are normative and deontic in a sense" (2026-11-08), and the survey's "evaluative".

**Theorem 4.2 [M] (each expression draws a dividing line through A's reach).** For an expression w, the plane Π_w = {v : ⟨w, v⟩ = 0} passes through A. It meets every level of reality in a geodesic line, and splits the inside into two sides.

*Proof.* A plane through the origin orthogonal to a spacelike vector contains timelike vectors. So it meets each level, the hyperboloid ⟨v, v⟩ = −τ², and a plane through the centre cuts the hyperboloid model in a geodesic. This is standard hyperboloid-model geometry. ∎

**Definition 4.3 (standing).** The standing of a fact f under an expression w is
  s(f, w) = −arsinh( ⟨w, f⟩ / (σ τ_f) ).
- s > 0: f is within the standard.
- s < 0: f lies beyond it.
- s = 0: f is exactly on its line.

**Theorem 4.4 [M].**
(a) τ_f·|s(f, w)| is the hyperbolic distance on f's level from f to w's dividing line.
(b) s is unchanged by every Lorentz map fixing A, and by rescaling f or w by positive factors. So s does not depend on units of depth or lean, nor on which representative of the expression's ray is used.
(c) Only the expression's ray from A matters. Expressions form a two-dimensional space of directions (θ_w, t_w): the de Sitter space of unit separation.

*Proof.*
- (a) On the unit hyperboloid, the signed distance from a point f̂ to the geodesic orthogonal to a unit spacelike ŵ satisfies sinh d = ⟨ŵ, f̂⟩, a standard identity of the hyperboloid model. Scale by τ.
- (b) ⟨·,·⟩ is Lorentz invariant, and the quotient is homogeneous of degree zero in f and in w.
- (c) follows from (b).
∎ (Checked numerically: brute-force distance to the line agrees with the formula on 300 random pairs.)

## 5. The 360°: every expression of the surface as a reference point

Billy, 2026-11-08: "360 degrees around the cont should show essentially every different expression of the surface as a reference point. and that expressionspace must map cleanly to the ontological coordinates".

**Theorem 5.1 [M].** Let an expression approach the surface while its depth D_w > 0 and its direction θ stay fixed, so that σ → 0. Then its plane Π_w tends to the plane tangent to the cone along the generator in direction θ. Its dividing line on every level recedes to that level's ideal point in direction θ. Every fact's standing under it tends to +∞, so everything is within it.

*Proof.* With σ → 0 at fixed D_w, w → D_w(1, cos θ, sin θ), a point of the generator. Π_w tends to {−v_D + cos θ v_X′ + sin θ v_Z′ = 0}, which touches the cone along that generator and meets no point of the open inside. For the axis fact (τ, 0, 0), s = arsinh(D_w τ/(σ τ)) → ∞. ∎ (Checked: 0.88, 3.00, 5.30, 7.60 as σ runs 1, 0.1, 0.01, 0.001.)

**[I]** The expressions that sit on the surface itself are the limits of standards as they tighten toward the ideal. There is one for each direction around the cone. Going 360° around gives all of them: each mix of firmness and bearer has its own reference standard on the surface, and its own point on the circle at infinity. The circle at infinity that reality shares with the ordinal space (FORMAL-MODEL §12) is the set of these reference points.

**Clean mapping.** An expression's place has exactly the meanings of the three axes: a direction θ_w (a mix of firmness and bearer), a depth (material to constitutive), and a lean beyond A's reach. Its standing over facts is computed from those places. Nothing drawn as position means anything other than the ontology.

## 6. What position cannot carry, and where it goes instead

**Theorem 6.1 [M] (content is the pairing).** Let f and g sit at the same place, one following from A and the other contradicting it (FORMAL-MODEL Lemma 1 gives such pairs).
- Under any one expression, they have the same standing (Definition 4.3).
- They have different standings exactly when they are addressed by different expressions.

So the content difference must be carried by which expression addresses which fact, a relation supplied with the facts, and not by a coordinate.

*Proof.* s depends only on f's position and w (Definition 4.3). FORMAL-MODEL Lemma 2 shows position cannot separate f and g. ∎

**[I]** This is the survey's finding in the model's terms. Law, philosophy and working systems all make standing a relation to the norm (pass 2, P1 to P3). It is also restricted supervenience: hold the standard fixed, and standing follows position (P2, Rosen and Väyrynen).

**Two standings** (pass 2, P1).
- **Validity**: is f downstream of A at all? This is the membership relation of Theorem 2.2. It is yes or no, and supplied as pedigree.
- **Fit**: s(f, w) under the expression w that addresses f. It is graded.

## 7. A fact's own expression

**Definition 7.1.** For a fact f inside with ρ > 0, its mirror is m(f) = (ρ′, (D/ρ′)X′, (D/ρ′)Z′), the reflection across the cone that keeps direction (Krioukov et al. 2012).

**Theorem 7.2 [M].** f lies exactly on the dividing line of its own mirror: ⟨m(f), f⟩ = 0, so s(f, m(f)) = 0. The mirror is the standard, in f's own direction, that f exactly meets.

*Proof.* ⟨m(f), f⟩ = −ρ′D + (D/ρ′)(X′² + Z′²) = −ρ′D + Dρ′ = 0. ∎ (Checked numerically. Also found by survey P3.)

**[I]** This is Billy's "facts ... projected into the outerspace" made exact. Every fact projects to the standard it sets by being where it is. Other expressions judge it.

## 8. What changed from the earlier versions, and why it now jives

- **Kept:**
  - the axes and their meanings;
  - A;
  - the 45° cone, now a theorem of Reach in metric units;
  - facts inside, now a theorem;
  - reality's levels as hyperbolic planes;
  - the shared circle at infinity;
  - Lemmas 1 and 2;
  - two standings;
  - the mirror, now with a meaning.
- **Retired:**
  - the stretched (hyperbolic) outside annulus of version 4;
  - the drawn squeeze of the chart (spec version 6);
  - departure = −ln c as a position;
  - the free Schrödinger wave as part of the space. Dynamics stay open, with "stays put" the default.
- **Reconciled:** Billy's "the outside of the cone is the hyperbolic space" and the light-cone reading are now one picture.
  - The outside is de Sitter space, the space of all standards.
  - Each standard is exactly a line in reality's hyperbolic levels (Theorem 4.2). So the outside is the space of the hyperbolic levels' lines, which is the standard duality between the two.
  - The hyperbolic geometry is what the outside acts on.
- **Open:**
  - the material floor: whether it is the end or a cut, since the asymptote needs depth to run on;
  - the calibration from the axis measures to drawn units (c, and the measure for y);
  - which expressions address which facts in an application;
  - consequence versus authorisation;
  - dynamics.
