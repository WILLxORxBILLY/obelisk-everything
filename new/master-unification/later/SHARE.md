# When a late return changes the exponent

[Native construction](native.py) · [Judgments](logs/native.log) · [Independent controls](check.py) · [Correlated retries](RETRY.md) · [Companion](TAG.md)

## 1. What is forced

For the [XIII Bell parent](../joint/operator/README.md#2-physical-and-mathematical-hypotheses), keep two early shares and allow **one further share** to feed a finite-dimensional quantum channel Φ. Its output contains the *whole* later return, including timing, retries and side memory available to the selector. The early decoder is a projective Bell-label question with minority set S. Write ε=|S|/256 in (0,1/2], R for its joint occurrence error, p for acceptance and V for worst conditional trace distance from replacement. For the five-sign grouped recoder and the separate meter calibrated at error ε at each address, the sharp unrestricted envelope at error budget R≤ε is

    p V ≤ √(R(2ε−R))/2.                                      (1)

Full third-share access attains this at p=1/2. Above ε the envelope stays at ε/2 for a budget. This resolves the informative-error coefficient left open in [XIII](../joint/BINARY.md#3-the-first-genuinely-coherent-return) under the stated matched early decoder. The calibration and decoder here must have the same minority fraction.

For a fixed Φ the law is linear, pV≤7R/8, **if and only if**

    Φ(J_a)=0 for every translation a with S+a ≠ S.           (2)

Here linear means a uniform O(R) bound over the admissible meter couplings, however small R gets. If (2) fails we give the exact leading square-root coefficient. The result concerns the capacity of the interface under those couplings. It is not a claim of bias in every actual preparation.

At ε=1/4 the native search makes the required list just 192 of the 255 nonzero directions. Reuse by all words of length at most two in the original eight forces *every* direction for this decoder. With **any choice of 64 minority addresses**, three turns force all directions in both charts and two need not. Thus the whole later channel must then output the same state on every input to guarantee the linear law. This does not require that the apparatus stop.

## 2. What is supplied and how the reader finds the questions

Use [§4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1190) and the [original register](../native/README.md). On X=256 actual profiles per chart, issue the eight-generator closure, 120 charged comparisons B and the [XIII rule bank](../joint/AUDIT.md#4-native-repairs-attaining-the-bounds). The low retained bit h has 68,60,68,60 occurrences in q+2h order. Supply the [one versus three complete packets](../joint/ACCESS.md#2-grounding-physical-constraints-and-first-collisions) with choice q on a separate bound auxiliary. The past one/five and split-packet collisions still apply.

Offer ordered charged comparisons c,t and a charged actor a. Require B(c,a)=1, B(t,a)=0 and 64 negative labels in the joint product. Both readers supply the rows for the first match (a,c,t)=(1,2,1). The target is P(i)=B(2,i) B(1,i). Each separate reading fails, least twins (1,3) and (2,3). First reply zero forces zero, one leaves both answers. Joint derivation costs one change, minimal since a nonempty affine support cannot have size 64 here (a nonconstant affine bit has support 128). The companion question on translations is whether the two responses are ever changed in a way that changes P. The native OR of the same two comparisons, one change and otherness, loses (0,2) or (0,1) on deletion. [Exhaustion](logs/check.log) verifies its equivalence to testing all translated rows. A hit and a charge are distinct pieces of data.

On this last Boolean record [E](data/PeriodE.obl) and [U](data/PeriodU.obl) both **refute reuse**, returning profiles (0,6) with action indices (5,5). With all eight turns available compile succeeds at 256 future classes and fails at 255. This prices a deterministic record supporting every future. The host independently refines P itself by all successors. The pairs below give (number of different future answer rows, number of translations preserving every row). The two counts need not be reciprocal.

| Maximum word length | E | U |
|---|---|---|
| 0 | 2, 64 | 2, 64 |
| 1 | 25, 4 | 76, 1 |
| 2 | 144, 1 | 256, 1 |
| 3 | 256, 1 | 256, 1 |

No distribution enters these computations. The following is adjacent mathematics under a separate implementation. Equip d=16 with [the signed words](../selection/parity/README.md#1-derive-the-missing-distinction) J_a and take N≥2 fresh contacts with uniform net address b. Use the joint Bell sector ω_b of 2N shares. Conditional on b the payload and recoding randomness are independent of the meter and waste. The only exposed systems are a classical meter bit M, two early shares, and Φ on share three. The remaining shares stay isolated. Φ has no other inputs from the source. The meter can use any coupling preserving the **full** waste and the prescribed probabilities. The selector can use joint complex effects. We work over complex matrices even for the real signed installation. In particular local tests on skew words may need a phase reference.

The recoder of [XIII](../joint/AUDIT.md) makes each of eight groups equiprobable within each q and maps them to disjoint uniform output blocks. V is the total variation of the accepted group law from uniform. Indeed a Bell input separates all output words, and convexity bounds every other spectator input. Equivalently pV is the maximum of |E w_b t_b| over group subsets of fraction u, where w=indicator−u and t_b is acceptance given b. In particular E(w|q)=0. No input correlated with the private seed is allowed.

## 3. Derivation and minimum repair

### Operator reduction

Write tr for normalized trace on the three shares, s_b=(−1)^q. Put H=I−2P where P is the negative Bell projector on the early pair tensored by identity on the third share. The complementary decoder reports q̂=M XOR P's outcome bit. The meter blocks before Φ have densities (I±K_b)/2 relative to normalized trace. Here K_b is a Hermitian contraction commuting with every collective J_x tensor cube, with tr K_b=s_b(1−2ε). These conditions are exact. The proper three-share marginal is tracial, full sector operators are invariant under collective conjugation, and conversely multiplying ω_b by either extended effect produces the required positive block since it commutes with the sector projector. The meter channel is a supplied preparation, not a rule inferred from labels.

Write Q_b=(I−s_b K_b)/2. Then 0≤Q_b≤I, tr Q_b=ε and

    R_b = 2ε−2 tr P Q_b,        R = E R_b.

For any selector with effects F₀,F₁ on the early pair and later record, set L=F₀−F₁. This can be any Hermitian contraction. Pull it back by id⊗Φ* and twirl by collective conjugation, obtaining B. The acceptance response is a common constant plus tr B K_b/2. This follows by expanding the two probabilities. In particular any L can be used with complementary effects (I±L)/2.

### Proof of the sharp finite bound

Fix q and a nontrivial subset of the groups of fraction u. Draw independent Q₊ and Q₋ from the two sides, preserving the conditional law of b on each side. Each Q may be further split into a mixture of projections of normalized rank ε. Indeed the eigenvalue cube with fixed integer sum has only zero-one vertices by two-coordinate perturbation. Error and acceptance are linear. We can therefore bound the absolute subset moment within q by

    u(1−u) E tr |Q₊−Q₋|.

For one pair of projections put A=uQ₊+(1−u)Q₋ and r=2ε−2 tr PA. The range of A fits in a subspace of normalized dimension 2ε. At r≤ε, tr A² is at least

    (ε−r/2)²/ε + (r/2)²/ε.

Indeed the sum of the top ε fraction of eigenvalues is at least tr PA, by taking the largest entries against projection weights. Apply scalar Cauchy–Schwarz on each half of the padded spectrum. The minimum occurs at the smallest allowed top sum. At r≥ε use tr A²≥ε/2. Expanding the square gives u(1−u) tr (Q₊−Q₋)²=ε−tr A². The rank of the difference is at most the combined rank. A second Cauchy–Schwarz gives the bound

    √(u(1−u)) f(r),     f(r)=√(r(2ε−r)) up to ε and ε thereafter.

The function is concave, including the horizontal join. Average over projection pairs and q, then use u(1−u)≤1/4. This proves (1).

### Exact coefficient of an arbitrary late return

Write B₋=(B−HBH)/2 and use normalized Hilbert–Schmidt norm. Define

    η = max_{−I≤L≤I} ‖B₋‖₂.

This is a finite variational formula in the measured channel. Then

    pV ≤ 7R/8 + η √R/2,
    lim_{r↓0} sup_{R≤r} pV / √r = η/2.                       (3)

For the diagonal blocks relative to P, subtract s_b H. Their trace-norm difference from K_b is exactly 2R_b by positivity and the formula for R_b. Hence the contribution is at most 7R/8. The off-diagonal part of K_b has squared norm at most ‖K_b−s_b H‖₂²≤4R_b. Use Cauchy–Schwarz with E w²≤1/4 and the response factor 1/2.

For sharpness let A=B₋ at a maximizer. Replacing L by its off-diagonal part on the early pair is contractive and realizes exactly A after pullback and twirl. Let z_b=(−1)^h for the balanced low group bit, and set for 0<t<1

    K_b=s_b H √(I−t² A²)+ z_b t A.

Anticommutation gives K_b²=I. The nonzero singular values of the rectangular off-diagonal block occur in matched pairs in the two halves of A². Thus the trace constraint holds exactly even for unequal ranks. With complementary selector effects, p=1/2, pV=tη²/4 and R=(1−tr √(I−t²A²))/2=t²η²/4+O(t⁴). The subset with z=1 attains the displayed moment. When η>0 the error increases continuously for small t. This proves (3), including η=0 by the upper bound.

### Which directions must be tested?

The early Bell basis |i⟩ has distinct collective characters (−1)^B(x,i). The third operator basis J_a has those same conjugation characters. Thus twirling keeps exactly the blocks |i⟩⟨j|⊗J_{i+j} and their linear combinations. A block crosses P just when P(i)≠P(j). Pairing against arbitrary L detects it exactly when Φ(J_{i+j}) is nonzero. A block and its adjoint together give Hermitian tests even for a skew word. This proves (2).

Operationally let W_a be J_a times 1 or i to make it Hermitian. Prepare (I±W_a)/d on the **same late port**, keeping the same initialization and all later outputs. Their trace distance after the channel is δ_a=‖Φ(W_a/d)‖₁ using ordinary trace norm. With m_a the fraction of early labels changing P under translation a,

    max_a √m_a δ_a ≤ η ≤ min(√(2ε), √(Σ_a m_a δ_a²))          (a≠0).

Indeed each surviving block coefficient is at most δ_a by trace duality. Sum squares, or bound the off-diagonal block by its smaller rank. For the lower bound use the disjoint crossing swaps i↔i+a on the early labels tensored with the sign of Φ(W_a). This realizes coefficient δ_a on every such block. For just one surviving crossing these estimates coincide. For a general black box each individual signed direction in (2) is necessary in this **separate Pauli probe menu**. A channel measuring only that W_a gives exactly the constant channel's replies on all other directions.

For the native minority every nonperiod has m_a=2ε. With one fully transmitted such comparison A² is the projection on all paired labels. Write t=sin θ, 0≤θ≤π/2. Then R=ε(1−cos θ), p=1/2 and V=ε sin θ. This proves equality in (1) and yields the exact fixed 1/4-meter maximum V=5/101 at R=1/202 and half acceptance. For an arbitrary minority and full third share one can pair each minority label with a distinct majority label, using W_{i+j} on its individual swap. Again A² has rank fraction 2ε. These coherent constructions require the indicated conditional measurement. The decoder and the selector are alternative readings of the same preparation.

### Reuse and optimal choice of decoder

A charged turn on the early Bell pair can be installed as U⊗U with U=(I+J_x)/√2, since J_x is real skew, U is orthogonal and conjugation carries J_i to ±J_{i+B(x,i)x}. This is a supplied coherent pulse. Its support is not derived from the existence of a native grade update. We test each public word separately, with the corresponding early question pulled back through it and the same late channel. The adversarial coupling may depend on the public experiment. A single failing word disproves uniform protection. Repeated destructive reads of one pair are not assumed.

A translation a survives all words of length ≤l iff the span of its word images is in the period group of S. More generally take the union of images of all grades with δ_a>0. A suitable minority of size k exists iff the size of this span divides k. Necessity follows by decomposing S into cosets, sufficiency by taking any required number of cosets. This prices arbitrary label lookup. For k=64 the rank cap is six. [Independent enumeration](logs/check.log) starts with each nonzero a and repeatedly adjoins all eight images. At depth three the minimum ranks are seven in E and eight in U. At depth two grade 6 in E and 24 in U span only six. The respective orthogonals have nonzero elements {22,134,144} and {103,129,230}. Take the product of any two independent comparisons from each triple. These decoders survive that particular direction through two turns. This proves sharpness. For the first native decoder the exact earlier cutoffs are in §2. Every nonzero direction being killed is precisely the replacement-channel condition by completeness of the signed basis.

## 4. Remaining physical implication

This is a robust guarantee over compatible preparations. A particular device may use only independent noise. The channel tests require independent preparations on the actual port and complete access to the specified future record, including flags. An apparatus recognizing audit calls can release a different channel on service. [RETRY](RETRY.md) specifies when finite observation suffices. A signed comparison in the Boolean bank costs one admitted query, while a turn on the Bell pair uses two local pulses in this installation. The code tests 2,048 conjugations per chart. At 2m address bits word-span closure uses at most 2m strict rank increases per starting direction by linearity, with polynomial binary elimination per generator per layer. Testing every direction scales as 4ᵐ−1. Exact η maximizes a convex norm, and no polynomial optimization claim is made. Storage for the all-future deterministic record here is eight bits. The five-sign recoder still needs its three forward products and isolated seed. No universal preparation, cleanup or clock cost is assumed.
