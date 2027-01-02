# S3. Ordinal versus metric: measurement theory and ordinal embedding

Agent-written, 2026-11-08, strand S3 of the survey ordered in `BRIEF.md`. These are findings, not decisions; Billy decides. Section numbers such as §11 and §12 refer to `../FORMAL-MODEL.md`. "[I]" marks the agent's own reasoning, not a source.

## 1. Verdict

The current geometry is **partly justified**. The rest is arbitrary in the strict measurement-theory sense: the data do not fix it. Rescale any axis by any order-preserving map and the data stay the same, but the round 45° cone, the flat inside, the curvature −1 outside, the radius ρ, the BLM bound H_min = 32 and the horn-versus-cone count law all change. A statement that changes under an allowed rescaling is not meaningful (Stevens 1946; the Suppes-Zinnes and Narens meaningfulness tradition).

Two parts of the model do have real precedent.
- **§12 is sound.** "The conformal version is the ordinal space" is a theorem, and the causal-set programme says it almost word for word. Order fixes the metric up to a conformal factor; adding a count (a volume) fixes the rest, in Sorkin's phrase "geometry = order + number". On this reading "reality" is order plus number, the "ordinal space" is order alone, and the two share the light cone, which is exactly Billy's hypothesis.
- **The departure scale −ln c can be a Spohn rank.** Rank theory has a published route to ratio-scale measurement (Hild and Spohn 2008).

What the literature does **not** support is getting a Lorentzian causal order, a round cone, or any curvature out of three separately ordinal axes. Three ranked axes give a product order. The product of two chains is the causal order of 1+1 Minkowski space, where Zeeman's rigidity fails and the order-preserving maps form an infinite-dimensional family (García-Parrado and Minguzzi). So Premise L is an added structure. Ranking facts one axis at a time cannot supply it.

## 2. What the literature supports

**2.1 Order can determine a geometry, but only order of the right kind.**
- *Order on distances (ordinal embedding).* Kleindessner and von Luxburg (COLT 2014; full text read, §§1-6). If you know every comparison of the form ‖xi − xj‖ < ‖xk − xl‖ for points dense in a ball, any realization converges to the original up to a similarity: rotation, translation, reflection and one free overall scale. Their Theorem 3 says a locally isotonic map on a dense subset of an open connected domain is a similarity. Their Theorem 4 gives the finite-sample version: approximately a similarity as n → ∞. Local comparisons suffice. This proves the conjecture of Shepard 1962/1966 and Kruskal 1964. Arias-Castro (Bernoulli 2017; abstract) adds consistency rates and comparison counts. Jain, Jamieson and Nowak (NeurIPS 2016; abstract) give noisy finite-sample prediction and recovery bounds.
  - **What order fixes here:** the configuration up to similarity.
  - **What it leaves free:** one scale, plus position and orientation.
- *Curvature from distance comparisons.* Tabaghi, Peng, Milenkovic and Dokmanić, "Geometry of Similarity Comparisons" (arXiv 2006.09858; read pp. 1-8 and proofs of Thms 1-2). Distance comparisons alone reveal the **sign** of the curvature and a lower bound on dimension. The "ordinal capacity" is infinite for hyperbolic space and finite for Euclidean and spherical space (their Theorem 1). Their tests correctly recover hyperbolicity for weighted trees and Euclidean-versus-spherical structure for map data. They note that the measure does not separate hyperbolic spaces of different dimension. They give no result on curvature **magnitude**.
- *Hyperbolic ordinal embedding exists as a method.* Suzuki et al. (ICML 2021; abstract and passages) prove generalization bounds for triplet embeddings in hyperbolic space. The bound grows exponentially with the embedding radius measured in curvature units. So in hyperbolic space the configuration's size relative to the curvature radius matters, unlike the Euclidean case. Tabaghi and Dokmanić, "Hyperbolic Distance Matrices" (KDD 2020; one table seen), give an SDP for hyperbolic metric and non-metric embedding.
- **Not found:** a Kleindessner-style uniqueness theorem for hyperbolic space, or for a mixed space like version 4's flat disc glued to a hyperbolic annulus. [I] In H², rescaling is not an isometry. Dense distance-order data should therefore fix the configuration up to isometry together with one number, its extent in curvature units, and leave no separate free scale. This is a conjecture, not a citation.

