# S6, red team: is the cone model coherent, and are its physics and geometry imports earned?

Agent-written, 2026-11-08, strand S6 of the survey ordered in `BRIEF.md`. These are findings, not decisions; Billy decides. I read `../FORMAL-MODEL.md` (versions 2 to 5, all 674 lines) and `../../reconciliation-20261107/DECISIONS.md` (all 25 lines) in full. Section numbers below are FORMAL-MODEL's unless a file is named. The Emergent Mind API was not used (0 calls) because this strand is a methodology audit; Firecrawl was not used.

---

## 1. Verdict

The mathematics, taken one theorem at a time, is mostly correct. The model as a whole is not yet coherent. Its key words ("hyperbolic", "level", "outside", "ordinary", "ordinal", "downstream", "moment") have changed meaning from version to version. Version 5's headline proof (§12) holds only in a space that contradicts three of the model's own commitments: the bounded material floor (§4A, Definition 10.1), the Riemannian outside of Definition 11.1, and Lemma 2. Measured against the methodology literature, most of the physics imports are decorative. They take over a formalism without the principle that gives it meaning in physics, which is the pattern Mirowski diagnosed in neoclassical economics. Two parts of the model are structural and worth keeping: the no-content lemmas (Lemmas 1 and 2, Theorem 11.5(c)) and the count law, read as a testable claim about branching. Everything else should be repaired so that it rests on those two, or dropped.

## 2. Coherence audit

### 2.1 Places where commitments contradict each other

**C-1. The §12 asymptote cannot happen in a bounded cube. [M, checked by hand]** Definition 10.1 and §4A put the material floor at a finite depth H. §4A ends: "The material floor is therefore at finite depth from the apex." Every statement of approach in §12 (Theorems 12.2(b) and 12.2(d), 12.3 and 12.5) lets rapidity η → ∞, which means D → ∞, below the floor. Inside the cube, the level Σ_τ meets the floor D = H at ρ = √(H² − τ²). There its gap from the cone is H − √(H² − τ²) = τ²/(H + √(H² − τ²)), which is at least τ²/(2H) > 0. In the Penrose picture, v = D + ρ ≤ 2H, so V ≤ arctan(2H) < π/2, and no level ever reaches the circle 𝒞. As proved, the hypothesis needs depth without a floor. With the floor, the levels end on the floor at a finite positive gap. Nowhere does §12 mention H. This is the largest premise swap in the document.

**C-2. Premise L and Definition 11.1 cannot both be the metric. [M]** Definition 11.1 is Riemannian, ds² = +dD² + dρ² + f_D(ρ)² dθ², glued C¹ at the cone. Premise L is Lorentzian inside, ds² = −dD² + dX² + dZ². Across the cone the dD² coefficient would jump from −1 to +1, so the joined metric is not even continuous. Nothing in §11 or §12 defines a signature-changing manifold, and signature change on a null surface is a degenerate, specialist construction. §12.5 says how the two "square" is open. In fact they do not square as stated.

**C-3. Under L the outside is not hyperbolic. [M]** In flat 2+1 Minkowski space, the region outside A's light cone is foliated by one-sheeted hyperboloids ρ² − D² = σ². Each is a Lorentzian de Sitter surface of curvature +1/σ², not a hyperbolic plane. The brief notes this mismatch. It is a contradiction with the 2026-11-08 ruling "the outside of the cone is the hyperbolic space", not a loose end. Under L the hyperbolic planes are the inside's levels (Theorem 12.2(c)), the reverse of the ruling.

**C-4. "Downstream" as the causal future contradicts Lemma 2. [M]** §12.0 makes "downstream of A" exact as q ∈ J⁺(A), a relation of coordinates alone. Lemma 2 proves that following from A is not a function of coordinates, and Corollary 2.1 that every point is shared by facts that follow from A and facts that do not. If "the ontology is determined downstream of the axiom" (DECISIONS, 2026-11-08) means determination of content, §12's reading is ruled out by the model's own strongest result. If it means only "measured from A" (DECISIONS line 19 reads it that way: "every level ... is measured from A"), then J⁺ adds a causal ordering that no ruling asked for.

**C-5. The curvature of the levels is wrong under L. [M]** S6 fixes curvature −1. Under L the level Σ_τ has curvature −1/τ² (Theorem 12.2(c)), which runs from −∞ near A to about −1/H² at the floor. Corollary 12.4's "the original count law comes back" holds only after rescaling each level by τ, so it is not version 2's law at a common curvature.

