# Which information must an exact F18 selector carry?

[Proof of existence](Proof.md) · [Selection entropy and predictive clock](predictive/Clock.md) · [Deterministic and stochastic memory](predictive/README.md)

The distribution of the **result** is fixed. What does it force about the **selection**? All assertions about T below require the exact conditional law, the independent actor experiment, and 0≤T≤2m. The first two moments alone already give the [clock bounds](predictive/Clock.md). We can force an increasing number of length alternatives despite that bounded entropy.

## Every exact selector needs linearly many possible counts

**Theorem.** Every exact selector has support of size at least 3m/4−O(log m). A support of size at most m+1 suffices. Thus a fixed-width record distinguishing all possible selected counts needs log₂ m+O(1) bits although their Shannon entropy is bounded.

Let F(x)=E x^T, n=m+1. Exactness implies F(λᵣ)=A(λᵣ)/A(1) in [Proof](Proof.md). For necessity, δₘ is cyclic for P because δₘ P^i has its first nonzero entry at m−i for i≤m. Thus equality on the starting row implies equality on every row by commuting with P. In particular every eigenvalue is tested.

As k ranges from ⌈2 log₂ m⌉ to ⌊m/2−2 log₂ m⌋, uniformly even after enlarging this interval by one on both sides, (1) of that proof gives

    bₖ → B = Σ_{u∈ℤ} 2^(−u(u−1)/2) > 0,      bₙ₋ₖ → 0.

Indeed both ends of the first sum escape to infinity in opposite directions and each fixed product tends to one. The second sum starts at 1+n−2k. The same summable envelope works throughout. With zₖ=2^(−k), the two nodes are ±zₖ times 1+O(2^(2k−n)). Even raised to 2m the relative error tends uniformly to zero. Since F has nonnegative coefficients, replacing either node by ±zₖ costs o(F(zₖ)) in absolute value. Hence for either parity ε, writing Fε for the terms of that parity,

    Fε(zₖ) = (B+o(1)) · 2^(−2k(n−k)) / (2 b₀).

Tilt this parity's probabilities by zₖ^T and normalize by Fε(zₖ). Write X=T−(2n−4k). Taking the two neighboring ratios gives

    E 2^X = 4+o(1),       E 2^(−X) = 4+o(1).

On odd X with |X|≥3 the sum is at least 8+1/8. Thus an odd supported count must be one step from each center 2n−4k. On even X with |X|≥4 the sum exceeds 16. An even count must be within two. Consecutive centers are four apart. The odd witnesses are distinct and each even witness covers at most two centers. Counting proves the claim. This also explains the choice of neighboring powers in the constructive proof.

## Recovering the fixed-order progression

For fixed k≥1 let U=2m−T. The same argument, now with a fixed upper end k in (1), gives

    E 2^(kU) → Mₖ = 2^(2k(k−1)) ∏_{s=0}^{k−1}(1+2^(−s)),
    E (−2^k)^U → 0.

In detail, bₖ tends to Bₖ=P∞ Σ_{v≥0} f(k−v)/Pᵥ with f(u)=2^(−u(u−1)/2). Subtract Bₖ₋₁ by shifting its summation index. The difference has summands multiplied by 2^(−v), so Bₖ−Bₖ₋₁=2^(1−k)Bₖ₋₁. Divide by B₀. This recovers 2, 48, 15360 and the simultaneous opposite-sign cancellations. For k=1 on U=0,1,2 the two limiting equations give weights 1/3,1/2,1/6, exactly the three-length rule in reverse count order. That fixed rule cancels leading errors and does not attain the conditional law generally. With U≤4k−1, the next positive moment ratio would have to approach 16^k(1+2^(−k)), larger than the cap 2^(4k−1). The full-support theorem above lets the number of required alternatives grow with m.

## Exact randomness, execution and retained data

Write Sₘ=Σ Dₘ/Dⱼ. The target mass at m is exactly 1/Sₘ. For m≥2,

    2^(m(m+1)/2−1) < Sₘ < 2^(m(m+1)/2).

Indeed S₂=7 and Sₘ=1+(2^m−1)Sₘ₋₁. The normalized ratio decreases and is at least (7/8)∏_{r≥3}(1−2^(−r)) ≥ 21/32. Thus an exact bounded-depth fair-bit selector is impossible. A bounded number of fair bits combined with uniform actors would give a dyadic mass. This does not prevent exact sampling with finite expected cost. Partition the unit interval by the probabilities and read fair binary digits until the dyadic cell lies in one part. Conditioned on an interval of mass p, after l bits the unresolved fraction is at most min(1,2·2^(−l)/p). Summing gives at most log₂(1/p)+4 expected bits. [Clock](predictive/Clock.md) bounds H(T), so the expected selector bit cost stays bounded. No constant-time rational arithmetic is presumed.

The independent actor trace has entropy 2m E T bits given T and costs T requests under the source convention. The chance of actually changing W per request is 1−2^(−m), since a silent action on W occurs exactly for v in W. Even a change in W need not change J. Counting individual comparisons or a paid realization of a prescribed transformation would require a separate cost model.

For m≥10 the strictly positive basis solution spans all m+1 equations. Assign tiny positive rational masses to any omitted lengths and adjust the basis coefficients continuously to compensate. This gives a strictly positive law on **every** length through 2m. Perturb its generating polynomial by small multiples of ∏(x−λᵣ). The endpoint law and normalization stay fixed while E T changes, since the root at one is simple. Strict concavity also prevents the entropy from being constant along this segment. Thus even the entire final J law cannot recover these quantities.

## What the output itself remembers

With the enacted map g known, use a uniform hidden profile and keep the comparisons against the m transformed directions gR. Original comparison questions indexed by R are forced precisely on R∩gR. On every attained fibre the remaining original answer tuples form an affine space of dimension m−J by the rank of the combined probes. Exactly 2^J individual parity questions including zero survive, and the least extra fixed-width record for all original answers is m−J bits. Uniformity turns that dimension into conditional entropy. Without a measure the fibre cardinality and repair bound remain. At the exact selector the mean repair is m−Σ jτⱼ, approaching m−Σ_{i≥1}1/(2^i+1) up to o(1) by the reference generating product.

The [earlier origin result](../lineage/Interface.md) concerns a different question. Even if g and all its input-output associations are known, a recipient of values alone can lack a separate upstream provenance bit for each item. Conversely, retaining a trace and the complete resulting profile permits reversing the trace. Missing comparisons, missing actor records and missing provenance are different fibres. The predictive clock adds a fourth question, what must be distinguished to predict every remaining clock symbol.
