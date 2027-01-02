# 208 · Which shared context changes the measured price?

[Native 32-record readout 201](../graph/README.md) · [Beal inputs and stability 151](../../frontier24/beal/README.md) · [Original positive mixtures](../../../beal/Proof.md) · [Actual turn counts](check.py)

## 1. Sharp memory cost for balancing a fixed five-bit block

The [native encoder](../graph/Encoder.obl) on a supplied uniform five-bit record attains counts $4,4,3,\ldots,3$ on W. A deterministic relabeling can put its two extra records on any unordered pair of signed sites. Let an independent **discrete** seed with weights $w_i$ choose a relabeling with distinguished pair $A_i$. Assigning matrices to records and choosing the source are external operations. The comparison program evaluates finite changes and their consequences, as in [algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1aa2273bc7935746ea3e607b9fda0ea186966dda/algorithm-20261223/ALGORITHM.md#41-the-protocol).

With **both** seed and record sampled afresh, the signed-label probabilities are $(3+q_j)/32$ with $q_j=\sum_{i:j\in A_i} w_i$. Since the price on W is $.14+8\,1_{X=Y}$,
$$
 L_{\rm iid}-.94 = \frac1{128}\left(\sum_j q_j^2-\frac25\right)
 =\frac1{64}\left(\sum_i w_i^2-\frac15+\sum_{i<k}w_i w_k|A_i\cap A_k|\right).
$$
Consequently the sharp minimum excess with at most K seed states is
$$
 \boxed{ \frac1{64}(1/K-1/5)_+ } .
$$
For $K\le5$ equality requires uniform weights on K disjoint pairs and these suffice. For larger K equality means precisely $q_j=1/5$ at all sites. In particular each seed atom has weight at most $1/5$ at exact attainment. Its Shannon entropy is at least $\log_2 5$ bits, attained only by a uniform pairing of the ten labels. The native grouping already supplies the antipodal pair as the two heavy sites, so cyclic rotation of the five addresses suffices. For a persistent implementation in this architecture five distinct effective choices need at least five states or three fixed storage bits. This lower bound is conditional on each encoder being individually optimal for a five-bit record.

With a **shared** seed and independent records, the price is always $381/400$, even when the marginals are exactly uniform. The excess over fresh seeds is $8\sum_i w_i\|\pi_i-\bar\pi\|^2$ for conditional signed-label laws $\pi_i$. Sharing the entire output instead gives $407/50$. These are different experiments. Only the first uses the product law of the marginal. Positivity of this variance term uses the special W table, as the contrasting mixture in 151 illustrates.

## 2. Realizing the input assumptions from F18

Use the supplied reset, independent uniform actor and final-intersection interface of 151, with $T_a x=x+B(a,x)a$. For one positive pair start at the line R of the first port. Among the four actors, precisely two preserve R, so the dimension after one request is a fair bit. Five **reset** trials give a uniform record at five requests. This is a distributional identification with the five input bits of the native encoder. It does not identify the resulting physical operations or configurations.

For the original two-pair positive selector with lengths $(0,2,3)$ weighted $(3,24,64)/91$, the final dimension probabilities are $(3,3,1)/7$. The [control](check.py) enumerates all corresponding actor words from scratch. Using **only J**, repeat until $J\ne2$ and return its bit. The mean number of independent blocks is $7/6$, minimal among all almost-sure deterministic fair-bit readers starting without retained randomness. Indeed after j blocks every decided event has probability an integer multiple of $7^{-j}$, so the unresolved probability is at least $7^{-j}$ by oddness. The rule attains that bound at every depth.

The expected number of requests in this latter implementation is $(7/6)(240/91)=40/13$ per bit. Each next block is chosen independently before its result is known. A Lagrangian space is unchanged by exactly the actors inside it, including zero. The mean number of span changes is therefore $30/13$ per bit, whereas the one-pair implementation uses one request and averages half a span change. Counts of span changes ignore changes of individual representatives within a space. These are expected costs under supplied randomness including silent requests. Actor preparation, length sampling, calibration, resets and reading are additional resources. No physical occurrence, free entropy, or external clock is deduced.

## 3. Variable stopping is a different cost model

For one fresh uniform output among n labels, from independent uniform base-b digits with no side randomness, the minimum expected digit count is
$$ \sum_{j\ge0}\frac{b^j\bmod n}{b^j}. $$
At depth j each output can have at most $\lfloor b^j/n\rfloor$ accepted prefixes after refinement to that depth. The bound is attained by expanding the remaining equal-mass prefixes, assigning as many equal batches to all n outputs as possible, and recycling only the remainder. The carried integer takes fewer than n possible values at each depth. This is the standard discrete distribution generating tree argument (Knuth and Yao, *The complexity of nonuniform random number generation*, 1976), applied to the declared alphabet.

Thus direct exact W sampling takes $23/5$ fresh one-pair bits on average. Producing the five-way seed alone takes $18/5$. With five-bit records available only as indivisible digits, W costs $33893/31775$ records on average, strictly below the simple rejection rule's $16/15$. There is no deterministic bounded stopping depth in these cases. The predictable four-cycle of [151](../../frontier24/beal/README.md) can have a fair marginal bit, yet a deterministic reading of one phase and its successors yields at most four distinct five-bit words. It cannot implement the product input from its four phases alone. The original exact positive mixture, predictive constraints and variational minimizer answer different questions.
