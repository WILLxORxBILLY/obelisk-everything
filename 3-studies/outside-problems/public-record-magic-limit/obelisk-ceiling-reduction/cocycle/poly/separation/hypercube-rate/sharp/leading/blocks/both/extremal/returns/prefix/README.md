# Commuting pairs in the long signed prefix

**The cancellation question has a quantitative answer. The unrestricted leading constant remains open.** For any signing maximizing the Hamiltonian norm, the negative contributions to the final commuting-pair sum vanish on the leading scale. The size of the remaining positive part is the unresolved problem.

[Interactive experiment](explore.html) · [Pair and sampling proofs](Prefix.md) · [Cubic obstruction](Cubic.md) · [Lean proof](Probe.lean) · [Axiom audit](audit.txt)

![Prefix correlation matrices, five-dimensional decomposition and cubic witnesses](overview.png)

## Main result

Take odd $r$, $M=2^{r-1}$, $N=Mr$ and $k=Mr$. On one parity component of the incidence cube let $O_e=\sigma_e X_i Z_{B_j\setminus\{i\}}$ for an edge $e=(i,j)$ and $K=\sum_e O_e$. Here $B_j$ is the neighborhood of $j$ on the site side. Define the signed prefix and real symmetrized correlations by
$$
 \rho_k=\frac{K^{2k}}{\operatorname{Tr}K^{2k}},\qquad
 C_{ef}(s)=\tfrac12\operatorname{Tr}\big(s(O_eO_f+O_fO_e)\big).
$$
The input is a single state for all queries. The law is chosen before the state. The supplied tools for reading, conditioning or tilting a prefix are used for the proof and for the separate recovery experiments.

For $f=(h,l)$, write $F$ for the pairs with $i\notin B_l$ and $h\notin B_j$. They commute. Let $b=\max_\sigma\|K\|/N=E_r$ be the unscaled uniform-edge optimum. The following three descriptions of the squared leading quantity agree up to $o(1)$, whether or not a limit exists,
$$
 \boxed{ rb^2
 =r\mathbb E_{e,f}\big[1_F C_{ef}(\rho_k)\big]+o(1)
 =\max_s r\mathbb E_{e,f}\big[1_F |C_{ef}(s)|\big]+o(1). }
$$
The middle expression uses a norm-maximizing signing. The last expression allows arbitrary density matrices, and the signs drop out. Expectations use independent uniform edges before applying the indicator. In particular, for $14 r^7\le M$,
$$
 0\le r\mathbb E_{e,f}1_F\left(|C_{ef}(\rho_k)|-C_{ef}(\rho_k)\right)\le5/r.
$$
The analogue for arbitrary nonoptimal signings is not claimed. The argument controls the aggregate error. Individual entries may have either sign.

[Conditioning.lean](Conditioning.lean) proves an absolute pair bound by optimizing a sum of absolute correlations plus a small multiple of the mean squared single-edge response. A random two-outcome measurement forces a variance bound at this auxiliary optimizer. [Power.lean](Power.lean) bounds the spectral deficit at $k=Mr$. [Probe.lean](Probe.lean) combines the two, checks the loss constants and proves recovery for a concrete latent-sign example. [Prefix.md](Prefix.md) supplies the Pauli and measurement interpretation and the remaining estimates.

The [earlier law comparison](../../../../../README.md) gives $0\le E_r-G_2(B_r)\le60/r$, and [odd dimensions suffice](../../../README.md). The unrestricted interval remains
$$
 e^{-1/2}\le\liminf\sqrt r\,G_2(B_r)\le\limsup\sqrt r\,G_2(B_r)
 \le (1-10^{-10})\sqrt e ,
$$
with the upper endpoint from the [previous written proof](../Bound.md). There is no new unrestricted witness beating $e^{-1/2}$ by a fixed amount.

## Full five-direction calculation

At $r=5$ and **flat signs**, I calculated the prefix at $k=80$ on all 65,536 basis labels. The signing was selected for its symmetry. This is not an optimization over five-dimensional signings.

| Contribution to $\operatorname{Tr}(\rho_{80} K^2)/1280$ | Value | Error at most |
|---|---:|---:|
| Same edge | 0.062500000 | 0 |
| Two crossed incidences | 0.143887330 | $10^{-9}$ |
| Neither crossed incidence | 0.363694028 | $4\cdot10^{-9}$ |
| Total | 0.570081358 | $4\cdot10^{-9}$ |

The far term lies strictly between 0.363694024 and 0.363694032, below $1/e$ at this dimension. The local terms are still large. Neither a sign of convergence nor a bound for arbitrary signings follows.

**Certificate.** Use the 151 orbits and checked generators from the [earlier computation](../../certify.py). Let $T=K/27$. Its norm is at least one by the [rational Rayleigh witness](direct.txt). For one basis column per orbit propagate $v\mapsto\lfloor(Kv+13)/27\rfloor$ starting at $2^{54}e_i$. A direct integer residual check gives coordinatewise error at most $13/27<1/2$ before undoing the scale. The update is equivariant under all orbit permutations. Both parity slices are included. Each rounding matrix has at most $65536^2$ entries. For the entire column matrix, after undoing the scale, the Frobenius error at step 80 is at most
$$
 80\cdot32768\cdot2^{-54}\|T\|^{79}\le \eta\|T^{80}\|_F,\qquad \eta=80\cdot32768/2^{54}.
$$
This follows by propagating each step's Frobenius error through at most 79 multiplications. The factor 32768 includes both matrix dimensions. An earlier calculation omitted the square root of the number of columns and was superseded by the higher-precision run. If the input to normalization has relative error at most $\eta$, the normalized vectors have distance at most $2\eta$ by the triangle inequality. The expectation of a bounded observable changes by at most $4\eta$ times its norm. Use the vectorized matrix as a purification, with the observable acting on the row register. For the far sum the norm bound before division by 1280 is $80^2+80+4\cdot240=7440$.

