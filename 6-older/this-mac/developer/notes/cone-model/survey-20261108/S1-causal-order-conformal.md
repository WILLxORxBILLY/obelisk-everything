# S1: causal order and conformal geometry, checked against the literature

Agent-written, 2026-11-08. Strand S1 of the survey in `BRIEF.md`. These are findings, not decisions; Billy decides. Subject: `../FORMAL-MODEL.md` §12, with §11 where it touches §12.

## 1. Verdict

Under Premise L, the mathematics of §12 is right. It matches a well-known picture in mathematical physics. The inside of a point's light cone in flat spacetime is sliced into hyperbolic planes: this is the Milne universe, or "Euclidean AdS slicing". All these planes end on one circle at null infinity, the same circle where the light cone itself ends. Zeeman's theorem, which §12 cited from memory, holds in 2+1 dimensions (it needs at least 3 spacetime dimensions and fails in 1+1). So §12.1's conditional becomes unconditional.

The closest established result is the hyperbolic and de Sitter slicing of Minkowski space by de Boer and Solodukhin (2003), the geometric starting point of celestial holography. It supports Billy's hypothesis in substance. It also corrects §12's wording in three places:
- What reality and the ordinal space share asymptotically is a circle, the end of the cone at null infinity (the "celestial circle"). It is not the cone's whole surface.
- The levels outside the cone end on that same circle, but those levels are de Sitter (Lorentzian, positive curvature), not hyperbolic.
- I found no standard construction in which the outside of a flat light cone carries hyperbolic geometry. Under Premise L, Billy's ruling "the outside of the cone is the hyperbolic space" is contradicted. The only standard senses close to it are an analytic continuation (an imaginary-radius trick) and a duality in which each outside point stands for a line of the inside hyperbolic plane.

Two more corrections bear on the model's core claims:
- Corollary 12.4's "the count law comes back" holds when a level is measured in its own hyperbolic radius. Measured in depth, the variable the count law used, the growth is linear.
- "Ordinal space" in §12 means the causal partial order. That is a different object from the "ordinal axes" of the cube. In 2+1 dimensions the two are incompatible.

## 2. What the literature supports

**Lemma 12.0 (null cones are conformally invariant). Correct; standard.** If g(v,v) = 0 then Ω²g(v,v) = 0. Null geodesics are conformally invariant as unparametrised curves, so the set ∂J⁺(A) does not depend on Ω. Light-time is not conformally invariant. One loose point: a constant Ω (a dilation) keeps the family of levels and only relabels it. "Its levels differ" should read "for non-constant Ω".

**Lemma 12.0's gloss, "the order determines the metric up to a factor" (HKM 1976, Malament 1977). Correct, with conditions §12 omits.**
- Malament (1977): a bijection between two spacetimes that are both future- and past-distinguishing, preserving the chronological relation both ways, is a smooth conformal isometry. Either distinguishing condition alone is not enough.
- Hawking, King and McCarthy (1976) get the same for strongly causal spacetimes, through homeomorphisms that preserve timelike curves.
- Minguzzi and Sánchez's review (2008, Prop. 3.13, read) gives the diffeomorphism version for distinguishing spacetimes.
- The dimension condition matters. In 1+1 dimensions the causal automorphisms are arbitrary pairs of homeomorphisms of the two null coordinates (Kim 2010, quoted in Kim 2013, which I read). They need not be smooth, so the "smooth conformal" conclusion fails in 1+1. A secondary source states the combined theorem (Malament, Hawking-King-McCarthy, Levichev) for dimension n > 2. I did not read Malament's own text, so I cannot confirm that he states n > 2 explicitly.
- 2+1 Minkowski space is globally hyperbolic, so all the hypotheses hold. "The ordinal space is the conformal class" is therefore a theorem under L, as §12 says.

