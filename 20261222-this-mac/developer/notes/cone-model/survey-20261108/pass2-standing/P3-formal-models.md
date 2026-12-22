# P3. Formal and computational models: is standing computed from position, or from content supplied from outside?

Agent-written, 2026-11-08, strand P3 of research pass 2 (`BRIEF.md`). Findings, not decisions. Every source is marked in section 5 as full text, section, abstract, record only, or memory. Emergent Mind: 4 calls (the key was read only inside curl and never printed). Firecrawl was out of credits. One identity was checked numerically by the agent (section 2.3). No other file was edited.

## 1. The answer this strand's literature gives

Every working system I found gives two things in the same place different standings when they differ in agreement with the reference. None computes standing from coordinates that were fixed without looking at that agreement. Deontic semantics, input/output logic, business-process compliance, signal temporal logic and ranking theory all compute standing from content: the world, trace or signal is checked against the norm. Where a distance appears, it is measured in the space of contents, not in a space of measured positions. Representation learning does put the relation into geometry, but only because positions are *fitted* to it. When positions are held fixed, every system adds the relation as an extra scalar, a learned score or a supplied label (HyperMap's radius, LEAR's vector norm, MagFace's magnitude, the weight of a hyperbolic classifier's hyperplane). The physics map the page now draws (Krioukov et al. 2012) does fix the exterior point from the interior point alone, but it was built to match two models of random graphs, not to grade anything. So the literature leans clearly toward **different standings**, with standing supplied from content. The model's hybrid (direction from position, distance from a supplied compatibility) has close precedents in machine learning.

## 2. The main positions

### 2.1 Deontic semantics and compliance: standing is a function of content checked against the norm

