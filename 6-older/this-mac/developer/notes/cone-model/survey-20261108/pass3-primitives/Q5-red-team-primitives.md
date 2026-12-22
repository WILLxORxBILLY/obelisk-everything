# Q5: red team on the vertical axis, and candidate primitive sets

Agent-written, 2026-11-08 (Opus 5.5, strand Q5 of pass 3). These are findings, not decisions. I read in full: `THE-SPACE.md` (v7), `../SYNTHESIS.md`, `../pass2-standing/SYNTHESIS.md`, `../../../ontology-cube/FORMAL-FOUNDATIONS-PASS-2.md`, and the statements and proofs of Lemmas 1 and 2 in `FORMAL-MODEL.md`. Tool notes: OpenAlex `resolve_references` was out of daily budget, and Lune's corpus returned only ML venues, so it was no use here. Verification came from Emergent Mind (9 calls), the SEP and web search. Every source carries a read-status in §6.

## 1. The answer in plain sentences

1. The vertical axis as Billy now glosses it is not one quantity. It is at least five, and the physics and social examples below separate every pair of them:
   - epistemic: falsifiable or not, self-evident or not;
   - modal: necessary or contingent;
   - ontological: fundamental or derived;
   - observational: observable or not;
   - existential: mind-independent or not.
2. Two of the five already belong to other axes, and two point in opposite directions in physics.
   - "Probability 1" and "necessary" are x.
   - In quantum physics, the stuff that "exists even when not observed" with certainty is not the fundamental stuff. Classical objectivity is derived, through redundant records in the environment (Zurek). Observer-independent facts are under a no-go theorem (Brukner; Bong et al.).
   - So Billy's material pole and his "fundamental" pole are anti-aligned at the physical floor.
3. The old measure of y (acceptance-dependence) captured only the existential strand, mind-dependence. That is exactly why it scored laws and symmetries as material. Billy's new gloss does not want mind-dependence. It wants the "source of the light" strand: what everything else presupposes.
4. The reading that survives is Friedman's relativized a priori: constitutive means unfalsifiable within the framework because the framework's tests presuppose it, and revisable across frameworks. That reading keeps the model's own placement x(A) = 0. A literal reading of "self-evidently true, unfalsifiable" as necessity would put A at x = +1. That breaks the centred cone and the proof of Lemma 1, which needs x(A) < 1.
5. Of the candidate primitive sets I tested, the best supported is candidate (a):
   - keep x and z;
   - redefine y as presupposition height, meaning how long a chain of facts answers to f, in a declared answerability order;
   - measure z with the bearer-free part of the current z (O-information over subsystems).

   It fixes the agentless defect. It turns the vertical half of Reach into a theorem. It keeps A at the top of its system, the levels, Lemma 2 and standing as a relation.
6. Its price is real.
   - y becomes a position in a declared dependence order, not an intrinsic property.
   - Mind-dependence (physis and nomos) leaves the axes.
   - Pass 2's y theorem has to be re-homed.
   - x and y will correlate strongly in practice (generative entrenchment, Lange).
   - A social A sits partway up a cosmic order, not at its top.
7. Candidate (c), a purely relational set (an order plus counting, as in causal sets), is the most principled foundation for the cone. But it dissolves Lemma 2 and the named axes. Candidate (b), epistemic status plus grounding-fundamentality, is the worst: it cannot centre A, it collapses along Quine's web, and the meaning of its fundamentality axis flips under Humeanism.

## 2. Established concepts and results that bear on it

### 2.1 The five strands, and where they come apart

| Strand | Pole Billy calls "constitutive" | Pole Billy calls "material" | Home literature |
|---|---|---|---|
| E, epistemic | unfalsifiable, self-evident | testable, observed | Popper; Quine 1951; Wittgenstein, *On Certainty*; Lakatos's hard core |
| M, modal | necessary | contingent, but "probability 1" is a claim of firmness | Kripke 1980; Lange 2009 |
| F, ontological | fundamental, ungrounded, "source" | derived | Schaffer 2009; Sider 2011; Bennett 2017; Tahko, SEP "Fundamentality" |
| O, observational | unobservable | directly observable | van Fraassen 1980; Maxwell 1962 |
| I, existential | mind-dependent (old y) | exists unobserved, mind-independent | Rosen 1994; Searle 1995; Khalidi 2015 |

