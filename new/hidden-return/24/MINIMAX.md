## 24.24 · The exact uniform price

The lower bound in 24.19 can be sharpened to an equality for the infimum over **all** dimensions. Define the two infinite mechanical strings $L,U_*$ by successive differences of $\lfloor j\gamma\rfloor,\lceil j\gamma\rceil$, starting at $j=0$. Write A for zero and B for one. For any string $z$ let $\sigma(z)$ apply the nested slope maps of 24.10, first symbol **outermost**, with an arbitrary tail slope in $[0,\infty]$. Use a limit for infinite strings below. Write $\bar z$ for interchanging A and B. Put
$$
 r_*=\sigma(L),\qquad l_*=\sigma(\bar U_*),\qquad
                  C_*=\frac1{1+r_* l_*}.
$$
The slopes converge. For the product in outermost-first matrix order with entries $a,b,c,d$ the endpoint slopes are $c/a,d/b$ once $b>0$. Their difference is $1/(ab)$. Both entries grow without bound for these strings by repeated positive mixed blocks. Swapping the bits conjugates the slope action by reciprocal.

**Theorem.** In the sup metric on the single conditional read over all words,
$$
 \inf_{\text{finite classical }q}\|q-p\|_\infty
 =\inf_{\text{finite quantum }q}\|q-p\|_\infty
 =\frac{C_*}{16}=0.0507177434416783543746\ldots .
$$
Both infima use the same silence contract. The upper construction also has uniformly interior effects and the prescribed renewal. This is a per-read metric. Small errors in repeated trials can accumulate in joint transcript variation. No claim about attainment at a particular dimension is needed.

The lower bound will come from a selectable cut in a recurrent tape. The upper bound needs an extremal statement for **all words**, including those outside recurrent tapes. We establish that distinction next.

<!-- page -->

## 24.25 · Rearrangement, including the equality case

Among words with given counts maximizing the upper-left entry take the lexicographically first with A before B. This word is balanced. Here are the details.

If balance fails, take two shortest equal-length factors whose B counts differ by at least two. For every interior split, differences in the prefix and suffix counts must each be one by minimality. Hence the factors are $AuA,BuB$. Comparing the high prefix with the low suffix of the same length, and the high suffix with the low prefix, forces matching prefix and suffix counts in $u$ at each length. Thus $u$ is a palindrome. Overlap is impossible, since a proper suffix of one factor and equal-length prefix of the other differ in count.

Reverse the segment from the last letter of the first occurrence to the first letter of the other. Strip common weights. Reversal of a matrix word swaps the diagonal entries and keeps both off-diagonals by conjugating its transpose by the coordinate swap. Write $x$ for the entering column, $y^t$ for the remaining read row, $a,d$ for the segment diagonal. The gain is
$$
                    (d-a)(y_1x_1-y_2x_2).
$$
For A then B as endpoints, $d>a$ by multiplying $V M U$ for the interior matrix $M$. The slope $x_2/x_1$ sees reversed past beginning $uA$, whereas $y_1/y_2$ sees future beginning $uB$, with boundary slopes zero and infinity respectively. Thus the first is strictly smaller, and the gain positive. For B then A both orders reverse, weakly for the slopes because B at zero and A at infinity can tie. The gain is nonnegative, and the new word is lexicographically earlier. Both cases contradict the selection.

For example BBAA and BABA tie at five. Requiring every maximizer to be balanced would be false.

<!-- page -->

## 24.26 · An upper bound on every late signal

Let $c_n=\max_{|w|=n}(M_w)_{11}$. We show $\limsup c_n\le C_*$. Take a subsequence attaining a positive limsup and balanced maximizing representatives by 24.25. Their B frequencies converge to $\gamma$. Indeed along any further subsequence with frequency limit $b$, evaluating those same unnormalized words at $t+h$ gives $f(t+h)\ge f(t)+hb$ because the normalized upper-left entries stay bounded below. Differentiability gives $b=\gamma$.

For each fixed length $k$, all factors of these long balanced words eventually have count either $\lfloor k\gamma\rfloor$ or $\lceil k\gamma\rceil$. The average sliding count tends to $k\gamma$, which is nonintegral, and the spread is at most one. Consequently every fixed reversed suffix is eventually lexicographically at least the corresponding prefix of $L$, by comparing all its partial counts. Similarly every fixed prefix is at most the corresponding prefix of $U_*$. Apply monotonicity of the nested maps, allowing ties at endpoints, then let $k$ grow. For $W=M_w$ on the subsequence this yields
$$
 \liminf W_{21}/W_{11}\ge r_*,\qquad
 \liminf W_{12}/W_{11}\ge l_* .