- **Ranking semantics (Hansson 1969; Lewis 1974).** O(q | p) holds iff the best p-worlds are q-worlds (Hansson), or iff some sphere of p-worlds is all q-worlds (Lewis). The betterness ordering or the spheres are part of the model, a primitive on *worlds*, and a world is a full assignment of content. Nothing ranks points by coordinates. Two worlds that agree on everything the norm mentions get the same rank. Two that differ on it get different ranks, whatever else they share. (The previous survey's S4 covered this; it is restated here only as the base case.)
- **Input/output logic (Makinson & van der Torre 2000).** Norms are pairs (a, x), "given a, x ought to hold". Output is computed from the input's content: simple-minded output is out₁(G, A) = Cn(G(Cn(A))), where G(B) = {x : (a, x) ∈ G, a ∈ B}. Whether x has standing as an obligation depends only on which conditions follow from the input. Norms themselves carry no truth values. (Record verified; formula from memory.)
- **Business-process compliance (Hashmi, Governatori & Wynn 2016, full text §3, §5).** A trace is strongly compliant iff no obligation in force is violated, and weakly compliant iff every violated obligation is compensated (Def. 19). Violation is decided by whether a literal is in Ann(t, n), the set of literals attached to task n of trace t (Defs. 11–14). The authors say compliance checking "reduces to" populating Ann and Force. Those annotations "are either provided by domain experts or are automatically extracted" from database schemas (§6.3, on PCL). In the most-used compliance framework, then, content is supplied from outside by annotation. Where a task sits in the process never decides compliance by itself.
- **Graded compliance (Lu, Sadiq & Governatori 2008).** Compliance distance is measured between a process and the control objectives, so it is again a content comparison. (Abstract only, via S4.)
- **Distance between contents (Dalal 1988).** The departure of a world w from a theory A is d(w, A) = min over w′ ⊨ A of Hamming(w, w′), the number of atoms that must flip. It is the content-space analogue of the model's δ. (Record; formula from memory.)

### 2.2 Robustness and ranks: a signed distance, measured in content space

- **Signal temporal logic (Fainekos & Pappas 2009; Donzé & Maler 2010).** The robustness degree is the signed distance from a signal s to the set L(φ) of signals that satisfy φ. It is positive if s ∈ L(φ) (distance to the complement) and negative otherwise. The computable robust semantics is defined recursively:
  - ρ(μ) = f(s(t)) for a predicate f(s) > 0;
  - ρ(¬φ) = −ρ(φ);
  - ρ(φ ∧ ψ) = min(ρ(φ), ρ(ψ));
  - ρ(G_I φ) = inf over t′ in t + I;
  - ρ(F_I φ) = sup over t′ in t + I.

  Its sign agrees with Boolean satisfaction, and it under-approximates the true signed distance. (Records verified; the recursion read in the definitions sections of several citing papers through Lune; the signed-distance definition and the under-approximation theorem from memory, since the TCS paper returned 403.) The distance lives in the space of *signals*, so it is computed from the trajectory's content.
- **Penalty logic (Dupin de Saint-Cyr, Lang & Schiex 1994, full text).** A norm base is a set of weighted formulas (φᵢ, αᵢ).
  - The cost of a world is k(w) = Σ αᵢ over the φᵢ that w violates (Def. 1).
  - The cost of a formula is K(f) = min over w ⊨ f of k(w) (Def. 3).
  - K behaves as a possibility measure, with K(f ∨ g) = min (Prop. 5).
  - §3.1 proves k(w) = −ln pl(w), with pl the contour function of combining one simple support function per norm, each weighing e^{−αᵢ}.

  So the model's departure = −ln c is exactly penalty = −ln plausibility, with compatibility multiplicative across norms and departures additive.
- **Ranking theory (Spohn 1988; Goldszmidt & Pearl 1996).** κ(A) = min over w ∈ A of κ(w). In system Z (Goldszmidt & Pearl) the world ranks are *computed from the defaults each world violates*, so they too come from content. (Records verified; system Z from memory.)

### 2.3 Physics: the mirror fixes the exterior point from the interior point alone; polarity reads that point as a half-plane

- **Krioukov et al. 2012 (full text, Fig. 2, §II.C, App. B.4–B.5).** The map is t = r and a = 2b, with all angles kept. It sends a point of H^{d+1} to the de Sitter point with time equal to its hyperbolic radius. It is "the reflection between the two hyperboloids with respect to the cone" (Fig. 2 caption) and is SO(d+1, 1)-equivariant. No extra data enters: the de Sitter point is a function of the hyperbolic point. The map exists to show that hyperbolic balls and past light cones coincide asymptotically, so that two growth models give the same graphs. It carries no notion of standing.
- **Polarity, in working ML systems (Ganea, Bécigneul & Hofmann 2018b; Bdeir, Schwethelm & Landwehr 2024, full text).**
  - In the Lorentz model, a hyperplane of hyperbolic space is H_w = {x : ⟨w, x⟩_L = 0} with w spacelike, ⟨w, w⟩_L > 0. A spacelike vector, normalised, is a point of de Sitter space.
  - Distance to it is d(x, H_w) = (1/√−K) arcsinh(√−K ⟨w, x⟩_L / ‖w‖_L) (Bdeir Thm 1, eq. 44; the Poincaré version is Ganea Thm 5).
  - Hyperbolic multinomial logistic regression scores a class by sign(⟨w, x⟩)·‖w‖_L·d(x, H_w).

  So "an exterior point is a half-space of the interior" is not only projective geometry. It is how hyperbolic classifiers work. The *direction* of w fixes the half-space, and its *magnitude* ‖w‖_L, which is the de Sitter separation σ, is a separate learned weight.
- **Agent's identity (checked numerically 2026-11-08, five random cases, exact to 12 places).** Put a fact on reality's level τ at rapidity η and direction θ: x = τ(cosh η, sinh η û). Its Krioukov mirror is e = τ(sinh η, cosh η û), so σ = τ and t = η. Let n = e/σ. Then:
  - ⟨x/τ, n⟩ = 0, so the fact lies exactly on the polar line of its own mirror image;
  - for another fact further along the same ray at rapidity η′, arcsinh⟨y, n⟩ = η′ − η;
  - so read by polarity, the mirror sends f to the half-plane of facts more peripheral than f along f's ray, bounded by the line through f perpendicular to that ray;
  - the half-plane does not depend on σ at all, only on (t, θ).
- **De Boer & Solodukhin 2003** supply the inside-hyperbolic, outside-de-Sitter slicing (via S1, not re-read).

### 2.4 Representation learning: positions fitted, or fixed positions plus an extra scalar

- **Fitted positions.** S2 covered these: order embeddings, entailment cones, box embeddings (Vilnis et al. 2018, where overlap volume grades entailment) and Lorentzian DAG embeddings. In all of them a loss moves points until position encodes the relation. "Two items in one place, differing in relation" cannot survive training, because the loss pulls them apart. Lemma 2's situation is therefore exactly the one these systems never face.
- **Fixed or kept positions plus a supplied or learned scalar.**
  - **HyperMap (Papadopoulos, Psomas & Krioukov 2015, full text §II, §IV).** The radial coordinate is *not* fitted to positions. It is set from an observed scalar: nodes are sorted by degree, given birth order i, and placed at r_i = (2/ζ) ln i. This holds because the likelihood can be maximised analytically in r (Eqs. 16–18, i* ∝ k^{−(γ−1)}), so r is in effect −2(γ−1)·ln k + const, minus a log of a supplied quantity. Only the angle is fitted, by maximum likelihood on the links. Radial = popularity, angle = similarity.
  - **LEAR (Vulić & Mrkšić 2018, full text).** A post-processor on fixed pretrained word vectors. A regulariser keeps them near their originals. Direction (cosine) keeps similarity, and the *norm* is re-set from external WordNet constraints so that higher concepts get larger norms. The decoding score is I_LE(x, y) = d_cos(x, y) + D₂(x, y), with D₂ = (|x| − |y|)/(|x| + |y|). Graded entailment is checked against HyperLex, human 0–6 ratings with inter-annotator agreement 0.85, where LEAR reaches Spearman 0.686.
  - **MagFace (Meng et al. 2021, abstract).** The magnitude of a face embedding measures quality and the direction carries identity.
  - **Hyperbolic image embeddings (Khrulkov et al. 2020).** Distance to the origin is read as uncertainty. (Record; content from memory.)
  - **Hyperbolic MLR (above).** The data point's position is the encoder's. The relation to each class is a learned hyperplane plus a learned scalar weight.
- **Direct answer to "fixed coordinates plus a supplied score".** I found no paper that fixes positions from content-blind measurement and then takes a score *supplied by hand* to place a second point. The nearest are HyperMap (one coordinate from an observed scalar, the other fitted) and LEAR (geometry kept, the norm set by external labels). Both use the polar split this model proposes: what something is about goes in the direction, and a scalar grade goes in the radius. Search terms used: frozen-embedding cones, norm-as-confidence, polarity/de Sitter (Emergent Mind), and OpenAlex verification.

## 3. What this means for the model

- **Lemma 2 and Theorem 11.5(c)** are in line with every system surveyed. The deontic and verification literatures never try to read standing off measured coordinates. The ML literature gets standing from geometry only by fitting the geometry to the relation, which the model's content-blind axes rule out by stipulation (§2). So the lemma is not a defect peculiar to this model. It states the condition under which every surveyed system has to add an input.
- **The mirror, as drawn,** is Krioukov's map: expression = function of fact position. It cannot separate Billy's two facts. Read by polarity (2.3), it says something definite and possibly useful: a fact's expression is the half-plane of facts beyond it on its ray. That is a positional statement, not an evaluative one, so it does not answer the question either.
- **The compatibility input** has two exact formal homes:
  - penalty logic, where c = pl = e^{−k} and departure = k = Σ penalties of norms violated;
  - possibility theory, where c = Π_A(f) and departure = κ_A(f).

  Both make c a measure of *consistency* with A, not entailment. That matches Obelisk's "compatibility is not entailment". One consequence to note for Billy's question: a fact that neither follows from A nor contradicts it also gets c = 1, the same standing as one that follows. Separating those two needs a second grade, the necessity N_A(f) = 1 − Π_A(¬f).
- **The axes.** In the hybrid, x, y and z still fix direction and how far along the cone, so position keeps a role. Only the separation from the cone becomes evaluative.
- **The outside's distance should be the Lorentz separation σ, not the frame gap.** On an outside level of separation σ, the coordinate gap to the cone is σe^{−t}, which changes under boosts that fix A's cone. The separation σ = √(ρ² − D²) is invariant, is zero exactly on the cone and grows outward. So "nearer the cone" is best measured by σ. Hyperbolic MLR uses the same quantity as its class weight ‖w‖_L.

## 4. Options for the model (formulas, and what each commits Billy to)

Notation (version 6): a fact f has light-time τ_f, rapidity η_f (D = τ cosh η, ρ = τ sinh η) and direction θ_f. An outside point has separation σ, de Sitter time t (D = σ sinh t, ρ = σ cosh t) and direction θ. The mirror is (τ, η, θ) ↦ (σ = τ, t = η, θ).

1. **Mirror only (status quo).** e(f) = (σ = τ_f, t = η_f, θ_f).
   - Commits to: standing is a function of position; Billy's two facts get the same standing.
   - Contradicts Theorem 11.5(c) as an account of accord with A. Its precedent (Krioukov) is a graph-model equivalence, not a grading.
2. **Hybrid, pure.** e(f) = (σ = Δ(c_f), t = η_f, θ_f), with Δ(c) = −ln c by default.
   - Commits to: direction and place-along-the-cone come from position; distance from the cone comes only from supplied compatibility; the fact's level τ no longer enters standing.
   - c = 1 puts the expression on the cone itself. That conflicts with "approach and never touch" unless c < 1 is required, or unless option 3 is used.
   - Precedent: HyperMap's polar split (radius from a supplied scalar through a log) and LEAR (geometry kept, norm from labels).
3. **Hybrid, mirror at full compatibility.** e(f) = (σ = τ_f + Δ(c_f), t = η_f, θ_f).
   - At c = 1 it is exactly the mirror. Lower compatibility pushes the expression further out, and no expression touches the cone (τ_f > 0).
   - Commits to: position contributes a floor to standing; Billy's two facts differ by exactly Δ(c_A′) − Δ(c_A).
   - Penalty logic reads this as a base cost plus additive violation penalties.
4. **Polarity reading** (combinable with 2 or 3). Read e(f) also as the half-plane P_f = {x on the unit level : ⟨x, n_f⟩_L ≥ 0}, with n_f = e(f)/σ.
   - The signed standing of any fact g relative to f's expression is arcsinh⟨x̂_g, n_f⟩_L. Under the mirror this is η_g − η_f along f's ray.
   - Commits to: an expression is a constraint on facts, not a mirrored point. In this reading σ is a weight on the half-plane, as in hyperbolic MLR's ‖w‖_L, and does not move the plane.
   - It does *not* escape Lemma 2. Any half-plane is a function of position, so it treats A and A′ alike unless n_f is itself set from content.
5. **Compute c from a norm base (penalty / ranking form).** Encode A and its provisions as weighted formulas (φᵢ, αᵢ), with A itself at α = ∞ if it is inviolable.
   - Set c_f = exp(−K(f)) with K(f) = min over w ⊨ f of Σ αᵢ[w ⊭ φᵢ], so that Δ(c_f) = K(f).
   - Commits to: a declared formalisation of A (for example PCL or Regorous-style rules, as in Hashmi et al.); compatibility as consistency; additive departures across independent norms.
   - Optional second grade, entailment strength N(f) = 1 − exp(−K(¬f)), if "follows" must be told apart from "neutral".
6. **Estimate c from data.** Any of these routes can feed options 2–5:
   - **Expert coding.** Ordinal ratings or pairwise "which is more compatible with A" judgements, scaled by Bradley–Terry, P(i ≻ j) = π_i/(π_i + π_j), then mapped to (0, 1]. Agreement reported (HyperLex shows humans grade entailment reliably, IAA 0.85).
   - **Entailment model.** Premise = A or its provisions, hypothesis = the fact. Take c = 1 − p_contradiction and N = p_entailment, calibrated on a hand-labelled subset.
   - **Datasets.** ContractNLI (Koreeda & Manning 2021) has exactly the three labels needed (entailed, contradicted, not mentioned) for norm-like hypotheses against contracts. SNLI (Bowman et al. 2015) is general. LegalBench (Guha et al. 2023) covers legal reasoning tasks.
   - **Language-model judges.** Ask for a probability or read log-probabilities, and validate against the expert-coded subset.
   - **A check that costs nothing.** Regress c on (x, y, z) over a record. If position predicts c well, Lemma 2 bites little on that record. If it does not, the supplied input is doing real work.

   This commits Billy to a declared application mapping (Obelisk's "geometry alone does not supply it"), a labelled calibration set, and reporting the estimator's error alongside each departure.

## 5. Sources

| Source | Id | How read |
|---|---|---|
| Krioukov, Kitsak, Sinkovits, Rideout, Meyer, Boguñá, "Network cosmology", Sci. Rep. 2:793, 2012 | arXiv 1203.2109 | full text (pp. 1–3, 6–7, 13–17 incl. App. B.4–B.5) |
| Papadopoulos, Psomas, Krioukov, "Network mapping by replaying hyperbolic growth", IEEE/ACM ToN, 2015 | doi:10.1109/tnet.2013.2294052; arXiv 1205.4384 | full text (§I–V) |
| Vulić & Mrkšić, "Specialising word vectors for lexical entailment", NAACL 2018 | arXiv 1710.06371 | full text |
| Ganea, Bécigneul, Hofmann, "Hyperbolic neural networks", NeurIPS 2018 | arXiv 1805.09112 | full text (§2–3.2, App. C–D) |
| Bdeir, Schwethelm, Landwehr, "Fully hyperbolic CNNs for computer vision", ICLR 2024 | arXiv 2303.15919 | full text (§3–4.3, App. A–B) |
| Hashmi, Governatori, Wynn, "Normative requirements for regulatory compliance", Inf. Syst. Frontiers, 2016 | doi:10.1007/s10796-015-9558-1 | full text (author version; §3, §5, §6.3) |
| Dupin de Saint-Cyr, Lang, Schiex, "Penalty logic and its link with Dempster-Shafer theory", UAI 1994 | doi:10.1016/b978-1-55860-332-5.50031-6; arXiv 1302.6804 | full text |
| Makinson & van der Torre, "Input/output logics", J. Phil. Logic 29, 2000 | doi:10.1023/a:1004748624537 | record verified; formula from memory |
| Governatori & Rotolo, "Logic of violations", Australasian J. Logic | doi:10.26686/ajl.v4i0.1780 | record (OpenAlex dates it 2018; volume 4 is 2006); content from memory, not used for any claim |
| Lu, Sadiq, Governatori, "Measurement of compliance distance in business processes", ISM, 2008 | doi:10.1080/10580530802384613 | abstract (via S4) |
| Hansson 1969; Lewis 1974 | see S4 | via S4 (record and secondary); memory |
| Dalal, "Investigations into a theory of knowledge base revision", AAAI 1988 | OpenAlex W2160579271 | record; formula from memory |
| Fainekos & Pappas, "Robustness of temporal logic specifications for continuous-time signals", TCS 410, 2009 | doi:10.1016/j.tcs.2009.06.021 | record verified; definitions from memory and from citing papers' definition sections (Lune) |
| Donzé & Maler, "Robust satisfaction of temporal logic over real-valued signals", FORMATS 2010 | doi:10.1007/978-3-642-15297-9_9 | record; recursion via citing papers (Lune) |
| Maler & Nickovic, "Monitoring temporal properties of continuous signals", 2004 | doi:10.1007/978-3-540-30206-3_12 | record |
| Spohn, "Ordinal conditional functions", 1988 | doi:10.1007/978-94-009-2865-7_6 | record |
| Goldszmidt & Pearl, "Qualitative probabilities for default reasoning…", AIJ 84, 1996 | doi:10.1016/0004-3702(95)00090-9 | record; system Z from memory |
| Meng et al., "MagFace", CVPR 2021 | doi:10.1109/cvpr46437.2021.01400; arXiv 2103.06627 | abstract |
| Khrulkov et al., "Hyperbolic image embeddings", CVPR 2020 | doi:10.1109/cvpr42600.2020.00645 | record; content memory |
| Vilnis, Li, Murty, McCallum, box lattice measures, ACL 2018 | doi:10.18653/v1/p18-1025 | record (content via S2) |
| Nickel & Kiela, "Poincaré embeddings", 2017 | arXiv 1705.08039 | record |
| Koreeda & Manning, "ContractNLI", Findings EMNLP 2021 | doi:10.18653/v1/2021.findings-emnlp.164 | record; label set from memory, confirmed by a citing paper's related-work section (Lune) |
| Guha et al., "LegalBench", NeurIPS 2023 | doi:10.52202/075280-1915 | record |
| Bowman et al., "SNLI", EMNLP 2015 | doi:10.18653/v1/d15-1075 | record |
| Bradley & Terry, Biometrika 39, 1952 | doi:10.1093/biomet/39.3-4.324 | record |
| De Boer & Solodukhin, Nucl. Phys. B 665, 2003 | see S1 | via S1 |
| Agent's numerical check of the mirror–polarity identity | — | computed 2026-11-08 |
