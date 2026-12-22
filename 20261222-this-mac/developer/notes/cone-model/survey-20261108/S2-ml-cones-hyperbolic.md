# S2: cones and hyperbolic geometry for hierarchies, entailment and partial orders in machine learning

Agent-written, 2026-11-08, survey strand S2 of `BRIEF.md`. Findings, not decisions: Billy decides. Tools used: Emergent Mind (27 calls), alphaXiv full-text page reads, Lune (peer-reviewed full text), OpenAlex reference resolution. "Read: sections" means the relevant pages of the paper were read in full text; "abstract" means only the abstract; "metadata" means only the existence, authors, venue and DOI were verified. Anything from memory is marked so.

---

## 1. Verdict

The machine-learning literature strongly backs the general idea of the model: a cone at a point that contains "what follows from" that point is exactly how hyperbolic entailment cones, order embeddings, box embeddings and Lorentzian causal embeddings encode a partial order. In every one of those constructions the things that follow sit **inside** the ancestor's cone, so Billy's ruling that facts sit inside matches the field. It also backs the exponential count law, but only where the tree's nodes live in the hyperbolic region. Version 4 moves the facts into a flat inside and gives the exponential room to expressions outside. That is coherent only if the branching hierarchy is the hierarchy of expressions (Kelsen's norms), and the literature gives no reason for it. Most important: the closest precedent for the whole picture, Krioukov et al.'s "Network Cosmology" (2012), has hyperbolic planes **inside** the light cone and de Sitter space **outside**, joined by a reflection across the cone that keeps direction. That settles the open mismatch in BRIEF.md against the wording "the outside of the cone is the hyperbolic space", and it gives the model a ready-made map from facts to expressions. Finally, the model's reading of the Platonic Representation Hypothesis (§6A) is an analogy, not a consequence. The hypothesis is about similarity structure converging across models, not about counts shrinking toward an apex, and the newest calibrated test (Gröger et al., ICML 2026) finds that only local neighbourhood rank survives.

## 2. What the literature supports, with sources

### 2.1 Exponential volume growth matches tree growth (question 1)

- **The mechanism is standard and proved.** Ganea, Bécigneul and Hofmann (ICML 2018, arXiv 1804.01882, §2.2, read) state the two directions:
  - Gromov (1987) and Bowditch: any finite set of points in a δ-hyperbolic space is within O(δ log n) of a weighted tree.
  - Conversely, any tree embeds in the Poincaré disk with arbitrarily low distortion in 2 dimensions, which no Euclidean space allows (Sarkar 2011; De Sa et al. 2018).
  - Their stated reason: "trees ... have an exponentially increasing number of nodes with depth", and only hyperbolic space has room for that. The Poincaré ball is log(1+√2)-hyperbolic; Rⁿ for n ≥ 2 is not δ-hyperbolic for any δ.
- **The exact construction.** Sala, De Sa, Gu and Ré, "Representation Tradeoffs for Hyperbolic Embeddings" (ICML 2018, arXiv 1804.03329, §3 and App. D, read) give Sarkar's construction:
  - The root goes at the origin. Each node's children go evenly on a hyperbolic circle of radius τ around it.
  - With τ = ((1+ε)/ε)·2 log(deg_max/(π/2)), worst-case distortion is at most 1+ε.
  - The price is precision. Distances of size d need about d bits in hyperbolic space (log d in Euclidean), so the bits needed are Θ((ℓ/ε) log deg_max) for longest path ℓ. The lower bound is matched by an explicit graph, and it is model-independent by a ball-covering argument: log V(d)/V(ε) bits, with V exponential in d.
  - They attribute the Euclidean impossibility to Bourgain's theorem via Linial, London and Rabinovich (1995). The fixed rate Θ(√log log n) for complete binary trees is Matoušek (1999), verified as metadata only; the rate itself is from memory.
