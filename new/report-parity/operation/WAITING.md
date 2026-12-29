# A short mean wait with a long tail

Start at the [shared 44-act prefix](LAST.md). Let $T$ be the number of additional acts up to and including the first that rules out the other assignment. The [external law](UNIFORM.md) gives every ready ordered pair of individuals equal chance at each step. This question concerns that law only. The original rules allow $T=\infty$, even with [extensive participation](BALANCE.md).

For **either** input,

$$
\mathbb E T\le 28/11<2.55,\qquad
\Pr(T>t)\le \prod_{j=0}^{t-1}\left(1-\frac{35}{86+2j}\right)
=O(t^{-35/2}).
$$

Yet for positive constants depending on the input and all sufficiently large $t$,

$$
\Pr_L(T>t)\ge c_L t^{-72},\qquad
\Pr_R(T>t)\ge c_R t^{-68}.
$$

Thus the mean is small, every positive moment of order less than $17.5$ is finite, and **no positive exponential moment exists**. Moments of order at least 72 on the left and at least 68 on the right are infinite. The exact transition between finite and infinite moments remains open here. These are bounds, with no optimality claim.

## Upper bound

The 54 trees at stage 44 stay present. The exact counts are [kernel checked](Waiting.lean) and have a [native replay](native/waiting.log). The first column subtracts the 44 products already made.

| Input | Ready ordered pairs | Immediately decisive | Most of the 54 met by any true meaning | Fewest decisive partners in the 54 for any joint value |
|---|---:|---:|---:|---:|
| L | 1530 | 642 | 33 | 7 |
| R | 1500 | 612 | 34 | 7 |

After $t$ further acts still possible on both sides, let $D$ be the decisive count, $M$ the ready count and $g$ the number of positive ordered contacts within the $t$ newcomers, before subtracting spent acts. Each newcomer adds at least seven decisive contacts with the 54 **in both orders**, all necessarily fresh. The cross contacts are bounded by the third numerical column in both orders, and exactly $t$ further acts were spent. Thus

$$
\begin{array}{ll}
L:\quad D\ge642+14t, & M\le1530+65t+g,\\
R:\quad D\ge612+14t, & M\le1500+67t+g .
\end{array}
$$

In either history $5g\le4t^2$. To see it, put multiplicities on the 15 edges of the six-site geometry. When two occupied edges do not meet, transfer their total mass to the one with larger total neighbour mass. This cannot decrease the sum of ordered products on adjacent edges. Repeat until the support is a clique. Pairwise incident edges are either a star or in a triangle, so there are at most five. The sum on this support is $t^2$ minus the sum of squares, hence at most $4t^2/5$. This is the elementary clique argument of Motzkin and Straus, “Maxima for graphs and a new proof of a theorem of Turán,” *Canadian Journal of Mathematics* 17 (1965), 533–540.

Substituting gives $35M\le(86+2t)D$ in both cases. Multiplying the conditional survival bounds gives the displayed product. Taking logarithms and comparing with the harmonic sum gives the power bound. Set the remaining potential at time $t$ to $(84+2t)/33$ while undecided and zero thereafter. One act costs one, and the conditional expected potential after the act plus one is at most the current potential. Summation up to a finite horizon, then monotone convergence, gives the initial potential $84/33=28/11$. This improves the [general seven-partner estimate](UNIFORM.md#a-finite-waiting-bound-at-the-44-act-prefix).

## Lower bound from three old individuals

Use the zero-based birth indices in [the certificate](logs/rank.txt). In the left history retain 0, 17, 42. In the right history retain 2, 42, 44. These are two separate estimates. In each chosen triple, each member has identical meanings on the two inputs. The three masks are respectively $\{1,4,5\}$ and $\{1,16,17\}$. They form a positive triangle closed under products of distinct meanings. None of the ordered pairs within the chosen triple has been spent. There are 51 other old individuals. In the true history each meets either zero or two of the three meanings. Exactly $r=36$ on the left and $r=34$ on the right meet two.

Consider paths using only these three individuals and their subsequent products. Every such act works on both inputs. The 51 remaining individuals stay present and unused. For counting the probability of these paths, sample only from ready pairs in the growing triangle, uniformly. Denote its population by $n=3,4,\ldots$, its internal ready count by $I_n$, and the count of all other ready pairs in the full history by $J_n$. The probability in the full experiment of staying within the triangle for the next $t$ steps is exactly

$$
\mathbb E_{\triangle}\prod_{n=3}^{t+2}\frac{I_n}{I_n+J_n}.
$$

This follows by multiplying transition probabilities along each finite path and summing. It lower bounds the probability of remaining undecided. It uses a subset of the original legal paths.

### How fast the triangle balances

Write $a,b,c$ for the populations of its three meanings, $u,v,w$ for the numbers of ready ordered pairs giving those respective outputs. By [the counting identity](CONTACTS.md#counting-a-specified-contact),

$$
u=2bc-a+1,\quad v=2ac-b+1,\quad w=2ab-c+1.
$$

Larger populations have smaller or equal production counts. For example $u-v=(b-a)(2c+1)$. Adding the three pairwise inequalities gives $3(au+bv+cw)\le n(u+v+w)$. At least one act is always ready, initially by the triangle and later by the newest product meeting a parent.

Let $Y=(a,b,c)-(n/3,n/3,n/3)$. Subtracting the uniform vector from the next unit increment gives a squared length of $2/3$ and conditional expected inner product with $Y$ at most zero by the preceding inequality. Hence

$$
\mathbb E\|Y\|^2\le 2(n-3)/3,\qquad
\sum_n \|Y\|/n^2<\infty\quad\text{almost surely}.
$$

The last conclusion follows by summing expectations using Cauchy–Schwarz. Also $\|Y\|/n\to0$ almost surely. Its changes are $O(1/n)$, so infinitely many excursions above any positive threshold would force divergent contributions on disjoint intervals of length proportional to their starting index.

### Probability cost of avoiding the outside

There are $n-3$ spent internal pairs. Cross contacts with the 51 outside individuals are fresh, and the number of ready pairs wholly outside is constant. Counting both orders gives

$$
I_n=2n^2/3-\|Y\|^2-(n-3),\qquad
J_n=4rn/3+O(\|Y\|+1).
$$

Thus almost surely $I_n$ is eventually at least $n^2/3$ and $J_n/I_n=2r/n$ plus an absolutely summable error. Indeed the error is bounded by a constant times $(1+\|Y\|)/n^2+\|Y\|^2/n^3$. Expanding $\log(1+J_n/I_n)$ adds only a summable error. It follows that

$$
t^{2r}\prod_{n=3}^{t+2}\frac{I_n}{I_n+J_n}
$$

converges almost surely under the triangle experiment to a strictly positive finite random variable. Fatou's lemma gives a strictly positive lower limit for the scaled expectations. This proves the two polynomial lower bounds without requiring any rate theorem for general histories.

## Verification

[Waiting.lean](Waiting.lean) computes the gross counts, the two decisive totals and the neighbourhood maxima from the actual Lean record. [Last.seven](Immediate.lean) checks the minimum of seven. `Waiting.fraction` and `potential` verify the inequalities given the counting and clique bounds. `Waiting.third` proves the production inequality. [Waiting.obl](native/Waiting.obl) forms the 44 actual products on each side and checks 1,620 comparisons against the 54 trees. [The Python bridge](native/waiting.py) checks the menu counts and the two triangles, their freshness and outside contact counts. The clique argument and all probability reasoning are by hand. [Replay and native export limitations](INDEX.md#native-checks).
