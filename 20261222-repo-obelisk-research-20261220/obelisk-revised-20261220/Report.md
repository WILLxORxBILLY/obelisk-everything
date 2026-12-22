# Obelisk · What survives

Private research decision report · 20 December 2026 · Supersedes the release order in the prior audits

[Rankings](#matrix) · [Proofs and scores](#dossiers) · [Sleepers and failures](#sleepers) · [Sequence](#roadmap) · [All source rows](#library) · [Verification](#receipt)

<a id="matrix"></a>

## 1. Executive portfolio matrix

**First release B03a and S1 independently. Prepare 01 in parallel.** B03a answers a published existence question and establishes a separation from ordinary hypergraph products. S1 refutes a specific conjecture with a two-qubit example. The noisy parity paper has the most complete combination of an all-parameter formula, transition and equality analysis among the original sixteen. Their settings are intelligible without publishing the internal architecture.

**The architectural anchor is 11, now paired with the binary detector and entropy results.** If a reversible machine must provide a bit after any allowed word of at most twenty commands, one six-preparation example requires 2,097,154 perfectly distinguishable states. Permitting three symbols reduces the optimum to three states. This is a difference of twenty bits of persistent storage for a one-bit increase in the width of the output. A theorem for every finite graph explains it. A second theorem computes the exact quantum cost even for incompatible sharp tests. The new proofs are [the release law](Memory.md), [the quantum law](Quantum.md) and [an independent proof with asymptotic classification](logic/QuantumReview.md). Their priority deserves dedicated comparison. They have a different evidence status from the verified Lean quotient.

**Three distinct decisions.** For a short high-confidence submission choose S1. For the strongest external research package choose B03a. For the theory that explains why different Obelisk costs disagree choose 11 with F01–F07, D10, D11 and the release experiments. The rankings weight the defensibility of the precise result, external impact, urgency and reuse. They are editorial judgments, not acceptance probabilities or an arithmetic mean.

[Matrix with seven rationales per row](Matrix.csv) · [167 decisions](Selections.csv) · [269 library entries](Library.csv) · [Original evidence](../obelisk-results-20261220/index.html) · [Detailed mathematical and bibliographic exhibits](../frontier-second-pass-20261220/index.html)

N = novelty, H = proof difficulty, D = external importance, O = importance to Obelisk. A = risk of being scooped before release. B = risk of being superseded in the next 3–18 months even if first. Higher A and B mean more danger. Wait runs from −5 for strongest priority pressure to +5 for strongest case to hold. See the individual score reasons below. W1 includes priority packages with named corrections still required. A in the action column means archive.

|Rank|Program and mathematical claim|Verdict|N|H|D|O|A|B|Wait|Proof|Action and venue ceiling|
|--:|:--|:--|--:|--:|--:|--:|--:|--:|--:|:--|:--|
| 1 | [B03a · Permutation CNOTs with near-linear distance and a sharp ordinary HGP frontier](#pB03a) | AHEAD-OF-CURVE | 9 | 9 | 9 | 7 | 9 | 4 | -5 | Ready | Publish the separation with the two hypotheses disclosed · Quantum / IEEE TIT |
| 2 | [S1 · Quantum channel resolvability with a discarded or measured subsystem](#pS1) | AHEAD-OF-CURVE | 9 | 6 | 9 | 8 | 8 | 4 | -5 | Ready | Lead with Conj. 33 and the side law · IEEE TIT / Quantum |
| 3 | [01 · Wyner common information of noisy n-bit parity](#p01) | SOTA-NEW | 8 | 6 | 8 | 7 | 6 | 3 | -4 | Ready | Release the all-n law · IEEE TIT |
| 4 | [S10 · Minimum self-convolution purity of a six-mode spinor](#pS10) | SOTA-NEW | 7 | 7 | 8 | 7 | 9 | 6 | -4 | Ready | Submit the covariance remainder and orbit classification · Quantum / JMP |
| 5 | [B03b · Minimum stabilizer length for a full logical linear action under a fixed check budget](#pB03b) | AHEAD-OF-CURVE | 9 | 9 | 8 | 7 | 8 | 3 | -4 | Ready | Publish with the per-k arithmetic condition · Quantum / IEEE TIT |
| 6 | [S2 · NPT optimal references from two classical copies](#pS2) | AHEAD-OF-CURVE | 9 | 8 | 8 | 8 | 7 | 3 | -4 | Needs Audit Closure | Correct the proof text and release the two-copy theorem · Quantum / PRX Quantum |
| 7 | [B03c · Uniqueness of the optimal length-15 CSS permutation code at distance four](#pB03c) | SOTA-NEW | 8 | 8 | 8 | 7 | 7 | 3 | -4 | Ready | Publish the orbit certificate with B03b · Quantum |
| 8 | [11 · Exact reversible memory for sharp quantum tests and constrained releases](#p11) | HIGH-VALUE JOIN | 8 | 7 | 8 | 10 | 5 | 4 | 2 | Needs Audit Closure | Anchor the foundations paper with F02 and D11 · Quantum / IEEE TIT |
| 9 | [F08 · Exact AND costs of compressing two intersecting binary subspaces](#pF08) | HIGH-VALUE JOIN | 7 | 6 | 7 | 10 | 5 | 6 | 1 | Ready | Lead with the all-size minimum-width result and the two-gate witness · IEEE TIT / ToCT |
| 10 | [U1 · Independent redraw on countable quandles and the orbit entropy limit](#pU1) | HIGH-VALUE JOIN | 7 | 7 | 7 | 10 | 4 | 5 | 1 | Needs Audit Closure | Obtain a dynamics referee for the generalization · Nonlinearity / Ergodic Theory and Dynamical Systems |
| 11 | [16 · Even Clifford heat contraction and projection bounds · X01 fails](#p16) | SOTA-NEW | 8 | 9 | 8 | 9 | 6 | 4 | -3 | Broken Extension | Release M03 endpoints separately · CMP / JFA |
| 12 | [04 · Extremal Fisher ratios for a rank-two commutator resolvent](#p04) | AHEAD-OF-CURVE | 9 | 9 | 7 | 10 | 4 | 3 | -2 | Needs Audit Closure | Release dimension-free transition, attach audited finite appendix · SIMAX |
| 13 | [B05 · Positive Kramers–Wannier line sums with translations and exponential bond obstruction](#pB05) | SOTA-NEW | 8 | 8 | 8 | 7 | 7 | 4 | -3 | Needs Audit Closure | Check the character support and rank constants · CMP / SciPost Physics |
| 14 | [S3 · Charged Majorana moment compression](#pS3) | SOTA-NEW | 8 | 8 | 8 | 10 | 6 | 4 | -3 | Needs Audit Closure | Connect to the even heat bound · IEEE TIT / Quantum |
| 15 | [S8 · Finite-order counterexamples to the conditional Sibson chain rule](#pS8) | SOTA-NEW | 8 | 5 | 8 | 6 | 8 | 4 | -3 | Needs Audit Closure | Ship the finite-order result with explicit feasible sets · IEEE TIT |
| 16 | [U2 · Learning a binary subspace by irreversible chains of spanning tests](#pU2) | HIGH-VALUE JOIN | 6 | 5 | 7 | 10 | 5 | 7 | 2 | Upper/Lower Gap | Package fixed versus adaptive costs · Algorithmica / Discrete Applied Mathematics |
| 17 | [F03 · Sharp entropy bounds at fixed binary encoding width](#pF03) | HIGH-VALUE JOIN | 6 | 5 | 7 | 10 | 4 | 7 | 2 | Ready | Publish with F08 under the same activation law · IEEE TIT / DMTCS |
| 18 | [02 · Binary constraint systems with finite unrestricted and Pauli dimensions](#p02) | SOTA-NEW | 8 | 8 | 8 | 8 | 7 | 5 | -2 | Needs Audit Closure | Feature the 4 versus 8 example and rank theorem · Quantum / TQC |
| 19 | [U3 · Order-eight subgroup gauging detects a restriction-invisible twist](#pU3) | HIGH-VALUE JOIN | 6 | 7 | 6 | 7 | 7 | 7 | -1 | Needs Audit Closure | Join M02 to the full boundary census · Quantum / J. Math. Phys. |
| 20 | [D11 · Minimal predictive state of guarded adjacent transvections at every length](#pD11) | SOTA-NEW | 7 | 8 | 7 | 10 | 4 | 4 | -2 | Needs Audit Closure | Lead the execution paper with the endpoint lemma · TCS / Journal of Algebraic Combinatorics |
| 21 | [F02 · Minimum reusable records for a binary detector under transvections](#pF02) | HIGH-VALUE JOIN | 6 | 6 | 7 | 10 | 4 | 5 | 2 | Ready | Pair with 11 and D11 · Systems & Control Letters / IEEE TIT |
| 22 | [S11 · Vector versus operator values on full even Pauli shells](#pS11) | SOTA-NEW | 8 | 8 | 8 | 8 | 7 | 5 | -3 | Needs Audit Closure | Split BR12 and correct the sign quantifier · CMP / Quantum |
| 23 | [B08 · Low-dimensional informational dominance without conjugate degradability](#pB08) | SOTA-NEW | 7 | 8 | 8 | 5 | 7 | 6 | -2 | Ready | Publish the minimal receiver and certificates · Quantum / IEEE TIT |
| 24 | [F07 · Predictive memory, implementation and information under one experiment](#pF07) | HIGH-VALUE JOIN | 6 | 7 | 8 | 10 | 4 | 5 | 3 | Needs Audit Closure | Use as the synthesis with 11, without counting an extra discovery · IEEE TIT / Quantum |
| 25 | [S5 · Supersaturation above binary symplectic blocking thresholds](#pS5) | SOTA-NEW | 8 | 8 | 7 | 6 | 7 | 6 | 2 | Needs Audit Closure | Replace stale range and include exceptions · JCTA / Designs, Codes and Cryptography |
| 26 | [B03d · Redundancy forced by a logical Singer cycle on a returned check list](#pB03d) | SOTA-NEW | 8 | 7 | 7 | 7 | 7 | 4 | -2 | Needs Audit Closure | Add the cyclic obstruction to the finite paper · IEEE TIT |
| 27 | [09 · Parity fibres of bipartite equality tables](#p09) | SOTA-NEW | 8 | 8 | 6 | 5 | 3 | 3 | -2 | Needs Audit Closure | Submit switches and rectangles together · EJC / JCTA |
| 28 | [S6 · Tripartite Rényi multi-entropy of fermionic Gaussian states](#pS6) | SOTA-NEW | 6 | 8 | 8 | 6 | 9 | 8 | -3 | Needs Audit Closure | Lead with sharp extrema after repair · J. Math. Phys. / Quantum |
| 29 | [S13 · Sharp escape length for monitored unitary routing on a hexagon](#pS13) | SOTA-NEW | 7 | 8 | 6 | 8 | 4 | 4 | -2 | Needs Audit Closure | Recover the scalarity step in BR06 · J. Math. Phys. |
| 30 | [S15 · Finite-exponent strictness for Sibson variational formulas](#pS15) | SOTA-NEW | 7 | 6 | 7 | 5 | 6 | 5 | -2 | Needs Audit Closure | Verify both conventions and pair editorially with M14 · IEEE TIT |
| 31 | [CUT · Odd-girth trades and simultaneous hidden triangle parities under cut marginals](#pCUT) | SOTA-NEW | 7 | 7 | 7 | 8 | 5 | 5 | -2 | Needs Audit Closure | Check the uniform family and publish the construction · JCTA / SIAM Discrete Math |
| 32 | [B09 · CSS check-weight obstructions for transversal diagonal gates](#pB09) | SOTA-NEW | 7 | 8 | 8 | 5 | 7 | 6 | -1 | Needs Audit Closure | Prove the physical gate reduction first · Quantum / IEEE TIT |
| 33 | [S12 · Fixed classical reports and recoverable pair coherence](#pS12) | SOTA-NEW | 7 | 7 | 7 | 9 | 6 | 7 | 1 | Needs Audit Closure | Publish the writer restriction and classical optima · Quantum |
| 34 | [F06 · Same-formula SAT prefix collisions against small record families](#pF06) | HIGH-VALUE JOIN | 4 | 5 | 7 | 10 | 3 | 8 | 3 | Ready | Include as a complexity boundary in F07 · complexity theory note |
| 35 | [07 · Balanced binary queries over a memoryless symmetric channel](#p07) | SOTA-NEW | 7 | 6 | 6 | 8 | 4 | 6 | -1 | Ready | Lead with all-horizon two-bit sufficiency · IEEE IT Letters / ISIT |
| 36 | [13 · One-round GHZ simulation and reuse of signed pair records](#p13) | HIGH-VALUE JOIN | 7 | 7 | 6 | 8 | 5 | 5 | -1 | Needs Audit Closure | Submit RX04 and RX05 with a corrected spectral lemma · Phys. Rev. A / Quantum |
| 37 | [U6 · State transfer at zero geometric invariant with a restricted one-pulse converse](#pU6) | HIGH-VALUE JOIN | 5 | 6 | 6 | 6 | 4 | 7 | 3 | Needs Audit Closure | Require matched controls and duration units · quantum control specialist |
| 38 | [S9 · Pauli omissions and uniqueness among pure versus mixed states](#pS9) | HIGH-VALUE JOIN | 6 | 6 | 7 | 7 | 6 | 6 | -1 | Needs Audit Closure | Submit the block-Walsh obstruction after corrections · Phys. Rev. A |
| 39 | [SIDE · Minimum classical label information for binary pure-state discrimination](#pSIDE) | SOTA-NEW | 6 | 5 | 7 | 9 | 6 | 7 | 0 | Needs Audit Closure | Prove the ensemble extension or join program 04 · Physical Review A / IEEE TIT |
| 40 | [S7 · Distance from a pair of damped reflections to common three-state gates](#pS7) | SOTA-NEW | 7 | 7 | 6 | 9 | 4 | 7 | 2 | Needs Audit Closure | Join the trace frontier to the robust point · Linear Algebra Appl. / Quantum |
| 41 | [U5 · Minimum receipt alphabet under injective branch restoration](#pU5) | HIGH-VALUE JOIN | 4 | 4 | 5 | 10 | 3 | 8 | 3 | Ready | Pair with N28, R28 and the reversible memory paper · information theory |
| 42 | [12 · Identifiability under a calibrated mask and constrained scalar sensing](#p12) | SOTA-NEW | 7 | 7 | 6 | 8 | 4 | 5 | 1 | Needs Audit Closure | Separate D29 as an inverse-problems paper · Inverse Problems |
| 43 | [D10 · Minimum reversible carrier at arbitrary finite forecast depth](#pD10) | SOTA-NEW | 6 | 6 | 6 | 8 | 4 | 10 | 3 | Ready | Fold into 11 as the commuting proof · same submission |
| 44 | [D71 · Finite-horizon observational quotient of a synchronizing erasure ladder](#pD71) | SOTA-NEW | 6 | 7 | 6 | 8 | 4 | 5 | -1 | Ready | Pair with latency and equal-weight controls · TCS / Journal of Cellular Automata |
| 45 | [B10 · Subset Hadamard gates under full permutation CNOT symmetry](#pB10) | HIGH-VALUE JOIN | 6 | 7 | 7 | 5 | 6 | 6 | -1 | Needs Audit Closure | Combine the exceptional case and gate obstruction · Physical Review A |
| 46 | [F04 · Conditional dependence correction for entropy and flip sensitivity](#pF04) | HIGH-VALUE JOIN | 3 | 4 | 6 | 10 | 2 | 9 | 3 | Ready | Use as the equality lemma in F03 · information theory appendix |
| 47 | [06 · Delayed anticommutation under one unitary shift](#p06) | HIGH-VALUE JOIN | 6 | 5 | 6 | 9 | 4 | 7 | 3 | Needs Audit Closure | Unify the noisy bound with memory · J. Operator Theory / Quantum |
| 48 | [WRITE · Minimum writes for full period in a grounded four-symbol feed-forward network](#pWRITE) | SOTA-NEW | 6 | 6 | 5 | 9 | 3 | 5 | 1 | Needs Audit Closure | Add the extremal schedule to the execution paper · TCS |
| 49 | [SCAN · Right congruence and shortest witnesses for an iterated pair scanner](#pSCAN) | SOTA-NEW | 6 | 6 | 5 | 8 | 4 | 5 | 1 | Needs Audit Closure | Use as the constructive language example · Theoretical Computer Science |
| 50 | [F01 · Saturation of a minimum XOR-closed binary cover](#pF01) | HIGH-VALUE JOIN | 3 | 3 | 5 | 10 | 2 | 9 | 3 | Ready | Use the quotient lemma and the eight-position census · coding appendix |
| 51 | [F05 · Asymptotic indistinguishability and worst-pair residual entropy](#pF05) | HIGH-VALUE JOIN | 3 | 4 | 7 | 10 | 2 | 9 | 3 | Ready | Preserve the equivalence and the uniformity caveat · F06 introduction |
| 52 | [05 · Signed product recovery with hidden calibration and erasures](#p05) | HIGH-VALUE JOIN | 6 | 7 | 6 | 10 | 4 | 6 | 3 | Needs Audit Closure | Unify with 14 and tomography · Quantum Information and Computation / DCC |
| 53 | [14 · Unanimous products and order compatibility on split binary quadrics](#p14) | HIGH-VALUE JOIN | 6 | 7 | 6 | 9 | 3 | 5 | 3 | Needs Audit Closure | Prove the signed all-rank classification beside 05 · finite geometry / QIC |
| 54 | [U4 · Continuously readable identity versus predictable future](#pU4) | KNOWN/COLLISION | 2 | 3 | 5 | 9 | 1 | 9 | 3 | Ready | State the common-part antecedent and retain the moving parity example · 11 introduction |
| 55 | [10 · Exact lumping, affine fibre rigidity and depth of interface observations](#p10) | HIGH-VALUE JOIN | 5 | 5 | 5 | 10 | 3 | 6 | 3 | Needs Audit Closure | Build one exact versus approximate paper · Systems & Control Letters |
| 56 | [JET · A regular four-mode nonoccupation branch of the Clifford commutator equation](#pJET) | HIGH-VALUE JOIN | 5 | 6 | 5 | 9 | 3 | 6 | 2 | Ready | Correct the exclusion now and include in the Clifford study · JFA appendix |
| 57 | [08 · Extremal simplex between the cross-polytope and cube](#p08) | SOTA-NEW | 6 | 7 | 5 | 7 | 3 | 8 | 3 | Needs Audit Closure | Recheck D39 and seek stability · Discrete Comput. Geom. |
| 58 | [16c · Directed Hamiltonian four-cycle parity in XOR–AND circuits](#p16c) | INCREMENTAL | 4 | 6 | 5 | 5 | 6 | 10 | 5 | Upper/Lower Gap | Retain 9–14 ANDs. F08 uses a different function and cost model · Boolean complexity |
| 59 | [16t · First unique recovery in a finite triangle-update machine](#p16t) | INCREMENTAL | 5 | 5 | 2 | 7 | 1 | 8 | 4 | Needs Audit Closure | Keep only the verified finite example · appendix |
| 60 | [03 · Six indefinite quadratic measurements on real four-space](#p03) | KNOWN/COLLISION | 2 | 3 | 4 | 7 | 2 | 9 | 4 | Ready | Use inside sensing unless constrained optimality is proved · appendix |
| 61 | [S14 · Full permutation logical groups of strictly self-dual CSS codes](#pS14) | KNOWN/COLLISION | 2 | 7 | 6 | 6 | 1 | 9 | 4 | Needs Audit Closure | Archive existence. Reopen only at improved matched distance and length · coding theory |
| 62 | [15 · Hemispherical transforms, adaptive location and time-lag signs](#p15) | KNOWN/COLLISION | 2 | 3 | 3 | 7 | 2 | 9 | 5 | Ready | Use the two-time example inside 10 · appendix only |
| 63 | [M10 · Preparation contextuality in the full 24-cell model](#pM10) | KNOWN/COLLISION | 1 | 3 | 4 | 4 | 1 | 10 | 5 | Ready | Keep the eight-state compression only · appendix |
| 64 | [S4 · Quadratic constraints on identical-copy Bell support](#pS4) | KNOWN/COLLISION | 1 | 5 | 8 | 7 | 1 | 10 | 5 | Broken Extension | Withdraw the priority claim · optional formalization note |

**Interpretation.** AHEAD-OF-CURVE indicates a named problem or structural gap with strong evidence. SOTA-NEW means a specific surviving delta in the checked literature. HIGH-VALUE JOIN identifies a useful synthesis whose parts have antecedents or whose exact external priority needs review. Scores 1–2 in novelty mean collision or direct consequence, 3–4 a narrow change, 5–6 specialist progress, 7–8 substantial advance and 9–10 an exceptional gap. Hardness distinguishes routine arguments, crafted multi-step proofs, structural obstruction and new machinery. No score was forced to ten for range. Ready refers to the stated written or computational scope. References to deeper historical dossiers are evidence links. Where their earlier verdicts differ, this report and the later proof reviews govern. The 64 units include nested papers and negative results, so they do not imply 64 submissions.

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

### B03a · Permutation CNOTs with near-linear distance and a sharp ordinary HGP frontier

For binary CSS codes implementing all in-block logical CNOTs by coordinate permutations, put Fₖ = ∏ᵢ₌₁ᵏ(2ⁱ−1). For k ≥ 3 and target distance D ≥ 2 the written construction gives n = O(kFₖ D log(2D)), generator weight five, total incidence six. At k/√log₂ n → c in (0,√2) the achieved distance exponent is 1−c²/2. Ordinary binary CSS hypergraph products have optimum min(½,1−c²/2) for fixed intrinsic W ≥ 5. For intrinsic five and D ≥ 4 their minimum length is Θ(D max(D,kFₖ)). The leading four requires k → ∞ and kFₖ = o(D).

Mao, Sun and Zhang ask both attainability and general optimality. The first survives. At c = ½ the verified range for the unrestricted optimum is [⅞,1]. A logarithmic lower bound adding log₂ D and k²/2 up to o(k²) would close it. Independent Singleton and orbit bounds only give their maximum. A construction beating ⅞ would disprove the proposed product bound. At D = 3 a 1,337-site example defeats pivot deletion, leaving the length problem open. Preserve the distinction between a low-weight generating set and an invariant low-degree presentation.

[Koh et al., Table 2](https://arxiv.org/html/2601.20927v1#S3.T2) · [Mao–Sun–Zhang, §5–6](https://arxiv.org/html/2609.16542v1#S5)

Publish the separation with the two hypotheses disclosed · Quantum / IEEE TIT

- **Novelty 9** Answers attainability in Problem 6.2 and separates ordinary products at matched weight. The bare exponent already existed internally
- **Hardness 9** The sparse fixing, phase-free logical lift, and reconstruction from intrinsic checks require separate nontrivial arguments
- **Domain 9** The logical gate set is universal for binary linear transformations with no in-block entangling gates
- **Obelisk 7** Validates sparse operator transport while leaving Obelisk selection and semantics private
- **Scoop 9** Koh, He and Mao–Sun–Zhang make the target explicit in 2026. Recent weight reduction shortens the route
- **Supersession 4** A better inner code can remove logarithms. The ordinary-product converse is robust to this
- **Wait -5** The unrestricted converse is independent of the complete attainability result. Holding both for it is expensive

<a id="pS1"></a>

### S1 · Quantum channel resolvability with a discarded or measured subsystem

Set T = N ∘ Trₖ, with arbitrary entanglement between the main input and the discarded k-level input. For block length n and output trace distance e < 1 the worst minimum simulating rank is exactly ⌈r_N(n,e)/kⁿ⌉. For identity on d levels this is ⌈(1−e)dⁿ/kⁿ⌉. At d = k = 2 the rank rate vanishes while quantum capacity is one.

Atif, Pradhan and Winter, Definition 27 and Conjecture 33, compare output approximation with transmission preserving a reference. A pure purification on the discarded subsystem settles the counterexample. A rank-r input leaves rank at most rkⁿ. Grouping eigenvectors into packets attains it. Preserve the distinction from Corollary 32 and from a universal coherent-information formula. The identity-main weak-measurement transition gives the durable extension.

[Definition 27 and order of limits](https://arxiv.org/pdf/2306.12416v3#page=14) · [Conjecture 33](https://arxiv.org/pdf/2306.12416v3#page=16) · [APW journal](https://doi.org/10.1142/S0219749924400136) · [Hayashi, Cheng and Gao](https://arxiv.org/abs/2410.16704)

Lead with Conj. 33 and the side law · IEEE TIT / Quantum

- **Novelty 9** Direct counterexample to Atif–Pradhan–Winter plus an exact resource shift
- **Hardness 6** The packet proof is elementary, the exposed-face and varying-channel converses require care
- **Domain 9** A named universal capacity comparison fails even at d=k=2
- **Obelisk 8** Separates the memory needed for an output from that needed for a reference
- **Scoop 8** The published question is indexed and a two-qubit witness is independently easy
- **Supersession 4** The packet example alone is a 10 here, the discontinuity and critical scale survive simple extension
- **Wait -5** Waiting for a universal formula risks the priority of a complete disproof

<a id="p01"></a>

### 01 · Wyner common information of noisy n-bit parity

For n ≥ 2 and sign law 2⁻ⁿ(1+λ∏sᵢ), ∣λ∣ ≤ 1, put t=∣λ∣ and f(a)=½[(1+a)ln(1+a)+(1−a)ln(1−a)]. For n ≥ 3 let a be the unique interior root a atanh a=n f(a), z=aⁿ. Wyner C+f(t) equals n f(a)t/z for t ≤ z and n f(t^(1/n)) otherwise. For n=2 use the latter throughout. Minimum optimizing alphabet is 1 at zero, 1+2ⁿ⁻¹ for 0<t<z when n≥3 and 2ⁿ⁻¹ otherwise.

Conditional independence turns the full moment into a product of means. Convexity in log magnitude and an exact supporting line fix the magnitudes. Fourier inversion fixes sign weights. Credit the DSBS case, symmetry reduction and the mean-field tangent. The new target is the specified noisy law with optimizer support. A support-only common-information formula misses full-support noise. Do not extrapolate to the regularized exact cost.

[Wyner 1975](https://doi.org/10.1109/TIT.1975.1055346) · [Liu, Xu and Chen 2010](https://arxiv.org/pdf/1010.3613) · [Sula and Gastpar 2021 §7](https://www.mdpi.com/1099-4300/23/2/151#sec7-entropy-23-00151) · [Vollbrecht–Werner, Eqs. 38–39](https://arxiv.org/pdf/quant-ph/0010095#page=10) · [Mukherjee, Son and Bhattacharya, Eqs. 2.4–2.5](https://arxiv.org/pdf/2005.03631#page=5)

Release the all-n law · IEEE TIT

- **Novelty 8** The interior tangent survives the DSBS and largest-box comparisons
- **Hardness 6** Symmetrization, scalar convexification and equality require insight but no new entropy toolkit
- **Domain 8** Gives a closed family beyond the two-terminal benchmark
- **Obelisk 7** Direct test of cost versus joint resolution, no physical model needed
- **Scoop 6** Active Rényi and synthesis work, fewer exact parity computations
- **Supersession 3** All n and equality cases persist under a later alphabet extension
- **Wait -4** A q-ary extension changes the optimization from a scalar to a multi-moment problem

<a id="pS10"></a>

### S10 · Minimum self-convolution purity of a six-mode spinor

Pure fixed parity on six complex modes, balanced two-copy fermionic splitter, first marginal purity ν₂. With Γ_ab = (i/2)〈[γ_a,γ_b]〉 one has 128ν₂−23 ≥ (3/2)‖Γ‖²_F + (29/48)‖Γ‖⁴_F. Minimum 23/128, one Spin(12) orbit per parity up to phase. The balanced vacuum/full cat represents the even case.

Hoshino–Matsuda–Ashida Eq. 5 gives the objective. Gigena et al. Eqs. 64–65 anticipate the normal form. Use the short identity and equality classification, backed by the independent expansion of all 78 terms. Neither mixed states nor parity-superposed inputs follow. A next-mode normal form may outrun a bare table.

[Hoshino–Matsuda–Ashida, v1, supplement SII and SIV](https://arxiv.org/html/2610.02075v1) · [Unified MRE, v3, Eq. (96)](https://arxiv.org/html/2607.05343v3) · [Bedulli and Gori, Theorems 2–3 and case (17)](https://www.intlpress.com/site/pub/files/_fulltext/journals/cag/2008/0016/0003/CAG-2008-0016-0003-a005.pdf#page=20) · [Sárosi–Lévay](https://arxiv.org/pdf/1309.4300#page=17) · [Gigena et al., Eqs. 64–65](https://arxiv.org/pdf/2612.02613#page=15)

Submit the covariance remainder and orbit classification · Quantum / JMP

- **Novelty 7** The normal form overlaps Gigena et al. The global lower bound, remainder and orbit conclusion remain distinct
- **Hardness 7** The orbit normal form, phase reduction and rational Gram certificate work together
- **Domain 8** An exact benchmark for two current fermionic resource programs
- **Obelisk 7** Sharpens the fermionic comparison theory without revealing the execution model
- **Scoop 9** The same state and purity appear in recent preprints, with a December revision
- **Supersession 6** Automated SOS in the next dimension could overshadow a finite value but must also prove equality
- **Wait -4** The 78-term identity is available, and delaying for another mode hands others a direct finite target

<a id="pB03b"></a>

### B03b · Minimum stabilizer length for a full logical linear action under a fixed check budget

Binary stabilizers with full logical (g,g⁻ᵀ) by site permutation. For k≥7, d≥2, W≥2d, 2ᵏ⁻¹≥d let N=2ᵏ−1, L=2ᵏ⁻¹−1. Put M=⌈d/2⌉NL for 2d≤W<3d and M=dN for W≥3d. If the part of ∣GL(k,2)∣ supported on primes above (W−1)² exceeds M, minimum length at distance ≥d and generator weight ≤W equals M. CSS attains it.

This covers mixed-Pauli competitors, with Y counted once. The criterion must be tested at each k. For d=3,W=10 the large-prime part stays 11,303 from k=11 to 12 as the candidate length crosses it. No bounded-incidence corollary follows. Remove the arithmetic test or classify equality cases next.

[Koh et al., Table 2](https://arxiv.org/html/2601.20927v1#S3.T2) · [Mao–Sun–Zhang, §5–6](https://arxiv.org/html/2609.16542v1#S5)

Publish with the per-k arithmetic condition · Quantum / IEEE TIT

- **Novelty 9** The change at three times the distance separates point and line costs even for mixed Pauli checks
- **Hardness 9** Prime-power fixed sets, global transitivity and the local cyclic symplectic argument all matter
- **Domain 8** Sharp stabilizer lengths with generator constraints extend the finite phantom-code tables
- **Obelisk 7** Connects implementable permutations to exact physical cost
- **Scoop 8** The same logical groups occur in several recent classification programs
- **Supersession 3** Removing the nonmonotone arithmetic test could extend the regime while preserving both eventual costs
- **Wait -4** The mixed-Pauli reduction has now had a separate read. Removing the prime test is a distinct upgrade

<a id="pS2"></a>

### S2 · NPT optimal references from two classical copies

In the stated classical bit–qutrit example every unrestricted optimal joint reference for two copies is NPT for 0<α<½. In the cubed-affinity instance the PPT optimum lies in [25/144,3/16), with joint optimum 3/16 and product value (5/12)².

Remove the extra 2 in the A²B² term and apply the optimizer classification across all degenerate eigenbases. Apply the separate corrections to the product-reference proof and source table. NPT is a statement about every optimizer. A single universal witness and an exact PPT value are stronger claims. Obtain a matching analytic PPT dual before asserting either endpoint is sharp.

[Primary proof, §3.2](https://arxiv.org/html/2604.14055v2#S3.SS2) · [Massey, §3.1, Theorem 3.2](https://arxiv.org/pdf/0712.2246#page=7) · [Schmitt et al., §4.2](https://arxiv.org/html/2609.05225v2#S4) · [Yang and Gour](https://arxiv.org/abs/2612.06433)

Correct the proof text and release the two-copy theorem · Quantum / PRX Quantum

- **Novelty 9** All optima exit PPT on the entire open half-interval, stronger than one nonproduct improvement
- **Hardness 8** Equality throughout two norm inequalities and a basis-independent compression are essential
- **Domain 8** Direct challenge to classical intuition for optimized Rényi quantities
- **Obelisk 8** Composition can require quantum resources invisible on each single record
- **Scoop 7** Active additivity and optimizer work plus tiny alphabets make examples discoverable
- **Supersession 3** A larger example or a better gap cannot erase the all-optimizer claim
- **Wait -4** The PPT optimum and replacement inequality can be pursued independently

<a id="pB03c"></a>

### B03c · Uniqueness of the optimal length-15 CSS permutation code at distance four

For binary CSS row spaces on 15 qubits with k=3 and d≥4 there is exactly one pair up to permutations and global X/Z exchange implementing every ordered logical CNOT. The two final orbits have sizes 56 and 168 and image orders 168 and 7 respectively.

Koh et al. Table 2 already has the length. The independent enumeration reduces 6,336 cases to 224 survivors. Publish the orbit certificate and a matched failure beside the group argument. Extension beyond CSS requires a new reduction.

[Koh et al., Table 2](https://arxiv.org/html/2601.20927v1#S3.T2) · [Mao–Sun–Zhang, §5–6](https://arxiv.org/html/2609.16542v1#S5)

Publish the orbit certificate with B03b · Quantum

- **Novelty 8** Koh gives length 15 while the orbit census isolates exactly one full-action class
- **Hardness 8** The lift forces an order-seven action before finite module and equivalence enumeration
- **Domain 8** A concrete optimal code and matched counterexample give code designers usable tests
- **Obelisk 7** The control isolates hidden logical action at fixed code parameters
- **Scoop 7** A small extremal table attracts immediate enumeration
- **Supersession 3** A longer table should retain a correct full classification at length 15
- **Wait -4** Publish the enumerator and both logical images alongside the proof

<a id="p11"></a>

### 11 · Exact reversible memory for sharp quantum tests and constrained releases

For all input states, a finite family of sharp tests, total quantum commands and one final test after any word of length ≤T, assume all pulled-back tests remain projections. Form the nested algebras generated by the remaining tests. Start at one copy of each simple block and take componentwise maxima of the multiplicities induced by each command and by inclusion at each shorter horizon. The final dimension-weighted sum is the exact minimum for one stationary unitary per command. For deterministic incidence releases with every selector allowed, T≥1 and r≥2 symbols, D=min(χ,r)+2^(T+1)τᵣ.

The static algebra and deterministic quotient have close antecedents. The dynamic multiplicities, compatible extension of the same maps, and optimization over releases carry the synthesis. Full-selector graph proof, restricted menus, bounded-error lower bound, and independent products are separate checks. General channels can destroy sharpness. Referee priority is comparison with finite dilation and reversible automata literature. Preserve guarded partial actions as a separate model unless refusal is observed and explicitly totalized.

[Witsenhausen, 1976](https://doi.org/10.1109/TIT.1976.1055607) · [Nayak, Theorem 2.3](https://arxiv.org/pdf/quant-ph/9904093#page=2) · [Bluhm–Rauber–Wolf](https://arxiv.org/abs/1708.04898)

Anchor the foundations paper with F02 and D11 · Quantum / IEEE TIT

- **Novelty 8** The sharp-future multiplicities and the deletion-number formula join known static compression with finite reversible growth. Priority needs a dedicated check
- **Hardness 7** The hard points are overlapping Kraus ranges and extending one stationary intertwiner. The graph proof is shorter
- **Domain 8** Exact simulator dimension, zero-error coding and reversible automata have compatible testable benchmarks here
- **Obelisk 10** This measures the physical cost of an authorized observable under reusable commands and exposes the core interface
- **Scoop 5** Static compression and automata are established. The constrained release objective had less direct overlap in the targeted search
- **Supersession 4** A general dilation theorem could subsume the recurrence. The finite sharp example and palette optimum give independent tests
- **Wait 2** Take one short external proof and priority review and unify the results before exposing the central mechanism

<a id="pF08"></a>

### F08 · Exact AND costs of compressing two intersecting binary subspaces

Two coordinate spaces of dimensions a ≥ b ≥ 1 meet at zero. An injective m-bit XOR–AND encoder saving s = a+b−m > 0 bits needs ≥ ⌈(s+1)/2⌉ ANDs, or ≥ s in one parallel layer. With equal levels, minimum width b+1 costs exactly b−1 gates. For b=5, six bits cost four gates and seven bits cost two.

The minimum is over a common unrestricted encoder on the union. Other inputs are unconstrained. Nonlinear acquisition and decoding are excluded. Proof companion, Gate costs.

[Find and Boyar, 2014](https://arxiv.org/abs/1407.6169) · [Braulov et al., December 2026](https://arxiv.org/abs/2612.22834)

Lead with the all-size minimum-width result and the two-gate witness · IEEE TIT / ToCT

- **Novelty 7** The missing-word obstruction and sharp two-depth example address partial-domain encoding. The adjacent scalar bounds do not settle this task.
- **Hardness 6** A parity argument fixes minimum width. Sharing the last gate sharpens the degree proof. The two-flag encoder is the hard construction.
- **Domain 7** Boolean circuit and source coding researchers get exact optima with a resource tradeoff.
- **Obelisk 10** This attaches a paid operation count to the same objects used in P07 and P08.
- **Scoop 5** December activity targets explicit circuit lower bounds. This restricted compression question is less crowded.
- **Supersession 6** Small encoders invite synthesis searches. The balanced minimum survives better encoders at other widths.
- **Wait 1** Prepare a focused paper after independent checking. Solve more widths in parallel without making the full frontier a prerequisite.

<a id="pU1"></a>

### U1 · Independent redraw on countable quandles and the orbit entropy limit

On a countable quandle sample both inputs independently from the current law. On each positive-mass orbit of the group generated by all eventually active turns, the normalized target law tends to uniformity on finite orbits and its maximum atom tends to zero on infinite orbits. Entropy tends to the orbit-label entropy plus the mass-weighted log orbit sizes.

The full-support transvection case has fresh Lean replay. The general orbit argument is a written extension. Independent redrawing is essential. Holding a controller fixed produces a different process.

[Touri and Nedić, 2011](https://arxiv.org/abs/1102.0244) · [Quandle idempotents](https://arxiv.org/abs/2204.11288)

Obtain a dynamics referee for the generalization · Nonlinearity / Ergodic Theory and Dynamical Systems

- **Novelty 7** The countable positive-peak argument is a plausible contribution. Finite doubly stochastic mixing alone is classical.
- **Hardness 7** A moving top set must first stabilize. Self-distributivity then forces divergent crossing flow even without a uniform transition floor.
- **Domain 7** Nonlinear Markov dynamics and quandle probability meet in a checkable convergence problem.
- **Obelisk 10** Separates the consequences of the interaction law from the choice to resample.
- **Scoop 4** The exact object is specialised. Several adjacent literatures use different terms.
- **Supersession 5** A general countable mixing theorem could absorb the finite case. Orbit entropy and non-full support improve durability.
- **Wait 1** Circulate the proof for independent review now. Do not wait for a general rate theorem.

<a id="p16"></a>

### 16 · Even Clifford heat contraction and projection bounds · X01 fails

In the even complex Clifford algebra on 2n Majoranas with full normalized Fock trace, heat u^N is sharply contractive from 2 to q=3,4 at u=(q−1)^(−1/4). For orthonormal frames of ranks r,s, ∑ⱼ‖E*γⱼF‖²HS≤min(2rs,rs+r+s). The projection bound S≤R log₂ R holds for R≤8 or R/2ⁿ≥1/8 in the stated parity model.

Carlen–Lieb’s full-algebra threshold uses a missing degree-one witness. The even endpoints and rectangular estimate survive separately. Attach the eight-mode computation where invoked. Nine-mode entropy loses 240 of 283 multiplier lists after both corrections. Separate successful nine-mode projection work, the directed-cycle upper bound and the 18-write machine.

[Carlen–Lieb, pp. 2 and 10–12](https://arxiv.org/pdf/hep-th/9209053#page=11) · [Gross, Clifford–Dirichlet form](https://doi.org/10.1215/S0012-7094-75-04237-4) · [Quantum KKL, §6.1](https://arxiv.org/html/2609.21900v2#S6.SS1) · [Hastings–O’Donnell, pp. 19–20](https://arxiv.org/pdf/2110.10701#page=20)

Release M03 endpoints separately · CMP / JFA

- **Novelty 8** Sharp complex endpoints and rectangular overlaps survive known fermionic inequalities
- **Hardness 9** Noncommuting interaction bounds and dimension-free interpolation are the hard steps
- **Domain 8** Noncommutative analysis and quantum Boolean functions share the question
- **Obelisk 9** Feeds the common memory constant directly
- **Scoop 6** Several groups work on fermionic hypercontractivity, a narrower field than Bell learning
- **Supersession 4** A full logarithmic Sobolev law could absorb the endpoints, not the independent overlap bound
- **Wait -3** The independent endpoints survive. Exclude the nine-mode entropy certificate with 240 failed lists

<a id="p04"></a>

### 04 · Extremal Fisher ratios for a rank-two commutator resolvent

Finite Hermitian G with diameter ≤η, orthonormal u,v, T=uu*−vv*, P=T², X=(I+i ad_G)⁻¹T, S=Tr X², J=Tr(PX). The suprema of 4‖X‖²op divided by S² and by S²+J² equal 1+η² through 2√2. For δ=η²−8↓0 the excesses are δ²/384+o(δ²) and δ²/784+o(δ²) respectively.

Equal port allocation and known noise baseline matter. The resolvent model predates these extremal claims. Inspect the weak block before and after rotation separately. F₄(3)=F₃(3) is a finite full-pair supplement with a recovered archive, without an all-dimension stabilization theorem. The missing result is uniform rank-three reduction above threshold.

[Primary preprint, eqs. (11) and (13)](https://arxiv.org/pdf/quant-ph/9901063#page=7) · [Tegmark–Taylor–Heavens, primary preprint](https://arxiv.org/pdf/astro-ph/9603021#page=6) · [Beckermann–Townsend, Theorem 2.1](https://arxiv.org/pdf/1609.09494#page=4) · [Simoncini, Theorem 4.2](https://arxiv.org/pdf/2612.11079#page=26)

Release dimension-free transition, attach audited finite appendix · SIMAX

- **Novelty 9** Same threshold and distinct 1/384 and 1/784 onsets for two all-dimension extrema
- **Hardness 9** Uniform control of near optimizers across spectral measures is the bottleneck
- **Domain 7** The matrix extremum has a precise calibrated statistical interpretation with limited physical scope
- **Obelisk 10** Prices the loss between two acquisition protocols at their first divergence
- **Scoop 4** The known resolvent is common, this rank-two extremum has low visibility
- **Supersession 3** More finite modes cannot replace a uniform onset law
- **Wait -2** The full 59-member archive was recovered. Its finite claim need not delay the uniform result

<a id="pB05"></a>

### B05 · Positive Kramers–Wannier line sums with translations and exponential bond obstruction

- **B05 stronger translation-inclusive child.** The nested translation audit allows nonnegative integer combinations of every $T^k\eta^e$ and $T^kD$, requires one identity line and at least one $D$ line, and classifies positive sums by odd divisors $d\mid L$. With $q=L/d$, the invertible support is $\langle T^d,\eta\rangle$, and the duality support is the single coset $(d-1)/2+d\mathbb Z_L$, all coefficients one. The normalized vacuum coefficient gives a probability distribution on characters, so an integral unitary expectation is either zero or one. The negative momentum-zero duality eigenvector then forces the asserted subgroup and single coset. Independent spin-kernel traces and finite-field Fourier multiplicities confirm complete physical character support at every $5\le L\le12$ and an even-character gap at $L=2,3,4$. The half-cut rank proof gives $R(A)\ge2^L/(4q)$ for even $L\ge6$ and $R(A)\ge2^L/(16q)$ for odd $L\ge11$. A periodic MPO $G$ with $G^\dagger G=A$ and compatible output cut has $\chi^4\ge R(A)$. With identity multiplicity two, $G=I+D$ has bond at most three. This gives an exact scope boundary for periodic bounded-bond norm squares. A general spatial gauging may alter the line basis, multiplicities or allowed output factorizations. Seifnashri–Shao's November non-invertible QCA framework treats locality-preserving channels and sequential defect circuits, with different defining data. Promote the translation-inclusive result for a short mathematical physics paper. **Ratings** 8 / 8 / 8 / 7 / 7 / 4 / −3. Local translation audit · Independent character checker · [Seifnashri–Shao, November 2026](https://arxiv.org/abs/2611.22928).

**B05 publication scope.** The operator is a sum with nonnegative integer coefficients over the physical representatives \(T^k\eta^e\) and \(T^kD\), has identity coefficient exactly one and includes a duality summand. The classification requires the full physical character support at lengths \(L\ge5\). The periodic Gram consequence assumes an MPO on a compatible output tensor cut, with even-length bound from \(L=6\) and odd-length bound from \(L=11\). The explicit identity-multiplicity-two bond-three solution shows the effect of dropping the multiplicity-one assumption. Seifnashri–Shao–Yang's internal \(\operatorname{Rep}(D_8)\) gauging and Seifnashri–Shao's locality-preserving channel constructions use different data. Publish the exact positive-sum classification and Schmidt-rank obstruction together in Quantum or Journal of Mathematical Physics, with the proper-region commutant as a companion lemma. Local translation audit · [Seifnashri–Shao–Yang](https://arxiv.org/html/2503.02925v2) · [Seifnashri–Shao](https://arxiv.org/abs/2611.22928).

Include the bond-three control and small lengths before circulating



Check the character support and rank constants · CMP / SciPost Physics

- **Novelty 8** Earlier commutation results leave positive translated sums and the multiplicity boundary unresolved
- **Hardness 8** The subgroup and coset classification must survive physical character gaps and the cut-rank estimate
- **Domain 8** Tests a precise proposed realization of a noninvertible symmetry
- **Obelisk 7** Links operator availability and a spatial implementation resource
- **Scoop 7** Recent noninvertible circuit and QCA work makes nearby obstructions plausible
- **Supersession 4** Relaxing line multiplicity changes the conclusion, so the specified obstruction remains meaningful
- **Wait -3** Include the bond-three control and small lengths before circulating

<a id="pS3"></a>

### S3 · Charged Majorana moment compression

**Keep the rate theorem, explicit compression gain and sharp restricted multiplier.** Fix integer $t\ge1$, $0<\epsilon<1/2$ and one parity sector on $m$ modes, of dimension $D=2^{m-1}$. A common CPTP pair factors through $M_k$, all flags count, and the maximum over individual even monomials of length $\le2t$ is measured in adjoint operator norm. Let $a_t=1-(1-\epsilon)^{1/(2t)}$. On two *full* $n$-mode Fock spaces the state optimization allows mixtures and coherent superpositions of matching parities inside the $+1$ eigenspace of $\Pi^{\mathsf T}\otimes\Pi$. With $T_n=(2n)^{-1}\sum_i\gamma_i^{\mathsf T}\otimes\gamma_i$, define
$$
g(x)=\sup\{[S(\rho_R)-S(\rho_B)]/n:\ n\ge1,\ 1-\operatorname{Tr}(\rho T_n)\le x\}.
$$
Q10 asserts the ordinary limit $1-R_t=g(a_t)$ as $m\to\infty$, and $\lim_{t\to\infty}t(1-R_t)=-\ln(1-\epsilon)C_Q/2$ with $C_Q=\sup_{0<x\le1}g(x)/x$. This is a finite-block variational formula with unbounded block size. Q12 imposes existence of a decoder Kraus family whose output on the encoded maximally mixed input is diagonal in an occupation basis for each branch, with branch-dependent bases allowed. Its best leading multiplier is the supremum over $0<q<p\le1/2$ of $[h_2(p)-h_2(q)]/[1-2\sqrt{(1-p)q}]$, certified between 1.078066172756 and 1.078066172757. The unrestricted coefficient $C_Q$ remains open above that lower bound. “7.8066%” measures leading *memory savings* relative to random discard, with $m$ tending to infinity first. Shared-cut theorem · Restricted proof and certificate

**Exact antecedents and difference.** Andreas Bluhm, Lukas Rauber and Michael Wolf’s 2017 preprint, June 2018 v4, is the closest operational antecedent. Theorem 5.1 and (4) formulate the same worst-case expectation distortion for an unknown state, equivalently adjoint operator norm, and show finite-dimensional small-error stability with classical side information free. They provide neither the charged-flag asymptotic rate nor the Clifford moment reduction. Atif, Sohail and Pradhan, February 2023, Theorem 1, provide a coherent-information rate formula for i.i.d. lossy source compression under a fixed posterior reference map and a global state error, a close coding analogue with a different resource and quantifier. Farber and Gour, October 2026, compute single-shot source-fidelity optima and the advantage from free classical communication, another reason to identify the charged memory explicitly. Arhancet, December 2024 v6, treats radial fermionic multipliers including the OU family for an entanglement-assisted classical transmission problem. The new combination here is the even-monomial moment filter giving the charged two-marginal converse and the two-sided typical-subspace coding construction with a single common channel. [Bluhm–Rauber–Wolf, §5](https://arxiv.org/html/1708.04898#S5) · [Atif–Sohail–Pradhan, §III-A](https://arxiv.org/html/2302.00625#S3.SS1) · [Farber–Gour](https://arxiv.org/abs/2610.14785) · [Arhancet](https://arxiv.org/abs/2402.15440v6)

**Reconcile the bound.** Q13's numerical upper bound $C_Q<1.91227328896$ is superseded as a scalar bound by $C_Q\le1.5$. In the shared-cut source’s vectorized Choi proof on page 8, apply M03’s even $3/2\to2$ interpolation derivative to $X=\sqrt{2^n}A$ for each even matrix component $A$. The Carlen–Lieb prefactor $2$ in the displayed entropy inequality becomes $3\ln 2/2$. Concavity of $S(B)$, and $S(R)\le n$ in bits, give the advertised $1.5$ uniformly through the very same $T_n$ optimization. This directly verifies the identification used in the sibling cubic proof. The Q13 nonlinear inequality remains a separate analytical statement. Q09’s diagonal translated filter exclusion also remains necessary because individual small-rank Kraus operators alone do not implement the common cut. Q08’s small-degree counterexample and Q11’s corrected tail bound concern the folded degree on a fixed sector, where complementary labels identify. The scalar certificate for Q12 verifies the numerical extremum, rather than the coding and entropy arguments. Vectorized entropy derivation · Cubic bound

Attach the stronger 3/2 converse after checking its vectorization, reserve the exact multiplier for follow-up



Connect to the even heat bound · IEEE TIT / Quantum

- **Novelty 8** Regularized memory cost and a certified weak-retention gain exceed routine exact compression
- **Hardness 8** Moment filtration, common-channel coding and an entropy converse must agree
- **Domain 8** Worst-case compression when every flag is charged matters to quantum information
- **Obelisk 10** Closest operational test of physical retention in the architecture
- **Scoop 6** Single-shot compression and fermionic multipliers are both active
- **Supersession 4** An exact unrestricted multiplier would supersede one number while preserving the rate formula
- **Wait -3** Attach the stronger 3/2 converse after checking its vectorization, reserve the exact multiplier for follow-up

<a id="pS8"></a>

### S8 · Finite-order counterexamples to the conditional Sibson chain rule

The following proof is provided here to close the most important mathematical doubt left by the short submission text. It proves a **common obstruction**. The paper must still list the nine feasible reference classes and show that the Markov reference belongs to each, with support conventions. This argument alone says nothing about competitors that are not bounded above by that divergence. The question is in [Esposito, Gastpar & Issa, v3, §8, (167)](https://arxiv.org/pdf/2405.08352v3). Compare the local Theorem 1.

Fix $0<\alpha\ne1$ finite and write $p_x=P_X(x)$. Set $A(W)=\sum_w\| (p_x^{1/\alpha-1} P(x,w))_x\|_\alpha$, using the positive quasi-norm below one. The desired increment is $\Delta=\alpha\log(A(YZ)/A(Z))/(\alpha-1)$. Take $Z=1$ with probability $q$, $P(X=1\mid Z=1)=r$, and make $X,Y$ constant at $Z=0$. Let $W_x$ denote the conditional law of $Y$ at $(x,1)$ and $\bar W=(1-r)W_0+rW_1$. For $M=P_ZP_{X|Z}P_{Y|Z}$,
$$\exp((\alpha-1)D_\alpha(P\Vert M))=1-q+q\sum_{x,y}P(x\mid1)W_x(y)^\alpha\bar W(y)^{1-\alpha}.$$
Omit zero joint masses in this sum.

**Above one.** Let $q=r^{1/(\alpha-1)}$, take $(X,Y)=(0,0)$ at $Z=0$, choose $W_0=(1/2,1/2)$ and $W_1=(1,0)$. This uses exactly four atoms. The rare row contributes $q$ times the vector $v=((1-r)(1-qr)^{1/\alpha-1},r(qr)^{1/\alpha-1})\to(1,1)$. Splitting by $Y$ replaces $\|v\|_\alpha$ by $\|(v_0/2,v_1)\|_\alpha+v_0/2$. The increase has a strictly positive limit by strict Minkowski. The common contribution from $Z=0$ tends to one. Thus $\Delta=\Theta(q)$, whereas the sum in the display is $1+O(r)$ because both entries of $\bar W$ stay away from zero. Hence $0<D_\alpha=O(qr)$.

**Below one.** Take $q=1/2$, $(X,Y)=(1,0)$ at $Z=0$, and $Y=X$ at $Z=1$. This uses three atoms. Splitting the deterministic $Z=0$ row into two equiprobable $Y$ outcomes gives four without changing either objective. The marginals $p_x$ tend to $1/2$. Set $a=(1-r)p_0^{1/\alpha-1}$, $b=rp_1^{1/\alpha-1}$. Splitting the rare component at $Z=1$ replaces $(a^\alpha+b^\alpha)^{1/\alpha}$ by $a+b$. The decrease is asymptotic to $a^{1-\alpha} b^\alpha/\alpha$, since $b=o(b^\alpha)$. Both totals stay bounded above and away from zero. Thus $\Delta=\Theta(r^\alpha)>0$, while the sum is $(1-r)^{2-\alpha}+r^{2-\alpha}=1-O(r)$. Again $0<D_\alpha=O(r)$.

In both regimes $\Delta/D_\alpha\to\infty$. In particular the inequality fails for **every** minimization permitting $M$, on the very same distribution for a given order. The limits are for fixed order. They cannot be interchanged with the Shannon limit. This makes the ratio result cheap once the right examples are chosen and reduces the depth premium attached to the finite-order headline. The infinity classification and the worst-fibre assertions require their own arguments.

Publish the proved obstruction without waiting for the much wider classification



Ship the finite-order result with explicit feasible sets · IEEE TIT

- **Novelty 8** The corrected v3 question still fails simultaneously for every class containing the Markov reference
- **Hardness 5** The new two-regime short proof below removes much of the original burden
- **Domain 8** Resolves a stated information inequality question under common definitions
- **Obelisk 6** Shows why a scalar dependence cost cannot simply be added over stages
- **Scoop 8** A recent corrected problem statement and tiny alphabets invite parallel counterexamples
- **Supersession 4** The unbounded ratio survives finding fewer atoms, endpoint taxonomy is more exposed
- **Wait -3** Publish the proved obstruction without waiting for the much wider classification

<a id="pU2"></a>

### U2 · Learning a binary subspace by irreversible chains of spanning tests

All initial binary subspaces are allowed. An exact spanning test follows each coordinate addition. The minimum number of precommitted chains is the middle binomial coefficient. Feedback uses at most d+r(d−r) preparations for quotient rank r. At d=4 the adaptive optimum is five even with interleaving, versus six fixed.

The adaptive lower bound is floor(d²/4) divided by log₂(d+1). A logarithmic gap remains. Count fresh preparations, not queries, decoding operations or copies of unknown quantum states.

[Symmetric chain literature](https://www.sciencedirect.com/science/article/pii/S0097316501931978)

Package fixed versus adaptive costs · Algorithmica / Discrete Applied Mathematics

- **Novelty 6** Standard symmetric chains and binary basis exchange give the upper bounds. Every proper query being indispensable in this family is the specific obstruction.
- **Hardness 5** The two-instance witness is brief. Interleaved policies require a separate feasibility computation.
- **Domain 7** A concrete exponential adaptivity advantage is intelligible to query complexity and experimental design researchers.
- **Obelisk 10** Prices the act of obtaining the predictive quotient.
- **Scoop 5** Matroid learning is active. Irreversible chain access is narrower.
- **Supersession 7** Improved batch tests could remove the logarithmic gap and subsume a small-dimensional paper.
- **Wait 2** Prove or refute quadratic necessity before selling a general adaptive optimum.

<a id="pF03"></a>

### F03 · Sharp entropy bounds at fixed binary encoding width

For independent fair activation on a finite order, the entropy of the generated ideal is the sum of 2 to the negative strict upper count at each point. At full affine width m the minimum is min over b=1,…,m of b+(m−b)/2^b. At fixed optimal width d ≥ 1 with unrestricted number of points the minimum is 2−2^(1−2^(d−1)).

The full-width minimum restricts height. The second allows chains. Multiplicity of causes changes the law. An exact maximum of d is attained by an antichain.

[Szczesny, 2010, p. 4, convex differences](https://math.bu.edu/people/szczesny/Papers/PreLieIncidenceCategoriesTrees.pdf#page=4)

Publish with F08 under the same activation law · IEEE TIT / DMTCS

- **Novelty 6** Nested ideal differences are standard. The paired extremal problems add value, though their external priority remains unconfirmed.
- **Hardness 5** The topological ordering and the chain code are short once the probability law is fixed. This reduces the earlier depth estimate.
- **Domain 7** Gives coding theorists and combinatorialists exact examples separating fixed-width storage from expected information.
- **Obelisk 10** Prevents substituting the entropy of observations for exact memory.
- **Scoop 4** The specific activation measure is narrower than the general literature on random ideals.
- **Supersession 7** Biased laws and costs at fixed size and width are natural extensions.
- **Wait 2** Including gate prices gives an operational reason to study these elementary sharp bounds.

<a id="p02"></a>

### 02 · Binary constraint systems with finite unrestricted and Pauli dimensions

Finite binary linear constraint systems with Hermitian involution variables, pairwise commuting inside each equation and signed products. A central-commutator restriction has the signed Pauli minimum. Examples separate dimensions 4 versus 8 and 4 versus no Pauli realization. The explicit indexed family gives unrestricted 64ᵏ and Pauli 128ᵏ for positive integer k.

The resource is minimum operator dimension for exact relations. A dimension gap in a different positivity model does not substitute. Isolate the small systems and the ≤7-equation obstruction from the formal power-family evidence. A uniform rank obstruction replacing the small search would strengthen it.

[Cleve–Mittal](https://arxiv.org/abs/1209.2729) · [Cleve–Liu–Slofstra](https://arxiv.org/abs/1606.02278) · [Slofstra–Zhang](https://arxiv.org/html/2412.10305) · [Frembs v2, Appendix C](https://arxiv.org/html/2609.16490v2#A3)

Feature the 4 versus 8 example and rank theorem · Quantum / TQC

- **Novelty 8** Both minima are finite and small, unlike a mere impossibility or power amplification
- **Hardness 8** A general lower bound must exclude non-Pauli solutions and handle central commutators
- **Domain 8** Targets structural restrictions on perfect game strategies
- **Obelisk 8** Makes the resource penalty of the allowed operator class explicit
- **Scoop 7** Solution groups and small contextuality searches are active
- **Supersession 5** Commuting products are easily displaced by a smaller gadget or better ratio
- **Wait -2** Freeze the audited base gadget now, revisit optimal size separately

<a id="pU3"></a>

### U3 · Order-eight subgroup gauging detects a restriction-invisible twist

For the specified C76 class of Q₈ × C₂, every order-eight subgroup detects the twist by simple-object fusion after gauging for all enumerated boundary choices. Quaternion subgroups change simple counts. The abelian three change the invertible group from Klein four to cyclic order four.

The exact census reproduced. Check the cocycle representative, marking and coverage of the boundary choices against the general formula. The remaining eleven proper subgroups agree only on the data tested.

[Lin, Wang and Zheng, November 2026](https://arxiv.org/abs/2611.40806)

Join M02 to the full boundary census · Quantum / J. Math. Phys.

- **Novelty 6** The general formula is public. The seven-subgroup pattern and the difference from restriction survive as a specific application.
- **Hardness 7** Double-coset, cochain and stabilizer choices complicate a finite calculation. Exact arithmetic guards the census.
- **Domain 6** A concrete detector is useful for higher symmetry and topological phases.
- **Obelisk 7** Separates two operational tests of an otherwise hidden class.
- **Scoop 7** The general formula is recent enough to invite rapid worked applications.
- **Supersession 7** A packaged census over all groups of this order could absorb this example.
- **Wait -1** Complete the convention check quickly. Do not delay for a general classification.

<a id="pD11"></a>

### D11 · Minimal predictive state of guarded adjacent transvections at every length

Take any alternating bilinear form B over the binary field on an ordered basis of n vectors. Degenerate forms are allowed. For named adjacent positions holding x,y, output B(x,y). A zero leaves the frame fixed. A one replaces the pair by (x+y,x). For arbitrary finite sequences of such requests, the minimal predictive state is the following record. Begin with singleton intervals. Merge adjacent intervals if their cross pairing has any nonzero entry. Store the final cuts and the restrictions of B within each final interval. Two preparations agree on every response word exactly when these records are equal.

**Why the converse is hard.** No move can cross a cut between final neighbors. Remote entries are never queried. This proves sufficiency. For necessity the endpoint induction keeps a triangular form with diagonal one, upper entries B and lower entries zero. Its symmetrization is B. In a frame with active adjacencies, attainable last vectors span the whole space even under the specified positive linear constraint on the first vector. Apply this on opposite sides of each proposed merge. Query pairs of exposed basis vectors, undoing each active move by two more moves, and restore both child frames. The resulting rectangle recovers each intervening pairing. Induct up the merge tree. The quotient proof also shows how a failed endpoint span would create a counterexample. This induction, including the descent to a simple path, is the independent referee check to commission. The port law must preserve the position order on failure.

For block sizes $a_1,\ldots,a_r$ the free dimension is $D=\sum_{j>i+1} a_i a_j$. Write $f_m$ for the number of fully merged tables of size m. Each composition accounts for $2^D\prod_i f_{a_i}$ tables and $\prod_i f_{a_i}$ predictive states. Subtract all proper compositions from $2^{\binom n2}$ to obtain $f_n$. The seven-slot count is 1,771,437 predictive states among 2,097,152 tables. The concurrent direct census checks both partitions through seven. The present audit independently checked up to six and recomputed the recurrence through ten. Counts.

**Closest verified comparison.** Brown and Humphries study orbits of vectors under a transvection group. Sjöstrand’s December 2023 survey of the binary orbit results in Theorems 1.2–1.3 includes Janssen and Seven, then develops the dual action. These use a given family of directions. Here the ordered frame changes under each successful request, and the object classified is indistinguishability of different initial forms under all legal observation words. The orbit classification alone supplies neither the silent-cut quotient nor the restoring learner. I found no exact match in this focused late screen. [Brown–Humphries](https://groupoids.org.uk/pdffiles/brown-humphries1.pdf) · [Sjöstrand](https://arxiv.org/pdf/2312.03933#page=2).

Review the endpoint induction now and lead the architecture paper without waiting for unrestricted moves

[Sjöstrand, *Orbits under dual symplectic transvections*](https://doi.org/10.1016/j.laa.2025.02.010) · [Seven, *Orbits of groups generated by transvections*](https://arxiv.org/abs/math/0303098) · [Navas and Nelson, *On symplectic quandles*](https://arxiv.org/abs/math/0703727)

Lead the execution paper with the endpoint lemma · TCS / Journal of Algebraic Combinatorics

- **Novelty 7** A block classification resolves the internal all-length conjecture beyond finite partition refinement
- **Hardness 8** Endpoint spanning under an anchored functional is substantially stronger than an orbit-size count
- **Domain 7** An explicit minimal quotient links transvection actions and finite-state observation
- **Obelisk 10** Gives both a restoring learning procedure and an exact cost under a declared operation
- **Scoop 4** Silent failure and named positions define a narrow model
- **Supersession 4** A generalization to other guards should preserve this sharp classification
- **Wait -2** Review the endpoint induction now and lead the architecture paper without waiting for unrestricted moves

<a id="pF02"></a>

### F02 · Minimum reusable records for a binary detector under transvections

On a finite nondegenerate alternating binary space with any allowed axes, include every word of length at most h. Join the detector and axes by pairing one. If reachable vertices within h steps span rank r, exactly 2^r different records are required on the full space, even with arbitrary deterministic encoders.

The graph computes a specialised observability space. Count occupied cosets on a restricted input set. An advance choice of the word removes the example’s exponential requirement.

[Petreczky, Wisniewski and Leth, 2016, observability methods](https://arxiv.org/abs/1605.04414)

Pair with 11 and D11 · Systems & Control Letters / IEEE TIT

- **Novelty 6** Finite-horizon observability is established. The rank formula via axis distance and exact occupied alphabet is the narrower contribution.
- **Hardness 6** Pulling back the detector and proving both directions for arbitrary record maps require matching operational and algebraic arguments.
- **Domain 7** Finite-state prediction and switched-system observability give clear audiences.
- **Obelisk 10** Explains why the timing of the choice can force a full memory.
- **Scoop 4** Transvection-restricted prediction has fewer direct comparators than general realization theory.
- **Supersession 5** A broader family of low-rank updates could include this case quickly.
- **Wait 2** The comparison with reversible storage in 11 removes a central ambiguity about physical cost.

<a id="pS11"></a>

### S11 · Vector versus operator values on full even Pauli shells

The doubled cube is the disjoint union of two Boolean cubes viewed as the coordinate incidence form. The full weight-two shell has a Gram relaxation value at least $29^{-1/2}$ and a signed operator value at most $(3/r)^{1/4}$. The proofs of the floor, operator ceiling, and even-weight lift survive this reading. The floor uses valid orthogonal representations on the four pair classes. The real Gram matrix in the operator proof has zeros on nonincident cross entries from the self-adjoint/skew-adjoint distinction and commutation, and the nuclear-norm bound follows from the two positive semidefinite matrices. The unordered-pair tensor product counts each diagonal comparison an odd number of times at even weight. The padding argument restricts to a common parity of comparison with the pad, then applies sign averaging and right multiplication by a unitary. The ordered tensor statement in the supporting remark needs clearer wording. Duplicating the valid unordered factors and adding copies of the handle on diagonal slots preserves orthogonality. A product of the corresponding four-sign comparisons over ordered pairs would instead square every off-diagonal factor and would not detect the edge by its total sign. Doubled-cube proofs

For any shell anticommutation graph $H$, $W^2=1/\vartheta(\bar H)$. If $K$ ranges over the compact convex set of Gram matrices with unit diagonal and zeros on the edges of $H$, then minimax gives $W^2=\max_K\min_q q^{\mathsf T}Kq$. For one such representation, the convex-hull distance is at least the projection onto any unit handle. If the distance is positive, the normalized closest point defines a handle whose minimum projection equals the distance. The global maximum distance is positive since the orthonormal basis representation is feasible. Lovász's handle formula for $\bar H$ gives the best minimum absolute projection, and changing individual vector signs makes all its projections nonnegative without affecting orthogonality. [Lovász, Orthogonal Representations and the Theta Function, Thms. 6.1.1–2](https://lovasz.web.elte.hu/kurzusok/orth-theta-16.pdf)

Let $J_r$ be the graph induced by the $N=r2^r=nr/2$ incident pairs $(x,i)=\{L_x,R_{x+e_i}\}$. Its degree is $D=2(r-1)(r-2)$. For $i\ne j$, an edge from $(x,i)$ to $(z,j)$ occurs exactly when $x+z=e_i+e_k$ or $e_j+e_k$ for $k\notin\{i,j\}$. Translations in $x$ and permutations of coordinates act transitively on vertices. Each unordered edge can be oriented so the first alternative holds, after which the same group can send $x$ to zero and $(i,j,k)$ to $(1,2,3)$. Thus the graph is edge-transitive as well.

Fourier transform in $x$ gives a symmetric $r\times r$ adjacency block for each character $t\in\{\pm1\}^r$. The diagonal is zero, and the $(i,j)$ entry for $i\ne j$ is $(t_i+t_j)\sum_{k\notin\{i,j\}}t_k$. Opposite sign classes decouple, and a same-sign class of size $b$ has constant off-diagonal entry $2(2b-r-2)$. Its constant-vector eigenvalue is $4a^2-2ra$ for $a=b-1$, and every other eigenvalue is at least $-2(r-2)$. For $r\ge3$ the minimum of the constant-vector eigenvalues is $\tau_r=-r^2/4+4\operatorname{dist}(r/4,\mathbb Z)^2$. All integers $0\le a\le r-1$ occur, and testing $a=1$ bounds this minimum by $-2(r-2)$. The graph therefore has least eigenvalue $\tau_r$. The regular vertex- and edge-transitive theta formula gives
\[
\vartheta(\bar J_r)=1-D/\tau_r\longrightarrow9,\qquad
\frac{\vartheta(J_r)}{|J_r|}=\frac1{\vartheta(\bar J_r)}\longrightarrow\frac19.
\]
The incident class alone reaches the asymptotically sharp vector floor $1/3$. The formula leaves the exact full-shell theta value open. [Sason, Jan 2023, Eq. (18) and Prop. 1(a), Eq. (25)](https://www.mdpi.com/1099-4300/25/1/104)

The existing operator proof also gives a squared-expectation bound. The moment comparison yields $\mathrm{tr}(M^2)\le n\sqrt{3r}$. For a pure state $u$, each cross incident entry is up to sign $\langle u,iP_vP_wu\rangle$, and each undirected pair contributes twice to $\mathrm{tr}(M^2)$. By convexity, the largest squared-expectation sum over density matrices is attained on a pure state. Hence $\beta(J_r)/|J_r|\le\sqrt{3/r}$. The factor $3r$ in the fourth-moment proof can also be tightened to $3r-2$ by subtracting the diagonal sum $\mathrm{tr}(M^2)$ from the entrywise sum used for off-diagonal terms. Real Gram estimate

**Closest prior art and priority.** Xu, Schwonnek and Winter identify the weighted theta body and the Pauli commutation index in their 2024 paper, Prop. 3 and Thm. 6. Hastings's 2024 §III.4 asks whether theta can be arbitrarily larger than the same graph invariant $\Psi=\beta$. The unbounded ratio alone is already implied by the exact lexicographic product law in Xu et al., Thm. 18, together with the stated theta product law and the seed $C_5$ with $\beta=2<\sqrt5=\vartheta$. The normalized theta of those powers goes to zero. The doubled-cube result has the stronger fixed positive normalized theta and vanishing normalized beta, with the exact theta limit above. Stempin, Llorens and Huber's Aug 2026 lexicographic examples compare attainably large Pauli expectations against fractional coloring. Those examples address a different bound. [Xu, Schwonnek and Winter, Apr 2024](https://arxiv.org/html/2308.00753) · [Hastings, Feb 2024, §III.4](https://arxiv.org/html/2402.14752#S3.SS4) · [Stempin, Llorens and Huber, Aug 2026](https://arxiv.org/html/2608.20113)

A closer operational comparison is Xu, Ye, Wang, Koßmann, Winter and Schwonnek, *Optimal strategies for shadow tomography with limited resources*, submitted Aug 9, 2026. Eq. (2) defines $\delta=\min_q\max_\rho\sum_iq_i|\mathrm{tr}(\rho U_i)|^2$, and Thm. 1 gives the upper bound $1/\vartheta(\bar H)$. Jensen and $t^2\le t$ for $0\le t\le1$ give $G^2\le\delta\le G$ for every shell. For the vertex-transitive $J_r$, $\delta=\beta(J_r)/|J_r|$ by symmetrizing $q$. Thus the full shells and the incident graphs both give explicit families where the theta upper bound stays positive while the operational shadow parameter vanishes. The prior paper gives the antiheptagon as a finite example without this asymptotic behavior. No earlier instance of the fixed-positive normalized theta and vanishing normalized beta pattern was located in the screened papers. [Xu et al., Aug 2026, Eq. (2), Thm. 1 and following discussion](https://arxiv.org/html/2608.08429v1)

The all-even theorem already stands on its own once the representation and exponent checks close



Split BR12 and correct the sign quantifier · CMP / Quantum

- **Novelty 8** The normalized theta stays positive while the normalized commutation index vanishes, beyond a bare ratio
- **Hardness 8** Fourth moments, a global signing and a higher-shell lift all matter
- **Domain 8** A scalable failure of a familiar vector relaxation interests quantum optimization
- **Obelisk 8** Exposes the extra cost of representing tests by real operators on one system
- **Scoop 7** Recent anticommutation graph work makes alternate constructions plausible
- **Supersession 5** A better exponent is accessible, separation at every fixed even weight is durable
- **Wait -3** The all-even theorem already stands on its own once the representation and exponent checks close

<a id="pB08"></a>

### B08 · Low-dimensional informational dominance without conjugate degradability

- **B08 informational degradability.** Hirche's October 2026 Corollary 5.2 already obtains single-letter capacities for nondegradable Werner–Holevo complements with $1/2\le x<4/7$ from complete domination. Lead with rational dimensions $(d_A,d_B,d_E)=(2,3,3)$, the explicit non-conjugate-degradability certificate, and qubit-output rigidity. I independently verified that the printed Stinespring matrix is isometric, the partially transposed complementary Choi test is exactly $-8772524/2313441$, and the maximum-mixed-input coherent information is $0.1564365196$ bits/use. The exact complete variance and Farkas certifications appear below. For larger **input** dimensions zero-padding requires a separate channel construction. Output-only padding preserves the intrinsic smallest example. Treat the qubit-output entropy-rank argument separately and source the rank-two classification. **Ratings** 7 / 8 / 8 / 5 / 7 / 6 / −2. Local draft · Independent witness arithmetic · [Hirche, §5 and Corollary 5.2](https://arxiv.org/html/2610.03706v1#S5) · [Zhu–Wang, variance order](https://arxiv.org/html/2607.24693v2).

**B08 exact certificate.** I rebuilt the Stinespring isometry and both channels on matrix units from the displayed integers. Using the lift table as candidate data, I checked unitality, adjoint preservation, unbiasedness on all matrix units, and positive-definite identity outputs for both channels. The \((a,jk),(b,pq)\) entry of the variance-defect Choi matrix is
\[
\operatorname{Tr}\bigl[E_{jk}^{\dagger}\mathcal N^c(E_{ab})E_{pq}\bigr]-
\operatorname{Tr}\bigl[J(E_{jk})^{\dagger}\mathcal N(E_{ab})J(E_{pq})\bigr].
\]
Exact rational Schur-complement elimination certifies that the \(18\times18\) matrix is positive semidefinite of rank six. Zhu–Wang Proposition 3.4 and Theorem 3.5 give \(\mathcal N\succeq_{\rm cRE}\mathcal N^c\). Comparing a joint state to the product of its marginals gives informational degradability. Separately, the \(9\times9\) Farkas dual is positive definite and its trace against a hypothetical positive degrading Choi matrix would equal \(-743264/771147\) by the interpolation and trace-preservation equations. This argument includes complex degrading Choi matrices. The independently checked complementary Choi partial-transpose quadratic form is \(-8772524/2313441\), which excludes conjugate degradability in every output basis. Exact variance and Farkas checker · Separate isometry and NPT checker · [Zhu–Wang, §3](https://arxiv.org/html/2607.24693v2#S3).

**B08 priority and minimality.** Hirche already proves complete domination and nondegradability of Werner–Holevo complements for \(1/2\le x<4/7\). His primal is \(\Lambda_x(X)=(1-x)X+(x/2)(\operatorname{Tr}(X)I-X^T)\) and its partial transpose has a negative antisymmetric eigenvalue \((3x-2)/6\) in the normalized Choi convention. Those examples exclude conjugate degradability too. Hirche's Example 5.4 also supplies qubit-input examples through complements of \(\mathcal L_{a,b}\), which are simultaneously nondegradable and non-conjugate-degradable in the certified corner. Their receiver dimension is four. The four primal Kraus operators \(V_0,V_1,|0\rangle\langle0|,|0\rangle\langle1|\) are linearly independent and have nonzero coefficients throughout that corner. Promote the rational example with dimensions \((2,3,3)\) and the optimal receiver dimension as a focused Quantum or IEEE Transactions on Information Theory paper. Qubit-output rigidity follows from concavity of coherent information and its zero value on pure inputs. If some pure input has full-rank qubit output and the minimal environment dimension exceeds two, an admixture opening a new environmental eigenvalue contributes order \(\epsilon\log(1/\epsilon)\) to the environment entropy while altering the qubit entropy by order \(\epsilon\). If every pure input has product Stinespring image, the range has a common tensor factor. With minimal environment dimension above two that factor must be on the qubit side, and mixed inputs have negative coherent information. Minimal environment dimension one is isometric. For qubit input and minimal environment dimension two, the Wolf–Pérez-García normal form gives either degradability or antidegradability. A strictly antidegradable member off their shared boundary has negative coherent information on some mixed input, while the boundary is also degradable. For input dimension three, express the range as the orthogonal complement of \(\cos\theta|00\rangle+\sin\theta|11\rangle\). When \(\theta<\pi/4\), the equal mixture of \(|10\rangle\) and \(\sin\theta|00\rangle-\cos\theta|11\rangle\) has negative coherent information. At \(\theta=\pi/4\), local unitaries take the omitted vector to the singlet, leaving the symmetric subspace with swap-equivalent channels. For input dimension four the full two-qubit range allows the environment to vary while the receiver stays pure. This gives minimal input and receiver dimensions. An extension to larger input dimensions needs a separate argument. [Hirche, Corollary 5.2 and Example 5.4](https://arxiv.org/html/2610.03706v1#S5) · [Wolf–Pérez-García, §III](https://arxiv.org/html/quant-ph/0607070#S3).

Pair a verified certificate with the output-dimension rigidity argument before claiming priority



Publish the minimal receiver and certificates · Quantum / IEEE TIT

- **Novelty 7** Hirche has nondegradable examples while the rational qutrit receiver improves the four-dimensional qubit-input example
- **Hardness 8** The rank-six variance certificate and separating matrix complement the analytic rigidity argument
- **Domain 8** Small channel classifications sharpen single-letterization hypotheses
- **Obelisk 5** A useful control for comparing records across channels
- **Scoop 7** Domination criteria and new examples appeared in 2026
- **Supersession 6** A family of minimal channels could absorb a single instance
- **Wait -2** Pair a verified certificate with the output-dimension rigidity argument before claiming priority

<a id="pF07"></a>

### F07 · Predictive memory, implementation and information under one experiment

Fix the same domain, family of future questions, representation class, law and cost unit. Quotient by equality of future answers first. For the two-level model compute support, differences, entropy and AND costs on this common domain. Reversible extensions and sharp quantum implementations have additional hypotheses.

This is a synthesis row. There is no theorem freely converting entropy to reversible storage, samples, gates or physical work.

[Witsenhausen, 1976](https://doi.org/10.1109/TIT.1976.1055607) · [Bluhm, Rauber and Wolf](https://arxiv.org/abs/1708.04898)

Use as the synthesis with 11, without counting an extra discovery · IEEE TIT / Quantum

- **Novelty 6** The joint comparison is useful. Counting every imported theorem as novelty here would double count 11 and F01–F08.
- **Hardness 7** Matching the promises and constructing a common experiment across models is demanding. Parts remain separate.
- **Domain 8** Exact compression and information preservation have applications in both information theory and quantum measurement.
- **Obelisk 10** This is the organizing paper for the architecture.
- **Scoop 4** Separate ingredients have active literatures, while the entire combination is specialised.
- **Supersession 5** A general operational framework could absorb the vocabulary. Sharp quantitative examples are more durable.
- **Wait 3** Finish a shared example and units table before publishing the architecture.

<a id="pS5"></a>

### S5 · Supersaturation above binary symplectic blocking thresholds

Let $V=\mathbb F_2^{2m}$ with fixed nondegenerate alternating $B$, $q=2^m$, $M=(q+2)(q-1)/2$. A hyperbolic line is a triple $\{x,y,x+y\}$ with $B(x,y)=1$. Write $Z_Q$ for the $M$ nonzero zeros of a polar-compatible hyperbolic $Q$, $T(S)$ for the number of these lines in $S$, and $\delta(S)$ for the least symmetric difference from any $Z_Q$. Theorems A–B prove for $|S|=M+1$, $m\ge 2$, and $1\le k\le q/4$ that the minimum of $T(S)$ under $\delta(S)\ge 2k-1$ is $kq(q+2)/8-k(k-1)$. Conversely at or below this budget there is a unique $Z_Q$ within $2k-1$. Equality requires $k$ nonsingular additions and $k-1$ singular deletions, all cross pairings one, no addition equal to the nonorthogonal sum of two deletions, and no hyperbolic line contained in the additions. The last condition follows from cross pairings if $k\ge 2$. Theorems A–C

**Direct antecedent for the zero-line boundary.** For $C=(V\setminus\{0\})\setminus S$, $T(S)$ counts hyperbolic lines missed by $C$. The $T=0$ optimization is exactly the minimum point-blocking problem for nonisotropic lines in $\mathrm{PG}(2m-1,2)$. Das, De Bruyn, Sahoo and Sastry, published 7 April 2026, explicitly give this minimum blocking problem as Theorem 4.8 for all field orders. This is the same extremal parameter, with the paper's field order equal to 2 and our $q$ equal to $2^m$. The publisher only supplied the abstract and theorem locator, so the full all-rank equality wording remains unverified from that source. M06 already cites the paper for the binary code and should cite Theorem 4.8 by name beside its extremal proposition. [Das et al., *Binary code generated by the hyperbolic quadrics*, abstract and Theorem 4.8 locator](https://link.springer.com/article/10.1007/s10623-026-01803-3)

At $m=2$ the equality classification is **known after translation of notation**. Sahoo and Sastry's 2014 manuscript, published in 2016, notes the exceptional minimum of six blockers in $\mathrm{PG}(3,2)$ after Theorem 1.3. Sahoo and Sahu's 2019 Theorem 1.9(i)–(ii), online 2018, gives the same six-point minimum and all its cases. For a fixed hyperbolic quadric it allows the six exterior points or a set determined by one of the nine quadric points $w$, through its two generators and its unique outer tangent. This gives at most ten blockers, already supplied by the ten distinct polar-compatible hyperbolic quadric complements. Thus the nine-point maximum and equality in M06 for $m=2$ are covered. [Sahoo–Sastry, §1.2 and Theorem 1.3](https://www.isibang.ac.in/~statmath/eprints/2014/9.pdf#page=5) · [Sahoo–Sahu, published metadata](https://doi.org/10.1515/advgeom-2018-0009) · [Sahoo–Sahu, author's copy, Theorem 1.9](https://www.researchgate.net/publication/326541794_Blocking_sets_of_certain_line_sets_related_to_a_hyperbolic_quadric_in_PG3_q)

**Remaining delta.** The positive-line theorem determines the minimum number of lines missed by a set of **one point fewer** than the minimum blocking size, constrained by distance from every optimal blocker. It also inverts the budget to obtain existence of a nearby quadric. At $q=8$, the first four shell minima inside the workspace are 10, 18, 24 and 28. Samotij and Sudakov minimize the number of unrestricted additive triples in subsets of abelian groups, recovering a binary group threshold of $N/2$ for avoiding all such triples, versus $N/2+q/2-1$ here for avoiding just nonorthogonal triples. Their counts do not identify how many triples satisfy $B(x,y)=1$. The 2025 De Bruyn–Pradhan–Sahoo near-minimum paper covers external lines to one fixed quadric. Here both external and secant lines of a fixed polar-compatible quadric occur over (mathbb F_2), and the objectives vary distance over all compatible hyperbolic quadrics. [Samotij–Sudakov, *The number of additive triples in subsets of abelian groups*](https://people.math.ethz.ch/~sudakovb/additive-triples.pdf) · [De Bruyn–Pradhan–Sahoo, abstract](https://cdm.ucalgary.ca/article/view/73655)

**The manuscript understates the proven range.** Its conclusion calls $q/4<k\le  q/2$ open. The later QB.Table.halfLaw, halfIntrinsic and QB.Space.halfClose cover every $1\le k\le q/2$ for $q\ge 16$, with minimum, witnesses, equality and localization. The Lean-checked rank-six theorem gives the missing $q=8,k=4$ case with minimum 28 and a unique base at distance seven. At $q=4,k=2$ M06 already gives the numerical minimum 4. Here 45 sets at distance five also score 4, so the radius-three localization and general equality clause do not extend. $q=4,k=3$ is outside $k\le q/2$. The later first outlying shell $q\ge16,\ \delta\ge q+1$ has corrected minimum $q^3/16-q/8$, equal to 254 at $q=16$, while continuation of the half-radius polynomial would give 252. The immediately preceding shell minimum at $q=16,k=8$ is 232. Replace the obsolete conjecture and cite or include the later proofs before submission. Half-radius declarations · Saved axiom receipt · Rank-six radius-seven theorem · Corrected next shell and reconstruction

**Verified package boundaries.** The checked ship source and both archived TeX members have SHA-256 8e699c6a5599a6b2a42f8151eb9b593448e7da75802830e1d726128d14c413bb. The two ship PDF copies match. Manuscript §8 points to QB.ProfileTable.allK, intrinsicLaw, QB.Space.radiusClose and QB.witnesses, with matching declarations and ordinary axiom footprints recorded in the v7 registry. The arXiv bundle includes the TeX and an ancillary arithmetic checker. The Hexagon zip contains the TeX only. Standalone kernel replay requires separately gathering the formal sources and dependencies. The shipped checker log includes finite $m=2$ enumeration and $m=3$ equality counts. These checks were inspected without replay. The discovery index's sibling BR08 records the same main theorem and old range in the abstract, with a different blob. Full sibling text was unavailable in the local ship checkout. Ship formalization section · v7 declaration registry · BR08 reconciliation

Merge the stronger half-range now, impose a short stop on the next shell



Replace stale range and include exceptions · JCTA / Designs, Codes and Cryptography

- **Novelty 8** Positive-line minima beyond the blocking threshold survive the known zero case
- **Hardness 8** Localization, exact edit counts and the low-rank failures require separate machinery
- **Domain 7** A natural supersaturation question for finite geometry
- **Obelisk 6** Controls the allowed incidence patterns behind operator examples
- **Scoop 7** Recent polar-space enumeration and blocking results are close
- **Supersession 6** The current manuscript is already behind the internal half-range result
- **Wait 2** Merge the stronger half-range now, impose a short stop on the next shell

<a id="pB03d"></a>

### B03d · Redundancy forced by a logical Singer cycle on a returned check list

- **Check-list redundancy under a logical Singer cycle.** For a binary stabilizer code and a physical coordinate permutation acting as $\operatorname{diag}(A,A^{-T})$ with $A$ Singer of order $2^k-1$, any returned indexed check list has at least $n$ entries, or at least $k$ redundant checks. For an independent list with return period $t$ and $m=(2^k-1)/\gcd(2^k-1,t)$, the claimed conditions are $\varphi(m)\mid k$ and $(\mathbb Z/m)^\times=\langle2,-1\rangle$. The character identity follows by filtration and duality. The multiplicity argument relies on the two distinct reciprocal Frobenius orbits when $k\ge3$, and needs only cyclic equivariance of the list. Lead with the redundancy and exact odd-$k$ period consequence. These are check-presentation statements and do not imply hardware latency. **Ratings** 8 / 7 / 7 / 7 / 7 / 4 / −2. Local proof and examples · [Koh et al., related characteristic-polynomial obstruction for self-dual CSS permutation groups](https://arxiv.org/html/2609.19250v1#S3.SS3).

**B03 and B10 under the November automorphism no-go.** Zhan–Ye–Deng Theorem 2 forbids the full logical Clifford group on \(k\ge2\) prime-dimensional encoded sites, even allowing sitewise Clifford factors in addition to physical permutations. It uses a prime-order gate preserving no logical Lagrangian. The B03 subgroup \(\operatorname{diag}(g,g^{-T})\) preserves both standard Lagrangians. Its Singer cycle is compatible with the theorem, which imposes no indexed-check return period. B10 asks whether the smaller operation \(P_\pi H_M\) can have nonzero off-diagonal blocks in the fixed logical frame under the B03 subgroup. The full-Clifford no-go leaves that question open. Theorem 1 concerns Clifford gadgets on a single fixed physical partition and a full logical Clifford target. Kuehnke–Eisert's collective diagonal action and Prakash's multilinear radical impose no analogous subset-Hadamard or Singer restriction. Keep B10's classification-free sector-exchange theorem and \(k=2\) boundary as a short mathematical note. [Zhan–Ye–Deng, Theorems 1–2](https://arxiv.org/html/2611.29430v1) · [Kuehnke–Eisert, Theorem 22](https://arxiv.org/html/2612.16818v1#S3) · [Prakash, Theorem 3.4](https://arxiv.org/html/2612.00424v1#S3).

Check small k separately and state the independent-list return convention explicitly



Add the cyclic obstruction to the finite paper · IEEE TIT

- **Novelty 8** The invariant concerns a returned indexed presentation beyond abstract code automorphisms
- **Hardness 7** Reciprocal Frobenius orbits and the filtration constrain integer permutation characters
- **Domain 7** Relevant to symmetric syndrome extraction and repeated check schedules
- **Obelisk 7** Measures the cost of returning a chosen representation
- **Scoop 7** The Singer-cycle proof behind small optimal codes makes this accessible to the same specialists
- **Supersession 4** General abelian actions could absorb this case without erasing its order obstruction
- **Wait -2** Check small k separately and state the independent-list return convention explicitly

<a id="p09"></a>

### 09 · Parity fibres of bipartite equality tables

Count distinct equality tables for two labelings with at most q labels at one prescribed row and column parity record. For large N×N the last switching scale is N/(ln N−2 ln ln N+c_N+o(1)), c_N=ln 2 for N even and ln 4 for N odd. For min(m,n)≥12q ln(2q), q≥3, the maximizing difference vector has constant bit [q even][m≡n mod 2].

Huq counts unrestricted tables. Parity-conditioned maximizers require uniform suppression of split records, sign control at moving transitions and ties. Promote the rectangular proof with the square switches. The constant 12 is sufficient.

[Huq, *Compositions of Graphs Revisited*, §3](https://arxiv.org/pdf/0704.3821#page=3) · [East and Vernitski, *Ranks of ideals in inverse semigroups of difunctional binary relations*, §2](https://repository.essex.ac.uk/18764/1/East_Vernitski_Dec_2016.pdf) · [Belmonte et al., *Odd chromatic number of graph classes*, §1](https://onlinelibrary.wiley.com/doi/full/10.1002/jgt.23200)

Submit switches and rectangles together · EJC / JCTA

- **Novelty 8** The every-switch theorem and parity-dependent final constants exceed unrestricted counting
- **Hardness 8** Uniform dominance through a moving saddle and boundary ties are technically substantial
- **Domain 6** Specialist enumerators will value sharp constants after motivation is made clear
- **Obelisk 5** A concrete finite-record model with little dependence on the physical framework
- **Scoop 3** Few direct investigators of capped parity fibres surfaced
- **Supersession 3** A sharper residual term preserves both leading constants and the switch theorem
- **Wait -2** Check the analytic uniformity and release without the unrelated score-59 search

<a id="pS6"></a>

### S6 · Tripartite Rényi multi-entropy of fermionic Gaussian states

**Exact result and controls.** M12.main.1–5, T194 and audit_em_p3 concern the four-copy expectation with ((g_A,g_B,g_C)=((12)(34),(13)(24),e)) in party-grouped Fock coordinates. With $\mathcal E_X=\operatorname{Tr}\rho_X^2$, $\mathrm{GM}^{(3)}_2=-\tfrac12\log[Z^{(3)}_2/(\mathcal E_A\mathcal E_B\mathcal E_C)]$. The normalized single-particle Slater determinant $(c_A^\dagger+c_B^\dagger+c_C^\dagger)|0\rangle/\sqrt3$ yields (Z=1/9) and all three purities (5/9). There are nine admissible terms of weight (1/81). The ratio (81/125) gives the claimed $\tfrac12\log(125/81)$. The three-mode even Bogoliubov state also gives (1/9). Its ordinary tensor invariant is related to W by local occupation-bit and phase unitaries, so its coincidence provides a parity-sector control. Vacuum padding is valid because the contractions and purities factor over product factors. The independent exact enumeration also gives $Z_3=14/6561$ for both W states, $Z_2=1/8, Z_3=1/256$ for the equal-weight even dimer, and $Z_2=1/7$ for the four-term ((2,1,1)) even witness. The latter has purities (19/49,29/49,29/49) and ratio (16807/15979>1). Manuscript results Independent replica enumeration

**Prior art and convention.**

- Gadde, Krishna and Sharma explicitly compute the equal W state’s three one-party spectra and order-two and order-three contractions, 2022 preprint and *Physical Review D* 106, 126001. Their displayed $S_2^{(3)}[W]=\log 9$ uses the convention without the newer factor (1/n), so it is exactly the same $Z_2=1/9$. Their (n=3) table also contains (14/6561). Gadde, Jain, Krishna, Kulkarni and Sharma extend the calculation to generalized W in §4, *JHEP* 02 (2024) 025. The mathematical step that settles the literal fermionic question is recognizing W as a one-particle Slater determinant. The numerical value and state should be attributed to the earlier work. [2022 original, Eq. (23) and the table following it](https://arxiv.org/html/2206.09723v3) [Generalized W, 2024, §4](https://doi.org/10.1007/JHEP02(2024)025)
- Hugo A. Camargo and Mitsuhiro Nishida ask about fermionic vanishing in §6 of *Genuine Multi-Entropy of Fully Symmetric Gaussian States* (September 25, revised October 12, 2026). M12's bibliography reports a different title and author given name for the same arXiv identifier. Camargo, Norihiro Iizuka and Nishida, December 9, 2026, prove the bosonic all-partition low-index collapse by Fourier phase sectors, give an explicit negative bosonic (n=3) example in Eq. (20), and say in §10 that an analogous fermionic determinant exists while disconnected-region Jordan–Wigner strings complicate merging. Their December paper leaves the sharp fermionic bound and sector problem open. [September §6](https://arxiv.org/html/2609.30754v2#S6) [December §§3–5, 10](https://arxiv.org/html/2612.15680v1)
- An exact independent bridge predates M12. If $R(\rho_{AB})_{(a,a'),(b,b')}=\rho_{ab,a'b'}$, contraction of (C) gives $Z=\operatorname{Tr}[(R R^\dagger)^2]$. Normalizing the vectorization of $\rho_{AB}$ gives the Rényi reflected entropy $S^R_{2,2}$. Thus $\mathrm{GM}^{(3)}_2=\tfrac12(S^R_{2,2}-I_2(A:B))$ with $I_2=S_2(A)+S_2(B)-S_2(AB)$. Berthière and Gaudin prove the exact dihedral/realignment bridge, including W checks, in Eqs. (12), (40)–(41) and Appendix B.2. Their preprint is August 2025, published 2026 and last revised November 25, 2026. Berthière and Parez already compute the same unnormalized polynomial in gauge-invariant free fermionic Gaussian states, their $\exp(\mathcal E_{2,2})$ in Eq. (23) with Eqs. (21)–(22). Inserting W's restricted correlation matrix into Eq. (21) gives the doubled one-party matrix [[2/5, 1/5], [1/5, 3/5]] in their convention, reflected purity (9/25), and (Z=(5/9)^2(9/25)=1/9). This is an exact determinant overlap on the number-conserving subclass. The general paired-state Majorana determinant and its Schur form are specific residual claims. [Berthière and Gaudin, §§II and IV, Appendix B.2](https://arxiv.org/html/2509.00593v4) [Berthière and Parez, September 2023, §III.A](https://arxiv.org/html/2307.11009)
- Yang, Falstin and Dai (December 14, 2026) identify the exact four-replica order-two invariant with the reflected-entropy contraction in §II.2 Eq. (10) and Fig. 2(c). They explicitly write $h_{2,2}=2G_2^{(3)}$. Their free-fermion determinant uses the spin structure inherited from continuum gluing. Their numerical and analytic bulk results concern the von Neumann Markov gap of 2D gapless systems. Harper, Takayanagi and Tsuda (2024) §4.2.1 Eqs. (169)–(178) already distinguishes spin structures and changes a replica twist sign, and Harper, Mollabashi, Takayanagi and Tasuki (2025) §II.3.1 and §V calculate positive critical-Ising excess and compare a spin-chain calculation. One should claim correspondence of the specific lifts only after matching boundary conditions and the operator algebras. A discrete fermionic plaquette holonomy by itself does not identify the continuum spin sum or the disconnected-region spin partial trace. [Yang, Falstin and Dai §§II.1–2](https://arxiv.org/html/2612.23129v1#S2) [Harper et al. 2024 §4.2.1](https://arxiv.org/html/2401.04236v3#S4.SS2.SSS1) [Harper et al. 2025 §§II.3.1, V](https://arxiv.org/html/2506.10396v1)

**Residual proof and publication risks.** M12.main.1 gives a real (2N)-dimensional determinant on the (AB) covariance and a small Schur ratio in $Y=\Gamma_{BB}+\Gamma_{A,B}^T(I+\Gamma_{AA})^{-1}\Gamma_{A,B}$. The W calculation alone cannot distinguish this formula or spin lift from the ordinary tensor invariant. At order two, the parity constraint suffices for the local sign argument. State explicitly that the fully $\mathbb{Z}_2$-graded permutation without the manuscript’s compensating sign is a different calculation. Define the Grassmann matrix $M_0$ and its ordering in the human proof, and show the general trace-to-Pfaffian equality, spanning both parity blocks. The Lean source lists exact finite Fock/determinant comparisons, a parity cancellation and general matrix lemmas. Those checks establish their stated algebraic obligations. A general CAR/Pfaffian determinant theorem connected to the Fock definition was not located in this source audit. The package's Loewner core equivalent_block_exact_invariance assumes invertible square-root and (S-iJ) factors. The final arbitrary-mode statement also needs the density/compactness argument yielding an exact dimension-preserving limit at singular (S), the resulting real skew contraction, and its pure Gaussian dilation. The source's two paragraphs on the sharp bounds omit the explicit ordered-simplex identity and much of this bridge. Retain machine-checked sublemmas as evidence and export the connecting arguments. No Lean build or packaged fixture replay was used. Manuscript method and verification Lean reduction assumptions

**Precise amendments.** The ratio (81/125) is the claimed global minimum ratio and the maximum of $\mathrm{GM}_2$. Its numerical entropy in nats is approximately (0.216932). Keep the negative sign witness scoped to pure definite-parity states with a one-mode party. The (n=3) examples use the numerical tensor-contraction convention and have elementary antecedents: W's tabulated value gives $\tfrac1{12}\log(2187/196)$ after normalizing, and the equal-weight even Gaussian dimer is a local Hadamard image of qubit GHZ, which gives $-\tfrac16\log 2$. A Bell-pair control has zero at both orders. The Gaussian identification supplies the cross-index collision, but universality across fermionic spin conventions needs its own proof. The stronger within-Gaussian equal-purity collision, with fixed magnitudes of local parity expectations but different $\varepsilon abc$, is stronger than the 2022 W versus GHZ comparison because the latter GHZ superposes fermion parities. The larger-mode frontier begins at ((2,2,2)), where two independent W copies already give $2\cdot\tfrac12\log(125/81)$ by multiplicativity. Test whether that value is an upper bound and whether nonnegativity survives. A classification of all extremizers at one-mode minimum is stronger than exhibiting an attaining W state.

Remove the rediscovery headline and send the checked extrema promptly



Lead with sharp extrema after repair · J. Math. Phys. / Quantum

- **Novelty 6** The W value is old and the determinant bridge has competition, sharp classes remain
- **Hardness 8** Schur reductions and equality over Bogoliubov states carry the technical weight
- **Domain 8** Direct connection to current multipartite entanglement questions
- **Obelisk 6** Supports the fermionic analysis without determining the architecture
- **Scoop 9** A December competing derivation shortens the available lead
- **Supersession 8** Additional entropy identities or optimization over wider classes could absorb special cases
- **Wait -3** Remove the rediscovery headline and send the checked extrema promptly

<a id="pS13"></a>

### S13 · Sharp escape length for monitored unitary routing on a hexagon

The device is a unitary on six orthogonal sites of dimension $d$, decomposed into matching operators $T_0,T_1$ with their specified routing. A word is escaping if its path cannot fit in an arc of three consecutive sites. Fairness excludes nonzero invariant subspaces supported on an edge. The escape effect is the sum of $K(w)^*K(w)$ over escaping length-$n$ words. The uniform horizon is $2d+1$ for the equality $\ker E_{2d+1}=S$, where $S$ is the span of arc-confined inputs. The routing example first escapes after $2d+1$ in every site dimension. M07 §§ on the horizon · BR06 standalone text

Krovi and Brun already isolate dark subspaces via invariant components invisible to a fixed vertex detector. Wang, Ren, Yin, Ziegler, Barkai and Tornow compare tracking and local monitoring of a small cycle and distinguish finite-run effects and asymptotically dark states. The parameter here is the first exact finite kernel stabilization for records of whether a path fits in any arc, with worst case over fair local routings of a prescribed site dimension. Neither source gives this horizon. The 2026 scan surfaced nearby monitoring work on codes, where the threshold is a fraction of qubits measured. [Krovi and Brun, Oct 2006](https://journals.aps.org/pra/abstract/10.1103/PhysRevA.74.042334) · [Wang et al., Feb 2024 preprint](https://arxiv.org/abs/2402.15843) · [Randomly Monitored Quantum Codes, June 2026](https://journals.aps.org/prxquantum/abstract/10.1103/6s65-ylvw)

**Proof repair.** Both written versions apply a split lemma that assumes $E_\lambda P E_\lambda$ and $E_\lambda Q E_\lambda$ are scalar on every eigenspace. The formal argument actually supplies this missing step. At a pair of phases maximizing the rank of the commutator map, differentiate the varying commutator image. Its derivative on any member of the commutant lies in the old commutator image. Compressing to a repeated eigenspace annihilates this image, forcing the response compression to commute with every endomorphism of that eigenspace, hence to be scalar. The formal chain includes tangent, TP.Uni.scalar, Lim.smooth, and the two-phase application around lines 2953–2960 before directedSharp and twoPortVisibility. Also replace “strict contraction” for the outer bounce by the actual conclusion that its spectral radius is strictly below one. Unit norm and spectral radius below one can coexist. Frame the all-$d$ lower bound as the written permutation construction with finite checks, with the exported comparator's clock_witness covering the cyclic shift existence at $d=1$. Palomar proof source · Unconditional upper bound

The formal source supplies the missing lemma and the independent entropy result need not delay it



Recover the scalarity step in BR06 · J. Math. Phys.

- **Novelty 7** Dark subspaces are old but a sharp 2d+1 uniform finite horizon survives
- **Hardness 8** Phase compression and exact kernel stabilization require more than graph reachability
- **Domain 6** A specific but scalable quantum-walk detection problem
- **Obelisk 8** Shows when a path record can rule out confinement
- **Scoop 4** Few papers use the same monitored word model
- **Supersession 4** Unequal sizes or other cycles extend rather than remove the equal-site equality example
- **Wait -2** The formal source supplies the missing lemma and the independent entropy result need not delay it

<a id="pS15"></a>

### S15 · Finite-exponent strictness for Sibson variational formulas

Esposito, Gastpar and Issa's August 2026 v3, §9.2, Theorem 9.1 and Eqs. 174–180 already give strictness for every finite $\alpha>1$ on the uniform binary identity channel with the Radon–Nikodym reading. Remark 9.1 uses conditional PMFs in the endpoint calculation. The local finite-alphabet claim is that both readings give ratio one for $1\le r\le\beta$, with $\beta=\alpha/(\alpha-1)$, and for $\beta<r<\infty$ both are bounded by $\exp((1/\beta-1/r)I_{\alpha(1-1/r)})$. The consequence is strict separation from the Sibson target on **every** dependent finite source at **every** finite outer exponent. Exact $r=\infty$ PMF attainment via a stochastic kernel with finite auxiliary alphabet is closely related to Theorem 5.4 of the source, which already optimizes an unrestricted nonnegative gain with the inner $L^\beta$ bound. Issa–Wagner–Kamath's operational maximal leakage gives the $\alpha=\infty$ ancestor of the guessing construction. The prospective addition is the strictness theorem for both kernels, finite-$\alpha$ PMF optimizer and exact binary minimum alphabet size. Test the RN mass-balancing constraints explicitly in the proposed minimax and tensorization extensions, which should come after the core theorem. A short report to IEEE Transactions on Information Theory. [Esposito–Gastpar–Issa, §9.2](https://arxiv.org/html/2405.08352v3#S9.SS2) · [Esposito–Gastpar–Issa, Theorem 5.4](https://arxiv.org/html/2405.08352v3#S5.SS2) · [Issa–Wagner–Kamath](https://arxiv.org/abs/1807.07878).

Separate the universal strictness argument from unverified tensorization and minimax extensions



Verify both conventions and pair editorially with M14 · IEEE TIT

- **Novelty 7** The identity counterexample is known, strictness for all dependent finite sources is stronger
- **Hardness 6** Two normalizations and finite-alphabet attainment require clean equality control
- **Domain 7** Clarifies a specific recent information-theory variational question
- **Obelisk 5** A bridge to common costs with little disclosure risk
- **Scoop 6** The v3 revision focuses attention on the same formula
- **Supersession 5** A general kernel characterization may absorb the finite comparison
- **Wait -2** Separate the universal strictness argument from unverified tensorization and minimax extensions

<a id="pCUT"></a>

### CUT · Odd-girth trades and simultaneous hidden triangle parities under cut marginals

The cut study and Observatory use distinct binary rows labelled by the 55 edges of $K_{11}$. Every word on every balanced $5|6$ cut occurs at the same multiplicity 1320. In that exact public fibre, all $\binom{11}{3}=165$ triangle-monomial count parities can be assigned independently. I independently confirmed that the source basis has rank 31, its projection onto every one of the 462 cuts has rank 30, and the 1320 specified cube vertices have pairwise distinct cosets. Four cosets per triangle, 660 total, give the baseline. Each contributes multiplicity two on every balanced cut. Exchanging just the four actual even cube rows for the four odd rows preserves every cut because it omits a triangle edge. It flips exactly that triangle parity because any different triangle's product misses a free cube edge. Every chosen switch is available independently. The parity vector is the matching 165-bit upper bound. The two-owner fibre still has $2^{165}$ possible owner records after publishing the pooled vector $a\oplus b$, since fixing it only determines the second vector from the first. Original theorem and witness · Observatory ownership extension · New independent checks

**New shortest odd-cycle theorem.** On any finite graph with odd girth $g$, two distinct sets of binary edge-labelled rows with identical histograms on every cut must differ by at least $2^{g-1}$ removed and inserted rows each. Equality holds exactly for a parity switch on the cube of a shortest odd cycle, with all other bits fixed. To prove it, choose a smallest edge set $S$ whose coordinate-product sum differs between the row sets. Such an $S$ exists by subset inversion. Every edge set smaller than $g$ is bipartite and therefore contained in a cut. Thus $|S|\ge g$. The signed projected histogram on $S$ has all proper marginals zero, making it an integer multiple of alternating parity and forcing at least $2^{|S|-1}$ rows per sign. At equality $|S|=g$, each fibre contributes precisely one signed row. The edge set $S$ cannot be on a cut and so must be precisely a $g$-cycle. Removing any one edge of $S$ leaves a path, and adjoining any outside edge still gives a bipartite graph. Its cut histogram forces equality of that outside bit on the two paired cube vertices which differ at the removed edge. This holds for every cube coordinate, fixing the outside bits. The parity switch attains equality since no cut contains the cycle. For a bipartite graph a cut contains every edge and determines the full row set outright. This theorem is about all cuts. The $K_{11}$ balanced-cut result additionally uses its own witness or the balanced embedding of the small edge subsets in the local proof.

**New uniform family.** For $K_n$ with $n\ge12$, put $N=\binom n2$, $m=\lfloor n^2/4\rfloor$, $T=\binom n3$, and $r=m+n+1$. Draw $r$ independent uniform vectors in $\mathbb F_2^N$, and let $C$ be their span. The chance of any nonsurjective balanced-cut projection is at most $2^{n+m-r}=1/2$, by union bounding over cuts and nonzero dual vectors. For a fixed nonzero vector, its chance of lying in $C$ is at most $2^{r-N}$ by a union bound over nonzero coefficient vectors. The chance that any coordinate triangle cube intersects $C$ nontrivially is at most $7T2^{r-N}$. At $n=12$ the sum of the failure bounds is below one, and the inequalities strengthen with $n$. Also (2^{N-r}>64$T-1$). In the quotient, each previously placed cube forbids at most $8^2$ translations of the next cube. Greedily pick pairwise disjoint images, put the four even cosets for each triangle in the baseline, and switch the actual rows independently. Thus all $T$ hidden parity bits occur at a fixed balanced multiplicity $4T\,2^{\dim C-m}\le T\,2^{n+3}$. This is an existence upper bound on achievable multiplicity, with no claim of least multiplicity. It generalizes the explicit $K_{11}$ result, whose multiplicity remains 1320. Both extensions are written proofs.

General trade theory already supplies the binary minimum-volume parity construction, and the hierarchy of cut marginals is an instance of a statistical marginal map. The graph-specific content is the shortest-odd-cycle characterization, the simultaneous distinct-row switches under uniform cut margins, and the explicit $K_{11}$ certificate. The 2025 graph detecting array paper and the earlier variable-strength covering array work impose coverage or detection conditions, so their promises differ from exact multiplicities and loss of triangle parities. A journal of combinatorial designs or algebraic statistics can evaluate the result without the compiler architecture. **7/7/7/8/5/5/−2.** [Diaconis and Sturmfels, 1998, Thm. 3.1](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Diaconis/Diaconis8.pdf) · [Krotov, 2018, §2](https://arxiv.org/html/1811.00015) · [Variable-strength covering arrays](https://doi.org/10.1016/j.tcs.2019.10.022) · [Detecting arrays on graphs, 2025](https://jf2.hep.com.cn/89eaed62ca774727b24419a6d69dea1c.pdf?response-content-disposition=attachment%3B+filename%3D%22Detecting+arrays+on+graphs.pdf%22)

Publish the small explicit rank certificate with the uniform extension once checked



Check the uniform family and publish the construction · JCTA / SIAM Discrete Math

- **Novelty 7** The graph-specific shortest invisible support and simultaneous simple-set construction survive the general trade comparison
- **Hardness 7** The proof aligns a support obstruction with independent coset switches and exact projection counts
- **Domain 7** Connects combinatorial trades, marginal models and binary designs
- **Obelisk 8** An entire vector of independent hidden facts survives identical cut data
- **Scoop 5** The underlying techniques are established but the particular measurement family is less crowded
- **Supersession 5** Random coding may improve multiplicity and eventually absorb the large-n bound
- **Wait -2** Publish the small explicit rank certificate with the uniform extension once checked

<a id="pB09"></a>

### B09 · CSS check-weight obstructions for transversal diagonal gates

**B09 exact frontier.** For binary \(C_2\subset C_1\), mask \(w\in\mathbb F_2^n\), and \(t\ge2\), require \(\tau(u_1,\ldots,u_t)=\sum_i w_i\prod_j u_{j,i}\) to vanish when one argument is in \(C_2\). Let \(K_\tau=\dim C_1-\dim\operatorname{Rad}(\tau)>0\). If \(d_Z\ge2\), every \(X\) generating list has a row of active weight at least \(2^t\). If \(d_Z\ge3\) and every \(X\) row has total weight at most \(2^t\), every \(Z\) generating list has a row of weight at least four. The punctured simplex-pair with \(d_Z=2\) and Reed–Muller realization with \(d_Z\ge3\) exhibit the boundary. Iterated binary finite differences of a signed dyadic tensor-product phase identify \(w\) from the odd exponents and force the vanishing condition when the phase preserves the code space. The application to genuinely non-Clifford top degree uses \(t\ge3\). The rank counts variables after quotienting the radical. Local theorem and certificates · [Reddy–Kashyap](https://arxiv.org/abs/2608.19094).

**B09 proof checks.** Group the coordinates by their columns in \(C_1\). A nonzero form requires a nonzero column of odd active multiplicity. The assumption \(d_Z\ge2\) covers it by an \(X\) generator. The odd columns on that generator annihilate all degree-\(\le t-1\) evaluations by the vanishing condition, padding shorter monomials with the generator. The dual Reed–Muller bound gives \(2^t\), and equality gives an affine \(t\)-flat with simple active columns. At \(d_Z\ge3\) the projection from \(C_1\) to \(C_2\) columns is injective on this flat because a colliding pair would give a weight-two logical \(Z\). Both spaces therefore restrict to first-order Reed–Muller. When all \(Z\) checks have weight at most three, a check touching such a support component must give a three-point relation inside it. A nontrivial component must contain one, since unconstrained coordinates would contradict the affine restrictions. Two full hyperplanes linked by the relation lie in the same \((t+1)\)-dimensional column space and cover at least \(3\cdot2^{t-1}\) points. Any neighboring flat sees a nonzero generator evaluation on that space, so it meets the space on more than half its points and lies wholly in it. This propagates through the component. A function affine on each coordinate-one hyperplane is linear plus a possible constant on the nonzero columns, by equality of all degree-two and higher coefficients in its binary polynomial. The three-point relation removes that constant. The restrictions of \(C_1\) and \(C_2\) agree on each contributing component, killing the form. Proof inventory and local rigidity results.

**B09 lower-corner witness.** I independently generated the punctured simplex-pair from its columns at \(2\le t\le7\), verifying the rank of the weight-three \(Z\) generators, both sector distances, and the uniform and signed logical phases. There is also an all-\(t\) rank proof. Write \(e\) for the deleted nonzero point. Any function annihilating the retained projective triples has \(f(a)+f(a+e)\) constant across all pairs indexed by nonzero classes modulo \(\langle e\rangle\). Comparing the triples through \(a,b,a+b\) and \(a+e,b+e,a+b\) proves this when the classes of \(a,b\) differ. Assign that constant to \(f(e)\) and zero to \(f(0)\); the resulting function is linear. Hence the triples generate the entire \(Z\) space. Pairing \(a,a+e\) also gives the two logical phases modulo \(2^t\), respectively \(-1\) and \(+1\) on the nonzero logical coset. Independent witness checker.

**B09 joint distance and recent work.** Clean one of the \(t-1\) other arguments of the form on each of \(t-1\) subsets of a nonradical vector's active support, each smaller than \(d_Z\). When those subsets cover the support the form vanishes. Apply asymmetric Singleton to the CSS pair \((C_1,\operatorname{Rad}\tau)\) to get
\[
K_\tau+\max\{d_X-1,(t-1)(d_Z-1)\}+(d_Z-1)\le n.
\]

Keep the support frontier and retire the bound implied by Singleton and Prakash



Prove the physical gate reduction first · Quantum / IEEE TIT

- **Novelty 7** The proposed contribution is a sharp weight boundary under a specified product condition
- **Hardness 8** Moving from a polynomial product identity to physical generators requires control of support and degeneracy
- **Domain 8** LDPC implementations of non-Clifford gates need bounded checks
- **Obelisk 5** Relevant to available operations but peripheral to reconstruction
- **Scoop 7** The 2026 transversal-code constructions give an immediate comparator
- **Supersession 6** New realizations can bypass a restricted radical hypothesis
- **Wait -1** Keep the support frontier and retire the bound implied by Singleton and Prakash

<a id="pS12"></a>

### S12 · Fixed classical reports and recoverable pair coherence

The calibrated public report condition is imposed on basis inputs. The even sector has 128 basis states and the delayed question is one of the 28 weight-two shifts $s=e_i+e_j$. The full flag contains the public report and arbitrary private classical data, and the reader receives that flag and the question. The Kraus definition allows $m=0$ output qubits. The flat-affine upper bound survives the audit. Its reduction to parity blocks uses the equivalence relation $i\sim j$ iff $i=j$ or $s_{ij}\in V$, which correctly gives the weight-two shifts in $V$ and the smaller span of their parity blocks. The bound applies with unrestricted readers satisfying the stated contraction condition, hence includes every downstream binary observable. Task, flag access, ceiling and attainment

For any collection of branch flags over one report $g$, the triangle inequality, the reader contraction, and Cauchy–Schwarz bound the contribution for $(x,y)$ by
\[
\sum_{a:g_a=g}\|A_a|x\rangle\|\|A_a|y\rangle\|
\le\sqrt{\Pr(g|x)\Pr(g|y)}.
\]
For the product crossover and $y=x+s$, the sum over $g$ factors. Each of the six unchanged sites contributes one, and each of the two changed sites contributes $2\sqrt{p(1-p)}$. So the unrestricted upper bound is $4p(1-p)=16/25$ at $p=1/5$.

The optimum uses the public report alone. Measure each qubit in the basis
\[
|b_0\rangle=\sqrt{1-p}|0\rangle+\sqrt p|1\rangle,\qquad
|b_1\rangle=\sqrt p|0\rangle-\sqrt{1-p}|1\rangle.
\]
Publish the outcome string $g$ and discard the qubits. The orthonormal product basis yields a genuine instrument after restricting its scalar Kraus rows to the even sector. Each row satisfies $A_g|x\rangle=\sqrt{\nu(g+x)}(-1)^{g\cdot x}$ for even $x$, so the report law is exact. The reader answers $(-1)^{g\cdot s}$ after the question. Since $x+y=s$, the product of the two row amplitudes and the answer is $\sqrt{\nu(g+x)\nu(g+y)}$, attaining the bound for each $x,s$. Equivalently, the effective measured single-site observable is $(1-2p)Z+2\sqrt{p(1-p)}X$ and the reader evaluates its two-position product outcome. This gives the exact three-qubit optimum too, since the same device may pad its output with three fixed qubits.

For an arbitrary prescribed row-stochastic law $P(g|x)$ on the even sector, a related instrument reaches the affinity bound with zero output qubits and seven private classical bits. Set
\[
 A_{g,k}|x\rangle=|\mathcal E|^{-1/2}\sqrt{P(g|x)}\,\chi_k(x)
\]
for all characters $\chi_k$ of the even sector and all even $x$. Character orthogonality gives completeness and the exact report probabilities. The reader answers $\chi_k(s)$. Every term has the same positive sign because $\chi_k(x)\chi_k(x+s)=\chi_k(s)$. This is a square-root measurement followed by the simultaneous readout of the commuting shift operators.

The flat-affine optimum $13148/78125$ also uses zero output qubits when private classical flags are allowed. Refine each attaining branch $(\tau,B,g)$ by measuring its $t_\tau-1$ compressed bits in their Fourier basis and recording the character. Each resulting scalar row has the same affine support and the branch's amplitude divided by $\sqrt{2^{t_\tau-1}}$, with a linear phase given by the character of the compressed input. Thus its power profile is flat affine and its Choi vector is stabilizer. Summing over the refined outcomes preserves the report weights and trace preservation. If both queried positions lie in $B$, the reader answers that character on the compressed pair shift. If either lies outside $B$, it answers with an unbiased bit. This preserves every pointwise contribution of the written attaining instrument. The unrestricted tilted-basis instrument has non-flat rows at $p=1/5$, so it already supplies a stronger and simpler constrained-writer separation than the three-qubit witness. Any claim about the need for quantum memory would require a different model, for example a restriction on the available measurements before the report or a distinct performance goal. Attainment branches and readers

**Closest prior art and priority.** The unrestricted result is a direct two-basis overlap calculation. Cite the standard instrument and fidelity formalism and treat $16/25$ as a benchmark intrinsic to the problem. The exact flat-affine optimum uses the calibrated parity-block mixture and dual certificate. Hidden matching supplies delayed parity questions in a different communication task, while the 2026 statistical disturbance bound uses a fidelity objective for compatible channels. No collision with the exact eight-bit calibrated flat-affine optimum was located. The use of the tilted basis turns the numerical three-qubit lower bound into an optional construction. Quantum or PRX Quantum with the exact calibrated ceiling as the main result. **7, 8, 7, 8, 6, 4, −3.** [Bar-Yossef, Jayram and Kerenidis, 2008](https://epubs.siam.org/doi/10.1137/060651835) · [Ohst, Schlösser and Uola, July 2026](https://arxiv.org/html/2607.15874)

Add the zero-memory construction and solve a crossover interval or change the observable menu



Publish the writer restriction and classical optima · Quantum

- **Novelty 7** The constrained 13148/78125 ceiling survives, the unrestricted value follows by overlap
- **Hardness 7** Flat-affine cosets, dual inequalities and a physical attaining instrument carry the burden
- **Domain 7** A specific instrument separation matters more with matched retained dimension
- **Obelisk 9** Prices what a public readout can preserve privately
- **Scoop 6** Active measurement-disturbance and stabilizer literature, specialized public channel
- **Supersession 7** The unconstrained optimum already needs only the report, and the restricted program invites a variable-noise solution
- **Wait 1** Add the zero-memory construction and solve a crossover interval or change the observable menu

<a id="pF06"></a>

### F06 · Same-formula SAT prefix collisions against small record families

P=NP iff some polynomial-time prefix record with polynomially many values per formula and depth separates live and dead prefixes within every layer. Under inequality one sequence of live/dead pairs defeats every such fixed record eventually, with both prefix and suffix lengths growing faster than log input size.

The existence of that sequence is open. The search keeps actual representatives. It does not need identical child labels. Layer size and preservation are Lean-checked. Runtime and diagonalization are written.

[Mahaney, 1982](https://www.sciencedirect.com/science/article/pii/0022000082900022) · [Bova and Slivovsky, 2014](https://arxiv.org/abs/1411.5494)

Include as a complexity boundary in F07 · complexity theory note

- **Novelty 4** Search-tree pruning and residual formulas have precedents. Only preservation of existence on one layer is needed here.
- **Hardness 5** The representative induction is elementary. Combining local range bounds by finite products gives a stronger quantifier order.
- **Domain 7** Relevant to knowledge compilation. No lower bound against general efficient computation follows.
- **Obelisk 10** Makes the exact promise that would let the system merge search histories explicit.
- **Scoop 3** The profile is narrower than mainstream SAT algorithm work.
- **Supersession 8** A standard self-reduction or branching program formulation may already contain this observation.
- **Wait 3** Present it with the obstruction to passing from memory to time.

<a id="p07"></a>

### 07 · Balanced binary queries over a memoryless symmetric channel

Randomized adaptive whole-vector minimax recovery through independent BSC(p) replies, 0<p<½. For two bits, adding x⊕y to coordinate questions never improves any fixed horizon. For three bits and only that extra pair question, risks coincide through five reads. At six the improvement is p(1−2p)(1−p)⁴.

Feedback exponents and unconstrained binary partitions leave this constrained finite decision problem open. The fixed six-read novelty is vulnerable to automated Bellman extension. Preserve the all-horizon two-bit identity. Seek an exact first-use criterion for other linear menus.

[Burnashev, October 2022, arXiv:2210.06751, Theorem 2, p. 4](https://arxiv.org/pdf/2210.06751#page=4) · [Nitinawarat, Atia and Veeravalli, 2012, revised September 2013, Theorem 2](https://arxiv.org/pdf/1205.0858#page=5)

Lead with all-horizon two-bit sufficiency · IEEE IT Letters / ISIT

- **Novelty 7** A redundant partition changes value under a shared budget after exact two-bit sufficiency
- **Hardness 6** The score-state exchange induction is the hard part, the sixth step is finite
- **Domain 6** Controlled sensing and feedback coding gain a clean finite-horizon separation
- **Obelisk 8** Directly tests compositional failure of a sufficient readout menu
- **Scoop 4** Most neighboring work studies exponents or other action sets
- **Supersession 6** Exact dynamic programming can quickly find larger finite witnesses
- **Wait -1** A structural classification would help but the all-horizon theorem already survives

<a id="p13"></a>

### 13 · One-round GHZ simulation and reuse of signed pair records

For n≥3 parties with even-parity settings and output XOR ∑ᵢ<ⱼ xᵢxⱼ modulo two, one simultaneous round of raw-setting transmission on a fixed directed graph requires n−2 arrows. At equality the graph is two inward stars allowing a singleton. There are binom(n,2)2ⁿ⁻² labeled choices.

Tessier et al. already have the communication count. Keep the equality structure and separately the six-qubit reuse problem after correcting the spectral step. Entanglement, preservation of an expectation, and preservation of a whole classical record are different resources.

[Tessier et al., §§III–IV](https://arxiv.org/html/quant-ph/0503047) · [Maudlin, pp. 23–27](https://arxiv.org/pdf/2503.20067#page=23) · [Walck and Lyons](https://arxiv.org/abs/0707.4428)

Submit RX04 and RX05 with a corrected spectral lemma · Phys. Rev. A / Quantum

- **Novelty 7** The GHZ communication lower bound is known, the preservation tradeoff and exact reuse geometry survive
- **Hardness 7** A sharp instrument converse and extremal spanning-star classification are substantive
- **Domain 6** Sequential measurement and nonlocality give a recognizable application
- **Obelisk 8** Separates preserving an expectation from returning a complete usable record
- **Scoop 5** Recent sequential-measurement papers are active under different input promises
- **Supersession 5** A channel tradeoff could subsume the six-qubit case but the exact graph classification endures
- **Wait -1** Lead with the two notions of reuse while the distinction is clear

<a id="pU6"></a>

### U6 · State transfer at zero geometric invariant with a restricted one-pulse converse

The supplied coupling manuscript allows perfect qubit transfer by the specified complex sequence at zero invariant. With one uninterrupted pulse, positive v and receiver initially zero it instead gives B ≥ 3π/4 and Δ ≥ π²/(2B²) in the source normalization.

Catalogue-level control result R35. Demand a same-generator comparison, pulse schedule and unit conversion. The constraint does not give a universal geometric cost.

[General two-qubit interaction cost](https://arxiv.org/abs/quant-ph/0112168)

Require matched controls and duration units · quantum control specialist

- **Novelty 5** The different control menus matter. The comparison with unconstrained gate simulation alone cannot establish priority.
- **Hardness 6** Parity of rotation indices and the exact normalization both matter. The proof needs fresh audit.
- **Domain 6** A sharp distinction between a pulse and a sequence is relevant to quantum control.
- **Obelisk 6** Guards against converting a chosen geometric invariant into a universal resource.
- **Scoop 4** Specific Hamiltonians narrow the risk of a direct collision.
- **Supersession 7** Standard control synthesis could subsume a finite protocol.
- **Wait 3** Delay until the manuscript and independent proof agree on all allowed controls.

<a id="pS9"></a>

### S9 · Pauli omissions and uniqueness among pure versus mixed states

- **Exact target and prior art.** For omitted nonidentity Paulis T, the real kernel is span{P_u: u∈T}. Universal UDP excludes a nonzero rank-two element. Universal UDA requires at least two eigenvalues of each sign for each nonzero element. Ma et al. (2016, especially Appendix A) treat minimal Pauli UDA sets for two and three qubits. Zhang, Zhu and Zeng (2024) report variational evidence of UDP/UDA coincidence, including higher-qubit searches. Li, Sun and Zeng, 8 October 2026, Theorem 1 prove quartic sufficiency for supports without a pairwise commuting zero-sum quadruple, Theorem 2 classify three qubits, and Theorem 3 settle every commuting support. Their §V.2 also gives the commuting affine coset rank formula. Their §VI explicitly leaves arbitrary noncommuting supports at four or more qubits open. No resolution of that unrestricted question surfaced in the date-scoped searches. [Ma et al.](https://arxiv.org/abs/1601.05379) · [Zhang–Zhu–Zeng](https://arxiv.org/abs/2305.10811) · [Li–Sun–Zeng, §§III–VI](https://arxiv.org/html/2610.12320v1)
- **Sharp boundary check.** M17 gives universal equivalence for |T|≤d/2, with both failing at |T|=d/2 exactly on commuting affine isotropic (n−1)-cosets. An independent short argument puts the novelty in perspective. Write A=Σ a_uP_u and k=|T|. Then tr A⁴≤||A||∞² tr A²≤k(tr A²)²/d. Hence e₄(A)>0 for k<d/2. At equality, spectral saturation gives equal absolute values on the nonzero spectrum and trace zero forces rank two. Saturation of ||A||∞≤Σ|a_u| gives a common eigenvector of all active Paulis, forcing pairwise commutation. In a Clifford diagonal basis the rank-two matrix is proportional to the difference of two coordinate projectors, whose Fourier support is an affine hyperplane. Below the boundary, the displayed stronger quartic inequality also follows from A² in the Pauli basis. Only commuting unordered pairs contribute its nonidentity coefficients, and each fixed nonzero sum has at most ⌊k/2⌋≤d/4−1 disjoint pairs. Cauchy–Schwarz gives the manuscript's coefficients d(d−2)/8 on Σa_u⁴ and d/2 on the commuting pair terms. M17 Theorem 1
- **Delta beyond size.** The extension to arbitrary subsets of a rank-(n−1) stabilizer centralizer treats a structured noncommuting regime with up to 2^(n+1)−1 omissions, including 31 at four qubits. Lead with the block-Walsh obstruction, the more general local four-set budget m₁=(d−2)(d−4)/24, m₂=(d−4)/4, and the stabilizer-witness exclusion. The parity argument follows from solvability of the simultaneous symplectic character equations and the induced A↦−A symmetry. The two-qubit global count is consistent with counting pairwise anticommuting families, with the empty set giving 192 successes, 191 nonempty. It is a small-case verification. Candidates left by these results must be noncommuting, contain a commuting zero-sum four-set and an odd-cardinality zero-sum subset, lie outside every stated centralizer regime and use a non-stabilizer pure witness.
- **Vulnerabilities.** The introductory parenthetical identifying failure with e₄(A)=0 is too strong for an individual matrix. For example a trace-zero diagonal spectrum (1,1,1,−(3+√5)/2,−(3−√5)/2,0,…) has e₄=0 with inertia (3,2). State the directional quartic certificate and its equality classification under the support hypotheses. Fix |ψ〉+A≥0 to use a density projector. The Lean script proves integer SOS and integer block inequalities on stated hypotheses. The Python centralizer cross-check uses finite random supports and continuous optimization. Provide the full real block-Walsh implication and real spectral bridge, and give the global equality argument for the local four-set budget separately. M17 centralizer certificate

The global separation question may take much longer than the useful partial theorem



Submit the block-Walsh obstruction after corrections · Phys. Rev. A

- **Novelty 6** The half-dimension test is short, structured noncommuting omissions are more interesting
- **Hardness 6** Inertia and blockwise Fourier analysis do the substantial work
- **Domain 7** Pure-state tomography cares about exact measurement savings
- **Obelisk 7** Connects incomplete record sets directly to ambiguity
- **Scoop 6** New classification work makes the finite Pauli regime moderately competitive
- **Supersession 6** Larger logical blocks invite an immediate extension
- **Wait -1** The global separation question may take much longer than the useful partial theorem

<a id="pSIDE"></a>

### SIDE · Minimum classical label information for binary pure-state discrimination

The hidden sidecar proof gives a sharp tradeoff for a uniform binary label, fixed pure-state memory of overlap $g$, and an external classical channel conditionally independent of the memory given the label. With $J(z)=1-h_2((1+z)/2)$, the minimum $I(S;A)$ to achieve symmetric output contrast $d$ is
$$
R_g(d)=J\!\left(\sqrt{\frac{(d^2-1+g^2)_+}{g^2}}\right)
\quad (0<g\le1),\qquad R_0(d)=0.
$$
Weighted binary discrimination gives conditional contrast $\sqrt{1-g^2+g^2z^2}$ for posterior bias $z$. This is concave as a function of $J(z)$, by $(1-z^2)\operatorname{atanh}z\le z$. Jensen supplies the converse, and a binary symmetric side channel with conditional Helstrom measurement attains equality. The point $g=31/36,\ d=4/5$ gives exact posterior squared bias $12361/24025$ and cost $0.412224242830437$ bits. The formula concerns a consumptive measurement. The same source's pure-state Gram-matrix construction is a standard PSD feasibility representation. Checks, [weighted Helstrom theorem](https://cs.uwaterloo.ca/~watrous/TQI-notes/TQI-notes.03.pdf#page=9).

No exact public match surfaced in bounded searches. The closest sources optimize mixed-state label information, quantum information combining with independent labels, or families of binary ensembles under fixed constraints. [Quantum lost property](https://doi.org/10.1103/PhysRevA.86.044301), [Hirche and Reeb](https://arxiv.org/html/1706.09752), [Sharp Discrimination Bounds and Optimizer Exchanges](https://www.preprints.org/manuscript/202611.1774).

A biased-prior or noncommuting mixed-pair extension would help prevent a short-lived isolated note



Prove the ensemble extension or join program 04 · Physical Review A / IEEE TIT

- **Novelty 6** The constrained classical-information budget distinguishes the formula from free side information
- **Hardness 5** The conditional Helstrom expression reduces the optimization to one scalar convexity argument
- **Domain 7** Quantum statistical decision theory benefits from an explicit information–contrast frontier
- **Obelisk 9** Prices the extra information needed after a specified memory is retained
- **Scoop 6** The surrounding side-information literature is active
- **Supersession 7** A general ensemble convexification could make it an immediate binary example
- **Wait 0** A biased-prior or noncommuting mixed-pair extension would help prevent a short-lived isolated note

<a id="pS7"></a>

### S7 · Distance from a pair of damped reflections to common three-state gates

Theory C65, C77 and C66. For nonnegative row-stochastic $3\times3$ matrices $U,V$ with $\mathrm{tr}U=\mathrm{tr}V=\mathrm{tr}(UV)=1$, put $A=(\mathrm{tr}(U^2)-1)/2>0$ and analogously $B>0$. Then $1/A+1/B\ge4$. No common invariant distribution is assumed. For $0<a,b\le1$ the planar reflections $a\,\mathrm{diag}(1,-1)$ and $b\begin{pmatrix}0&1\\1&0\end{pmatrix}$ admit the stated common invertible three-state means representation with contrast at most $1/2$ iff $a^{-2}+b^{-2}\ge4$. Necessity uses the trace identities on the constant and two-dimensional quotient. Sufficiency uses one triangle making both barycentric matrices positive or zero. Converse · Triangle construction

For $u_i=\pm e_1,\pm e_2$ observe $(1+\lambda u_i L_g e_c)/2$ for the identity and those two gates and the two coordinate probes. Minimize the largest of 24 absolute errors against $(1+(P T_g Q)_{ic})/2$, over one stochastic $4\times3$ preparation matrix $P$, $T_g=I,U,V$ stochastic and one $3\times2$ response matrix $Q\in[-1,1]^{3\times2}$. With $a=b=s\in(0,1]$ and $0<\lambda\le1/2$ the minimum is at least
$$\lambda(4s+1-\sqrt{4s^2+8s+7})/12.$$
At $s=3/4$ it is exactly $\lambda(8-\sqrt{61})/24$, about 0.003953 at maximal contrast. Model, lines 41–73 · Gram argument and root, 326–457 · Explicit realization, 353–401

**Boundary checks.** At $s=1/\sqrt2$ the bound hits zero precisely on the trace frontier. For $s=3/4$, $r=2d/\lambda$ satisfies $48r^2-64r+1=0$, smaller root. Those are independent algebra checks. I inspected the formal statements and construction without rebuilding. C66 maximizes a different objective on $ab\le1/\sqrt3$ using named envelope and peak inputs. Keep that claim conditional. A fixed, single stochastic triple matters. Shared selection among different triples for the whole experiment changes the feasible set.

**Prior art.** [de Vicente, Nov 2016](https://arxiv.org/abs/1611.01105) distinguishes dimension witnesses with shared randomness. [Cobucci, Bernal, Renner & Tavakoli, Feb 2025 preprint, 2026 Nat. Commun., Def. 2](https://www.nature.com/articles/s41467-026-68581-3) simulate ensembles with commuting preparations and mixtures. [Schmid, Baldijão, Selby, Sainz & Spekkens, 27 Oct 2026, Quantum 10, 2250](https://quantum-journal.org/papers/q-2026-10-27-2250/) eliminate linear variables for operational identities in prepare-transform-measure experiments. None of those constraints is a simultaneous bound of three hidden states with the same two gate matrices across preparations. Live searches included paired or joint stochastic inverse eigenvalues, damped reflections, the exact radical, trace conditions, temporal dimension witnesses and 2025–26 noncontextuality. These are neighboring problems. I did not locate a theorem fixing this radius.

Try first to extend the explicit three-quarter model to an interval



Join the trace frontier to the robust point · Linear Algebra Appl. / Quantum

- **Novelty 7** Simultaneous stochastic realization and one sharp robust radius outlive preparation-only comparisons
- **Hardness 7** The quotient Gram inequality and parametric admissibility require real work
- **Domain 6** A precise small dimension witness, presently tied to one gate pair
- **Obelisk 9** One shared memory is the operational restriction under test
- **Scoop 4** Active contextuality work seldom optimizes this fixed pair
- **Supersession 7** A solver can fit neighboring active sets once the radical is published
- **Wait 2** Try first to extend the explicit three-quarter model to an interval

<a id="pU5"></a>

### U5 · Minimum receipt alphabet under injective branch restoration

For each public branch of a finite protocol assume every offered effect has an approved injective return. Two choices share a receipt precisely when they induce the same effect map on the original worlds. The minimum alphabet is the maximum number of distinct maps over branches.

Injectivity is needed on the compared images. Include idle as a choice when available. A noninjective recovery on one world can erase distinct effects with no receipt.

[Witsenhausen, 1976](https://doi.org/10.1109/TIT.1976.1055607)

Pair with N28, R28 and the reversible memory paper · information theory

- **Novelty 4** Side-information coding gives the general conflict-graph idea. The injective-return condition reduces it to a count of distinct branch maps.
- **Hardness 4** Cancellation is easy. Distinguishing public branches and return menus prevents an invalid converse.
- **Domain 5** Relevant to reversible implementations where a second party controls the action.
- **Obelisk 10** Measures what an independent participant must reveal to restore the table.
- **Scoop 3** The menu-specific assumptions limit exposure to a direct scoop.
- **Supersession 8** The simple count is likely to be folded into a more general graph formulation.
- **Wait 3** The deadline counterexamples make this lemma useful as part of 11.

<a id="p12"></a>

### 12 · Identifiability under a calibrated mask and constrained scalar sensing

Five coordinates, one anonymous positive ray per pair versus one per triple. With active shares ≥a, independent receiver condition caps K and calibrated mask diag(1−c,1,1,1,1), the best maximum aligned signed angle over passive and active transcripts is Θ(ca/K) for 0<a≤1/32, 0<c≤1/2 and K≥14.

Six pair rays and four triple rays are stationary. This supplies a lower bound, with a matched collision and stretch for the upper bound. Do not import the eight-read noise floor or equal-half rigidity from different protocols. The right upgrade is minimax mask design.

[Bronski–DeVille–Ferguson](https://arxiv.org/pdf/1508.01507) · [Garfinkle–Hillar, Theorem 1](https://arxiv.org/pdf/1606.06997#page=2) · [Cao et al., §§4.4 and O](https://arxiv.org/html/2612.07642v1) · [Gao et al., §2](https://arxiv.org/pdf/1608.06117#page=4)

Separate D29 as an inverse-problems paper · Inverse Problems

- **Novelty 7** Paired active and passive conditioning rates survive general dictionary identifiability
- **Hardness 7** The constructions must match both the conditioning loss and the intervention scale
- **Domain 6** A controlled inverse problem of plausible interest with demanding calibration premises
- **Obelisk 8** Distinguishes physical availability of probes from algebraic recovery
- **Scoop 4** Sparse coding is active but few identical intervention models appeared
- **Supersession 5** A more tolerant perturbation protocol could absorb a calibrated-only result
- **Wait 1** One calibration-drift lemma has higher value than appending unrelated cap or fold tests

<a id="pD10"></a>

### D10 · Minimum reversible carrier at arbitrary finite forecast depth

Finite total deterministic system, all initial states, fixed final deterministic report, all words through T. Compute equality of future rows at remaining depth j. Sum incoming multiplicities per destination and take the maximum over commands and forgetting one layer. Start with one per depth-T class. The terminal sum is the exact permutation and unitary dimension.

This generalization already exists in Growth. The three-state searches and reset examples are controls. It is the commutative case of 11. Use it as a proof and pedagogical entry, with no separate priority claim for the recurrence within this study.



Fold into 11 as the commuting proof · same submission

- **Novelty 6** The new quantifier is all depths for a particular labelled machine
- **Hardness 6** The obstruction needs orthogonal histories and a matching closed realization
- **Domain 6** Small reversible-transduction example with exact memory cost
- **Obelisk 8** Separates prediction from closed reversible execution
- **Scoop 4** A named four-label machine is an unlikely independent target
- **Supersession 10** The all-total-command argument and a sharp quantum extension already subsume a finite reset-only presentation
- **Wait 3** A separate finite paper would duplicate the general statement in 11

<a id="pD71"></a>

### D71 · Finite-horizon observational quotient of a synchronizing erasure ladder

In the synchronous two-row ladder, at times \(2^L-1\) both rows have width \(L\), all payloads are one and only the root carry is active. Erase the positions represented by masks \(x,y\in\{0,\ldots,2^L-1\}\). The retained total on the first row is \(2^L-x\), giving next birth at \(L+x\), and likewise for the second. Its partner may inspect only facing occupancy. If the schedules first disagree, the unsupported tip disappears and erosion propagates from the end. Thus equal masks survive and unequal masks reach vacuum at \(2L+2+\min(x,y)\). This creates an exact deterministic equality interface from local carry and presence conditions. I independently implemented the four-bit synchronous rule and checked every pair of masks at each width 1–5, including every unequal-pair extinction time. Equal-mask continuation forever uses the written proof, not that finite check. D71 rule and proof · Independent local simulation

**Exact finite-horizon corollary for the erasure domain.** At horizon \(H\), unequal masks whose smaller value is at most \(H-2L-2\) are already extinct. In the pairwise occupancy matrix, each mask up to this threshold is its own isolated diagonal row. The larger masks form one full block. Thus the number of row types is
\[
K_L^{\rm erase}(H)=\min(2^L,\,1+\max(0,H-2L-1)).
\]
The full \(L\)-bit one-way deterministic record first becomes necessary as a count of \(2^L\) types at \(H=2^L+2L\). The count first requires \(L\) bits at \(H=2^{L-1}+2L+1\). This corollary differs from the local paper's exact natural-age formula, which uses \(2^{L-1}+1\) natural-age preparations. Its arbitrary proper-row preparation model has a third quotient, \(3\cdot2^L-2L-2\), described by retained total and first delay. Keep those three preparation domains separate.

Classical counter-based and collision-based automata already implement arbitrary tests and local synchronization by engineered rules. The publishable result is the exact threshold and natural erasure instants for this four-bit ladder, with an explicit timing-to-identifiability law and matched occupancy-only controls. Claims of a general survival or memory law would require different evidence. Possible venue *Journal of Cellular Automata*. **6/7/6/8/4/5/−1.** [Kutrib and Malcher, §§3–4](https://arxiv.org/abs/0907.5128) · [Arrighi, Fargetton and Wang, collision-based copy bands](https://arxiv.org/abs/0704.3961)

Use the closed formula in the execution paper



Pair with latency and equal-weight controls · TCS / Journal of Cellular Automata

- **Novelty 6** Exact remaining information depends on the erasure coordinates and observation horizon
- **Hardness 7** Proving birth and extinction times requires following two coupled carries
- **Domain 6** An interpretable cellular automaton example for delay-sensitive recovery
- **Obelisk 8** Shows equal retained totals may miss when a failure is detectable
- **Scoop 4** The collision rules are specific to this ladder
- **Supersession 5** A broader clock model may make this an example
- **Wait -1** Use the closed formula in the execution paper

<a id="pB10"></a>

### B10 · Subset Hadamard gates under full permutation CNOT symmetry

- **B10 subset Hadamards.** The elementary pure-$Y$ Lagrangian argument and CSS cut-projection splitting are the strongest parts. For $k>2$ with full standard logical $\mathrm{GL}(k,2)$, a subset physical Hadamard plus permutation preserves a pure-$Y$ logical Lagrangian, which must be one standard sector. In CSS the exchange ranks agree, eliminating both off-diagonal blocks. Stronger no-full-Clifford conclusions already have overlap with the Siegel parabolic ceiling of Koh et al. Isolate the exact gate no-go, saturated $k=2$ exception, or classification-free proof. **Ratings** 6 / 7 / 7 / 5 / 6 / 6 / −1. Local paper · [Koh et al., classification and Outlook](https://arxiv.org/html/2609.19250v1).

**B03 and B10 under the November automorphism no-go.** Zhan–Ye–Deng Theorem 2 forbids the full logical Clifford group on \(k\ge2\) prime-dimensional encoded sites, even allowing sitewise Clifford factors in addition to physical permutations. It uses a prime-order gate preserving no logical Lagrangian. The B03 subgroup \(\operatorname{diag}(g,g^{-T})\) preserves both standard Lagrangians. Its Singer cycle is compatible with the theorem, which imposes no indexed-check return period. B10 asks whether the smaller operation \(P_\pi H_M\) can have nonzero off-diagonal blocks in the fixed logical frame under the B03 subgroup. The full-Clifford no-go leaves that question open. Theorem 1 concerns Clifford gadgets on a single fixed physical partition and a full logical Clifford target. Kuehnke–Eisert's collective diagonal action and Prakash's multilinear radical impose no analogous subset-Hadamard or Singer restriction. Keep B10's classification-free sector-exchange theorem and \(k=2\) boundary as a short mathematical note. [Zhan–Ye–Deng, Theorems 1–2](https://arxiv.org/html/2611.29430v1) · [Kuehnke–Eisert, Theorem 22](https://arxiv.org/html/2612.16818v1#S3) · [Prakash, Theorem 3.4](https://arxiv.org/html/2612.00424v1#S3).

Use a short supplement with explicit logical conventions



Combine the exceptional case and gate obstruction · Physical Review A

- **Novelty 6** Koh already restricts the induced group, leaving exact gates and the small exception
- **Hardness 7** A pure-Y invariant replaces part of a full classification
- **Domain 7** Directly addresses limits on which Clifford operations are free
- **Obelisk 5** A secondary application of restricted access
- **Scoop 6** The same classification already narrows the cases
- **Supersession 6** The gate statement may become a corollary of a stronger symmetry theorem
- **Wait -1** Use a short supplement with explicit logical conventions

<a id="pF04"></a>

### F04 · Conditional dependence correction for entropy and flip sensitivity

For deterministic finite output Y of independent full-support binary inputs, H(Y) equals the sum of input entropies times flip sensitivities minus conditional dual total correlation. Equality with the weighted sum holds precisely for subcube fibres. For Boolean Y only constants and signed coordinates qualify.

The fair case has an edge-isoperimetric explanation. Projection residuals measure variance, with the conversion factor depending on the input bias.

[Austin, 2018](https://arxiv.org/abs/1809.10272) · [Ellis, Keller and Lifshitz, 2017](https://arxiv.org/abs/1702.01675)

Use as the equality lemma in F03 · information theory appendix

- **Novelty 3** Established dependence and edge-boundary inequalities make the identity a short synthesis. The previous novelty score was too generous.
- **Hardness 4** Condition on the other bits, then prove equality via all orderings of the chain rule.
- **Domain 6** The equality boundary is useful for entropy accounting in product models.
- **Obelisk 10** Detects an overcount when multiple switches cause the same event.
- **Scoop 2** The techniques are mature.
- **Supersession 9** High chance of immediate absorption into a general information inequality.
- **Wait 3** The lemma explains exactly when the ideal formula is valid and why duplicate causes change it.

<a id="p06"></a>

### 06 · Delayed anticommutation under one unitary shift

For a Hermitian involution A and unitary T on nonzero finite complex space, Aⱼ=TʲAT⁻ʲ. If A commutes at lags 1 through n−1 and anticommutes at n, the generated unital algebra contains M_(2ⁿ)(ℂ). Thus 2ⁿ divides dimension. No longer-lag signs are assumed.

A complete commutation matrix would permit standard Clifford rank arguments. The local lag hypothesis is the delta. An exact retained sharp algebra containing this factor already costs a multiple of 2ⁿ in faithful dimension. A stable noisy divisibility substitute is harder.

[Price, J. Operator Theory 39 (1998), pp. 179–182, Theorems 2.4–2.6](https://jot.theta.ro/jot/archive/1998-039-001/1998-039-001-010.pdf#page=4) · [Chao, Reichardt, Sutherland and Vidick, ITCS 2017, Theorem 3.8](https://arxiv.org/pdf/1701.01062#page=10) · [Gao, 2014, revised December 2015, Theorem 1](https://arxiv.org/pdf/1410.5688#page=3)

Unify the noisy bound with memory · J. Operator Theory / Quantum

- **Novelty 6** The missing long-lag signs and tracial variant survive the binary-shift comparison
- **Hardness 5** The exact proof is triangular, the conditional decoding estimate is subtler
- **Domain 6** A useful robust witness, with no general state-dependent guarantee
- **Obelisk 9** Forces operator dimension from a time-ordered menu
- **Scoop 4** Few exact short-lag competitors, substantial adjacent robust testing work
- **Supersession 7** A short matrix-unit proof is easy to generalize, the noisy constant may improve
- **Wait 3** Derive a sharp error regime or counterfamily and charge the actual retained memory

<a id="pWRITE"></a>

### WRITE · Minimum writes for full period in a grounded four-symbol feed-forward network

- The Palomar finite temporal model proof gives the exact least number of writes to obtain period $2^w$ with depth $w$ in its specified grounded model over $\mathbb F_4$, with supplied source values and held roots. The value is $\sum_{k=1}^w\min(\lceil2^{k-1}/2\rceil,w-k+1)$. The lower bound propagates ranks of finite differences modulo constants. A Pascal-digit schedule meets the bound. I checked closure through $w=128$ and sample trajectories through $w=8$. Its bipartite extension has an exact formula for the restricted single-Pascal-mode class and leaves an unrestricted one-write gap at $w=11$. Checks, [related use of Pascal finite differences](https://arxiv.org/html/2607.09340).

Expose the supplied sources and prove the bipartite variant first



Add the extremal schedule to the execution paper · TCS

- **Novelty 6** Temporal rank measures a constrained physical update beyond visible states
- **Hardness 6** The finite-difference obstruction and Pascal schedule meet exactly
- **Domain 5** Automata relevance turns on the synchronous rule
- **Obelisk 9** An explicit resource cost accompanies exact return
- **Scoop 3** The grounded alphabet and controller are specialized
- **Supersession 5** A general rank theorem could absorb the formula
- **Wait 1** Expose the supplied sources and prove the bipartite variant first

<a id="pSCAN"></a>

### SCAN · Right congruence and shortest witnesses for an iterated pair scanner

In the aligned scanner, equal pairs vanish, a differing pair emits its first letter, and an odd last letter is pending. Completion means no pending letter at any iteration. All appended-suffix tests classify a word by its sequence of pending letters, including the blank value. For any nonempty raw tail \(u\), encode each letter as the unequal pair that emits it. Placing one equal pair first or last realizes either first-pair event with the same nonempty successor and the same freely chosen pending letter. Iterating backwards realizes all \(6^d\) joint patterns and all \(2^d\) event patterns inside every exact completion-profile fibre. Empty completion profile has a nonempty representative \(AA\), which is essential when a literal empty raw tail would force the last event to zero. The joint record from just the final completion profile costs exactly \(6^d\) labels. I independently generated all joint tapes through depth three with raw tail \(AB\). H31 predecessor classification · Joint theorem and Lean proof · Independent finite check

For a particular fixed-tail tape, the exact shortest raw word length sharpens the local worst-case length statement. At a pass with successor length \(L'\), event \(f\in\{0,1\}\) and remainder \(r\), at least \(2L'\) letters emit the successor and two extra are needed if the first pair must tie. One final symbol is needed exactly when the remainder is occupied. These are simultaneously attainable by omitting the extra equal pair when \(f=1\). Hence the exact length is \(2^d|u|+\sum_{j=0}^{d-1}2^j(2[ f_j=0]+[r_j\ne\mathrm{blank}])\). The maximum gives the written \(2^d|u|+3(2^d-1)\). The novelty is the explicit prescribed-event product inside every right language class. Myhill–Nerode classification and Bennett's history recording are established. The 2019 reversible transduction work treats reversible machine classes and closure. I found no exact prior occurrence of this aligned scanner and every-fibre product, including recent targeted searches. Lead with the formal transition language, the sharp alphabet and length, and the alignment restriction. **6/6/5/8/4/5/+1.** [Nerode, 1958](https://www.jstor.org/stable/2033204) · [Bennett, 1973](https://ieeexplore.ieee.org/abstract/document/5391327) · [Reversible transductions](https://www.sciencedirect.com/science/article/pii/S0304397519304128)

Check the alignment convention and combine it with D10



Use as the constructive language example · Theoretical Computer Science

- **Novelty 6** The exact fixed-tail optimum refines an existing worst-case bound
- **Hardness 6** A matching backward construction must realize every pending symbol
- **Domain 5** A specific formal language limits broad impact
- **Obelisk 8** Connects suffix experiments to a minimal observation record
- **Scoop 4** Low pressure on this exact pair rule
- **Supersession 5** A transducer classification could generalize it quickly
- **Wait 1** Check the alignment convention and combine it with D10

<a id="pF01"></a>

### F01 · Saturation of a minimum XOR-closed binary cover

For required distinctions W and an XOR-closed family admitting a finite cover, let d be the minimum number of tests to avoid the zero answer on W. Even among longer covers the minimum number of distinct reports on W is 2^d−1.

Minimum test dimension belongs to the critical-exponent literature. A missing direction yields an immediate quotient. The reports need only detect against zero.

[Johnsen, Shiromoto and Verdure, 2015, §1](https://arxiv.org/abs/1505.05628)

Use the quotient lemma and the eight-position census · coding appendix

- **Novelty 3** The critical exponent and full-support language are prior art. Saturation follows by projection.
- **Hardness 3** One quotient and finite descent prove the exact claim.
- **Domain 5** Relevant to binary linear coding and representable matroids.
- **Obelisk 10** The third nonzero word at width two is compulsory under precisely these assumptions.
- **Scoop 2** Low direct activity around this elementary observation.
- **Supersession 9** A coding theorist could derive it immediately once the objective is stated.
- **Wait 3** Tie it to the operational source of W in F02.

<a id="pF05"></a>

### F05 · Asymptotic indistinguishability and worst-pair residual entropy

P differs from NP iff an NP target admits opposite-label pairs on which each fixed uniform polynomial-time predicate eventually agrees. For a supplied NP-complete language, equality holds iff a finite panel achieves zero worst-pair residual entropy over all input sizes.

A fixed unequal pair can always be separated. The quantifier is eventual for each test. Countable exhaustion does not extend to arbitrary polynomial advice.

[Related SAT search-tree comparison, Mahaney 1982](https://www.sciencedirect.com/science/article/pii/0022000082900022)

Preserve the equivalence and the uniformity caveat · F06 introduction

- **Novelty 3** The equivalence follows from countability and closure under finite Boolean combinations. The previous score conflated the open problem with the characterization.
- **Hardness 4** Diagonalization and the finite decoder are short. Checking the computational definitions adds work.
- **Domain 7** The target question is important, though the equivalence imposes no new lower bound.
- **Obelisk 10** Formalizes precisely when a retained answer loses a target distinction.
- **Scoop 2** The reformulation is remote from the busiest routes to lower bounds.
- **Supersession 9** Standard finite closure arguments subsume most of the result.
- **Wait 3** F06 strengthens the permitted records and localizes the witness. Publish together.

<a id="p05"></a>

### 05 · Signed product recovery with hidden calibration and erasures

On the 28 nonsingular parents of q(u,v)=u·v on binary six-space, seven independent signs identify a coherent calibration. With the specified 28 elementary rows and retained outputs, nine parents are necessary and sufficient for complete production. A universal fixed product under the hidden rule requires eleven factors.

The [28,7,12] code and tetrads are classical. At loss size twelve there are 231 peeling stalls, 63 ambiguous and 168 full-rank. This separates linear decoding from the permitted products. State the rule family and operator phase convention before a higher-rank claim.

[Lévay, Saniga and Vrana, December 2008](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.78.124022) · [Bergvall, December 2023, Definition 3.6 and following count](https://link.springer.com/article/10.1007/s40879-023-00711-3) · [Chikamai, Moori and Rodrigues, 2014, pp. 241–242](https://hrcak.srce.hr/en/file/193357#page=8) · [Di et al., June 2002, pp. 1571–1572](https://cnls.lanl.gov/~chertkov/Papers/02DPTRU.pdf) · [Schwartz and Vardy, March 2006](https://www.ece.mcmaster.ca/~schwam10/publications/MSjrnl6.pdf)

Unify with 14 and tomography · Quantum Information and Computation / DCC

- **Novelty 6** The seven-bit code and much of the weight bound are classical, the task-dependent obstructions survive
- **Hardness 7** Ordered words and the exact distinction between peeling and physical ambiguity matter
- **Domain 6** Useful to code and tomography specialists if a reusable theorem replaces a census
- **Obelisk 10** Central comparison of inference, production and experimental control
- **Scoop 4** The quadric code is studied, the hidden-rule interface is unusual
- **Supersession 6** SAT and orbit methods can extend a single 28-row count quickly
- **Wait 3** A common information model with 14 gives meaning to each minimum and protects the architecture

<a id="p14"></a>

### 14 · Unanimous products and order compatibility on split binary quadrics

For the stipulated split binary quadratic space of dimension 2m the unanimous singular outputs number at most 2(2ᵐ−1). Saturation constrains the two planes and imposes compatibility of local order choices under the specified signed multiplication convention.

Count saturation alone does not reconstruct phases or prove a global order. Carry the full return, orientation and lift assumptions from the linked proof. Combine with 05 and an explicit sign-sensitive experiment.

[Lévay, Saniga and Vrana, December 2008](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.78.124022) · [Cameron and Liebler, 1982](https://doi.org/10.1016/0024-3795(82) · [De Beule, Hallez and Storme, April 2007 preprint, §1 restatement of the parameter-2 classification](https://backoffice.biblio.ugent.be/download/434878/496217#page=2) · [Gavrilyuk, June 2023, tight sets of hyperbolic quadrics](https://www.sciencedirect.com/science/article/pii/S0195669823000100)

Prove the signed all-rank classification beside 05 · finite geometry / QIC

- **Novelty 6** Classical line classes cover the unsigned small equality, signed routes still impose extra constraints
- **Hardness 7** All-rank six-cycle and orientation arguments are stronger than search counts
- **Domain 6** Finite polar spaces have a natural interest in a signed analogue
- **Obelisk 9** Provides the consistency law for reconstructing an operator family
- **Scoop 3** Direct activity on this orientation rule appears sparse
- **Supersession 5** Finite order counts are fragile but the all-rank equivalence resists enumeration
- **Wait 3** Publish only once the sign-dependent portion is separated from the spread argument

<a id="pU4"></a>

### U4 · Continuously readable identity versus predictable future

With a decoder per stage the finest common identity is the component partition generated by all within-stage equalities. A record predicting all reports instead uses the intersection of those equalities. A clockless decoder also has to respect equal labels across stages.

This is the deterministic common-part construction. The four-bit example in R22 exhibits reversible endpoint recovery with no continuously available nonconstant identity.

[Common information and components, Fig. 5](https://arxiv.org/pdf/1206.1282#page=6)

State the common-part antecedent and retain the moving parity example · 11 introduction

- **Novelty 2** The component argument belongs to established common information theory.
- **Hardness 3** Connectivity and the factorization property need a short argument.
- **Domain 5** Useful language for distinguishing two information tasks, unlikely to stand alone.
- **Obelisk 9** Separates persistent identity from prediction and terminal recovery.
- **Scoop 1** There is little new priority to protect for the general quotient.
- **Supersession 9** The main statement is already covered by common-part theory.
- **Wait 3** Use one counterexample in the shared foundations paper.

<a id="p10"></a>

### 10 · Exact lumping, affine fibre rigidity and depth of interface observations

For coordinate laws fᵢ(eᵢ,Ke,z,t) differentiable in their first coordinate on the stated open product domain, Kf constant on a K-fibre makes the diagonal of local derivatives preserve ker K. Thus on each circuit derivatives agree. On a component strictly larger than each of its circuits, with an open product domain, this gives affine dependence with one slope per component, allowed to depend on Ke,z,t.

Exact lumping, distinct-pace observability and uniformization are established techniques. Keep the fibre hypothesis and the separate evolution of z. Compare the exact interface depth with the fixed-time approximation using the same admissible states.

[Li and Rabitz, 1989, exact lumping](https://doi.org/10.1016/0009-2509(89) · [Rogers and Pitman, 1981, Markov Functions](https://doi.org/10.1214/aop/1176994363)

Build one exact versus approximate paper · Systems & Control Letters

- **Novelty 5** The exceptional single-circuit case and the interface equality test survive classical observability
- **Hardness 5** Differentiation on a fibre and a Krylov staircase use familiar tools
- **Domain 5** Useful in model reduction if accompanied by sharp counterexamples to simpler criteria
- **Obelisk 10** Specifies precisely when a visible statistic determines future dynamics
- **Scoop 3** Exact structured fibres receive less attention than generic learned representations
- **Supersession 6** A matroid restatement and a multi-sector extension follow fairly quickly
- **Wait 3** Prove the exact and approximate costs for one common class before revealing the whole architecture

<a id="pJET"></a>

### JET · A regular four-mode nonoccupation branch of the Clifford commutator equation

The secular PTE study and constant-one bridge rule out a broad class of regular nonoccupation stationary branches by examining the undressed one-hopping exponential. An even Clifford algebra on eight Majoranas already supplies a counterexample. For occupation involutions $Z_j$, set $A=Z_1+4Z_2+2Z_3+3Z_4$, $D=Z_1Z_2$, and exchange the occupations $x=(+,+,-,-)$ and $y=-x$ by a hopping operator $B$ supported on that plane. With $h(t)=\frac12\log(\cosh(3t)/\cosh t)$,
$$
X(t,\delta)=\exp[tA+h(t)D+\delta B],\qquad [X(t,\delta),K(X(t,\delta))]=0.
$$
The three exponent terms commute. Paired Majoranas cancel the off-diagonal contributions to $K(X)$, and its diagonal action sums one-flip neighbours. The choice of $h(t)$ equalizes the resulting diagonals on the hopping plane. Setting $\delta=t^2$ gives an analytic branch with regular grade-two logarithm and a nonzero grade-four hopping term. A Spin conjugate of an occupation algebra containing $A$ must have the same four real invariant planes as $A$, so it cannot contain the hopping. At $t=\delta=\log 2$, scaling $X$ by $e^h$ gives a rational witness with $X_{xy}=39/16$ and $K_{xx}=K_{yy}=66625/256$. Proof and scope, exact checker, output.

The source computation for the undressed ansatz survives, with a missing positive spectator factor when embedded in additional modes. The audit establishes local refutation of the wider stationary claim and leaves the unrestricted constant-one inequality open. The bounded public search found general Clifford semigroup context. [Carlen–Lieb, Optimal hypercontractivity for Fermi fields](https://collaborate.princeton.edu/en/publications/optimal-hypercontractivity-for-fermi-fields-and-related-non-commu/).

Retract the incorrect implication now and combine the example with a corrected classification



Correct the exclusion now and include in the Clifford study · JFA appendix

- **Novelty 5** Diagonal quartic dressing defeats the local broad exclusion, with external priority unassigned
- **Hardness 6** The exact cancellation uses two resonant states and a varying diagonal term
- **Domain 5** Relevant to stationary reductions of fermionic inequalities
- **Obelisk 9** It blocks a false route to rigidity
- **Scoop 3** This internal claim has limited public exposure
- **Supersession 6** A classification of dressed branches would subsume the example
- **Wait 2** Retract the incorrect implication now and combine the example with a corrected classification

<a id="p08"></a>

### 08 · Extremal simplex between the cross-polytope and cube

One fixed list of k vectors in [−1,1]ⁿ with preparation-dependent convex mixtures realizes ±ceⱼ iff cB₁ⁿ⊆conv(vᵢ)⊆B∞ⁿ. At c=1 a list of n+1 exists iff a Hadamard matrix of order n+1 exists. For n=5,k=6 the threshold is 3−4√3/3.

The Hadamard correspondence has close antecedents. Retain the finite equality classification and the stated nine-duality eleven-state result after checking the sign-pattern reduction. Seek a stability gap away from Hadamard orders.

[Gillis and Glineur, September 2010, Theorem 1](https://arxiv.org/pdf/1009.0880#page=4) · [Nevskii, May 2022, pp. 2–3](https://arxiv.org/pdf/2205.03658#page=3) · [Adams–Zvengrowski study, Expo. Math. 21 (2003), zbMATH 1042.52010](https://zbmath.org/1042.52010)

Recheck D39 and seek stability · Discrete Comput. Geom.

- **Novelty 6** The five-dimensional optimum and equality class carry the novelty, Hadamard reduction is elementary
- **Hardness 7** The 152-orbit converse and its terminal case need substantial certification
- **Domain 5** One sharp nested-polytope constant has limited breadth
- **Obelisk 7** Gives exact classical costs for a finite set of contrasts
- **Scoop 3** Recent signaling work allows a different convex simulation model
- **Supersession 8** Small-dimension searches or general volume inequalities could subsume one number
- **Wait 3** Add a stability theorem or family before publishing a single extremum

<a id="p16c"></a>

### 16c · Directed Hamiltonian four-cycle parity in XOR–AND circuits

The function HC₄ is the XOR of six monomials, one for each directed Hamiltonian cycle on four labelled vertices, with the twelve directed non-loop arcs treated as independent bits. In a DAG with arbitrary affine operations and fanout, the current record is **9 ≤ J₁(HC₄) ≤ 14**. Every Walsh coefficient has valuation four. Divisibility by itself gives eight, and the next Walsh digits rule out an eight-gate DAG. One proof in M04 uses a 12-dimensional subspace of a 16-dimensional symplectic space and a forbidden six-dimensional orthogonality condition. An alternate written proof uses a quartic contraction of rank 30 against 28 for one class of circuits, plus a separate case. The manuscript's distinct two-output result is **J₂(HC₄) ≥ 8** with an arbitrary uncounted decoder on two affine outputs. M04 theorem, spectrum and exclusions

The current M04 TeX and the indexed cursor/publishable-manuscripts-19d4 abstract both still say fifteen. X02 gives the later 14-gate DAG. Six products pair arcs leaving and entering vertex 0. Each of the two directed triangles on the other vertices then contributes a four-AND block, for six plus four plus four. The X02 receipt records a checked explicit DAG and exhaustive truth-table agreement on all 4,096 inputs. Its isolated cubic block's three-gate exclusion is SAT evidence at the available receipt depth. Even a complete proof of block optimality would leave cross-block sharing open. The nine-gate spectra that agree modulo 8 after W/8 normalization are filter survivors. They do not compute the target. No gate count in 9 through 13 is resolved as the unrestricted optimum. Current M04 introduction · X02 circuit, checker receipts and open cases

**Closest direct external result.** Braulov, Chukhin, Kulikov, Levitskii, Levtsov, Mihajlin and Smal use the same XOR–AND cost model. Their 14 December 2026 Theorem 1.1 gives 3n/2−k for k-directional affine dispersers and 3n/2−O(log n) for an explicit polynomial-time family. Corollary 1.2 gives a multi-output lower bound in a model requiring all outputs to be computed. Here one chosen arc occurs in two cycle monomials. Set one other arc in each monomial to zero. On the resulting 10-dimensional coordinate subspace the derivative in the chosen arc direction vanishes identically. Thus HC₄ requires k≥11 in their definition and the theorem gives at most 7 with n=12. The general asymptotic priority belongs to their work. The concrete nine-gate obstruction survives. [Braulov et al., Theorem 1.1, Corollary 1.2, and precise disperser definition](https://arxiv.org/html/2612.22834v1)

Boyar, Peralta and Pochuev, March 2000, established the standard AND-count basis for Boolean functions. Splitting by an affine operand at each AND gives the basic Walsh divisibility directly. Each character sum on a cell of codimension at most s is zero or ±2 to the cell dimension. M04's strongest candidate contribution is the constraint on subsequent normalized Walsh digits and its application to structured low-degree functions. OpenAI's November 2026 Theorem 1.1 treats the formal directed Hamiltonian cycle polynomial over fields, including characteristic two. Its eventual arithmetic lower bound leaves room for fixed-size Boolean truth-table bounds because Boolean intermediate polynomials reduce modulo x²−x. An arithmetic circuit that agrees on bit inputs need not compute the formal polynomial. [Boyar–Peralta–Pochuev, TCS](https://doi.org/10.1016/S0304-3975(99)00182-6) · [OpenAI, theorem statement and formalization scope](https://raw.githubusercontent.com/openai/math/main/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026/README.md)

The adjacent HC₅ theorem claims J₁≥16 and J₂≥15 by written deductions plus exhaustive Walsh and directional-rank data. M04 reports agreement of two implementations. X02 records that a later Lean route still assumes the directional histogram, so the manuscript's computational proof and the pending certificate have distinct statuses. The uncounted decoder width curves are also separate from Braulov et al.'s multi-output result. Update M04 with X02, publish normative DAG encodings and HC₅ data provenance, and lead with the normalized-digit lemma and its small-cycle application. MFCS or a focused Theory of Computing Systems paper is a plausible fit after reconciliation. The strongest extension is a structural theorem on digit obstructions beyond the saturated case, with graph cycle families as tests. **Preliminary scores in order novelty, technical depth, domain value, project value, scoop, supersession, wait** are **8, 8, 7, 8, 8, 5, −3**. HC₅ certificate scope

The cross-check leaves 9 ≤ cost ≤ 14. The 14-gate witness is an upper bound. The later profile filters still need a proof of necessity.

[Braulov et al., December 2026 · explicit scalar lower bounds](https://arxiv.org/abs/2612.22834)

Retain 9–14 ANDs. F08 uses a different function and cost model · Boolean complexity

- **Novelty 4** One gate better than the manuscript, no optimality
- **Hardness 6** The Walsh obstruction and the explicit network require craft
- **Domain 5** Circuit specialists will ask for an exact minimum or scalable method
- **Obelisk 5** The four-cycle example tests lower-bound techniques. F08 supplies an independent case where encoder cost closes exactly.
- **Scoop 6** December lower-bound activity and automated synthesis make improvements plausible
- **Supersession 10** One smaller network instantly makes the headline obsolete
- **Wait 5** Require a matching lower bound or a transferable family before submission

<a id="p16t"></a>

### 16t · First unique recovery in a finite triangle-update machine

X03 concerns the Core model with 16 states, four over each visible value, three keys, and unequal consecutive keys. Core requires visible shifts, no fixed point for a repeated key, and distinct results for the two orders of distinct keys. One oriented triangle on a permutation of the keys must be fixed-point-free. For each fixed start and supplied first key, count the largest number of reachable joint replies (last key, lamp) sharing one endpoint over all histories up to the horizon. The universal saturation horizon is **18 writes**, counting the supplied first key as write 1. The witness high from (1,3) with first key 0 reaches five replies at the maximum endpoint load through 17 and reaches all six at endpoint (3,0) at 18. D48's five- and seven-write summaries are different guard sets and a prefix promise. X03 exact scope and witness · D48 guard-sensitive results

The seven finite goals account for 229,417 grounded clauses and 700,079,729 resolution steps. The complete log records the separately checked exact refutations. The checked sharpOfTapes theorem takes those seven exact goal types as hypotheses. The final closed application was never compiled as a single declaration, and this audit read the saved logs and interface without replaying the tapes. A certificate bundle can substantiate the split proof when it ships theorem types, hashes and replay instructions. Saved full audit · Checked reduction statement

The external reference class is finite-state estimation and quantitative detectability. Yin's 2019 survey defines state estimates and includes K-detectability by bounded estimate size. Zhang's June 2026 §2.4 and §3 use the powerset observer and study ordered observers estimating an earlier state from labelled observations. The present ambiguity is conditional on an endpoint with all admissible histories through a write threshold, and the result is a sharp extremum over guarded machines. Neither reference gives the exact value under these guards. For a fixed machine, an ordinary breadth-first search on (endpoint, last key, lamp) computes first arrival depths for all replies. The hard part is the extremum over Core machines with the oriented-triangle guard. This gives a natural brute-force reference for future guard and state-space generalizations. Publish the model definition and exact witness before asserting broad recovery implications. A focused SAT/ITP certificate or discrete-event-systems case study is more plausible than a standalone result about generic observers. **Preliminary scores** are **6, 8, 4, 7, 3, 3, +1**. [Yin, state estimation and detectability survey](https://arxiv.org/abs/1903.11413) · [Zhang, §§2.4–3](https://arxiv.org/html/2606.26503v1)

Prove a formula over graph or update families before pitching a paper



Keep only the verified finite example · appendix

- **Novelty 5** A sharp horizon for this machine survives standard observer constructions
- **Hardness 5** Seven finite exclusion checks and the reduction need reliable interfaces
- **Domain 2** The transition rule is too specialized for a general automata audience
- **Obelisk 7** Directly calibrates what a logged update can recover
- **Scoop 1** Unlikely to be rediscovered independently in this exact form
- **Supersession 8** A parametric observability index would subsume the instance
- **Wait 4** Prove a formula over graph or update families before pitching a paper

<a id="p03"></a>

### 03 · Six indefinite quadratic measurements on real four-space

For v=(a,b,c,d) read a²−b²+c²−d²+2(ad+bc) after I,T,U,TU,UT,TUT in temporal order, T(v)=(a,c,b,−d), U(v)=(a,−b,d,c). Let L append differences 1−6, 2−5, 3−4 to the six-vector F. For all real v,w, 3D≤‖L(F(v)−F(w))‖²≤6D where D=‖v−w‖²‖v+w‖², both sharp.

Generalized real phase retrieval already supplies the six-measurement phenomenon. What remains is a restricted finite orbit and the specified metric. Normalize away scale and the problem changes. Require a constrained optimality or robustness theorem for a standalone paper.

[Wang and Xu, May 2016, arXiv:1605.08034v3, Theorems 2.1 and 5.1(i–ii)](https://arxiv.org/pdf/1605.08034#page=26) · [Peng, Han and Huang, June 2025, abstract](https://arxiv.org/abs/2506.22053) · [Rajaei, December 14 2026, abstract](https://arxiv.org/abs/2612.23443)

Use inside sensing unless constrained optimality is proved · appendix

- **Novelty 2** Six measurements exist already and the weighted map is a symmetric square
- **Hardness 3** After the alternating form is found the constants follow from Cauchy
- **Domain 4** Frame theorists would need a design constraint beyond existence
- **Obelisk 7** Specific short measurements test accessible reconstruction
- **Scoop 2** The generator alphabet is local and the general problem has prior solutions
- **Supersession 9** An isometric change of coordinates already subsumes the apparent quartic phenomenon
- **Wait 4** Prove a uniqueness or optimality result over a natural class of meters before release

<a id="pS14"></a>

### S14 · Full permutation logical groups of strictly self-dual CSS codes

Intermediate logical dimensions six through eight in the strictly self-dual CSS problem. The four existence questions were answered by Kornstein, Theorem 2 and Corollary 3. Only compare verified lengths at matched distance.

The logical group, physical permutation action and equivalence convention must all match. No new existence claim survives.

[Kornstein PDF](https://zenodo.org/records/23762201/files/kornstein-2026-self-dual-codes-full-logical-groups.pdf?download=1) · [Version DOI](https://doi.org/10.5281/zenodo.23762201) · [Koh et al., §VII](https://arxiv.org/html/2609.19250v1#S7)

Archive existence. Reopen only at improved matched distance and length · coding theory

- **Novelty 2** Kornstein Theorem 2 and Corollary 3 cover all four actions and use the same 318-coordinate module
- **Hardness 7** Selecting invariant isotropic checks and certifying the quotient remains nontrivial
- **Domain 6** A length improvement with weaker distance is useful only as a tradeoff
- **Obelisk 6** Symmetry costs inform the implementation model without exposing the architecture
- **Scoop 1** The existence priority has already been taken
- **Supersession 9** A search optimizing the distance-length frontier can displace the two residual constructions
- **Wait 4** Only a fixed-distance saving or certified optimum warrants reopening the submission

<a id="p15"></a>

### 15 · Hemispherical transforms, adaptive location and time-lag signs

A stationary half-circle response retains the constant and weighted odd Fourier modes and kills nonzero even modes. Adaptive binary location cuts on one persistent point halve the search interval. A directed time-lag statistic in the stated moving model can separate signs hidden at equilibrium.

The hemispherical transform and bisection are known. Temporal structure and a persistent point must be declared. Use the hidden-sign pair to show exactly when adding histories refines a quotient.

[Gautier–Kitamura](https://kitamura.sites.yale.edu/sites/default/files/files/rcbinary_econometrica_mainsection_0.pdf) · [Rubin](https://doi.org/10.2478/s13540-014-0198-9) · [Jiao–Zhu, Theorem 2.3 and citations](https://arxiv.org/html/2608.01721v1#S2.SS1) · [Kamilov et al.](https://bigwww.epfl.ch/publications/kamilov1204.html) · [Levitt–Guţă–Nurdin, Theorem 4](https://arxiv.org/pdf/1612.02681#page=6)

Use the two-time example inside 10 · appendix only

- **Novelty 2** Fourier zeros, ordered search and Gaussian precision inversion exhaust most headlines
- **Hardness 3** Diagonalization and binary search are routine, the two-tap calibration adds some work
- **Domain 3** A further specialist paper requires an unknown-drift identifiability result
- **Obelisk 7** A useful example of what changing the observation time reveals
- **Scoop 2** Small local examples face low exact competition
- **Supersession 9** A general observability theorem readily absorbs the special experiments
- **Wait 5** Keep the transparent witness and avoid a standalone priority claim

<a id="pM10"></a>

### M10 · Preparation contextuality in the full 24-cell model

- **Exact collision.** Hance, 9 September 2026, proposition 5 and Theorem 6 identify the full 24-cell subtheory and its preparation contextuality from a hexagon. The paragraph after Eq. (2) establishes the isolated hexagon threshold 2/3 and leaves the full threshold and measurement contextuality open. The trureturing group publicly proves the exact same full preparation threshold λ≤1/2 for arbitrary measurable ontic spaces, with a 24-point construction and all preparation mixture equivalences. The proof-file commit is dated 10 October 2026 at 07:28:53 UTC. Its response ξ=(1+b u·n)/2 extends affinely to all effect mixtures, so universal simplex attainment follows from its construction even though its dossier addresses preparation only. At zero visibility one can take a single ontic state and constant sharp-effect responses of one half if equivalences are taken relative to the fully depolarized preparations. The preparation threshold is known verbatim and the universal threshold is a formal corollary of the public witness. [Hance §“Polytopes, quasiprobabilities and contextuality”](https://arxiv.org/html/2609.10078v1) · [trureturing proof source, 8fb81fc](https://github.com/the-omega-institute/trureturing/blob/8fb81fccf2887daa3f5aea28369130002676660e/D5/S3/QuantumContext/HanceTwentyFourCellThreshold.lean) · [Preregistration #14971](https://github.com/the-omega-institute/trureturing/issues/14971)
- **Surviving delta and independent check.** The local 8-state model is a strict compression. In the convention V={±e_i}∪{s/2}, take the four vertices ±e₁±e₂ and the four vertices ±e₃±e₄ of V°. Their average is zero and their second moment is I/2. The affine maps μ_v(w)=(1+2λw·v)/8 and ξ_s^±(w)=(1±w·s)/2 reproduce the full table and mixed operational equivalences. At λ=1 use state-dependent midpoint distributions on those vertices and retain the same affine responses. The local additions beyond this explicit model include exact cardinality lower bounds of eight at both endpoints, the 19-dimensional span of pairwise preparation equivalences, and six two-effect equivalences ruling out deterministic response assignments. Verify the lower-bound argument over the reals, given that the present finite Lean model uses rationals. Add arbitrary-space treatment or cite the October measurable-space result for the upper threshold. Selby et al. supply the general LP framework. Correct the local bibliography to *Physical Review Letters* **132**, 050202. M10 manuscript and Lean scope · [Selby et al.](https://doi.org/10.1103/PhysRevLett.132.050202)
- **Resource claim.** Spekkens, Buzacott, Keehn, Toner and Pryde already give the classical parity-oblivious ceiling 1/2+1/(2n). Chailloux, Kerenidis, Kundu and Sikora give the optimal quantum bias 1/√n and anticommuting constructions achieving it. For the specified four-bit realization the local (2+λ)/4 performance against 5/8 is a direct specialization. Its coincidence with the full preparation threshold is a useful interpretation. The robustness expression uses the stabilizer signed-decomposition norm convention. Keep the exact magic calculation distinct, and correct the unqualified unique-lift claim. The 55-variable rank calculation imposes noiseless sharp eigenprojector constraints. For fixed λ<1, adding a sufficiently small constant Hermitian perturbation orthogonal to the four observed Paulis and the identity preserves positivity, affinities and the operational statistics. This defeats uniqueness in the manuscript's current fixed-visibility wording. Specify uniqueness at the noiseless frame or for families fixed by a unique sharp endpoint and a prescribed depolarizing channel. [Spekkens et al.](https://arxiv.org/abs/0805.1463) · [Chailloux et al., Theorem 1 and §3](https://arxiv.org/html/1404.5153v3) · Local lift code
- **Peres status.** Bu, Wu and Xu, 17 December 2026 v1, Theorem 2 claims the complete complex-dimensional KS minimum of 18 rays. Theorems 1 and 3 give the 25-ray lower bound in complex dimension three and CEG18 uniqueness at the global minimum. The paper addresses ideal rank-one projective rays, orthogonality and state-independent Kochen–Specker assignments. M10 addresses a prepare-and-measure probability table with noisy preparations and rank-two effects in its two-qubit implementation. The December theorem leaves its visibility, stochastic measurement-only model and cardinality results intact. [Bu–Wu–Xu, Theorems 1–3](https://arxiv.org/html/2612.27917v1)

Do not submit this as an answer to the original threshold question



Keep the eight-state compression only · appendix

- **Novelty 1** An earlier public argument already achieves the threshold
- **Hardness 3** Checking the shorter hidden-state model is elementary
- **Domain 4** A minimum-cardinality theorem could still matter
- **Obelisk 4** Demonstrates resource sensitivity of a finite readout
- **Scoop 1** First priority for the threshold is already gone
- **Supersession 10** The earlier threshold fully subsumes that headline
- **Wait 5** Do not submit this as an answer to the original threshold question

<a id="pS4"></a>

### S4 · Quadratic constraints on identical-copy Bell support

- **Exact target.** For pure ψ, put bψ(q)=|〈Φq|ψ⊗ψ〉|². Every qᵀMq=c on its support should follow from stabilizer and subsystem-purity constraints after affine Clifford relabeling. On the stabilizer-free core the polar form gives T=Ω(M+Mᵀ). The manuscript derives x(u)=x((I+T)u)x(Tu) for x(u)=|〈ψ|P_u|ψ〉|, then T²=T and pairwise commuting symplectic projections. M16 manuscript
- **Direct source.** Aguilar, Jerbi, Eisert and Bittel, 23 September 2026, arXiv v1, pose this conjecture explicitly in Discussion. Definition 3 and Eqs. (27)–(29) separate Bell sampling on identical copies from the Pauli distribution. Lemma 4 derives a signed generalized-purity identity and their examples exhibit the stabilizer and subsystem-purity families. Their learner uses these families and simultaneous block diagonalization. I found the conjecture and adjacent results in primary text and no later public proof in the scoped searches. [Aguilar et al., Discussion and §§2–2.1](https://arxiv.org/html/2609.27565v1)
- **Release blocker.** M16 literally defines the support using ψ⊗ψ*. This produces the Pauli distribution and gives bψ(0)=2⁻ⁿ for every pure state, forcing c=0 for every homogeneous written quadratic. Its c=1 witness consequently contradicts the local definition. The script’s exact complex witness uses 〈ψ|I|ψ*〉=0, the overlap for identical copies, aligning with the external conjecture. Correct the support definition and state the complete analytic proof in the article. M16 verification script
- **Proof bridge checked on paper.** Shifting a Bell label by u changes its quadratic phase by qᵀ(M+Mᵀ)u+uᵀMu. The resulting character is the eigenvalue of P_Tu⊗P_Tuᵀ, giving the claimed two-copy conjugation and absolute-expectation factorization. The finite-orbit proof uses x(u)>0 to make x(T^j u) nondecreasing. Once that orbit is periodic, the complementary factor has magnitude one and its Pauli label vanishes by stabilizer-freeness. Interchange T and I+T and combine the two annihilations at a sufficiently large power of two by Frobenius. The support of x spans since a Pauli commuting with it commutes with the entire pure-state projector. The idempotent’s symplectically orthogonal image and kernel give a Clifford split. The Pauli square-sum factors across that split and saturates both marginal purity bounds, so the two subsystems factor. In that basis a partial SWAP supplies the corresponding quadratic, and the difference is an affine linear Bell constraint, hence a stabilizer constraint. Show also how U⊗U gives the affine Bell action and how to restrict to the stabilizer core. These steps establish plausibility of the intended conclusion beyond the literal erroneous definition.
- **Certificate and next result.** Read frobenius_pigeonhole_rigidity, pure_state_forces_idempotent and idempotent_subspace_commutes as algebraic lemmas with hypotheses. Commutation alone proves that the generated algebra is Boolean. To call the image of the constraint space itself an algebra, prove closure under products by showing that product factorizations across two commuting projections refine to their common eigenspaces, which produces the intersection partial-SWAP constraint. Keep the separate real/rational quadratic-ideal rank computations out of the main claim unless their evaluation data, modular rank argument and real-case upper bounds are carried into the supplement. A useful follow-on is quantitative rigidity with a stated stabilizer gap, plus a comparison with the learning algorithms for exact versus approximate constraints. M16 Lean algebraic certificate

Correct the two-copy convention, archive or pursue a distinct mixed-state theorem



Withdraw the priority claim · optional formalization note

- **Novelty 1** Haug Theorem 1 contains the classification and Boolean structure
- **Hardness 5** A nontrivial factorization proof exists already, formal translation remains
- **Domain 8** The question matters for efficient learning even though it is answered
- **Obelisk 7** Shows how to detect a latent product structure
- **Scoop 1** The exact race was already decided at the September posting
- **Supersession 10** The earlier paper also addresses robustness
- **Wait 5** Correct the two-copy convention, archive or pursue a distinct mixed-state theorem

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

[Selected rows](Selections.csv) by wave and archive, {'1': 23, '2': 33, 'A': 29, '3': 82}. [Expanded rows](Library.csv), {'1': 21, '3': 76, '2': 29, 'A': 143}. An archive decision for a supporting row survives promotion of its parent family. Original caveats and classifications remain in the linked evidence for provenance. The final bucket and current action take precedence. This is a private triage, and no paper was sent.

See the reader register, including 44 integrated updates and R01–R73.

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

**F08 · Run in parallel.** Send the balanced parity proof and the two-gate witness for independent checking. Compare unrestricted and systematic encoders. First unresolved example to target is levels six and five at seven output bits. Search for a three-gate construction or exclude it. The 14-gate directed cycle concerns a separate function.

**Parallel reviews.** Audit U1 for the passage from a single orbit to arbitrary support. Run U3 against the November fusion formula next. In U2 count fresh preparations even when queries interleave. For U6 verify matched control access. U4 and U5 belong with 11.

**W2 packages** · [F08](#pF08), [U1](#pU1), [U2](#pU2), [U3](#pU3), [S5](#pS5), [B09](#pB09), [S12](#pS12), [U6](#pU6), [SIDE](#pSIDE), [S7](#pS7), [12](#p12), [B10](#pB10), [08](#p08), [16c](#p16c)

### Wave 3 · The architectural paper

**First paper.** Open with the unknown continuation in F02 and the height-two example in F03. Show how the critical cover F01, sensitivity correction F04 and the gate results F08 change the answer under different restrictions. Include F05 and F06 as an exact boundary on what this establishes about computation. F07 is this synthesis, with no separate priority claim. Then prove the finite predictive quotient, exact command recurrence, sharp-algebra extension, and the joint optimization of release and memory. Present D11 as the genuinely guarded model. Do not treat a forbidden word as a freely observable failure unless it is part of the specification. Include the loss experiment, constant-command example, noisy serial lower bound and the unsharp counterexample. Send to a quantum information or theoretical computer science audience after a focused dilation and automata comparison.

**Second paper.** Join 05, 06 and 14 by separating a sign inferred from linear constraints, a permitted product constructing it, and an observable phase in a physical realization. Use lag divisibility and the Majorana price as sharp lower bounds. Include access to a reference explicitly. Preserve 10 as the continuous exact-versus-approximate comparison, with 15 as a control.

**Third paper if independently validated.** Put the first-return factorization and operational phase tests together only if one instrument model implements both. Otherwise the trace classification is a short probability and quantum dynamics paper. The categorical quotient counterexample should precede any proposed general duality.

**W3 packages** · [11](#p11), [F03](#pF03), [D11](#pD11), [F02](#pF02), [F07](#pF07), [F06](#pF06), [U5](#pU5), [D10](#pD10), [D71](#pD71), [F04](#pF04), [06](#p06), [WRITE](#pWRITE), [SCAN](#pSCAN), [F01](#pF01), [F05](#pF05), [05](#p05), [14](#p14), [U4](#pU4), [10](#p10), [JET](#pJET)

### Archive and internal use

**Standalone submissions to drop** · [16t](#p16t), [03](#p03), [S14](#pS14), [15](#p15), [M10](#pM10), [S4](#pS4). Keep negative results and finite checks accessible. Reopen an item only when its changed hypothesis, matched comparison, or broader theorem is written down. A number appearing in multiple packages is not multiple independent evidence.

<a id="receipt"></a>

### Verification receipt

[Claim-by-claim proof status](Evidence.md) · [Reproduction instructions](Reproduce.md) · [Primary review of the top seven](../frontier-closure-20261220/index.html)

- **Input continuity.** [Fresh source checks](sources.log) recompute all 167 selected hashes against the preceding audit. There are 166 matching historical comparisons. H12 has three secondary matches and no original hash. All 33 TeX Git identifiers match. The 59-member Fisher archive passes CRC. [B03a manifest](inputs.log) · [Closure manifest](closure.log) · [Recheck script](verify_sources.py). The source study’s ten categories and twenty adjacent lists, venue screens, public indexes and unresolved access are detailed in [coverage](../frontier-second-pass-20261220/index.html#eCoverage) and [proceedings](../frontier-second-pass-20261220/index.html#eIndexes). The first STOC, FOCS, QIP, ITCS and COLT program screen counted 854 entries. The later ISIT and SODA screens covered 569 and 243 research records respectively. No exclusivity follows from a failed search.
- **Search cutoff.** The ten-category [submitted-date query](recency.log) from 18 December 23:19 to 20 December 23:19 UTC returned [zero publicly indexed records](now.xml), with [328 in the previous interval](control.xml). The late-day release and inaccessible, private or unindexed manuscripts cannot be cleared by that result. Google Scholar blocked direct requests and MathSciNet required an institutional login. The [earlier index audit](../frontier-second-pass-20261220/notes/Indexes.md) and [later closure](../frontier-closure-20261220/Integrity.md) document alternate primary sources and zbMATH work.
- **Archives.** The [14 Git packet records](../frontier-closure-20261220/PacketReceipt.csv) account for 17,201 member occurrences. The seven retained recovery binaries were rehashed here. Seven earlier objects have their original validation receipts. The October 13 completed OPEN-ITEMS.md and handoff REMAINING-SCOPE.md and JSON remain unlocated as original bytes. The recovered 166-turn dialogue is secondary evidence. An additional [loose-file search](loose.log) in the worktree, Documents and Downloads found no matching filenames. [Archive and historical Lean evidence](../frontier-closure-20261220/Integrity.md).
- **Lean history.** The 469,333-byte revision checks after documented proof-script repair and split into 208 and 186 entries. The 633,921-byte revision contains false mask claims. [Checked counterexamples](../frontier-closure-20261220/Counter.lean) use 288 and 544. [Semantic bridge](../frontier-closure-20261220/Equivalence.lean) recovers the historical lookup optimum, separately checked on 11,520 keys. This does not validate the false lemmas. The old exact hashes of AdjointSewing.lean and MomentumZeroFullTest.lean remain absent. The [diagnostic history](../frontier-second-pass-20261220/Proofs.csv) distinguishes direct passes, repairs, and successors.
- **New verification.** [24-module Lean 4.36 replay](Lean.log) with [script](recheck/verify.sh) compiled local sources, replayed Result, and passed export checking through default, paranoid and Nanoda checks. [Future-row audit](logic/proof.log) and [fresh replay](logic/kernel.log) cover 39 named theorems. [Graph optimization](frontier/Graph.md) has its own [Lean source](frontier/Graph.lean) and [axiom report](frontier/Graph.log). [Graph replay](frontier/kernel.log) confirms the optimized subset and incidence lemmas. Independent review here means separate derivation within this audit. There has been no external referee report. The reversible dimension proof, the general quantum recurrence, return laws, cylinder reduction and D≥4 converse remain written mathematics. Machine verification of a conditional implication does not discharge its inputs.
- **Reproduction.** Run the scripts in the [local instructions](Reproduce.md). The offline reader is [index.html](index.html). [Reader test](html.log) · [Numerical validation](checks.log) · [Digests](SHA256SUMS). The linked earlier registers and local source paths must remain available for the evidence links. This private report contains no submission or external communication.