**C-6. Corollary 12.4 changes S5's variable. [M]** S5 counts representations by depth d: cross-section area at fixed depth. Corollary 12.4 computes area within one level Σ_τ up to rapidity η. That is a different variable on a different surface. The S5 cross-section under L is still a Euclidean-measure disc of area πD², because Minkowski and Euclidean 3-space share the volume form dD dX dZ. So under L the axiom's representations are still polynomial (Theorem 11.3(a)), and §11.6 item 1 stays open. Corollary 12.4 does not answer it.

**C-7. Result 11.8 measures flat facts with a hyperbolic ruler. [M]** Version 4 makes the inside flat, and §11.2 says the drawing "is a picture, not an isometry, inside and out". Yet Result 11.8 computes each fact's ρ with the hyperbolic apex chart of Definition 10.4 (2 artanh|g(w)|), which is a formula for H², at points that are now in flat space. H_min = 32.0, and the shares inside at H = 2, 8, 12 and 20, therefore depend on a chart the model has declared to be only a picture. Note also that Theorem 10.7 (version 3) gives H ≤ 0.32 and Theorem 11.7 (version 4) gives H ≥ 32 on the same 83 means. A free parameter that moves by a factor of 100 when one stipulation changes is being set by the stipulation, not the data.

**C-8. Ordinal axes against metric theorems. [M + measurement theory]** `FORMAL-FOUNDATIONS-PASS-2.md` and the brief find each axis ordinal only. On an ordinal scale, any strictly increasing renumbering is admissible (Stevens 1946). Those renumberings preserve no angle, area or distance. Version 3 met this with Theorem 3A.1: declare the slice hyperbolic and the chart is fixed up to isometry. Version 4 retires 3A.1 (§11.2: it "used the homogeneity of H²"). Version 4 still uses metric quantities everywhere: 45° (S8), departure δ, −ln c, H_min, πD². So since version 4, nothing licenses treating the axis numbers as lengths. The measurement literature is clear that ordinal data cannot carry such claims without a representation theorem, for example additive conjoint measurement (Luce & Tukey 1964; Michell 1997).

**C-9. "Ordinal space" means two different things. [conceptual]** In §§0 to 3A and the pass-2 work, "ordinal" means Stevens's ordinal scale on each of x, y and z. In §12 and DECISIONS line 20, "ordinal space" means the conformal class fixed by a causal order (Hawking, King & McCarthy 1976; Malament 1977). These are different structures. The automorphisms of three ordinal axes are coordinate-wise monotone maps. The automorphisms of the Minkowski causal order are Lorentz maps, dilations and translations (Zeeman 1964). The two groups barely overlap: a coordinate-wise monotone map does not in general preserve a 45° light cone. So the theorem "the conformal version is the ordinal space" (§12.0) is true of the causal order and false of the axes' order. The hypothesis was proved about the first and is being read as about the second.

**C-10. Two wave objects share one name. [conceptual + E]** §6C's wave is a quantum walk on the eight octants Q₃. The octants cut across inside and outside the cone and ignore it. The current wave, per DECISIONS lines 13 to 15 and the brief, is a free Schrödinger field on the hyperbolic outside annulus that reflects at the cone. The ML result ("no candidate beat stay-put", §6C) tested the octant walk, so it says nothing about the current wave. Billy's ruling "Wave amplitude" (2026-11-07) was made about cells, meaning octants. Moving it to a continuum field outside the cone is a reading, not a ruling.

**C-11. Two "times". [conceptual]** Claim 6.2 and Definition 6.1 use calendar time t for content lines and entrenchment. Premise L makes depth time-like. Billy rules that moments are "not necessarily moments across time" (DECISIONS line 24). Under L the model would have one time-like coordinate inside the geometry (depth) and a second index (moments) outside it, with no stated relation between them. Theorem 6.3 (apex drift) assumed homogeneous H² slices and is retired in §11.2, so apex motion is currently undefined.

### 2.2 Rulings read more than one way across versions

