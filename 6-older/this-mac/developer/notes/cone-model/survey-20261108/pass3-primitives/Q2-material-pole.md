# Q2: the material pole

Agent-written, 2026-11-08, strand Q2 of research pass 3 (Opus 5.5). These are findings, not decisions.

Billy's gloss on the pole: "directly observable material matter with probability of 1 that in theory exists even when not being observed".

## 1. The answer in plain sentences

1. Physics has a precise, agentless, graded measure of how "material" a fact is. It is **redundancy**: the number of disjoint pieces of the world that each carry an almost complete record of the fact (Zurek's R_δ). It needs no observer and no one who "treats the fact as holding", only physical correlations. A dust grain in sunlight has its position recorded about 10^8 times within a microsecond.
2. Probability 1 and existence when no one looks are what redundancy approaches, not what it reaches. Redundancy grows without bound but never makes a fact exactly certain or exactly observer-independent. The no-go theorems of Brukner (2018) and Bong et al. (2020) show that exact observer-independence cannot hold universally in quantum theory, given locality and no superdeterminism. So the material end is an **asymptote, not a populated floor**. That agrees with pass 1's repair: the depth has to run on without bound.
3. Billy's two criteria come apart. "Directly observable" is graded and counted by records. "Exists unobserved with probability 1" is shared by the opposite pole, since mathematical truths and symmetries also hold unobserved. So the material pole has to be defined by records, not by mind-independence.
4. Redundancy cannot be counted from nothing. It needs:
   - a split of the world into subsystems;
   - an interaction law that selects what gets recorded;
   - a far-from-equilibrium environment, which traces back to the low-entropy past.

   Kastner (2014), Fields (2010) and Carroll & Singh (2021) make this point from different sides. Those presupposed items are exactly the kind of thing the constitutive pole is about. So the two poles are not independent: **the constitutive end supplies the frame in which the material end is counted.**
5. The literature therefore supports **two distinct quantities**. The first is R, how many independent records a fact has. The second is Π, how much of the record-making frame presupposes the fact.
   - They are structurally opposed at the extremes. A symmetry or a law has no alternatives inside the theory, so it carries no recordable information (R = 0). A dust grain's position presupposes almost nothing else (Π ≈ 0).
   - They can be independent in the middle. The low-entropy past is both massively recorded (the cosmic microwave background) and presupposed by every record.
6. A single signed axis can still be built from the pair, as y = (Π − R)/(Π + R) on log scales, with their total size as a separate "entrenchment" magnitude. That is a modelling choice the sources permit, not one they make.
7. The gain over the current y measure is that both quantities are agentless. Symmetries, laws and boundary conditions come out constitutive. A dust grain comes out material. A status fact comes out by the same rule, provided records produced by interpretation are not counted as physical records.

## 2. Established concepts and results

### 2.1 Decoherence, einselection and quantum Darwinism

- **Einselection.** Interaction with an environment selects "pointer states" that survive monitoring. Superpositions of them decay into mixtures. Only pointer states "persist, and, in this sense, exist" (Zurek 2009, p. 1; full text read; RMP review Zurek 2003, abstract and citation verified).
- **Environment as a witness.** Ollivier, Poulin & Zurek (2004; abstract read) state the operational criterion: many observers can find out the state independently, without perturbing it, and they agree. In that sense pointer states "exist objectively".
- **Redundancy, defined** (Zurek 2009, Eq. 4 and Fig. 2; full text read).
  - The environment E is split into fragments F. I(S:F) is the mutual information between the system S and a fragment. f_δ is the smallest fraction of E whose fragments carry (1 − δ) of the classical information H_S, and R_δ = 1/f_δ.
  - Zurek says outright that objectivity is graded by this number: large redundancy implies objectivity, and "objective existence... emerges... as a consequence of redundancy" (p. 2).
  - He also refuses existence to the universal state, because there is only one copy of the Universe (p. 6). He grants existence to whatever is reproduced in many copies. The material/constitutive asymmetry is visible here: what has one copy and frames everything is denied "objective existence" in his sense.
- **Size and dynamics of R** (Riedel & Zurek 2010, PRL; full text read).
  - Under point-source blackbody light, R_δ = (t/τ_D)/ln[(2δ ln 2)^−1].
  - So redundancy grows linearly in time and depends on the deficit δ only logarithmically.
  - A 1 μm dust grain in sunlight has its position imprinted about 10^8 times in 1 μs.
  - Isotropic, fully mixed illumination yields zero redundant copies: an environment already at equilibrium records nothing.
- **Rise and fall** (Riedel, Zurek & Zwolak 2012, NJP; full text read).
  - Typical states of a many-body Hilbert space have R ≈ 2. Half the environment must be measured to learn anything.
  - High-redundancy "branching" states are exceptional. Mixing inside the environment destroys them on relaxation timescales, and at equilibrium redundancy is gone.
  - Redundancy therefore needs the system–environment coupling to be strong compared with coupling inside the environment, and the environment to be far from equilibrium. Zurek (2009, p. 4) gives the example of photons from the sun, which are far from equilibrium with our surroundings.
- **The objective past** (Riedel, Zurek & Zwolak 2016, PRA; abstract read). Redundancy selects, from the many consistent sets of histories, the "redundantly consistent" ones. Those carry the records of an objective classical past that many observers can reconstruct independently. Redundancy is thus also the bridge to consistent histories.
- **Generic emergence** (Brandão, Piani & Horodecki 2015, Nat. Commun.; abstract read). For any quantum dynamics, observers who learn about a system indirectly reach at most classical information about one measurement, and when many of them have it they agree. This makes agreement generic. It does not make redundancy large.
- **Spectrum broadcast structures** (Horodecki, Korbicz & Horodecki 2015; abstract read. Korbicz 2021 review; sections I, II, IV, V, VI and IX read).
  - Formalising the definition of objectivity directly yields a unique state structure: Σ p_i |i⟩⟨i| ⊗ ρ_i^1 ⊗ … with perfectly distinguishable ρ_i^k (Korbicz 2021, Theorem 5).
  - Plain redundancy of mutual information (QD's condition) is **necessary but not sufficient**, because quantum mutual information contains discord, which cannot be read locally without disturbance.
  - Korbicz also notes the "intersubjectivity loop". Indirect observers can all agree without their records matching the system, so a reference observation of S is needed. That observation can be a decoherence process, not an agent.
- **Strong quantum Darwinism** (Le & Olaya-Castro 2019, PRL; abstract read; Korbicz 2021 §VI). Zero discord plus saturated accessible information is necessary and sufficient for objectivity. Adding strong independence of the fragments gives exactly SBS.
- **A gap for this model.** Korbicz (2021, §VI) notes that no general theorem yet bounds how far an approximate (ε-) objective state is from ideal SBS. A graded objectivity with a proven metric is therefore still open in the SBS line. Redundancy R_δ is the graded measure that is actually computed in models and experiments.
- **Experiments** (each read as abstract or record only; they simulate small environments of a few spins or photons, not everyday ones):
  - Ciampini et al. 2018, photonic cluster states;
  - Chen et al. 2019, a photonic quantum simulator; OpenAlex gives the published title as "Emergence of classical objectivity of quantum Darwinism in a photonic quantum simulator", Sci. Bull. 64;
  - Unden et al. 2019, an NV centre with nuclear-spin environment, described by its authors as the first laboratory verification.
- **Accessible information** (Touil et al. 2022, PRL; abstract read). The accessible information, the Holevo bound and the mutual information behave alike in the regime that matters. So the choice among them does not change the graded picture.

### 2.2 Critiques that bear on "agentless"

- **Kastner 2014** (abstract read). Einselection presupposes distinguishable environmental subsystems with the needed phase randomness. Like Boltzmann's molecular chaos, that smuggles in what was to be derived.
- **Fields 2010** (abstract read). An observer cannot demonstrate redundant encoding without destroying it. The redundancy must be assumed from outside the formalism.
- **The factorisation problem.**
  - Zanardi, Lidar & Lloyd 2004 (citation verified; memory of content): the tensor-product split into subsystems is induced by a choice of observables.
  - Carroll & Singh 2021 (abstract read) give an algorithm that recovers the split from the Hamiltonian alone, by asking for quasi-classical, robust pointer states. The split then rests on locality in the Hamiltonian.
- **What this means for the pole.** R is agentless, but it is not frameless. It is defined relative to a factorisation, an interaction law and a non-equilibrium environment. Those are either supplied by constitutive structure (the Hamiltonian's locality and symmetries, the low-entropy past) or, on Fields' and Kastner's reading, by assumption.

### 2.3 Interpretations: is "exists unobserved with probability 1" graded or binary?

- **Einstein and EPR.**
  - Einstein asked whether the moon exists only when one looks at it (reported in Pais 1979; Mermin 1985 takes it as his title; both citations verified; content from memory).
  - EPR's criterion of reality (1935; citation verified; wording from memory) is the closest historical statement of Billy's pole. It counts as real any quantity one can predict, without disturbing the system, "with probability equal to unity".
  - It is **binary**. Zurek's operational objectivity is its graded, many-observer generalisation: without disturbance, by many, with agreement, up to deficit δ.
- **Bohmian mechanics.**
  - Particle positions always have definite values, whether observed or not. Existence is **binary and total** for configurations. Bohm 1952, citation verified; memory.
  - What is graded is only epistemic. In quantum equilibrium, Dürr, Goldstein & Zanghì (1992; citation verified; memory) show an absolute uncertainty about positions beyond the Born distribution.
  - So the material pole is populated exactly, and certainty about it is always below 1.
- **Relational QM** (Rovelli 1996; Di Biagio & Rovelli 2021, full text read).
  - Relative facts arise at every interaction. Stable facts are the subset for which interference with respect to a third system W is suppressed to order ε.
  - The authors state that stability is "only approximate and relational" (§1.3). They reject stable facts as primary reality because of the question "How stable does a fact need to be before it is real?" (§2.1).
  - RQM thus makes material-ness **graded (by ε) and relational (to W)**. It then refuses to put a threshold on the grade.
  - Adlam & Rovelli 2023 (citation verified; not read) add cross-perspective links that restore intersubjective agreement.
- **QBism** (Fuchs, Mermin & Schack 2014; Caves, Fuchs & Schack 2007, abstract read).
  - Even probability-1 predictions are "some agent's certainty" (CFS 2007 abstract, close paraphrase).
  - Agent-independent certainty would amount to pre-existing properties, which they argue conflicts with locality via Kochen–Specker.
  - Here "exists with probability 1 unobserved" is **not a property of the world at all**. Under QBism the material pole is empty, and objectivity can only be agreement between agents.
- **Consistent histories** (Griffiths 1984, citation verified; memory).
  - Within a chosen framework, properties are simply true or false: **binary**.
  - Across frameworks there is no fact of the matter about which is right.
  - Redundant consistency (Riedel et al. 2016) is the proposal that grades frameworks by redundancy of records.
- **No-go theorems for absolute facts.**
  - Brukner 2018 (abstract read), Frauchiger & Renner 2018 and Bong et al. 2020 (citations verified; content via Di Biagio & Rovelli §2.2, read) derive inequalities from three assumptions:
    - absoluteness of observed events;
    - locality;
    - no superdeterminism.
  - Quantum theory violates those inequalities, and Proietti et al. 2019 and Bong et al. 2020 observe the violation with photonic "friends".
  - So **exact**, universal observer-independence of recorded facts cannot be kept together with quantum theory, locality and free choice. It can only be kept approximately, where decoherence is strong.
- **Everett and Wallace** (Wallace 2012; citation verified; memory). Quasi-classical worlds are emergent, approximately defined "real patterns" in Dennett's sense (1991). The view is graded.
- **Summary of the interpretations:**
  - binary: EPR, Bohm (ontologically), consistent histories (within a framework);
  - graded: Zurek, RQM's stability, Everett/Wallace, the SBS ε-approximation;
  - empty: QBism.

  The graded readings all grade the same thing: suppression of interference relative to inaccessible degrees of freedom, measured by how widely the record is spread.

### 2.4 Outside physics

- **Observable vs unobservable.**
  - Van Fraassen (1980; citation verified; memory) draws a line by what humans can perceive unaided. It is binary and indexed to our epistemic community.
  - Maxwell (1962; reprint verified; memory) argues that observation runs on a continuum: naked eye, window, spectacles, microscope.
  - Maxwell's continuum is the epistemic counterpart of a graded R.
- **Independent access.** Hacking (1983, ch. 11; citation verified; memory) gives the "argument from coincidence". A structure seen through physically different microscopes is real.
- **Independent determinations.** Perrin's dozen-odd independent determinations of Avogadro's number are the standard case of "the common cause of many independent records is real" (Salmon 1984; memory).
- **Robustness.** Wimsatt (1981, reprinted 2012; citation verified) defines it as invariance across multiple independent means of access, and treats it as the mark of the real.
- **Independence of accounts.** Kosso (1989, J. Phil.; citation verified; memory) makes independence of accounts the core of scientific objectivity.
- **What follows.** These are close counterparts of R_δ. They count independent channels that each deliver the same verdict. All of them need a criterion of **independence**, which is the hard part. Zurek's version takes it from commuting observables on disjoint fragments.
- **Popper.**
  - World 1 (physical things), world 2 (mental states) and world 3 (objective contents) form a categorical, binary scheme (Popper 1972 and the Tanner lecture; not found in OpenAlex; memory).
  - World 3 contents exist unobserved: the unknown consequences of a theory are already there. This is the clearest case for the point in §1(3), that unobserved existence does not mark the material pole.
  - Separately, Popper's measure of empirical content (Logik der Forschung, 1934/1959; memory) is the class of potential falsifiers. On Billy's gloss, a constitutive fact is one with **no potential falsifiers that do not presuppose it**. A material fact has many independent potential falsifiers, and each of its records is one.
- **Searle** (1995, 2010; 2010 verified, 1995 held only as reviews; memory).
  - Brute facts are ontologically objective. Institutional facts are ontologically subjective but epistemically objective.
  - The ontological distinction is binary.
  - Relevant here: the marks on a deed are brute and redundantly recorded, while the ownership they record exists only through collective acceptance.
  - Counting raw records would score a well-registered land title as "material". Counting only records whose recording relation is physical (a dynamical correlation) leaves the ownership itself unrecorded.
- **Biology.** A genome copied in every cell of an organism, about 10^13 copies, is a high-R biological record. A species' existence is recorded by many independent specimens and fossils. Whether one scale serves physics, biology and society alike is my inference, not a published result: I found no source that applies R_δ to social or biological facts.

## 3. What it means for the model's primitives

- **Keep the y axis, redefine both of its ends.** The current measure is the share of truth-conditions that fail when no bearer treats f as holding. It gives 0 to everything that holds "in virtue of W alone" (FORMAL-FOUNDATIONS-PASS-2, Lemma 2), so it cannot tell a symmetry from a dust grain. Both score material. Redundancy separates them:
  - the dust grain has R ~ 10^8;
  - a symmetry or law is not one alternative among recorded alternatives, so H = 0 and R is undefined or zero;
  - instead, every record's definition uses it.
- **Replace "probability 1, exists unobserved" with "unboundedly redundant".**
  - Probability 1 is a limit. Even redundancy reaches it only as δ → 0, and R falls only logarithmically as δ shrinks (Riedel & Zurek 2010).
  - Exact observer-independence is ruled out by the Local Friendliness no-go.
  - So the material floor should be an asymptote at infinite depth, which is the repair pass 1 asked for (synthesis item 3).
- **The material end depends on the constitutive end.**
  - R exists only relative to a factorisation, the Hamiltonian's locality and a non-equilibrium (low-entropy) environment.
  - So the material end is not a second, free-standing source. A's cone, in which the material lies downstream of the constitutive, is the right shape at this level.
  - The light-cone ruling is consistent with this: redundancy grows linearly with time along the time-like depth direction (Riedel & Zurek 2010).
- **Watch the z axis.** If social records are counted by people (witnesses, believers), R collapses into z, the number of bearers. The material measure must count only records that survive removal of every bearer's attitudes. That is exactly the complement of the current y intervention, now applied to records rather than to truth-conditions.

## 4. Proposal

**Definitions** (for a fact φ in a declared frame Φ: a factorisation into subsystems plus the dynamics that link them):

- **R(φ), physical redundancy.**
  - The largest number of disjoint fragments, each holding a record of φ at deficit δ, such that the recording relation is a dynamical correlation and not an interpretation.
  - In quantum settings this is Zurek's R_δ, preferably in its SBS / strong-QD form, which removes discord.
  - In the sciences it is the number of independent determinations (Perrin, Wimsatt).
  - In society it is the number of independent physical traces that would remain correlated with the fact if every bearer stopped treating it as holding. A deed's ink counts; a clerk's belief does not.
  - Report log R, since δ enters only logarithmically.
- **Π(φ), presupposition share.**
  - The share of the frame's record-making relations (the factorisation, the interaction law, the conservation laws used to identify records, the boundary conditions that keep the environment out of equilibrium) whose definition uses φ.
  - It is read from the dependency structure of the theory or institution, not from anyone's attitude.
  - Examples:
    - locality of the Hamiltonian and the symmetries give Π near 1;
    - the low-entropy past gives Π high;
    - a dust grain's position gives Π ≈ 0;
    - a constitution's rule of recognition gives Π high among the institution's record-making relations, since every valid record of law uses it.
- **Signed axis.** y(φ) = (π − r)/(π + r), with r = log(1 + R) and π = log(1 + N·Π) for a declared normalising N. This runs from −1 (recorded, presupposed by nothing) to +1 (presupposed by everything, recorded nowhere).
- **Second magnitude.** E(φ) = log(1 + r + π) measures entrenchment, how load-bearing the fact is either way.
  - Pass 1 found x and y nearly collapsing at the necessary end. E is a candidate for what x (firmness) has been tracking, and it is orthogonal to y by construction.
  - Whether x should be redefined as E is a question for the x strand. I flag it; I do not decide it.

**How A sits.** A has Π = 1 and R = 0: it is presupposed by every record-making relation in its system and recorded by none, so y = +1. That is a literal reading of "the source of the light": A is what makes a correlation count as a record. A's reach downward is the set of facts whose records are defined in a frame that uses A.

**The material floor.** It is the limit R → ∞ with Π → 0. Any finite system reaches it only asymptotically. Redundancy also falls again at equilibrium, so a fact's y can move over time: records scramble and the past becomes less material. The model's "stays put" default for dynamics would then fail for facts whose records decay. That needs a ruling.

**Interaction with the reach.**
- If depth D is taken to be monotone in log R for facts with Π ≈ 0, the time-like reading of depth matches the physics, since records accumulate with time.
- The light-cone bound would then say: a fact's lean in firmness or bearer can change only as fast as its records accumulate.
- That is a testable claim, not a result I found.

**Costs.**
1. Π requires an explicit dependency graph of the frame, which is a modelling job for every application.
2. R requires a declared factorisation and an independence criterion. In the social case, witness independence is hard. Condorcet-style and Bayesian witness models handle it but need assumptions; they are not covered here.
3. R depends on δ and time, so it must be reported with both.
4. The signed ratio throws away the distinction between a fact low on both (fragile, private, unrecorded) and one balanced high on both. That is why E is needed.
5. A frame-relative R reintroduces a dependence. It is not on agents, but it is on the choice of frame, which Fields and Kastner argue is extra-theoretical.

## 5. What would make the proposal wrong

- **A fact that is high on both R and Π, and is plainly at one pole.** The low-entropy past is high on both, which shows that R and Π are not one quantity. If such cases are common and clearly polar, the signed ratio misplaces them, and the model needs two y-like coordinates rather than one.
- **A result that the factorisation is not fixed by the dynamics.** If Carroll & Singh's programme fails and the split is irreducibly chosen, R becomes observer-relative after all. The material pole would then be agent-dependent, as QBism holds.
- **A proof that ε-SBS objectivity has no monotone graded measure.** The gap Korbicz notes in §VI might close negatively, with a counterexample in which objectivity does not track redundancy monotonically. Then R would be the wrong grading.
- **A quantity that redundancy cannot rank.** If Billy's "constitutive" means self-evident to a mind rather than presupposed by the record-making frame, Π measures a different thing. It is structural presupposition, close to Reichenbach and Friedman, not phenomenal self-evidence. The constitutive-pole strand should test this.
- **Social cases where physical traces and acceptance cannot be separated.** One example is a fact constituted only by a ledger's consensus rule. If R* cannot be separated from z there, the measure fails on society.

## 6. Sources

| Source | What it supports | How read |
|---|---|---|
| Zurek 2003, Rev. Mod. Phys. 75, 715 | decoherence, einselection | citation verified (OpenAlex); content via Zurek 2009 |
| Zurek 2009, Nature Phys. 5, 181 (arXiv 0903.5082) | R_δ = 1/f_δ; objectivity from redundancy; one copy of the Universe | full text pp. 1–6 |
| Ollivier, Poulin & Zurek 2004, PRL 93, 220401 | environment as witness; operational objectivity | abstract |
| Blume-Kohout & Zurek 2006, PRA 73, 062310 | redundantly stored information | citation verified |
| Riedel & Zurek 2010, PRL 105, 020404 (arXiv 1001.3419) | R ∝ t/τ_D, log δ; dust grain ~10^8 in 1 μs; isotropic light gives no redundancy | full text |
| Riedel, Zurek & Zwolak 2012, NJP 14, 083010 (arXiv 1205.3197) | rise and fall; typical states R ≈ 2; equilibrium destroys redundancy | full text |
| Riedel, Zurek & Zwolak 2016, PRA 93, 032126 | redundant records select the objective past in consistent histories | abstract |
| Brandão, Piani & Horodecki 2015, Nat. Commun. 6, 7908 | generic agreement of indirect observers | abstract |
| Horodecki, Korbicz & Horodecki 2015, PRA 91, 032122 | spectrum broadcast structures | abstract |
| Korbicz, Horodecki & Horodecki 2014, PRL 112, 120402 | SBS in a photonic environment | citation verified |
| Korbicz 2021, Quantum 5, 571 (arXiv 2007.04276) | definition of objectivity; QD necessary but not sufficient; SBS theorem; no ε-bound yet | sections I, II, IV, V, VI, IX |
| Le & Olaya-Castro 2019, PRL 122, 010403 | strong QD equals SBS with strong independence | abstract |
| Touil et al. 2022, PRL 128, 010401 | accessible information behaves like mutual information | abstract |
| Mironowicz, Korbicz & Horodecki 2017, PRL 118, 150501 | broadcasting in time | citation verified |
| Ciampini et al. 2018, PRA 98, 020101 | QD experiment, photons | abstract |
| Chen et al. 2019, Sci. Bull. 64 | QD experiment, photonic simulator | record only |
| Unden et al. 2019, PRL 123, 140402 | QD experiment, NV centre | abstract |
| Kastner 2014, SHPMP | einselection presupposes environmental subsystems | abstract |
| Fields 2010, IJTP | redundancy must be assumed from outside | abstract |
| Zanardi, Lidar & Lloyd 2004, PRL 92, 060402 | subsystems induced by observables | citation verified; memory |
| Carroll & Singh 2021, PRA 103, 022213 | factorisation from the Hamiltonian | abstract |
| Einstein, Podolsky & Rosen 1935, Phys. Rev. 47, 777 | criterion of reality, probability unity | citation verified; wording memory |
| Pais 1979, RMP 51, 863; Mermin 1985, Phys. Today | "is the moon there" | citations verified; memory |
| Bohm 1952; Dürr, Goldstein & Zanghì 1992 | Bohmian definiteness; absolute uncertainty | citations verified; memory |
| Rovelli 1996, IJTP 35, 1637 | relational QM | citation verified |
| Di Biagio & Rovelli 2021, Found. Phys. 51, 30 | stable vs relative facts; stability approximate and relational | full text |
| Adlam & Rovelli 2023, Phil. Phys. | cross-perspective links | citation verified; not read |
| Fuchs, Mermin & Schack 2014, AJP 82, 749 | QBism | citation verified |
| Caves, Fuchs & Schack 2007, SHPMP 38, 255 | probability-1 is an agent's certainty | abstract |
| Griffiths 1984, J. Stat. Phys. 36, 219 | consistent histories | citation verified; memory |
| Brukner 2018, Entropy 20, 350 | no-go for observer-independent facts | abstract |
| Frauchiger & Renner 2018, Nat. Commun. 9, 3711 | consistency no-go | citation verified; via Di Biagio & Rovelli |
| Bong et al. 2020, Nat. Phys. 16, 1199 | Local Friendliness violation | citation verified; via Di Biagio & Rovelli |
| Proietti et al. 2019, Sci. Adv. 5, eaaw9832 | experimental test of observer independence | citation verified (Crossref) |
| Wallace 2012; Dennett 1991, J. Phil. 88 | emergent, real patterns | citations verified; memory |
| van Fraassen 1980; Maxwell 1962 (reprint) | observable line vs continuum | citations verified; memory |
| Hacking 1983, ch. 11 | argument from coincidence | citation verified; memory |
| Wimsatt 1981 (reprinted 2012) | robustness | Crossref (reprint); memory |
| Kosso 1989, J. Phil. 86, 245 | independence and objectivity | Crossref; memory |
| Salmon 1984; Perrin 1913 | common cause, Avogadro's number | not found in OpenAlex; memory |
| Popper 1934/1959, 1972, 1978 Tanner | potential falsifiers; three worlds | not found in OpenAlex; memory |
| Searle 1995, 2010 | brute and institutional; epistemic and ontological objectivity | 2010 verified, 1995 only as reviews; memory |
| Quine 1951, Phil. Rev. 60, 20 | web of belief | Crossref record (review entry); memory |
| Gell-Mann & Hartle 1993, PRD 47, 3345 | quasiclassical realm | Crossref; not read |

**Not found.** I found no published application of R_δ or SBS to social or biological facts. The cross-domain scale in §4 is my inference. The OpenAlex daily budget ran out mid-pass; the rest were checked through Crossref. I made no Emergent Mind calls.
