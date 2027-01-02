# When two outer signs certify the next act

[Master VII shared sign](../../continuity/TRANSFER.md#absolute-boundary-under-correlated-substitutions) · [Generated queries](data) · [Exact controls](sign.py) · [Lean](Signs.lean)

## From a native collision to a test

Use the [December register](../../native/README.md) and the [actual comparison algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1190). In both [E](data/SwitchE.obl) and [U](data/SwitchU.obl) the positive pair 1,2 produces h=3. F18 at h interchanges profiles 96 and 99. The comparison against 96 distinguishes them. On the four cases of an old profile and a command to hold or turn, the native reader returns both outcomes free at either old bit, and derives the new comparison as other(old,issue). Retaining issue makes this reversible. A fresh fair issue independent of the prior memory realizes a fresh fair answer even at a known initial profile. It costs one such bit if this is the only random input, by conditioning on that profile and applying the entropy bound for a function. The word grammar supplies neither the bit nor its actual occurrence.

A case now consists of **three completed successive uses** of an apparatus. Count service transitions, with the middle use physically enacted even when its output is ignored. There is no global clock. Assume each use has a binary sign S=±1 determining the entire operation exp(−iπSL/4), with L=J₉₆ to an odd tensor power. This is a supplied apparatus family, including conditional factorization for fixed signs, signed lift, custody of earlier outputs, and no feedback from the read into the process. The original return specimen demonstrates why an equal endpoint cannot establish the use count. Access to a stop, a concealed extra operation or a command-dependent memory invalidates the stated sampling contract.

In the normalized Bell plane with basis I,L each output of a fresh Bell probe is (1,−iS)/√2. Its imaginary Pauli eigenvalue is −S. Although the individual eigenvalue requires an imaginary reference, the product observable Y⊗Y is real. A calibrated two-output projection thus reads the sign product exactly, with no absolute orientation. It costs two isolated Bell probes, one ordinary middle use and two outputs held for the joint read per triple. The paired flags of [Master VII](../../continuity/TRANSFER.md) give the same mean by summing the two K means and dividing by T>0 on a matched real input. Conditional on the signs, only the product of imaginary coordinates changes. The finite-sample analysis below uses deterministic Bell products.

[Signs.obl](data/Signs.obl) enacts all three pair signs using the central minus of the original [Join](data/Join.obl). One adjacent product leaves the outer product free. Both adjacent products recover it by otherness. All products together still leave the individual sign free. The next target is the squared prediction of the next sign given the full preceding memory. [Reversible.obl](data/Reversible.obl) asks which paired query forces this target on every symmetric four-state transition count table with row sums four and three representative sign colourings up to relabeling and global sign. Uniform counting of states and outgoing choices specifies each model. The host enumerates cases and contracts the actual native path signs. The Rust reader decides the proposed covers before the assertions are set. The [receipts](replay.log) give 1,923 cases. Rows 43 and 262 agree at zero adjacent correlation yet have squared prediction one and zero. The outer correlation covers all cases. The two correlation columns store 64(1+mean). The target risk is scaled by 64. The [witnesses](data/witness.json) include the multiplicities. Thus one outer product is sufficient and a zero-query menu fails in this bank.

## Exact prediction and a sharp obstruction

Let X_t be a stationary finite hidden Markov chain, S_t=f(X_t) in {−1,1}. Discard null states. Define

    F(x)=E[S_{t+1}|X_t=x],       B(x)=E[S_{t−1}|X_t=x],
    c=E[S_{t−1}S_{t+1}],         Q=E F²,       d≥E(F−B)².

The next sign given the entire hidden past has total variation distance |F|/2 from a fresh fair bit. Conditional independence through the middle gives c=E BF. The sufficient balance assumption here is F=B. Detailed balance implies it. One actual mechanism is a random choice among involutive permutations with state-independent weights on the complete physical memory, at stationarity. Its matrix is symmetric, and each connected component has uniform stationary weights within it. Reversibility of a syntax word or of only the visible register does not certify that premise.

**Theorem.** In balance, Q=c. At c=0 the next sign is fair conditional on every positive-mass past, so the whole sign sequence is IID, even if unrelated apparatus memory never resets. This conclusion fixes the channel sequence under the specified sign-only dependence. For c>0 the stationary mean conditional distance is at most √c/2, with equality possible. In general the sharp upper bound at any feasible c,d is

    √Q ≤ min(1, (√d + √(d+4c))/2).

Indeed Q−c=E F(F−B)≤√(Qd), giving the upper root. Feasibility requires −1≤c≤1 and d≥max(0,−4c). For attainment let a be the upper bound and b=c/a, with b=0 at a=0. Then |b|≤1 since a≥√|c|, and (a−b)²≤d, including at the cap. Take four states (h,s) in {±1}², sign s, uniform stationary initial state, and transition

    P((h,s),(h′,s′)) = (1+a h s′)(1+b s h′)/4.

Row and column sums are one. Here F=a h and B=b h. At a=b the transition is symmetric. The signs of the first two uses are independent fair bits. Given earlier emitted signs through s_t, the conditional mean of h_t is b s_{t−1}, since the two updates use independent noises. Hence the next conditional sign mean in the visible history is c s_{t−1}. **The entire emitted law depends only on c.** This proves sharpness even against all measurements of that law for this least favourable family.

In particular a=1,b=0 and a=b=0 agree on every emitted sequence. In one device the next sign is already written in the previous hidden state, in the other it is wholly fresh. Even infinite perfect sign access cannot distinguish these mechanisms. Both provide operationally independent signs to an observer restricted to that stream. Neither access to additional memory nor a reverse balance budget follows from the stream. For a stronger finite-duration failure, draw an m-bit seed once and cycle through it forever from a uniform phase. This stationary process agrees with independent signs for the first m observations and repeats deterministically thereafter.

## A single observed run, without a mixing-time premise

Fix m disjoint successive triples, centres t=1,4,…,3m−2. Set ĉ to the mean of observed outer products. Let Q̂,d̂ denote the averages of F²,(F−B)² respectively at the actual centres, which can be unknown to the observer. With probability at least 1−δ,

    Q̂ ≤ ĉ + 2√(2 log(2/δ)/m) + √(Q̂ d̂).

In balance this gives a bound on the realized RMS conditional distance of the m predicted last signs from fresh fair bits of

    ½ √max(0, ĉ + 2√(2 log(2/δ)/m)),

also capped at 1/2. No independent trials, irreducibility or relaxation time is needed. A population budget on d does not directly bound realized d̂. A pointwise bound suffices, or separately use Markov's inequality. The certificate concerns the encountered conditional laws. A trapped component can prevent extrapolation to unvisited states or another run.

**Proof.** For x=S_{t−1}, y=S_{t+1}, a=F(X_t), b=B(X_t),

    xy−a² = x(y−a) + a(x−b) + a(b−a).

The first terms are centred in forward chronological order conditional on the hidden past through the centre, and the second terms are centred in reverse order conditional on the entire future through the centre. The reverse chain law is stationary. In their respective orders these are martingale differences of conditional interval width at most two. Conditional Hoeffding gives a one-sided lower-tail bound exp(−m r²/2) for either average to fall below −r, by multiplying the conditional moment bounds exp(λ²/2). Union bound the two events and apply Cauchy–Schwarz to the last terms. This is a forward and backward use of the same observed history.

**Minimax exponent.** Compare the four-state model a=b=ε to a=b=0. Their Q̂ values are exactly ε² and zero. Even a full sign oracle on M≥3 uses has relative entropy of the alternative to the null at most (M−2)ε⁴ nats. The first two signs agree in law. Each later conditional binary bias is ±ε² and log u≤u−1 bounds the divergence by the chi-squared distance ε⁴. Thus total variation is at most ε²√((M−2)/2) by Pinsker. For ε=(8(M−2))^(−1/4) this is at most 1/4, forcing the sum of testing errors to be at least 3/4. The two RMS distances differ by ε/2. No procedure with uniformly small failure can resolve a smaller order than M^(−1/4), even if every emitted sign is given and the law is reversible. This includes the actual sign-only devices by postprocessing.

## Unknown bias and the single-use channel

Let u=(E S)², a=E S_t S_{t+1}, with c the lag-two mean above. In a stationary reversible hidden chain the exact feasible interval for a<1 is

    0 ≤ u ≤ min((1+a)²/4, (c−a²)/(1−2a+c)).

At a=1 necessarily c=1 and u ranges over [0,1]. The squared energy-record distance of the Master VII marginal in this family is 1−u, because the two off-diagonal phases are ±i. Thus the observations bound the one-use channel even before a sign orientation is supplied.

**Proof.** The joint signs have marginals of mean μ with μ²=u. Nonnegativity of the two diagonal cells gives 2|μ|≤1+a. Since E F=μ, E SF=a and E F²=c, covariance Cauchy–Schwarz gives (a−u)²≤(1−u)(c−u). Also c≥a², so 1−2a+c≥(1−a)². This proves necessity.

Conversely take any such μ at a<1. The adjacent sign law has cells (1+μ(s+t)+a s t)/4. Divide by its positive row masses to make a two-state reversible chain. Its conditional predictor is affine in s, attaining c_min=u+(a−u)²/(1−u). A static mixture of two constant sequences and the stationary alternating sequence with weights equal to the two diagonal cells and the sum of the off-diagonals preserves μ and a while attaining c=1. Interpolate by a disjoint union of chains with a stationary initial split. The endpoint a=1 needs only constant sequences. This allows nonergodicity deliberately.

If the visible signs themselves are a homogeneous binary Markov chain, a<1 implies exact identification from the two means. The second eigenvalue is λ=(a−c)/(1−a), and u=(c−a²)/(1−2a+c) since a=u+(1−u)λ and c=u+(1−u)λ². For a lag k≥1 the expected conditional distance to the **stationary** sign law is (1−u)|λ|^k/2, by summing |λ|^k |s−μ|/2 over the two starting signs. This does not hold for a general hidden chain at the same observed means. In particular even u can then differ.

## Return to the original repeated measurement

In the stationary balanced case set μ=E S, u=μ² and c_k=E[S_t S_{t+k}]. The dependence penalty for substituting two uses for independent uses of their own one-use marginal is exactly

    TV(lag-k sign pair, product) = |c_k−u|/2.

Indeed the four cell differences are ±(c_k−u)/4. Orthogonal Bell outputs attain this distance with the real product read alone. For k≥2, condition on X_{t+1}, X_{t+k−1} and the interior. The centred end predictions are B−μ and F−μ, each of mean square c−u. Conditional independence and Cauchy–Schwarz give |c_k−u|≤c−u. Equality holds at k=2. Thus the ideal Master VII paired value H/T is 1−c_k while the true marginal defect is 1−u. The discrepancy at every spacing of at least two acts is at most c, regardless of the hidden relaxation time. This bound can persist at every lag. A static equally likely class generating IID signs of mean ±√c gives that extremum with a reversible hidden state consisting of class and emitted sign.

More generally the total variation distance between any M consecutive signs and independent draws of the same marginal is at most

    min(1, √((M−1)c/2)).

When u=1 this is automatic. Otherwise expand the relative entropy in conditional terms, starting with a matched marginal. The conditional bias given earlier emitted signs is the conditional expectation of F. The binary chi-squared divergence to the marginal is squared bias displacement divided by 1−u, so Jensen bounds each expected divergence by (c−u)/(1−u)≤c. Pinsker yields the claim. This bound transfers to adaptive readouts, arbitrary probes and references by conditioning the whole experiment on the sign sequence, provided the latter process is independent of the interventions. It compares to the actual one-use marginal without requiring that its bias be known. It is a population result, distinct from the one-run certificate above.

## Stationary quantum instrument at a cut

A different, more general sufficient condition permits quantum memory. Use q possible past symbols and the same q future symbols. Suppose the prior memory state at the cut is ρ, and the subnormalized states σ_y of that memory jointly with the previous symbol y sum to ρ. The next-symbol effects A_y sum to identity on its support. All influence runs through this memory. Include any prescribed intervening ignored uses in the future effects. Require the matched condition

    σ_y = √ρ A_y √ρ.

This is a physical hypothesis about the past and the future. For two consecutive uses of a stationary instrument with operations E_y, it means E_y(ρ)=√ρ E_y*(I) √ρ. The full operations need not be self-adjoint. The classical fork is the diagonal case with σ_y conditioned on the previous sign and A_y predicting the next sign across the centre. A stationary tracial instrument with Kraus √A_y meets this condition for arbitrary effects summing to identity, including noncommuting effects.

Write D_y=A_y−I/q and κ for the smallest positive eigenvalue of ρ. The observed excess equality probability obeys

    e = Pr[previous = next]−1/q = Σ_y ‖ρ^(1/4) D_y ρ^(1/4)‖₂².

Here the norm is unnormalized Hilbert–Schmidt. Substitute the matching law into Σ tr(σ_y A_y), expand and use ΣD_y=0. In particular e=0 iff each effect is I/q on the support, which forces a uniform next symbol independent of every prior reference on the support. For repeated consecutive instruments in stationarity this implies an IID symbol stream by induction. When there are intervening uses, the conclusion is for the specified future effect with those uses ignored.

For a purification of the stationary cut the joint symbol-reference distance from uniform times the reference state is at most √(q e)/2. Indeed the block differences are transposes of √ρ D_y √ρ, with trace norms bounded by ‖ρ^(1/4) D_y ρ^(1/4)‖₂ via Schatten Hölder with exponents 4,2,4. Sum by Cauchy–Schwarz. Every extension follows by a channel on the purifying system. For an arbitrary possibly entangled input on the support, use instead the bound √(q e/κ)/2. Test each output reference block against a norm-one witness. This bounds its trace norm by ‖D_y‖∞, at most ‖ρ^(1/4)D_yρ^(1/4)‖₂/√κ. For even q both constants are sharp. Use equal counts of ±r I perturbations for the stationary bound or ±r times a least-weight eigenprojection for the uniform bound, r≤1/q. All such effects commute with ρ and the square-root instrument realizes the required matching law. These are symbol guarantees. No erasure of the entire hidden memory has been inferred.

This statement assumes classical symbols or orthogonal prepared tags whose equality can be read. The sign-pair measurement is an instance. A generic coherent output need not admit a joint history of underlying classical signs. Nor is the forward and reverse martingale certificate claimed for arbitrary quantum instruments.

## Scope, sources and reproduction

The compression step c=⟨f,P²f⟩=‖Pf‖² in a reversible Markov chain is the usual self-adjoint transition identity. The statistical proof uses standard conditional Hoeffding bounds, KL chain rule and Pinsker inequality. The specific results here are the causal interpretation, mismatch frontier with identical full visible laws, finite-run observable certificate with matching lower exponent, and the coupling to the native sign reader. The adjacent [one-call reset](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b84c4eef7eb3814eacf2364d138c9019d543bf6c/new/quaternionic-descent/RESET.md) prices hidden storage under a dimension promise. [Memory Cut](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b84c4eef7eb3814eacf2364d138c9019d543bf6c/new/quaternionic-descent/MEMORY-CUT.md) prices persistent memory around a two-use exchange. Neither supplies the balance condition at this cut.

Run `bash replay.sh /absolute/path/to/obelisk-lang` with Python 3.12, NumPy, the pinned Git objects, Lean 4.36.0 and the [historical reader and its core stand-in](../../native/README.md). [Native execution](replay.log) runs 53 judgments twice in each polarity, expecting exits 0 and 2. The exact checks include all 256 length-eight transcripts for five directed models and a small noncommuting measurement frame. [Eight Lean components](lean.log) include a finite weighted implication from a zero fork to zero prediction in every occupied state and the conditional decomposition. The analytic, operational and optimality proofs are written arguments. This is a prospective mathematical instrument. No laboratory runs are inferred.
