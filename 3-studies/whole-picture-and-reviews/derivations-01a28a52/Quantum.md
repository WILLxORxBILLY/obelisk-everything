# IV · What the detector can actually establish

[Book](Read.md) · [Reconstruction proof](../wave-function-01a288f9/unified/Proof.md) · [Joint-record derivation](../Five-01a289a3/Foundations/chapters/J.md) · [One-bit derivation](../Five-01a289a3/Foundations/chapters/B.md)

## 1. Why a sign is neither an amplitude nor an observation

For a signed count u=(p,n) put a(u)=p−n. Concatenating alternatives adds a. Independent ordered multiplication multiplies a. If a nonnegative weight depends only on a, is invariant under reversal, vanishes at zero, is normalized at one, and obeys the parallelogram identity, then $W(j+1)+W(j-1)=2W(j)+2$. Its first differences are 1,3,5,…, so $W(j)=j^2$. The same deduction for a real inner-product space starts with a quadratic form and uses polarization. Why histories admit cancellation, equal calibration and the comparison identity is a different question. Those cannot be inferred from reversing a sign.

S16.16–17 studies a formulation retaining both counts. Under the specified tagged-odds tests at all sizes the square follows. Each finite cutoff N≥4 admits a competing nonnegative-on-the-tested-domain law with $W(2,2)=0$ and $W(1,1)=2^{-N}$. If actual comparison against a balanced bundle b=(1,1) is possible, the extra identity $W(u+b)=W(u)+W(b)$ at u=b excludes that rival. This is a sharp demonstration of how enlarging the class of tests can substitute for a limiting assumption. The [proof](../weave-third-01a28a52/S16.md) identifies the missing permission.

For an already supplied unitary dynamics, differentiability and $U(t+s)=U(t)U(s)$ give $U'(t)=U'(0)U(t)$. Differentiating unitarity makes $U'(0)$ skew-adjoint. Set $H=i\hbar U'(0)$. This gives the Schrödinger equation in the finite-dimensional model. The step from compositions of outcomes to that unitary group is absent from the derivative argument, S09.1 and S19.1. A stochastic semigroup is a countermodel to deriving reversibility just from composition.

## 2. A conditional reconstruction in two dimensions of the binary label space

There are two different uses of “dimension” in the imported catalog T30. The binary label spaces have dimensions **4 and 8**. The corresponding complex carrier dimensions are **4 and 16**. The numbers of nonzero coordinates are 15 and 255.

Take a complete convex record of calibrated binary expectations, containing the signed coordinate axes. Require common marginals across settings, continuous reversible affine pulses fixing zero and silent coordinates, the stated spectator sign symmetries, nontrivial action in each active plane, and deterministic products on commuting triples. Finally impose an attainable certain maximal setting, a line for the smaller model and all 15 labels of one maximal commuting setting for the larger.

For actor a, labels b,c indistinguishable by spectator signs have $b+c\in(a^\perp)^\perp=\langle a\rangle$. A pulse can therefore mix b only with b+a. A bounded invertible one-parameter action on that nontrivial real plane is conjugate to a rotation. Calibration of the axes and the coordinate bound fix the round scale. Correlations on sharp commuting triples synchronize the rotations and constrain their signs. Reversing a label changes all line signs containing it. An even incidence dependency gives an invariant equation. The finite alignment argument yields five independent constraints and ten dimensions of sign changes on 15 lines. In the larger case 5,109 independent constraints plus 246 label-flip dimensions exhaust 5,355 lines. The [source proof and its checks](../wave-function-01a288f9/unified/Proof.md) supply the particular cycles and the rate argument. Rank alone would not show the stated experimental hypotheses generate the cycles.

After alignment choose Hermitian Pauli words P with the conventional phases. Conjugating a nonidentity word by an anticommuting one reverses its sign, so its trace vanishes. Orthogonality follows by applying this to products. The uniquely normalized candidate is

$$\rho=d^{-1}\left(I+\sum_{b\ne0}r_bP_b\right).$$

This is Hermitian with trace one. Positivity still needs a test. The commuting joint equations fix the ordinary binary Fourier probabilities on that setting. The maximal setting has rank-one spectral projectors. Conjugating the setting by the generated rotations reaches all rays because the traceless Hermitian words span the Lie algebra after multiplication by i. Every rank-one expectation is therefore nonnegative. One certain preparation and these same rotations supply every pure state, convexity supplies mixtures. This reconstructs the projective outcome law. A post-measurement instrument remains an additional choice.