**Theorem 12.1 (orbits of SO⁺(2,1) × dilations). Correct.**
- The orbits of SO⁺(2,1) in A's closed future are A, the future null cone without A, and each hyperboloid Σ_τ. This is the standard orbit classification.
- Adding dilations merges the hyperboloids into the open inside I⁺(A). The invariant surfaces are then the cone, with or without A.
- Note: without the dilations every Σ_τ is invariant too. The dilations do all the work of singling out the cone, and they are conformal maps, not isometries. That fits the ordinal reading.

**Zeeman in 2+1 dimensions (§12.1, "from memory"). Verified, with Zeeman's own text not read.**
- Zeeman (1964) treats causal automorphisms of R^n_1 for n ≥ 3: every bijection preserving the causal order is an orthochronous Lorentz map composed with a translation and a dilation. Kim (2013, read in full) restates it so: "In 1964, Zeeman clarified general forms of causal automorphisms on R^n_1 with n ≥ 3."
- It fails for n = 2: Kim 2010, Low 2011, García-Parrado and Minguzzi 2011. In 1+1 the automorphism group is infinite-dimensional.
- Alexandrov proved an earlier version, credited to 1949/1950 in secondary sources. It assumes only that light cones are preserved, in dimension ≥ 3.
- Borchers and Hegerfeldt (1972) weaken the hypotheses further: light-like separation preserved in one direction, dimension ≥ 3. I verified their paper's existence (DOI); I read neither its text nor its abstract.
- So, for 2+1, the order-preserving bijections fixing A are exactly G_A, and §12.1's last sentence holds unconditionally.
- I did not find Zeeman's exact wording on 3+1 versus general n. Kim's restatement says n ≥ 3. §12.1 says Zeeman "proved [it] in 3+1 dimensions"; it should say "for spacetime dimension n ≥ 3".

**A shorter proof that the cone is ordinal.** Kronheimer and Penrose (1967) define the *horismos* x → y iff x ≤ y and not x ≪ y. A's future cone is exactly {y : A → y}, so it is defined by the order alone. In Minkowski space ≪ is itself definable from ≤. Theorem 12.1 plus Zeeman then gives the converse: no Σ_τ is definable from A and the order, because the order's automorphisms fixing A (the dilations) move it.

**Theorem 12.2 (hyperboloid levels; the Milne universe). Correct; standard.**
- I⁺(A) with metric −dτ² + τ² dH² is the Milne universe (Milne 1933): an open, k = −1 FLRW model with a(τ) = τ.
- Its slices are hyperbolic planes of curvature −1/τ² (12.2(c)).
- The gap τe^{−η} is right.
- Geodesics of the hyperboloid are its sections by planes through A (12.2(d)).
- The ideal boundary of every level is the projectivised null cone, the circle of null directions. This is the standard hyperboloid and Klein picture.
- Loose: 12.2(d)'s "distance τe^{−η}/√2 to the line D = ρ" is a Euclidean coordinate distance. In the Minkowski metric there is no positive distance to a null line. The conclusion stands; the stated measure is not a Minkowski quantity.

**Theorem 12.3 (Penrose compactification; one shared cut). Correct.**
- In null coordinates u = D − ρ, v = D + ρ, future null infinity ℐ⁺ is v = ∞. In 2+1 it is a cylinder R × S¹.
- A's cone is u = 0, so it ends on the cut {u = 0} of ℐ⁺.
- Every Σ_τ has u = τe^{−η} → 0 and v → ∞, so every hyperboloid centred on A ends on the same cut as A's light cone. That is the standard fact behind "hyperboloidal slices" ending on ℐ⁺.
- Hyperboloids centred on another event B end on B's cut, u = u_B − n·x_B, a translated cut.

