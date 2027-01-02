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
