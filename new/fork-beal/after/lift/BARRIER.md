# A degree barrier for exact covers and the cost of slack

[Report 15](REPORT.md) · [Lemma checks](Barrier.lean) · [Lean log](Barrier.log) · [Exact controls](barrier.py) · [Data](barrier.json) · [Output](barrier.log)

## B1. Exponential separation under independently chosen triangular changes

There are binary G1 markers with exact polynomial-time counts under **every raw prefix** for which a polynomial union of simultaneous quadratic systems cannot represent the marked set. This holds even with unboundedly many equations and a different arbitrary nonlinear triangular relabeling per term. No complexity assumption enters. It separates forms of exact representation. For the original conservative charge with generous slack, the same example has a cheap overcover.

Work on $s=2r+1$ ordered raw bits. Put $A=\{x:|x|\le r\}$, where $|x|$ counts ones, and $M=2^s$. For each term $B$ allow a separate bijection
$$y_i=x_i+f_i(x_{<i})$$
with arbitrary Boolean functions and binary addition. Require $B$ to be the common zero set of Boolean polynomials of degree at most $D\ge1$ in its own $y$ coordinates. This is the simultaneous equation interface of [Report 14 Q2](../packets/QUADRATIC.md) without any time or gate restriction on the triangular changes. There are no extra existential variables. We are bounding the number of terms needed to cover the actual set even if an all-knowing issuer could pick any such terms.

**Theorem.** If $A$ is exactly a union of $N$ such terms, choose any positive integer $\ell$ with $D\ell\le r$, put $t=r-D\ell$ and $V=\sum_{j=0}^t\binom sj$. Then
$$
N\ \ge\ \frac{2^\ell V}{M}.
$$
More precisely, if the union misses $m$ points of $A$ and term $i$ has $e_i$ actual points outside $A$, then with $K=2^\ell$,
$$
(M/2-m)KV \le M\left(N M/2+(K-1)\sum_i e_i\right).
$$

**Step 1. Rigidity outside the majority half.** Two degree-$r$ polynomials in one term's coordinates agreeing outside $A$ must agree everywhere. Indeed $A^c$ is the raw radius-$r$ ball about the all-ones word. Complementing the raw inputs preserves the triangular form, absorbing constants in the masks. Apply [Q6](../packets/QUADRATIC.md#q6-two-boundaries) to the difference. For completeness, expand in the last transformed bit as $a(y_{<s})+(x_s+f_s)b(y_{<s})$. Both extensions of every prefix in the radius-$(r-1)$ ball occur. Their difference forces $b$ to vanish there, hence everywhere by induction at degree $r-1$. The remaining polynomial $a$ vanishes on the radius-$r$ prefix ball. Induct again. Degree zero and a ball containing the full cube are immediate.

**Step 2. Compress one conjunction for the lower bound.** Take $\ell$ independent uniform binary linear combinations $L_i$ of its equations and form
$$P(y)=\prod_{i=1}^\ell(1+L_i(y)).$$
Its degree is at most $D\ell$ and it is identically one on $B$. At each nonsolution, a nonzero syndrome makes each $L_i$ a fair bit by toggling one coefficient. Thus there exists a choice for which $E=\{x\notin A:P(y(x))=1\}$ satisfies
$$K|E|\le M/2+(K-1)|B\setminus A|.$$
Only errors **outside** the target half matter. Random combinations are an averaging proof over all choices. No compiler receives these choices. This is the classical probabilistic-polynomial approximation to OR over binary inputs (A. A. Razborov, *Lower bounds on the size of bounded depth circuits over a complete basis with logical addition*, 1987), here applied to failed equations.

**Step 3. Count independent readings.** Choose any translate $T$ of the radius-$t$ ball in the **transformed** cube, and put $S=y(A\cap B)\cap T$. Every assignment of bits to $S$ extends to a polynomial $Q$ of degree at most $t$. Extend first by zeros on $T\setminus S$. On the untranslated ball the matrix of all square-free monomials of size at most $t$ has entries $[J\subseteq I]$ and is triangular with unit diagonal in increasing cardinality. Translation preserves degree.

