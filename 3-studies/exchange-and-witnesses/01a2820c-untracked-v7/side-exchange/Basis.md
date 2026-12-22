# A cut experiment that requires only classical input words

One can remove the involution hypothesis from the inference of which side moves. One can also avoid optimizing over superpositions at the input. The following bounds are dimension independent under a specified resolution condition.

Take m≥2 gaps with one distinguishable line per word. Each elementary move is an arbitrary unitary leaving all other side readings fixed. Alternatively use a classical stochastic map, restarted on each call, which is doubly stochastic on each local two-element fiber and fixes the outside bits. Correlated randomness carried between calls is outside this second model.

For each neighboring pair, freeze the remaining bits in any context. The change probability of the first bit, p_b, depends only on the second bit b in this context. This follows for an arbitrary two-dimensional unitary because both off-diagonal squared moduli are equal. Write q_a for the second move. Prepare only the two copied inputs 00 and 11. Record whether the two sides disagree at the end, without having to observe anything between moves. There is just one intermediate path to each final word since the moves touch different bits. Thus for b=0,1 the failure probabilities are

    first then second     r_b = q_b + p_b(1−q₀−q₁)
    second then first     s_b = p_b + q_b(1−p₀−p₁).

In particular (r₀+r₁)/2=(s₀+s₁)/2=P+Q−2PQ, with P,Q the means of the p and q pairs.

## Both orders

If all four probabilities are at most t<1/2 in every context, either every change probability is at most t, or every one is at least 1−t. For P≤1/2 we have s_b≥p_b. For P≥1/2 we have s_b≥1−p_(1−b). The reversed bounds hold for q. The two averages lie on the same side of 1/2 since (1−2P)(1−2Q)>0. Neighboring pairs thus choose the same regime at any word. The probability of flipping one bit is unchanged on flipping that bit in the input, so the regime is common to the entire cube. The numerical bound t is attained already by a constant p=t with q=0. At t=1/2 unbiased moves become possible.

## One order

If r₀,r₁≤t<1/3 alone, the same dichotomy holds with error t/(1−t). For P,Q below 1/2, q_b≤t. The term p_b(1−q_(1−b)) in r_b then gives p_b≤t/(1−t). For P,Q above 1/2, q_b≥1−t, so (1−p_b)q_b gives the reversed bound. The conclusion propagates because the two regimes are disjoint. The example p=(t/(1−t),0), q=(0,t) attains r₀=r₁=t and reaches an unbiased first move in one context at t=1/3. This proves sharpness.

## Only the mean of the copied inputs

If each context's mean failure is at most t<1/4 in one order, P,Q are both at most t or both at least 1−t. Indeed their two signed biases have product at least 1−2t. Individual change probabilities are then at most 2t or at least 1−2t, with the same propagation argument. The choice p=(2t,0), q=(0,0) attains the bound and gives an unbiased context at 1/4.

Every example can be implemented by local real two by two orthogonal matrices with diagonal entries ±√(1−p) and equal off-diagonal entries √p using opposite diagonal signs, controlled by the other bit. With t=0 even the weakest of these tests forces the entire underlying action to be identity or exchange. These experiments certify movement of side readings. Testing the phases still requires the additional hypotheses and measurements of [the reconstruction](Proof.md).

## Detector scope

For m gaps, the both-orders protocol has 4(m−1)2^(m−2) input and order settings. At three gaps there are sixteen. The bound uses the maximum over contexts, not a population mean across unknown hidden states. A hidden classical flag choosing identity or exchange on the whole run has zero leakage for both choices while any marginal change probability is possible. Its two invariant sectors are exactly what [the cut proof](Proof.md) anticipates. Resetting that flag independently on every gap changes the prediction. At exchange fraction w the disagreement probability becomes 2w(1−w). This distinguishes persistence from fresh selection in that pair of models. It does not certify quantumness on its own.
