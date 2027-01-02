# How little of the price needs to be chosen?

## 1. What is forced

For the [two-ended design question](CONTEXT.md), let $w$ be the number of additional retained binary wires beyond the mandatory raw subset, and $g$ the maximum number of named `change` nodes for the next record across externally addressed requests. Count every retained wire, even when logically redundant. Assume only that the price $C(w,g)$ is coordinatewise nondecreasing, in a total preorder. It can be discontinuous, ignore most improvements or give priority to either resource.

**Exact test.** Every cheapest solution has the one-bit, zero-product form iff
$$
 C(1,0)< C(2,0),\qquad C(1,0)< C(1,1).
$$
These are the only two comparisons of prices needed. There is no ratio between storage and nonlinear computation to set. If the competitor relation is just strict Pareto dominance the same corner is the unique nondominated pair.

*Proof.* Nonconstancy forces $w\ge1$. The simultaneous construction achieves $(1,0)$. Going above that point in the integer quadrant crosses one of its two neighbors, proving sufficiency. Both neighbors are attainable.

* At $(2,0)$ retain also the parity of $\binom{|w_{\rm list}|}{2}$. Toggle it by the XOR of all occupied bits at either insertion and preserve it on moves. Alternatively keep an extra bit remembering which end was used last, giving different records of the same list. Neither extra bit is owed. Both are genuine physical wire costs in this model.
* At $(1,1)$ take **any** connected graph. Fix a reference linear order independent of that graph. Keep inversion parity. For a hit on edge $i<j$ its increment is $(x_i+x_j)\sum_{i<k<j}x_k$ over the binary field, one paid product. Use hit-only moves. Both ends still insert for free. For a nonpath, zero is impossible by [Context](CONTEXT.md).

Thus a tie with either neighbor permits another cheapest solution. This proves necessity for the exact cost and normal-form claim.

A larger zero-product record can also change the answer itself. Store the directed relation “both present and $i$ precedes $j$” for each distinct ordered pair. At right insertion of $j$ set the incoming column to membership and the outgoing row to zero. At left insertion do the reverse. An unconditional turn swaps the two actor rows and columns by a fixed permutation. Any connected graph now works. A particular pair's relative order is a free output even on full lists. If only products are charged, this controller ties.

## 2. What is supplied

F9–11 give a product unit. The decision to count frozen supplementary wires is a further formulation choice. At the corner, excluding controlled placement entirely and minimizing just extra wires gives the same theorem. These facts do not derive binary hardware, a scalar exchange rate, a comparison budget or a price for storing traces. In particular `build` certifies the product question on the actual input rows. It does not charge for reading the inputs or performing an execution.

## 3. A separate uniqueness result for the history price

There is an ordinal and a numerical statement. For exact recovery of an answer with $K$ different values behind a fixed record, any noiseless label alphabet must have at least $K$ symbols. Naming the answers attains $K$. This is F15 plus counting. One-shot fixed binary width is $\lceil\log_2 K\rceil$. For a common code on fibres with the base record available, take the maximum over fibres. If the base is also owed, disjoint demands add.

Suppose instead a nonnegative real price $p(K)$ for positive integer alphabets respects injections, is additive under *independent* Cartesian composition, and has $p(2)=1$. Then exactly $p(K)=\log_2 K$. Indeed $2^{\lfloor r\log_2 K\rfloor}\le K^r<2^{1+\lfloor r\log_2 K\rfloor}$ traps $rp(K)$ in an interval of length one for every $r$. This is the classical Hartley argument. Even exact additivity can be replaced by an error uniformly bounded on products, with the conclusion for the regularized price. For defect $D$, $a_r=p(K^r)$ satisfies $|a_{r+s}-a_r-a_s|\le D$. Tiling by blocks of length $s$ confines the limsup and liminf of $a_r/r$ to within $D/s$ of $a_s/s$. The limit is additive on independent products by dividing the defect by $r$. Normalize the **limiting** price at two to recover the logarithm.

Without regularization or additivity, rounded width, alphabet size and hard memory thresholds are different admissible accounts. Without order preservation, additive prices such as the exponent of two in $K$ ignore arbitrarily large odd alphabets. Normalization only fixes a unit. The log price is informational and supplies no temperature, energy or probability law.

## 4. Next irreducible reduction

For [temporal recovery](RETURN.md) the terminal price and the price of a reusable stationary encoder can differ. [Response](RESPONSE.md) uses a stationary alphabet and charges internal states separately. None of the comparisons here rank a full hardware implementation including installation, operation and external storage.