For each assignment take one extension. Its values on $y(E)$ determine the assignment on $S$. In fact if two extensions agree there, their products with $P$ agree on all $y(A^c)$ by definition of $E$. Both products have degree at most $r$. By Step 1 they agree everywhere. On $S$, $P=1$ so the extension values agree. Consequently $2^{|S|}\le2^{|E|}$. Averaging over all $M$ translates counts each point $V$ times, giving
$$|A\cap B|V\le M|E|.$$
Each term uses its own coordinates throughout this argument. Sum the resulting bounds on $|A\cap B|$ to get the theorem. No alignment of the terms' masks is presumed.

This uses the low-degree interpolation idea in the spirit of R. Smolensky, *Algebraic methods in the theory of lower bounds for Boolean circuit complexity*, STOC 1987. The rigidity in raw order and the accounting for different transformed cubes are essential here. The proof above is self-contained.

## B2. Size, actual G1 inputs and sharp finite controls

For quadratics take $s=20u+1$, $\ell=u$, $t=8u$. The exact integer lower bound is $\lceil 2^u V/2^s\rceil$. It grows at least as
$$
\frac{1}{2(20u+1)}\left(\frac{5^{20}}{2^{27}3^{12}}\right)^u .
$$
Indeed $V\ge\binom{20u}{8u}$, and the largest probability in a binomial distribution with $20u$ trials and success probability $2/5$ occurs at $8u$ by the consecutive ratio test. It is at least $1/(20u+1)$. The base in parentheses exceeds one. A second lower bound is two whenever $D\le r$ because $A$ itself is an interpolation ball for the equations.

**Growing degrees.** For $\ell=\lfloor r/(16D^2)\rfloor\ge1$ put $a=D\ell$. The ratio from $\binom sr$ down to $\binom s{r-a}$ is the product over $j=0,\ldots,a-1$ of $(r-j)/(r+j+2)$. These factors are at least $1/2$ since $a\le r/16$. Using $\ln(1-z)\ge-2z$ for $0\le z\le1/2$, the log ratio is at least $-2a(a+1)/r\ge-4a^2/r\ge-\ell/4$. Since $\binom sr\ge M/(s+1)$, we have $N\ge 2^{\ell/2}/(s+1)$. Thus $N$ polynomial in $s$ requires $D=\Omega(\sqrt{s/\log s})$. This includes the case $\ell=0$ separately by the definition of the floor. We do not claim this degree threshold is sufficient.

**A genuine sparse marker.** Use the [G1 wrapper](../repair/GRID.md) with $\gamma=3/4$, $q=4$, $n=\lceil s^{4/3}\rceil$, $k=\lfloor n^{3/4}\rfloor=s$ and $h=2\lfloor(n-k-2)/2\rfloor$. Mark $0^{h-s}A$. There are exactly $2^{s-1}<2^k$ marked prefixes. The planted colour is one only at these prefixes with the all-zero suffix. Its prevailing colour is zero. Inspecting the all-zero and all-one suffixes gives the G1 wrapper's actual leak at each and only each mark. A fixed $D_1$ would be needed to extend the wrapper generally in the binary case. None is invoked on these inputs. The same construction works under the fixed-$D_m$ premise with its prescribed constant $q$ and resulting prefix length, using two colours. Restricting the long raw prefix to zeros fixes the corresponding transformed prefix, leaving arbitrary triangular changes on the $s$ tail bits. B1 therefore applies. With polynomially many extra covered words or missing marks, B1 still gives exponential growth since $2^u\operatorname{poly}(s)/2^s=o(1)$ and each $e_i$ is bounded by the total number of extra words.

Counts after any prefix follow from the forced zero bits and a binomial sum over the remaining weight budget. A prefix incompatible with the fixed zeros or an exhausted budget below zero gives count zero. A full Pascal table takes $O(s^2)$ additions of $O(s)$-bit integers. The [residual program](../packets/FOREST.md) can merge by remaining length and budget. Simply ignoring the majority comparison leaves an overcover of $2^s$ words, already within $2^h/4$ for the displayed family. Exact compilation asks strictly more of the representation.