[five_prefix.py](five_prefix.py) propagates signed 64-bit integers with absolute row sum and magnitude checks before every multiply. Dot products split into four signed radix-$2^{18}$ parts with at most 32768 rows per slice, so each digit product sum fits in 64 bits. Python integers recombine them. [independent.py](independent.py) enumerates all unordered Pauli pairs, checks the face operator against all 240 labels, counts 1720 distinct far labels, and reconstructs the rational interval from the [column sums](columns.json). It does not independently propagate the columns. [Fixed-point log](five_prefix.txt) · [Rational check](independent.txt).

## A family of attempted improvements

The [cubic calculation](Cubic.md) allows arbitrary quadratic phases on all sites and an independent angle on each star multiplying the sum of all triple products inside it, starting with uniform magnitudes in the original Pauli basis. The sharp limiting scaled uniform value for this family is $e^{-1/2}$. The upper error is $O(r^{-1/2})$. At $r=3$ an explicit cubic phase gives $\sqrt3/2$ instead of $2/3$. At $r=5$ an explicit witness lies in $(0.660060520742,0.660060520743)$ instead of $0.64$. [Exact histograms](phase.json) · [Rational Taylor and resonance checks](cubic.txt). The finite comparisons concern the uniform law only. General complex states remain outside this result.

## Verification and files

[Lean version](lean.txt) · [axioms](probe.txt) · [source audit](audit.txt) · [native results](native_prefix.txt) · [checked core request](prefix-native/decode-replay.out.json) · [local quantum results](prefix-native/full16.out.json) · [canonical queries](canon.txt) · [matched signatures](sig.txt) · [inherited replays](replay.log) · [visual tests](visual.txt).

The kernel checks the conditioning theorem on an abstract binary measurement menu, the power inequality, sign-loss arithmetic, angular and counting inequalities, the scalar interval, and an inhabited recovery example. The actual Pauli realization of the measurement hypotheses, compactness, the all-angle cubic analysis, the sector statistics and the numerical propagation are separate written or computational steps. The [earlier real Walsh obstruction](../../../../../../../../shell/README.md) has different phase restrictions.

Run [finish.sh](finish.sh) here with the existing read-only cache, Python, NumPy, SciPy, Node and macOS sips. It uses Lean 4.36.0 with one worker and warnings as errors and local objects only. The inherited floating search reproduced the saved output despite NumPy warnings in the auxiliary orthogonality product. Its [integer replay](integer.txt) passed. The [sampling tree check](sampling.txt) uses direct tensor contraction. The interactive visualization runs offline. Its controls were exercised in a mock DOM. The 3D panel projects a true 256-coordinate purification onto three orthonormal axes and reports the omitted squared norm. No external scene was created.

## 1. What the record forced

For maximizing signings the absolute and signed far sums agree at leading order. Across all states, even allowing independent choices of the pair signs costs only $o(1)$ at this scale relative to $rb^2$. Conditioning on the spectral sign reveals a mean of size $b(1-O(1/r))$ with the same even pair readings. The conditional connected average with signs is small. The one-step proof uses the low density of anticommuting pairs and the ability to condition on the outcomes of a projective measurement.

## 2. What it did NOT force

All one-edge means vanish in each even prefix. At $r=3,k=12$, classes 1 and 3 in [cube.json](cube.json) also share fourth moment 360. Their common edge probes 0 and 9 form a far pair. The pair means are respectively $4302592140/12069579293$ and $14714159104/253461165153$. They lie on opposite sides of $1/4$. The [exact check](smallcube.py) tests all 32 gauge classes at 13 powers. Both full 16-dimensional states were passed to the local quantum engine. The native core checked the supplied finite collision and a separate rational phase example. The probe orientation, signing choice, conditioning, allowed observations and angular family are supplied. The asymptotic sign result does not imply entrywise positivity or a product state.

## 3. Exact minimum repair

For the two-state collision with a target of whether the exact pair mean exceeds $1/4$, zero extra bits fail and a single threshold bit suffices. Equivalently compare the probability of the positive product outcome to $5/8$. Both engines verify this [finite repair](prefix-native/repair.out.json). This is a bit of the exact probability record, not a claim that one random shot distinguishes the two states without error.

For a separate experiment the two sectors have identical even records. Opposite nonzero means require one additional sector label, which is attained by the spectral sign. When restricted to anonymous signed outcomes from uniform random commuting tuples, the [sampling argument](Prefix.md) instead gives a sharp order-$r$ threshold for fixed distinguishing advantage. On subsequences with $\sqrt r b\to B$, taking $m/r\to t>0$ gives optimal success $\Phi(B\sqrt t)$ by majority. Labels and arbitrary collective measurements are excluded in that experiment.

## 4. Next foundational reduction

The unrestricted question is equivalent to proving
$$
 \limsup_{r\to\infty,\ r\ \mathrm{odd}}\;\max_s
 r\,\mathbb E_{e,f}\,1_F\left|\operatorname{Tr}(sP_eP_f)\right|\le e^{-1}.
$$
A violation by a fixed positive amount along an unbounded subsequence yields the desired persistent advantage. This formulation removes both the signing optimization and the spectral-prefix requirement from the upper-bound target. It still requires a common physical state for all pairs. The remaining challenge is bounding the magnitudes of those simultaneous correlations. The conditional variance proof controls them in terms of the unknown optimum, so applying it again without additional physical information would be circular.
