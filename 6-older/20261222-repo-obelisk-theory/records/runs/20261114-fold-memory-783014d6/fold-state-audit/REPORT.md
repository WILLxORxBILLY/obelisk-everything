# The fold, what it loses, and whether it gives a state representation

Agent-written, 2026-11-14, by Claude Code session 783014d6, on a pasted mission of 2026-11-14 (a paste; its wording is not Will's). **Not filed:** it lives only in this session's scratch folder, by Will's note of 2026-11-14 (an image he sent: keep the report and scripts in the scratch folder, nothing on `main`, parked with tracker #225 and #226 for the head). No tracker issue, nothing committed, no independent review. Candidate mathematics only: it adopts nothing, changes no theory text, and gives no meaning to A, depth, the hemisphere or any reading.

How each statement is backed:
- **Lean:** compiled in [FoldStateAudit.lean](FoldStateAudit.lean) with plain `lean` against the main checkout's prebuilt Mathlib. Exit 0, no `sorry`, and only the standard axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Checked:** a numbered check in [fold_checks.py](fold_checks.py) (all pass). Its "planted" lines are wrong versions of a statement that the check has to reject; each one is rejected.
- **On paper:** proved here and not machine checked.

The sentence of Will's this answers, typed to his Gemini advisor at 2026-11-14 04:05Z: "are we considering that the cone enclosed in a cylinder perfectly folds down to a sphere with density perfectly distributed on one hemisphere. shannon entropy. a quantum bit essentially".

## The answer, in plain words

**Can a density matrix be derived from the conserved-density fold itself? No.** There is an exact obstruction (Theorem A).
- A density spread over the cone is a classical object. Folding it is a classical operation.
- Any density-matrix representation that respects mixing has two properties:
  - it is a weighted average of tables that someone must choose, one per column;
  - it keeps at most three numbers of the folded density.
- The geometry fixes none of those choices. Whatever off-diagonal coherence appears is the average of a function someone chose, not something the fold produced.

**The strongest positive result** comes from reading the cone's *points* as states, which a theorem already on file allows (Theorem B). On that reading, sliding every point straight down its column is a genuine quantum channel: "neither" decays evenly into "is" and "isn't". It is the long-time limit of a standard open-system evolution, and the cone's coordinates follow a closed law under it. The density fold matches that channel exactly through the average table.

**The three constructions are not equivalent.**
- (1) The closed cone surface folds two to one onto a disc.
- (2) The solid cone's density folds along whole segments, not pairs.
- (3) The Hermitian cone has two different folds of its own: dividing by the total along lines from A, and dropping the phase.
- (1) and the phase fold of (3) have the same shape as spaces, but no identification preserves mixing or the weights.

**Exactly one bit is lost only when the two branches are equally likely.**
- The natural even spread over the closed cone surface loses 0.979 bits, not 1.
- The solid cone's fold loses a continuous depth. That loss has no fixed size: it is −1.20 bits as a differential entropy for an even fill, and it grows without bound at fine resolution.

**Three different entropies are in play.**
- When a qubit is drawn flat, the branch label (which half it came from) carries 1 bit for evenly spread definite states.
- At most 0.400 bits of that branch label can be learned on average by any measurement of the state.
- The density's own entropy is a third quantity, unrelated to both.

**The phase fold of the Hermitian cone is positive and keeps the total, but it is not a channel.** Applied to one half of a valid two-part table, it gives a table with a negative value (Lean). It is a fold of shadows, not an operation a system can undergo.

**Predictive sufficiency.** Each fold's picture forecasts itself exactly when the law never turns hidden data into visible data. For a qubit drawn flat, that means the law turns the arrow only about the hidden axis. On fully definite states the drawing then needs exactly one supplied bit, the hidden sign, and needs it precisely when the law is not real.

---

## 1. The three constructions, stated exactly

Set the cone's height and base radius to 1. Write a point of the solid cone as (u, d): u ∈ ℝ² is the horizontal position and d ∈ [0, 1] is the depth below A, with |u| ≤ d. So Ω = {(u, d) : |u| ≤ d ≤ 1}. Its boundary is Σ = L ∪ B, the lateral surface L = {|u| = d} together with the base B = {d = 1}. Σ is a topological sphere. The disc is 𝔻 = {|u| ≤ 1}, and the **column** over u ∈ 𝔻 is c(u) = {(u, d) : |u| ≤ d ≤ 1}. Vertical projection is p(u, d) = u.

- **(1) The two-sheet fold of the closed surface:** p restricted to Σ, p|Σ : Σ → 𝔻. It sends the lateral point (u, |u|) and the base point (u, 1) to the same u. A *laying* ℓ : 𝔻 → H onto the closed upper hemisphere (any homeomorphism, for example ℓ(u) = (sin α(|u|) u/|u|, cos α(|u|)) with α increasing from 0 to π/2) then puts the disc on a hemisphere. The laying is extra structure, and it changes nothing below except where named.
- **(2) The conserved-density fold:** for a finite measure μ on Ω, Pμ = p_*μ, the pushforward onto 𝔻 (then ℓ_* onto H). So Pμ(A) = μ(p⁻¹A), the amount in the columns over A. It is linear, keeps every amount non-negative, and keeps the total. The outside fold study's family F_λ (tracker #225, C1) is one to one for λ < 1, and its λ → 1 limit is ℓ ∘ p.
- **(3) The positive Hermitian cone:** J(S0; S1, S2, S3) = ½(S0·1 + S1σ1 + S2σ2 + S3σ3).
  - K₊ = {J ≥ 0} = {|s| ≤ S0}.
  - Its normalised section {S0 = 1} is the Bloch ball B³, whose boundary S² is the set of pure states.
  - In the Stokes reading, S0 is the intensity, s is the polarisation, and |s|/S0 is the degree of polarisation.

  Two folds act on it:
  - the **ray fold** J ↦ J / Tr J (divide by the total; lines through the apex are its fibres);
  - the **phase fold** J ↦ Re J = ½(J + Jᵀ), which drops S2. For Hermitian J, Jᵀ is the complex conjugate of J.

**The cone as states (a theorem already on file, not an analogy).** Under the map J(d; x, 0, z) ↔ (u = (z, x), d), Ω is affinely the set of real symmetric 2 × 2 tables with no negative value and total at most 1 (subnormalised rebit states).
- The base B is the normalised rebit disc.
- In the three-answer encoding (C-082; `ConeStateSpace.mem_cone_iff_block_nonneg`, `state_block`), the missing weight 1 − d is the weight on "neither".
- Ω is the set of is/isn't blocks of real 3 × 3 states.
- Real coherence x = 2ρ01 is one of the cone's coordinates.

This reading is used only where it is named.

## 2. Fibres and quotients

| Map | Fibre over an inside point | Fibre over the edge | Quotient |
|---|---|---|---|
| (1) p\|Σ : Σ → 𝔻 | two points: (u, \|u\|) on L, (u, 1) on B | one point (the rim) | Σ/σ ≅ closed disc |
| (2) p : Ω → 𝔻, on points | the column, a segment of length 1 − \|u\| | one point (the rim) | Ω/columns ≅ closed disc |
| (2) P on measures | {ν : p_*ν = 0}, infinite-dimensional | | |
| (3) ray fold K₊∖{0} → B³ | an open half-line | | B³ |
| (3) phase fold on S² | two points (x, ±y, z) | one point (y = 0, the real pure states) | S²/conj ≅ closed disc |
| (3) phase fold on B³ | a segment \|y\| ≤ √(1 − x² − z²) | one point | closed disc (the rebit disc) |

**2.1 (on paper).** Let σ be the involution of Σ that swaps (u, |u|) and (u, 1) and fixes the rim. Then p|Σ is the quotient map Σ → Σ/σ. *Proof:* p|Σ is a continuous surjection from a compact space onto a Hausdorff space whose fibres are exactly the σ-orbits, so it is a quotient map. ∎ σ reverses orientation and fixes a circle, so the quotient is a disc with that circle as its edge.

**2.2 (on paper).** (1) is (2) restricted to the boundary: for each u the two points of (1)'s fibre are the two ends of the column c(u). So a density carried by the surface Σ loses only the branch ("which end"), while a density with mass inside the cone loses the position along the column.

**2.3 (on paper).** Under the phase fold, a point of B³ and its image under the reflection y ↦ −y have the same shadow. On S² this is the two-to-one quotient by conjugation. On B³ the fibres are segments: the ball is projected along y onto the rebit disc, which is both its slice y = 0 and its shadow (the Bloch ball is convex and symmetric under y ↦ −y). This has the same pattern as 2.2: two to one on the boundary, segments inside.

**2.4 The hemisphere quotient, real projective space and the Bloch ball are different spaces.**
- Σ/σ ≅ S²/conj ≅ the closed disc: orientable, with an edge, contractible.
- RP² = S²/(antipodal map): a closed non-orientable surface with no edge and fundamental group ℤ/2; equivalently, the closed hemisphere with antipodal points of its rim glued.
  - Both have Euler characteristic 1, so that number does not tell them apart. The edge and orientability do.
  - On the Bloch sphere, antipodal points are *orthogonal* states, so RP² is the space of unlabelled two-outcome measurement axes of a qubit, not a space of states.
- B³ is three-dimensional and strictly convex. The hemisphere is two-dimensional: half of B³'s boundary, not a section of it.

  Real projective space does occur here, in a different place. *Statement (on paper; check 2.4a):* the pure states of the real three-outcome system form RP², and their cone points (z, x, h) = (v0² − v1², 2v0v1, v2²) cover the cone's lateral surface twice. The two covers differ in the sign of the "neither" amplitude v2, which flips the coherences ρ02 and ρ12. The rim (v2 = 0) and the apex ([0 : 0 : 1]) are covered once.
- So the lateral surface is RP²/τ, with τ: v2 ↦ −v2. Its fixed set is a circle and a point, consistent with χ(RP²) = 1 = 2·χ(disc) − χ(circle ∪ point) = 2 − 1.

**2.5 No identification of (2) with (3) preserves mixing (on paper).** An affine bijection carries extreme points to extreme points and faces to faces. Ω has a flat two-dimensional face (the base B) and an apex where it is not smooth. B³ is strictly convex: every boundary point is extreme, and it has no faces of dimension 1 or 2. So no affine map takes Ω onto B³.

Homeomorphisms Σ → S² that intertwine σ with conjugation do exist, so (1) and (3)'s phase fold on S² are equivalent as spaces. But none of them is canonical, and none respects weights: under the vertical identification, even area on Σ gives branch weights 2 − √2 and √2 − 1 (section 3.1), while even spread on S² gives ½ and ½.

## 3. When one bit is lost, and three entropies

**3.1 The branch bit (on paper; checks 3.1a to 3.1d).** For a two-to-one fold with involution σ, let X be the point and Y its image. For a probability measure on the domain whose fixed set has weight zero, let w(y) be the conditional weight of one sheet over y. Then

    H(sheet | Y) = ∫ h₂(w(y)) dν(y)   (ν the folded measure),

and this equals 1 bit exactly when w = ½ for ν-almost every y. *Proof:* h₂ ≤ 1, with equality only at ½. ∎

So the loss depends on the distribution. *Counterexample:* even area on the closed cone surface. Over the same disc element the lateral area element is √2·r dr dθ and the base element is r dr dθ. So w = √2/(1 + √2) = 2 − √2 at every point, and the loss is h₂(2 − √2) = **0.9787 bits**, for every laying. One bit is lost exactly when the lateral density is 1/√2 times the base density above the same point, so that the two ends of every column carry equal mass. For the Bloch sphere with every pure state equally likely, the phase fold loses exactly 1 bit, by the symmetry y ↦ −y.

**3.2 The spatial (differential) entropy (on paper; checks 3.2a to 3.2c).** Fold (2) loses the depth along each column, a continuous variable, so no branch bit exists. The conditional differential entropy h(depth | column) = ∫ h(μ_u) dν(u) can take any real value. For an even fill of the cone the column over distance q has length 1 − q, and

    h(depth | column) = E[log₂(1 − q)] = −5/(6 ln 2) = −1.202 bits.

The weight of a column is q(1 − q), and ∫ q(1 − q) ln(1 − q) dq / ∫ q(1 − q) dq = (−5/36)/(1/6). Read at a resolution of n depth cells per unit length, the information lost is about log₂ n − 1.20 bits, which grows without bound. *For the fold family:* F_λ is one to one for every λ < 1, so it loses nothing at all exactly. The whole loss sits at λ = 1, and a partial fold loses information only relative to a reading of finite resolution. Tracker #225 found that no finite drive completes the fold (C4), so an exactly self-driven fold destroys nothing.

**3.3 Spectral entropy against the branch bit (on paper; checks 3.3a to 3.3c).** Take a pure state ψ with normalised arrow (x, y, z) and q = √(x² + z²). Its phase fold Re(ψψ*) = ½(ψψ* + ψ̄ψᵀ) is the even mix of the two branches ψ and ψ̄. Three facts:
- the branches overlap by q²;
- the spectral entropy of the mix is S = h₂((1 + q)/2);
- S equals the Holevo quantity of the branch ensemble {½, ψ; ½, ψ̄}, which is the most any measurement can learn about the branch.

The best single guess of the branch is right with chance (1 + |y|)/2, by the Helstrom bound. So the branch label carries 1 bit whenever the two branches are equally likely, while the state carries between 0 and 1 bit of it: 1 only on the circular states (q = 0), 0 on the real ones (q = 1). With every pure state equally likely, the mean Holevo quantity is ∫₀¹ h₂((1 + √(1 − y²))/2) dy = **0.400 bits** against 1 bit of branch label.

A spatial density's entropy (3.2) is a third, unrelated quantity: it is not bounded by 1 bit, and it can be negative.

## 4. Does a fold give a map of Hermitian tables, and is coherence represented?

**Theorem A: the obstruction (on paper).** Let X be compact, f : X → Y a continuous surjection, and R a weak-* continuous affine map from probability measures on X to n × n density matrices. Then:
1. R(μ) = ∫ S dμ with S(x) = R(δ_x) continuous: R is a measure-and-prepare (entanglement-breaking) map;
2. R factors through the fold, R = R̄ ∘ f_*, exactly when S is constant on the fibres of f, and then R̄(ν) = ∫ S̄ dν with S = S̄ ∘ f;
3. every continuous S̄ : Y → D_n arises, so the geometry of (X, f) fixes nothing about S̄;
4. R̄(ν) depends on ν only through the n² − 1 numbers ∫ Tr(S̄ σ_a) dν, so R̄ is not one to one on probability measures on Y when Y is infinite.

*Proof:*
1. Finite convex combinations of point masses are weak-* dense, and R is affine and continuous on them. x ↦ δ_x is continuous.
2. If S = S̄ ∘ f, then ∫ S dμ = ∫ S̄ d(f_*μ). Conversely, f(x) = f(x′) gives f_*δ_x = f_*δ_{x′}, so S(x) = S(x′).
3. ∫ S̄ dν is a density matrix for any S̄.
4. This is a dimension count. ∎

Affinity is the least that can be asked: preparing μ₁ with chance t and μ₂ otherwise must give tR(μ₁) + (1 − t)R(μ₂), or outcome probabilities are not linear in the preparation.

*For (2), with f = p:* any density-matrix representation of the folded density is ∫ S̄ dPμ for a table S̄(u) that someone chose for each column. Its off-diagonal part is the average of the chosen function over Pμ. So **coherence is not produced by the conserved-density fold; it is put in through S̄**, and the representation keeps at most n² − 1 numbers of an infinite-dimensional folded density. The advisor's map of 14 November (the room between cone and cylinder sent to the upper half-ball, with transverse part √(r² − d²)) is of this put-in kind: it is a choice of S̄, and its preservation of volume is a property of the change of coordinates, not of any quantum structure.

**Theorem B: the strongest positive result, in the cone-as-states reading (on paper; checks 4.1a to 4.2c).** Read Ω's points as states (section 1). The column map on points is affine: J ↦ J + ½(1 − Tr J)·1. Six statements follow.
1. On the real three-outcome system, the channel Φ_col with Kraus operators K₀ = projection on {is, isn't}, K₁ = |is⟩⟨neither|/√2 and K₂ = |isn't⟩⟨neither|/√2 is completely positive and keeps the total (ΣK*K = 1 exactly). Its action on cone points is (z, x, h) ↦ (z, x, 0): **straight down the column**. It moves the weight on "neither" evenly into "is" and "isn't" and drops the coherences with "neither".
2. Φ_col is the t → ∞ limit of the standard open-system (GKSL) evolution with jump operators √(γ/2)|is⟩⟨neither| and √(γ/2)|isn't⟩⟨neither|.
3. Under that evolution, z and x stay fixed, h(t) = h₀ e^{−γt}, and the coherences with "neither" fade at γ/2. So the cone's coordinates obey a law of their own, closed and Markov.
4. For any ensemble μ of points, writing β(μ) = ∫ J dμ for its average table: β(Pμ) = Φ_col(β(μ)). The density fold and the channel agree through the average table.
5. Along the descent, the normalised is/isn't state becomes more mixed: its arrow is |u|/d(t), which falls as d(t) rises to 1.
6. Exactly one laying lets the hemisphere be read as pure qubit states lying over the columns, that is, with the real part of the state at ℓ(u) equal to the column's base table J(1; u): sin α(q) = q (check 4.4a). The outside study's α = πq/2 and #225's even-to-even laying both fail this (4.4b, 4.4c). Even with sin α = q, the represented qubit's S2 is E_{Pμ}[√(1 − |u|²)]: a statistic of the folded density, never negative, fixed by the choice of hemisphere.

*Proof:* items 1 and 4 are direct computation, using linearity of the column map on Ω. For items 2 and 3, the GKSL equations are ρ̇₂₂ = −γρ₂₂, ρ̇₀₀ = ρ̇₁₁ = γρ₂₂/2, ρ̇₀₁ = 0 and ρ̇₀₂ = −γρ₀₂/2 (and the same for ρ₁₂). For item 6, the real part of J(1; sin α·û, cos α, 0) is J(1; sin α·û, 0, 0). ∎

What Theorem B predicts *if* the three-answer encoding holds: depth relaxes exponentially with horizontal position fixed; the coherence with "neither" decays at half the rate of the depth; and the is/isn't state depolarises as 1/d(t). It does not derive the encoding, and it does not represent complex phase: every point and every average in Ω has S2 = 0.

**Theorem C: the phase fold (Lean, `fold_positive_not_completely_positive`; checks 4.3a to 4.3e).** On 2 × 2 complex tables, Φ(J) = ½(J + Jᵀ):
- keeps the total;
- takes tables with no negative value to tables with no negative value;
- applied to the first part of the valid two-part table ωω*, with ω = (1, 0, 0, 1), gives a table whose form is −1 at (0, 1, −1, 0).

So Φ is positive and keeps the total, but it is **not completely positive**: its Choi matrix has eigenvalues −½, ½, ½ and 3/2. In Bloch form it is (x, y, z) ↦ (x, 0, z), which lies outside the tetrahedron of qubit channels. It is the limit of the arrow-fading law that #225 (B5) showed keeps the cone without being built from wave-level steps.

*Where coherence is represented, in short:*
- **(1) and (2) on densities:** never; any coherence is chosen (Theorem A).
- **Ω read as states:** real coherence is a coordinate (x = 2ρ01). Complex coherence is absent, and so are the coherences with "neither", which the cone's coordinates drop.
- **(3):** all of it, by construction.

## 5. What would be needed for a genuine state representation

The density alone fixes only the diagonal. Two kinds of added structure would turn each fold into a partial trace, which is completely positive, keeps the total, and is informative.

- **For (2):** an amplitude ψ on the cylinder 𝔻 × [0, 1] (where depth is a tensor factor), supported in Ω. The reduced table ρ_red(u, u′) = ∫ ψ(u, d) ψ̄(u′, d) dd has diagonal P|ψ|², the folded density. Its off-diagonal values (coherence between columns) and its spectral entropy (how entangled column and depth are) are set by the phases of ψ, not by the density. The cylinder supplies the product structure that makes "trace out the depth" a partial trace; the cone alone, whose columns differ in length, does not.
- **For (1):** an amplitude on the two sheets, ψ(u) = (ψ_L(u), ψ_B(u)). The branch label becomes a qubit at each point, whose diagonal is the branch weights of 3.1. A density supplies only |ψ_L|² and |ψ_B|².

Neither amplitude is supplied by a conserved density, and nothing here proposes one.

## 6. Relation to predictive sufficiency

The approved text's test is that a picture is a state when "given the state, the earlier history adds nothing". For a linear law with generator L and a fold with kernel N, the folded picture has a law of its own exactly when L(N) ⊆ N (lumpability; proved for linear maps and families in tracker #225's `FoldClosure.closure_iff`, on its branch).

- **(2):** N is the set of signed densities with zero total in every column.
  - Any law that moves amount only along columns, and the descent of Theorem B, keep N: the folded density is then constant in time.
  - Horizontal transport that does not depend on depth also keeps N.
  - Horizontal transport that depends on depth breaks it. The size of the leak is #225's D4: (1 − λ)⁴ as the column gathers at the boundary.
  - Otherwise the depth profile must be supplied, which is an infinite-dimensional supplement.
- **(1):** N is the set of densities that are odd under σ. The folded picture is a state exactly when the odd part never feeds the even part. A law that commutes with σ is enough. Otherwise the branch field (one bit at each point) must be supplied.
- **(3), the phase fold:** N is the hidden axis y. For a Bloch-form law ṡ = Gs + c, the drawn (x, z) has a law of its own exactly when G_xy = G_zy = 0. For turning about an axis h, that means h_x = h_z = 0: turning only about the hidden axis, a real orthogonal evolution (check 6a).
  - On pure states |y| = √(1 − q²) is fixed by the shadow, so **the drawing plus one supplied bit, the sign of y, is predictively sufficient**, and the bit is needed exactly when the law is not real.
  - Two states with the same drawing and opposite signs, turned about the depth-like axis z at rate ω, differ later by 2|y| sin ωt in the drawing (check 6b). Turned about the hidden axis, they never differ (6c).
  - On mixed states the whole of y must be supplied.

## 7. The strongest positive result, the strongest counterexample

- **Positive:** Theorem B. The depth collapse of the cone is a completely positive, total-keeping channel ("neither" decays evenly into "is" and "isn't"). It is the limit of a GKSL evolution under which the cone's coordinates follow a closed law, and the density fold of any ensemble agrees with it through the average table. One hemisphere laying, sin α = q, is compatible with reading the hemisphere as pure states. Its limits: it rests on the cone-as-states reading, it carries real coherence only, and it is a channel on *points*, not a quantum structure in the density.
- **Counterexample:** the fold and the state are independent summaries.
  - μ₁ = δ at (u = 0, d = 1) and μ₂ = ½δ at the apex + ½δ at (0, 1) fold to the same thing, but their average tables are ½·1 and ¼·1: the fold forgets the total.
  - μ₁ and μ₃ = ½δ at ((½, 0), 1) + ½δ at ((−½, 0), 1) have the same average table, but they fold differently: the state forgets the spread (checks 4.2b, 4.2c).
  - With Theorem A, this proves that no density-matrix representation is at once fixed by the folded density and informative about it.
  - The secondary counterexamples are the 0.979-bit loss of 3.1, and Theorem C (the phase fold is not a channel).

## Known results used (from memory unless marked)

- Measure-and-prepare form of positive maps out of a commutative algebra.
- Choi's theorem, and the partial transpose as the standard positive but not completely positive map.
- The tetrahedron of unital qubit channels.
- The Holevo bound and the Helstrom bound.
- The GKSL form of open-system evolution.
- Lumpability (Kemeny and Snell).
- Rebits as qubits with the phase forgotten. Opened through Emergent Mind (abstract only): Aleksandrova, Borish and Wootters, arXiv:1210.4535, where the complex phase is replaced by one binary object, the "ubit".

No novelty is claimed for any of these. What is particular to this report is the pieces applied to the cone and the three folds: 2.2, 2.4's double cover of the lateral surface, 3.1's 0.979 bits, Theorem B's channel and its unique laying, and section 6's one-bit sufficiency.

## Limits

- One investigator and no independent review.
- Only Theorem C is in Lean. Theorems A and B and sections 2, 3, 5 and 6 are on paper and checked by script.
- The cone-as-states reading (C-082) is not adopted, and Theorem B depends on it.
- Nothing here says which fold, if any, nature uses, or what any of it means.