**E and M come apart (Kripke).** A priori is epistemic and necessary is modal, and Kripke's two classes separate them.
- **Necessary a posteriori:** water is H₂O, Hesperus is Phosphorus. Necessary, falsifiable in the epistemic sense, and discovered.
- **Contingent a priori:** "stick S is one metre long at t₀", said by whoever fixes the metre by S.
- **A physics instance of the second.** Since 1983 the metre has been defined through c. Since 2019 h, e, k and N_A have fixed numerical values in the SI. So "c = 299 792 458 m/s" cannot be falsified: no measurement can revise it, because it is a convention. Yet it is neither fundamental nor necessary; the unit could have been chosen otherwise. The empirical content moved elsewhere. What can be tested is whether a frame-invariant maximal speed exists at all. Lorentz invariance is tested continually, with the bounds collected in the Kostelecký–Russell data tables.
- So the most unfalsifiable statement in metrology is a stipulation of low fundamentality. The most fundamental symmetry is falsifiable.

**F and M come apart.** The fine-structure constant α ≈ 1/137 is:
- fundamental, since no deeper theory derives it;
- contingent, since it could have been otherwise, which is the premise of fine-tuning debates;
- measured, to about 10⁻¹⁰;
- falsifiable, mind-independent and not directly observable.

That is one fact at the constitutive pole on F and at the material pole on M, E and I. In the other direction, "water is H₂O" is necessary (Kripke) but derived, grounded in atomic physics.

**F and I come apart, and this is the defect the brief names.** The conservation of energy-momentum is mind-independent, which makes it material under the old y. It is also near-fundamental: it follows from translation symmetry by Noether's theorem. In society, a market price is mind-dependent, since it exists only through traders treating it as the price, which makes it constitutive under the old y. It is also derived and directly observable. Any measure built on acceptance-dependence must score the law as material and the price as constitutive. That is the reverse of Billy's gloss. The old y was a good measure of I; it was never a measure of F.

**O and I come apart.** A quark is mind-independent but cannot in principle be observed as a free particle, because of confinement. Money is mind-dependent and observable on every screen. Maxwell's 1962 argument that observability is a continuum shaped by instruments, and van Fraassen's reply that observability is fixed by our epistemic community, both make O relative to observers. Billy wants the axis to hold for agentless facts, so O cannot be one of its strands.

**The material pole itself is contested in fundamental physics.**
- Brukner (2018) derives a no-go theorem for observer-independent facts in the extended Wigner's-friend setting.
- Bong et al. (2020) strengthen it: if quantum evolution is controllable at the observer's scale, one of three things must go: "absoluteness of observed events", locality, or free choice.
- Zurek's quantum Darwinism (2009) makes classical objectivity emergent. A state becomes objective when many fragments of the environment carry redundant records of it, and the redundancy R_δ is the measure.

So "exists even when not observed, with probability 1" is:
- not true of the fundamental level on the leading no-go results;
- a derived, high-level property where it is true;
- measured by how many independent witnesses carry it, which is a z-like quantity (many records), not a y-like one.

Billy's opposite pole fuses the bottom of y with the many end of z.

**E and F align only within a framework.** Here is where Billy's gloss has real support.
- Reichenbach (1920) and Friedman (2001, *Dynamics of Reason*): constitutive principles are those that make empirical testing of a theory possible at all. Friedman's examples are the light postulate and the equivalence principle for relativity. They are unfalsifiable within the theory because they are presupposed by what counts as a test. They are revisable across revolutions: Euclidean geometry was constitutive for Newton and was given up.
- Wittgenstein's hinges are certain because they are the riverbed, and the riverbed shifts (*On Certainty* §§96–99).
- Collingwood's absolute presuppositions are neither true nor false and change historically.
- Lakatos's hard core is protected by methodological decision.

In every one of these, unfalsifiability is a consequence of position in a dependence structure: what else answers to the principle. It is not a separate property, and it is relative to the framework. That is the strand worth keeping.

**F is not well defined without declarations** (SEP "Fundamentality"; full text read for its first 100k characters).
- Fundamentality is defined as independence, either absolute or restricted to chosen dependence relations, or as a minimal complete basis, or it is taken as primitive (Fine, Wilson).
- Relative fundamentality is central.
- Metaphysical infinitism, with no fundamental level, is a live position (Schaffer 2003; Morganti; Bohn).
- Bennett's building relations are plural, antisymmetric and irreflexive, but not necessarily transitive.
- Wilson (2014) argues that no single "big-G" grounding relation does the work.
- Laws are the hard case. Under Humeanism (Lewis, Loewer), laws supervene on the mosaic of particular matters of fact, so the material mosaic is the fundamental thing. Under anti-Humeanism (Armstrong; Maudlin 2007), laws govern. Billy's top pole, where laws and symmetries are "constitutive", silently assumes anti-Humeanism, or at least an explanatory rather than metaphysical reading of "answers to".