- **The count law of version 2 is this construction stacked over depth.** Put Sarkar's tree with the root at the apex's (x, z). Level k sits at hyperbolic radius about kτ, so levels 0..k fill the disc of radius kτ, whose area is 2π(cosh kτ − 1). That is Theorem 4.2 with κ = τ and λ ≥ log b (Theorem 5.2). Krioukov et al. (2012, §II.C, read) state the same thing dynamically: in the popularity-similarity model, node n is born at radius ln n "on the edge of an expanding hyperbolic disc of radius r₀ = ln n₀". So the version-2 cone in H² × R is the spacetime diagram of a growing hyperbolic network, with depth as network time. **Verdict on the count law: supported, as a modelling assumption that hierarchies are tree-like.** It is not a law of nature. Suzuki et al. (ICML 2021, Lune snippet) show that hyperbolic ordinal embedding has an exponentially larger generalization bound, "we should not use hyperbolic space if euclidean space can represent the dissimilarity well". So tree-likeness has to be measured on the data, for example as Gromov δ.
- **Where the hyperbolic room sits.** In every hierarchy embedding read here, the nodes of the tree are in the hyperbolic region:
  - general items near the origin, specific ones toward the boundary (Nickel & Kiela 2017 and 2018);
  - CEOs near the centre of the Enron embedding, analysts near the edge (Nickel & Kiela 2018, §4.2, read);
  - text near [ROOT], images in an outer ring (MERU, Desai et al. ICML 2023, §5, read).
  Version 2, and §12's levels under Premise L, place the facts' branching where the literature places it. Version 4 does not (see 3.1).

### 2.2 Cones as entailment order, mapped onto the model (question 2)

| Construction | Apex | "Cone" = what follows | Inside / outside | Levels | Aperture | Fit to the cone model |
|---|---|---|---|---|---|---|
| Order embeddings, Vendrov et al. 2016 (1511.06361) | each item x | O_x = {y : yᵢ ≥ xᵢ ∀i}, a translated orthant (the description in Ganea §1, read) | more specific items inside the general item's orthant | none explicit; generality = small coordinates | fixed (orthant) | Same sense of "inside". Ganea: capacity grows only linearly with dimension, and the orthants overlap heavily. |
| Hyperbolic entailment cones, Ganea et al. 2018 (1804.01882) | each item x in the Poincaré ball | S_x = exp_x of an angular cone about the outward radial axis | descendants inside (§4.1: "(u, v) as v belonging to S_u"); negatives pushed out by a margin | distance from origin = generality | ψ(x) = arcsin(K(1−‖x‖²)/‖x‖), shrinking as x goes out | Matches "what follows is inside". Two differences: every item has its own cone, nested by a transitivity property (eq. 20); and no cone is possible at the origin (Lemma 2: ψ ≤ π/2; Theorem 3 forces an ε-hole). |
| MERU, Desai et al. 2023 (2304.09172) | each text x on the Lorentz hyperboloid | Ganea's cone moved to the Lorentz model: aper(x) = arcsin(2K/(√c‖x_space‖)) | image inside its caption's cone; loss = max(0, ext(x,y) − aper(x)) | [ROOT] = hyperboloid origin, "entails the entire representation space" | shrinks with distance from root | The root at the origin entails everything: the nearest ML analogue of A. Its "cone" is the whole space, though, not a 45° cone with an outside. |
| Box / probabilistic embeddings, Lai & Hockenmaier 2017 (EACL, doi 10.18653/v1/e17-1068); Vilnis et al. 2018 (ACL, doi 10.18653/v1/p18-1025) | none; regions | containment of boxes; denotational probability | specific = smaller box inside the general box | none | n/a | Same inside sense. A probability (overlap volume) grades partial entailment, which is a precedent for a graded compatibility c_f. Metadata only; content from memory. |
| Dhall et al. 2020 (2004.03459) | label nodes | Ganea's cones, Euclidean and hyperbolic, for image label hierarchies | as Ganea | taxonomy levels | as Ganea | An application; adds nothing structural. Abstract. |
| Hyperbolic disk embeddings, Suzuki et al. 2019 (1902.04335) | formal disks (centre, radius) | disk inclusion | descendants inside | radius | n/a | Generalizes order embeddings and entailment cones. Abstract, plus Sim et al.'s note that negative radii are allowed. |
| Lorentzian / causal-set DAG embeddings: Clough & Evans 2017 (PLoS ONE, doi 10.1371/journal.pone.0187301); Sim et al. ICML 2021 (2106.08678); Law & Lucas ICLR 2023; Neural Spacetimes, Sáez de Ocáriz Borde et al. ICLR 2025 (2408.13885) | each node an event | the future light cone J⁺(u) | descendants inside (time-like); unrelated nodes space-like, i.e. outside (NST: "lack of connectivity as anti-chains") | time coordinate | **fixed 45°** (null cones) | The direct precedent for a fixed 45° cone with apex at the root and descendants inside. Here the outside means incomparable, not graded shortfall. |
| Hyperbolic geometry of complex networks, Krioukov et al. 2010 (1006.5169) | the disc centre | a node connects to nodes within hyperbolic distance R | n/a | radius = popularity (birth order), angle = similarity | n/a | Gives the model's (D, θ) a reading: depth ↔ popularity or age, direction ↔ similarity. Abstract read; the radial/angular reading from 1203.2109 §II.C. |
| Network cosmology, Krioukov et al. 2012 (1203.2109) | the ambient Minkowski origin (not a node) | see 2.3 | network on de Sitter, outside the ambient cone; dual H² inside | de Sitter time t ↔ hyperbolic radius r | each de Sitter event has its own 45° cone in conformal coordinates | See 2.3. |