**A stronger, purely order-theoretic version (my check).** Geroch, Kronheimer and Penrose (1972) build the boundary of a spacetime from the order alone, using "terminal indecomposable pasts" (TIPs). Flores, Herrera and Sánchez (2011) relate this causal boundary to the conformal boundary. For Minkowski space the future causal boundary is ℐ⁺ ∪ {i⁺}.
- The past of the cone's generator in direction n is {t − n·x < 0}.
- The past of the curve on Σ_τ going out in direction n is the same set: the leading term of the timelike condition is τe^{η}(t − n·x).
- So the end of every level in direction n *is*, order-theoretically, the end of the cone's generator in direction n. No conformal factor is involved.
- Checked numerically in the scratchpad (`chk.py`): 3999 of 4000 random points agree at finite parameter. The one disagreement is a point near the boundary at finite parameter.

This makes 12.3 a statement about the ordinal space itself, not only about one chosen compactification.

**Corollary 12.4 (cap area). Correct as stated in rapidity.** The area of a geodesic disc of radius τη on a plane of curvature −1/τ² is 2πτ²(cosh η − 1). See §3 for what it does and does not recover.

**The outside claim. Correct.**
- Outside the cone, S_σ = {ρ² − D² = σ²}, parametrised by D = σ sinh ζ, ρ = σ cosh ζ.
- Its induced metric is −σ²dζ² + σ²cosh²ζ dθ²: two-dimensional de Sitter space, Lorentzian, curvature +1/σ².
- The gap ρ − D = σe^{−ζ} → 0, so the level approaches the cone from outside.
- On it u → 0⁻ and v → ∞, so it ends on the same cut u = 0 as the inside levels (checked numerically).

This is exactly de Boer and Solodukhin's slicing. In their words, all slices "asymptote to the past or future light-cone", and the dual description lives on two spheres that are "the boundary of the light cone" (introduction and §5, read).

## 3. What the literature contradicts, or where the model is ungrounded

1. **"The outside of the cone is the hyperbolic space" fails under L.** In every standard treatment the inside of a flat light cone is hyperbolic (Milne / EAdS) and the outside is de Sitter: de Boer and Solodukhin 2003, the celestial-holography slicings (Cheung, de la Fuente and Sundrum 2017; Ball et al. 2019; Sleight and Taronna 2024), and the hyperboloid and Klein models. Version 4's hyperbolic outside (Definition 11.1) is a valid but bespoke Riemannian construction on a Euclidean inside. Proposition 12.6 shows that the Euclidean inside refutes the hypothesis. So the model cannot hold all three of these together:
   - (i) Premise L;
   - (ii) a hyperbolic outside;
   - (iii) the hypothesis as proved in §12.

   §12.5 flags this as "open". The literature settles the geometric half of it: under L the outside is de Sitter.

2. **"Shared surface" should read "shared circle".** Theorem 12.5(1) says the cone's surface is "the one surface that reality and the ordinal space share". The cone belongs to the metric as much as to the conformal class, so the sharing is trivial. Reality's levels never touch the cone; they share only its end at infinity. That end is a circle in 2+1, a sphere in 3+1. The established object is this codimension-2 cut, the "celestial sphere" or circle, not a surface.

3. **Corollary 12.4 does not bring back the count law in depth.** On Σ_τ, cosh η = D/τ. So the part of the level above depth D has area 2πτ²(D/τ − 1) = **2πτ(D − τ), linear in depth** (verified by numerical integration). The growth is exponential only in the level's intrinsic radius τη, which is about τ ln(2D/τ), logarithmic in depth.
   - Version 2's law N(d) = 2π(cosh κd − 1) was a function of depth.
   - Under L, "exponential growth with depth" is not recovered. Only "exponential growth with hyperbolic distance along a level" is.
   - The law also matches only on the level τ = 1/κ. Other levels give (2π/κ²)(cosh κd − 1) with κ = 1/τ, so the curvature differs from level to level.
   - And "level" now means a hyperboloid, not a slice of equal depth. Equal-depth slices under L are flat Euclidean planes.