## 3. A sharp missing-positivity bound and two repairs

Here is a generalization of the rank-four collision. Fix $1\le k<d$. Test a Hermitian trace-one candidate R only against **all** rank-k projections, using lower bounds on those expectations. Sort the eigenvalues increasingly. The minimum trace against such a projection is the sum of the k smallest eigenvalues. In the eigenbasis the diagonal of a projection lies in [0,1] and sums to k, so putting the weight on the k smallest minimizes it and their span attains the bound.

If $\lambda_1=-a<0$, the mean of the next k−1 entries cannot exceed the mean of all d−1 remaining ones. Hence

$$0\le\sum_{i=1}^k\lambda_i\le-a+(k-1)\frac{1+a}{d-1},\qquad a\le\frac{k-1}{d-k}.$$

Equality occurs at the spectrum $(-a,(1+a)/(d-1),\ldots,(1+a)/(d-1))$. For k≤d/2 the upper probability bound follows too, because a complement of rank at least k has nonnegative trace. In particular d=16,k=4 permits a negative eigenvalue as low as −1/4 under these tests. The historical $R=(I-2|\psi\rangle\langle\psi|)/14$ is a strict interior witness for the restricted test. It has eigenvalue −1/14 and every rank-four probability is at least 1/7. This is a witness for the projector tests alone. No claim is made that the extremal spectrum satisfies every additional dynamical constraint in S19.

Two different operational additions close this gap.

1. **A calibrated pure spectator.** On $R\otimes|0\rangle\langle0|$ project onto a desired ray times zero and k−1 orthogonal directions in the unused spectator sector. The rank-k trace equals the desired rank-one expectation. The new resource is coherent joint testing with access to that sector.
2. **Two independent copies of the same candidate.** Require nonnegative trace of $R\otimes R$ on all rank-k projections on the joint space, with k unchanged. If R is indefinite it has p positive, n negative and z zero eigenvalues. The product has $2pn$ strictly negative and $2dz-z^2$ zero eigenvalues. With z=0, $2pn\ge2(d-1)$. With z≥1 the zero multiplicity alone is at least $2d-1$. In either case a rank-k subspace can include a negative direction with all its remaining directions nonpositive. This contradicts the joint test. Conversely positive R passes. This argument applies for all $1\le k\le2(d-1)$ on the joint space. Separate product tests do not suffice, since their expectations multiply.

The second proof shows exactly which composition closes the loophole. The pair of specimens must implement the tensor power of the same candidate and the test menu must contain the joint subspaces. Two unrelated preparations, a larger numerical sample of separate measurements or a fixed local measurement do not entail it.

## 4. Exact reuse and approximate compression

Let $\Phi$ be a unital completely positive decoded adjoint and $0\le E\le I$ with $\Phi(E)=P$ a projection. In a Stinespring representation $\Phi(A)=V^*(A\otimes I)V$, the squared norm operator of $(E\otimes I)V-VP$ is $\Phi(E^2)-P$. It is positive but $E^2\le E$ makes it nonpositive. Thus it vanishes, and multiplication by E passes through the compression on either side. Repeat for sharp generators. In a fixed sector of 2m Majoranas, pair products generate the full even matrix factor of dimension $D=2^{m-1}$. Exact recovery of those generators through one shared channel therefore recovers the full matrix algebra. This implies memory dimension at least D, achieved by keeping the sector. Measuring all pair means on disposable copies is weaker. At eight endpoints $(I\pm P_{01}P_{23})/8$ agree on all pair means while their fourfold word separates them.

Positive error changes the theorem. For a common encoder and decoder require operator error at most ε on even words of length through 2t. Charge the full dimension k including all retained flags. In the specified limit let $R_t$ be asymptotic $\log_2 k/(m-1)$. Retaining a random fraction α of endpoints preserves a fixed 2t-word with asymptotic probability $\alpha^{2t}$, giving baseline savings $a_t=1-(1-\varepsilon)^{1/(2t)}$ with the placement construction of the source.