**Size audit.** The literal AND/NOT schedule builds both branches of every weight recurrence using three AND and four NOT gates per cell, $c_0=s(r+1)$ cells, plus an AND and a NOT per forced zero. [G1](../packets/quadratic.py) adds $n-h+1$ AND and $n-h$ NOT gates in this implementation. The [binary encoding](../replace/examples.py) gives $O(s^2\log(s+2))$ bits overall. Table values after the first row are exact schedule formulas. Only the first row is fully printed and parsed back. Its marker CNF has an enforced successful tag, and both tag alternatives are checked on five witness fixtures.

| $s$ | G1 input bits $n$ | G1 syntax bits | Tagged marker clauses | Tagged marker bits | Terms needed at least |
|---:|---:|---:|---:|---:|---:|
| 21 | 58 | 28,419 | 3,997 | 117,812 | 2 |
| 2561 | 35,039 | 845,625,772 | 55,920,477 | 3,352,037,722 | 557,060,977,893,148 |

**Finite reversal.** At $s=5$ the minimum is exactly two. There are $524,288$ distinct triangular images of the lower half. The number of images of a radius-$j$ ball in $n$ bits follows $a(n,j)=2a(n-1,j)a(n-1,j-1)$ for $0\le j<n$, with one image for empty or full. The two children have different sizes and their transformations are independent. The control tests the rank of all images up to the first-bit flip, which preserves degree. Each has full quadratic rank 16. In identity coordinates number the lower-half words in increasing integer order starting at position zero. Interpolate the 16 indicator functions of those positions as in B1. To retain positions indexed by a bitmask, require the indicators of the other positions to vanish. Every system vanishing on the retained positions vanishes on the common zero set of these requirements by linear expansion. Exactly 60,393 of the 65,536 masks permit an exact term with no outside point. The largest contains 14 words. There are 55,250 ordered two-way partitions that succeed. Mask 447 and its 16-bit complement give two terms of size eight. The 32-cell record and exact interpolation matrix are in [barrier.json](barrier.json).

## B3. How much stronger is a tight overcover?

A related **auxiliary** marker on the whole $s$-cube has the exact target density $1/q$ for $q=2^b$, $b\le s$. Require the first $b$ bits all equal, and weight at most $r$. Complementing every bit pairs the two halves of the equality event. Thus the size is exactly $M/q$. Every overcover respecting this budget is exact. Each of its terms also lies in the majority half $A$. Step 3 now gives a term lower bound $2KV/(qM)$ by covering $M/q$ points. Even a different permutation of the input order per term is allowed here since $A$ is invariant under permutation. The fixed leading zeros in the sparse G1 proof require their stated order. The auxiliary marker is outside G1's rare-marker hypothesis at large arity.

**Counting threshold.** Computing consistent capacities on every printed marker of density exactly $1/q$ with root budget $M/q$ is equivalent to deterministic polynomial-time exact counting of satisfying assignments. The same holds with any fixed polynomial additive slack in printed length.

For a disclosed Boolean predicate $F(x)$ on $p$ variables, print a marker on $(z,x,w)$ with $b$ leading bits and $a$ ignored bits $w$, requiring
$$z=0^{b-1}F(x).$$
There are $2^{p+a}=M/q$ marks for every $F$. Every upper tree bounds the actual counts from below at all nodes. If the root's excess is at most $L$, the two children's nonnegative excesses sum to at most that, and so on. At $z=0^{b-1}1$ the returned integer is between $2^a\#F$ and $2^a\#F+L$. Taking $a$ equal to the original explicit input length gives $2^a>L$ for sufficiently large lengths even allowing linear arity padding and the cost of reference widths in the enlarged circuit. Small lengths are bounded and enumerable. Integer division recovers the exact count. Conversely exact counting after substitution at each prefix gives a valid additive tree. For circuit inputs the standard full definitional Tseitin clauses give one extension per accepting assignment, preserving the count. [The test](barrier.py) checks all 256 three-bit predicates with eightfold repetition, all allowed additive overshoots through seven and the failure at eight. No hardness assumption or separation is needed. This tight task cannot stand in for general G1.

## B4. Why an unrestricted existence barrier fails in the rare regime