4. **A finite material floor removes the asymptote.** Definition 10.1 and 11.1 use D ∈ [0, H], and Result 11.8 needs H ≥ 32. Every Σ_τ meets the floor D = H at a positive gap H − √(H² − τ²). That is 0.016 at H = 32, τ = 1, and 1.60 at τ = 10. The asymptotic contact happens only at D = ∞, past the floor. Either the floor is an idealisation at infinite depth, or the hypothesis becomes "approaches within H − √(H² − τ²)", which is no longer an asymptote.

5. **"Ordinal space" is a homonym.**
   - In the cube (FORMAL-FOUNDATIONS pass 2), "ordinal" means each axis is meaningful only up to monotone rescaling: a measurement-scale sense.
   - In §12 it means the causal partial order.
   - In 1+1 dimensions the causal order is exactly a product of two linear orders, one per *null* coordinate (García-Parrado and Minguzzi 2011, "Product posets"). Even there the ordinal coordinates are depth ± horizontal, not the cube's axes.
   - In 2+1 the causal order is rigid (Zeeman): only a 7-parameter group preserves it. Separate monotone rescalings of the cube's axes do not preserve the 45° cone.

   So the cube's ordinal axes and §12's ordinal space cannot be the same structure. §12 should say which "ordinal" it means.

6. **Premise L reinterprets the ruling.** Billy confirmed "the inside is ordinary space" after "flat" was explained to him as "ordinary, paper geometry" (Reading 11.0). That is Euclidean geometry. Minkowski space is flat but not paper geometry: depth intervals are time-like, and the cone is null, so it has zero length along its generators. §12.4 says this, and the literature adds nothing against it. But it means Premise L is a new reading, not the existing ruling.
   - Under L, §11's departure δ (a Riemannian distance to the surface) has no direct counterpart.
   - The natural outside quantity is the spacelike interval σ from A, or the de Sitter rapidity ζ.

7. **Under L the outside is causally sealed from every fact.** J⁺(A) is a future set: nothing in it has a causal future outside it. So no fact downstream of A can influence or reach an expression located outside the cone. The outward projection fact → expression goes from "downstream" to "elsewhere". This may suit a deontic reading (an ought is not caused by what is), but it should be stated.

8. **What is ordinal at infinity depends on the group.** The full conformal group SO(3,2) of compactified 2+1 Minkowski contains special conformal transformations fixing A. They preserve A's cone locally but move ℐ⁺ into the interior. What makes ℐ⁺ and the shared circle invariant is the *global* causal order of Minkowski space (Zeeman's group, whose maps extend fixing i⁰), not the local conformal class alone. This supports §12, but the honest statement is "ordinal = the global causal order", not "ordinal = conformal class".

## 4. Precedents the model should cite or borrow

- **de Boer and Solodukhin (2003)**, *A holographic reduction of Minkowski space-time*. This is the closest established result to Billy's hypothesis.
  - Minkowski space is sliced into Euclidean AdS (hyperbolic) slices inside the light cone and de Sitter slices outside.
  - All slices asymptote to the cone, and the dual theory lives on the cone's boundary at infinity.
  - The Lorentz group acts there as the conformal group.
  - The inside and outside regions are related by the analytic continuation r → it (their eq. 5.18).
  - In 2+1 this is: H² levels inside, dS₂ levels outside, one celestial circle, with SO⁺(2,1) ≅ PSL(2,R) acting on it by Möbius maps.