**Upward orders that already exist and need no bearer.**
- Lange (2007, 2009): symmetry principles are meta-laws that constrain which first-order laws there can be. Necessity comes in grades fixed by levels of "sub-nomic stability", with meta-laws more necessary than laws. Caution for the model: in Lange's scheme the height of a principle and its necessity are the same order by construction.
- Deutsch's constructor theory (2012) puts principles about which tasks are possible or impossible above laws of motion.
- Wimsatt's generative entrenchment (1986, with Schank 1988, and 2007). A feature's entrenchment is the magnitude of what depends on it downstream, deliberately left loosely specified. Wimsatt argues that higher entrenchment means greater conservatism: the chance that a change helps falls steeply with the number of downstream dependents.
- This is the cleanest published version of "how much else answers to it". It applies to developmental biology, culture and engineering, and it comes with a mechanism that turns depth into firmness. That mechanism matters for independence; see §4.

**Relational and structural primitives.**
- Causal sets: Bombelli, Lee, Meyer and Sorkin (1987); Surya's 2019 review, abstract read. A locally finite partial order with counting recovers Lorentzian geometry.
- Malament (1977, memory): the causal order fixes the conformal geometry.
- Worrall (1989) and Ladyman & Ross (2007): structure over objects.
- Bain argues that category theory gives "relata-free" ontic structural realism. Lam & Wüthrich (2013, abstract read) rebut him: category theory "does not offer a more hospitable environment" than set theory for it. So a categorical primitive set gains no metaphysical support from ROSR. It has to earn its place by its mathematics, the Yoneda-style claim that an object is fixed by its arrows.

## 3. What this means for the primitives: keep, redefine, replace

- **y: redefine.** The current measure, the share of truth-conditions lost under "no bearer treats f as holding", is a sound measure of the I strand, mind-dependence, which is the wrong strand. Replace it with a measure of presupposition height. Drop the strands that are agent-relative or belong elsewhere:
  - E is framework-relative and survives only as a consequence of height;
  - O is observer-relative;
  - "probability 1" is x;
  - "exists unobserved" is either z (objectivity as redundancy) or I.
- **x: keep.** It is the centred preorder on worlds from pass 2. It needs no bearer: a nomic preorder works for physical facts, and Lange's stability levels are one such preorder. Keep the centring, so that x(A) = 0 means "fixed inside its system, otherwise from outside". That is exactly Friedman's relativized a priori.
- **z: keep, restricted.** z_G, the normalised O-information over the carriers' variables and the fact variable, is defined for any random variables, so it is measurable with no agents if the "bearers" are subsystems. z_S, the coalition logic, needs agents. Use it only as the social refinement. For laws, z is genuinely unclear: a law instantiated in every region severally reads as redundant, so low z. That needs a ruling.
- **I, mind-dependence: retire as an axis and keep it as a label on edges.** Whether an answers-to link holds through bearers treating it (a status rule) or not (a nomic constraint) is a property of the relation, not of the fact's position. That fits the model's established move: content and standing are relations (Lemma 2, Theorem 6.1).

## 4. Candidate primitive sets

Each candidate is tested on six points: A at the top; reach as a light cone; levels; Lemma 2; standing as a relation; and whether placement is determinate, the axes independent, and each axis measurable for both an agentless physical fact and a social fact.

### Candidate (a): x and z kept; y is presupposition height (recommended)

**Primitive.** Declare a domain of facts F, at a declared granularity, and an answerability relation g ◁ f, read "g answers to f". It holds when:
- g's holding, or its evaluation as correct, is fixed under constraint from f (a law under a symmetry, a solution under a law, a statute under a constitution, a permit under a regulation); or
- g is grounded in f or presupposes f.

Take its transitive closure, and condense cycles (strongly connected components) to single nodes, so that ◁ is a strict partial order.