**2.2 Causal order determines the conformal class (Billy's "ordinal space").**
- Hawking, King and McCarthy 1976 and Malament 1977 (J. Math. Phys.; ids verified, read through Sorkin's account) show that the causal order of a spacetime fixes its topology, differential structure and metric up to a conformal factor.
- Zeeman 1964 shows that in Minkowski space of dimension 3 or more, the causal automorphisms are Lorentz maps, translations and dilations. Burgos and García-Parrado-Minguzzi restate this with the n ≥ 3 condition (web search results). So the §12.1 "from memory" claim for 2+1 dimensions holds: 2+1 is three dimensions.
- Sorkin, "Causal Sets: Discrete Gravity" (gr-qc/0309009; pp. 1-12 read):
  - From the causal order alone, "something is lacking … namely the conformal factor or equivalently the volume element".
  - Counting elements supplies that volume, so order plus number recovers the full metric.
  - The length of the longest chain between two related elements estimates the proper time between them (Brightwell and Gregory 1991, cited there).
  - Order alone cannot tell flat spacetime from merely conformally flat spacetime.
- **Consequences for §12:**
  - Lemma 12.0 and Theorem 12.3 are standard and correct.
  - Reality's levels (equal light-time) are not ordinal. They need the count, or chain lengths, which is what Lemma 12.0 says.
  - "The inside is ordinary (flat)" is likewise not an ordinal fact. It is part of the "number".
- Bombelli, Lee, Meyer and Sorkin 1987 (PRL; id verified, abstract level) is the founding paper.

**2.3 Partial orders do live naturally in hyperbolic and Lorentzian embeddings.**
- Clough and Evans (PLoS ONE 2017; arXiv 1602.03103, abstract) embed directed acyclic graphs, such as citation networks, in Minkowski spacetime so that the graph's order is the causal order. This is the data-side precedent for Premise L.
- Ganea, Bécigneul and Hofmann (ICML 2018) represent a partial order as nested entailment cones in hyperbolic space. Yu et al., "Shadow Cones" (ICLR 2024), and Bai et al. (NeurIPS 2021) follow. Desai et al., MERU (ICML 2023), place generic concepts near the origin of a Lorentz-model hyperboloid and specific ones outward inside cones. This is the closest machine-learning analogue of "an axiom at the apex, a cone of what follows". Vendrov et al. (order embeddings) is the Euclidean product-order version. All read at abstract or passage level.
- Krioukov et al., "Network Cosmology" (Sci. Rep. 2012; abstract): the causal network of de Sitter spacetime is asymptotically equivalent to hyperbolic growing networks. This bears directly on the open mismatch (§12.5): the natural outside levels are de Sitter, and de Sitter causal sets behave like hyperbolic networks.
- Tree-like orders embed in H² with low distortion (Sarkar 2011, verified). This backs "Kelsen branching belongs in hyperbolic space" for branching data.

**2.4 Measurement theory says how order can become amount.**
- Stevens 1946 (Science; verified) sets out the scale types by their admissible transformations. An ordinal scale admits every strictly increasing map. An interval scale admits positive affine maps. A ratio scale admits positive multiples.
- Luce and Tukey 1964 (J. Math. Psych.; verified, abstract level), and Foundations of Measurement Vol. I (Krantz, Luce, Suppes and Tversky 1971; not read here, from memory), give additive conjoint measurement. Suppose one ordering of combinations (x, y) satisfies independence, double cancellation, solvability and an Archimedean condition. Then each factor gets an **interval** scale with a common unit. That is the standard way ordinal judgments yield metric axes. The conditions can be tested.
- Beals, Krantz and Tversky 1968 and Tversky and Krantz 1970 (both verified, abstract level) give axioms on a proximity ordering over a product space. Under them dissimilarity has an additive-difference or Minkowski power-metric representation, and the axioms can be tested. Foundations of Measurement Vol. II (1989; not read, from memory) extends this to geometric representations.
- In every case the geometry is earned by a **joint** ordering across axes or pairs. Separate per-axis ranks are never enough.

## 3. Where the model is contradicted or ungrounded

1. **The admissible group of three ordinal axes is too large for any metric to be meaningful.** [I, standard measurement theory] With x, y and z each ordinal, the allowed rescalings are (fx, fy, fz) with each map strictly increasing. Under them:
   - the round cross-section ρ = √(Δx² + Δz²) is not invariant;
   - neither is the 45° slope, the curvature (0 inside, −1 outside), or "fact inside the cone" (Theorem 11.7);
   - neither is H_min = 32 (Result 11.8);
   - the order on |x_f − x_A| between facts on opposite sides of A is not invariant either.

   What is invariant: A is at the top of y, and a product-order "cone" {q : q ≤ A coordinatewise} survives. That cone is an orthant with flat faces and right angles, not a round 45° cone.
2. **The ordinal space built from the axes is not a Lorentzian conformal class.** The product of two chains is exactly the causal order of 1+1 Minkowski space (García-Parrado Gómez-Lobo and Minguzzi, arXiv 1105.2192, abstract). There the order-preserving maps are (u, v) ↦ (f(u), g(v)), an infinite-dimensional family. Zeeman's rigidity needs round light cones in dimension 3 or more (Sorkin p. 2; Low, cited in search results). So §12's identification "ordinal space = conformal class" holds only if the downstream order is **declared** to be a 2+1 Lorentzian causal order, round cones included. Premise L currently says "flat 2+1 Minkowski", which contains this, but §12.0 presents the identification as coming from the data's order. It does not.
3. **Horn versus cone cannot be decided on an ordinal depth.** For any increasing count N(d), a monotone change d' = g(d) turns exponential growth into polynomial growth or the reverse. So Theorem 4.2's 2π(cosh κd − 1) and Theorem 11.3's πD² differ in content only once depth is at least an interval scale. The reconciliation note (DECISIONS line 51) already found the six-level version of this problem.
4. **The departure rate "1" and "halving compatibility doubles the room" (11.5(d)) depend on the unit.** If c is read as a possibility degree, −ln c is a Spohn rank (π = e^{−κ}; Dubois and Prade 1990, verified, and FORMAL-FOUNDATIONS-PASS-2 §1.2). Ranks are at best a ratio scale (Hild and Spohn 2008), so κ ↦ λκ is admissible. Then c ↦ c^λ, the room's exponential rate becomes λ, and "halving c" is not invariant. What is invariant: the room grows exponentially in rank, and doubling the rank squares the compatibility.
5. **The ordinal-embedding theorems do not apply to the model's data as collected.** They need comparisons of distances, and many of them: dense samples (Kleindessner and von Luxburg), or about d·n·log n noisy triplets (Jain et al.). The record has per-axis estimates for 83 component means, or 7 facts in the ML run, and no distance comparisons at all.
6. **Not found: any literature placing qualitative or ordinal belief, ranking functions, possibility measures or deontic orderings on hyperbolic or Lorentzian spaces.** Searched: Emergent Mind (three queries), Lune, and the earlier PASS-2 sources. The closest work is machine-learning entailment cones and Lorentzian order embeddings (2.3), which concern taxonomies, not belief or norms. Any such placement in the model would be new and should be labelled as a proposal.

## 4. Precedents the model should cite or borrow

- **Sorkin's slogan, "order + number = geometry"** (gr-qc/0309009; Bombelli et al. 1987), is the exact frame for Billy's hypothesis.
  - The ordinal space is the order.
  - Reality is order plus a volume measure.
  - The light cone is what the two share, because it is conformally invariant (Lemma 12.0).
  - The discrete version comes with tools: the longest chain estimates proper time, so reality's levels Σ_τ could be computed from a fact order by counting, with no coordinates needed.
- **Hild and Spohn 2008** (Artif. Intell. 172:1195; verified; abstract level via the indexing services, not read in full). Ranks can be reconstructed from iterated contraction behaviour uniquely up to a multiplicative constant, that is, on a ratio scale. This is the one candidate measurement theorem PASS-2 left unread, and it is the right home for departure.
- **Luce-Tukey conjoint measurement and Tversky-Krantz proximity axioms** are the testable route from ordinal judgments to interval axes and a metric.
- **Clough and Evans 2017** is the method for fitting a fact order into Minkowski space, so Premise L becomes something that can be fitted and tested.
- **Tabaghi et al. 2020/21** is a test of the curvature's sign from distance comparisons only. It could test "the outside is hyperbolic" without any metric data.
- **MERU (Desai et al. 2023) and hyperbolic entailment cones (Ganea et al. 2018)** are working systems with a cone of entailment in hyperbolic or Lorentzian space.
- **Krioukov et al. 2012** is the bridge between de Sitter levels outside and hyperbolic branching, relevant to the §12.5 mismatch.

## 5. Concrete corrections, ranked by necessity

1. **Declare the scale type and admissible group of each coordinate actually used by the geometry, and run a meaningfulness check on every theorem.** As things stand (all ordinal), only order-theoretic statements survive. This is the minimum for the geometry to mean anything.
2. **Declare which extra structure turns order into amount.** Without one of the following, the metric is a picture.
   - (a) **Order plus number (Sorkin):** a counting measure on facts or expressions, with number equal to volume. This fixes the conformal factor. It fits §12 best, but it makes the count law a definition of the measure rather than a test.
   - (b) **Conjoint or proximity axioms (Luce-Tukey; Tversky-Krantz):** elicit joint orderings and test cancellation. If they hold, the axes become interval scales with a common unit.
   - (c) **Distance comparisons (ordinal embedding):** elicit triplets such as "is f's expression nearer the ideal than g's?" Then Kleindessner's uniqueness theorem (Euclidean inside) and Tabaghi's curvature-sign test (outside) apply.
   - (d) **For departure alone:** declare c a possibility degree, so −ln c = κ is a Spohn rank, ratio scale by Hild-Spohn.
3. **Restate Premise L as a declaration of a Lorentzian causal order of dimension 2+1 with round cones**, not as something read off the axes. Add the 1+1 caveat (product orders have no rigidity) to §12.0 and §12.5.
4. **Declare the unit links.** "One unit of depth = one unit of radius" is what makes the cone 45°. Under L this is the c = 1 convention and is harmless. Under a Euclidean inside it is an extra assumption. "One rank unit = one curvature length" is what makes the outside curvature −1 and the departure rate 1. State both as conventions.
5. **Drop or relabel results that are not meaningful under the current scales.** These are H_min = 32 and the inside shares in Result 11.8, Theorem 11.5(d)'s "halving", and any horn-versus-cone conclusion. Relabel each as "conditional on interval depth or ratio departure".
6. **Name the level structure as non-ordinal.** Reality's hyperboloid levels and the flatness of the inside belong to the "number", not the order (Sorkin p. 2). §12's own Lemma 12.0 already says this; the prose should match it.

**Plain answer to question 4.** The metric geometry is justified only as a declared model. The light-cone skeleton of §12 is a genuine theorem once the causal order is declared, and the Spohn reading gives departure a defensible ratio scale. Everything quantitative beyond that (45° under a Euclidean inside, flat versus hyperbolic, curvature −1, ρ, H, the count law) is arbitrary relative to ordinal axes until one of the declarations in 5.2 is made and, ideally, tested.

## 6. Sources

| Citation | Id | How read |
|---|---|---|
| Stevens, "On the theory of scales of measurement", Science 103 (1946) | doi 10.1126/science.103.2684.677 | id verified; content from memory |
| Krantz, Luce, Suppes, Tversky, Foundations of Measurement I (1971); II (1989); III (1990) | OpenAlex W2244375307; doi 10.1016/c2009-0-21635-7 | ids verified; not read, from memory |
| Suppes and Zinnes, "Basic measurement theory" (1963) | not found in OpenAlex | from memory only |
| Narens, Theories of Meaningfulness | doi 10.4324/9781410604156 | id verified; not read |
| Luce and Tukey, "Simultaneous conjoint measurement", J. Math. Psych. 1 (1964) | doi 10.1016/0022-2496(64)90015-x | id verified; abstract/memory |
| Beals, Krantz, Tversky, "Foundations of multidimensional scaling", Psych. Rev. (1968) | doi 10.1037/h0025470 | id verified; memory |
| Tversky and Krantz, "The dimensional representation and the metric structure of similarity data", J. Math. Psych. 7 (1970) | doi 10.1016/0022-2496(70)90041-6 | id verified; memory |
| Shepard 1962, Psychometrika; Shepard 1966, "Metric structures in ordinal data" | doi 10.1007/bf02289630; 10.1016/0022-2496(66)90017-4 | ids verified; cited via Kleindessner |
| Kruskal 1964, Psychometrika | doi 10.1007/bf02289565 | id verified |
| Kleindessner and von Luxburg, "Uniqueness of ordinal embedding", COLT 2014, PMLR 35 | proceedings.mlr.press/v35/kleindessner14 | full text, pp. 1-13 and appendix extracts |
| Arias-Castro, "Some theory for ordinal embedding", Bernoulli 23(3) (2017) | doi 10.3150/15-bej792; arXiv 1501.02861 | abstract |
| Jain, Jamieson, Nowak, NeurIPS 2016 | arXiv 1606.07081 | abstract |
| Tabaghi, Peng, Milenkovic, Dokmanić, "Geometry of Similarity Comparisons" | arXiv 2006.09858 (v4, no venue listed) | pp. 1-8, 16, 20 read |
| Tabaghi and Dokmanić, "Hyperbolic Distance Matrices", KDD 2020 | Lune record | one table only |
| Suzuki et al., "Generalization Error Bound for Hyperbolic Ordinal Embedding", ICML 2021 | arXiv 2105.10475 | abstract and passage |
| Hawking, King, McCarthy, J. Math. Phys. 17 (1976) | doi 10.1063/1.522874 | id verified; via Sorkin |
| Malament, J. Math. Phys. 18 (1977) | doi 10.1063/1.523436 | id verified; via Sorkin |
| Zeeman, "Causality implies the Lorentz group", J. Math. Phys. 5 (1964) | doi 10.1063/1.1704140 | id verified; n ≥ 3 condition via search results |
| García-Parrado Gómez-Lobo and Minguzzi, "Product posets and causal automorphisms of the plane" | arXiv 1105.2192 | abstract plus search summary |
| Bombelli, Lee, Meyer, Sorkin, "Space-time as a causal set", PRL 59 (1987) | doi 10.1103/physrevlett.59.521 | id verified |
| Sorkin, "Causal Sets: Discrete Gravity" | arXiv gr-qc/0309009 | pp. 1-14 read |
| Penrose, "Conformal treatment of infinity" (republished GRG 2011) | doi 10.1007/s10714-010-1110-5 | id verified |
| Clough and Evans, "Embedding graphs in Lorentzian spacetime", PLoS ONE (2017) | doi 10.1371/journal.pone.0187301; arXiv 1602.03103 | abstract |
| Krioukov et al., "Network Cosmology", Sci. Rep. 2 (2012) | doi 10.1038/srep00793; arXiv 1203.2109 | abstract |
| Ganea, Bécigneul, Hofmann, "Hyperbolic Entailment Cones", ICML 2018 | arXiv 1804.01882 | passages via citing papers |
| Yu et al., "Shadow Cones", ICLR 2024; Bai et al., NeurIPS 2021 | Lune records | passages |
| Desai et al., "Hyperbolic Image-Text Representations" (MERU), ICML 2023 | arXiv 2304.09172 | passage |
| Vendrov et al., "Order-Embeddings of Images and Language" | arXiv 1511.06361 | id verified; memory |
| Sarkar, "Low distortion Delaunay embedding of trees in hyperbolic plane" (2011) | doi 10.1007/978-3-642-25878-7_34 | id verified; memory |
| Spohn, "Ordinal conditional functions" (1988) | doi 10.1007/978-94-009-2865-7_6 | id verified; memory/PASS-2 |
| Hild and Spohn, "The measurement of ranks and the laws of iterated contraction", Artif. Intell. 172 (2008) | doi 10.1016/j.artint.2008.03.002 | abstract via index listings; full text blocked (403) |
| Dubois and Prade, "The logical view of conditioning…", IJAR (1990) | doi 10.1016/0888-613x(90)90007-o | id verified; via PASS-2 |

Search log: Emergent Mind (about 19 of 40 calls), Lune (2 calls), alphaXiv PDF reader (3), OpenAlex resolve_references (2 batches), and WebSearch/WebFetch. Firecrawl was not used.