**Where the model matches.**
- Consequences inside the ancestor's cone (all rows).
- A fixed 45° aperture (Lorentzian rows only).
- Angular departure from the cone as a graded penalty: Ganea's energy E(u, v) = max(0, Ξ(u, v) − ψ(u)) and MERU's ext − aper are exactly a signed departure outside the cone, measured as an angle. Definition 10.4's δ is the radial version.
- Depth ↔ generality, direction ↔ similarity (Krioukov; Nickel & Kiela).

**Where it deviates without a stated reason.**
1. **One cone only.** Every working construction gives every item its own cone and requires nesting: x′ ∈ S_x ⇒ S_{x′} ⊆ S_x (Ganea eq. 20). The model has A's cone and nothing for facts below A. Kelsen-style branching (Premise 5.1) needs exactly the per-frame nested cones the model lacks. Under Premise L this is free, since J⁺(f) ⊆ J⁺(A) for f ∈ J⁺(A). In version 4's Euclidean inside it also holds for parallel 45° cones. Either way it should be stated.
2. **Positions that carry no order.** In all of the ML work, being inside the cone is the order, because positions are fitted to the relation. Lemma 2 proves that under S1's content-blind coordinates, "inside A's cone" cannot mean "follows from A". So the model's cone is not an entailment cone in the ML sense. It is a region of the coordinate cube. That is not an error, but it means the ML precedents support the shape and not the semantics, unless positions are learned from a downstream relation (correction 2).
3. **Aperture.** Hyperbolic cones narrow with specificity. The model's single cone widens downward at a fixed 45°. That combination is Lorentzian, not hyperbolic-cone. Under Premise L it is consistent; under version 4 (a Euclidean inside) the right precedent is Ganea's Euclidean cones (eqs. 30–31), whose aperture satisfies r sin ψ(r) = K and is also not fixed.

### 2.3 Network cosmology, checked closely (question 3)

Read: §II.A–C and Appendix B of arXiv 1203.2109v2.