**Measure.**
- Height: h(f) = the length of the longest chain f = f₀ ▷ f₁ ▷ … ▷ f_k, where each f_{i+1} answers to f_i.
- Leaves, the facts nothing answers to, have h = 0.
- Drawn coordinate: y(f) = 2·h(f)/h(A) − 1, and depth D = 1 − y.
- Secondary measure: the count of the down-set, log(1 + |↓f|), as Sorkin's "number", for when height ties.
- Height is preferred because splitting a fact into conjuncts changes counts arbitrarily but barely changes chain lengths.

**A on it.** A is the maximal element of its system. Everything in the system answers to A by definition of "A's system", so y(A) = 1. Its x stays 0 and its z stays 0.

**Theorem (Reach, vertical half, becomes provable).** If g is downstream of f (g ◁ f), then h(f) ≥ h(g) + 1. So g lies strictly below f.

*Proof.* Prefix f to a longest chain from g. ∎

What stays stipulated is the lateral clause: x and z change by at most c per unit of depth. One heuristic supports it: generative entrenchment predicts that the dependents of an entrenched element inherit its firmness. That is not a proof.

**What it keeps.**
- **A at the top:** yes, by construction.
- **The cone:** the cone is still K. Theorem 2.2 still holds, and its vertical part no longer needs Reach as an assumption.
- **Levels:** τ, η and θ are unchanged functions of (x, y, z).
- **Lemma 2:** it survives if two facts can share (x, h, z) with one downstream of A and the other not. Lemma 1's witness A′, a rival apex, shares x and z. It shares h only if its system is equally tall. So the witness has to be weakened to "some f ≠ g sharing a point, in rival systems". FORMAL-MODEL §8 item 4 already notes that this is all the proof needs, and generically such pairs exist. Note that h is a function of the order, so the down-set itself is content-like. Position still does not say which apex a fact answers to, because h discards the identity of the ancestor.
- **Standing as a relation:** unchanged.

**Determinacy.** Placement is determinate given the declared order and granularity. Without them it is not, and both must be declared:
- *Physics:* for example the derivation and constraint graph from symmetries, through conservation laws and dynamics, to solutions and events.
- *Society:* for example the authorisation and citation graph, from a constitution through statutes and regulations to decisions. The US Code citation network (Katz & Bommarito 2014) is a ready instance.

**Independence.**
- *Logically:* x is about worlds, h about an order and z about a joint distribution. They are logically independent.
- *Empirically:* x and h will correlate, by Wimsatt's entrenchment-to-conservatism mechanism, by Lange's identification of meta-law with greater necessity, and by constitutional entrenchment through hard amendment. Cases that separate them exist and are load-bearing:
  - α: very high h, contingent x;
  - Friedman's revolutions: maximal h, revised;
  - A itself: maximal h, x = 0.
- *The earlier worry reverses.* The necessary-constitutive corner is no longer empty-by-assumption. In physics it becomes the attractor, with meta-laws at high h and high x. The model's own requirement is the opposite corner: A at maximal h and x = 0.

**Measurable for an agentless physical fact:** yes, on a declared explanatory or nomic graph. This costs an anti-Humean or explanatory reading.

**Measurable for a social fact:** yes, on legal and organisational graphs. A reference r in a control loop gets high h, because error and action answer to it. So pass 2's "reference pole" result partly carries over as "references sit at the top of their loop".

### Candidate (b): x and y replaced by epistemic status E and fundamentality F; z kept

**Definitions.**
- E(f) = immunity to refutation: for example the inverse of Popper's class of potential falsifiers, or the minimal size of a feasible observation set that would force revision.
- F(f) = rank in a grounding order: ungrounded facts at the top, or "more fundamental than" in Bennett's building sense.

**Fails structurally.**
- A is unfalsifiable, so A sits at the extreme of E, not at its centre. The cone's lean plane needs A centred on both lean axes. With A at an edge of E, reach is a half-cone, and the levels and the 360° of expressions (Theorem 5.1) do not survive.
- E is relative to an epistemic community: falsifiable by whom, with what instruments. That violates "agentless".
- Popper's content ordering is only partial.
- F is partial (Bennett), possibly bottomless (infinitism), and plural (Wilson).
- E and F align along Quine's web, with the centre unrevisable and the periphery observational. So E is roughly F, and the space collapses toward two dimensions.
- Under Humeanism, F turns over: the mosaic is fundamental and laws are derived.

**Verdict:** rejected.

### Candidate (c): relational, with order and count primitive and coordinates derived (causal set or categorical)

