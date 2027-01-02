# Sharp held-out comparison after geometry acquisition

## 1. Exact one-call minimax law

Let the actual reply C and candidate C0 be fixed symmetric trilinear forms over F2 on a public vector space, both satisfying the same diagonal and unit calibrations. Their difference descends to an alternating 3-form A on a quotient W of dimension q. For full rank r with a nonzero characteristic unit this is q=r−1; reducing further requires verified common directions in the radical of the difference. Merely naming a pin does not justify reducing q. For q<3 there is no nonzero alternating 3-form, so the promised forms are equal.

Draw a uniform ordered linearly independent triple on W, lift it to the query space, issue **one real scalar** comparison, and compare to C0. For q≥3, the sharp worst-case clean detection probability for every nonzero A is

    d_q = (21/64)/[(1−2^(−q))(1−2^(1−q))(1−2^(2−q))].

Proof: the radical of A has codimension at least three (choose one triple with A=1 and restrict its span); thus a uniform first argument gives a nonzero contraction with probability ≥7/8. A nonzero alternating 2-form has rank at least two, so the second argument leaves a nonzero linear functional with probability ≥3/4. The third gives 1 with probability 1/2. Every dependent triple gives zero. Divide 21/64 by the probability of independence. A wedge of three independent linear functionals attains all bounds. Conversely equality in the unconditioned lower bound forces radical codimension three, and the induced alternating 3-form on this three-dimensional quotient is its unique nonzero volume form: **all minimizers are decomposable**, not just some examples.

Against the entire calibrated affine class, minimax optimality also holds over arbitrary randomized one-call strategies: average over uniform nonzero decomposable A. GL(W) acts transitively on ordered independent triples, so every independent query rejects with probability d_q; dependent queries never do. No such strategy can force more against this alternative distribution. A particular restricted frame menu can do better. The complement-four orthogonal change from [Aperture](Aperture.md) realizes a decomposable difference between genuine mathematical frames. In a genuine q=3 residual quotient one independent triple detects every wrong tensor.

## 2. Separate acquisition, validity, and holdout bills

This certifies equality to a supplied candidate under a stable calibrated oracle contract; it is not candidate-free validity testing, exact acceptance, or source authentication. In particular a different valid frame rejects. [OBL's sharp unconditional reuse test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c8ae8895e9f8544b79f5272766e5e8bdbb7f05cc/new/fork-beal/after/reuse/SHARP.md) detects invalid forms with probability 27/64 per random selector pair, requiring vector intermediate reads. The direct held-out comparison instead costs one scalar per trial and detects mismatch to a *specific* predicted answer.

With clean replies, t independent fresh triples give false acceptance ≤(1−d_q)^t and no rejection of the correct candidate. This is a constant-in-r scalar verification bill O(log(1/δ)); exact identify-or-refuse on arbitrary stable calibrated forms still requires binom(r−1,3) scalar observations on accepted paths [Certification-gap](Certification-gap.md). Fresh holdout inputs are chosen independently of the discovery transcript; conditioning on that transcript fixes the candidate and the bound applies to any wrong candidate. This is not a proof of physical source continuity or stable trilinearity.

## 3. Exact stable-corruption radius and stochastic robustness

For a fixed reported reply table at distance at most η from the true calibrated table under the independent triple sampling law, its mismatch probability relative to C0 is at most η for a correct C0 and at least d_q−η for a wrong C0. If η<d_q/2, use threshold d_q/2. Hoeffding gives each error probability ≤exp(−t(d_q−2η)^2/2). Thus the required scalar calls are ≤ceil(2 log(1/δ)/(d_q−2η)^2), unless a simpler exact noiseless test applies. Uniform independent samples may repeat. The half-distance limit is sharp in the unrestricted calibrated class and for an unrestricted valid-frame pair with decomposable difference: split a nearest pair's disagreement positions into halves to obtain a common table within half the distance of both. This statement concerns stable tables under the declared sampling measure, not a changing source.

A different contract allows **conditional stochastic response error**: each physical reply is wrong with conditional probability at most p<1/2 given all previous events and the issued scalar query; no independence of noise is needed. Put d*=21/64 and e=d*/4. For each fresh uniform independent triple, repeat its physical scalar request an odd number L≥2 log(1/e)/(1−2p)^2 times, majority decode, then compare to C0. Conditional Hoeffding for the bounded error indicators gives a majority error ≤e on every history and chosen triple. Conditional on the past just before selecting the next triple, a correct candidate therefore mismatches with probability ≤e, while a wrong candidate mismatches with probability ≥(1−e)d_q≥3d*/4. With threshold d*/2, a second conditional Hoeffding bound gives each error ≤exp(−t d*²/8). Take t≥8 log(1/δ)/d*². Total physical scalar queries are consequently
     
    O(log(1/δ)/(1−2p)^2),

independent of r (apart from the work of constructing query vectors and offline evaluation). This holds even when error probabilities vary with the query and prior history, assuming the stable true C, fresh independent question selection, and the conditional bound on each repeated read. It is not zero-error under full-support noise. For known independent symmetric flips one may instead use the exact mismatch gap (1−2p)d_q without the inner repetition.

The dependence on p near 1/2 and δ is order-optimal for fixed-deadline verification, even for two distinct possible tensors, one C0. Choose the binary symmetric channel with flip probability p, which is allowed. The conditional KL divergence at each query is either zero (the two replies agree) or (1−2p)ln((1−p)/p). The chain rule, including the public random seed, bounds the entire transcript divergence by Q times this number for Q physical replies. Data processing to the decision with both errors ≤δ<1/2 forces divergence at least (1−2δ)ln((1−δ)/δ). For 1/4≤p<1/2 and δ≤1/4 this proves Q=Ω(log(1/δ)/(1−2p)^2). Thus the verification cost is independent of rank but not free assurance. Arbitrary adaptive corruption of all the test replies, without the conditional bound or a global finite budget, need not allow verification.

If only stable trilinearity (not symmetry, unit, diagonal) is established, use independent uniform ambient triples, not conditioned independence: nonzero difference weight ≥1/8 by successive nonzero linear contractions, attained by a rank-one monomial. The same construction works with d*=1/8. Without stable trilinearity or a verified alternative distance bound there is no dimension-free guarantee.

## 4. Independently replayed exact census

[holdout-check.mjs](holdout-check.mjs) builds the complete ordered independent triple panels for q=3,4,5,6. It counts their wedge coordinate vectors, then applies the integer Walsh–Hadamard transform to compute the number of rejecting triples for every nonzero 3-form without individually scanning each query. This uses the identity (#total−Walsh coefficient)/2.

|q|Nonzero forms|Panel size|Minimum rejecting triples|Minimizers|
|---:|---:|---:|---:|---:|
|3|1|168|168|1|
|4|15|2520|1344|15|
|5|1023|26040|10752|155|
|6|1048575|234360|86016|1395|

All minimum counts and the number of decomposable forms, panel size/168, agree. The full exact spectrum is [holdout-checks.json](holdout-checks.json). The general theorems above are written algebra/probability proofs; the census is an independent finite computation, not Lean or physical verification.

## 5. Adoption

Papers, Blueprint, Integration and Dynamics should report separate discovery, exact structural or randomized holdout, physical attachment and subsequent service bills. Good tests include a wrong valid frame, a nonassociative calibrated reply, and an equal-valued substitute. The last cannot be excluded by the holdout theorem. Any use on native calls requires the actual same-resident comparison contract, not an offline model evaluation. No novelty-priority claim.
