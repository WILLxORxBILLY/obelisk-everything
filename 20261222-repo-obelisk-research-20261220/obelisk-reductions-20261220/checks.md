# Verification and closest antecedents

## What was challenged

**Review status.** These are written deductions and candidate papers. The proofs received internal adversarial review in this session. Three separate derivations covered the stream construction, graph flags and the abelian entropy bound. The ordered-product extension, source versus execution separation, menu theorem, sector rate and Pauli bounds are subsequent deductions reviewed by their author here. No new end-to-end Lean certificate or independent journal review is claimed.

**Proof dependencies.** The source versus execution result uses the last-letter construction and optimizer characterization. Its binary three-terminal example also follows by combining the last-letter proof with the earlier binary theorem alone. The abelian proof uses a fixed-entropy norm extremum. The ordered-product argument reuses only its scalar localization after checking the replacement matrix inequalities. The graph and Pauli finite results are independent of the common-information argument. The sector rate relies on all-input sharpness and finite dimension.

**Finite checks.** A fresh arithmetic pass in the new study directory checked the following. The calculations provide regression tests and finite certificates. The analytic implications appear in the chapters.

- Reconstructed all 175 failed recovery demands of 62 case tables, using the earlier expression parser. Verified all 892 edges, all component colorings and equally sized cliques. These are the inputs to J17. The all-horizon command model is an explicit extension.
- Built the nested sets and checked the induced injections on the six-point instance through horizon nine. The first sizes are 1, 4, 13, 40, 121 and 364. The quantum lower bound is analytic.
- Enumerated the 67 binary subspaces in four dimensions against all 16 transvection axes. All 1,072 cases agree with the maximal isotropic subspace count. This checks the finite rank identity.
- Checked the rank partition for blocks one through eight on a two-level mixed-state example with distinct signal and center bases. Computed the kept mass using basis overlaps. This test does not establish the asymptotic rate.
- Certified all ten scalar bounds of the group proof by rational interval arithmetic. The tightest of the two direct tests exceeds 0.01683885. Independently screened 49,800 parameter pairs using floating-point arithmetic.
- For both the order-six cyclic and symmetric groups verified the exact probability of all 216 triples at radius $3/4$ and 36 active centers. Tested the singular-moment inequality on 12,000 sampled distributions per group for orders three, four and six. The universal proof uses interpolation and the Taylor estimate.

## Closest literature

**Information in a reversible stream.** [Nayak, quant-ph/9904093v3, Theorem 2.3](https://arxiv.org/pdf/quant-ph/9904093#page=2) proves a binary serial encoding lower bound. [Schumacher and Westmoreland, quant-ph/9912122v1, Eq. 17](https://arxiv.org/pdf/quant-ph/9912122#page=8) give the capacity center condition. These are known ingredients. The candidate addition is uniform achievability for every prefix with fixed reversible transitions and charged storage of the failed compression subspaces. [Winter's visible compression problem](https://arxiv.org/abs/quant-ph/0208131) concerns an entire output block. The stream decoder needs only one final output and cannot erase the internal past. The two tasks have different hypotheses.

**Graphs.** [Cubitt et al., 1310.7120v3, Theorem 27](https://arxiv.org/pdf/1310.7120#page=13) establish multiplicativity for projective rank. [Meng and Ramamoorthy, Lemma 2](https://arxiv.org/pdf/2402.01549#page=16) give the static relation with side information. [Ciardo et al., §6.1.1](https://arxiv.org/pdf/2609.20678#page=28) study rigidity for Kneser graphs. The question to referee is whether the nested constraint arising from one update per symbol and the exact six-point finite cost already occur in the literature.

**Sharp simulation.** [Bluhm, Rauber and Wolf, 1708.04898v4, Theorem 7.1](https://arxiv.org/pdf/1708.04898#page=19) distinguish quantum size with classical information free. Here all multiplicities count and the decoder must support future commands. [Blondel and Nesterov, 2009](https://doi.org/10.1137/080723764) give the independent-row spectral antecedent. Neither spectral radius nor the static block decomposition alone is a novelty claim. The robust reverse-path construction is the point to check.

**Common information.** [Liu, Xu and Chen, Theorem 1](https://arxiv.org/pdf/1010.3613) give multi-terminal context. [Sakai and Iwata, Theorem 1, Eq. 271](https://arxiv.org/pdf/1601.07678#page=24) establish the extremal norm bound needed at fixed entropy. [Witsenhausen's trace bound](https://epubs.siam.org/doi/10.1137/0131026) is a strong antecedent for two terminals. The full equality scope of that paper was not independently cleared here. Lead with three or more terminals. No priority claim for the pair case.

## Search and reproduction boundary

The literature check used primary PDFs, web search and full-text academic search in English. It targeted reversible automata and serial coding, visible compression and channel simulation, graph products and orthogonality, independent-row spectral growth, Pauli compression, symmetric sources, noisy parity, and group convolution. These are targeted comparisons during the December 20 Chicago session. They are not a fresh all-venue or global priority audit.

The prior ranking is a source map. The current work uses the snapshot in the revised portfolio, its foundations and proof companion, the completed companion review including J17, and the original 62 tables. The numerical and interval checks are reproducible with the two scripts in this study, tests.py and verify.py, run from the study directory with Python and NumPy. No change to a frozen study, public posting or submission was made.

**What could overturn the conclusions?** A stream upper construction must charge the clock, every seed and every failure space. Replacing it by a discarded bath would change the rate problem. A counterexample to the entropy localization for one valid probability vector would undermine the group lower bound. The graph result must use one decoder across lengths. The robust sharp converse needs every input state, so average-case benchmarking on a small source family cannot establish it.
