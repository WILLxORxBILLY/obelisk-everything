# Obelisk | What survives the third audit

20 December 2026 · Private proof and publication review · Supersedes the previous top seven

**Lead with B03a and S1.** All seven retain a defensible narrower core. The biggest change is mathematical. The earlier B03a distance exponent can be exceeded using standard ingredients in a different order. Do not lead with the old exponent. No announcement, upload or submission has been made.

|Order|Claim|Verdict and first action|
|---|---|---|
|1|B03a · permutation CNOTs|**Stronger theorem.** Submit the weight-five threshold and the weight-eight distance result together. Quantum / IEEE TIT.|
|2|S1 · rank resolvability|**Counterexample confirmed.** Start with the two-qubit channel. Include the sector law. Quantum / IEEE TIT.|
|3|01 · noisy parity|**Exact evaluation survives.** Add the sharp optimizer support and credit the earlier convex and spin mechanisms. IEEE TIT.|
|4|S10 · six fermionic modes|**Global minimum confirmed.** Lead with the short identity and stability bound. Quantum / JMP.|
|5|B03b · minimum length|**Minimum proved in range.** Include the large-prime test in the theorem. Quantum / IEEE TIT.|
|6|S2 · optimal Rényi references|**Main theorem repairable.** Correct the algebra, product argument, references and table before release. Quantum.|
|7|B03c · 15-qubit CSS code|**Uniqueness confirmed by enumeration.** Pair with the symmetry paper. The minimum length is prior art.|

This is a publication sequence incorporating the strength of the new arguments and remaining editorial work. The original [50-row comparison](../frontier-second-pass-20261220/index.html) is retained for the other results. No unexplained change in numerical scores is intended.

## B03a changes the first paper

[Problem 6.2](https://arxiv.org/html/2609.16542v1#S6) asks first whether the exponential length scale is attainable and then for the optimal tradeoff. The first question has a positive answer. There is no general optimum here.

1. At check weight and total qubit degree at most five, a path product already realizes $d=2^k$ for large $k$ with $\log_2 n=k^2/2+O(k)$. This matches the coefficient forced by Mao, Sun and Zhang's CSS lower bound.
2. At both budgets eight, for each fixed $0<\eta<1$ one can attain $d=\Omega_\eta(n^{1-\eta})$ with $k=\Theta_\eta(\sqrt{\log n})$. At fixed limiting coefficient $k/\sqrt{\log_2 n}\to c\in(0,\sqrt2)$ the argument gives every exponent below $1-c^2/2$. The coefficient shrinks as the target exponent approaches one. No linear-distance claim follows.
3. The new step is to fix all but one logical qubit of an almost-linear-distance CSS family before weight reduction. Introduce symmetry only in the outer classical factor. Otherwise a weight-reduction operation might destroy the permutation action. The [main proof](Freeze.md) works with arbitrary overlapping X supports. [A second review](FreezeReview.md) and [the torus construction](HLL.md) exploit the lifted product's special disjoint supports. Keep the graph refinements in an appendix or separate paper. The main exponent does not need them.

**What could have broken it.** Dependent X columns introduce extra homology. Dropping inner checks without controlling the syndromes can change the code. The eight-bound presentation first deletes trivial qubits, then retains a full symmetry-invariant set of syndrome sites. Direct elimination on 1,274 qubits removed 252 Z rows while preserving ranks 392 and 879 and the full 168-element logical action. In the separate overlapping-cube test, fixing an already fixed logical a second time added no constraint. The proof requires independence. [Full product test](flag.txt) · [Overlapping support test](cubecheck.txt) · [Mixed-sector test](torus.txt).

**Novelty discount.** The exact tensor-product distance calculation has a close antecedent in [Zeng and Pryadko, Theorem 17](https://arxiv.org/pdf/2007.12152#page=13). Logical gauging and weight reduction are published or preprinted tools. The contribution to defend is the joint parameter theorem under full coordinate permutations. Outside priority for that synthesis is unestablished. The current nine-bound draft is exposed to immediate improvement, including by the proofs in this review.

## What the other six retain

**S1.** The discarded qubit can purify every target on the transmitted qubit. Rank one suffices for every block even at zero error, while the transmitted qubit carries one qubit per use. This contradicts [Atif, Pradhan and Winter, Conjecture 33](https://arxiv.org/pdf/2306.12416v3#page=16) under Definition 27. Their printed finite-block upper bound also fails on the mixture of three Pauli dephasings. Do not infer that the asymptotic upper bound fails. The [new critical fixed-error formula](S1.md) is for identity main channels, with [120 exact checks](shell.txt). Release the short result without waiting for a general coherent-information formula.

**01.** Let $t=|\lambda|$. The exact auxiliary alphabet minimum is one at zero, $1+2^{n-1}$ on the open intermittent branch, and $2^{n-1}$ everywhere else. The scalar threshold is the same one as in a zero-field mean-field spin problem. The symmetry argument also has prior art. Sell the evaluation and optimizer classification for the noisy law. Do not turn a strict one-shot common-entropy inequality into a statement about the regularized exact rate. [Parity proof and corrections](Parity.md).

**S10.** On pure fixed-parity six-mode states the minimum is $23/128$. The much stronger editorial case is a direct sum-of-squares identity with a covariance remainder. [The independent expansion](quantum-test.txt) verifies all 78 Laurent terms. The normal form overlaps [Gigena et al., equations 64–65](https://arxiv.org/pdf/2612.02613#page=15). No mixed-state conclusion or nine-mode repair follows. The earlier nine-mode failure count remains 240 of 283, specific to the saved certificates.

**B03b.** The two formulas cover $2d\le W<3d$ and $W\ge3d$, subject to the arithmetic range in the proof. The large-prime condition is not monotone in $k$. At $d=3,W=10$ the large-prime part is 11,303 at both 11 and 12, while the candidate minimum rises from 6,141 to 12,285. Do not use the first passing value as a permanent cutoff. The theorem concerns generator weight and does not give bounded degree for all its constructions.

**S2.** Every unrestricted optimum in the stated two-copy example is NPT for $0<\alpha<1/2$. The proof repair removes an incorrect factor of two. The corrected conclusion still holds. In the cubed-affinity example the PPT optimum is at least $25/144$ and strictly below $3/16$. Its exact value remains open. Editors should apply the other corrections in [the quantum review](Quantum.md).

**B03c.** The independent reduction at length 15 gave 6,336 ordered cases, 224 survivors, then two orbits of sizes 56 and 168. Their logical images have orders 168 and 7 respectively. Only one realizes every ordered logical CNOT. Restrict uniqueness to binary CSS row spaces up to the stated equivalences. Credit [Koh et al., Table 2](https://arxiv.org/html/2601.20927v1#S3.T2) for the length. [Exact census](B03c_run/stdout.txt) · [Coding proof review](B03bc.md).

## Release discipline

The independent reviewers rederived the results from source texts and primary references. Added theorems in this edition are written deductions made during the audit. They are not claims that these results were present in earlier drafts or that a first-publication date has been established. Formal checks apply only to named declarations. The archive and Lean outcomes, including the separate failures, are documented in [verification](Integrity.md).