| Word | Readings in the record | Where |
|---|---|---|
| hyperbolic | (a) every slice is H² at curvature −1 (S6, v2 and v3); (b) curvature −1 annulus glued to a flat disc (Def. 11.1, v4); (c) the induced geometry of spacelike hyperboloids in flat Lorentzian space, curvature −1/τ² (§12, v5) | S6, §11.1, Thm 12.2(c) |
| ordinary space | Billy's confirmation came right after "flat" was explained as "ordinary, paper geometry" (DECISIONS line 11), so it was given for the Euclidean inside. §12.0 then re-reads "ordinary" as flat Minkowski, noting that it "differs ... only in one sign". That one sign is the whole of §12. | Reading 11.0; §12.0 |
| level | (a) horizontal slice of fixed y (v2 to v4); (b) a tilted plane with Dandelin spheres (DECISIONS line 17, withdrawn at line 18); (c) three shapes in spec v9: vertical remove, Euclidean sphere, light-time hyperboloid; (d) Σ_τ (§12). Under (d) one level spans many values of y, so y (the content-share measure) stops indexing levels, and S5 and the measure for y separate. | S5, §11, §12 |
| outside | (a) a position beyond the disc (Cor. 2.2); (b) where facts sit (S9, v3); (c) where expressions sit, normative and deontic (v4); (d) the causally unreachable region (§12.5); (e) where the wave lives (DECISIONS line 14). Under (d), expressions, which are A-relative evaluations, sit exactly where A cannot reach. That inverts their meaning. | S9, §11.3, §12.5 |
| moment | (a) a time slice of the BLM record (§6C); (b) "a real parameter s along a declared variable" (Def. 6C.1); (c) not necessarily time (Billy). | §6C, DECISIONS line 24 |
| downstream | (a) "measured from A" (DECISIONS line 19); (b) the causal future J⁺(A) (§12.0); (c) follows from A, which Lemma 2 says is not positional. | §12.0, Lemma 2 |
| 45° | (a) Obelisk's Euclidean right cone; (b) slope 1 in the curvature units of H² × R (S8); (c) the null cone, which requires depth and slice distance in the same units (L). Under ordinal axes, none of these units exists (C-8). | S8, §10.1, §12 |

### 2.3 Structure the model added that no ruling or result requires

None of the following is asked for by a ruling or used by a result that a ruling needs:
- the C¹ gluing profile f_D;
- the default Δ(c) = −ln c;
- the parameter H;
- the group G_A;
- the Poincaré-disc picture versus the square (Fact 3.5′);
- the octant cells (Remark 4C.4 and §6C);
- the six-parameter Hamiltonian;
- Stipulation 6C.2 (phases zero);
- §6A's Platonic Representation reading;
- Interpretation 5.5's automorphism readings (Cyr–Kra, Morse–Hedlund);
- §§4A to 4B, which exclude H³ given a geodesic cone. These are moot once the inside is flat; they are still listed as "still about the model" in §11.2, but their premise S6 is gone.
- Premise L, Penrose compactification and Theorem 12.1's orbit structure.

Each one is labelled honestly ([S], [I] or "declared"). Labelling a choice honestly does not justify it.

## 3. Analogy audit against the literature

### 3.1 When imports are legitimate: the criteria the literature gives

