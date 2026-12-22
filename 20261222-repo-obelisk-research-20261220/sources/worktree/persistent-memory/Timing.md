# The Full Price of Timing Theorem

Fix a positive exchange budget $L$ and a number $h\ge1$ of possible recovery times. There are finite real projective starts and $h$ distinct positive times such that **any $r$ of the times require exactly $r$ fixed backup bits**, simultaneously for every budget from one through $L$. Each time separately needs just one bit. Thus the largest possible gap from the largest separate cost, when each time costs one bit, is $h-1$. The encoder acts before the time is known. The decoder learns it for free.

This conclusion holds for the [four-wire exchange model](Cube.md#1-the-exchange-and-the-tuple), with unbounded program storage, arbitrary real constants and exact arithmetic. The starts and times depend on the maximum budget. The proof does not assert the conclusion for a given physical trajectory or for every set of starts.

## Construction and proof

Use the [construction with independent coordinates](Cube.md#2-making-one-observation-per-coordinate), now with **$B$ distinct starts per binary word**, using a separate prime and primitive direction for every start. Choose the primes as in [The Linear Exception Theorem](Capacity.md), and put $B=2Lh+1$. For any selected $r$ coordinates each selected word occurs

$$
U=B\,2^{h-r}
$$

times. The first record wire is $u=x$ for a zero bit and $u=v$ with $x=3v$ for a one bit. Returning $u$ or computing $S_{u,Ju}(-u)$ recovers $x$ using at most one gate. Storing the selected word therefore works.

Let $K$ be the minimum number of labels. For each label and selected time, the decoder has a preferred bit with at most $2L$ successful starts of the other type. Put those preferred bits together to form one word. A label covers at most $U$ starts of its own word. Every other start disagrees somewhere, so at most $2Lr$ others can use this label. Consequently

$$
\boxed{\left\lceil\frac{2^r U}{U+2Lr}\right\rceil\le K\le 2^r.}
$$

For $r\ge1$, $U>2Lr$ makes the lower bound strictly larger than $2^{r-1}$. Hence $\lceil\log_2 K\rceil=r$. The empty selection costs zero. The same proof holds at all smaller positive budgets. Conversely, for any model with one bit per time, concatenating the $h$ separate bits always suffices. This proves sharpness.

**An elementary route.** The [degree and exceptional-input bound](ManyGates.md#cell-bound) in The Hamming Ball Theorem gives the same proof with $C_L=D_L+1+E_L$ in place of $2L$ and $B=hC_L+1$. The argument there bounds the number of distinct successful starts disagreeing at one coordinate. Each record input determines the output, and the starts here are all different. This variant needs only distinct odd primes, for example the first $B2^h$ odd primes. It avoids the large degree condition used for the linear dependence on $L$.

## The Last Bit Theorem

How densely must we populate each of the $2^r$ selected words to force every bit? Use the same construction, allow arbitrary $B\ge1$, and take $L\ge3$, $r\ge1$. Write $k=\lfloor(L-1)/2\rfloor$. For the linear bounds use primes satisfying [the degree condition](Capacity.md). All upper constructions work with arbitrary distinct odd primes.

| Quantity at stake | A saving is possible | No saving is possible |
|---|---:|---:|
| One full bit, i.e. $K\le2^{r-1}$ | $U\le kr$ | $U>2Lr$ |
| One label, i.e. $K<2^r$ | $U\le k(2^r-1)$ | $U>2L(2^r-1)$ |

These are sufficient conditions on either side. The gaps between them are open here. In both rows the ratio of the two thresholds is $2L/k\le8$. **The first threshold grows linearly in the number of times. The second grows exponentially.**

*Correction mechanism.* For a cell, choose a preferred word. Run the matching base program at each coordinate. When at most $k$ assigned starts disagree there, [a two-gate correction](ManyGates.md#correcting-a-single-value-in-two-exchanges) per disagreement suffices. The base output of a disagreeing start is either $v$ instead of $3v$ or $3x$ instead of $x$. Both values have the same order as that start, distinct from the order for every other start. Successive corrections therefore leave all other values intact. The total cost at that time is at most $1+2k\le L$.

*Saving one bit.* Give a label to each even-parity word and place all its own starts in that cell. An odd word has $r$ even neighbors, one for each bit flip. Split its $U$ starts among those neighbors with at most $k$ per neighbor. This is possible for $U\le kr$. At each even center and coordinate only the odd neighbor across that coordinate contributes disagreements. The correction mechanism works. Exactly $2^{r-1}$ labels were made available. The impossibility when $U>2Lr$ is the counting proof above.

*Saving one label.* Keep $J$ words as centers, each with its own starts. Distribute all starts of discarded words with at most $k$ **in total** per center. This works when $(2^r-J)U\le Jk$. In particular

$$
K\le \left\lceil\frac{2^r U}{U+k}\right\rceil .
$$

Taking $J=2^r-1$ proves the saving in the table. Conversely if $K<2^r$, at least one word is missing from the $K$ preferred words. For each label choose a coordinate where its preferred word differs from that missing word. At most $2L$ starts of the missing word can use that label. Hence $U\le 2LK\le2L(2^r-1)$.

### A concrete separation

With $L=3$, $r=h=5$ and $B=31$, there are **992 starts**. The lower bound is $\lceil992/(31+30)\rceil=17$. The upper construction puts the 31 starts of one discarded word into the 31 other cells, one per cell. So **the optimum lies between 17 and 31 labels, and five bits are necessary and sufficient**. Each single time costs exactly one bit since then $U=496$. The lower proof uses large-order directions. The [finite checker](bounds.py) checks the assignments and arithmetic separately from that proof.

## The Repeated Columns Theorem

Under the same conditions $L\ge3$, $r\ge1$, put $k=\lfloor(L-1)/2\rfloor$ and $t=\lceil U/k\rceil$. Write $b$ for the optimum fixed bits and $s=r-b$ for bits saved. Then

$$
\boxed{
\left\lfloor\log_2(1+r/t)\right\rfloor
\ \le\ s\ \le\
\min\left\{r,\left\lfloor\log_2(1+2Lr/U)\right\rfloor\right\}.}
$$

**If $U\ge k$ the bounds differ by at most three bits**, uniformly in the budget, multiplicity and number of requested times. This includes every multiplicity for three or four exchanges.

### A decoder that saves several bits at once

Let $d=\lfloor\log_2(1+r/t)\rfloor$. Each of the $2^d-1$ nonzero binary columns of length $d$ can occur $t$ times in a matrix with $r$ columns, since $t(2^d-1)\le r$. Fill leftover columns with zeros. For a selected word $w$ its syndrome is the sum modulo two of the columns at its one bits.

Keep as centers all zero-syndrome words. There are $2^{r-d}$ of them. For $d>0$ the columns include the $d$ unit vectors, so for each assignment of the other $r-d$ bits exactly one assignment to those unit positions gives zero syndrome. For $d=0$ all words are centers.

Give each center its own starts. A word with nonzero syndrome $a$ has $t$ available centers, obtained by flipping one of the $t$ positions with column $a$. Split its $U$ starts between these centers, at most $k$ at each. For any one center and any one coordinate, only the one word across that coordinate can contribute disagreements there. Hence at most $k$ corrections suffice at every coordinate. The $2^{r-d}$ labels save $d$ bits. This extends the [ordinary Hamming construction](ManyGates.md#three-exchanges-and-full-hamming-balls) to multiple distinct starts at a word.

### The upper limit on savings

The counting proof of The Full Price of Timing Theorem gives $2^b\ge 2^r/(1+2Lr/U)$. Integrality of $s$ gives the stated upper bound.

For $U\ge k$, if $k=1$ then $t=U$ and $2L\le8$. For $k\ge2$, $t/U\le2/(k+1)$. Indeed $U=k$ gives $1/k$, and otherwise $U\ge(t-1)k+1$ with $t\ge2$. Since $L\le2k+2$, in both cases $2Lt/U\le8$. Therefore $1+2Lr/U\le8(1+r/t)$. Taking logarithms and rounding **both** down proves the three-bit window.

At fixed $L\ge3$, uniformly over all $U\ge1$, the cost is consequently

$$
r-\max\{0,\log_2(r/U)\}+O_L(1).
$$

Indeed $t\le U$ and $1+2Lr/U\le 2L(1+r/U)$. For $U=1$ see [The Hamming Ball Theorem](ManyGates.md), which also handles two gates. The lower bounds on cost concern the specified large-order construction. All general claims here are written mathematics.
