# Simultaneous absolute Pauli correlations

**The unrestricted constant remains open.** On an explicit class of states with arbitrary coherent cross terms, the scaled absolute sum over far commuting pairs has sharp limiting supremum $1/e$. The class includes states supported on exponentially many Hamming balls, with no factorization assumption.

[Proof and estimates](Proof.md) · [Interactive visualizations](explore.html) · [Lean](Probe.lean) · [Axiom receipt](audit.txt) · [Independent calculations](joint.txt)

![Branch overlaps and the finite product witness](overview.png)

## Scope of the result

In the odd-dimensional component put $M=2^{r-1}$ and $P_{ij}=X_i Z_{B_j\setminus\{i\}}$. Choose two independent uniform incidence edges $e=(i,j), f=(h,l)$. The indicator $1_F$ selects pairs with $i\notin B_l$ and $h\notin B_j$. The value
$$
 W(\rho)=r\mathbb E_{e,f}1_F|\operatorname{Tr}(\rho P_eP_f)|
$$
uses one density matrix across all questions. The denominator counts **all** ordered pairs. There is no conditional normalization by the far fraction. In the [previous reduction](../README.md), the unrestricted maximum agrees with $r E_r^2$ up to $o(1)$, so this is the squared leading-constant question.

Fix $0<\gamma<1/10$ and $L=M(\log r)^\gamma/r$. Allow a list of $\exp(O(L))$ binary strings. For a computational-basis sample from the state in this real gauge, suppose the expected distance to the nearest string is $O(L)$. Then
$$
 \limsup W\le1/e,\qquad
 \limsup\sqrt r\,\mathbb E_e|\operatorname{Tr}(\rho P_e)|\le e^{-1/2}.
$$
The bounds are sharp already for a single reference. They also hold for the corresponding dual description. The exponent on the logarithm is sufficient. Its optimal value is unknown.

Each branch through the flipped site shares one additional site with each other branch. The proof uses a common Bernoulli sample to estimate an average of damped parities. This costs at most twice the variance for independent branches. Penalized optimization bounds the changes of conditional occupations and X responses under the sample. This yields the scalar star bound without product assumptions. A second conditioning argument transfers the one-edge result to absolute pairs at controlled occupation cost. Finally, a predictor selects a reference from a list without first dephasing the superposition between references. All six steps and the order of limits are in [Proof.md](Proof.md).

For either signed operator in §6 of the proof, a fixed excess over its benchmark forces the entire corresponding high spectral subspace to have exponentially small mass on every union of $\exp(O(L))$ balls of radius $O(L)$. The proof controls every rooted return up to half-length $O(L)$. An individual near-optimal finite state is not thereby known to have a sparse decomposition.

## Verification

Use `bash finish.sh replay` for the full local replay, or `bash finish.sh` to reuse the [successful inherited replay](replay.log). The scripts use the shared read-only cache, Python with NumPy and SciPy, Node and macOS sips. All new outputs are local. No Lake build was run.

* [Canon and closed queries](canon.txt), [matched signatures](sig.txt), [engine checks](engines.txt), [core SHA-256 replay](joint-native/compressed-replay.out.json), [local quantum test](joint-native/pair.out.json), [exact collision check](collision.txt). The earlier fourth-moment and stationary counterexamples were replayed. The proof uses the actual incidence overlaps and conditional measurement laws. It assumes no universal prefix domination or stationary trace inequality.
* [Lean 4.36.0](lean.txt) checked [24 new declarations](probe.txt) plus recovery and binary sign compilation with one worker and warnings as errors. Only standard axioms appear. The kernel covers arithmetic of the pinning penalty, the convexity remainder, finite orthogonal projections and overlap budget, the damped star inequality, the abstract penalized pair argument, a Pauli eigenstate instance, recovery, and the scalar propagation estimates. The analytic estimator, its physical realization, optimization and asymptotics, list prediction and spectral application are written arguments. This is a partial formalization.
* [Checker](verify_joint.py) exhausts all 1,024 five-direction defect patterns over the shared sites with exact half-mask weights. The variance factor two is attained. It checks 31 rational product far sums and their smallest case against actual Pauli matrices. Thinning and 40 complex-state pinning experiments are numerical controls. The inherited floating orthogonality routine emitted NumPy warnings and reproduced its saved output. The independent integer replay passed.
* [Visual tests](visual.txt) covered all 1,024 patterns, 101 purifications and 31 dimension settings in a mock DOM. The three displayed Hilbert coordinates are the full amplitudes of the supplied family before projection. The slider varies the reduced coherence continuously between the two examples.

The exact finite product curve has $p_r^2=(1-1/r)^{r-1}$ and
$$
 W=p_r^2\left[1-\frac{1+\binom r2}{M}
 +\frac{\binom r2}{M}\frac{(r-2)^2}{(r-1)^2}\right].
$$
For two distinct intersecting stars the distinguished sites must avoid both common sites. Those two Z factors cancel from the product. The observed excess over $1/e$ at $r=9$ and beyond on the displayed curve decays to zero.

## 1. What the record forced

The sharing of read bits controls simultaneous covariance estimates for arbitrarily signed branch averages. Combined with the prediction condition it gives the sharp absolute pair ceiling. For unrestricted inputs a persistent excess $\delta$ would force prediction failure with probability at least $\delta/10-o(1)$ after any independent mask with site inclusion probabilities at most $\delta/20$, at every fixed allowed defect cap. This conclusion concerns predictions of the Z string. It does not require single-site means in the unmeasured state to be nonzero.

## 2. What it did NOT force

At $r=3$ use labels 0 and 9. The equal incoherent mixture and the pure positive superposition have the same full Z distribution and all twelve one-edge means zero. The far product $P_0P_9$ exchanges the two labels, giving absolute means zero and one. Their positive-effect probabilities are $1/2$ and one. These computations use the edge order of [smallcube.py](smallcube.py). Both native engines checked the response, with the core operating on the exact two-dimensional compression. The supplied choices are the real gauge, reference list, independent sampling, observation basis, sign optimization, and the selected two-state recovery task. Future reads for this task are repetitions of the specified expectation query.

In particular the unconditioned signed even prefix has mean defect count $r/2$ by global bit-flip symmetry. That observation does not determine its prediction error. A complementary mixture of attaining products and the maximally mixed state already demonstrate the distinction in §5.

## 3. Exact minimum repair

For the two states above the target is whether the absolute product mean exceeds $1/2$. Any sufficient refinement must separate them. One bit giving the threshold outcome of the exact mean is sufficient. This is a bit of the probability record. A single random shot can return the positive outcome on either state. [Native repair](joint-native/repair.out.json) · [Lean necessity and decoder](Probe.lean). No minimum sampling budget for unrestricted prefix prediction is claimed.

## 4. Next foundational reduction

For the actual norm-maximizing signed prefix at $k=Mr$, determine whether there is a decomposition and a vanishing density of Z reads, in either permitted real gauge per component, making the remaining expected error per star at most $C(\log r)^\gamma$ with high probability. A positive answer suffices for unrestricted closure. A negative answer alone would not prove an advantage. The alternative spectral target is to control states escaping every sparse union. The gap between the current rooted-return scale $O(M(\log r)^\gamma/r)$ and the prefix length $Mr$ remains material after taking a trace over $2^M$ dimensions.
