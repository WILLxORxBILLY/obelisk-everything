# How sharing constrains simultaneous answers

New results for the [G00548 problem](PROVENANCE.md#what-the-transfer-actually-says). The [algorithm bridge](ALGORITHM.md) allows all paid products of current affine forms and arbitrary reuse. No layer, read-once, independence or disjointness hypothesis enters the results below.

## Which changes matter?

Fix a finite input set, a bank $A$ of available bits and any binary test $g$. Typical choices are a joint target product times admissibility or an earlier record indicator. Let $\tau_A(g)$ be the fewest available factors whose product has odd sum against $g$. Include the empty product. Use infinity when all sums vanish. Allowing free affine forms leaves the threshold unchanged by expansion. With the complete raw $n$-bit cube and coordinate bank this number is $n-\deg g$ for nonzero $g$. Multiplying by the complement of a highest monomial's index set hits the full monomial, while any shorter product misses it.

[Gate law](Gates.lean), `gateIff`. If the new product is $p=uv$, then

$$
\tau_{A+p}(g)=\min\{\tau_A(g),1+\tau_A(guv)\}.
$$

Any number of uses of $p$ in a product reduces to one by idempotence. The threshold can drop by at most one. If the old value is $t\ge2$, the drop occurs exactly when some $t-2$ old factors give odd sum against $guv$. Append-only storage preserves every existing witness. Restricting to the exposed bits can lose it. When one actually fixes a bit $v$, the one-child answer is the old answer against $gv$ and the zero-child answer is its XOR with the parent. An odd parent splits into one odd and one even child. An even parent permits either two odd or two even children.

## An exact expansion at every depth

Let $Q$ have width $w$, computed with $s$ changes. Fix $r$. Negate the outputs requesting zero, which is free. The product of the resulting $w$ factors is exactly $[Q=r]$. In reverse gate order, treat the last product $p=uv$ as a single variable. Each factor is old or $p+a$ for an old affine $a$. Use

$$
(p+a)(p+b)=(p+a)(1+a+b).
$$

This leaves at most one occurrence of $p$. Split $(uv+a)T$ as $uvT+aT$. A branch with $d$ factors gives two children with $d+1$ and $d$ old affine factors. If $p$ is absent, make the longer child zero. Repeat on the actual earlier bank at each step. [Expansion.lean](Expansion.lean) checks the identity, branching invariant and whole-program induction (`pivot`, `unpay`, `tree`).

Thus for **every** test $g$ the desired parity is the XOR of its sums over the same list of affine intersections. Exactly $\binom{s}{j}$ leaves have $w+s-j$ factors, counting zero and repeated terms. Discard lengths below $\tau_A(g)$. All other leaves, including possible cancellations, enter with coefficient one. This gives an exact criterion on the program even beyond the first possible degree. Arbitrarily chosen trees of this shape need not come from a shared program. There can be exponentially many leaves.

## The boundary of first survival

Put $t=s+w$, $w>0$. Take any family of tests $g_i$ with $\tau_A(g_i)\ge t$. Let $b_i$ be prescribed joint parities. [Joint.lean](Joint.lean), `jointIff`, gives an equivalence.

* One width-$w$ program using $s$ changes gives these answers at the all-ones record.
* **One common list of $t$ free affine forms** gives these answers on its product.

Only the unique longest leaf can survive. Conversely combine two factors repeatedly until $w$ remain. Either statement permits a vacuous record for the all-zero vector. If one answer is one, attainment follows (`attainedOne`). In fact the same vector then holds on **every** record. Expanding two different record indicators cancels the full output product and leaves only shorter terms. All records are therefore attained in this case. This last observation uses [record expansion](Cube.lean).

For one test alone and a budget of at most $s$, some panel can make it odd on a record iff $\tau_A(g)\le w+s$. Pad a short witness with ones, then combine. Separate witnesses for different tests need not work together.

## A sharp failure of simultaneous survival

Use four independent bits $x_1,\ldots,x_4$. For $i<j$, take $g_{ij}$ to be the product of the other two bits. It has threshold two. At $s=w=1$ all six answers are the two-column minors $p_{ij}=a_i b_j+a_j b_i$ of **one** pair of affine linear parts. Indeed only $x_ix_j$ in their product can complete the raw monomial. Hence

$$p_{12}p_{34}+p_{13}p_{24}+p_{14}p_{23}=0.$$

`relation` and `blocked` check the identity and a violation. The request for just 12 and 34 to be odd is impossible. Each separately is possible. A second change suffices by exposing $x_1x_2+x_3x_4$. The [exhaustion](joint.py) finds exactly 36 vectors with at most one gate, all 64 with at most two. This tests all 32,768 affine operand and offset triples. The minors argument is by hand.

## One step past the boundary

Under $s\ge1$ paid gates and two exposed bits $U,V$, consider all tests with threshold at least $s+1$. The nominal degree budget for a record is $s+2$. The three marginal vectors for $U,V,U+V$ obey a stronger joint constraint. **One whole vector is zero.** The last gate occurs in the final affine expression for neither, one or both outputs. One combination can always omit it. The resulting cost is at most $s-1$, so this single combination is silent against all the tests. See [Last.lean](Last.lean), `shorter`, `common` and `impossible`. The choice is outside the quantifier over tests.

Here is a four-record table passing the separate record tests and even every separate two-record sum test at $s=1$. In the order $00,01,10,11$ ask for

$$
(e_{12}+e_{13}+e_{14},\quad e_{13}+e_{14},\quad e_{12}+e_{14},\quad e_{14}).
$$

Each entry and each pairwise difference is simple, since all terms contain index 1. They are individually realizable by one product. The two marginals are $e_{12},e_{13}$, violating the common constraint. With $z_i=1+x_i$, the outputs

$$
V=z_1z_2+z_4+z_2,\qquad U=z_1z_3+z_1
$$

in order $(V,U)$ give this very table. The [independent check](logs/joint.txt) enumerates all 36 distinct available affine banks after at most one product and all ordered pairs in each bank. It finds 6,036 four-record tables and none has more than two distinct entries.

The gap persists at **any** $s\ge1$. Append $s-1$ independent bits, keep the same six tests, and replace $z_1$ in the construction by $z_1$ times all the appended bits. The thresholds rise to $s+1$. Only terms containing the entire tail survive summation, so the table is unchanged and the cost is exactly $s+1$. This is a family of finite lower bounds for simultaneous parities. The corresponding full-support question requires the [additional distinction](PARITY.md) between even and absent.