In fact **every** set of size below $2^k$ has a linear union overcover after a single triangular change, for the original arity regime and sufficiently large inputs. At each raw prefix predict the next bit with more marked continuations, breaking ties toward zero. Record disagreement as one, agreement as zero. This is triangular and bijective. On a marked word each mistake cuts the remaining population at least in half. If there were $k$ mistakes fewer than one mark would remain. The transformed set therefore lies in the radius-$(k-1)$ ball. Choose $k$ disjoint blocks of $\lceil\log_2(qk)\rceil$ bits, possible because $k\log(qk)=o(h)$. Every mark has an all-zero block. The sum of the $k$ block densities is at most $1/q$. These are simultaneous linear equations per block, with exactly computable counts once the transformed prefix is known. This is the zero-block escape of [Q6](../packets/QUADRATIC.md#q6-two-boundaries) made applicable to arbitrary rare sets by a population predictor.

The predictor in this existence proof is **informed by hidden counts**. We are not supplying its truth table free to the compiler. A sufficient uniform condition is a polynomial-time prefix predictor with a proved worst-case bound strictly below $k$ mistakes on every mark, irrespective of how well it estimates either child count. Its clock includes learning the predictor and all calls during raw-prefix evaluation. Only under such a condition does the above algorithm give uniform capacities. In the disclosed test at $h=16,k=4,q=4$, 13 of 15 special words miss the zero-block union without the informed permutation. All are covered after it. The full cube audit gives 14,911 distinct covered words and a sum bound 16,384. This is an existence control, with explicitly tabulated marks, and gives no access to unobserved histories.

[Barrier.lean](Barrier.lean) checks the finite interpolation-to-count implication, averaging translated balls, the averaging inequality for false positives, the robust term and union arithmetic, the predictor halving invariant and slack propagation. The polynomial construction, degree and binomial estimates, representation separation and complexity reductions are written proofs. No $D_m$ implication follows merely from counting the available slots.

## B5. Even a large auxiliary space needs sparse successful lifts

This addresses the [history-multiplicity alternative in Report 14 Q4](../packets/QUADRATIC.md). In each term permit any number $p_i$ of auxiliary bits and simultaneous degree-$D$ tests on all the transformed coordinates. Interleave the bits arbitrarily, retaining the relative order of the raw variables. For each raw $x$ let $w_i(x)$ be the fraction of its $2^{p_i}$ lifts that pass. Use every unrestricted auxiliary assignment in the denominator, encoding any legality conditions in the tests.

Fix the **transformed auxiliary bits**. For each raw word one can recover the original auxiliary bits in order by undoing the triangular masks. The remaining transformed raw bits are the raw bits plus functions of their strict raw prefixes. Each fixed auxiliary slice is therefore a term of B1. Every original lift occurs in exactly one such slice. In particular, the nonlinear masks can depend on preceding auxiliary bits without breaking the argument.

Averaging the B1 term inequality over slices, multiplying by nonnegative prices $c_i$ and summing proves, for $w=\sum_i c_i w_i$,

$$
 KV\sum_{x\in A}w(x)\le M\left(\frac{M}{2}\sum_i c_i+(K-1)\sum_{x\notin A}w(x)\right).
$$

The same argument applies inside the forced prefix of the G1 construction. If no term accepts a lift of an outside word and the aggregate unweighted accepted fraction on every mark is at least $\rho$, this gives $N\ge\rho KV/M$. An average of at least $\rho$ over marks suffices too. For polynomially many quadratic terms the aggregate accepted fraction averaged over marks must thus be exponentially small in $s$. Even unrestricted auxiliary width cannot give the inverse-polynomial fraction required for the generic Q4 error estimate under this exact projection requirement. In particular exact existential representation with only $O(\log s)$ auxiliary bits per term fails, since one passing lift per mark already gives inverse-polynomial aggregate fraction. Unique extensions into long traces are consistent with the bound.

If the goal is only $w\ge1$ on $A$, the price lower bound weakens by $2(K-1)\sum_{x\notin A}w(x)/M$ from its value $KV/M$. This distinction leaves room for generous overcovers as in B4 and for signed computations outside the hypothesis. The theorem concerns feasible auxiliary assignments. Their multiplicity does not prove that any one history was actually executed.
