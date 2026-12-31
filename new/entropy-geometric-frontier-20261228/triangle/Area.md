# The area swept counts the required states

[Report 26](README.md) · [Formal sum rule](lean/Area.lean) · [Exact spectra](area.json) · [Controls](area.py) · [Transcript](area.log)

## 1. A metric on the whole answer gives the exact carrier

Fix one attained old label, $n$ possible origins and any strictly positive law $p$ on them. Compute the least required refinement $Y$ by [Appendix B](Closure.md), using the actual future tests. Let $M$ be the number of its attained rows. For each available sign test $f_a$ let
$$
 \Delta_a=E[E(f_a\mid Y)^2]-(E f_a)^2.
$$
This is the December area swept on disclosing $Y$, divided by $\pi$. The tests serve to measure the cost of the refinement. They need not be among the commands being priced. If they too are compulsory, recompute the closure. For positive constants $c_a$ the following are equivalent.

* **Exact area rule.** For every deterministic refinement on these origins,
$$
 \boxed{\displaystyle M=1+\sum_a c_a\Delta_a .}
$$
* **Pair test.** For every two distinct origins,
$$
 \sum_a c_a(f_a(i)-f_a(j))^2=1/p_i+1/p_j .
$$

**Proof.** Compare full disclosure with a partition merging just $i,j$. Exactly one state is saved. The decrease in the weighted area sum is $p_i p_j/(p_i+p_j)$ times the left side of the pair test, proving necessity. Conversely the loss from merging a whole set $S$ of mass $u$ is
$$
 \frac1u\sum_{i<j\text{ in }S}p_i p_j(1/p_i+1/p_j)=|S|-1 .
$$
Here the pairwise variance identity follows by expanding squares. Merging all origins gives the full-disclosure total $n-1$. Subtract losses for each cell to obtain the assertion. This also proves that the same rule prices any nested increment by the increase in row count.

There is a useful local version. Center the vectors $v_i=(\sqrt{c_a} f_a(i))_a$ by their $p$-mean to get $u_i$. Double centering the distances gives
$$
 u_i\cdot u_j=\mathbf1_{i=j}/p_i-1 .
$$
Indeed subtract the $p$-row and column averages from the squared distances, add the grand mean and divide by $-2$. The right side has rank $n-1$ by conjugating with the square roots of the masses. Thus **at least $n-1$ signs** are needed for any such universal linear area rule. This lower bound concerns the full family of cuts. A restricted bank may need far fewer. On a child of mass $w$ its squared conditional center is
$$
 \|E[u\mid Y=y]\|^2=1/w-1 .
$$
Averaging this quantity gives $M-1$. Averaging $\log_2(1+\|E[u\mid Y]\|^2)$ gives exactly $H(Y)$. Taking the largest $M$ over old labels gives the exact supplementary alphabet. Thus the same metric gives both information and worst-case state count. For equally likely children these are related by a logarithm. For a stochastic report the same squared norm measures a posterior divergence and need not count states.

**When only the joint F09 data are available.** For any signs let $C$ be their centered covariance and $C_Y$ the covariance of their conditional means. If the centered signs span all mean-zero functions on the starts, then
$$
 M-1=\operatorname{tr}(C^+ C_Y).
$$
Here $C^+$ is the inverse on the range and zero on the kernel. Indeed let $F$ have as columns the centered signs multiplied entrywise by $\sqrt p$, and $Q$ project onto the child-constant functions in these coordinates. Then $C=F^*F$, $C_Y=F^* Q F$. Cycling the trace inserts $F C^+ F^*$, the orthogonal projection onto the column space by singular value decomposition. For **any fixed cut**, equality holds iff this space contains every centered child indicator. This follows by summing squared projected lengths over an orthonormal basis of the $M-1$ directions, since the constant is orthogonal. Thus the span condition for every cut is sharp and the trace undercounts by exactly the squared lengths missed. The matrix uses cross terms. A sum of separate areas works exactly under the pair test.

These formulas describe one invariant at three levels. The projecting subspace identifies which distinctions survive. Its dimension counts them. Its diagonal, divided by the origin masses in the weighted coordinates, gives reciprocal cell masses when the constant is included. Losing the subspace can lose the identities of the actors. No equality of ranks alone establishes that two interventions act alike.

## 2. Attainment by the actual December signs

At one active address retain the counted conditional law. The nine consecutive signs enumerate the entire binary nine-cube once, by the [actual window inverse](../cycle/lean/Witness.lean). For each nonempty subset of the nine slots apply the sign slide at just those slots, advancing between them. Compare the final and initial address bits. This realizes the character $f_a$ on one common starting phase by a total word. Complementary advances restore phase if desired. The start distribution enters only in quoting an area. The signs of different experiments need no joint stochastic redraw.

Any two distinct rows differ on exactly 256 of the 511 characters, by pairing masks that differ in one separating bit. With unit coefficients the pair test reads $4\cdot256=512+512$. Hence the sharp $n-1$ bound is attained. For any deterministic record,
$$
 \boxed{M=1+\sum_{a\ne0}\Delta_a,\qquad
 H(Y)=E\log_2\left(1+\sum_{a\ne0} E[f_a\mid Y]^2\right).}
$$
All tests start axially balanced. Their original local areas are $\pi$ each. Use the original flat signs for calibration on extending each test to the whole packet. With the same partition on all active names and flat names left unchanged, the sum of **global** swept areas is $(4\pi/147)(M-1)$ and the number of refined names is $286+8M$. The nine slots are chronological. No private orientation, free chart or extra access to the raw word has been used. The separate two-slide family of [E](Reading.md) also spans, so its full covariance suffices by the trace formula.

**The five-bit case.** The residue modulo 32, when required by the address menu, costs exactly $31\pi$ locally. Every individual chronological sign contributes zero. Grouping the products by their number of slides from one through nine gives the following exact swept areas divided by $\pi$,
$$
 \left(0,\frac{321}{64},\frac{51}{32},\frac{87}{8},\frac{293}{64},
 \frac{421}{64},\frac{29}{16},\frac{17}{32},\frac1{64}\right).
$$
Thus the original crossing can remain unchanged even as the total area measures all five disclosed bits. Keeping the first five signs instead gives $(5,10,10,5,1,0,0,0,0)$ and the same total. These cuts have mean log common-count gains $256$ and $999/4$ respectively, by [C](Packet.md). The full table of which areas move matters. Even that table loses signs of means. In the prepared comparison space, common counts require the child affine dimensions. Equivalently count the full-bank characters with zero conditional area on a child and halve that number when its hull avoids zero. The latter counts exactly the characters constant there, split equally between the two signs by translating by any common hit.

**Weights and sharp failure.** With arbitrary positive phase masses the ordinary character sum at full disclosure is $512(1-\sum p_i^2)$ by orthogonality. It reaches 511 only at uniformity. With the supplied masses one can instead use the covariance trace. In an abstract experiment with all singleton signs, coefficients $1/(4p_i)$ also pass the pair test. Such signs are not granted as new actuators. The [checker](area.py) runs every four-origin partition at two laws and all 511 chronological products on twenty packet cuts plus three unequal ones. [Lean](lean/Area.lean) proves the character kernel, its weighted square sum and the child and total counts for an inverse-mass kernel including the constant. The distance criterion and covariance version above are written proofs.