**Definitions.**
- The only primitive is the answerability order ◁ on facts, with a counting measure.
- A is the maximal element of its component.
- The cone is the down-set ↓A, exactly.
- Levels are the layers of equal height, or maximal antichains.
- Depth is ∝ |interval(f, A)|^{1/d}, Sorkin's proper time from counting.
- Expressions are the up-sets or filters that the down-set fails to meet.
- The categorical version adds a morphism for each way g answers to f, and identifies a fact up to isomorphism by its arrows (Yoneda).

**What it keeps.**
- **A at the top, the cone and levels:** yes, as exact, derived objects, with Malament and Sorkin standing behind the step from order to geometry.
- **Standing as a relation:** yes, and promoted to the primitive.

**What it loses.**
- **Lemma 2.** In a relational model a fact's "position" is its relational profile, which includes whether it lies under A. So "position cannot carry consequence" becomes false, and Theorem 2.2 becomes an iff. The model's central architecture, ontology in the coordinates and content in a pairing, is dissolved rather than kept.
- **x and z.** They cannot be recovered from the order. Firmness needs a modal preorder, and bearer needs a decomposition into carriers. So either the cube is dropped, or (c) turns back into (a) with x and z as attributes.
- **Dimension 2+1.** It is not guaranteed. A Myrheim–Meyer dimension estimate on a real graph would be an empirical output, very likely not 3.
- **Its motivation.** The structural-realist motivation is contested (Lam & Wüthrich 2013).
- **Measurability.** It needs the whole graph, and the physics graph is theory-relative.

**Verdict:** the right mathematics for why the cone is a cone, and the wrong primitive set for this model, unless Billy is willing to drop the axes.

### Ranking

1. **(a), best supported.** It fixes the defect without discarding the proved structure. Every component has precedent: generative entrenchment; Friedman's relativized a priori; Lange's meta-law hierarchy; Kelsen's Stufenbau, read as an authorisation order, which fits answerability better than entailment did; and Sorkin's order plus number. It also settles the consequence-versus-authorisation question open since pass 1. Answerability is authorisation or constraint, not logical entailment.
2. **(c).** It is principled, but it trades Lemma 2 and the named axes for exactness. Keep it as the foundation that explains (a)'s y. Within (a), the order is already the primitive for y.
3. **(b).** Structurally broken.