- **Celestial holography**: Pasterski, Shao and Strominger 2017; Cheung, de la Fuente and Sundrum 2017 (Milne/EAdS slicing); Ball et al. 2019; Sleight and Taronna 2024 (*Celestial holography revisited*, PRL 133, 241601; 2024, not the 2023 a reader might assume); Strominger's lectures, 2018.
- **2+1 specifically**: Barnich and Compère 2007 (BMS₃ at null infinity); Hartong 2016 (holographic reconstruction of 3D flat space-time). In 2+1 the superrotations are Diff(S¹), the maps of the circle that keep its cyclic order. On the 1-dimensional celestial circle, "conformal structure" reduces to a cyclic order plus, for the global group, a projective structure. This is the most literal sense in which the asymptotic shared object is *ordinal*.
- **The causal boundary** (Geroch, Kronheimer and Penrose 1972; Flores, Herrera and Sánchez 2011). The cleanest way to state Theorem 12.3 from the order alone (§2 above).
- **Kronheimer and Penrose (1967)**: causal spaces and the horismos. They give the cone an order-only definition.
- **Causal set theory**: Bombelli, Lee, Meyer and Sorkin 1987; Surya 2019 (review); Braun 2025/2026 (CQG; abstract read). Braun proves that the law of random order-adjacency matrices determines a spacetime up to isometry, a rigorous "order + number = geometry".
  - Relevant to §12: order fixes the conformal class; one volume measure ("number") fixes the rest. Reality's levels (light-time) need exactly that extra measure.
  - That is the precise sense in which reality is more than the ordinal space.
- **Martin and Panangaden (2006)**: a globally hyperbolic spacetime recovered from its causal order as a domain.
- **Milne (1933)**: the inside-the-cone cosmology. Its slices are the levels of §12.
- **Penrose's conformal treatment of infinity** (1963, 1965, republished 2011).
- **Conformal cyclic cosmology** (Penrose, *Cycles of Time*, 2010, not found in OpenAlex; Gurzadyan and Penrose 2013, verified). The remote future keeps only conformal structure, because massless physics has no clocks. This is a cosmological precedent for "reality becomes ordinal at its asymptotic surface". It is speculative physics, not established.
- **The AdS/CFT conformal boundary** (Witten 1998). The template for "a bulk geometry determined by data on a boundary that carries only conformal structure".
- **Polar (projective) duality between H² and dS₂.** Each point outside the cone, a unit spacelike vector n, corresponds to the oriented geodesic n^⊥ ∩ Σ_τ, and the half-plane, of every inside level. So de Sitter space is the space of oriented geodesics of the hyperbolic plane. Sources: arXiv 2503.05690 and 2012.14754, search snippets only, not read. This is a ready-made precedent if the outside is to hold "readings of the inside against a direction". But it makes the outside the space of hyperbolic *lines*, not a hyperbolic plane.
- **Danciger (2013)**: a geometric transition from hyperbolic to anti-de Sitter geometry through a degenerate "half-pipe" geometry. Abstract read. It is a rigorous precedent for joining a Riemannian hyperbolic region to a Lorentzian one across a degenerate interface. That is the kind of object any "hyperbolic outside glued to a Minkowski inside" would have to be.

## 5. Concrete corrections to the model, ranked

1. **Q4 / Billy's ruling.** Record that under Premise L the outside levels are de Sitter (dS₂), not hyperbolic, and that this is the standard result (de Boer and Solodukhin 2003). The only standard senses of "the outside is hyperbolic" are:
   - (a) analytic continuation τ → iσ;
   - (b) the outside as the space of hyperbolic lines, by polar duality.

   Billy must choose: Premise L with a de Sitter outside, or the Euclidean inside with a hyperbolic outside (version 4) and no §12 theorem.
