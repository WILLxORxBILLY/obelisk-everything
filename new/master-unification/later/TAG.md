# Exactly when the protected companion can leak

[Original tag](../joint/activity/README.md) · [Native spectrum](data/Tag.obl) · [Matrix checks](logs/check.log)

## 1. The return criterion

Keep the index-one cyclic difference-set meter of Master XIII, with r≥3 frequencies F in Z/K, K=r(r−1)+1. For each registered count j, write v_j=(ω^{jf})/√r, w_j=conjugate(v_j), where ω is a primitive K-th root and f runs through F. The meter remains inaccessible to the selector. The companion w_j now passes through a fixed late channel Ψ to the selector, including **all** retry outputs. The selector also has coherent orthogonal count labels. All unreturned systems go into the environment of Ψ. Restrict the output to A=support Ψ(I), of dimension a. The actor, superposition of histories, absence of other distinguishing logs and channel initialization are grants from [the original model](../joint/activity/README.md#1-the-occurrence-bank).

**Exact criterion.** No positive-mass filter on positive registered counts can reproduce the honest meter v₀ exactly iff the Choi matrix of Ψ has full rank ra on the input times A. With the XIII missed-registration bound β<1 the maximum exact imitation mass is β iff this rank condition holds. A minimal environment must therefore have at least ra levels to retain protection. If it has a fixed budget M and there are no other hidden baths, growth of accessible support above floor(M/r) forces failure. Equality in the dimension bound is possible, for example by a constant channel with full output support.

This criterion concerns exact reproduction. A channel very close to perfect transmission can satisfy it. A channel arbitrarily close to a constant can fail it.

## 2. Native reduction and the matrix argument

[The actual tag program](data/Tag.obl) reissues the seven-residue comparison menu. The first neighborhood gives F={1,2,4}. The missing nonzero differences test is exact since each nonzero residue occurs once. The finite control reuses the earlier count bank's distinction between registered and actual pairs. In the general theorem F is supplied. All vector spaces below are complex.

Let T be the r-level companion input. Inside meter⊗T put G=v₀⊗T and B=span{v_j⊗w_j : 1≤j<K}. These are complementary subspaces, generally oblique. Indeed the full orbit has dimension K by Fourier inversion on the differences. The first K−1 positive counts are independent. For coordinate units e_i and all-ones column u, define

    D_i=e_i e_i* + u(u*−r e_i*)/K.
    Q(x⊗y)=√r Σ_i x_i D_i y.

Then ΣD_i=I so Q(v₀⊗y)=y. To evaluate on the paired orbit, group terms D_i e_j by frequency difference. Every nonzero difference contributes u/K and the diagonal sum contributes u/K as well. Hence Q kills B. The dimensions add to r². The oblique projection onto G is v₀⊗Q.

Write an isometry for Ψ as x↦Σ_l |l⟩⊗L_l x, with environment E. Set L:T⊗Cᵃ→E by L(x⊗e_l)=L_l x. Its Gram matrix is the Choi matrix up to transpose and ordering. In particular their ranks agree. The reachable successful vectors without overall normalization span exactly

    B'=(I⊗L)(B⊗Cᵃ).

Every linear combination is physically obtainable at some positive mass in the model. Prepare a superposition with all count amplitudes nonzero, contract the count and accessible output against the required coefficients divided by these amplitudes and scale to a contraction. Conversely each slice of any successful operation belongs to this span. A pure meter marginal forces every slice into G'=v₀⊗range L. A positive-mass exact imitation exists iff B' intersects G' nontrivially.

This intersection vanishes iff the kernel of I⊗L is invariant under the oblique projection tensored by identity. Indeed in the kernel the two projected parts have opposite images, and any common image arises from such a difference. In block coordinates this says ker L is invariant under all D_i⊗I.

**Why any loss of rank matters.** The D_i generate the full matrix algebra. To prove irreducibility, let W be a common invariant subspace. If it contains u it contains every e_i since D_i u=e_i. If every member has sum zero, the sum of D_i x equals (1−r²/K)x_i, forcing W=0. Otherwise, in a proper W a zero i-th coordinate forces zero sum, since D_i would produce a multiple of u. Thus the nonzero sum functional on W is proportional to every coordinate functional, so W is a line. Any vector spanning it has all coordinates nonzero and must lie in every span{e_i,u}. For r≥3 their intersection is the line of u, already excluded. By Burnside's matrix algebra theorem the algebra is full. [Exact word products](check.py) independently reach dimensions 9,16,25 at K=7,13,21.

The matrix units now imply ker L=T⊗U for some U⊂Cᵃ. Any nonzero vector of U would give a nontrivial linear dependence among the L_l, contradicting compression to support A. Hence the kernel must vanish. Conversely injectivity preserves disjointness. With missed registrations the n=0 component is already in G'. If B' and G' are disjoint, every successful positive-count component must vanish, leaving at most the total all-missed weight β. Missing all or none attains it. A positive-count solution adds strictly positive mass to β by mixing in the all-missed branch with the same distribution on actual counts and an accessible flag. This proves the claim for the calibrated source class.

## 3. Quantitative separation and reuse

* If the Choi spectrum on this space lies in [l,h] with l>0, then with perfect registration every successful positive-count substate has conditional rejection at least l/(rh) by the honest projector. Before L the rejection is at least 1/r by [XIII §6](../joint/activity/README.md#6-stability-and-optimal-rejection), also after adding the label multiplicity by summation. L commutes with the meter projection and distorts squared norms by factors between l and h. This bound is sufficient.
* For a flagged erasure which actually returns the companion with probability t and hides it otherwise, independently of count and registration, the exact maximum mass is β+(1−β)t μ, where μ=(K−r)/(r(K−1)). Retain orthogonal flags on both sides. On the hidden branch only missed counts work. On the exposed branch the selector undoes w_j using the label, giving [the sharp untagged mass](../joint/activity/README.md#3-exact-coherent-selection-law). The same source attains both by using the untagged optimal positive count distribution and missing all together. At K=7 and β=1/10 this is (1+2t)/10. Any t>0 loses protection.
* In contrast, the channel (1−t)ρ+t I tr(ρ)/r has full Choi rank for every t>0. At t=0 it returns the whole companion. Thus no positive precision on output probabilities can decide the rank boundary uniformly. A certified positive lower eigenvalue or a structural proof suffices.
* No strict subset of retry returns suffices. On n≥2 outputs release the tag rotated by a uniformly chosen generalized shift and phase and distribute its two mod-r indices as the sum of n−1 independent uniform index pairs (choose the pairs first). Each proper subcollection is a constant channel because the still-unseen pair averages the input to the trace state, or the tag itself is missing. All returns together restore the entire tag by a controlled inverse. Independent dummy tag and the same uniform pair records match every proper joint channel including on entangled probes. The construction consumes 2(n−1) uniform mod-r letters and a coherent r-level store, plus the routing and phase operations. A fresh isolated store per attempt or an added irreversible count log changes this model.

## 4. Next implication

A fully specified finite return channel requires a rank calculation of size ra after support compression, cubic in ra by dense exact field elimination apart from bit costs. For arbitrary retry length a fixed bath bound and growing accessible support suffice to refute protection. The exact rank law alone supplies no horizon bound with unbounded fresh hidden baths. Hidden reference copies and off-path diagnostics must be included in the physical cut.

## 5. Exact price for an arbitrary known return, and a deceptive classical record

For a specified isometry above, write ξ_j for the environment marginal of w_j. Put H_j=v_j v_j* and use ordinary traces. The largest imitation mass with no misses is the value μ_Ψ of the semidefinite program

    maximize Tr Y over p_j≥0, Σ_{j=1}^{K−1} p_j=1, Y≥0,
    H₀⊗Y ≤ Σ_{j=1}^{K−1} p_j H_j⊗ξ_j.

Under the XIII all-or-none-admissible calibration the **exact value is β+(1−β)μ_Ψ**. Indeed tracing out the selector gives the right side by orthogonality of count labels. Every dominated substate is realizable by an effect on a purification. In Schmidt coordinates with reduced density D and desired substate Z use the transpose of D^(−1/2) Z D^(−1/2) on its support. A pure honest marginal is exactly the displayed tensor constraint. This uses the usual steering lemma, with the entire purifying side actually available. A mixed source cannot enlarge the optimum.

For fixed weights split D into blocks A,B;B*,C at the honest meter line. The greatest Y is A−B C⁺ B* by completing the square, where ⁺ denotes the support inverse. Positivity of D gives B ker C=0 and makes this residual positive. An all-missed mass b adds b ξ₀ to the first block and multiplies the old matrix by 1−b. Thus the optimum at that b is b+(1−b)μ_Ψ. It increases up to b=β. Every positive-count distribution in the optimization is available by choosing the actual count j accordingly and missing every pair with probability β independently of j, registering all otherwise. This also proves the rank test's interpretation at nonzero β. All these probabilities concern the best exact imitation before conditioning, without a minimum passed mass.

**Even perfect tomography on every definite count can miss the maximum failure.** Compare returning an independent uniform frequency label with measuring the actual companion in its frequency basis and issuing that classical result. Each gives exactly I/r on every w_j, including j=0, with the same conditional meter state. They also agree on every incoherent mixture of counts with the original labels attached. But in a coherent run, conditioned on frequency f, the history amplitude of count j acquires phase ω^(−jf). The selector holding the count labels can undo that phase, leaving the untagged experiment in every branch. Hence μ_Ψ=μ, the maximum even with full return, while the independent channel has μ_Ψ=0. Copying the frequency into an inaccessible pointer changes nothing, since it is fixed within each selected frequency. No coherent quantum memory in the returned frequency register is needed. Coherence of the **count path** is essential.

At K=7 and β=1/10 this gives the full **10% versus 30%** gap with identical definite-count calibrations. One coherent two-history comparison suffices to distinguish this promised pair of channels in their statistics. Use counts 1 and 2 with equal amplitudes and observe interference on their labels jointly with frequency zero. The actual-frequency branch preserves the label cross term times ⟨v₂,v₁⟩/3. The dummy branch multiplies it also by ⟨w₂,w₁⟩. These differ since the squared overlap is 2/9. An appropriate phase quadrature detects the difference. This is identification of different probabilities, without one-shot deterministic discrimination. [Cyclotomic controls](logs/coherence.log) check all ordered pairs and all frequency corrections. The sharp obstruction applies even to exhaustive separate branch tests, explaining why channel calibration in §1 requires access to off-diagonal probes.
