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
| 1 | [B03a · Permutation CNOTs with near-linear distance and a sharp ordinary HGP frontier](#pB03a) | AHEAD-OF-CURVE | 9 | 9 | 9 | 7 | 9 | 4 | -5 | Ready | W1 · Publish the separation with the two hypotheses disclosed · Quantum / IEEE TIT |
| 2 | [S1 · Quantum channel resolvability with a discarded or measured subsystem](#pS1) | AHEAD-OF-CURVE | 9 | 6 | 9 | 8 | 8 | 4 | -5 | Ready | W1 · Lead with Conj. 33 and the side law · IEEE TIT / Quantum |
| 3 | [01 · Wyner common information of noisy n-bit parity](#p01) | SOTA-NEW | 8 | 6 | 8 | 7 | 6 | 3 | -4 | Ready | W1 · Release the all-n law · IEEE TIT |
| 4 | [S10 · Minimum self-convolution purity of a six-mode spinor](#pS10) | SOTA-NEW | 7 | 7 | 8 | 7 | 9 | 6 | -4 | Ready | W1 · Submit the covariance remainder and orbit classification · Quantum / JMP |
| 5 | [B03b · Minimum stabilizer length for a full logical linear action under a fixed check budget](#pB03b) | AHEAD-OF-CURVE | 9 | 9 | 8 | 7 | 8 | 3 | -4 | Ready | W1 · Publish with the per-k arithmetic condition · Quantum / IEEE TIT |
| 6 | [S2 · NPT optimal references from two classical copies](#pS2) | AHEAD-OF-CURVE | 9 | 8 | 8 | 8 | 7 | 3 | -4 | Needs Audit Closure | W1 · Correct the proof text and release the two-copy theorem · Quantum / PRX Quantum |
| 7 | [B03c · Uniqueness of the optimal length-15 CSS permutation code at distance four](#pB03c) | SOTA-NEW | 8 | 8 | 8 | 7 | 7 | 3 | -4 | Ready | W1 · Publish the orbit certificate with B03b · Quantum |
| 8 | [11 · Exact reversible memory for sharp quantum tests and constrained releases](#p11) | HIGH-VALUE JOIN | 8 | 7 | 8 | 10 | 5 | 4 | +2 | Needs Audit Closure | W3 · Lead the foundational paper with the dynamic memory law · Quantum / IEEE TIT, ITCS stretch |
| 9 | [16 · Even Clifford heat contraction and projection bounds · X01 fails](#p16) | SOTA-NEW | 8 | 9 | 8 | 9 | 6 | 4 | -3 | Broken Extension | W1 · Release M03 endpoints separately · CMP / JFA |
| 10 | [04 · Extremal Fisher ratios for a rank-two commutator resolvent](#p04) | AHEAD-OF-CURVE | 9 | 9 | 7 | 10 | 4 | 3 | -2 | Needs Audit Closure | W1 · Release dimension-free transition, attach audited finite appendix · SIMAX |
| 11 | [B05 · Positive Kramers–Wannier line sums with translations and exponential bond obstruction](#pB05) | SOTA-NEW | 8 | 8 | 8 | 7 | 7 | 4 | -3 | Needs Audit Closure | W1 · Check the character support and rank constants · CMP / SciPost Physics |
| 12 | [S3 · Charged Majorana moment compression](#pS3) | SOTA-NEW | 8 | 8 | 8 | 10 | 6 | 4 | -3 | Needs Audit Closure | W1 · Connect to the even heat bound · IEEE TIT / Quantum |
| 13 | [S8 · Finite-order counterexamples to the conditional Sibson chain rule](#pS8) | SOTA-NEW | 8 | 5 | 8 | 6 | 8 | 4 | -3 | Needs Audit Closure | W1 · Ship the finite-order result with explicit feasible sets · IEEE TIT |
| 14 | [02 · Binary constraint systems with finite unrestricted and Pauli dimensions](#p02) | SOTA-NEW | 8 | 8 | 8 | 8 | 7 | 5 | -2 | Needs Audit Closure | W1 · Feature the 4 versus 8 example and rank theorem · Quantum / TQC |
| 15 | [D11 · Minimal predictive state of guarded adjacent transvections at every length](#pD11) | SOTA-NEW | 7 | 8 | 7 | 10 | 4 | 4 | -2 | Needs Audit Closure | W3 · Lead the execution paper with the endpoint lemma · TCS / Journal of Algebraic Combinatorics |
| 16 | [S11 · Vector versus operator values on full even Pauli shells](#pS11) | SOTA-NEW | 8 | 8 | 8 | 8 | 7 | 5 | -3 | Needs Audit Closure | W1 · Split BR12 and correct the sign quantifier · CMP / Quantum |
| 17 | [B08 · Low-dimensional informational dominance without conjugate degradability](#pB08) | SOTA-NEW | 7 | 8 | 8 | 5 | 7 | 6 | -2 | Ready | W1 · Publish the minimal receiver and certificates · Quantum / IEEE TIT |
| 18 | [S5 · Supersaturation above binary symplectic blocking thresholds](#pS5) | SOTA-NEW | 8 | 8 | 7 | 6 | 7 | 6 | +2 | Needs Audit Closure | W2 · Replace stale range and include exceptions · JCTA / Designs, Codes and Cryptography |
| 19 | [B03d · Redundancy forced by a logical Singer cycle on a returned check list](#pB03d) | SOTA-NEW | 8 | 7 | 7 | 7 | 7 | 4 | -2 | Needs Audit Closure | W1 · Add the cyclic obstruction to the finite paper · IEEE TIT |
| 20 | [09 · Parity fibres of bipartite equality tables](#p09) | SOTA-NEW | 8 | 8 | 6 | 5 | 3 | 3 | -2 | Needs Audit Closure | W1 · Submit switches and rectangles together · EJC / JCTA |
| 21 | [S6 · Tripartite Rényi multi-entropy of fermionic Gaussian states](#pS6) | SOTA-NEW | 6 | 8 | 8 | 6 | 9 | 8 | -3 | Needs Audit Closure | W1 · Lead with sharp extrema after repair · J. Math. Phys. / Quantum |
| 22 | [S13 · Sharp escape length for monitored unitary routing on a hexagon](#pS13) | SOTA-NEW | 7 | 8 | 6 | 8 | 4 | 4 | -2 | Needs Audit Closure | W1 · Recover the scalarity step in BR06 · J. Math. Phys. |
| 23 | [S15 · Finite-exponent strictness for Sibson variational formulas](#pS15) | SOTA-NEW | 7 | 6 | 7 | 5 | 6 | 5 | -2 | Needs Audit Closure | W1 · Verify both conventions and pair editorially with M14 · IEEE TIT |
| 24 | [CUT · Odd-girth trades and simultaneous hidden triangle parities under cut marginals](#pCUT) | SOTA-NEW | 7 | 7 | 7 | 8 | 5 | 5 | -2 | Needs Audit Closure | W1 · Check the uniform family and publish the construction · JCTA / SIAM Discrete Math |
| 25 | [B09 · CSS check-weight obstructions for transversal diagonal gates](#pB09) | SOTA-NEW | 7 | 8 | 8 | 5 | 7 | 6 | -1 | Needs Audit Closure | W2 · Prove the physical gate reduction first · Quantum / IEEE TIT |
| 26 | [S12 · Fixed classical reports and recoverable pair coherence](#pS12) | SOTA-NEW | 7 | 7 | 7 | 9 | 6 | 7 | +1 | Needs Audit Closure | W2 · Publish the writer restriction and classical optima · Quantum |
| 27 | [07 · Balanced binary queries over a memoryless symmetric channel](#p07) | SOTA-NEW | 7 | 6 | 6 | 8 | 4 | 6 | -1 | Ready | W1 · Lead with all-horizon two-bit sufficiency · IEEE IT Letters / ISIT |
| 28 | [13 · One-round GHZ simulation and reuse of signed pair records](#p13) | HIGH-VALUE JOIN | 7 | 7 | 6 | 8 | 5 | 5 | -1 | Needs Audit Closure | W1 · Submit RX04 and RX05 with a corrected spectral lemma · Phys. Rev. A / Quantum |
| 29 | [S9 · Pauli omissions and uniqueness among pure versus mixed states](#pS9) | HIGH-VALUE JOIN | 6 | 6 | 7 | 7 | 6 | 6 | -1 | Needs Audit Closure | W1 · Submit the block-Walsh obstruction after corrections · Phys. Rev. A |
| 30 | [SIDE · Minimum classical label information for binary pure-state discrimination](#pSIDE) | SOTA-NEW | 6 | 5 | 7 | 9 | 6 | 7 | 0 | Needs Audit Closure | W2 · Prove the ensemble extension or join program 04 · Physical Review A / IEEE TIT |
| 31 | [S7 · Distance from a pair of damped reflections to common three-state gates](#pS7) | SOTA-NEW | 7 | 7 | 6 | 9 | 4 | 7 | +2 | Needs Audit Closure | W2 · Join the trace frontier to the robust point · Linear Algebra Appl. / Quantum |
| 32 | [12 · Identifiability under a calibrated mask and constrained scalar sensing](#p12) | SOTA-NEW | 7 | 7 | 6 | 8 | 4 | 5 | +1 | Needs Audit Closure | W2 · Separate D29 as an inverse-problems paper · Inverse Problems |
| 33 | [D10 · Minimum reversible carrier at arbitrary finite forecast depth](#pD10) | SOTA-NEW | 6 | 6 | 6 | 8 | 4 | 10 | +3 | Ready | W3 · Fold into 11 as the commuting proof · same submission |
| 34 | [D71 · Finite-horizon observational quotient of a synchronizing erasure ladder](#pD71) | SOTA-NEW | 6 | 7 | 6 | 8 | 4 | 5 | -1 | Ready | W3 · Pair with latency and equal-weight controls · TCS / Journal of Cellular Automata |
| 35 | [B10 · Subset Hadamard gates under full permutation CNOT symmetry](#pB10) | HIGH-VALUE JOIN | 6 | 7 | 7 | 5 | 6 | 6 | -1 | Needs Audit Closure | W2 · Combine the exceptional case and gate obstruction · Physical Review A |
| 36 | [06 · Delayed anticommutation under one unitary shift](#p06) | HIGH-VALUE JOIN | 6 | 5 | 6 | 9 | 4 | 7 | +3 | Needs Audit Closure | W3 · Unify the noisy bound with memory · J. Operator Theory / Quantum |
| 37 | [WRITE · Minimum writes for full period in a grounded four-symbol feed-forward network](#pWRITE) | SOTA-NEW | 6 | 6 | 5 | 9 | 3 | 5 | +1 | Needs Audit Closure | W3 · Add the extremal schedule to the execution paper · TCS |
| 38 | [SCAN · Right congruence and shortest witnesses for an iterated pair scanner](#pSCAN) | SOTA-NEW | 6 | 6 | 5 | 8 | 4 | 5 | +1 | Needs Audit Closure | W3 · Use as the constructive language example · Theoretical Computer Science |
| 39 | [05 · Signed product recovery with hidden calibration and erasures](#p05) | HIGH-VALUE JOIN | 6 | 7 | 6 | 10 | 4 | 6 | +3 | Needs Audit Closure | W3 · Unify with 14 and tomography · Quantum Information and Computation / DCC |
| 40 | [14 · Unanimous products and order compatibility on split binary quadrics](#p14) | HIGH-VALUE JOIN | 6 | 7 | 6 | 9 | 3 | 5 | +3 | Needs Audit Closure | W3 · Prove the signed all-rank classification beside 05 · finite geometry / QIC |
| 41 | [10 · Exact lumping, affine fibre rigidity and depth of interface observations](#p10) | HIGH-VALUE JOIN | 5 | 5 | 5 | 10 | 3 | 6 | +3 | Needs Audit Closure | W3 · Build one exact versus approximate paper · Systems & Control Letters |
| 42 | [JET · A regular four-mode nonoccupation branch of the Clifford commutator equation](#pJET) | HIGH-VALUE JOIN | 5 | 6 | 5 | 9 | 3 | 6 | +2 | Ready | W3 · Correct the exclusion now and include in the Clifford study · JFA appendix |
| 43 | [08 · Extremal simplex between the cross-polytope and cube](#p08) | SOTA-NEW | 6 | 7 | 5 | 7 | 3 | 8 | +3 | Needs Audit Closure | W2 · Recheck D39 and seek stability · Discrete Comput. Geom. |
| 44 | [16c · Directed Hamiltonian four-cycle parity in XOR–AND circuits](#p16c) | INCREMENTAL | 4 | 6 | 5 | 3 | 6 | 10 | +5 | Upper/Lower Gap | W2 · Hold the upper bound for a matching obstruction or uniform family · Boolean complexity |
| 45 | [16t · First unique recovery in a finite triangle-update machine](#p16t) | INCREMENTAL | 5 | 5 | 2 | 7 | 1 | 8 | +4 | Needs Audit Closure | Archive · Keep only the verified finite example · appendix |
| 46 | [03 · Six indefinite quadratic measurements on real four-space](#p03) | KNOWN/COLLISION | 2 | 3 | 4 | 7 | 2 | 9 | +4 | Ready | Archive · Use inside sensing unless constrained optimality is proved · appendix |
| 47 | [S14 · Full permutation logical groups of strictly self-dual CSS codes](#pS14) | KNOWN/COLLISION | 2 | 7 | 6 | 6 | 1 | 9 | +4 | Needs Audit Closure | Archive · Archive existence. Reopen only at improved matched distance and length · coding theory |
| 48 | [15 · Hemispherical transforms, adaptive location and time-lag signs](#p15) | KNOWN/COLLISION | 2 | 3 | 3 | 7 | 2 | 9 | +5 | Ready | Archive · Use the two-time example inside 10 · appendix only |
| 49 | [M10 · Preparation contextuality in the full 24-cell model](#pM10) | KNOWN/COLLISION | 1 | 3 | 4 | 4 | 1 | 10 | +5 | Ready | Archive · Keep the eight-state compression only · appendix |
| 50 | [S4 · Quadratic constraints on identical-copy Bell support](#pS4) | KNOWN/COLLISION | 1 | 5 | 8 | 7 | 1 | 10 | +5 | Broken Extension | Archive · Withdraw the priority claim · optional formalization note |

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

<a id="pB03a"></a>

### 1 · B03a · Permutation CNOTs with near-linear distance and a sharp ordinary HGP frontier

**AHEAD-OF-CURVE** · Ready · W1 · Publish the separation with the two hypotheses disclosed · Quantum / IEEE TIT

For binary CSS codes implementing all in-block logical CNOTs by coordinate permutations, put Fₖ = ∏ᵢ₌₁ᵏ(2ⁱ−1). For k ≥ 3 and target distance D ≥ 2 the written construction gives n = O(kFₖ D log(2D)), generator weight five, total incidence six. At k/√log₂ n → c in (0,√2) the achieved distance exponent is 1−c²/2. Ordinary binary CSS hypergraph products have optimum min(½,1−c²/2) for fixed intrinsic W ≥ 5. For intrinsic five and D ≥ 4 their minimum length is Θ(D max(D,kFₖ)). The leading four requires k → ∞ and kFₖ = o(D).

Mao, Sun and Zhang ask both attainability and general optimality. The first survives. At c = ½ the verified range for the unrestricted optimum is [⅞,1]. A logarithmic lower bound adding log₂ D and k²/2 up to o(k²) would close it. Independent Singleton and orbit bounds only give their maximum. A construction beating ⅞ would disprove the proposed product bound. At D = 3 a 1,337-site example defeats pivot deletion, leaving the length problem open. Preserve the distinction between a low-weight generating set and an invariant low-degree presentation.

**Direct comparisons**  [Koh et al., Table 2](https://arxiv.org/html/2601.20927v1#S3.T2) · [Mao–Sun–Zhang, §5–6](https://arxiv.org/html/2609.16542v1#S5)

[Report.md](../b03a-frontier-20261220/Report.md) · [Frontier.md](frontier/Frontier.md) · [Review.md](tripod/Review.md) · [Lean.log](Lean.log)

**Statement, prior art and proofs**  [Problems](../frontier-second-pass-20261220/index.html#eProblems) · [B03a source pointers](../frontier-second-pass-20261220/index.html#pB03a)

- **Novelty 9** — Answers attainability in Problem 6.2 and separates ordinary products at matched weight. The bare exponent already existed internally.
- **Hardness 9** — The sparse fixing, phase-free logical lift, and reconstruction from intrinsic checks require separate nontrivial arguments.
- **Domain 9** — The logical gate set is universal for binary linear transformations with no in-block entangling gates.
- **Obelisk 7** — Validates sparse operator transport while leaving Obelisk selection and semantics private.
- **Scoop 9** — Koh, He and Mao–Sun–Zhang make the target explicit in 2026. Recent weight reduction shortens the route.
- **Supersession 4** — A better inner code can remove logarithms. The ordinary-product converse is robust to this.
- **Wait -5** — The unrestricted converse is independent of the complete attainability result. Holding both for it is expensive.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pS1"></a>

### 2 · S1 · Quantum channel resolvability with a discarded or measured subsystem

**AHEAD-OF-CURVE** · Ready · W1 · Lead with Conj. 33 and the side law · IEEE TIT / Quantum

Set T = N ∘ Trₖ, with arbitrary entanglement between the main input and the discarded k-level input. For block length n and output trace distance e < 1 the worst minimum simulating rank is exactly ⌈r_N(n,e)/kⁿ⌉. For identity on d levels this is ⌈(1−e)dⁿ/kⁿ⌉. At d = k = 2 the rank rate vanishes while quantum capacity is one.

Atif, Pradhan and Winter, Definition 27 and Conjecture 33, compare output approximation with transmission preserving a reference. A pure purification on the discarded subsystem settles the counterexample. A rank-r input leaves rank at most rkⁿ. Grouping eigenvectors into packets attains it. Preserve the distinction from Corollary 32 and from a universal coherent-information formula. The identity-main weak-measurement transition gives the durable extension.

**Direct comparisons**  [Definition 27 and order of limits](https://arxiv.org/pdf/2306.12416v3#page=14) · [Conjecture 33](https://arxiv.org/pdf/2306.12416v3#page=16) · [APW journal](https://doi.org/10.1142/S0219749924400136) · [Hayashi, Cheng and Gao](https://arxiv.org/abs/2410.16704)

[S1.md](../frontier-closure-20261220/S1.md) · [shell.txt](../frontier-closure-20261220/shell.txt)

**Statement, prior art and proofs**  [Side](../frontier-second-pass-20261220/index.html#eSide) · [Priority](../frontier-second-pass-20261220/index.html#ePriority) · [Problems](../frontier-second-pass-20261220/index.html#eProblems) · [S1 source pointers](../frontier-second-pass-20261220/index.html#pS1)

- **Novelty 9** — Direct counterexample to Atif–Pradhan–Winter plus an exact resource shift.
- **Hardness 6** — The packet proof is elementary, the exposed-face and varying-channel converses require care.
- **Domain 9** — A named universal capacity comparison fails even at d=k=2.
- **Obelisk 8** — Separates the memory needed for an output from that needed for a reference.
- **Scoop 8** — The published question is indexed and a two-qubit witness is independently easy.
- **Supersession 4** — The packet example alone is a 10 here, the discontinuity and critical scale survive simple extension.
- **Wait -5** — Waiting for a universal formula risks the priority of a complete disproof.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p01"></a>

### 3 · 01 · Wyner common information of noisy n-bit parity

**SOTA-NEW** · Ready · W1 · Release the all-n law · IEEE TIT

For n ≥ 2 and sign law 2⁻ⁿ(1+λ∏sᵢ), ∣λ∣ ≤ 1, put t=∣λ∣ and f(a)=½[(1+a)ln(1+a)+(1−a)ln(1−a)]. For n ≥ 3 let a be the unique interior root a atanh a=n f(a), z=aⁿ. Wyner C+f(t) equals n f(a)t/z for t ≤ z and n f(t^(1/n)) otherwise. For n=2 use the latter throughout. Minimum optimizing alphabet is 1 at zero, 1+2ⁿ⁻¹ for 0<t<z when n≥3 and 2ⁿ⁻¹ otherwise.

Conditional independence turns the full moment into a product of means. Convexity in log magnitude and an exact supporting line fix the magnitudes. Fourier inversion fixes sign weights. Credit the DSBS case, symmetry reduction and the mean-field tangent. The new target is the specified noisy law with optimizer support. A support-only common-information formula misses full-support noise. Do not extrapolate to the regularized exact cost.

**Direct comparisons**  [Wyner 1975](https://doi.org/10.1109/TIT.1975.1055346) · [Liu, Xu and Chen 2010](https://arxiv.org/pdf/1010.3613) · [Sula and Gastpar 2021 §7](https://www.mdpi.com/1099-4300/23/2/151#sec7-entropy-23-00151) · [Vollbrecht–Werner, Eqs. 38–39](https://arxiv.org/pdf/quant-ph/0010095#page=10) · [Mukherjee, Son and Bhattacharya, Eqs. 2.4–2.5](https://arxiv.org/pdf/2005.03631#page=5)

[Parity.md](../frontier-closure-20261220/Parity.md)

**Statement, prior art and proofs**  [01](../frontier-second-pass-20261220/index.html#e01) · [Priority](../frontier-second-pass-20261220/index.html#ePriority) · [Indexes](../frontier-second-pass-20261220/index.html#eIndexes) · [01 source pointers](../frontier-second-pass-20261220/index.html#p01)

- **Novelty 8** — The interior tangent survives the DSBS and largest-box comparisons.
- **Hardness 6** — Symmetrization, scalar convexification and equality require insight but no new entropy toolkit.
- **Domain 8** — Gives a closed family beyond the two-terminal benchmark.
- **Obelisk 7** — Direct test of cost versus joint resolution, no physical model needed.
- **Scoop 6** — Active Rényi and synthesis work, fewer exact parity computations.
- **Supersession 3** — All n and equality cases persist under a later alphabet extension.
- **Wait -4** — A q-ary extension changes the optimization from a scalar to a multi-moment problem.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pS10"></a>

### 4 · S10 · Minimum self-convolution purity of a six-mode spinor

**SOTA-NEW** · Ready · W1 · Submit the covariance remainder and orbit classification · Quantum / JMP

Pure fixed parity on six complex modes, balanced two-copy fermionic splitter, first marginal purity ν₂. With Γ_ab = (i/2)〈[γ_a,γ_b]〉 one has 128ν₂−23 ≥ (3/2)‖Γ‖²_F + (29/48)‖Γ‖⁴_F. Minimum 23/128, one Spin(12) orbit per parity up to phase. The balanced vacuum/full cat represents the even case.

Hoshino–Matsuda–Ashida Eq. 5 gives the objective. Gigena et al. Eqs. 64–65 anticipate the normal form. Use the short identity and equality classification, backed by the independent expansion of all 78 terms. Neither mixed states nor parity-superposed inputs follow. A next-mode normal form may outrun a bare table.

**Direct comparisons**  [Hoshino–Matsuda–Ashida, v1, supplement SII and SIV](https://arxiv.org/html/2610.02075v1) · [Unified MRE, v3, Eq. (96)](https://arxiv.org/html/2607.05343v3) · [Bedulli and Gori, Theorems 2–3 and case (17)](https://www.intlpress.com/site/pub/files/_fulltext/journals/cag/2008/0016/0003/CAG-2008-0016-0003-a005.pdf#page=20) · [Sárosi–Lévay](https://arxiv.org/pdf/1309.4300#page=17) · [Gigena et al., Eqs. 64–65](https://arxiv.org/pdf/2612.02613#page=15)

[Quantum.md](../frontier-closure-20261220/Quantum.md) · [quantum-test.txt](../frontier-closure-20261220/quantum-test.txt)

**Statement, prior art and proofs**  [Spin](../frontier-second-pass-20261220/index.html#eSpin) · [S10 source pointers](../frontier-second-pass-20261220/index.html#pS10)

- **Novelty 7** — The normal form overlaps Gigena et al. The global lower bound, remainder and orbit conclusion remain distinct.
- **Hardness 7** — The orbit normal form, phase reduction and rational Gram certificate work together.
- **Domain 8** — An exact benchmark for two current fermionic resource programs.
- **Obelisk 7** — Sharpens the fermionic comparison theory without revealing the execution model.
- **Scoop 9** — The same state and purity appear in recent preprints, with a December revision.
- **Supersession 6** — Automated SOS in the next dimension could overshadow a finite value but must also prove equality.
- **Wait -4** — The 78-term identity is available, and delaying for another mode hands others a direct finite target.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pB03b"></a>

### 5 · B03b · Minimum stabilizer length for a full logical linear action under a fixed check budget

**AHEAD-OF-CURVE** · Ready · W1 · Publish with the per-k arithmetic condition · Quantum / IEEE TIT

Binary stabilizers with full logical (g,g⁻ᵀ) by site permutation. For k≥7, d≥2, W≥2d, 2ᵏ⁻¹≥d let N=2ᵏ−1, L=2ᵏ⁻¹−1. Put M=⌈d/2⌉NL for 2d≤W<3d and M=dN for W≥3d. If the part of ∣GL(k,2)∣ supported on primes above (W−1)² exceeds M, minimum length at distance ≥d and generator weight ≤W equals M. CSS attains it.

This covers mixed-Pauli competitors, with Y counted once. The criterion must be tested at each k. For d=3,W=10 the large-prime part stays 11,303 from k=11 to 12 as the candidate length crosses it. No bounded-incidence corollary follows. Remove the arithmetic test or classify equality cases next.

**Direct comparisons**  [Koh et al., Table 2](https://arxiv.org/html/2601.20927v1#S3.T2) · [Mao–Sun–Zhang, §5–6](https://arxiv.org/html/2609.16542v1#S5)

[B03bc.md](../frontier-closure-20261220/B03bc.md)

**Statement, prior art and proofs**  [Problems](../frontier-second-pass-20261220/index.html#eProblems) · [B03b source pointers](../frontier-second-pass-20261220/index.html#pB03b)

- **Novelty 9** — The change at three times the distance separates point and line costs even for mixed Pauli checks.
- **Hardness 9** — Prime-power fixed sets, global transitivity and the local cyclic symplectic argument all matter.
- **Domain 8** — Sharp stabilizer lengths with generator constraints extend the finite phantom-code tables.
- **Obelisk 7** — Connects implementable permutations to exact physical cost.
- **Scoop 8** — The same logical groups occur in several recent classification programs.
- **Supersession 3** — Removing the nonmonotone arithmetic test could extend the regime while preserving both eventual costs.
- **Wait -4** — The mixed-Pauli reduction has now had a separate read. Removing the prime test is a distinct upgrade.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pS2"></a>

### 6 · S2 · NPT optimal references from two classical copies

**AHEAD-OF-CURVE** · Needs Audit Closure · W1 · Correct the proof text and release the two-copy theorem · Quantum / PRX Quantum

In the stated classical bit–qutrit example every unrestricted optimal joint reference for two copies is NPT for 0<α<½. In the cubed-affinity instance the PPT optimum lies in [25/144,3/16), with joint optimum 3/16 and product value (5/12)².

Remove the extra 2 in the A²B² term and apply the optimizer classification across all degenerate eigenbases. Apply the separate corrections to the product-reference proof and source table. NPT is a statement about every optimizer. A single universal witness and an exact PPT value are stronger claims. Obtain a matching analytic PPT dual before asserting either endpoint is sharp.

**Direct comparisons**  [Primary proof, §3.2](https://arxiv.org/html/2604.14055v2#S3.SS2) · [Massey, §3.1, Theorem 3.2](https://arxiv.org/pdf/0712.2246#page=7) · [Schmitt et al., §4.2](https://arxiv.org/html/2609.05225v2#S4) · [Yang and Gour](https://arxiv.org/abs/2612.06433)

[Quantum.md](../frontier-closure-20261220/Quantum.md)

**Statement, prior art and proofs**  [NPT](../frontier-second-pass-20261220/index.html#eNPT) · [M12](../frontier-second-pass-20261220/index.html#eM12) · [Integrity](../frontier-second-pass-20261220/index.html#eIntegrity) · [S2 source pointers](../frontier-second-pass-20261220/index.html#pS2)

- **Novelty 9** — All optima exit PPT on the entire open half-interval, stronger than one nonproduct improvement.
- **Hardness 8** — Equality throughout two norm inequalities and a basis-independent compression are essential.
- **Domain 8** — Direct challenge to classical intuition for optimized Rényi quantities.
- **Obelisk 8** — Composition can require quantum resources invisible on each single record.
- **Scoop 7** — Active additivity and optimizer work plus tiny alphabets make examples discoverable.
- **Supersession 3** — A larger example or a better gap cannot erase the all-optimizer claim.
- **Wait -4** — The PPT optimum and replacement inequality can be pursued independently.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pB03c"></a>

### 7 · B03c · Uniqueness of the optimal length-15 CSS permutation code at distance four

**SOTA-NEW** · Ready · W1 · Publish the orbit certificate with B03b · Quantum

For binary CSS row spaces on 15 qubits with k=3 and d≥4 there is exactly one pair up to permutations and global X/Z exchange implementing every ordered logical CNOT. The two final orbits have sizes 56 and 168 and image orders 168 and 7 respectively.

Koh et al. Table 2 already has the length. The independent enumeration reduces 6,336 cases to 224 survivors. Publish the orbit certificate and a matched failure beside the group argument. Extension beyond CSS requires a new reduction.

**Direct comparisons**  [Koh et al., Table 2](https://arxiv.org/html/2601.20927v1#S3.T2) · [Mao–Sun–Zhang, §5–6](https://arxiv.org/html/2609.16542v1#S5)

[B03bc.md](../frontier-closure-20261220/B03bc.md) · [stdout.txt](../frontier-closure-20261220/B03c_run/stdout.txt)

**Statement, prior art and proofs**  [Problems](../frontier-second-pass-20261220/index.html#eProblems) · [B03c source pointers](../frontier-second-pass-20261220/index.html#pB03c)

- **Novelty 8** — Koh gives length 15 while the orbit census isolates exactly one full-action class.
- **Hardness 8** — The lift forces an order-seven action before finite module and equivalence enumeration.
- **Domain 8** — A concrete optimal code and matched counterexample give code designers usable tests.
- **Obelisk 7** — The control isolates hidden logical action at fixed code parameters.
- **Scoop 7** — A small extremal table attracts immediate enumeration.
- **Supersession 3** — A longer table should retain a correct full classification at length 15.
- **Wait -4** — Publish the enumerator and both logical images alongside the proof.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p11"></a>

### 8 · 11 · Exact reversible memory for sharp quantum tests and constrained releases

**HIGH-VALUE JOIN** · Needs Audit Closure · W3 · Lead the foundational paper with the dynamic memory law · Quantum / IEEE TIT, ITCS stretch

For all input states, a finite family of sharp tests, total quantum commands and one final test after any word of length ≤T, assume all pulled-back tests remain projections. Form the nested algebras generated by the remaining tests. Start at one copy of each simple block and take componentwise maxima of the multiplicities induced by each command and by inclusion at each shorter horizon. The final dimension-weighted sum is the exact minimum for one stationary unitary per command. For deterministic incidence releases with every selector allowed, T≥1 and r≥2 symbols, D=min(χ,r)+2^(T+1)τᵣ.

The static algebra and deterministic quotient have close antecedents. The dynamic multiplicities, compatible extension of the same maps, and optimization over releases carry the synthesis. Full-selector graph proof, restricted menus, bounded-error lower bound, and independent products are separate checks. General channels can destroy sharpness. Referee priority is comparison with finite dilation and reversible automata literature. Preserve guarded partial actions as a separate model unless refusal is observed and explicitly totalized.

**Direct comparisons**  [Witsenhausen, 1976](https://doi.org/10.1109/TIT.1976.1055607) · [Nayak, Theorem 2.3](https://arxiv.org/pdf/quant-ph/9904093#page=2) · [Bluhm–Rauber–Wolf](https://arxiv.org/abs/1708.04898)

[Quantum.md](Quantum.md) · [QuantumReview.md](logic/QuantumReview.md) · [Memory.md](Memory.md) · [GraphReview.md](tripod/GraphReview.md) · [Foundations.md](logic/Foundations.md)

**Statement, prior art and proofs**  [11](../frontier-second-pass-20261220/index.html#e11) · [Emergence](../frontier-second-pass-20261220/index.html#eEmergence) · [Delta](../frontier-second-pass-20261220/index.html#eDelta) · [11 source pointers](../frontier-second-pass-20261220/index.html#p11)

- **Novelty 8** — The sharp-future multiplicities and the deletion-number formula join known static compression with finite reversible growth. Priority needs a dedicated check.
- **Hardness 7** — The hard points are overlapping Kraus ranges and extending one stationary intertwiner. The graph proof is shorter.
- **Domain 8** — Exact simulator dimension, zero-error coding and reversible automata have compatible testable benchmarks here.
- **Obelisk 10** — This measures the physical cost of an authorized observable under reusable commands and exposes the core interface.
- **Scoop 5** — Static compression and automata are established. The constrained release objective had less direct overlap in the targeted search.
- **Supersession 4** — A general dilation theorem could subsume the recurrence. The finite sharp example and palette optimum give independent tests.
- **Wait +2** — Take one short external proof and priority review and unify the results before exposing the central mechanism.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p16"></a>

### 9 · 16 · Even Clifford heat contraction and projection bounds · X01 fails

**SOTA-NEW** · Broken Extension · W1 · Release M03 endpoints separately · CMP / JFA

In the even complex Clifford algebra on 2n Majoranas with full normalized Fock trace, heat u^N is sharply contractive from 2 to q=3,4 at u=(q−1)^(−1/4). For orthonormal frames of ranks r,s, ∑ⱼ‖E*γⱼF‖²HS≤min(2rs,rs+r+s). The projection bound S≤R log₂ R holds for R≤8 or R/2ⁿ≥1/8 in the stated parity model.

Carlen–Lieb’s full-algebra threshold uses a missing degree-one witness. The even endpoints and rectangular estimate survive separately. Attach the eight-mode computation where invoked. Nine-mode entropy loses 240 of 283 multiplier lists after both corrections. Separate successful nine-mode projection work, the directed-cycle upper bound and the 18-write machine.

**Direct comparisons**  [Carlen–Lieb, pp. 2 and 10–12](https://arxiv.org/pdf/hep-th/9209053#page=11) · [Gross, Clifford–Dirichlet form](https://doi.org/10.1215/S0012-7094-75-04237-4) · [Quantum KKL, §6.1](https://arxiv.org/html/2609.21900v2#S6.SS1) · [Hastings–O’Donnell, pp. 19–20](https://arxiv.org/pdf/2110.10701#page=20)

[Integrity.md](../frontier-second-pass-20261220/notes/Integrity.md)

**Statement, prior art and proofs**  [16a](../frontier-second-pass-20261220/index.html#e16a) · [16b](../frontier-second-pass-20261220/index.html#e16b) · [Integrity](../frontier-second-pass-20261220/index.html#eIntegrity) · [Delta](../frontier-second-pass-20261220/index.html#eDelta) · [16 source pointers](../frontier-second-pass-20261220/index.html#p16)

- **Novelty 8** — Sharp complex endpoints and rectangular overlaps survive known fermionic inequalities.
- **Hardness 9** — Noncommuting interaction bounds and dimension-free interpolation are the hard steps.
- **Domain 8** — Noncommutative analysis and quantum Boolean functions share the question.
- **Obelisk 9** — Feeds the common memory constant directly.
- **Scoop 6** — Several groups work on fermionic hypercontractivity, a narrower field than Bell learning.
- **Supersession 4** — A full logarithmic Sobolev law could absorb the endpoints, not the independent overlap bound.
- **Wait -3** — The independent endpoints survive. Exclude the nine-mode entropy certificate with 240 failed lists.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p04"></a>

### 10 · 04 · Extremal Fisher ratios for a rank-two commutator resolvent

**AHEAD-OF-CURVE** · Needs Audit Closure · W1 · Release dimension-free transition, attach audited finite appendix · SIMAX

Finite Hermitian G with diameter ≤η, orthonormal u,v, T=uu*−vv*, P=T², X=(I+i ad_G)⁻¹T, S=Tr X², J=Tr(PX). The suprema of 4‖X‖²op divided by S² and by S²+J² equal 1+η² through 2√2. For δ=η²−8↓0 the excesses are δ²/384+o(δ²) and δ²/784+o(δ²) respectively.

Equal port allocation and known noise baseline matter. The resolvent model predates these extremal claims. Inspect the weak block before and after rotation separately. F₄(3)=F₃(3) is a finite full-pair supplement with a recovered archive, without an all-dimension stabilization theorem. The missing result is uniform rank-three reduction above threshold.

**Direct comparisons**  [Primary preprint, eqs. (11) and (13)](https://arxiv.org/pdf/quant-ph/9901063#page=7) · [Tegmark–Taylor–Heavens, primary preprint](https://arxiv.org/pdf/astro-ph/9603021#page=6) · [Beckermann–Townsend, Theorem 2.1](https://arxiv.org/pdf/1609.09494#page=4) · [Simoncini, Theorem 4.2](https://arxiv.org/pdf/2612.11079#page=26)

[Integrity.md](../frontier-second-pass-20261220/notes/Integrity.md)

**Statement, prior art and proofs**  [04](../frontier-second-pass-20261220/index.html#e04) · [Integrity](../frontier-second-pass-20261220/index.html#eIntegrity) · [04 source pointers](../frontier-second-pass-20261220/index.html#p04)

- **Novelty 9** — Same threshold and distinct 1/384 and 1/784 onsets for two all-dimension extrema.
- **Hardness 9** — Uniform control of near optimizers across spectral measures is the bottleneck.
- **Domain 7** — The matrix extremum has a precise calibrated statistical interpretation with limited physical scope.
- **Obelisk 10** — Prices the loss between two acquisition protocols at their first divergence.
- **Scoop 4** — The known resolvent is common, this rank-two extremum has low visibility.
- **Supersession 3** — More finite modes cannot replace a uniform onset law.
- **Wait -2** — The full 59-member archive was recovered. Its finite claim need not delay the uniform result.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pB05"></a>

### 11 · B05 · Positive Kramers–Wannier line sums with translations and exponential bond obstruction

**SOTA-NEW** · Needs Audit Closure · W1 · Check the character support and rank constants · CMP / SciPost Physics

**Statement, prior art and proofs**  [Problems](../frontier-second-pass-20261220/index.html#eProblems) · [B05 source pointers](../frontier-second-pass-20261220/index.html#pB05)

- **Novelty 8** — Earlier commutation results leave positive translated sums and the multiplicity boundary unresolved.
- **Hardness 8** — The subgroup and coset classification must survive physical character gaps and the cut-rank estimate.
- **Domain 8** — Tests a precise proposed realization of a noninvertible symmetry.
- **Obelisk 7** — Links operator availability and a spatial implementation resource.
- **Scoop 7** — Recent noninvertible circuit and QCA work makes nearby obstructions plausible.
- **Supersession 4** — Relaxing line multiplicity changes the conclusion, so the specified obstruction remains meaningful.
- **Wait -3** — Include the bond-three control and small lengths before circulating.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pS3"></a>

### 12 · S3 · Charged Majorana moment compression

**SOTA-NEW** · Needs Audit Closure · W1 · Connect to the even heat bound · IEEE TIT / Quantum

**Statement, prior art and proofs**  [16a](../frontier-second-pass-20261220/index.html#e16a) · [Memory](../frontier-second-pass-20261220/index.html#eMemory) · [S3 source pointers](../frontier-second-pass-20261220/index.html#pS3)

- **Novelty 8** — Regularized memory cost and a certified weak-retention gain exceed routine exact compression.
- **Hardness 8** — Moment filtration, common-channel coding and an entropy converse must agree.
- **Domain 8** — Worst-case compression when every flag is charged matters to quantum information.
- **Obelisk 10** — Closest operational test of physical retention in the architecture.
- **Scoop 6** — Single-shot compression and fermionic multipliers are both active.
- **Supersession 4** — An exact unrestricted multiplier would supersede one number while preserving the rate formula.
- **Wait -3** — Attach the stronger 3/2 converse after checking its vectorization, reserve the exact multiplier for follow-up.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pS8"></a>

### 13 · S8 · Finite-order counterexamples to the conditional Sibson chain rule

**SOTA-NEW** · Needs Audit Closure · W1 · Ship the finite-order result with explicit feasible sets · IEEE TIT

**Statement, prior art and proofs**  [01](../frontier-second-pass-20261220/index.html#e01) · [Chain](../frontier-second-pass-20261220/index.html#eChain) · [Integrity](../frontier-second-pass-20261220/index.html#eIntegrity) · [S8 source pointers](../frontier-second-pass-20261220/index.html#pS8)

- **Novelty 8** — The corrected v3 question still fails simultaneously for every class containing the Markov reference.
- **Hardness 5** — The new two-regime short proof below removes much of the original burden.
- **Domain 8** — Resolves a stated information inequality question under common definitions.
- **Obelisk 6** — Shows why a scalar dependence cost cannot simply be added over stages.
- **Scoop 8** — A recent corrected problem statement and tiny alphabets invite parallel counterexamples.
- **Supersession 4** — The unbounded ratio survives finding fewer atoms, endpoint taxonomy is more exposed.
- **Wait -3** — Publish the proved obstruction without waiting for the much wider classification.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p02"></a>

### 14 · 02 · Binary constraint systems with finite unrestricted and Pauli dimensions

**SOTA-NEW** · Needs Audit Closure · W1 · Feature the 4 versus 8 example and rank theorem · Quantum / TQC

Finite binary linear constraint systems with Hermitian involution variables, pairwise commuting inside each equation and signed products. A central-commutator restriction has the signed Pauli minimum. Examples separate dimensions 4 versus 8 and 4 versus no Pauli realization. The explicit indexed family gives unrestricted 64ᵏ and Pauli 128ᵏ for positive integer k.

The resource is minimum operator dimension for exact relations. A dimension gap in a different positivity model does not substitute. Isolate the small systems and the ≤7-equation obstruction from the formal power-family evidence. A uniform rank obstruction replacing the small search would strengthen it.

**Direct comparisons**  [Cleve–Mittal](https://arxiv.org/abs/1209.2729) · [Cleve–Liu–Slofstra](https://arxiv.org/abs/1606.02278) · [Slofstra–Zhang](https://arxiv.org/html/2412.10305) · [Frembs v2, Appendix C](https://arxiv.org/html/2609.16490v2#A3)

**Statement, prior art and proofs**  [02](../frontier-second-pass-20261220/index.html#e02) · [Integrity](../frontier-second-pass-20261220/index.html#eIntegrity) · [02 source pointers](../frontier-second-pass-20261220/index.html#p02)

- **Novelty 8** — Both minima are finite and small, unlike a mere impossibility or power amplification.
- **Hardness 8** — A general lower bound must exclude non-Pauli solutions and handle central commutators.
- **Domain 8** — Targets structural restrictions on perfect game strategies.
- **Obelisk 8** — Makes the resource penalty of the allowed operator class explicit.
- **Scoop 7** — Solution groups and small contextuality searches are active.
- **Supersession 5** — Commuting products are easily displaced by a smaller gadget or better ratio.
- **Wait -2** — Freeze the audited base gadget now, revisit optimal size separately.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pD11"></a>

### 15 · D11 · Minimal predictive state of guarded adjacent transvections at every length

**SOTA-NEW** · Needs Audit Closure · W3 · Lead the execution paper with the endpoint lemma · TCS / Journal of Algebraic Combinatorics

**Direct comparisons**  [Sjöstrand, *Orbits under dual symplectic transvections*](https://doi.org/10.1016/j.laa.2025.02.010) · [Seven, *Orbits of groups generated by transvections*](https://arxiv.org/abs/math/0303098) · [Navas and Nelson, *On symplectic quandles*](https://arxiv.org/abs/math/0703727)

**Statement, prior art and proofs**  [Guard](../frontier-second-pass-20261220/index.html#eGuard) · [Emergence](../frontier-second-pass-20261220/index.html#eEmergence) · [D11 source pointers](../frontier-second-pass-20261220/index.html#pD11)

- **Novelty 7** — A block classification resolves the internal all-length conjecture beyond finite partition refinement.
- **Hardness 8** — Endpoint spanning under an anchored functional is substantially stronger than an orbit-size count.
- **Domain 7** — An explicit minimal quotient links transvection actions and finite-state observation.
- **Obelisk 10** — Gives both a restoring learning procedure and an exact cost under a declared operation.
- **Scoop 4** — Silent failure and named positions define a narrow model.
- **Supersession 4** — A generalization to other guards should preserve this sharp classification.
- **Wait -2** — Review the endpoint induction now and lead the architecture paper without waiting for unrestricted moves.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pS11"></a>

### 16 · S11 · Vector versus operator values on full even Pauli shells

**SOTA-NEW** · Needs Audit Closure · W1 · Split BR12 and correct the sign quantifier · CMP / Quantum

**Statement, prior art and proofs**  [Cube](../frontier-second-pass-20261220/index.html#eCube) · [Forks](../frontier-second-pass-20261220/index.html#eForks) · [S11 source pointers](../frontier-second-pass-20261220/index.html#pS11)

- **Novelty 8** — The normalized theta stays positive while the normalized commutation index vanishes, beyond a bare ratio.
- **Hardness 8** — Fourth moments, a global signing and a higher-shell lift all matter.
- **Domain 8** — A scalable failure of a familiar vector relaxation interests quantum optimization.
- **Obelisk 8** — Exposes the extra cost of representing tests by real operators on one system.
- **Scoop 7** — Recent anticommutation graph work makes alternate constructions plausible.
- **Supersession 5** — A better exponent is accessible, separation at every fixed even weight is durable.
- **Wait -3** — The all-even theorem already stands on its own once the representation and exponent checks close.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pB08"></a>

### 17 · B08 · Low-dimensional informational dominance without conjugate degradability

**SOTA-NEW** · Ready · W1 · Publish the minimal receiver and certificates · Quantum / IEEE TIT

**Statement, prior art and proofs**  [Problems](../frontier-second-pass-20261220/index.html#eProblems) · [B08 source pointers](../frontier-second-pass-20261220/index.html#pB08)

- **Novelty 7** — Hirche has nondegradable examples while the rational qutrit receiver improves the four-dimensional qubit-input example.
- **Hardness 8** — The rank-six variance certificate and separating matrix complement the analytic rigidity argument.
- **Domain 8** — Small channel classifications sharpen single-letterization hypotheses.
- **Obelisk 5** — A useful control for comparing records across channels.
- **Scoop 7** — Domination criteria and new examples appeared in 2026.
- **Supersession 6** — A family of minimal channels could absorb a single instance.
- **Wait -2** — Pair a verified certificate with the output-dimension rigidity argument before claiming priority.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pS5"></a>

### 18 · S5 · Supersaturation above binary symplectic blocking thresholds

**SOTA-NEW** · Needs Audit Closure · W2 · Replace stale range and include exceptions · JCTA / Designs, Codes and Cryptography

**Statement, prior art and proofs**  [09](../frontier-second-pass-20261220/index.html#e09) · [S5 source pointers](../frontier-second-pass-20261220/index.html#pS5)

- **Novelty 8** — Positive-line minima beyond the blocking threshold survive the known zero case.
- **Hardness 8** — Localization, exact edit counts and the low-rank failures require separate machinery.
- **Domain 7** — A natural supersaturation question for finite geometry.
- **Obelisk 6** — Controls the allowed incidence patterns behind operator examples.
- **Scoop 7** — Recent polar-space enumeration and blocking results are close.
- **Supersession 6** — The current manuscript is already behind the internal half-range result.
- **Wait +2** — Merge the stronger half-range now, impose a short stop on the next shell.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pB03d"></a>

### 19 · B03d · Redundancy forced by a logical Singer cycle on a returned check list

**SOTA-NEW** · Needs Audit Closure · W1 · Add the cyclic obstruction to the finite paper · IEEE TIT

**Statement, prior art and proofs**  [Problems](../frontier-second-pass-20261220/index.html#eProblems) · [B03d source pointers](../frontier-second-pass-20261220/index.html#pB03d)

- **Novelty 8** — The invariant concerns a returned indexed presentation beyond abstract code automorphisms.
- **Hardness 7** — Reciprocal Frobenius orbits and the filtration constrain integer permutation characters.
- **Domain 7** — Relevant to symmetric syndrome extraction and repeated check schedules.
- **Obelisk 7** — Measures the cost of returning a chosen representation.
- **Scoop 7** — The Singer-cycle proof behind small optimal codes makes this accessible to the same specialists.
- **Supersession 4** — General abelian actions could absorb this case without erasing its order obstruction.
- **Wait -2** — Check small k separately and state the independent-list return convention explicitly.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p09"></a>

### 20 · 09 · Parity fibres of bipartite equality tables

**SOTA-NEW** · Needs Audit Closure · W1 · Submit switches and rectangles together · EJC / JCTA

Count distinct equality tables for two labelings with at most q labels at one prescribed row and column parity record. For large N×N the last switching scale is N/(ln N−2 ln ln N+c_N+o(1)), c_N=ln 2 for N even and ln 4 for N odd. For min(m,n)≥12q ln(2q), q≥3, the maximizing difference vector has constant bit [q even][m≡n mod 2].

Huq counts unrestricted tables. Parity-conditioned maximizers require uniform suppression of split records, sign control at moving transitions and ties. Promote the rectangular proof with the square switches. The constant 12 is sufficient.

**Direct comparisons**  [Huq, *Compositions of Graphs Revisited*, §3](https://arxiv.org/pdf/0704.3821#page=3) · [East and Vernitski, *Ranks of ideals in inverse semigroups of difunctional binary relations*, §2](https://repository.essex.ac.uk/18764/1/East_Vernitski_Dec_2016.pdf) · [Belmonte et al., *Odd chromatic number of graph classes*, §1](https://onlinelibrary.wiley.com/doi/full/10.1002/jgt.23200)

**Statement, prior art and proofs**  [09](../frontier-second-pass-20261220/index.html#e09) · [09 source pointers](../frontier-second-pass-20261220/index.html#p09)

- **Novelty 8** — The every-switch theorem and parity-dependent final constants exceed unrestricted counting.
- **Hardness 8** — Uniform dominance through a moving saddle and boundary ties are technically substantial.
- **Domain 6** — Specialist enumerators will value sharp constants after motivation is made clear.
- **Obelisk 5** — A concrete finite-record model with little dependence on the physical framework.
- **Scoop 3** — Few direct investigators of capped parity fibres surfaced.
- **Supersession 3** — A sharper residual term preserves both leading constants and the switch theorem.
- **Wait -2** — Check the analytic uniformity and release without the unrelated score-59 search.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pS6"></a>

### 21 · S6 · Tripartite Rényi multi-entropy of fermionic Gaussian states

**SOTA-NEW** · Needs Audit Closure · W1 · Lead with sharp extrema after repair · J. Math. Phys. / Quantum

**Statement, prior art and proofs**  [M12](../frontier-second-pass-20261220/index.html#eM12) · [Integrity](../frontier-second-pass-20261220/index.html#eIntegrity) · [S6 source pointers](../frontier-second-pass-20261220/index.html#pS6)

- **Novelty 6** — The W value is old and the determinant bridge has competition, sharp classes remain.
- **Hardness 8** — Schur reductions and equality over Bogoliubov states carry the technical weight.
- **Domain 8** — Direct connection to current multipartite entanglement questions.
- **Obelisk 6** — Supports the fermionic analysis without determining the architecture.
- **Scoop 9** — A December competing derivation shortens the available lead.
- **Supersession 8** — Additional entropy identities or optimization over wider classes could absorb special cases.
- **Wait -3** — Remove the rediscovery headline and send the checked extrema promptly.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pS13"></a>

### 22 · S13 · Sharp escape length for monitored unitary routing on a hexagon

**SOTA-NEW** · Needs Audit Closure · W1 · Recover the scalarity step in BR06 · J. Math. Phys.

**Statement, prior art and proofs**  [Forks](../frontier-second-pass-20261220/index.html#eForks) · [S13 source pointers](../frontier-second-pass-20261220/index.html#pS13)

- **Novelty 7** — Dark subspaces are old but a sharp 2d+1 uniform finite horizon survives.
- **Hardness 8** — Phase compression and exact kernel stabilization require more than graph reachability.
- **Domain 6** — A specific but scalable quantum-walk detection problem.
- **Obelisk 8** — Shows when a path record can rule out confinement.
- **Scoop 4** — Few papers use the same monitored word model.
- **Supersession 4** — Unequal sizes or other cycles extend rather than remove the equal-site equality example.
- **Wait -2** — The formal source supplies the missing lemma and the independent entropy result need not delay it.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pS15"></a>

### 23 · S15 · Finite-exponent strictness for Sibson variational formulas

**SOTA-NEW** · Needs Audit Closure · W1 · Verify both conventions and pair editorially with M14 · IEEE TIT

**Statement, prior art and proofs**  [Extra](../frontier-second-pass-20261220/index.html#eExtra) · [S15 source pointers](../frontier-second-pass-20261220/index.html#pS15)

- **Novelty 7** — The identity counterexample is known, strictness for all dependent finite sources is stronger.
- **Hardness 6** — Two normalizations and finite-alphabet attainment require clean equality control.
- **Domain 7** — Clarifies a specific recent information-theory variational question.
- **Obelisk 5** — A bridge to common costs with little disclosure risk.
- **Scoop 6** — The v3 revision focuses attention on the same formula.
- **Supersession 5** — A general kernel characterization may absorb the finite comparison.
- **Wait -2** — Separate the universal strictness argument from unverified tensorization and minimax extensions.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pCUT"></a>

### 24 · CUT · Odd-girth trades and simultaneous hidden triangle parities under cut marginals

**SOTA-NEW** · Needs Audit Closure · W1 · Check the uniform family and publish the construction · JCTA / SIAM Discrete Math

**Statement, prior art and proofs**  [Emergence](../frontier-second-pass-20261220/index.html#eEmergence) · [CUT source pointers](../frontier-second-pass-20261220/index.html#pCUT)

- **Novelty 7** — The graph-specific shortest invisible support and simultaneous simple-set construction survive the general trade comparison.
- **Hardness 7** — The proof aligns a support obstruction with independent coset switches and exact projection counts.
- **Domain 7** — Connects combinatorial trades, marginal models and binary designs.
- **Obelisk 8** — An entire vector of independent hidden facts survives identical cut data.
- **Scoop 5** — The underlying techniques are established but the particular measurement family is less crowded.
- **Supersession 5** — Random coding may improve multiplicity and eventually absorb the large-n bound.
- **Wait -2** — Publish the small explicit rank certificate with the uniform extension once checked.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pB09"></a>

### 25 · B09 · CSS check-weight obstructions for transversal diagonal gates

**SOTA-NEW** · Needs Audit Closure · W2 · Prove the physical gate reduction first · Quantum / IEEE TIT

**Statement, prior art and proofs**  [Problems](../frontier-second-pass-20261220/index.html#eProblems) · [B09 source pointers](../frontier-second-pass-20261220/index.html#pB09)

- **Novelty 7** — The proposed contribution is a sharp weight boundary under a specified product condition.
- **Hardness 8** — Moving from a polynomial product identity to physical generators requires control of support and degeneracy.
- **Domain 8** — LDPC implementations of non-Clifford gates need bounded checks.
- **Obelisk 5** — Relevant to available operations but peripheral to reconstruction.
- **Scoop 7** — The 2026 transversal-code constructions give an immediate comparator.
- **Supersession 6** — New realizations can bypass a restricted radical hypothesis.
- **Wait -1** — Keep the support frontier and retire the bound implied by Singleton and Prakash.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pS12"></a>

### 26 · S12 · Fixed classical reports and recoverable pair coherence

**SOTA-NEW** · Needs Audit Closure · W2 · Publish the writer restriction and classical optima · Quantum

**Statement, prior art and proofs**  [Cube](../frontier-second-pass-20261220/index.html#eCube) · [Forks](../frontier-second-pass-20261220/index.html#eForks) · [S12 source pointers](../frontier-second-pass-20261220/index.html#pS12)

- **Novelty 7** — The constrained 13148/78125 ceiling survives, the unrestricted value follows by overlap.
- **Hardness 7** — Flat-affine cosets, dual inequalities and a physical attaining instrument carry the burden.
- **Domain 7** — A specific instrument separation matters more with matched retained dimension.
- **Obelisk 9** — Prices what a public readout can preserve privately.
- **Scoop 6** — Active measurement-disturbance and stabilizer literature, specialized public channel.
- **Supersession 7** — The unconstrained optimum already needs only the report, and the restricted program invites a variable-noise solution.
- **Wait +1** — Add the zero-memory construction and solve a crossover interval or change the observable menu.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p07"></a>

### 27 · 07 · Balanced binary queries over a memoryless symmetric channel

**SOTA-NEW** · Ready · W1 · Lead with all-horizon two-bit sufficiency · IEEE IT Letters / ISIT

Randomized adaptive whole-vector minimax recovery through independent BSC(p) replies, 0<p<½. For two bits, adding x⊕y to coordinate questions never improves any fixed horizon. For three bits and only that extra pair question, risks coincide through five reads. At six the improvement is p(1−2p)(1−p)⁴.

Feedback exponents and unconstrained binary partitions leave this constrained finite decision problem open. The fixed six-read novelty is vulnerable to automated Bellman extension. Preserve the all-horizon two-bit identity. Seek an exact first-use criterion for other linear menus.

**Direct comparisons**  [Burnashev, October 2022, arXiv:2210.06751, Theorem 2, p. 4](https://arxiv.org/pdf/2210.06751#page=4) · [Nitinawarat, Atia and Veeravalli, 2012, revised September 2013, Theorem 2](https://arxiv.org/pdf/1205.0858#page=5)

**Statement, prior art and proofs**  [07](../frontier-second-pass-20261220/index.html#e07) · [07 source pointers](../frontier-second-pass-20261220/index.html#p07)

- **Novelty 7** — A redundant partition changes value under a shared budget after exact two-bit sufficiency.
- **Hardness 6** — The score-state exchange induction is the hard part, the sixth step is finite.
- **Domain 6** — Controlled sensing and feedback coding gain a clean finite-horizon separation.
- **Obelisk 8** — Directly tests compositional failure of a sufficient readout menu.
- **Scoop 4** — Most neighboring work studies exponents or other action sets.
- **Supersession 6** — Exact dynamic programming can quickly find larger finite witnesses.
- **Wait -1** — A structural classification would help but the all-horizon theorem already survives.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p13"></a>

### 28 · 13 · One-round GHZ simulation and reuse of signed pair records

**HIGH-VALUE JOIN** · Needs Audit Closure · W1 · Submit RX04 and RX05 with a corrected spectral lemma · Phys. Rev. A / Quantum

For n≥3 parties with even-parity settings and output XOR ∑ᵢ<ⱼ xᵢxⱼ modulo two, one simultaneous round of raw-setting transmission on a fixed directed graph requires n−2 arrows. At equality the graph is two inward stars allowing a singleton. There are binom(n,2)2ⁿ⁻² labeled choices.

Tessier et al. already have the communication count. Keep the equality structure and separately the six-qubit reuse problem after correcting the spectral step. Entanglement, preservation of an expectation, and preservation of a whole classical record are different resources.

**Direct comparisons**  [Tessier et al., §§III–IV](https://arxiv.org/html/quant-ph/0503047) · [Maudlin, pp. 23–27](https://arxiv.org/pdf/2503.20067#page=23) · [Walck and Lyons](https://arxiv.org/abs/0707.4428)

**Statement, prior art and proofs**  [13](../frontier-second-pass-20261220/index.html#e13) · [13 source pointers](../frontier-second-pass-20261220/index.html#p13)

- **Novelty 7** — The GHZ communication lower bound is known, the preservation tradeoff and exact reuse geometry survive.
- **Hardness 7** — A sharp instrument converse and extremal spanning-star classification are substantive.
- **Domain 6** — Sequential measurement and nonlocality give a recognizable application.
- **Obelisk 8** — Separates preserving an expectation from returning a complete usable record.
- **Scoop 5** — Recent sequential-measurement papers are active under different input promises.
- **Supersession 5** — A channel tradeoff could subsume the six-qubit case but the exact graph classification endures.
- **Wait -1** — Lead with the two notions of reuse while the distinction is clear.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pS9"></a>

### 29 · S9 · Pauli omissions and uniqueness among pure versus mixed states

**HIGH-VALUE JOIN** · Needs Audit Closure · W1 · Submit the block-Walsh obstruction after corrections · Phys. Rev. A

**Statement, prior art and proofs**  [Bell](../frontier-second-pass-20261220/index.html#eBell) · [S9 source pointers](../frontier-second-pass-20261220/index.html#pS9)

- **Novelty 6** — The half-dimension test is short, structured noncommuting omissions are more interesting.
- **Hardness 6** — Inertia and blockwise Fourier analysis do the substantial work.
- **Domain 7** — Pure-state tomography cares about exact measurement savings.
- **Obelisk 7** — Connects incomplete record sets directly to ambiguity.
- **Scoop 6** — New classification work makes the finite Pauli regime moderately competitive.
- **Supersession 6** — Larger logical blocks invite an immediate extension.
- **Wait -1** — The global separation question may take much longer than the useful partial theorem.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pSIDE"></a>

### 30 · SIDE · Minimum classical label information for binary pure-state discrimination

**SOTA-NEW** · Needs Audit Closure · W2 · Prove the ensemble extension or join program 04 · Physical Review A / IEEE TIT

**Statement, prior art and proofs**  [Delta](../frontier-second-pass-20261220/index.html#eDelta) · [SIDE source pointers](../frontier-second-pass-20261220/index.html#pSIDE)

- **Novelty 6** — The constrained classical-information budget distinguishes the formula from free side information.
- **Hardness 5** — The conditional Helstrom expression reduces the optimization to one scalar convexity argument.
- **Domain 7** — Quantum statistical decision theory benefits from an explicit information–contrast frontier.
- **Obelisk 9** — Prices the extra information needed after a specified memory is retained.
- **Scoop 6** — The surrounding side-information literature is active.
- **Supersession 7** — A general ensemble convexification could make it an immediate binary example.
- **Wait 0** — A biased-prior or noncommuting mixed-pair extension would help prevent a short-lived isolated note.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pS7"></a>

### 31 · S7 · Distance from a pair of damped reflections to common three-state gates

**SOTA-NEW** · Needs Audit Closure · W2 · Join the trace frontier to the robust point · Linear Algebra Appl. / Quantum

**Statement, prior art and proofs**  [Memory](../frontier-second-pass-20261220/index.html#eMemory) · [S7 source pointers](../frontier-second-pass-20261220/index.html#pS7)

- **Novelty 7** — Simultaneous stochastic realization and one sharp robust radius outlive preparation-only comparisons.
- **Hardness 7** — The quotient Gram inequality and parametric admissibility require real work.
- **Domain 6** — A precise small dimension witness, presently tied to one gate pair.
- **Obelisk 9** — One shared memory is the operational restriction under test.
- **Scoop 4** — Active contextuality work seldom optimizes this fixed pair.
- **Supersession 7** — A solver can fit neighboring active sets once the radical is published.
- **Wait +2** — Try first to extend the explicit three-quarter model to an interval.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p12"></a>

### 32 · 12 · Identifiability under a calibrated mask and constrained scalar sensing

**SOTA-NEW** · Needs Audit Closure · W2 · Separate D29 as an inverse-problems paper · Inverse Problems

Five coordinates, one anonymous positive ray per pair versus one per triple. With active shares ≥a, independent receiver condition caps K and calibrated mask diag(1−c,1,1,1,1), the best maximum aligned signed angle over passive and active transcripts is Θ(ca/K) for 0<a≤1/32, 0<c≤1/2 and K≥14.

Six pair rays and four triple rays are stationary. This supplies a lower bound, with a matched collision and stretch for the upper bound. Do not import the eight-read noise floor or equal-half rigidity from different protocols. The right upgrade is minimax mask design.

**Direct comparisons**  [Bronski–DeVille–Ferguson](https://arxiv.org/pdf/1508.01507) · [Garfinkle–Hillar, Theorem 1](https://arxiv.org/pdf/1606.06997#page=2) · [Cao et al., §§4.4 and O](https://arxiv.org/html/2612.07642v1) · [Gao et al., §2](https://arxiv.org/pdf/1608.06117#page=4)

**Statement, prior art and proofs**  [12-15](../frontier-second-pass-20261220/index.html#e12-15) · [12 source pointers](../frontier-second-pass-20261220/index.html#p12)

- **Novelty 7** — Paired active and passive conditioning rates survive general dictionary identifiability.
- **Hardness 7** — The constructions must match both the conditioning loss and the intervention scale.
- **Domain 6** — A controlled inverse problem of plausible interest with demanding calibration premises.
- **Obelisk 8** — Distinguishes physical availability of probes from algebraic recovery.
- **Scoop 4** — Sparse coding is active but few identical intervention models appeared.
- **Supersession 5** — A more tolerant perturbation protocol could absorb a calibrated-only result.
- **Wait +1** — One calibration-drift lemma has higher value than appending unrelated cap or fold tests.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pD10"></a>

### 33 · D10 · Minimum reversible carrier at arbitrary finite forecast depth

**SOTA-NEW** · Ready · W3 · Fold into 11 as the commuting proof · same submission

Finite total deterministic system, all initial states, fixed final deterministic report, all words through T. Compute equality of future rows at remaining depth j. Sum incoming multiplicities per destination and take the maximum over commands and forgetting one layer. Start with one per depth-T class. The terminal sum is the exact permutation and unitary dimension.

This generalization already exists in Growth. The three-state searches and reset examples are controls. It is the commutative case of 11. Use it as a proof and pedagogical entry, with no separate priority claim for the recurrence within this study.

[Growth.md](../Five-01a289a3/Derivations/Growth.md) · [Memory.md](Memory.md)

**Statement, prior art and proofs**  [Emergence](../frontier-second-pass-20261220/index.html#eEmergence) · [D10 source pointers](../frontier-second-pass-20261220/index.html#pD10)

- **Novelty 6** — The new quantifier is all depths for a particular labelled machine.
- **Hardness 6** — The obstruction needs orthogonal histories and a matching closed realization.
- **Domain 6** — Small reversible-transduction example with exact memory cost.
- **Obelisk 8** — Separates prediction from closed reversible execution.
- **Scoop 4** — A named four-label machine is an unlikely independent target.
- **Supersession 10** — The all-total-command argument and a sharp quantum extension already subsume a finite reset-only presentation.
- **Wait +3** — A separate finite paper would duplicate the general statement in 11.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pD71"></a>

### 34 · D71 · Finite-horizon observational quotient of a synchronizing erasure ladder

**SOTA-NEW** · Ready · W3 · Pair with latency and equal-weight controls · TCS / Journal of Cellular Automata

**Statement, prior art and proofs**  [Emergence](../frontier-second-pass-20261220/index.html#eEmergence) · [D71 source pointers](../frontier-second-pass-20261220/index.html#pD71)

- **Novelty 6** — Exact remaining information depends on the erasure coordinates and observation horizon.
- **Hardness 7** — Proving birth and extinction times requires following two coupled carries.
- **Domain 6** — An interpretable cellular automaton example for delay-sensitive recovery.
- **Obelisk 8** — Shows equal retained totals may miss when a failure is detectable.
- **Scoop 4** — The collision rules are specific to this ladder.
- **Supersession 5** — A broader clock model may make this an example.
- **Wait -1** — Use the closed formula in the execution paper.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pB10"></a>

### 35 · B10 · Subset Hadamard gates under full permutation CNOT symmetry

**HIGH-VALUE JOIN** · Needs Audit Closure · W2 · Combine the exceptional case and gate obstruction · Physical Review A

**Statement, prior art and proofs**  [Problems](../frontier-second-pass-20261220/index.html#eProblems) · [B10 source pointers](../frontier-second-pass-20261220/index.html#pB10)

- **Novelty 6** — Koh already restricts the induced group, leaving exact gates and the small exception.
- **Hardness 7** — A pure-Y invariant replaces part of a full classification.
- **Domain 7** — Directly addresses limits on which Clifford operations are free.
- **Obelisk 5** — A secondary application of restricted access.
- **Scoop 6** — The same classification already narrows the cases.
- **Supersession 6** — The gate statement may become a corollary of a stronger symmetry theorem.
- **Wait -1** — Use a short supplement with explicit logical conventions.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p06"></a>

### 36 · 06 · Delayed anticommutation under one unitary shift

**HIGH-VALUE JOIN** · Needs Audit Closure · W3 · Unify the noisy bound with memory · J. Operator Theory / Quantum

For a Hermitian involution A and unitary T on nonzero finite complex space, Aⱼ=TʲAT⁻ʲ. If A commutes at lags 1 through n−1 and anticommutes at n, the generated unital algebra contains M_(2ⁿ)(ℂ). Thus 2ⁿ divides dimension. No longer-lag signs are assumed.

A complete commutation matrix would permit standard Clifford rank arguments. The local lag hypothesis is the delta. An exact retained sharp algebra containing this factor already costs a multiple of 2ⁿ in faithful dimension. A stable noisy divisibility substitute is harder.

**Direct comparisons**  [Price, J. Operator Theory 39 (1998), pp. 179–182, Theorems 2.4–2.6](https://jot.theta.ro/jot/archive/1998-039-001/1998-039-001-010.pdf#page=4) · [Chao, Reichardt, Sutherland and Vidick, ITCS 2017, Theorem 3.8](https://arxiv.org/pdf/1701.01062#page=10) · [Gao, 2014, revised December 2015, Theorem 1](https://arxiv.org/pdf/1410.5688#page=3)

**Statement, prior art and proofs**  [06](../frontier-second-pass-20261220/index.html#e06) · [Memory](../frontier-second-pass-20261220/index.html#eMemory) · [06 source pointers](../frontier-second-pass-20261220/index.html#p06)

- **Novelty 6** — The missing long-lag signs and tracial variant survive the binary-shift comparison.
- **Hardness 5** — The exact proof is triangular, the conditional decoding estimate is subtler.
- **Domain 6** — A useful robust witness, with no general state-dependent guarantee.
- **Obelisk 9** — Forces operator dimension from a time-ordered menu.
- **Scoop 4** — Few exact short-lag competitors, substantial adjacent robust testing work.
- **Supersession 7** — A short matrix-unit proof is easy to generalize, the noisy constant may improve.
- **Wait +3** — Derive a sharp error regime or counterfamily and charge the actual retained memory.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pWRITE"></a>

### 37 · WRITE · Minimum writes for full period in a grounded four-symbol feed-forward network

**SOTA-NEW** · Needs Audit Closure · W3 · Add the extremal schedule to the execution paper · TCS

**Statement, prior art and proofs**  [Delta](../frontier-second-pass-20261220/index.html#eDelta) · [WRITE source pointers](../frontier-second-pass-20261220/index.html#pWRITE)

- **Novelty 6** — Temporal rank measures a constrained physical update beyond visible states.
- **Hardness 6** — The finite-difference obstruction and Pascal schedule meet exactly.
- **Domain 5** — Automata relevance turns on the synchronous rule.
- **Obelisk 9** — An explicit resource cost accompanies exact return.
- **Scoop 3** — The grounded alphabet and controller are specialized.
- **Supersession 5** — A general rank theorem could absorb the formula.
- **Wait +1** — Expose the supplied sources and prove the bipartite variant first.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pSCAN"></a>

### 38 · SCAN · Right congruence and shortest witnesses for an iterated pair scanner

**SOTA-NEW** · Needs Audit Closure · W3 · Use as the constructive language example · Theoretical Computer Science

**Statement, prior art and proofs**  [Emergence](../frontier-second-pass-20261220/index.html#eEmergence) · [SCAN source pointers](../frontier-second-pass-20261220/index.html#pSCAN)

- **Novelty 6** — The exact fixed-tail optimum refines an existing worst-case bound.
- **Hardness 6** — A matching backward construction must realize every pending symbol.
- **Domain 5** — A specific formal language limits broad impact.
- **Obelisk 8** — Connects suffix experiments to a minimal observation record.
- **Scoop 4** — Low pressure on this exact pair rule.
- **Supersession 5** — A transducer classification could generalize it quickly.
- **Wait +1** — Check the alignment convention and combine it with D10.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p05"></a>

### 39 · 05 · Signed product recovery with hidden calibration and erasures

**HIGH-VALUE JOIN** · Needs Audit Closure · W3 · Unify with 14 and tomography · Quantum Information and Computation / DCC

On the 28 nonsingular parents of q(u,v)=u·v on binary six-space, seven independent signs identify a coherent calibration. With the specified 28 elementary rows and retained outputs, nine parents are necessary and sufficient for complete production. A universal fixed product under the hidden rule requires eleven factors.

The [28,7,12] code and tetrads are classical. At loss size twelve there are 231 peeling stalls, 63 ambiguous and 168 full-rank. This separates linear decoding from the permitted products. State the rule family and operator phase convention before a higher-rank claim.

**Direct comparisons**  [Lévay, Saniga and Vrana, December 2008](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.78.124022) · [Bergvall, December 2023, Definition 3.6 and following count](https://link.springer.com/article/10.1007/s40879-023-00711-3) · [Chikamai, Moori and Rodrigues, 2014, pp. 241–242](https://hrcak.srce.hr/en/file/193357#page=8) · [Di et al., June 2002, pp. 1571–1572](https://cnls.lanl.gov/~chertkov/Papers/02DPTRU.pdf) · [Schwartz and Vardy, March 2006](https://www.ece.mcmaster.ca/~schwam10/publications/MSjrnl6.pdf)

[Census.md](../Grand-Return-01a28995/Census.md) · [Universal.md](../Grand-Return-01a28995/Universal.md)

**Statement, prior art and proofs**  [05-14](../frontier-second-pass-20261220/index.html#e05-14) · [05 source pointers](../frontier-second-pass-20261220/index.html#p05)

- **Novelty 6** — The seven-bit code and much of the weight bound are classical, the task-dependent obstructions survive.
- **Hardness 7** — Ordered words and the exact distinction between peeling and physical ambiguity matter.
- **Domain 6** — Useful to code and tomography specialists if a reusable theorem replaces a census.
- **Obelisk 10** — Central comparison of inference, production and experimental control.
- **Scoop 4** — The quadric code is studied, the hidden-rule interface is unusual.
- **Supersession 6** — SAT and orbit methods can extend a single 28-row count quickly.
- **Wait +3** — A common information model with 14 gives meaning to each minimum and protects the architecture.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p14"></a>

### 40 · 14 · Unanimous products and order compatibility on split binary quadrics

**HIGH-VALUE JOIN** · Needs Audit Closure · W3 · Prove the signed all-rank classification beside 05 · finite geometry / QIC

For the stipulated split binary quadratic space of dimension 2m the unanimous singular outputs number at most 2(2ᵐ−1). Saturation constrains the two planes and imposes compatibility of local order choices under the specified signed multiplication convention.

Count saturation alone does not reconstruct phases or prove a global order. Carry the full return, orientation and lift assumptions from the linked proof. Combine with 05 and an explicit sign-sensitive experiment.

**Direct comparisons**  [Lévay, Saniga and Vrana, December 2008](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.78.124022) · [Cameron and Liebler, 1982](https://doi.org/10.1016/0024-3795(82) · [De Beule, Hallez and Storme, April 2007 preprint, §1 restatement of the parameter-2 classification](https://backoffice.biblio.ugent.be/download/434878/496217#page=2) · [Gavrilyuk, June 2023, tight sets of hyperbolic quadrics](https://www.sciencedirect.com/science/article/pii/S0195669823000100)

**Statement, prior art and proofs**  [05-14](../frontier-second-pass-20261220/index.html#e05-14) · [14 source pointers](../frontier-second-pass-20261220/index.html#p14)

- **Novelty 6** — Classical line classes cover the unsigned small equality, signed routes still impose extra constraints.
- **Hardness 7** — All-rank six-cycle and orientation arguments are stronger than search counts.
- **Domain 6** — Finite polar spaces have a natural interest in a signed analogue.
- **Obelisk 9** — Provides the consistency law for reconstructing an operator family.
- **Scoop 3** — Direct activity on this orientation rule appears sparse.
- **Supersession 5** — Finite order counts are fragile but the all-rank equivalence resists enumeration.
- **Wait +3** — Publish only once the sign-dependent portion is separated from the spread argument.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p10"></a>

### 41 · 10 · Exact lumping, affine fibre rigidity and depth of interface observations

**HIGH-VALUE JOIN** · Needs Audit Closure · W3 · Build one exact versus approximate paper · Systems & Control Letters

For coordinate laws fᵢ(eᵢ,Ke,z,t) differentiable in their first coordinate on the stated open product domain, Kf constant on a K-fibre makes the diagonal of local derivatives preserve ker K. Thus on each circuit derivatives agree. On a component strictly larger than each of its circuits, with an open product domain, this gives affine dependence with one slope per component, allowed to depend on Ke,z,t.

Exact lumping, distinct-pace observability and uniformization are established techniques. Keep the fibre hypothesis and the separate evolution of z. Compare the exact interface depth with the fixed-time approximation using the same admissible states.

**Direct comparisons**  [Li and Rabitz, 1989, exact lumping](https://doi.org/10.1016/0009-2509(89) · [Rogers and Pitman, 1981, Markov Functions](https://doi.org/10.1214/aop/1176994363)

**Statement, prior art and proofs**  [10](../frontier-second-pass-20261220/index.html#e10) · [10 source pointers](../frontier-second-pass-20261220/index.html#p10)

- **Novelty 5** — The exceptional single-circuit case and the interface equality test survive classical observability.
- **Hardness 5** — Differentiation on a fibre and a Krylov staircase use familiar tools.
- **Domain 5** — Useful in model reduction if accompanied by sharp counterexamples to simpler criteria.
- **Obelisk 10** — Specifies precisely when a visible statistic determines future dynamics.
- **Scoop 3** — Exact structured fibres receive less attention than generic learned representations.
- **Supersession 6** — A matroid restatement and a multi-sector extension follow fairly quickly.
- **Wait +3** — Prove the exact and approximate costs for one common class before revealing the whole architecture.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pJET"></a>

### 42 · JET · A regular four-mode nonoccupation branch of the Clifford commutator equation

**HIGH-VALUE JOIN** · Ready · W3 · Correct the exclusion now and include in the Clifford study · JFA appendix

**Statement, prior art and proofs**  [Delta](../frontier-second-pass-20261220/index.html#eDelta) · [Stationarity](../frontier-second-pass-20261220/index.html#eStationarity) · [JET source pointers](../frontier-second-pass-20261220/index.html#pJET)

- **Novelty 5** — Diagonal quartic dressing defeats the local broad exclusion, with external priority unassigned.
- **Hardness 6** — The exact cancellation uses two resonant states and a varying diagonal term.
- **Domain 5** — Relevant to stationary reductions of fermionic inequalities.
- **Obelisk 9** — It blocks a false route to rigidity.
- **Scoop 3** — This internal claim has limited public exposure.
- **Supersession 6** — A classification of dressed branches would subsume the example.
- **Wait +2** — Retract the incorrect implication now and combine the example with a corrected classification.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p08"></a>

### 43 · 08 · Extremal simplex between the cross-polytope and cube

**SOTA-NEW** · Needs Audit Closure · W2 · Recheck D39 and seek stability · Discrete Comput. Geom.

One fixed list of k vectors in [−1,1]ⁿ with preparation-dependent convex mixtures realizes ±ceⱼ iff cB₁ⁿ⊆conv(vᵢ)⊆B∞ⁿ. At c=1 a list of n+1 exists iff a Hadamard matrix of order n+1 exists. For n=5,k=6 the threshold is 3−4√3/3.

The Hadamard correspondence has close antecedents. Retain the finite equality classification and the stated nine-duality eleven-state result after checking the sign-pattern reduction. Seek a stability gap away from Hadamard orders.

**Direct comparisons**  [Gillis and Glineur, September 2010, Theorem 1](https://arxiv.org/pdf/1009.0880#page=4) · [Nevskii, May 2022, pp. 2–3](https://arxiv.org/pdf/2205.03658#page=3) · [Adams–Zvengrowski study, Expo. Math. 21 (2003), zbMATH 1042.52010](https://zbmath.org/1042.52010)

**Statement, prior art and proofs**  [08](../frontier-second-pass-20261220/index.html#e08) · [08 source pointers](../frontier-second-pass-20261220/index.html#p08)

- **Novelty 6** — The five-dimensional optimum and equality class carry the novelty, Hadamard reduction is elementary.
- **Hardness 7** — The 152-orbit converse and its terminal case need substantial certification.
- **Domain 5** — One sharp nested-polytope constant has limited breadth.
- **Obelisk 7** — Gives exact classical costs for a finite set of contrasts.
- **Scoop 3** — Recent signaling work allows a different convex simulation model.
- **Supersession 8** — Small-dimension searches or general volume inequalities could subsume one number.
- **Wait +3** — Add a stability theorem or family before publishing a single extremum.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p16c"></a>

### 44 · 16c · Directed Hamiltonian four-cycle parity in XOR–AND circuits

**INCREMENTAL** · Upper/Lower Gap · W2 · Hold the upper bound for a matching obstruction or uniform family · Boolean complexity

**Statement, prior art and proofs**  [16b](../frontier-second-pass-20261220/index.html#e16b) · [16c source pointers](../frontier-second-pass-20261220/index.html#p16c)

- **Novelty 4** — One gate better than the manuscript, no optimality.
- **Hardness 6** — The Walsh obstruction and the explicit network require craft.
- **Domain 5** — Circuit specialists will ask for an exact minimum or scalable method.
- **Obelisk 3** — A useful cost example with little architectural dependence.
- **Scoop 6** — December lower-bound activity and automated synthesis make improvements plausible.
- **Supersession 10** — One smaller network instantly makes the headline obsolete.
- **Wait +5** — Require a matching lower bound or a transferable family before submission.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p16t"></a>

### 45 · 16t · First unique recovery in a finite triangle-update machine

**INCREMENTAL** · Needs Audit Closure · Archive · Keep only the verified finite example · appendix

**Statement, prior art and proofs**  [16b](../frontier-second-pass-20261220/index.html#e16b) · [16t source pointers](../frontier-second-pass-20261220/index.html#p16t)

- **Novelty 5** — A sharp horizon for this machine survives standard observer constructions.
- **Hardness 5** — Seven finite exclusion checks and the reduction need reliable interfaces.
- **Domain 2** — The transition rule is too specialized for a general automata audience.
- **Obelisk 7** — Directly calibrates what a logged update can recover.
- **Scoop 1** — Unlikely to be rediscovered independently in this exact form.
- **Supersession 8** — A parametric observability index would subsume the instance.
- **Wait +4** — Prove a formula over graph or update families before pitching a paper.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p03"></a>

### 46 · 03 · Six indefinite quadratic measurements on real four-space

**KNOWN/COLLISION** · Ready · Archive · Use inside sensing unless constrained optimality is proved · appendix

For v=(a,b,c,d) read a²−b²+c²−d²+2(ad+bc) after I,T,U,TU,UT,TUT in temporal order, T(v)=(a,c,b,−d), U(v)=(a,−b,d,c). Let L append differences 1−6, 2−5, 3−4 to the six-vector F. For all real v,w, 3D≤‖L(F(v)−F(w))‖²≤6D where D=‖v−w‖²‖v+w‖², both sharp.

Generalized real phase retrieval already supplies the six-measurement phenomenon. What remains is a restricted finite orbit and the specified metric. Normalize away scale and the problem changes. Require a constrained optimality or robustness theorem for a standalone paper.

**Direct comparisons**  [Wang and Xu, May 2016, arXiv:1605.08034v3, Theorems 2.1 and 5.1(i–ii)](https://arxiv.org/pdf/1605.08034#page=26) · [Peng, Han and Huang, June 2025, abstract](https://arxiv.org/abs/2506.22053) · [Rajaei, December 14 2026, abstract](https://arxiv.org/abs/2612.23443)

**Statement, prior art and proofs**  [03](../frontier-second-pass-20261220/index.html#e03) · [03 source pointers](../frontier-second-pass-20261220/index.html#p03)

- **Novelty 2** — Six measurements exist already and the weighted map is a symmetric square.
- **Hardness 3** — After the alternating form is found the constants follow from Cauchy.
- **Domain 4** — Frame theorists would need a design constraint beyond existence.
- **Obelisk 7** — Specific short measurements test accessible reconstruction.
- **Scoop 2** — The generator alphabet is local and the general problem has prior solutions.
- **Supersession 9** — An isometric change of coordinates already subsumes the apparent quartic phenomenon.
- **Wait +4** — Prove a uniqueness or optimality result over a natural class of meters before release.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pS14"></a>

### 47 · S14 · Full permutation logical groups of strictly self-dual CSS codes

**KNOWN/COLLISION** · Needs Audit Closure · Archive · Archive existence. Reopen only at improved matched distance and length · coding theory

**Direct comparisons**  [Kornstein PDF](https://zenodo.org/records/23762201/files/kornstein-2026-self-dual-codes-full-logical-groups.pdf?download=1) · [Version DOI](https://doi.org/10.5281/zenodo.23762201) · [Koh et al., §VII](https://arxiv.org/html/2609.19250v1#S7)

**Statement, prior art and proofs**  [Priority](../frontier-second-pass-20261220/index.html#ePriority) · [CSS](../frontier-second-pass-20261220/index.html#eCSS) · [Extra](../frontier-second-pass-20261220/index.html#eExtra) · [S14 source pointers](../frontier-second-pass-20261220/index.html#pS14)

- **Novelty 2** — Kornstein Theorem 2 and Corollary 3 cover all four actions and use the same 318-coordinate module.
- **Hardness 7** — Selecting invariant isotropic checks and certifying the quotient remains nontrivial.
- **Domain 6** — A length improvement with weaker distance is useful only as a tradeoff.
- **Obelisk 6** — Symmetry costs inform the implementation model without exposing the architecture.
- **Scoop 1** — The existence priority has already been taken.
- **Supersession 9** — A search optimizing the distance-length frontier can displace the two residual constructions.
- **Wait +4** — Only a fixed-distance saving or certified optimum warrants reopening the submission.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="p15"></a>

### 48 · 15 · Hemispherical transforms, adaptive location and time-lag signs

**KNOWN/COLLISION** · Ready · Archive · Use the two-time example inside 10 · appendix only

A stationary half-circle response retains the constant and weighted odd Fourier modes and kills nonzero even modes. Adaptive binary location cuts on one persistent point halve the search interval. A directed time-lag statistic in the stated moving model can separate signs hidden at equilibrium.

The hemispherical transform and bisection are known. Temporal structure and a persistent point must be declared. Use the hidden-sign pair to show exactly when adding histories refines a quotient.

**Direct comparisons**  [Gautier–Kitamura](https://kitamura.sites.yale.edu/sites/default/files/files/rcbinary_econometrica_mainsection_0.pdf) · [Rubin](https://doi.org/10.2478/s13540-014-0198-9) · [Jiao–Zhu, Theorem 2.3 and citations](https://arxiv.org/html/2608.01721v1#S2.SS1) · [Kamilov et al.](https://bigwww.epfl.ch/publications/kamilov1204.html) · [Levitt–Guţă–Nurdin, Theorem 4](https://arxiv.org/pdf/1612.02681#page=6)

**Statement, prior art and proofs**  [12-15](../frontier-second-pass-20261220/index.html#e12-15) · [15 source pointers](../frontier-second-pass-20261220/index.html#p15)

- **Novelty 2** — Fourier zeros, ordered search and Gaussian precision inversion exhaust most headlines.
- **Hardness 3** — Diagonalization and binary search are routine, the two-tap calibration adds some work.
- **Domain 3** — A further specialist paper requires an unknown-drift identifiability result.
- **Obelisk 7** — A useful example of what changing the observation time reveals.
- **Scoop 2** — Small local examples face low exact competition.
- **Supersession 9** — A general observability theorem readily absorbs the special experiments.
- **Wait +5** — Keep the transparent witness and avoid a standalone priority claim.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pM10"></a>

### 49 · M10 · Preparation contextuality in the full 24-cell model

**KNOWN/COLLISION** · Ready · Archive · Keep the eight-state compression only · appendix

**Statement, prior art and proofs**  [Bell](../frontier-second-pass-20261220/index.html#eBell) · [Integrity](../frontier-second-pass-20261220/index.html#eIntegrity) · [M10 source pointers](../frontier-second-pass-20261220/index.html#pM10)

- **Novelty 1** — An earlier public argument already achieves the threshold.
- **Hardness 3** — Checking the shorter hidden-state model is elementary.
- **Domain 4** — A minimum-cardinality theorem could still matter.
- **Obelisk 4** — Demonstrates resource sensitivity of a finite readout.
- **Scoop 1** — First priority for the threshold is already gone.
- **Supersession 10** — The earlier threshold fully subsumes that headline.
- **Wait +5** — Do not submit this as an answer to the original threshold question.

[Matrix](#matrix) · [Sequence](#roadmap)

<a id="pS4"></a>

### 50 · S4 · Quadratic constraints on identical-copy Bell support

**KNOWN/COLLISION** · Broken Extension · Archive · Withdraw the priority claim · optional formalization note

**Statement, prior art and proofs**  [Rigidity](../frontier-second-pass-20261220/index.html#eRigidity) · [Bell](../frontier-second-pass-20261220/index.html#eBell) · [S4 source pointers](../frontier-second-pass-20261220/index.html#pS4)

- **Novelty 1** — Haug Theorem 1 contains the classification and Boolean structure.
- **Hardness 5** — A nontrivial factorization proof exists already, formal translation remains.
- **Domain 8** — The question matters for efficient learning even though it is answered.
- **Obelisk 7** — Shows how to detect a latent product structure.
- **Scoop 1** — The exact race was already decided at the September posting.
- **Supersession 10** — The earlier paper also addresses robustness.
- **Wait +5** — Correct the two-copy convention, archive or pursue a distinct mixed-state theorem.

[Matrix](#matrix) · [Sequence](#roadmap)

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

[Selected rows](Selections.csv) by wave and archive, 1 = 23, 2 = 32, 3 = 83, A = 29. [Expanded rows](Library.csv), 1 = 21, 2 = 28, 3 = 73, A = 147. An archive decision for a supporting row survives promotion of its parent family. Original caveats and classifications remain in the linked evidence for provenance. The final bucket and current action take precedence. This is a private triage, and no paper was sent.

<div id="explorer"></div>

<a id="roadmap"></a>

## 4. Master publication and unification roadmap

### Wave 1 · Protect the external priority claims

1. **B03a and S1, independently.** For B03a put the exact weight, incidence, class and horizon of the converse in the abstract. Include the phase-free action, scaling proof, conditional Lean theorem type, distance-three obstruction and an explicit list of external inputs. Require an independent reading of the elementary cylinder construction before making that refinement the sole route. For S1 begin with the discard example, prove the packet formula, add the weak side-measurement law, and isolate the one-shot printed error. These papers need no proprietary vocabulary.
2. **01 and S10.** Make the complete support classification the final theorem in 01. In S10 use the short proof as the main text and the independent Gram expansion as a supplement. Correct the normal-form attribution. Avoid waiting for an alphabet extension or next-mode computation.
3. **B03b with B03c and the applicable B03d lemma, then S2.** Include the arithmetic test beside each candidate length, both orbit images and the precise returned-list restriction. Do not extend the CSS census to all stabilizers. S2 needs the identified algebra, product-replacement and bibliography corrections before release. The exact PPT value can follow separately.
4. **Specialist queue.** Give 16 its independent even endpoints and 04 its uniform onset paper. Complete the small proof dependencies for 02 and 09. Use the specific release gates on the remaining cards. The nearest existing methods matter more than a prestige target. No current evidence makes an omnibus general mathematics submission the best first move.

**W1 packages** · [B03a](#pB03a), [S1](#pS1), [01](#p01), [S10](#pS10), [B03b](#pB03b), [S2](#pS2), [B03c](#pB03c), [16](#p16), [04](#p04), [B05](#pB05), [S3](#pS3), [S8](#pS8), [02](#p02), [S11](#pS11), [B08](#pB08), [B03d](#pB03d), [09](#p09), [S6](#pS6), [S13](#pS13), [S15](#pS15), [CUT](#pCUT), [07](#p07), [13](#p13), [S9](#pS9)

### Wave 2 · Upgrades that change the claim

Give each line a falsifiable stopping rule. In B03a pursue either the unrestricted additive lower bound on log length or an explicit family above the predicted curve. In 04 seek a dimension-independent rank-three optimizer reduction. In 16 regenerate the dual multipliers under both corrected inequalities. If this fails, keep the negative receipt. In 16c prioritize a matching unrestricted lower bound or a uniform construction, since a single improved circuit can be superseded immediately. These are follow-ons to the narrower W1 statements where applicable.

For 08 derive quantitative distance from the Hadamard equality configuration before selling another finite threshold. For 12 allow the adversary to optimize the calibration and the experimenter to choose a mask at matched cost. For B09/B10 pin the physical gate hypotheses. For S5 resolve the exceptional symplectic cases. Keep the main theorem and the improvement attempt separately versioned.

**W2 packages** · [S5](#pS5), [B09](#pB09), [S12](#pS12), [SIDE](#pSIDE), [S7](#pS7), [12](#p12), [B10](#pB10), [08](#p08), [16c](#p16c)

### Wave 3 · The architectural paper

**First paper.** Lead with a triangle and a fully specified experiment. Then prove the finite predictive quotient, exact command recurrence, sharp-algebra extension, and the joint optimization of release and memory. Present D11 as the genuinely guarded model. Do not treat a forbidden word as a freely observable failure unless it is part of the specification. Include the loss experiment, constant-command example, noisy serial lower bound and the unsharp counterexample. Send to a quantum information or theoretical computer science audience after a focused dilation and automata comparison.

**Second paper.** Join 05, 06 and 14 by separating a sign inferred from linear constraints, a permitted product constructing it, and an observable phase in a physical realization. Use lag divisibility and the Majorana price as sharp lower bounds. Include access to a reference explicitly. Preserve 10 as the continuous exact-versus-approximate comparison, with 15 as a control.

**Third paper if independently validated.** Put the first-return factorization and operational phase tests together only if one instrument model implements both. Otherwise the trace classification is a short probability and quantum dynamics paper. The categorical quotient counterexample should precede any proposed general duality.

**W3 packages** · [11](#p11), [D11](#pD11), [D10](#pD10), [D71](#pD71), [06](#p06), [WRITE](#pWRITE), [SCAN](#pSCAN), [05](#p05), [14](#p14), [10](#p10), [JET](#pJET)

### Archive and internal use

**Standalone submissions to drop** · [16t](#p16t), [03](#p03), [S14](#pS14), [15](#p15), [M10](#pM10), [S4](#pS4). Keep negative results and finite checks accessible. Reopen an item only when its changed hypothesis, matched comparison, or broader theorem is written down. A number appearing in multiple packages is not multiple independent evidence.

<a id="receipt"></a>

### Verification receipt

[Claim-by-claim proof status](Evidence.md) · [Reproduction instructions](Reproduce.md) · [Primary review of the top seven](../frontier-closure-20261220/index.html)

- **Input continuity.** [Fresh source checks](sources.log) recompute all 167 selected hashes against the preceding audit. There are 166 matching historical comparisons. H12 has three secondary matches and no original hash. All 33 TeX Git identifiers match. The 59-member Fisher archive passes CRC. [B03a manifest](inputs.log) · [Closure manifest](closure.log) · [Recheck script](verify_sources.py). The source study’s ten categories and twenty adjacent lists, venue screens, public indexes and unresolved access are detailed in [coverage](../frontier-second-pass-20261220/index.html#eCoverage) and [proceedings](../frontier-second-pass-20261220/index.html#eIndexes). The first STOC, FOCS, QIP, ITCS and COLT program screen counted 854 entries. The later ISIT and SODA screens covered 569 and 243 research records respectively. No exclusivity follows from a failed search.
- **Final time boundary.** The ten-category [submitted-date query](close/recency.log) from 18 December 21:44 to 20 December 21:44 UTC returned [zero publicly indexed records](close/now.xml), with [341 in the previous interval](close/control.xml). The late-day release and inaccessible, private or unindexed manuscripts cannot be cleared by that result. Google Scholar blocked direct requests and MathSciNet required an institutional login. The [earlier index audit](../frontier-second-pass-20261220/notes/Indexes.md) and [later closure](../frontier-closure-20261220/Integrity.md) document alternate primary sources and zbMATH work.
- **Archives.** The [14 Git packet records](../frontier-closure-20261220/PacketReceipt.csv) account for 17,201 member occurrences. The seven retained recovery binaries were rehashed here. Seven earlier objects have their original validation receipts. The October 13 completed OPEN-ITEMS.md and handoff REMAINING-SCOPE.md and JSON remain unlocated as original bytes. The recovered 166-turn dialogue is secondary evidence. An additional [loose-file search](loose.log) in the worktree, Documents and Downloads found no matching filenames. [Archive and historical Lean evidence](../frontier-closure-20261220/Integrity.md).
- **Lean history.** The 469,333-byte revision checks after documented proof-script repair and split into 208 and 186 entries. The 633,921-byte revision contains false mask claims. [Checked counterexamples](../frontier-closure-20261220/Counter.lean) use 288 and 544. [Semantic bridge](../frontier-closure-20261220/Equivalence.lean) recovers the historical lookup optimum, separately checked on 11,520 keys. This does not validate the false lemmas. The old exact hashes of AdjointSewing.lean and MomentumZeroFullTest.lean remain absent. The [diagnostic history](../frontier-second-pass-20261220/Proofs.csv) distinguishes direct passes, repairs, and successors.
- **New verification.** [24-module Lean 4.36 replay](Lean.log) with [script](recheck/verify.sh) compiled local sources, replayed Result, and passed export checking through default, paranoid and Nanoda checks. [Future-row audit](logic/proof.log) and [fresh replay](logic/kernel.log) cover 39 named theorems. [Graph optimization](frontier/Graph.md) has its own [Lean source](frontier/Graph.lean) and [axiom report](frontier/Graph.log). [Graph replay](frontier/kernel.log) confirms the optimized subset and incidence lemmas. Independent review here means separate derivation within this audit. There has been no external referee report. The reversible dimension proof, the general quantum recurrence, return laws, cylinder reduction and D≥4 converse remain written mathematics. Machine verification of a conditional implication does not discharge its inputs.
- **Reproduction.** Run the scripts in the [local instructions](Reproduce.md). The offline reader is [index.html](index.html). [Reader test](html.log) · [Numerical validation](checks.log) · [Digests](SHA256SUMS). The linked earlier registers and local source paths must remain available for the evidence links. This private report contains no submission or external communication.