2. **Theorem 12.5(1) and (3).** Replace "the one surface that reality and the ordinal space share" with "the one circle at infinity (the cut u = 0 of ℐ⁺) on which every level of reality, inside and outside the cone, ends". Say that the cone's surface itself is shared trivially and never reached.
3. **Corollary 12.4.** Add that the area above depth D on level τ is 2πτ(D − τ), linear in depth. The cosh law holds in the level's intrinsic radius, and only for τ = 1/κ. Drop or qualify "the original count law comes back".
4. **The material floor.** State that the asymptote requires D → ∞, and give the residual gap H − √(H² − τ²) at a finite floor.
5. **§12.1, Zeeman.** Replace "from memory" with the verified statement: Zeeman 1964, causal automorphisms of R^n_1 for n ≥ 3, so 2+1 is included; it fails for n = 2 (Kim 2010; Low 2011; García-Parrado and Minguzzi 2011). Also cite Alexandrov and Borchers-Hegerfeldt. Then delete the "if it holds" conditional.
6. **Lemma 12.0's gloss.** Add the hypotheses: future- and past-distinguishing (Malament), or strongly causal (HKM), with dimension ≥ 3. Add that the order fixes the conformal class, and that a volume measure is the missing ingredient ("order + number").
7. **Theorem 12.3.** Optionally restate it order-theoretically, through the causal boundary: each level's end in direction n is the TIP {t − n·x < 0}, the same as the cone generator's. That removes any dependence on the arctan compactification.
8. **Name the homonym.** "Ordinal space" in §12 means the causal order. It is not the per-axis ordinal scales of the cube, which in 2+1 do not preserve the cone.
9. **Small wording fixes.** 12.2(d): the e^{−η}/√2 is a coordinate distance, not a Minkowski one. Lemma 12.0: "levels differ" should read "for non-constant Ω". §12.5: under L the outside is causally sealed from every fact, not only from A.

## 6. Sources

"Verified" means the DOI and metadata were checked against OpenAlex on 2026-11-08.