- **The setup is the model's §12 one dimension down.** 1+1-dimensional de Sitter space is the one-sheeted hyperboloid −z₀² + z₁² + z₂² = a² in 3-dimensional Minkowski space. In Fig. 2 the hyperbolic plane is "the upper sheet of a two-sheeted hyperboloid", −z₀² + z₁² + z₂² = −b², inside the light cone of the ambient origin, and de Sitter is outside it.
- **The duality is a reflection across the cone.** Fig. 2(b): "The mapping is the reflection between the two hyperboloids with respect to the cone shown by the dashed lines." App. B.4: the map is t = r, a = 2b, "keeping all the angular coordinates the same".
- **Asymptotic equivalence.** The past light cone of a new de Sitter event P is asymptotically the hyperbolic disc of radius t₀ about P's image. So causal-set growth on de Sitter equals popularity-similarity growth on H². Both give power-law degree with γ = 2 (Fig. 4; App. B.4).
- **Lorentz invariance.** The map is equivariant under SO(d+1, 1), the common isometry group of dS and H (App. B.5).
- **De Sitter grows exponentially.** Its spatial slices are circles of length 2πa cosh(t/a) (eqs. 1–2, B9).

**Answers to question 3.**

- *Do things live outside an entailment cone?* In the hyperbolic and box constructions, no: outside means "not entailed" (negatives). In Lorentzian ones, outside the cone means causally unrelated. Krioukov is the one precedent where everything of interest lives outside a cone: the whole network sits on de Sitter, outside the ambient origin's light cone. But that cone's apex is not a node, there is no root, and the "big bang" t = 0 is the waist circle, not a point.
- *A cone whose apex is the root of a hierarchy, in Lorentzian space?* Yes, in the causal-set embeddings: the root's future light cone contains all its descendants (Clough & Evans; Sim et al.; Law & Lucas, NST). Not in Krioukov.
  - The Lorentz-model ML papers (Nickel & Kiela 2018; MERU) put the root at the hyperboloid's lowest point, x = (1/√c, 0); MERU calls it [ROOT].
  - The ambient light cone is then the hyperboloid's asymptotic cone. Its apex is not a data point.
- **Consequence for §12.** §12's levels Σ_τ are exactly the hyperboloid (Lorentz) model of ML, rescaled. A sits where ML puts the ambient origin, one step "before" the root. As τ → 0 the levels close onto the cone, not onto A (Theorem 12.3 says so). So near A means near the whole ideal surface, which is an unusual but consistent reading.

**The open mismatch, settled by precedent.** Under Premise L the natural outside levels are de Sitter. They are Lorentzian, curvature +1/a², with exponentially expanding closed slices. Krioukov shows they are paired one to one with the inside hyperbolic levels by reflection across the cone. The exponential room outside is real, but the outside is not "the hyperbolic space". Under L the hyperbolic planes are inside.

A second standard fact, from memory (Ratcliffe, *Foundations of Hyperbolic Manifolds*, not checked): in the projective (Klein) picture, the projectivized interior of the light cone is Hⁿ, the projectivized exterior is de Sitter space, and each exterior point is the pole of a totally geodesic hyperplane of Hⁿ. That gives a second precedent-backed reading of an "expression outside": a half-space constraint on the inside, an "ought" as a cut.

### 2.4 Platonic Representation Hypothesis (question 4)

