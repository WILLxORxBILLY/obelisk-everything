# E · Recovery after the cut

## Theorem 6 · Trading retained storage for actual exposure

Use the full two-bank frame promise of B. Index the two frames in the verified sort order, sizes $32$ and $4608$. Demand both identities for future prediction, with guaranteed correct paid commissioning before the cut. Each of $l$ independent table types uses C's fixed six-unit alphabet, one bit from each bank, even and odd respectively. A draw addresses a single table type. No index or threshold can depend on a hidden frame after the interruption. Each type needs an independently addressable physical source and a fresh copy for every read. For $0\le l\le5$ put
$$
 M=32\cdot4608,\qquad L=2^l,\qquad S=M/L .
$$
With perfect access to the visible word, exact recovery for either surviving parity requires and suffices to retain dimension $Sd$ including payload. Thus the log-cost in whole binary supplement registers is $18-l$ bits. Five paired tables are the last useful ones because even total knowledge of one bank leaves at least 4,608 alternatives on the harder branch.

*Proof.* One visible word has at least $S$ alternatives. Holding it fixed forces orthogonal supports of dimension at least $d$ each, even for quantum memory. Conversely write the low $l$ bits of both indices into the paired tables. Store both high parts and the $l$ XORs internally. As both sizes are divisible by $L$, this requires precisely $(32/L)(4608/L)L=S$ states. Either visible word recovers the other and both high parts are already present. This is simultaneously a coloring for both future branches.

| Table types | Minimum supplement states | Binary registers | Ideal minimum distinct reads per offered branch |
|---:|---:|---:|---:|
| 0 | 147,456 | 18 | 0 |
| 1 | 73,728 | 17 | 1 |
| 2 | 36,864 | 16 | 2 |
| 3 | 18,432 | 15 | 3 |
| 4 | 9,216 | 14 | 4 |
| 5 | 4,608 | 13 | 5 |

At full precision one nonzero-probability-gap address per type suffices. Omitting a type leaves two visible words compatible with the same supplement. More generally a deterministic decision tree of depth less than $l$ has too few binary leaves, since the two possible exact probabilities for a setting give at most one bit. A cut means one sensor address on a specified type. These are repeated uses of a common placement.

**Noise at the exact dimension.** Keep the same writer, or any writer with equal-sized fibres and a common supplement bijective on every fibre in both branches. At $D=Sd$, the exact optimum worst error for full recovery equals the larger of the two minimax errors for reading the $l$-bit visible word by itself. For the converse choose any prior on that word and admissible response policies and take the hidden label uniform among its $S$ alternatives. Repeat the trace proof of C with $1/S$ in place of $1/2$ and $I/(Sd)$ in place of $I/(2d)$. This bounds success by ordinary word recognition with the same menu, including paid address choices. The stored high parts and XORs attain the bound. The equality is for the stated dimension. Rounding up to a register power leaves extra states, so the converse is not asserted for a receiver allowed to exploit those extras.

In particular, if any one required type is indistinguishable at the offered parity, the worst success is at most $1/2$ at that dimension. If all are distinguishable and arbitrary fresh starts are authorized, the error tends to zero. With full-support noise finite starts cannot give certainty at this dimension when $l>0$. For a parallel fixed allotment $n_j$ of draws to separate types, the optimal word success in a branch is the product of the individual optimal successes. Use separate rules for the lower bound with independent observations at the least favorable parameters, or execute the rules in order under conditional guarantees. For the upper bound take independent least favorable priors and conditional strategy laws on the types. Given a transcript, posterior likelihoods factor. Backward induction on the remaining quotas gives the product of the optimal Bayes continuation values since just one coordinate updates per query. Independent coordinate endpoint policies can condition on their local histories. Maximize the product over integer allocations by convolution, retaining the argmax choices. A freely transferable adaptive budget is a different problem.