**What (a) costs Billy, plainly.**
1. **y becomes relational.** It is a fact's height in a declared order, not an intrinsic property of the fact. The axis keeps one meaning everywhere. Its value depends on the declared graph and granularity.
2. **Mind-dependence leaves the axes.** The physis and nomos diagonal and pass 2's saturation theorem (reference facts at y = 1) are retired. They partly return as "references sit at the top of their loop", and as an edge label.
3. **"A at the top" is local.** Across cosmos and society together, social facts answer to physical ones (Searle's X terms are physical). A social A is the apex of a sub-cone nested inside a taller cosmic order. Billy must rule whether the space is one global order or one order per system.
4. **The physics side assumes something.** Laws and symmetries count as constitutive only under an anti-Humean or explanatory reading of "answers to". A Humean would put them at the bottom.
5. **x and y will correlate.** The model has to rest on the separating cases (α, revolutions, A itself), and should report the empirical correlation rather than hide it.
6. **Four words of the gloss leave the definition.** "Self-evident", "unfalsifiable", "observable" and "probability 1" become, respectively: a symptom of height; a prediction from height, within a framework; nothing; and x.
7. **The floor is unchanged.** Leaves give a finite floor, so the asymptote again needs chains of unbounded height. This is the same open item as before.

## 5. What would make the proposal wrong

- **Answerability is not hierarchical.** If real domains are dominated by large cycles of mutual dependence, condensing them leaves a few giant nodes, and height carries little information. Quine's web, read as coherentist, is such a domain, and so are legal systems full of cross-reference. Test: the size distribution of strongly connected components in the US Code citation graph.
- **x and h are collinear in data.** Regress x on h over a coded set. If the separating cases are rare exceptions, y adds nothing beyond x, and the space is two-dimensional plus z.
- **No physics answerability graph can be declared without a theory choice** that settles the answer in advance. Then the agentless half of y is a convention, as the old y's social half was.
- **Billy's intuition really is mind-independence.** If on reflection he wants laws at the material pole, the old y was right, and the "defect" is a feature.
- **The lateral clause of Reach fails** for real dependence graphs. If descendants routinely flip firmness or bearer at a single step, for example a derived regulation that is highly contingent under a firm statute, the cone is a stipulation with counterexamples.

## 6. Sources

| Source | What it supports here | Read status |
|---|---|---|
| THE-SPACE.md v7; FORMAL-MODEL.md Lemmas 1–2; ../SYNTHESIS.md; ../pass2-standing/SYNTHESIS.md; ontology-cube/FORMAL-FOUNDATIONS-PASS-2.md | the model, its proofs, the old y | full text |
| Tahko, "Fundamentality", SEP (2018, rev. 2023) | definitions of fundamentality; relative vs absolute; infinitism; Schaffer, Sider, Bennett, Lange as reported | full text, first ~100k of ~128k characters (author name from memory; the fetched text did not show it) |
| Schaffer 2003 "Is there a fundamental level?" Noûs; Schaffer 2009 "On what grounds what" | infinitism; grounding priority | memory, plus as reported by SEP |
| Sider 2011 *Writing the Book of the World* (OUP) | structure and naturalness as fundamentality | memory, plus SEP |
| Bennett 2017 *Making Things Up* (OUP) | building relations plural, not necessarily transitive | memory, plus SEP |
| Wilson 2014 "No work for a theory of grounding", Inquiry | no single grounding relation | memory |
| Kripke 1980 *Naming and Necessity* | necessary a posteriori; contingent a priori | memory |
| SI definitions (metre via c, 1983; 2019 fixed constants, BIPM) | a physics contingent a priori | memory |
| Kostelecký & Russell, "Data tables for Lorentz and CPT violation", Rev. Mod. Phys. | Lorentz invariance is tested | memory |
| van Fraassen 1980 *The Scientific Image*; Maxwell 1962 | observability is observer-relative | memory |
| Rosen 1994; Searle 1995; Khalidi 2015 "Three kinds of social kinds", PPR | mind-dependence varieties | memory (Khalidi not verified this session) |
| Zurek 2009 "Quantum Darwinism", Nature Physics, arXiv 0903.5082 | objectivity emergent, measured by redundancy | abstract (Emergent Mind) |
| Brukner 2018 "A no-go theorem for observer-independent facts", Entropy, arXiv 1804.00749 | the material pole is contested | abstract |
| Bong et al. 2020 "A strong no-go theorem on the Wigner's friend paradox", Nature Physics, arXiv 1907.05607 | as above | abstract |
| Reichenbach 1920; Friedman 2001 *Dynamics of Reason* | constitutive is relativized a priori | memory (Emergent Mind search found nothing; not on arXiv) |
| Wittgenstein *On Certainty*; Collingwood 1940 *An Essay on Metaphysics*; Lakatos 1970; Quine 1951 | unfalsifiability as role in a framework | memory |
| Lange 2007 "Laws and meta-laws of nature", Stud. Hist. Phil. Mod. Phys.; Lange 2009 *Laws and Lawmakers* | symmetries as meta-laws; necessity by stability level | memory, plus SEP's mention of Lange; not verified this session |
| Deutsch 2012 "Constructor Theory", arXiv 1210.7439 | principles above laws | abstract |
| Wimsatt 1986/1989; Wimsatt & Schank 1988; Wimsatt 2007 *Re-engineering Philosophy for Limited Beings* | generative entrenchment as downstream dependence; entrenchment yields conservatism | web search snippets of the 1989 paper and an NSF abstract; book from memory |
| Katz & Bommarito 2014 "Measuring the complexity of the law: the United States Code", AI & Law 22 | a social answerability graph with data | verified (SSRN and GitHub listings) |
| Bombelli, Lee, Meyer & Sorkin 1987, PRL; Surya 2019 review, arXiv 1903.11544 | order plus number gives geometry | Surya abstract; Bombelli from memory |
| Malament 1977, J. Math. Phys. | causal order fixes conformal geometry | memory |
| Lam & Wüthrich 2013 "No categorial support for radical ontic structural realism", arXiv 1306.2726 | category theory does not give relata-free ontology | abstract |
| Worrall 1989; Ladyman & Ross 2007; Bain 2013 | structural realism | memory (Bain via Lam & Wüthrich's abstract) |
| Maudlin 2007; Lewis (best system) | anti-Humean vs Humean laws | memory |

Not found or not checked: OpenAlex verification of the whole list failed because the daily budget was exhausted. Lune returned no philosophy or physics hits. Every "memory" row above should be resolved before anything leans on it.