- **Hesse (1966).** An analogical model has positive analogy (known shared properties), negative analogy (known differences) and neutral analogy (still open). It earns its keep by turning neutral analogy into predictions that can come out wrong. An analogy with no live neutral analogy is a description, not a model.
- **Gentner (1983), structure-mapping.** What makes an analogy sound is the carried-over relational structure, especially higher-order relations such as causes, constrains and implies. Shared surface attributes do not.
- **Hughes (1997), DDI.** A model represents through three steps. Denotation says what in the target each element stands for. Demonstration derives results inside the model. Interpretation reads the results back as claims about the target. Suárez (2004) adds that the test is whether the model licenses correct inferences about the target.
- **Weisberg (2013).** Model–target similarity is weighted matching of attributes and mechanisms against a specified target, under fidelity criteria the modeller declares. Without a specified target and declared fidelity criteria, "the model represents X" has no truth conditions.
- **Frigg & Hartmann (SEP, "Models in Science").** They survey these accounts and separate the representational function of a model from its formal properties. A model can be mathematically rich and represent nothing.
- **Mirowski (1989), *More Heat than Light*.** Neoclassical economics took over the field formalism of mid-nineteenth-century energy physics (utility as potential, prices as forces). It left behind the principle that gave the formalism content in physics, the conservation of energy, so the mathematics was "physics" in form only. The test that follows: when you import a formalism, name the physical principle that makes it go, and name its counterpart in the target.
- **Sokal & Bricmont (1997 French; 1998 English).** They list abuses: using technical terms without regard to their meaning; importing concepts from the natural sciences without justifying their relevance; displaying superficial erudition; manipulating phrases that lack meaning. Their chief example, Lacan's topology of the subject, fails because no argument links the topology to the phenomenon.
- **The physics-envy literature (Lo & Mueller 2010).** In economics and finance it warns against expecting physics-grade laws where the target lacks the stability and invariances that make physics laws possible.
- **Mechanisms (Hedström & Swedberg 1998; Hedström 2005; Hedström & Ylikoski 2010).** A social explanation needs a mechanism: entities, activities and how they produce the outcome. A covering geometry is not one.
- **Generative social science (Epstein 1999, 2006).** "If you didn't grow it, you didn't explain it." A model explains a pattern by generating it from micro-specifications.
- **The precedent closest to this project.** Lewin's *Principles of Topological Psychology* (1936) imported topology and "hodological space" into psychology. It was criticised in its own time, for example by London (1944, Psychological Review 51), for borrowing the vocabulary of physics and mathematics without the content. Lewin's verbal field theory survived. The topology did not.
- **The positive benchmarks.** Statistical physics of social dynamics (Castellano, Fortunato & Loreto 2009) is legitimate where a micro-rule (voter model, Axelrod) yields a quantitative macro-prediction. Hyperbolic geometry of networks (Krioukov et al. 2010; Boguñá, Papadopoulos & Krioukov 2010) is the model case for this project. They start from a structural fact (tree-like hierarchy, exponential expansion). They map it to negative curvature. They derive checkable consequences (degree exponent, clustering, greedy routing success) and fit the embedding to real Internet data. Quantum cognition is legitimate only where it makes a parameter-free prediction that classical probability cannot, such as the QQ-equality for question-order effects (Wang, Solloway, Shiffrin & Busemeyer 2014; Pothos & Busemeyer 2013; Busemeyer & Bruza 2012). Haven & Khrennikov (2013) are explicit that the quantum formalism is used as a probability calculus, not a claim that society is a quantum system.

The working test I apply below combines these. An import is **structural** if (i) each element denotes something specified in the social target, (ii) the physical or mathematical principle that drives the formalism has a named social counterpart, and (iii) the import yields at least one consequence that the BLM record or a dataset like E7 could refute. Otherwise it is **decorative**.

### 3.2 Grades

