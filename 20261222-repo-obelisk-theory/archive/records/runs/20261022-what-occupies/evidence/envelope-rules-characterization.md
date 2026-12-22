# Evidence: envelope rules on a self-dual cone (independent derivation)

```text
source: Letta agent-9a270238-d8aa-4514-93e1-ee47dec5815e (same agent as the aggregation report), 2026-10-22
asked by: Will, using this session's drawing-rule prompt (no Obelisk context by design)
pasted into: Fable session cranky-wright-746521 by Will on 2026-10-22; text below is as pasted (report only; the
  reasoning trace Will pasted earlier is summarised in RECORD-PROPOSAL §N)
status: evidence, not adoption. Will holds adoption authority. S54 forbids promoting the shadow rule to universal
  theory on the strength of a candidate's merits; this report is an argument, not a ruling.
notation: Letta's ρ = distance from A (FINDINGS: s); Letta's θ = tilt (FINDINGS: α); Letta's t = depth = 1 − h;
  Letta's E(θ)/3 = FINDINGS' gap_fan; Letta's V(θ) = irv of one cell = ι·π/3; Letta's Ω(θ) = FINDINGS' Ω(R).
checked by this session: hull one-point gap t·E/3 against five Monte Carlo values (§N); Ω in Letta's form equals
  FINDINGS §11.2's form at R = 1.8, 3, 5; V equals the circle-segment irv at R = 3, 5; Minkowski one-point gap
  against Monte Carlo at three points (0.150/0.147, 0.350/0.353, 0.319/0.315). Not checked: the hull
  supermodularity example (needs exact hull volumes), the fin identity, Theorem 3.3.
```

