# Obelisk · What survives

Private research decision report · 20 December 2026 · Supersedes the release order in the prior audits

[Rankings](#matrix) · [Proofs and scores](#dossiers) · [Sleepers and failures](#sleepers) · [Sequence](#roadmap) · [All source rows](#library) · [Verification](#receipt)

<a id="matrix"></a>

## 1. Executive portfolio matrix

**First release B03a and S1 independently. Prepare 01 in parallel.** B03a answers a published existence question and establishes a separation from ordinary hypergraph products. S1 refutes a specific conjecture with a two-qubit example. The noisy parity paper has the most complete combination of an all-parameter formula, transition and equality analysis among the original sixteen. Their settings are intelligible without publishing the internal architecture.

**The largest change in long-term value is 11.** If a reversible machine must provide a bit after any allowed word of at most twenty commands, one six-preparation example requires 2,097,154 perfectly distinguishable states. Permitting three symbols reduces the optimum to three states. This is a difference of twenty bits of persistent storage for a one-bit increase in the width of the output. A theorem for every finite graph explains it. A second theorem computes the exact quantum cost even for incompatible sharp tests. The new proofs are [the release law](Memory.md), [the quantum law](Quantum.md) and [an independent proof with asymptotic classification](logic/QuantumReview.md). Their priority deserves dedicated comparison. They have a different evidence status from the verified Lean quotient.

**Three distinct decisions.** For a short high-confidence submission choose S1. For the strongest external research package choose B03a. For the theory that explains why different Obelisk costs disagree choose 11 with D10, D11 and the release experiments. The rankings weight the defensibility of the precise result, external impact, urgency and reuse. They are editorial judgments, not acceptance probabilities or an arithmetic mean.

[Matrix with seven rationales per row](Matrix.csv) · [167 decisions](Selections.csv) · [269 library entries](Library.csv) · [Original evidence](../obelisk-results-20261220/index.html) · [Detailed mathematical and bibliographic exhibits](../frontier-second-pass-20261220/index.html)

N = novelty, H = proof difficulty, D = external importance, O = importance to Obelisk. A = risk of being scooped before release. B = risk of being superseded in the next 3–18 months even if first. Higher A and B mean more danger. Wait runs from −5 for strongest priority pressure to +5 for strongest case to hold. See the individual score reasons below. W1 includes priority packages with named corrections still required. A in the action column means archive.

|Rank|Program and mathematical claim|Verdict|N|H|D|O|A|B|Wait|Proof|Action and venue ceiling|
|--:|:--|:--|--:|--:|--:|--:|--:|--:|--:|:--|:--|
@@TABLE@@

**Interpretation.** AHEAD-OF-CURVE indicates a named problem or structural gap with strong evidence. SOTA-NEW means a specific surviving delta in the checked literature. HIGH-VALUE JOIN identifies a useful synthesis whose parts have antecedents or whose exact external priority needs review. Scores 1–2 in novelty mean collision or direct consequence, 3–4 a narrow change, 5–6 specialist progress, 7–8 substantial advance and 9–10 an exceptional gap. Hardness distinguishes routine arguments, crafted multi-step proofs, structural obstruction and new machinery. No score was forced to ten for range. Ready refers to the stated written or computational scope. References to deeper historical dossiers are evidence links. Where their earlier verdicts differ, this report and the later proof reviews govern. The 50 units include nested papers and negative results, so they do not imply 50 submissions.

<a id="dossiers"></a>

## 2. Deep-dive prior art and strategic dossiers

### Which statements deserve the strongest language?

**B03a.** [Mao, Sun and Zhang, September 2026, Problem 6.2](https://arxiv.org/html/2609.16542v1#S6) asks first whether the allowed exponential length scale is attained, then asks for the best tradeoff. The answer to the first is yes. The second is settled here only for the stated subclasses and asymptotic regimes. For fixed $0<\varepsilon<1$, sufficiently large k admit full permutation CNOTs, $k=\Theta_\varepsilon(\sqrt{\log n})$ and $d\ge n^{1-\varepsilon}$. The constants depend on ε. It would be false to read this as distance exponent one at a fixed positive limiting ratio c. With c below one the achieved exponent strictly beats the ordinary product ceiling. At c equal to one the two curves meet. The unproved converse would require forcing the price of the logical action to multiply the price of distance on the logarithmic scale.

1. **Antecedents.** [Koh et al., January 2026](https://arxiv.org/abs/2601.20927) supply the problem setting. [He et al., Appendix A, Eq. 67](https://arxiv.org/html/2607.12948v1#A1) constrain active factor dimensions. [The December 19 study](file:///Users/will/open-probs/existence-and-constraints-of-additional-phantom-codes/next/distance/NEAR_LINEAR_DISTANCE.md) already states the arbitrary-exponent conclusion at budgets nine. Do not timestamp that observation as a discovery of this final audit.
2. **Machine boundary.** [The exact Lean type](recheck/Gauge/Result.lean#L69) quantifies over every fixed ε in (0,1) and eventually all k. It takes PK and HLL as arguments. [Types](recheck/Gauge/Inputs.lean) · [Panteleev–Kalachev, Propositions 1–2 and Theorem 1 proof](https://arxiv.org/pdf/2012.04068#page=13) · [Hsieh–Li–Lin, Theorem 5.1](https://arxiv.org/html/2510.09601v2#S5). The formal implication gives budgets eight. The closed formal family at budgets five gives $2d^2\le n\le6d^2$. It does not imply the arbitrary exponent. [Replay](Lean.log).
3. **Independent reduction.** The [cylinder construction](tripod/Review.md) replaces the full HLL theorem and its cone lemma in a written route. On a one-logical inner code of length s with weight and total incidence w, set W=max(5,w+3), Q=(4k−5)Fₖ/3. Length is at most C s Q W⁴ with distance loss at most floor(W/2) in each sector and final weight five, degree six. The hypercube route retains the PK input. The sharper D log(2D) route uses the [cyclic inner supply](../frontier-closure-20261220/HLL.md) and its expansion assumptions. The elementary replacement is not yet incorporated into Lean. [8,843 small and four larger graphs](tripod/verify.txt).
4. **Converse attack.** [The all-fixed-weight argument](../b03a-frontier-20261220/Converse.md) and [the weight-five refinement](frontier/Frontier.md) concern ordinary binary CSS hypergraph products, including intrinsic generator weight. Adjacent internal layers let singleton terms cancel. At three path layers the cancellation can fail. In the check at length 1,337, the classical kernel goes from dimension 3 to 24 after the proposed deletion. Four and five layers expose short-Z-span deficits of 21 and 42. [Matrices and verification](frontier/frontier_check.py) · [Results](frontier/check.log). This refutes a proof step at distance three. It supplies no shorter asymptotic family.

**S1 and the three different costs.** [Atif, Pradhan and Winter, 2024, Definition 27 and Conjecture 33](https://arxiv.org/pdf/2306.12416v3#page=16) ask about an output-only rank cost. If the transmitter can choose a purification using the discarded input, one pure state suffices for any qubit output. Communication capacity counts preservation of a reference. The theorem on sharp quantum memory below instead requires one linear preparation channel serving every allowed input. A target-dependent purification does not constitute such a channel. These quantifiers explain why a zero rank rate, a nonzero transmission rate and an exponential memory requirement can coexist.

**How to read the dossiers.** Each numbered program and each of the seven lead claims has a new mathematical capsule below. The linked exhibits include canonical formulations, versions, bibliographic locators and proof objections. For additional promotions they provide the long-form statement. The direct comparison links identify antecedents and adjacent results. The current score reasons and actions supersede the linked historical cards. Unavailable theorem numbers are left at the verified section or equation. A missing search hit carries no positive proof of priority.

@@CARDS@@

<a id="sleepers"></a>

## 3. Sleeper and casualty audit

### Which buried results change the order?

**External priority.** S1, B03a–c, S10 and S2 outrank most of the original sixteen. Three more manuscripts are worth taking out of the queue. B05 needs the exact character support and bond model before promoting an exponential obstruction. S8 must pin the applicable preprint version of the chain rule, since the conditioning variable changes between versions. B08 should be judged on the minimal receiver dimension and certificate. The [nested-studies review](../frontier-second-pass-20261220/index.html#eProblems), [Rényi comparison](../frontier-second-pass-20261220/index.html#eChain) and [source changes](../frontier-second-pass-20261220/index.html#eDelta) give the individual deltas.

**Internal priority.** D11 has an all-length proof. On a binary alternating form with an ordered frame, test adjacent x,y and on a one replace them by (x+y,x). Starting with singleton intervals, merge neighbors with a nonzero cross pairing until no merge is possible. The final cuts and within-block forms are the exact predictive record. The discarded entries have dimension ∑ᵢ₊₁<ⱼ aᵢaⱼ for final sizes aᵢ. The endpoint induction is the hard converse. Use the [proof](../obl-settlement-20261220/foundations/EndpointSpan.md) with the [qualification](../frontier-second-pass-20261220/index.html#eGuard). D10 already generalized beyond individual reset examples. D71 supplies a finite-horizon counterweight. The graph release and quantum extensions make these one coherent submission. CUT has an independent combinatorial route via odd-girth ambiguity under all cut marginals. SIDE and WRITE deserve separate scrutiny of the observation and source assumptions.

### Claims to delete or narrow

|Claim|Decision and falsification standard|
|---|---|
|S14 / MS149|[Kornstein, 29 October 2026, Theorem 2 and Corollary 3](https://doi.org/10.5281/zenodo.23762201) already cover all four existence questions. Keep only verified length improvements with matched distance. This collision is distinct from B03a.|
|03, 08, 13, 15|Do not sell the bare six-reading count, a bare Hadamard equivalence, the GHZ bit count or recovery of odd harmonics as discoveries. Preserve the constrained metric, equality cases, graph characterization and model-specific temporal counterexamples.|
|16 / X01|Correcting the cubic cap alone fails 233 of 283 stored dual lists. Correcting the cutoff as well fails **240**, leaving 43 passing this test. A defective certificate does not disprove the entropy inequality. [Rows](../frontier-second-pass-20261220/Nine.csv) · [Derivation](../frontier-second-pass-20261220/index.html#eIntegrity).|
|04 finite supplement|The full 59-member archive is available including equality_complement.tree and NONZERO-REPLAY.txt. The partial repository folder alone is insufficient. CRC and hash verification establish the artifact. The response-basis reduction, localization and multipliers remain mathematical obligations. [Dependency record](../frontier-second-pass-20261220/CertificateResolution.csv).|
|16c / 16t|Fourteen AND gates is a directed four-cycle parity upper bound. A lower bound in a restricted circuit class must name its restriction. Require an unrestricted obstruction or a uniform family. Eighteen writes is for the specified triangle machine only.|
|JET, S4, M10|The dressed four-mode hopping branch refutes the blanket exclusion of regular nonoccupation stationary branches. The broader inequality is unresolved. Retain known Bell-support and 24-cell facts as context. [Stationarity](../frontier-second-pass-20261220/index.html#eStationarity) · [Bell comparison](../frontier-second-pass-20261220/index.html#eBell).|
|Other overstated directions|Remove the joint-distance inference from B09 without mask hypotheses, and separate projection certificates from entropy. The triangular and dyadic observation counts have infinite-word predecessors. [Study review](../frontier-second-pass-20261220/index.html#eEmergence).|

### From the earliest premise to measurable claims

The historical starting language includes “positivity exists” and “the dualities emerge.” The later binary algebra and paid operations are recorded commitments at another stage. Treating a subsequent reconstruction as the original axiom would erase the main problem of derivation. [Origins](../obelisk-results-20261220/Origins.md) · [Earlier research](../obelisk-results-20261220/Heritage.md) · [Third edition](../obelisk-results-20261220/Third.md) · [Blueprint statements](../obelisk-results-20261220/Blueprint.md) · [Authorship and assumptions](../Grand150/Foundations.md).

1. **Comparison.** Under recursive XOR extension, a symmetric zero-diagonal binary comparison matrix M gives the profile Mx. Equality against all original labels is quotient by ker M, with a well-defined nondegenerate alternating form on the quotient. This conclusion needs the specified extension rule. The mere existence of comparisons does not derive that rule.
2. **Transformation.** For visible a, assume the only intervention on x is x↦x+f(x)a, and preserve comparisons of every pair of targets. Expanding gives f(x)B(a,y)=f(y)B(a,x). Choose y pairing to one. Identity and the transvection are the only possibilities. Both remain possible. Testing only actor versus target gives no rigidity. [A1 and A2](../obl-a1-a2-derivation/Findings.md).
3. **Admission and choice.** A deterministic view-only decision exists when each view class has a common successful allowed action. Symmetry additionally requires a choice fixed by the view stabilizer on each orbit. One truthful bit resolving a nonconstant binary target must be that target or its complement on the class. Balanced splitting can lose to a 3–1 exact detector for AND. At multiple steps, each possible reply must admit a continuation. An obligation to act, invocation, acquisition and a record of occurrence require explicit premises. No mandatory action follows from a comparison.
4. **Memory.** With declared futures, the minimal deterministic predictor is the image of the table of all future responses. Every exact record maps uniquely onto those rows on its attained states. Owing a and a∧b gives three rows for four inputs. Demanding b later makes all four necessary. Adding outputs refines the partition. Retaining just AND needs two. [39 Lean theorems](logic/Foundations.lean) · [Interpretation](logic/Foundations.md). Use F22 with its declared tests. F23 and F24 remain withdrawn under the [settlement proposal](../obl-settlement-20261220/Decisions.md).
5. **Execution.** A predictive quotient can merge states permanently. A reversible implementation with no disposal has to retain orthogonal predecessors under each common command. Counting copies, or matrix-block multiplicities in the quantum case, gives the actual cost. After the observable algebra stabilizes, bounded cost is equivalent to every command acting by automorphism. A return path with two inputs to one row inside a strongly connected component forces exponential growth. Otherwise the component recursion gives the polynomial degree. [Proof](logic/QuantumReview.md).
6. **Release.** For prior R, answer Q and visible message L require (R,L)→Q and (R,Q)→L. Dropping R can destroy either condition. In the [62-study compilation](../Grand150/Return.md), of 175 existing requests, 120 survive full loss, nine lose recovery alone, two lose the disclosure limit alone and 44 lose both. With independent banks the trusted store grows from 87 to 102 fixed bits. The 108 revised groups require 124 bits if rounded separately. Those are finite table costs. Acquisition of the source bits and enforcement of access remain separate. [Release proof](Memory.md).
7. **Physical access.** A central sign is invisible to unitary conjugation but can be exposed by interference with a bypass. Counts of labels, changes, Hilbert dimensions, sample sizes, interaction links, log-rank rates and circuit gates are different costs. Combining them requires a resource-preserving map. [Quantum examples](../Grand150/Science.md) · [Coherence tests](../Five-01a289a3/Coherence.md). None of these mathematical results by itself selects a unique bulk geometry or physical ontology.

### The five proposals from the supplied research memo

The [expanded library](<file:///Users/will/.codex/attachments/52d98f49-ed5d-4ed8-ad11-49ea6e613802/Pasted%20text.txt>) supplied coverage leads. The [five-proposal memo](file:///Users/will/Downloads/deep-research-report.md) supplied targets. The following decisions use their mathematical content independently of their rankings or instructions.

|Proposal|What survives the attack|Boundary|
|---|---|---|
|Boundary algebra → physical memory|[Sharp future theorem and Majorana calculation](Quantum.md). With N even, o odd-order graph components and δ equal to one exactly when o is zero, the fixed-parity minimum is 2^((N−o)/2−δ). Fixing adjacent edge involutions by a unital CP map fixes the third. The dynamic theorem handles incompatible tests.|All input states, sharp pulled-back effects and all side storage charged. Unsharp effects give an explicit failure. The static calculation uses standard compression theory.|
|Operational full abstraction|[Finite separating experiment](Lifts.md). For a labeled finite pointed category, products of associator phases along an integral basis of bar 3-cycles decide gauge equivalence. Available cycles must separate the allowed cohomology classes.|Coherent comparisons and a phase reference are assumed. Counting objects alone fails. The general boundary 2-category remains open.|
|Condensation and forgetting|[Four-element counterexample](Lifts.md). An algebra on a normal subgroup can exist while a strong monoidal quotient functor with that label map fails to exist. Restriction triviality is weaker than descent from the quotient. Faithful dimension is monotone under unital inclusions.|A claim about braided commutative condensation or another definition of forgetting needs its own hypotheses. Equal cost need not mean reversible forgetting.|
|Compositional trace|[First-return theorem](Return.md). Universal product compatibility is exactly a closed window with idempotent restriction for finite recurrent classical windows. For monitored finite unitaries it requires a reducing window and scalar restriction. A separate necessary and sufficient fixed-pair test covers reversible nonnegative spectra. [1,156 exact comparisons](return.log).|The fixed-pair proof uses spectral positivity. Recording return time, forgetting it and coherently retaining it have different phase equivalences.|
|Native pairing → Ising|[Crossing computation](Lifts.md). The binary pairing gives a projective Pauli representation. Ordered Majoranas give braid operators acting by the required binary transvections.|The inverse braids can have the same binary action. An involutive native generator cannot map faithfully to the two-channel braid. The missing data are lifted relations, gluing and associators.|

<a id="library"></a>

### Coverage and individual decisions

The [151 original selections](../obelisk-results-20261220/Results.md) and 16 additional shortlist rows give 167 distinct selected entries. These include all 18 manuscript rows and 57 shortlist flags. The [expanded catalogue](../obelisk-paper-discovery-20261220/Coverage.md) contains 159 manuscript entries, 13 branch editions, 37 further results, 31 archive sources and 29 conversation sources. Do not add these overlapping populations. The [Grand150 reading ledger](../Grand150/Ledger.md) records inherited positions and withheld material by history. The [source-change search](../frontier-second-pass-20261220/index.html#eCoverage) and [recovery log](../frontier-second-pass-20261220/index.html#eRecovery) distinguish screened references from inspected proof text. A title screen cannot validate a proof.

[Selected rows](Selections.csv) by wave and archive, @@SELECT@@. [Expanded rows](Library.csv), @@LIB@@. An archive decision for a supporting row survives promotion of its parent family. Original caveats and classifications remain in the linked evidence for provenance. The final bucket and current action take precedence. This is a private triage, and no paper was sent.

@@LOOKUP@@

<a id="roadmap"></a>

## 4. Master publication and unification roadmap

### Wave 1 · Protect the external priority claims

1. **B03a and S1, independently.** For B03a put the exact weight, incidence, class and horizon of the converse in the abstract. Include the phase-free action, scaling proof, conditional Lean theorem type, distance-three obstruction and an explicit list of external inputs. Require an independent reading of the elementary cylinder construction before making that refinement the sole route. For S1 begin with the discard example, prove the packet formula, add the weak side-measurement law, and isolate the one-shot printed error. These papers need no proprietary vocabulary.
2. **01 and S10.** Make the complete support classification the final theorem in 01. In S10 use the short proof as the main text and the independent Gram expansion as a supplement. Correct the normal-form attribution. Avoid waiting for an alphabet extension or next-mode computation.
3. **B03b with B03c and the applicable B03d lemma, then S2.** Include the arithmetic test beside each candidate length, both orbit images and the precise returned-list restriction. Do not extend the CSS census to all stabilizers. S2 needs the identified algebra, product-replacement and bibliography corrections before release. The exact PPT value can follow separately.
4. **Specialist queue.** Give 16 its independent even endpoints and 04 its uniform onset paper. Complete the small proof dependencies for 02 and 09. Use the specific release gates on the remaining cards. The nearest existing methods matter more than a prestige target. No current evidence makes an omnibus general mathematics submission the best first move.

**W1 packages** · @@W1@@

### Wave 2 · Upgrades that change the claim

Give each line a falsifiable stopping rule. In B03a pursue either the unrestricted additive lower bound on log length or an explicit family above the predicted curve. In 04 seek a dimension-independent rank-three optimizer reduction. In 16 regenerate the dual multipliers under both corrected inequalities. If this fails, keep the negative receipt. In 16c prioritize a matching unrestricted lower bound or a uniform construction, since a single improved circuit can be superseded immediately. These are follow-ons to the narrower W1 statements where applicable.

For 08 derive quantitative distance from the Hadamard equality configuration before selling another finite threshold. For 12 allow the adversary to optimize the calibration and the experimenter to choose a mask at matched cost. For B09/B10 pin the physical gate hypotheses. For S5 resolve the exceptional symplectic cases. Keep the main theorem and the improvement attempt separately versioned.

**W2 packages** · @@W2@@

### Wave 3 · The architectural paper

**First paper.** Lead with a triangle and a fully specified experiment. Then prove the finite predictive quotient, exact command recurrence, sharp-algebra extension, and the joint optimization of release and memory. Present D11 as the genuinely guarded model. Do not treat a forbidden word as a freely observable failure unless it is part of the specification. Include the loss experiment, constant-command example, noisy serial lower bound and the unsharp counterexample. Send to a quantum information or theoretical computer science audience after a focused dilation and automata comparison.

**Second paper.** Join 05, 06 and 14 by separating a sign inferred from linear constraints, a permitted product constructing it, and an observable phase in a physical realization. Use lag divisibility and the Majorana price as sharp lower bounds. Include access to a reference explicitly. Preserve 10 as the continuous exact-versus-approximate comparison, with 15 as a control.

**Third paper if independently validated.** Put the first-return factorization and operational phase tests together only if one instrument model implements both. Otherwise the trace classification is a short probability and quantum dynamics paper. The categorical quotient counterexample should precede any proposed general duality.

**W3 packages** · @@W3@@

### Archive and internal use

**Standalone submissions to drop** · @@WA@@. Keep negative results and finite checks accessible. Reopen an item only when its changed hypothesis, matched comparison, or broader theorem is written down. A number appearing in multiple packages is not multiple independent evidence.

<a id="receipt"></a>

### Verification receipt

[Claim-by-claim proof status](Evidence.md) · [Reproduction instructions](Reproduce.md) · [Primary review of the top seven](../frontier-closure-20261220/index.html)

- **Input continuity.** [Fresh source checks](sources.log) recompute all 167 selected hashes against the preceding audit. There are 166 matching historical comparisons. H12 has three secondary matches and no original hash. All 33 TeX Git identifiers match. The 59-member Fisher archive passes CRC. [B03a manifest](inputs.log) · [Closure manifest](closure.log) · [Recheck script](verify_sources.py). The source study’s ten categories and twenty adjacent lists, venue screens, public indexes and unresolved access are detailed in [coverage](../frontier-second-pass-20261220/index.html#eCoverage) and [proceedings](../frontier-second-pass-20261220/index.html#eIndexes). The first STOC, FOCS, QIP, ITCS and COLT program screen counted 854 entries. The later ISIT and SODA screens covered 569 and 243 research records respectively. No exclusivity follows from a failed search.
- **Final time boundary.** The ten-category [submitted-date query](close/recency.log) from 18 December 21:44 to 20 December 21:44 UTC returned [zero publicly indexed records](close/now.xml), with [341 in the previous interval](close/control.xml). The late-day release and inaccessible, private or unindexed manuscripts cannot be cleared by that result. Google Scholar blocked direct requests and MathSciNet required an institutional login. The [earlier index audit](../frontier-second-pass-20261220/notes/Indexes.md) and [later closure](../frontier-closure-20261220/Integrity.md) document alternate primary sources and zbMATH work.
- **Archives.** The [14 Git packet records](../frontier-closure-20261220/PacketReceipt.csv) account for 17,201 member occurrences. The seven retained recovery binaries were rehashed here. Seven earlier objects have their original validation receipts. The October 13 completed OPEN-ITEMS.md and handoff REMAINING-SCOPE.md and JSON remain unlocated as original bytes. The recovered 166-turn dialogue is secondary evidence. An additional [loose-file search](loose.log) in the worktree, Documents and Downloads found no matching filenames. [Archive and historical Lean evidence](../frontier-closure-20261220/Integrity.md).
- **Lean history.** The 469,333-byte revision checks after documented proof-script repair and split into 208 and 186 entries. The 633,921-byte revision contains false mask claims. [Checked counterexamples](../frontier-closure-20261220/Counter.lean) use 288 and 544. [Semantic bridge](../frontier-closure-20261220/Equivalence.lean) recovers the historical lookup optimum, separately checked on 11,520 keys. This does not validate the false lemmas. The old exact hashes of AdjointSewing.lean and MomentumZeroFullTest.lean remain absent. The [diagnostic history](../frontier-second-pass-20261220/Proofs.csv) distinguishes direct passes, repairs, and successors.
- **New verification.** [24-module Lean 4.36 replay](Lean.log) with [script](recheck/verify.sh) compiled local sources, replayed Result, and passed export checking through default, paranoid and Nanoda checks. [Future-row audit](logic/proof.log) and [fresh replay](logic/kernel.log) cover 39 named theorems. [Graph optimization](frontier/Graph.md) has its own [Lean source](frontier/Graph.lean) and [axiom report](frontier/Graph.log). [Graph replay](frontier/kernel.log) confirms the optimized subset and incidence lemmas. Independent review here means separate derivation within this audit. There has been no external referee report. The reversible dimension proof, the general quantum recurrence, return laws, cylinder reduction and D≥4 converse remain written mathematics. Machine verification of a conditional implication does not discharge its inputs.
- **Reproduction.** Run the scripts in the [local instructions](Reproduce.md). The offline reader is [index.html](index.html). [Reader test](html.log) · [Numerical validation](checks.log) · [Digests](SHA256SUMS). The linked earlier registers and local source paths must remain available for the evidence links. This private report contains no submission or external communication.