| Import | (i) denotation | (ii) driving principle has a social counterpart | (iii) a refutable consequence | Grade |
|---|---|---|---|---|
| **Hyperbolic slices** (S6, v2 and v3) | Partly: area = number of representations (S5) | Partly: exponential branching of norms (Premise 5.1, Kelsen). This is the same principle that justifies Krioukov's and Nickel & Kiela's (2017) use of H², since trees embed in H² with low distortion (Sarkar 2011). | Yes in principle: the count law N(d). Untested: 5 or 6 hand-assigned levels have no power (§7 E7; Clauset, Shalizi & Newman 2009). | **Structural candidate, currently orphaned.** Version 4 moved the hyperbolic region outside, where Premise 5.1 is attached only by Interpretation 11.10. No embedding has been fitted to any data. |
| **Hyperbolic outside** (v4) | Weak: departure = −ln c, with c supplied externally | None. Theorem 11.5(c) proves the geometry cannot place an expression. All the normative content is in c, and the metric only turns c into a length. | No: any monotone Δ gives the same order | **Decorative.** It adds a metric to what deontic semantics treats as an ordering (Hansson 1969: betterness rankings of worlds). |
| **Light cone** | No: what are "events", and what is the invariant speed? | None. In physics the light cone comes from an invariant signal speed (Lorentz invariance; Zeeman 1964 recovers the group from causal order). The model names no social bound on how fast constitutive depth can turn into spread in firmness or bearers. | No | **Decorative.** It matches Sokal & Bricmont's second abuse: a concept imported without a case for its relevance. |
| **Minkowski reading** (Premise L, §12) | No | None (as for the light cone) | §12's result is the textbook structure of the Milne universe: flat spacetime inside a light cone, foliated by hyperboloids of equal proper time, each a hyperbolic space. It holds for any content and any axiom. | **Decorative, and self-contradicting** (C-1 to C-6, C-9). It is the clearest Mirowski-type import here: the formalism without its principle. |
| **Wave function** (§6C, the outside wave) | Weak: amplitude over cells or the annulus; no denotation for phase | None. Quantum cognition earns its formalism through incompatible observables and order effects. The model has neither, and Stipulation 6C.2 sets phases to zero, which by Theorem 6C.6 removes interference from every test. | Tested once on the octant walk: it lost to stay-put (2.03 to 2.74 times its error). The current outside wave is untested. | **Decorative, and failed its only test.** |
| **Count law** (S5, Thm 4.2, Thm 5.2) | Yes, once an identity criterion for representations exists (§8 item 2) | Yes: branching of authorisation (Kelsen's Stufenbau) | Yes: depth profile on the versioned US Code tree (E7) | **Structural; the model's empirical core.** Weak points: the tree assumption (real hierarchies share children; Raz 1970 on chains of validity; §8 item 1) and E1 mixing stocks with flows. |
| **Penrose compactification** (Thm 12.3) | No | It is a drawing of a conformal class. It adds no information beyond Theorem 12.2. | No; and it needs unbounded depth (C-1) | **Decorative.** |
| **Dandelin spheres** | No | Dandelin (1822) proves the focus and directrix properties of conic sections. The model names no social counterpart for a focus or directrix. | No | **Decorative.** Billy withdrew free tilt himself (DECISIONS line 18). |
| **BLM case** | Coordinates are rule-based estimates made before the current geometry existed; 25 of 83 means fall outside the model's domain | n/a | It is the only contact with a target. So far: 8 validation transitions, every dynamic loses to stay-put, and the record is used after the fact to bound H | **Necessary, underpowered, used backwards.** Weisberg's point applies: without a specified target and fidelity criteria, the model cannot be wrong about BLM. |

Also decorative, though not on Billy's list: §6A (Platonic Representation Hypothesis) and Interpretation 5.5. Partly structural: the deontic reading (11.10), which is sound as an ordering and decorative as a metric. Structural and strong: Lemmas 1 and 2. They are the model's one negative result, and the literature would accept them as philosophy.

## 4. Three hostile referees, one paragraph each

**Mathematics.** "The individual derivations are mostly standard and correct, but the document never fixes the object it studies. In five versions the underlying space has been H² × R, a C¹-glued flat/hyperbolic manifold, and flat 2+1 Minkowski space, and these are not compatible (the glued metric is Riemannian; the Minkowski one is Lorentzian; the two cannot share the boundary). The headline Theorem 12.5 is the Milne foliation of the future light cone. It is in every relativity text, and it holds only as depth goes to infinity, while §4A insists the floor is at finite depth. Theorem 3A.1, the only result that licensed reading the axis numbers as lengths, has been withdrawn, yet lengths, angles and areas are still computed from them. Result 11.8 evaluates a hyperbolic distance formula in a region declared flat. Zeeman is cited 'from memory' for 2+1 dimensions (it does hold for dimension ≥ 3 and fails in 1+1, as Zeeman himself noted), but the claim is not needed. Reject until a single manifold, with a single measurement theory for its coordinates, is fixed."

**Philosophy of social science.** "This is a formalism looking for a target. The authors are admirably explicit that coordinates carry no content (Lemma 2) and that the decisive input, compatibility with the axiom, comes from outside the geometry (Theorem 11.5(c)). Taken together these say that the geometry explains nothing about which social facts follow from which. What remains is a choice of how to draw an ordering that the analyst supplies. By Hughes's DDI account the model is all demonstration, almost no denotation and interpretation labelled [I]. By Weisberg's account there is no specified target system and no fidelity criterion, so the model cannot be wrong. There is no mechanism in Hedström's sense and nothing generative in Epstein's: the one dynamic tested lost to 'nothing changes'. The light cone, the Minkowski signature, the wave function and the Penrose diagram are imported without the principles that give them content (an invariant speed, incompatible observables), which is the pattern Mirowski documented and the pattern that sank Lewin's topological psychology. The count law is the one claim that could earn the apparatus. It should be the paper."

**Physics.** "Calling depth 'time-like' requires a reason why the constitutive-to-material direction has an invariant maximum rate of 'spread', and why that rate is the same for firmness and for bearer plurality. None is given, so the 45° light cone is a choice of units dressed as causality. The 'wave function' has a Hamiltonian chosen for convenience, phases declared zero, and a measurement rule that collapses at every observation, so on the stated data it is a classical Markov chain with extra parameters. Indeed the authors' own Theorem 6C.6 says so. The newer outside wave, 'free Schrödinger on a hyperbolic annulus reflecting at the cone', has no mass, no ħ, no potential and no observable tied to any social measurement. Under the Lorentzian reading the outside region is de Sitter-like, not hyperbolic, which contradicts the ruling the construction was meant to honour. Nothing here would survive a physics review as physics. It might survive as a set of visual metaphors, if it said so."

## 5. Ranked keep, repair, drop

### Keep, in order of value

1. **Lemmas 1 and 2, Corollaries 2.1 and 2.2, Theorem 11.5(c).** Positions carry no content, and an expression needs an input beyond geometry. These are the model's most defensible results. Use them as a standing check: any later construction that reads consequence off position (as §12's J⁺ does, C-4) is wrong by the model's own theorem.
2. **The count law as an empirical hypothesis** (S5, Theorem 5.2, Theorem 5.4(a)). It is the only import with all three of denotation, a driving principle and a refutable prediction, and it follows the Krioukov pattern. Test it on the versioned US Code tree joined to the regulation-to-statute graph (§7 E7). Replace the tree assumption with a directed acyclic graph that has bounded sharing (§8 item 1).
3. **The tagging discipline and the dependency table** (§0 and §9). Nothing in the literature does this better for a speculative model. Keep it, and add a tag for "decorative / picture".
4. **Facts inside and expressions outside, joined by an external compatibility c_f** (ruled, Definition 11.4), read as an ordering. This is sound deontic structure (betterness ranking).
5. **Theorem 6B.1** (the apex at y = 1), conditional on the pass-2 definitions as stated.