I'll verify the closed forms numerically before putting them in the report.
Envelope rules on a self‑dual cone: axioms, characterization, closed forms
Coordinates: measure from the apex A with depth t = 1 − h ∈ [0,1], horizontal vector x ∈ ℝ². Then K = {|x| ≤ t, 0 ≤ t ≤ 1} = C ∩ Σ, where C = {|x| ≤ t} is the 45° cone and Σ = {0 ≤ t ≤ 1} the slab; the pairing is the ordinary dot product ⟨(x,t),(x′,t′)⟩ = x·x′ + tt′, and C* = C (self‑dual). A point p is written (ρ, θ, φ): distance from A, polar angle from the downward axis, azimuth. Outside K means θ > π/4; t = ρ cos θ ≤ 1. Throughout
α(θ) := arccos(cot θ) ∈ (0, π/2), so tan α = √(tan²θ − 1), E(θ) := tan α − α, V(θ) := (α − sin α cos α)/3.
All closed forms below were checked numerically (exact hull volumes via scipy.spatial.ConvexHull, Monte Carlo for the rest); the derivations are in §4.
1. Axioms
For a rule S on subsets of Σ (inputs are finite P ⊆ Σ ∖ int K):
(E) K ∪ P ⊆ S(P) ⊆ Σ, measurable, finite volume. (Mon) P ⊆ P′ ⇒ S(P) ⊆ S(P′). (Id) S(S(P)) = S(P).
(Rot) S commutes with rotations about the axis.
(Cont) P ↦ vol S(P) is continuous (Hausdorff metric on finite sets of fixed cardinality).
(Zero) g(P) = vol S(P) − vol K = 0 ⟺ P ⊆ ∂K. (Forces S(∅) = K up to null sets: K is a closed set of the operator.)
(Rad) on each ray from A, ρ ↦ g({(ρ,θ,φ)}) is strictly increasing while ρ cos θ ≤ 1.
Two dominance orders on single points: D1 (same depth t, larger r ⟺ larger θ); D2 (same ρ, larger θ). "Both" = the product order. Note that V(P) := vol(K ∖ I(P)) is itself a functional of P; §3 compares g with it.
2. Structure of the admissible class
Theorem 2.1 (closure operators = Moore families). [Cited] S satisfies (E),(Mon),(Id) iff S(X) = ⋂{F ∈ ℱ : F ⊇ K ∪ X} for a family ℱ of subsets of Σ closed under arbitrary intersections and containing Σ (Moore 1910; Birkhoff, Lattice Theory, §V.1). (Rot) ⟺ ℱ is rotation‑invariant. The hull ↔ ℱ = convex subsets of Σ containing K.
Theorem 2.2 (union rules = dominance preorders). [Proved; the correspondence is Alexandroff 1937] Call S a union rule if S(P) = K ∪ ⋃{p∈P} W(p). Then S is a closure operator iff W is hereditary: p ∈ W(p) and q ∈ W(p) ⇒ W(q) ⊆ W(p). Equivalently W(p) = ↓p for the preorder q ≤ p :⟺ q ∈ W(p), and S(P) = K ∪ ↓P. Proof. S(S(P)) = K ∪ ⋃{q ∈ S(P)} W(q); this equals S(P) iff W(q) ⊆ S(P) for every q ∈ W(p), p ∈ P, which (taking P = {p}) is heredity. Conversely heredity gives ⋃_{q ∈ W(p)} W(q) = W(p). ∎ So "a dominance order on points" and "a union envelope rule" are the same object: the question's candidate orders are candidate rules. For a union rule g(P) = vol(⋃_p W(p) ∖ K) is a coverage functional: monotone and submodular (inclusion–exclusion). V(P) = vol(⋃_p {q ∈ K : ⟨q,p⟩ < 0}) is also a coverage functional. The convex hull is not a union rule and its gap is not submodular: with K's base at t = 1, p₁ = (2,0,1), p₂ = (0,2,1) give g(p₁,p₂) = 0.633 > g(p₁)+g(p₂) = 0.457 (the hull adds a "bridge" between the points); for p₂ = (−2,0,1) it is exactly additive; for nearby azimuths subadditive. [Computed.]
Self‑duality. I(P) = K ∩ P* = (K ∪ P)* ∩ Σ = cone(K ∪ P)* ∩ Σ since C* = C. Hence the V‑order on sets, carved(P) ⊆ carved(P′) ⟺ I(P) ⊇ I(P′) ⟺ cone(K ∪ P) ⊆ cone(K ∪ P′): V is monotone exactly in the inclusion order of the directional cones, and depends on nothing else. [Proved.]
3. The key question: can g track V and still grow radially?
Theorem 3.1 (obstruction, strict reading). [Proved] No rule satisfying (Rad) has a gap that is monotone with respect to the V‑preorder (cone(K∪P) ⊆ cone(K∪P′) ⇒ g(P) ≤ g(P′)) — not even on single points. Proof. For p = (ρ,θ,φ) and p′ = (λρ,θ,φ), 0 < λ < 1, cone(K∪{p}) = cone(K∪{p′}), so V‑monotonicity gives g(p) ≤ g(p′) ≤ g(p), contradicting (Rad). ∎ Equivalently: any functional monotone in the V‑order factors through the direction cone, and (Rad) forbids factoring. The conic‑hull rule S_c(P) = cone(K ∪ P) ∩ Σ is the primal twin of I(P) (S_c(P)* ∩ Σ = I(P)) and is the natural direction‑only envelope; it is admissible except for (Rad).
Theorem 3.2 (what is possible, weak reading). [Proved] The following are achievable, and achieved by rules in §4: (a) g respects the product order (both D1 and D2) and (Rad): convex hull, union‑of‑hulls, sector, Minkowski. (b) On single points g factorizes as (radial factor) × (direction functional ordered like V): hull/union‑hull give g₁ = t · E(θ)/3 = t · g_c(θ), the depth times the conic‑hull gap. (c) The direction functional can be made exactly V: the fin rule F_λ (§4.6) has g₁ = λ c(t)³ V(θ). Hence there is an admissible S with g₁(p) = (radial factor) × vol(K ∖ I({p})). Its multi‑point gap is vol of a union of fins, not λ·V(P) (the fins' overlap pattern differs from the carved regions' — no rotation‑equivariant volume‑preserving map carries carved(p) to a fin for all p, because the carved azimuthal half‑width arccos(cot u · cot θ) is not of the separable form ψ(θ) − ψ(u)). [Proved for the fin family; general multi‑point impossibility is conjecture, §7.]
Theorem 3.3 (trade‑off inside the fin family). [Proved] A depth‑capped fin (cap t_q ≤ c(t_p)) is bounded per point (g₁ ≤ λπ/3) and respects D1 but not D2; a ball‑capped fin (|q| ≤ ρ_p) respects D1 and D2 but is unbounded per point (g₁ = λρ³V(θ) up to slab truncation, ρ ≤ sec θ). Within depth‑capped fins with power‑law caps c(t) = t^k, boundedness and D2 are incompatible (if V(θ)b(θ) is increasing and ≤ C cos^{3k}θ then V·b → 0 while increasing and positive — impossible for k > 0).
4. Candidates: one‑point gaps and derivations
Set t = ρ cos θ. All rules below are rotation‑invariant and continuous; (Zero) holds because each added region has positive volume iff θ > π/4.
4.1 Convex hull H(P) = conv(K ∪ P). Closure operator (hull of a convex set with points), convex, not a union rule. g₁ = t·E(θ)/3 = ρ(√(−cos 2θ) − cos θ · arccos(cot θ))/3. Derivation. Sections at depth τ ≤ t: conv(disk(0,τ), point at distance τ tan θ), excess τ²E; sections at τ ∈ [t,1]: conv(disk(0,τ), disk(…)) — summed, the total is tE/3 (exact match to hull volumes at nine (ρ,θ) pairs). D1: E ↑ in θ. D2 (fixed ρ): d/dθ[√(−cos2θ) − cosθ·α] = cot θ √(−cos 2θ) + sin θ·α > 0. (Rad): linear in t. Unbounded: E ~ tan θ, i.e. g₁ ~ r/3 for a grazing point. Cost: non‑submodular multi‑point bridges (§2).
4.2 Union of hulls U(P) = ⋃_p conv(K ∪ {p}). Hereditary (q ∈ conv(K∪{p}) ⇒ conv(K∪{q}) ⊆ conv(K∪{p})), so a closure operator; union rule; same one‑point gap as 4.1; submodular; not convex for |P| ≥ 2; no closed form for |P| ≥ 2 (union volume).
4.3 Sector / ball‑capped conic hull Sec(p) = {q : dir q ∈ cone(K ∪ {p}), |q − A| ≤ ρ} ∩ Σ. Hereditary (cone(K∪{q}) ⊆ cone(K∪{p}) for q in the cone, radii nested), closure operator, union rule, non‑convex per point only through the slab cut. Added solid angle: Ω(θ) = √2·α − arccos(cos²α) = √2 arccos(cot θ) − arccos(cot²θ). Derivation (Gauss–Bonnet). The teardrop cone(C ∪ {d}) is bounded by the arc of ∂C with azimuth |φ| ≥ α (geodesic curvature 1, length (2π − 2α)/√2) and two planar faces through A and d tangent to C along the generators at azimuth ±α (so the turning angles there vanish); the exterior angle at d is the angle between the face normals (cos α, ±sin α, −1)/√2, i.e. arccos(cos²α). Ω(T) = 2π − (2π−2α)/√2 − arccos(cos²α); subtract Ω(C) = 2π(1 − 1/√2). Monte Carlo agrees to 1σ at θ = 50°, 55°, 70°, 85°. g₁ = ρ³Ω(θ)/3 for ρ ≤ 1; for ρ > 1 (which occurs whenever t > cos θ): g₁ = (1/3)∫_{T(θ)} min(ρ, sec u)³ dω, a one‑dimensional integral after azimuthal reduction. D1, D2 ✓ (Ω′ = α′(√2 − 2cos α/√(1+cos²α)) > 0). (Rad) strict ✓. Unbounded (ρ ≤ sec θ).
4.4 Minkowski sweep M(p) = (K ⊕ [A,p]) ∩ Σ = ([A,p] + C) ∩ Σ. Hereditary (C is a convex cone), closure operator, union rule, convex per point, contains conv(K∪{p}). g₁ = t·E(θ)/3 · (3 − 3t + t²). Derivation. Section at depth τ ≥ t is H_t ⊕ B(τ − t) with H_t = conv(disk(0,t), p_xy); Steiner: area = (πt² + t²E) + t(2π + 2E)(τ − t) + π(τ−t)², excess over πτ² equals tE(2τ − t); integrate: t³E/3 + tE(1−t). Monte Carlo within 2%. ∂g₁/∂t = E(1−t)² > 0 on [0,1): (Rad) ✓. D1 ✓; D2 ✓ since cos θ·E(θ) and 3 − 3t + t² are both increasing in θ at fixed ρ. Unbounded.
4.5 Conic hull S_c(P) = cone(K ∪ P) ∩ Σ. Closure operator, convex, g₁ = E(θ)/3 (direction‑only). Fails (Rad) only. It is the primal of I(P) and the maximal direction‑only envelope.
4.6 Fin rules F_{ψ,c}(p) = {q : π/4 ≤ u_q ≤ θ_p, |φ_q − φ_p| ≤ ψ(θ_p) − ψ(u_q), t_q ≤ c(t_p)}, with ψ increasing, ψ(π/4) = 0, c nondecreasing, c(t) ≥ t. Hereditary by the triangle inequality in azimuth (this is why the width must have the additive form ψ(θ) − ψ(u)), so a closure operator and union rule. Volume element at depth τ, polar u: τ² sin u / cos³u du dφ dτ, hence g₁ = (c(t)³/3)·∫_{π/4}^{θ} 2(ψ(θ) − ψ(u)) sin u / cos³u du. Choosing ψ_λ(u) = λ(α(u) + sin α(u) cos α(u)) gives g₁ = λ c(t)³ V(θ) exactly: differentiate, dG/dθ = ψ′(θ)(tan²θ − 1)/3 and dV/dθ = (2/3)√(−cos 2θ)/sin³θ, and ψ_λ′ = 2λcos²θ/(sin³θ √(−cos 2θ)) matches. (Checked at five angles to 10⁻¹⁵.) Non‑convex; bounded per point (λπ/3·c(1)³); D1 ✓, D2 ✗ for c(t) = t (Theorem 3.3); ball‑capped variant: g₁ = λρ³V(θ) for ρ ≤ √2, D1, D2 ✓, unbounded.
4.7 Cylinder {r ≤ 1} (any P). Fails (Zero) (g = 2π/3 for P = ∅), (Rad), and (E) for r_p > 1. Idempotent and monotone only. Variants {r ≤ max(1, max r_p)} still fail (Zero).
4.8 Other rejects. K ∪ Ball(A, max ρ_p) ∩ Σ: closure operator, rotation‑invariant, but fails (Zero) (a point of ∂K at ρ > 0 adds volume outside K). K ∪ Φ(K ∖ I(P)) for a volume‑preserving reflection Φ through ∂K (gap = V(P) exactly): fails (Id) — the reflected region at azimuths opposite P carves new interior, so S(S(P)) ≠ S(P) — and fails (Rad). This is the concrete form of Theorem 3.1.
Table
Rule	E/Mon/Id	Rot	Cont	Zero	Rad	D1	D2	Convex	Closed form	Bounded/pt	One‑point gap
Convex hull	✓	✓	✓	✓	✓	✓	✓	✓	✓	✗ (~r/3)	tE/3
Union of hulls	✓ (union)	✓	✓	✓	✓	✓	✓	per point	1‑pt only	✗	tE/3
Sector	✓ (union)	✓	✓	✓	✓	✓	✓	✗	ρ ≤ 1	✗	ρ³Ω/3
Minkowski sweep	✓ (union)	✓	✓	✓	✓	✓	✓	per point	✓	✗	tE(3−3t+t²)/3
Conic hull ∩ Σ	✓	✓	✓	✓	✗	✓	✓ (weak)	✓	✓	✗	E/3
Fin, depth cap	✓ (union)	✓	✓	✓	✓	✓	✗	✗	✓	✓	λt³V(θ)
Fin, ball cap	✓ (union)	✓	✓	✓	✓	✓	✓	✗	ρ ≤ √2	✗	λρ³V(θ)
Cylinder	E ✗	✓	✓	✗	✗	—	—	✓	✓	✓	2π/3 const
(V itself)	—	✓	✓	✓	✗	✓	✓	—	✓	✓	V(θ)
5. Counterexamples summarized
Cylinder: (Zero) fails at P = ∅; (E) fails for r_p > 1.
Conic hull / any direction‑only rule: (Rad) fails — this is the entire content of Theorem 3.1.
Hull vs. coverage structure: g_H(p₁,p₂) = 0.633 > 0.457 = g_H(p₁) + g_H(p₂) at azimuth separation π/2; V and all union rules are submodular, so the hull's multi‑point behaviour cannot be compared with V by any monotone transformation.
Reflected‑carve rule: gap = V(P) exactly, but not idempotent and not radial.
Depth‑capped fin: respects D1 and bounded, but at fixed ρ, g = λρ³cos³θ·V(θ) → 0 as θ → π/2: D2 fails.
6. Recommendation
Use the union‑of‑hulls rule U(P) = ⋃_p conv(K ∪ {p}), reported together with V(P):
it is a closure operator (hereditary union rule), rotation‑invariant, continuous, zero exactly on ∂K, strictly radial, respects both dominance orders, convex per point;
its one‑point gap has the closed form g₁ = t·E(θ)/3 = depth × conic‑hull gap, i.e. the same radial×direction factorization that is the most V can be reconciled with (Theorem 3.2);
its multi‑point gap is a coverage functional like V (monotone, submodular), so inclusion–exclusion bounds and greedy/marginal arguments transfer; the hull's bridges are avoided. Required inputs: for each p its depth t_p = 1 − h_p, polar angle θ_p, azimuth φ_p (equivalently ρ, θ, φ); the cone is fixed. Multi‑point volumes need numerical union integration (or the inclusion–exclusion bounds). If exact single‑point proportionality to V is needed, use the depth‑capped fin F_λ at the cost of convexity and D2; if boundedness against grazing points is needed, the fin is the only candidate here that provides it.
7. Open problems
Is there any closure operator with (Rad) whose multi‑point gap equals R(P)·V(P) for some radial functional R (e.g. max or mean depth)? Conjecture: no — it would require per‑point regions with the carved regions' intersection pattern, which fails for every rotation‑equivariant construction tried.
Is bounded‑per‑point incompatible with D2 for all admissible union rules (proved only for power‑law depth caps)?
A closed form for the sector gap at ρ > 1 (the min(ρ, sec u)³ integral) and for two‑point union volumes.
Whether (Cont) in the Hausdorff sense on S (not only on vol S) singles out the hull‑type rules among Moore families.
8. Ledger
Proved here: Theorem 2.2 (union rules ⟺ hereditary W); submodularity of union gaps; self‑dual reformulation of the V‑order; Theorem 3.1; Theorem 3.2 (a)–(c) with the fin identity ψ_λ; Theorem 3.3 (fin trade‑off, power‑law case); closed forms for hull, Minkowski (Steiner), sector (Gauss–Bonnet), fin, V; D1/D2 monotonicity of hull, sector, Minkowski analytically; every table entry.
Computed / numerically verified: hull gaps against exact polytope volumes (9 cases); conic gap (3); Ω(θ) by two Monte Carlo methods (4 angles); Minkowski gap (4); fin identity (5 angles); hull supermodularity example.
Cited: Moore 1910 and Birkhoff, Lattice Theory (closure operators ⟺ Moore families); Alexandroff 1937 (additive closures ⟺ preorders); Steiner formula; Gauss–Bonnet on the sphere.
Conjecture: §7 items 1, 2, 4; "fin is the only bounded candidate" is a claim about the rules listed, not a theorem.
