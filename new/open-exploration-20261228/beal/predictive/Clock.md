# The selection entropy stays bounded while the exact clock grows

[Independent F18 experiment](../Experiment.md) · [Predictive memory](README.md)

This implication holds for **every** exact positive mixture, now [constructed for every m](../Proof.md). It uses the specified independent T≤2m and conditional infinite target τ, without selecting a particular certificate. Entropies here are in bits.

**Result as m grows along exact solutions.** The mean number of requested turns lies between 2m−5/6−o(1) and 2m−1/48+o(1). The probability of requesting all 2m is at least 1/3−o(1). The selector entropy H(T) is bounded above and bounded away from zero. Yet the smallest predictor of the future request clock defined below needs 2m+1 states and log₂(2m+1)−O(1/m) bits of stationary storage. Its entropy rate is of order 1/m **per clock symbol**.

## A forced endpoint atom and both parities

Let q=2⁻ᵐ, U=2m−T and α=(1−q)/2, β=(1−3q)/2. Use sufficiently large m so all the positive bases below are nonzero. Write X=2ᴶ. The transition row gives

    E[X' | J] = 1+αX,                E[(−2)ᴶ' | J] = −β(−2)ᴶ.

On τ the adjacent ratios give E X=2−τₘ and E(−2)ᴶ=(−1)ᵐτₘ by cancellation. Starting at J=m and conditioning on the independent request count gives

    E αᵀ = (2q²−q(1+q)τₘ)/(1−q),     E(−β)ᵀ = q τₘ.

Dividing by α²ᵐ and β²ᵐ respectively yields E 2ᵁ=2+O(mq) and E(−2)ᵁ=O(mq). Indeed τₘ vanishes faster than any fixed power of q, and (1−cq)^(−U)=1+O(mq) uniformly for U≤2m. In the signed estimate the absolute error is controlled using the positive estimate. Each parity therefore contributes 1+O(mq) to E 2ᵁ.

Write p₀=Pr(U=0). Odd U has probability at most 1/2+O(mq), and positive even U at most (1−p₀)/4+O(mq). Adding gives p₀≥1/3−O(mq). Also U≤2ᵁ/2 for every positive integer, giving E U≤5/6+O(mq).

## A positive amount of selection is necessary

A second moment prevents the odd contribution from being concentrated on events of vanishing probability. Put η=(1−6q)/4. The transition row gives

    E[(X')² | J] = ηX² + (9/4)X.

With a=2/(1+q), b=6/((1+q)(1+2q)), c=9/(1+4q), the function G(X)=X²−b−c(X−a) therefore has conditional mean ηG(X). Under τ, E X²=3E X−2τₘ/q by the same adjacent ratios. Thus

    Eτ G = 48q²/((1+2q)(1+4q)) + (c−3−2/q)τₘ,
    E ηᵀ = Eτ G / G(1/q) = (48+o(1))q⁴.

Divide by η²ᵐ as before to get E 4ᵁ=48+o(1). Cauchy–Schwarz on odd U gives Pr(U odd)≥1/48−o(1), proving the mean upper bound and a positive entropy lower bound h₂(1/48)−o(1) by reading parity. Comparing U with the reference probabilities 2^(−u−1) gives H(T)=H(U)≤1+E U≤11/6+o(1). These constants are bounds, without an optimality claim.

## Two clocks with equal storage

Concatenate independent requests, each represented by T zero symbols (requested turns, including silent ones) followed by one delimiter. Use the stationary renewal version. This is a comparison experiment for memory, not a new execution rule. The delimiter is not charged as an F18 turn. Predict the **next and all subsequent clock symbols**, after the current symbol is read. The age a since the last delimiter, counting zeros, is sufficient. At each reachable a the largest possible remaining zero count is max T−a, so future laws distinguish all ages. For every m≥5 the [sharp cap](../Budget.md) forces max T=2m. This gives the exact count of minimal predictive records.

The stationary age distribution is Pr(T≥a)/(1+E T), by counting visits in one block. If T was actually drawn at the beginning, an internal register counting **remaining** turns instead has precisely the same stationary frequencies, by reversing the order of visits inside each block. The internal register has access to the draw, unlike the predictor from the public past. Equality of storage entropies does not identify these records.

The largest atom is 1/(1+E T), so stationary storage is between log₂(1+E T) and log₂(2m+1). Entropy rate is H(T)/(1+E T), by the chain rule applied to consecutive stop/continue decisions in one block and weighting by their visit probabilities. No entropy of the actor stream is included. The selector entropy does not measure its exact random-bit implementation, the work of producing an actor, or the number of nontrivial changes in J.