### Repair, in order of urgency

1. **Measurement first.** Decide whether x, y and z are ordinal. If they are, restate every theorem so it holds under coordinate-wise monotone renumbering, or derive an interval scale (conjoint measurement: Luce & Tukey 1964; Michell 1997). Until then, every 45°, departure, H, πD² and −ln c is unit-dependent and says nothing about the target (C-8).
2. **One glossary, frozen.** Give one meaning each to "hyperbolic", "level", "outside", "ordinary", "ordinal", "downstream", "moment" and "45°" (table 2.2). Record each meaning as Billy's ruling or as a reading. Per DECISIONS line 12 he wants these shown, not asked in words; show each as a view.
3. **Premise L: adopt it with its costs, or reject it.** Adopting it means: no material floor (C-1), or else the hypothesis restated as "levels end on the floor at gap ≥ τ²/2H"; an outside that is de Sitter, not hyperbolic (C-3); Definition 11.1 abandoned (C-2); "downstream" kept apart from "follows from" (C-4); and §12 credited as the Milne foliation, not presented as new. Rejecting it means accepting Proposition 12.6, that the hypothesis fails in this form, and looking for a structural route to H1 instead. The one I see: in causal set theory, order fixes the conformal class and counting fixes the volume, "order + number = geometry" (Bombelli, Lee, Meyer & Sorkin 1987). That is the only place in the literature where an order relation and a count law together determine a geometry, and it would tie §12 to S5 instead of to a light cone. That is a lead, not a result.
4. **Recompute Result 11.8** with a stated chart for the flat inside, or withdraw H_min = 32 (C-7).
5. **Make the BLM test forward, not backward.** Estimate coordinates under a frozen geometry, then score. Grow beyond 8 validation transitions, and declare fidelity criteria in Weisberg's sense before looking.
6. **Fix Premise 5.1's source.** Kelsen's frame wording is still "from memory" (§5). Check the page in *Pure Theory of Law* (2nd ed., ch. V), and address shared authorisation (Raz 1970; Paulson 1998 on how Kelsen's theory changed over time).

### Drop, or move to `legacy/` as pictures

1. **Penrose compactification (Theorem 12.3) and the Minkowski apparatus,** unless repair 3 adopts L knowingly.
2. **Dandelin spheres,** unless a level is first defined in the ontology as a tilted plane. Even then the spheres add no social content.
3. **The wave function, and all quantum and "agentic cellular neural network" language,** until there is a test only a quantum model passes: incompatible questions and an order-effect or QQ-equality test (Wang et al. 2014). Keep the per-axis classical Markov chain (6C.8) as the honest baseline. This conflicts with Billy's "Wave amplitude" ruling, so it is his call. The finding is that, on the record and by Theorem 6C.6, the wave adds parameters and no testable content.
4. **§6A** (Platonic Representation) and **Interpretation 5.5** (automorphism readings): decorative, and they invite exactly the Sokal–Bricmont objection.
5. **§§4A and 4B** (H³ exclusion): correct, but their premise (S6 everywhere) is gone. Move them to legacy so a reader does not think they constrain version 4 or 5.
6. **Consequence 3A.2's "the numbers carry distance"**, which is already superseded. Remove it so it is not quoted.

The short version for Billy: the model is not "willy nilly" in its proofs. It is willy nilly in its target. Every import except the count law describes how to draw an ordering that someone else supplies. To stop it being willy nilly, make the count law and the no-content lemmas the spine, and require every other piece to show its denotation, its driving principle and a test it could fail.

## 6. Sources

"Verified" means the id or metadata was confirmed in this session (OpenAlex `resolve_references`, or web search for works OpenAlex does not hold). None of the sources was read in full in this session. Content statements are from memory or from abstracts and secondary summaries, as marked.

| Citation | Id | How read |
|---|---|---|
| Mirowski, *More Heat than Light*, CUP 1989 | doi 10.1017/cbo9780511559990; OpenAlex W106371187 | Verified; thesis from memory |
| Sokal & Bricmont, *Impostures intellectuelles* 1997 / *Fashionable Nonsense*, Picador 1998 | not in OpenAlex; confirmed by web (Wikipedia article and reviews) | Secondary summaries; criteria from memory and summaries |
| Hedström & Swedberg (eds.), *Social Mechanisms*, CUP 1998 (introductory essay) | doi 10.1017/cbo9780511663901.001 | Verified (chapter); from memory |
| Hedström, *Dissecting the Social*, CUP 2005 | doi 10.1017/cbo9780511488801 | Verified; from memory |
| Hedström & Ylikoski, "Causal mechanisms in the social sciences", Annu. Rev. Sociol. 2010 | doi 10.1146/annurev.soc.012809.102632 | Verified; from memory |
| Epstein, "Agent-based computational models and generative social science", Complexity 4(5) 1999 | doi 10.1002/(sici)1099-0526(199905/06)4:5<41::aid-cplx9>3.0.co;2-f | Verified; from memory |
| Epstein, *Generative Social Science*, Princeton 2006 | OpenAlex W2336652490 | Verified (likely match); from memory |
| Weisberg, *Simulation and Similarity*, OUP 2013 | doi 10.1093/acprof:oso/9780199933662.001.0001 | Verified; from memory |
| Frigg & Hartmann, "Models in Science", Stanford Encyclopedia of Philosophy (2006; revised editions to 2025) | plato.stanford.edu/entries/models-science/ | Existence and editions by web search; content from memory |
| Hughes, "Models and representation", Phil. Sci. 64 (1997) | doi 10.1086/392611 | Verified; from memory |
| Suárez, "An inferential conception of scientific representation", Phil. Sci. 2004 | doi 10.1086/421415 | Verified; from memory |
| Hesse, *Models and Analogies in Science* (1963/1966) | OpenAlex W1519496632 | Verified; from memory |
| Gentner, "Structure-mapping", Cognitive Science 7 (1983) | doi 10.1207/s15516709cog0702_3 | Verified; content also in returned snippets |
| Morgan & Morrison (eds.), *Models as Mediators*, CUP 1999 | doi 10.1017/cbo9780511660108 | Verified; background only |
| Lo & Mueller, "WARNING: Physics Envy May Be Hazardous to Your Wealth!", 2010 | doi 10.2139/ssrn.1563882 (arXiv 1003.2688, from memory) | Verified (SSRN); from memory |
| Lewin, *Principles of Topological Psychology*, 1936 | doi 10.1037/10019-000 | Verified; from memory |
| London, "Psychologists' misuse of the auxiliary concepts of physics and mathematics", Psychol. Rev. 51 (1944) | doi 10.1037/h0060199 | Existence verified; content from memory; web search found no summary |
| Sorokin, *Fads and Foibles in Modern Sociology*, 1956 | doi 10.2307/2089108 (a review in ASR) | Verified as review only; background, not cited above |
| Stevens, "On the theory of scales of measurement", Science 103 (1946) | doi 10.1126/science.103.2684.677 | Verified; from memory |
| Luce & Tukey, "Simultaneous conjoint measurement", J. Math. Psych. 1 (1964) | doi 10.1016/0022-2496(64)90015-x | Verified; from memory |
| Michell, "Quantitative science and the definition of measurement in psychology", Br. J. Psychol. 1997 | doi 10.1111/j.2044-8295.1997.tb02641.x | Verified; from memory |
| Krantz, Luce, Suppes & Tversky, *Foundations of Measurement* I (1971) | not found in OpenAlex | Not cited for content; "not found" |
| Krioukov et al., "Hyperbolic geometry of complex networks", PRE 82 (2010) | doi 10.1103/physreve.82.036106; arXiv 1006.5169 | Verified; claims from memory of the abstract |
| Boguñá, Papadopoulos & Krioukov, "Sustaining the Internet with hyperbolic mapping", Nat. Commun. 2010 | doi 10.1038/ncomms1063 | Verified; from memory |
| Nickel & Kiela, "Poincaré embeddings", 2017 | arXiv 1705.08039 | Verified; from memory |
| Sarkar, "Low distortion Delaunay embedding of trees in hyperbolic plane", 2011 | doi 10.1007/978-3-642-25878-7_34 | Verified; from memory |
| Castellano, Fortunato & Loreto, "Statistical physics of social dynamics", RMP 81 (2009) | doi 10.1103/revmodphys.81.591 | Verified; from memory |
| Zhou, Sornette, Hill & Dunbar, "Discrete hierarchical organization of social group sizes", Proc. R. Soc. B 2005 | doi 10.1098/rspb.2004.2970 | Verified; background (cf. §7 E3) |
| Clauset, Shalizi & Newman, "Power-law distributions in empirical data", SIAM Rev. 2009 | doi 10.1137/070710111 | Verified; from memory |
| Pothos & Busemeyer, BBS 36 (2013) | doi 10.1017/s0140525x12001525 | Verified; from memory |
| Wang, Solloway, Shiffrin & Busemeyer, PNAS 111 (2014) | doi 10.1073/pnas.1407756111 | Verified; QQ-equality from memory |
| Busemeyer & Bruza, *Quantum Models of Cognition and Decision*, CUP 2012 | doi 10.1017/cbo9780511997716 | Verified; from memory |
| Haven & Khrennikov, *Quantum Social Science*, CUP 2013 | doi 10.1017/cbo9781139003261 | Verified; from memory |
| Hawking, King & McCarthy, J. Math. Phys. 17 (1976) | doi 10.1063/1.522874 | Verified |
| Malament, J. Math. Phys. 18 (1977) | doi 10.1063/1.523436 | Verified |
| Zeeman, "Causality implies the Lorentz group", J. Math. Phys. 5 (1964) | doi 10.1063/1.1704140 | Verified. The dimension ≥ 3 condition and the failure in 2D were confirmed by web search (secondary papers incl. arXiv 1304.2220), which settles §12.1's "from memory" point. |
| Penrose, "Conformal treatment of infinity" (1964; republished GRG 2011) | doi 10.1007/s10714-010-1110-5 | Verified (republication) |
| Bombelli, Lee, Meyer & Sorkin, "Space-time as a causal set", PRL 59 (1987) | doi 10.1103/physrevlett.59.521 | Verified. "Order + number = geometry" from web secondary sources (arXiv 1902.00391; Wikipedia "Causal sets"). |
| Milne foliation (hyperboloids of equal proper time inside the light cone, hyperbolic spatial slices) | e.g. arXiv 1803.00174, 2202.04014 | Web search snippets only; textbook material |
| Dandelin, "Sur quelques propriétés remarquables de la focale parabolique", 1822 | doi 10.3406/marb.1822.3312 | Verified |
| Hansson, "An analysis of some deontic logics", Noûs 3 (1969) | doi 10.2307/2214372 | Verified; from memory |
| Raz, *The Concept of a Legal System*, 1970 | OpenAlex W1982523722 (a 1971 review) | Uncertain match; from memory |
| Paulson, "Four phases in Hans Kelsen's legal theory?", OJLS 18 (1998) | doi 10.1093/ojls/18.1.153 | Verified; background |
| Le Roux & Rouanet, *Geometric Data Analysis*, Kluwer 2004 | review in Math. Sci. Hum., doi 10.4000/msh.2976 | Uncertain; not used above |
