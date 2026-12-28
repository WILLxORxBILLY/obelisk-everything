# Survey synthesis: is the cone model sound?

Agent-written, 2026-11-08, by the coordinating session, from the six strand reports in this folder (S1 to S6). Billy's order: "i want to make sure that we aren't just willy nilly building a model here that makes no sense". Findings, not decisions.

## How this was checked

- **The strands.** Six agents (Opus 5.5, medium) searched Emergent Mind, arXiv, Lune, OpenAlex, alphaXiv and the web, each in one area. They used about 70 Emergent Mind calls in all, and Firecrawl was out of credits. Each report marks which sources it read in full, read in part, read as abstract only, or took from memory.
- **The coordinator's own checks.** I resolved 14 of the most load-bearing citations myself against OpenAlex, Emergent Mind and arXiv:
  - De Boer & Solodukhin 2003 (Nucl. Phys. B 665; abstract read on arXiv).
  - Krioukov et al. 2012, "Network Cosmology" (Sci. Rep. 2:793).
  - Ganea et al. 2018, arXiv 1804.01882.
  - Sorkin's Valdivia notes, gr-qc/0309009.
  - Kleindessner & von Luxburg 2014.
  - Hansson 1969.
  - Jones & Pörn 1985.
  - Wang et al. 2014 (PNAS).
  - Busemeyer, Kvam & Pleskac 2019.
  - Sala et al. 2018, arXiv 1804.03329.
  - Lu, Sadiq & Governatori 2008.
  - Bény 2013.
  - Kim 2013, arXiv 1304.2220.
  - García-Parrado & Minguzzi, arXiv 1105.2192.

  All of them exist as cited. One citation error was found in an older report: M §6 gives Ganea et al. as 1805.09112, and the right id is 1804.01882.

## Verdict

The core of the model is sound and has real precedent. Much of what was built on 2026-11-07 and 2026-11-08 was not:
- the flat inside with a stretched outside;
- the free wave;
- the exact numbers;
- the reading of Kelsen;
- the claim that the asymptote holds inside the cube.

The parts were each defensible locally, but they drifted between versions without being reconciled. Billy's hypothesis, that reality shares an asymptotic boundary with the order-only space, is the strongest idea in the model. It has close published counterparts. But under the reading that makes it true, the outside of the cone is expanding (de Sitter) space, not stretched (hyperbolic) space.

## What is supported

1. **The core shape.** A reference at the top, a cone of what follows from it, and everything downstream inside the cone. Every working cone construction in machine learning puts entailed items inside their ancestor's cone (S2): order embeddings (Vendrov 2016), hyperbolic entailment cones (Ganea 2018), MERU (Desai 2023), Lorentzian and causal-set embeddings of directed graphs. Kelsen and Merkl's Stufenbau and Hart's rule of recognition give the same picture qualitatively (S4).
2. **Facts inside, their standing measured as distance from an ideal.** Preference-based deontic logic grades worlds by how ideal they are relative to a norm, and allows an ideal that is never reached: Hansson 1969, Jones & Pörn 1985, Lewis 1974 (S4). Graded compliance exists in law (Alexy) and in computing (Lu, Sadiq & Governatori 2008). The model's default, departure = −ln(compatibility), is exactly the standard map from a possibility degree to a Spohn rank (S3, S4).
3. **Billy's hypothesis, in substance.**
   - Sorkin's causal-set slogan "order + number = geometry" (gr-qc/0309009; Bombelli et al. 1987) says order alone fixes everything but scale, and counting supplies the rest (S3). That is "reality = order plus number; the ordinal space = order alone".
   - De Boer & Solodukhin 2003, the geometric base of celestial holography, slice flat spacetime into hyperbolic levels inside the light cone and de Sitter levels outside. All of those levels end on one shared circle at infinity (S1).
   - The mathematics of §12 is right as Lorentz-geometry mathematics. Zeeman's theorem holds in 2+1 dimensions, and fails only in 1+1 (S1, S3).
4. **The no-content lemmas** (Lemmas 1 and 2, Theorem 11.5(c)): a fact's position cannot say whether it follows from A. The red team rates these structural (S6).
5. **The count law, as a testable claim about branching.** Exponential growth with depth matches how hierarchies embed in hyperbolic space (Sarkar; Sala et al. 2018; Krioukov 2010 and 2012). It is testable on the versioned US Code tree (S2, S6).