For that latter budget there is a sharp order, including the reliability term. Consider equally difficult types with the same menu, conditional drift, $0<\delta\le1/4$, and nearest-parameter squared Hellinger score $J>0$ maximized over allowed taps. Suppose each directed divergence on these least separated laws is at most $C J$. This holds uniformly at ages at least $a n^2$ for the two carriers by [10 C](../10/Ages.md), as the probabilities have comparable size and failures are bounded away from zero. Then
$$
 N=\Theta\left(l\log(l/\delta)/J\right),\qquad l\ge1.
$$
For a larger alphabet the same proof works for arbitrary numbers of independent binary types. Repeat a best sensor with per-bit error $\delta/l$. Conversely in the reduced word task pair each word with its single-bit neighbors. For each directed edge $v\to w$ the transcript divergence from $v$ to $w$ is at most $CJ$ times the expected probes on the changed bit under $v$, by the chain rule. Event “answer $v$” gives a lower bound $(1-\delta)\log(1/P_w(\hat v=v))-\log 2$, where $\hat v$ denotes the output. Summing over edges into $w$, the probabilities sum to at most $\delta$. Jensen gives $l((1-\delta)\log(l/\delta)-\log2)$. Sum over $w$ and compare against the total expected forward cost. Thus feedback cannot eliminate the logarithmic reliability charge. No statistical independence of adversarial drift is required in the upper bound.

## When the arithmetic actually changes the price

Write $A$ for the earliest legal age, $n$ for bins and $\lambda_{pq}=(\cos(p\pi/n)+\cos(q\pi/n))/2$. With a window of width $c n^2$, $A\ge a n^2$, and fixed fractional slack under the disjoint-interval threshold, [10 C, Theorems 4–5](../10/Ages.md) imply the following orders for the **specific** table types.
$$
 J_{\rm even}\asymp n^{-8}\lambda_{11}^{2A},\qquad
 J_{\rm odd}\asymp n^{-16}\lambda_{12}^{2A}.
$$
The common placement $k/n\to1/4$ achieves both orders. The exact center of an even-length path suppresses mode 12 and pays an additional odd factor of order $(\lambda_{12}/\lambda_{13})^{2A}$ in starts. The least calibration bits with fixed slack are $4\log_2 n+A\log_2(1/\lambda_{11})+O(1)$ and $8\log_2 n+A\log_2(1/\lambda_{12})+O(1)$. Thus with fixed many borrowed bits, polynomial starts allow $A=O(n^2\log n)$, provided the source precision scales as required. These prices use the carriers actually written. A free choice of a much easier rectangle or a call on a surviving frame would change the problem.

Here is where the two-wall result supplies a sharper bound. If the exterior service must instead protect **an arbitrary equal-margin mass-$Q$ table** against forgetting, without an informative supplement and with both parities, the worst diffusive gap is $\Theta(n^{-J_{\rm wall}(Q)})$. Its sharp calibration and start costs are $J_{\rm wall}(Q)\log_2 n+O_Q(1)$ and $\Theta_Q(n^{2J_{\rm wall}(Q)})$. Use the fixed full-rank list of [10 C, three-block repair](../10/Ages.md) and the pairwise finite-fibre experiment. This includes two distant leaking ends. For $2\le Q\le20$ the exponent is exactly $K(Q)$. At $Q=5$ it gives **eight** and therefore sixteen for starts. At $Q=6$ [09's order-ten witness](../09/Construction.md) forces **at least twenty** for starts, though the controlled six-unit paired writer above needs only sixteen in its hard branch at diffusive age. Substituting the universal exponent into the controlled code would overcharge it. With just one time parity and unrestricted unknown tables, there can instead be exact blindness, beyond the reach of any arithmetic improvement.

For the universal table service the equal margins, authorized preparation, truth of the calendar and physical contact costs remain separate. If its task also requires paid initial frame discovery, those calls add to the budget. No proof here equates the cost of electing a source, supplying a protected writer, or obtaining two new physical contacts with entropy or with a power of $n$.