| Citation | Id | How read |
|---|---|---|
| Zeeman, Causality implies the Lorentz group, J. Math. Phys. 5 (1964) 490 | 10.1063/1.1704140, verified | Not read; statement via Kim 2013 and search snippets |
| Kim, A characterization of causal automorphisms on two-dimensional Minkowski spacetime (2013) | arXiv:1304.2220 | Full text |
| Kim, Causal automorphisms of two-dimensional Minkowski spacetime, CQG 27 (2010) 075006 | 10.1088/0264-9381/27/7/075006, verified | Via Kim 2013 (Theorem 2.1 quoted there) |
| Low, Characterizing the causal automorphisms of 2D Minkowski space, CQG 28 (2011) 225009 | 10.1088/0264-9381/28/22/225009, verified | Via Kim 2013 |
| García-Parrado and Minguzzi, Product posets and causal automorphisms of the plane, CQG 28 (2011) 147001 | 10.1088/0264-9381/28/14/147001, verified | Title and metadata only |
| Borchers and Hegerfeldt, The structure of space-time transformations, CMP 28 (1972) 259 | 10.1007/BF01645780, verified | Not read; existence verified, content from secondary sources and prior knowledge |
| Alexandrov, A contribution to chronogeometry, Canad. J. Math. 19 (1967) 1119 | Not found in OpenAlex | Not read; cited from knowledge, unverified |
| Hawking, King and McCarthy, J. Math. Phys. 17 (1976) 174 | 10.1063/1.522874, verified | Not read; standard statement |
| Malament, J. Math. Phys. 18 (1977) 1399 | 10.1063/1.523436, verified | Not read; statement via search snippets and Minguzzi-Sánchez |
| Minguzzi and Sánchez, The causal hierarchy of spacetimes (2008) | 10.4171/051-1/9; arXiv gr-qc/0609119 | Section (Prop. 3.13) |
| Kronheimer and Penrose, On the structure of causal spaces, Proc. Camb. Phil. Soc. 63 (1967) 481 | 10.1017/s030500410004144x, verified | Not read; horismos definition from knowledge |
| Geroch, Kronheimer and Penrose, Ideal points in space-time, Proc. R. Soc. A 327 (1972) 545 | 10.1098/rspa.1972.0062, verified | Not read; TIP construction from knowledge, checked by my own calculation |
| Flores, Herrera and Sánchez, causal boundary vs conformal boundary, ATMP 15 (2011) 991 | 10.4310/atmp.2011.v15.n4.a3, verified | Title only |
| Bombelli, Lee, Meyer and Sorkin, Space-time as a causal set, PRL 59 (1987) 521 | 10.1103/physrevlett.59.521, verified | Not read |
| Surya, The causal set approach to quantum gravity, Living Rev. Rel. 22 (2019) 5 | 10.1007/s41114-019-0023-1, verified | Not read |
| Braun, Spacetime reconstruction by order and number, CQG (2026) | arXiv:2507.01907; 10.1088/1361-6382/ae456c | Abstract |
| Martin and Panangaden, A domain of spacetime intervals in general relativity, CMP 267 (2006) 563 | 10.1007/s00220-006-0066-5, verified | Not read |
| de Boer and Solodukhin, A holographic reduction of Minkowski space-time, Nucl. Phys. B 665 (2003) 545 | 10.1016/s0550-3213(03)00494-2; hep-th/0303006 | Abstract, introduction, and §5 excerpts (eq. 5.18) |
| Pasterski, Shao and Strominger, PRD 96 (2017) 065026 | 10.1103/physrevd.96.065026, verified | Not read |
| Cheung, de la Fuente and Sundrum, JHEP 01 (2017) 112 | 10.1007/jhep01(2017)112, verified | Not read |
| Ball, Himwich, Narayanan, Pasterski and Strominger, JHEP 08 (2019) 168 | 10.1007/jhep08(2019)168, verified | Not read |
| Sleight and Taronna, Celestial holography revisited, PRL 133 (2024) 241601 | 10.1103/physrevlett.133.241601; arXiv:2301.01810 | Not read |
| Strominger, Lectures on the infrared structure of gravity and gauge theory (Princeton 2018) | 10.2307/j.ctvc777qv, verified | Not read |
| Bondi, van der Burg and Metzner, Proc. R. Soc. A 269 (1962) 21 | 10.1098/rspa.1962.0161, verified | Not read |
| Sachs, Asymptotic symmetries in gravitational theory, Phys. Rev. 128 (1962) 2851 | 10.1103/physrev.128.2851, verified | Not read |
| Barnich and Compère, CQG 24 (2007) F15 (BMS₃) | 10.1088/0264-9381/24/5/f01, verified | Not read |
| Hartong, Holographic reconstruction of 3D flat space-time, JHEP 10 (2016) 104 | 10.1007/jhep10(2016)104, verified | Not read |
| Penrose, Asymptotic properties of fields and space-times, PRL 10 (1963) 66 | 10.1103/physrevlett.10.66, verified | Not read |
| Penrose, Zero rest-mass fields including gravitation, Proc. R. Soc. A 284 (1965) 159 | 10.1098/rspa.1965.0058, verified | Not read |
| Penrose, Conformal treatment of infinity (republished), GRG 43 (2011) | 10.1007/s10714-010-1110-5, verified | Not read |
| Penrose, Cycles of Time (Bodley Head 2010) | Not found in OpenAlex | Not read; from knowledge |
| Gurzadyan and Penrose, EPJ Plus 128 (2013) 22 | 10.1140/epjp/i2013-13022-4, verified | Not read |
| Milne, World-structure and the expansion of the universe, Z. Astrophys. 6 (1933) 1 | OpenAlex W3043501686 | Not read |
| Witten, Anti de Sitter space and holography, ATMP 2 (1998) 253 | 10.4310/atmp.1998.v2.n2.a2, verified | Not read |
| Danciger, A geometric transition from hyperbolic to anti de Sitter geometry, G&T 17 (2013) 3077 | 10.2140/gt.2013.17.3077, verified | Abstract |
| H²/dS polar duality | arXiv 2503.05690, 2012.14754 | Search snippets only |

**Own checks** (`python3 -I`, scratchpad `chk.py`, not saved to the repo):
- cap area above depth D equals 2πτ(D − τ), for three (τ, D) pairs;
- dS levels have u → 0⁻ and V → π/2;
- the TIP of a level curve equals the TIP of the cone's generator (3999 of 4000 random points; the one miss is near the boundary at finite parameter);
- the floor gaps quoted in §3 item 4.

Emergent Mind calls used: 9 of 40.