Huh, Cheung, Wang and Isola (ICML 2024, PMLR 235, confirmed on the paper's first page; arXiv 2405.07987, §§1–2, 6 and App. A read):
- A representation is characterized by its kernel K(xᵢ, xⱼ) = ⟨f(xᵢ), f(xⱼ)⟩. Alignment is a similarity of kernels; the experiments use mutual k-nearest-neighbour overlap.
- Their claim: alignment rises with competence (78 vision models, Fig. 2) and across modalities as language models improve (Fig. 3).
- Their own limits: the cross-modal score "only reaches a score of 0.16" out of 1. The argument holds strictly only for bijective observations. CKA "revealed a very weak trend", and the signal grows as k shrinks (Fig. 10).

Follow-ups:
- Gröger, Wen and Brbic, "Revisiting the Platonic Representation Hypothesis: An Aristotelian View" (ICML 2026; Lune abstract): similarity metrics are inflated by depth and width. After permutation-null calibration, global convergence "largely disappears", while "local neighborhood similarity, but not local distances" survives.
- Tjandrasuwita et al. (ICML 2025; snippet): convergence holds under perfect redundancy and weakens as modality-unique information grows.
- Kumar, Clune, Lehman and Stanley (arXiv 2505.11581; abstract): networks with identical outputs can have very different internal organization.
- In the other direction:
  - Jha et al. (NeurIPS 2025, arXiv 2505.12540; abstract): unsupervised translation between text-embedding spaces, a "strong" version holding in practice for text.
  - Ziyin and Chuang (arXiv 2507.01098; abstract): a proof of "perfect" convergence in embedded deep linear networks, which also lists six ways it can break.

Assessment of FORMAL-MODEL §6A follows in 3.4.

## 3. What the literature contradicts, or where the model is ungrounded

### 3.1 Version 4's flat inside loses tree-likeness where the facts are

- A flat disc of radius D has geodesic triangles of thickness of order D. This is elementary: the inscribed equilateral triangle has inradius D/2. So the version-4 slice is Gromov-hyperbolic only at scales beyond D, and at the material floor (largest D) the inside is least tree-like.
- Sala et al.'s precision lower bound, and the Bourgain/Linial–London–Rabinovich impossibility, say a deep, wide hierarchy cannot be held at low distortion in a Euclidean region.
- So if facts branch (Kelsen, Premise 5.1), version 4 places a branching hierarchy where the field says it does not fit. §11.5 resolves this by reading the branching as counting expressions outside. That is consistent, but the literature does not support it: no source read here puts the hierarchy's members in a flat core and their "valuations" in a hyperbolic shell.
- The ML construction closest to "flat core plus hyperbolic outside" is the ε-hole of Ganea et al. (Theorem 3), a small ball around the root where no cones are defined. It is a technical exclusion zone, not a place where data lives.

### 3.2 Under Premise L with a finite floor, the exponential count does not come back

- Corollary 12.4 recovers 2πτ²(cosh η − 1) in rapidity η. But if the cube has a material floor at D = H, the part of Σ_τ inside the cube is cosh η ≤ H/τ, with area **2πτ(H − τ)**, which is polynomial in H. (Derivation: substitute cosh η_max = H/τ.)
- So the exponential law needs either no floor (rapidity unbounded, levels running out along the cone toward its ideal circle) or a cut that is not a flat floor. The ML Lorentz model has no floor: deep nodes go to large x₀, toward the light cone. This is also where the numerical trouble is (Mishne et al., ICML 2023, "The Numerical Stability of Hyperbolic Representation Learning", Lune snippet; MERU §3 on overflow).
- This should be stated beside Corollary 12.4.

### 3.3 "The outside of the cone is the hyperbolic space"

Contradicted by the precedent of 2.3 under Premise L. It holds under version 4's construction (Definition 11.1) only because that metric was built to make it hold. No source glues a flat solid cone to a curvature −1 annulus; that construction is the model's own, and nothing found either supports or forbids it. Under L the field's answer is: H² inside, de Sitter outside.

### 3.4 §6A's reading of the hypothesis

- **What converges is different.** Huh et al.'s object is the kernel of one model's representation of a fixed dataset, compared across models. Convergence is in the space of models as capacity and task breadth grow. The cone model's Theorems 6A.1 and 6A.2 are about the number of representations at each depth inside one system. Nothing in Huh et al. is a count indexed by depth. The direction "many at the bottom, one at the top" is the model's picture, not the paper's.
- **The Plato image is not evidence.** The image that many shadows have one form is in the paper, but only as motivation.
- **Version 4 already changed the shape.** It made the count πD², so the exponential rate of Theorem 6A.2 now describes version 2 only (§11.2 lists 6A.2 as superseded). §6A's text still presents the e^κ per unit collapse.
- **The supporting evidence has weakened.** Global convergence does not survive calibration (Gröger et al. 2026). What survives is local neighbourhood rank. Huh et al. also report that only small-k metrics show the trend.
- **Caution 6A.4 is right and should lead.** It says the model has no identity criterion for "same representation", which is what kernel alignment supplies.

## 4. Precedents the model should cite or borrow, with the math it can take directly

1. **Krioukov et al. 2012, the H² ↔ dS reflection map** (App. B.4: t = r, a = 2b, angles kept).
   - Under Premise L this is a candidate for the fact → expression projection: a fact on level Σ_τ at (rapidity, θ) goes to the de Sitter point at the same θ with de Sitter time equal to the fact's hyperbolic radius.
   - It keeps direction, as Definition 11.4 does.
   - It is SO(2,1)-equivariant (App. B.5), so it respects Theorem 12.1's group.
   - It replaces "the outside is hyperbolic" with "the outside is the dual de Sitter space". Billy's call.
2. **Ganea et al. 2018 and MERU, the angular energy.** E(u, v) = max(0, Ξ(u, v) − ψ(u)), with Ξ in closed form (Ganea eq. 28 in Poincaré, eq. 31 in Euclidean; MERU eq. 11 in Lorentz). This is a tested departure measure. It can sit beside, or test against, Δ(c) = −ln c. It also gives the nesting condition, eq. 20, and the closed-form apertures (Ganea eq. 26; MERU eq. 10) if facts get their own cones.
3. **Sala et al. 2018, Sarkar's construction.** Explicit coordinates for placing a branching record in the hyperbolic region (Algorithm 1). Its scaling factor τ is the model's κ, read off the branching (τ grows as log deg_max). The bits bound says how deep a drawn hierarchy can go before the page's floats fail.
4. **Causal sets, "order plus number".** Bombelli, Lee, Meyer and Sorkin (PRL 59, 521, 1987, doi 10.1103/physrevlett.59.521, metadata) and Brightwell & Gregory (PRL 66, 260, 1991, doi 10.1103/physrevlett.66.260, metadata). From memory: in a Poisson sprinkling, the volume of an interval is the count of elements, and proper time is proportional to the length of the longest chain. Lemma 12.0 notes that the downstream order fixes the metric only up to a pointwise factor (Hawking–King–McCarthy 1976, Malament 1977, both verified as metadata). The causal-set answer is that counting supplies the factor. S5 ("width is a count") is that counting. Together they make "light-time from A" computable from the record's order alone: τ(f) ≈ c · (length of the longest chain from A to f). That is a testable definition of reality's levels in §12.
5. **Nickel & Kiela 2018, the Lorentz model.** Cite it as the ML name for §12's levels. The hyperboloid with generality read off the time coordinate (§3.3, "identify the generality of a concept simply via the norm") is already the model's "depth from A".
6. **Neural Spacetimes (ICLR 2025).** Theorem 1 (read in the introduction): any finite poset embeds causally in a product of a learnable quasi-metric space and a learnable partial order. This is the tool if the downstream relation of a real record is to be embedded rather than stipulated (correction 2).
7. **Gröger et al. 2026, calibrated alignment.** Use it if §6A is kept: it is the current test of the hypothesis.

## 5. Concrete corrections, ranked

1. **Fix the outside.** Under Premise L, state that the outside levels are de Sitter, not hyperbolic, and cite Krioukov et al. 2012 Fig. 2 and App. B. Offer Billy the reflection map (4.1) or the projective polarity (2.3) as the projection to expressions. If version 4's glued metric is kept instead, label it the model's own construction with no precedent found.
2. **Say what "inside" means.** Lemma 2 forbids reading A's cone as A's consequences when positions are content-blind. Every precedent gets entailment-by-containment only by fitting positions to the relation. Either learn positions from a downstream relation on the record (Ganea or MERU loss, NST) and treat (x, y, z) as observed features, or drop "the cone is what follows from A" as more than a picture. Section 12 (order determines geometry) and Lemma 2 (geometry carries no order) pull in opposite directions until this is settled.
3. **Give each fact its own nested cone**, the transitivity of Ganea eq. 20. Note that it is automatic under L and for parallel 45° cones.
4. **Mark where the exponential room is and why.** The literature puts the branching hierarchy's members in the hyperbolic region. Under version 4 that means the branching is of expressions, and §11.5 should cite no ML support for it, since none was found. Under L with a floor the count is polynomial (3.2); add that next to Corollary 12.4.
5. **Rewrite §6A as an analogy.** Move Caution 6A.4 to the front. Note that version 4 retires 6A.2. Cite Gröger et al. 2026 and Huh et al.'s 0.16. Possible link, interpretation only: what survives calibration is neighbourhood rank, not distance, which matches the playground's finding that each axis is ordinal only.
6. **Make light-time computable** by longest-chain length and interval counts (4.4), and name §12's construction as the hyperboloid (Lorentz) model of ML. It is not new mathematics.
7. **Use Sarkar's τ as the estimator of κ** from a record's branching, and Sala's bit bound as a limit on drawing depth.
8. **Fix a citation error elsewhere.** Report M (`ontology-handoff-20261107/research-reports/M-waves-hyperbolic-memory.md`, §6) cites Ganea, Bécigneul, Hofmann as arXiv 1805.09112. That id is their "Hyperbolic Neural Networks" (NeurIPS 2018). The entailment-cones paper is **1804.01882**; both were verified on Emergent Mind. Not edited here, per the brief.

## 6. Sources

| Citation | Id | How read |
|---|---|---|
| Nickel & Kiela, Poincaré Embeddings for Learning Hierarchical Representations, NeurIPS 2017 | arXiv 1705.08039 | abstract (Emergent Mind); content via 1806.03417 §3.1 |
| Nickel & Kiela, Learning Continuous Hierarchies in the Lorentz Model, ICML 2018 | arXiv 1806.03417 | sections 1–4 read |
| De Sa, Gu, Ré, Sala, Representation Tradeoffs for Hyperbolic Embeddings, ICML 2018 | arXiv 1804.03329 | §1, §3, App. D, App. H read |
| Sarkar, Low Distortion Delaunay Embedding of Trees in Hyperbolic Plane, Graph Drawing 2011 | doi 10.1007/978-3-642-25878-7_34 | metadata (OpenAlex); content via Sala et al. |
| Gromov, Hyperbolic Groups, 1987 | doi 10.1007/978-1-4613-9586-7_3 | metadata; theorem as stated in Ganea §2.2 |
| Matoušek, On embedding trees into uniformly convex Banach spaces, Israel J. Math 1999 | doi 10.1007/bf02785579 | metadata; rate from memory |
| Ganea, Bécigneul, Hofmann, Hyperbolic Entailment Cones, ICML 2018 | arXiv 1804.01882 | §§1–4 and App. E–G read |
| Ganea, Bécigneul, Hofmann, Hyperbolic Neural Networks, NeurIPS 2018 | arXiv 1805.09112 | abstract (to correct report M) |
| Vendrov, Kiros, Fidler, Urtasun, Order-Embeddings of Images and Language, ICLR 2016 | arXiv 1511.06361 | abstract; definition via Ganea §1 |
| Lai & Hockenmaier, Learning to Predict Denotational Probabilities for Modeling Entailment, EACL 2017 | doi 10.18653/v1/e17-1068 | metadata only |
| Vilnis, Li, Murty, McCallum, Probabilistic Embedding of Knowledge Graphs with Box Lattice Measures, ACL 2018 | doi 10.18653/v1/p18-1025 | metadata only |
| Dhall et al., Hierarchical Image Classification using Entailment Cone Embeddings, 2020 | arXiv 2004.03459 | abstract |
| Desai et al., Hyperbolic Image-Text Representations (MERU), ICML 2023 | arXiv 2304.09172 | §§1–3, 5, App. A read |
| Suzuki, Takahama, Onoda, Hyperbolic Disk Embeddings for DAGs, ICML 2019 | arXiv 1902.04335 | abstract |
| Yu, Liu, Tseng, De Sa, Shadow Cones, ICLR 2024 | arXiv 2305.15215 | Lune related-work snippet |
| Krioukov et al., Hyperbolic Geometry of Complex Networks, PRE 2010 | arXiv 1006.5169 | abstract |
| Krioukov, Kitsak, Sinkovits, Rideout, Meyer, Boguñá, Network Cosmology, Sci. Rep. 2012 | arXiv 1203.2109 | §II.A–C, Fig. 2, App. A.4, B.1–B.5 read |
| Papadopoulos et al., Popularity versus similarity in growing networks, Nature 2012 | doi 10.1038/nature11459 | metadata; model as described in 1203.2109 §II.C |
| Bianconi & Rahmede, Emergent Hyperbolic Network Geometry, Sci. Rep. 2017 | arXiv 1607.05710 | abstract (growing simplicial complexes give hyperbolic geometry; not used further) |
| Clough & Evans, Embedding graphs in Lorentzian spacetime, PLoS ONE 2017 | doi 10.1371/journal.pone.0187301; arXiv 1602.03103 | abstract |
| Sim et al., Directed Graph Embeddings in Pseudo-Riemannian Manifolds, ICML 2021 | arXiv 2106.08678 | Lune related-work snippet |
| Law & Lucas, Spacetime Representation Learning, ICLR 2023 | not resolved in OpenAlex | not read; existence and content via its description in NST App. A.5. Lune's record under this title holds NST text, so treat it with care |
| Sáez de Ocáriz Borde, Kratsios, Law, Dong, Bronstein, Neural Spacetimes for DAG Representation Learning, ICLR 2025 | arXiv 2408.13885 | abstract and introduction |
| Law, Liao, Snell, Zemel, Lorentzian Distance Learning for Hyperbolic Representations, ICML 2019 | OpenAlex W2955067198 | metadata |
| Mishne, Wan, Wang, Yang, The Numerical Stability of Hyperbolic Representation Learning, ICML 2023 | Lune | snippet |
| Suzuki et al., Generalization Error Bound for Hyperbolic Ordinal Embedding, ICML 2021 | Lune | snippet |
| Bombelli, Lee, Meyer, Sorkin, Space-time as a causal set, PRL 1987 | doi 10.1103/physrevlett.59.521 | metadata; content from memory |
| Brightwell & Gregory, Structure of random discrete spacetime, PRL 1991 | doi 10.1103/physrevlett.66.260 | metadata; content from memory |
| Hawking, King, McCarthy, J. Math. Phys. 1976 | doi 10.1063/1.522874 | metadata |
| Malament, J. Math. Phys. 1977 | doi 10.1063/1.523436 | metadata |
| Zeeman, Causality Implies the Lorentz Group, J. Math. Phys. 1964 | doi 10.1063/1.1704140 | metadata; the dimension condition was not checked |
| Huh, Cheung, Wang, Isola, The Platonic Representation Hypothesis, ICML 2024 | arXiv 2405.07987 | §§1–2, 6, App. A read; venue confirmed |
| Gröger, Wen, Brbic, Revisiting the Platonic Representation Hypothesis: An Aristotelian View, ICML 2026 | Lune | abstract |
| Tjandrasuwita, Ekbote, Ziyin, Liang, Understanding the Emergence of Multimodal Representation Alignment, ICML 2025 | Lune | snippet |
| Kumar, Clune, Lehman, Stanley, The Fractured Entangled Representation Hypothesis, 2025 | arXiv 2505.11581 | abstract |
| Jha, Zhang, Shmatikov, Morris, Harnessing the Universal Geometry of Embeddings, NeurIPS 2025 | arXiv 2505.12540 | abstract |
| Ziyin & Chuang, Proof of a perfect platonic representation hypothesis, 2025 | arXiv 2507.01098 | abstract |
| Ratcliffe, Foundations of Hyperbolic Manifolds | n/a | from memory, not checked (projective picture of Hⁿ and de Sitter) |

**Not found:** no source glues a flat solid cone to a hyperbolic exterior, as Definition 11.1 does. No source places a hierarchy's members in a flat core with their valuations in a hyperbolic shell. No ML source uses a single fixed-aperture cone from one root with a meaningful graded exterior; the nearest are Ganea's and MERU's margin losses, where the exterior means "not entailed".