The competing biased construction on selected modes pays $1-h_2(p)$ bits for the occupation shift and $h_2(q)$ for the damped typical output. Its endpoint amplitude is $\beta=2\sqrt{(1-p)q}$. A selected fraction f costs $1-f[h_2(p)-h_2(q)]$ per mode and multiplies the response approximately by $[1-f(1-\beta)]^{|S|}$ at fixed order. Optimizing with slack gives savings factor $[h_2(p)-h_2(q)]/(1-\beta)$ in the unsaturated range. This scalar arithmetic needs the uniformity, parity and tail estimates in the [long construction](../Five-01a289a3/Foundations/chapters/J.md). The flags are paid, and the construction cannot be replaced by compressing each desired observable differently.

For the [shared-cut variational theorem](../joint-record-memory/shared-cut/README.md) take matching joint parity and define

$$T_n=\frac1{2n}\sum_j\gamma_j^{\mathsf T}\otimes\gamma_j,\quad
d(\rho)=1-\operatorname{Tr}(\rho T_n),\quad
g(x)=\sup_{n,d(\rho)\le x}\frac{S(\rho_R)-S(\rho_B)}n.$$

Block products average both gain and defect. Repeating blocks and taking limits yields concavity. The converse uses the single cut's Schmidt-rank bound and the forced $2t$-moment of the hopping average. A spectral filter retains mass on spectral values $|\lambda(T_m)|\ge (1-\varepsilon)^{1/(2t)}-\delta$ for fixed small $\delta>0$, with the sign folded by parity. The attaining construction uses typical marginal subspaces and sampled conjugations with charged flags. These are the difficult steps in the [paper](../joint-record-memory/shared-cut/shared-cut.tex). The result is $1-R_t=g(a_t)$ in the stated regime. Since $g(0)=0$, the right slope is $C_Q=\sup_{x>0}g(x)/x$. Expanding $a_t$ gives

$$\lim_{t\to\infty}t(1-R_t)=\tfrac12[-\ln(1-\varepsilon)]\, C_Q.$$

The [later bound](../../obelisk-v7/research/v7/majorana-interval/README.md) supersedes the earlier wider interval. $1.078066172756<C_{\rm occ}\le C_Q\le3/2$ in bits. Two modes per side attain the occupation optimum in that study. The [three-mode reduction](../lowrank-three-reduction/README.md) exhibits collisions of quadratic data and rules out specific proof extensions. It leaves the unrestricted mixed question open. The [even fourth moment](../fourth-moment-all-n/even.md) at $3^{-1/4}$ and the cubic endpoint at $2^{-1/4}$ are norm estimates. Passing to a derivative for all amplitudes needs additional control. The shifted odd inequality remains distinct. T49–T53 retain the separate PHASE ordering, Harper finite ranks, asymptotic multiplicity and parity-common-information calculations.

## 5. Who reads the report?

In S07.15, inversion on six oriented matchings has four singleton orbits and one pair. A five-level branch whose classical flag is fixed under inversion has a support which is a union of orbits. With one fifth of the input weight per orbit the branch can cover at most four fifths. Uniform omission of an orbit attains it. Permitting exchange of the flag names allows uniform omission of one matching, giving five sixths. See the [reference-restoration proof](../session-boundary-01a2820c/Return.md).

At the three-start likelihood optimum of S23.17, [the equality proof](../joint-successors/REPORT.md) requires five levels, three classical alternatives and a shared qubit. A flag preserving all successor comparisons up to known permutation must be start-independent there. Optimizing peak entropy deficit at that ratio needs at least twelve levels. Require seven conditionally informative reads instead. Follow the successive images of one candidate and the all-yes branch. Its likelihood ratio is $3^7=2187$. The charged six-read prefix forces peak deficit at least 26/27 bits under the complete joint model. These are lower bounds for that changed experiment. The four-dimensional five-command problem remains separate.

Finally suppose two arms with a common payload leave environment vectors e and f. With equal control amplitudes and a calibrated phase the plus probability is $(1+\operatorname{Re}\langle e,f\rangle)/2$. A surviving orthogonal mark removes the cross term. Recording the intermediate answer changes which later questions can be answered coherently. In the classical bound recording more data can refine a partition for free if storage is unconstrained. The quantum argument needs an actual recording channel. That is the distinction connecting S16, S18, S19 and S23.

[Continue to population identification](Width.md)
