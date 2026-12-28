# From inversion parity to the middle inclusion matrix

**Result.** A single prescribed count of alternating closed walks has the same limiting scaled root as the optimized signed Pauli norm. The associated operator comparison has exponentially small additive error in the cube dimension. This removes the search over multiplicity vectors from the [previous shuffle problem](../Proof.md). The unrestricted leading constant remains open.

[Proof of the reduction](Proof.md) · [Matching short counts](Collision.md) · [Interactive probe](explore.html) · [Lean source](Probe.lean) · [Verification](verification.txt)

![Signed hexagons and aggregate collisions](figure.png)

## How to read the result

Take all N incidence letters and put exactly half in a set. Add one absent letter, giving the move a minus sign if an odd number of larger occupied letters conflict with it. Delete one letter by the reverse rule. Repeat and keep closed walks with their accumulated signs.

One might expect forcing the occupancy into these two layers to lose the optimal rate. The key input is that changing the order of an addition and a deletion changes the product only for conflicting letters. The resulting commutator is small. Starting from a vector attaining the middle link norm, push it upward by repeated additions. Successive squared gains can decrease by only the commutator cost per step. A sine-weighted combination of these orthogonal vectors witnesses almost twice the middle link norm for the full operator. A separate test on the middle layers gives the reverse inequality.

In [§5 of the proof](Proof.md) the signed deletion average U uses uniform probability measures on both layers. For the optimal amplitude B, M sites and odd dimension r,
$$
 B^2 \le r\|U\|_{2\to2}^2 \le B^2 + O((r^2/M)^{2/3}),\qquad M=2^{r-1}.
$$
This exponential accuracy applies to the norm comparison. For the single trace count at multiplier p there is also a factor at most $2^{1/p}$ at squared-root scale. The matrix still has exponentially many rows. One prescribed count does not imply a polynomial-time algorithm.

## Obelisk and verification

This study uses the sign projection and distinction between linear and deterministic records from the [previous integration of the supplied studies](../README.md). The new observation menu is all labeled alternating loops. The rival menu keeps only aggregate local statistics. The exact continuation argument now concerns switching of graph signs.

* [Canon](canon.txt), [signatures](signatures.txt), [previous fixture replay](replay.txt) and [native receipts](exchange-native/triple-replay.out.json) are local. The [recovery](exchange-native/read.out.json) and [analysis](exchange-native/raw.out.json) checks receive the two aggregate rows. [Quantum](exchange-native/reference.out.json) uses the supplied coherent reference states after independently computing the signs. A global sign alone is unobservable without a reference.
* [Lean](Probe.lean) verifies 23 finite statements, including successive gain propagation, weighted path comparison, finite error arithmetic, the six-letter sign identity, switching reconstruction using Obelisk recovery, and aggregate count implications. [Axiom audit](audit.txt) covers these and two imported checks. The operator realizations, commutator counting, path eigenvector, asymptotic limits and graph construction are written proofs. This is a partial mechanization.
* [Integer checks](verify.py) enumerate the low-order coefficients, compare alternating traces, test diagonal switching and replay the degree-preserving [finite search](hunt.py). The spectral numbers in [tests.txt](tests.txt) are floating-point diagnostics with residual checks. The trace collisions use exact integers. An early proposed one-triangle gadget failed degree checking. The final construction removes two spokes at each of three selected vertices, then restores both endpoints of every removed edge. It passes direct tests at degrees 4, 24 and 60. Large-size verification checks the construction parameters and bounds, without materializing the exponential graphs.
* [Vector plot](figure.svg) and [interactive explorer](explore.html) use independent triple-parity checks against all 440 loop products. The [calculator tests](visual.txt) use a simulated DOM. In the first panel the + and − labels mean add and remove. Link color encodes the sign. The two 12-letter graphs and the asymptotic comparison family are distinct experiments.
* Reproduce with `bash verify.sh` here using the local tools, Python with NumPy and SciPy, Node and macOS sips. Only the local single-file Lean 4.36.0 checker is invoked, with one job and warnings as errors. All steps ran without a Lake build.

## 1. What the record forced

Labeled six-step returns determine all closed alternating signs. The exact information is the parity of conflicts within each labeled triple. Equivalently it is the conflict graph up to switching the edges across a cut. Inside the sparse class of maximum degree below N/4 even the representative is unique.

## 2. What it did NOT force

The unlabeled counts through length six can agree exactly while the unscaled full norm divided by N tends to zero on the cube family and to $1/\sqrt2$ on a second family of Pauli graphs. This separates the two records. The second family does not satisfy the cube incidence hypothesis. For the concrete 12-letter pair the all-even sums first differ at length eight, 339,456 versus 337,792.

## 3. Exact minimum repair

For the two tested graphs one labeled loop on letters 0, 1, 5 supplies the missing bit. For arbitrary labeled conflict graphs and the complete loop menu the exact minimum is $\binom{N-1}2$ bits, attained by anchoring the triples at one letter. These are separate recovery tasks.

## 4. Next foundational reduction

For every real function of a half-full set, show the mean square of its signed deletion average is bounded by $(1/e+o(1))/r$ times its input mean square, uniformly in the function. The product lower bound already gives the matching asymptotic lower constant. After expanding the square, the diagonal and directly conflicting exchanges contribute only $o(1/r)$ for unit input. The remaining question is whether the labeled triple constraints force sufficient cancellation among the commuting exchanges.
