# A tight horizon for the serial comparison

## One response, ordinary continuations

Use [Delay](DELAY.md) and write $Y(w)$ for its last coefficient on a nonempty word of displacements. Compare histories at known length $m\ge2$ with the same initial and terminal grade. The original trajectory is followed by allowed ordinary suffixes. The only scalar test at any stop is $Y$. There is no chosen time-indexed schedule or independent reference trajectory.

For the path use even $m$ accepted hits from 85 back to 85 on the actual eight-site graph. Label the displacements $H_i=e_i+e_{i+1}$, $1\le i\le7$. Their pairing is one exactly at neighboring indices. A repeated hit at the same edge is legal for any length from 85. For free words use the eight positive frame letters with mutual comparison one off the diagonal.

With an arbitrary prefix $X=(x_0,\ldots,x_{m-1})$ and a continuation consisting of $r$ copies of letter $a$, $1\le r<m$, the terminal response is

$$Y(Xa^r)=C_r(X)+B(x_0+\cdots+x_{r-1},a).$$

Here $C_r$ is the coefficient at index $m+r-1$ formed by prefix entries alone. This follows by splitting the sum over positions adding to $m+r-1$. For each $i<r$ the partner lies in the suffix, and two suffix positions cannot occur. At $r\ge m$ the entire prefix contributes only $B(\sum x_i,a)$, and remaining terms depend on the known suffix. Thus increasing the allowed number of bounces beyond $m-1$ cannot distinguish additional prefixes with the same grade.

### The exact positive result

For a fixed menu $J$, let $c(x)$ be the string of comparisons with its members. Subtract one reference response of the same length from all the others, i.e. identify strings differing by a constant bit across the menu. The answer vector at length $r$ now gives the cumulative sum of these quotient labels for the first $r$ letters. Taking differences at successive lengths recovers each label. If $c$ separates letters modulo complement, every letter except the last is determined. Recover the last from the endpoint. Thus the F21 classes must retain the **whole history**. This proves sufficiency without providing a history to the decoder as a second input. In a literal experiment collecting all these responses would require copies, restoration or reruns. The logical result compares alternative futures.

| Alphabet | Minimum number of fixed repeated-letter futures, with all stopping lengths | Example | Sharp maximum additional length |
|---|---:|---|---:|
| Eight frame letters, any $m\ge2$ | 7 | 1 through 7 | $m-1$ |
| Seven legal hits, $m=2$ | 4 | 2 through 5 | 1 |
| Seven legal hits, every even $m\ge4$ | 5 | 1 through 5 | $m-1$ |

These are minima even for the **absolute** answers with $Y(X)$ also allowed, in the calibrated program. The length lower bound allows all legal continuations, including arbitrary varying addresses. The menu lower bounds concern the restricted repeated-letter design.

### Proof of necessity for menus

* On the frame, seven tests separate modulo complement since a tested name has one zero and the untested name has none. With six or fewer, choose untested $i,j$. The histories beginning with $ii$ versus $jj$ and continuing with the same copies of a third letter have equal grade, and every queried comparison and center charge agrees.
* On the path, the code of edge $i$ records the members of $J$ at distance one from $i$. For $J=1,\ldots,5$ the seven codes in decimal, first bit least significant, are $2,5,10,20,8,16,0$. No two are equal or complementary. If any two codes coincide, use the histories $ii k^{m-2}$ and $jj k^{m-2}$ in edge names, choosing $k$ at distance greater than one from both $i,j$. Such a choice exists since their two closed neighborhoods together have size at most six. Both histories are legal returns. Every prefix comparison and each suffix contribution agrees.
* With at most three tests, duplicate codes are unavoidable. At three tests a distinct labeling would need all three two-element subsets of the menu, since no code has weight three. But each such pair must be at distance two, impossible for three distinct indices on a line. Four tests can avoid duplication in exactly two ways, $J=2,\ldots,5$ and its reflection $3,\ldots,6$, by the [35-subset check](audit.py). At $m=2$ distinct codes suffice because the unknown central term is always one for a return, giving the stated exception.
* For the first of these four-test menus compare $33\,2^{m-2}$ with $44\,2^{m-2}$, $m\ge4$ even. At the original stop the first two positions each meet a 2, giving equal total parity. At one more hit, position 0 meets the probe while position 1 meets the last 2. The two changes cancel since the probe codes for 3 and 4 are complements and exactly one compares positively with 2. At every later stop both differing positions meet the same repeated probe, so they cancel. Reflection gives the second counterexample. This proves the five-test minimum.

### Proof of the sharp lookahead

Use a common prefix of $m-2$ copies of a third letter $k$ followed by $ii$ versus $jj$. On the path take $i=1,j=3,k=5$, so the histories are legal and $k$ is silent to both. On the frame $k$ compares positively with both. Up to $r=m-2$ additional steps, the two changed positions have only prefix partners. All such terms agree, including every center. This holds under **any** matched suffix. At $r=m-1$ a choice of the first suffix letter separates them. This proves necessity. For the path $m=2$ simply start with the doubled pair. In the uncalibrated program the history lower bound from menu sufficiency persists. The calibrated sharp lookahead example need not be the adversary for every uncalibrated circuit.

## What is recovered

A full spelling record determines the signed result using the ordinary directed comparison on prefix and increment. It determines any shortest substitution by reevaluation and every earlier comparison. It need not store the input literally, yet no two different histories in the same fibre can merge. This gives 207,251,920,759 classes and 38 bits at the 18-hit return cut. It is a different test from [VIII](../residue/JOINT.md). A period in a clock table, a maximum length of common continuation and the number of distinct continuations are different quantities.

The result requires a view on the trace, permitted continuations and known endpoints. It does not say an endpoint must carry an accessible historical tape or that one actually prepared history can be interrogated repeatedly without cost.