## What is wrong or needs repair

1. **The outside is not hyperbolic under the light-cone reading** (S1, S2, S5, S6). No standard construction has a hyperbolic outside to a flat light cone. Under the light cone:
   - the hyperbolic planes are inside the cone, as reality's levels;
   - the outside levels are de Sitter, expanding with exponentially growing room.

   So Billy's wording "the outside of the cone is the hyperbolic space", Premise L and §12 cannot all hold. Krioukov et al. 2012 give a published reflection across the cone that maps the inside hyperbolic levels to the outside de Sitter ones. It is a ready candidate for the fact-to-expression projection (S2, S5).
2. **What is shared is a circle, not a surface** (S1). Reality's levels never touch the cone. They share the cone's circle at infinity, and so do the outside levels. Theorem 12.5 should say "shared circle at infinity".
3. **The model's finite material floor breaks the asymptote** (S1, S6; the coordinator's own error). With depth bounded by H, each level stops at the floor a small but finite distance inside the cone. The asymptote holds only if depth runs on without bound.
4. **Corollary 12.4 overstated** (S1, S2). Measured by depth, the area of a level is linear, not exponential. The cosh law holds only in the level's own radius.
5. **"Ordinal" means two things** (S3, S6). Each axis is ranked on its own, and three ranked axes give a product order. That is the 1+1-type order, which is not rigid (García-Parrado & Minguzzi). The causal order of §12 is a different object. So the round 45° cone has to be declared; it cannot be read off the axes. The specific numbers are unit choices that the axes do not fix: 45°, H, H_min = 32, the rate in −ln c, and curvature −1 (S3).
6. **A flat inside with the hierarchy in it has no precedent** (S2). Branching wants hyperbolic geometry where the items are. That favours the light-cone reading, in which the inside space is flat but its levels are hyperbolic, over version 4's flat discs.
7. **Kelsen is cited for a structure he denies** (S4). He calls positive law a dynamic system, valid by authorisation, not by content following from the apex. The model must say whether its cone is consequence or authorisation, and fix the citations to match.
8. **The wave is decorative as built** (S5, S6).
   - Free Schrödinger spreading has no finite speed, which contradicts a light cone.
   - A does not enter its equation, so colouring it by accord with A is labelling, not dynamics.
   - The quantum effects that have held up in cognition are interference from an intermediate measurement (Wang et al. 2014; Busemeyer et al. 2019), which the model's Stipulation 6C.2 removes.
   - The honest default dynamics is "stays put".
9. **Word drift** (S6, table 2.2). "Hyperbolic", "ordinary space", "level", "outside", "moment" and "downstream" each changed meaning across versions.
10. **Two pulls on "inside"** (S2, S6). In the ML precedents, being inside a cone is the entailment relation, because positions are fitted to it. In this model, positions are content-blind measures (Lemma 2), so inside cannot mean "follows from A" by itself.
11. **Social words sit in the general theory**, against Obelisk's S28 (S4). Say "evaluative" rather than "deontic" for the outside, or move status facts outside. A Searlean institutional fact is already deontic.

## Decorative, to drop or label as illustration

The Dandelin spheres, the Penrose drawing as anything more than a viewing aid, the wave function until a test only it can pass, and §6A's reading of the Platonic Representation Hypothesis (S2, S6).

## Decisions only Billy can make, in order

*Decision 1 taken, 2026-11-08:* Billy, after seeing both sides drawn: "Yes, take it" (the light-cone reading). See FORMAL-MODEL §13.

1. **The light-cone reading.**
   - Yes: the outside is expanding (de Sitter) space, reality's levels inside are the stretched planes, and the hypothesis holds, refined to a shared circle at infinity, with depth unbounded.
   - No: §12 does not apply, and the hypothesis stays open.
2. **Consequence or authorisation.** Is the cone "what follows from A" or "what A authorises" (Kelsen)?
3. **The wave.** Is it an illustration, or a model that must pass a test a Markov chain cannot?

## Reports

`S1-causal-order-conformal.md`, `S2-ml-cones-hyperbolic.md`, `S3-ordinal-measurement.md`, `S4-social-ontology-deontic.md`, `S5-waves-dynamics.md`, `S6-red-team.md`.