$$
The second slope uses the transposed letter maps and therefore interchanges A and B. Since $\operatorname{tr}W\le1+\det W$ and $\det W\to0$, the identity $W_{22}=(W_{21}W_{12}+\det W)/W_{11}$ gives the bound.

For any $\epsilon>0$, store an exact prefix tree up to sufficient depth and enter a single constant state thereafter, reading $1/2+C_*/16$. The worst error is at most $C_*/16+\epsilon$. Reopening resets the tree. This existence proof does not require a known convergence rate. An explicit effective upper certificate is given in 24.28.

<!-- page -->

## 24.27 · Placing the recurrent cut

Work in the minimal decorated system of 24.22. Before choosing the algebraically minimal patch we can first require any **nonempty** open cylinder, then minimize among its nonempty open subpatches. Every subpatch used in the return proof is still eligible.

For arbitrarily large $m$ we can require the $m$ letters just before the cut in reverse order to be the start of $L$, and the next $m$ letters to be the start of $U_*$. Indeed every tape in this system has the squares of 24.12. Take $q>2m+2$. In a square of a cyclic rotation, the cut starting the upper mechanical rotation for $p/q$ occurs with at least $m$ letters on either side, by shifting the cut by a whole period if necessary. To its right are ceiling differences. To its left in reverse order are floor differences by $\lceil -x\rceil=-\lfloor x\rfloor$. These agree through $m$ with the required irrational words by 24.13.

Use the return argument with this patch. Each sufficiently long returning word has that prefix and that reversed suffix. Its limiting rank-one projection $M$ has trace one. The first column slope and first row slope belong to the corresponding closed slope intervals from 24.24. For large $m$ these are strictly positive and bounded, so $M_{11}>0$ by normalization. Thus as $m$ increases the resulting $M_{11}$ tend to $C_*$, since
$$
          M_{11}=\frac{1}{1+(M_{21}/M_{11})(M_{12}/M_{11})}.
$$
Now use the two words of 24.23 **without** the outside letters B and A. Their quantum answers converge together, their target answers differ in the limit by $M_{11}/8$. Sending $m$ to infinity proves the matching lower bound. It also proves $\limsup c_n=C_*$. Cut selection may depend on the device. There is no shared finite list ruling out all dimensions.

<!-- page -->

## 24.28 · Effective upper certificates

Here is an explicit way to find a finite tail depth at any positive excess tolerance. For simplicity bound the late first coordinate by $C_*+\tau$ for a small positive rational $\tau$. This adds at most $\tau/8$ to the midpoint error. All strict comparisons below can use progressively refined rational intervals.

1. Choose $m$ so the two lower slope endpoints from length $m$ imply $1/(1+r_{\min} l_{\min})<C_*+\tau/2$. Bound the determinant by $R^{-2n}$ and take $n$ large enough to absorb the remaining $\tau/2$ in the trace bound.
2. Choose rational $\eta>0$ so $k\eta$ is less than half the distance of $k\gamma$ from the nearest integer for $1\le k\le m$. A sliding average count differs from $k$ times the empirical frequency by at most $2k^2/(n-k+1)$, by dropping incomplete ends. Require this below the other half for all these $k$.
3. For each sign find a rational $s$ of that sign near zero, and a block length $b$, such that the maximum infinity norm of length-$b$ products of $A,e^s B$ is strictly below $\exp(b(s\gamma+|s|\eta/2))$. Dovetail the searches. Existence follows by 24.11 and the infimum formula. Bound the short remainder by a finite constant $K$ relative to this exponential envelope. Products with empirical frequency on the corresponding side outside $\gamma\pm\eta$ then have original norm at most $K\exp(-n|s|\eta/2)$. Increase the cutoff to force this below $C_*$ for both signs.

For the remaining frequencies the balanced maximizer argument applies at the chosen finite $m$. This is a termination proof without an efficiency claim. The replay computes the minimax value by the slope brackets. It does not run this potentially much larger search for a near-optimal tree.
