# Exact uniform-minus lengths

## All sizes and all layers

Retain the [joint total-call convention](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0b2b623560c2a2326a65e9d330fbd200e5b3f8f/new/joint-acquisition-frontier/GUARDED-SUBSET-KERNEL-20270101.md#L3-L17). There are $N$ token labels, one center and $N-1$ independent actors. Each actor exchanges its leaf with the center. The occupied labels initially form a $p$-subset. Permuting the tokens on a miss is bookkeeping. The actual target stays unchanged. Only hits pay inversion sign, with normalized involutions. Charge one call in either case.

Write $U(N,p)$ for the shortest grade identity acting negatively on **every** input of that layer. There is no histogram restriction. For $2\le p\le N-2$ the complete answer is

| Admissible sizes | Layer | Exact calls |
|---|---|---:|
| $N=5$ | $p=2,3$ | $12$ |
| $N\equiv1\bmod4$, $N\ge9$ | $p\equiv2,3\bmod4$ | $\binom N2$ |
| $N=2k$, $k\equiv1\bmod4$, $k\ge9$ | $p\equiv3\bmod4$ | $k(k-1)+2$ |
| $N=2k$, $k=5$ or $k\equiv3\bmod4$ | $p\equiv3\bmod4$ | $k(k-1)+6$ |

All other cases, including endpoint and stationary layers, have $U=\infty$. The finite lengths begin with $12,12,36,26,78,48,136,74$ at $N=5,6,9,10,13,14,17,18$. [Constructive generator](stars.py) · [Checked instances](stars.json).

This closes the additive gap in [Checkpoint 15](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9699806743afab2e52129fb721326f679bd5908f/new/paper-frontier/15/Prices.md#L28-L39) for the uniform target. The [peer compiler](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0b2b623560c2a2326a65e9d330fbd200e5b3f8f/new/joint-acquisition-frontier/GUARDED-WORD-TIGHT-BOUND-20270101.md#L3-L23) gives a quadratic worst-case order over arbitrary terminal actions on interior layers. The exact diameter of that larger problem is a different optimization.

## From the sign to a walk

A grade identity is a token permutation identity because the symmetric group acts faithfully on the nontrivial subset layer. Write $k_{ij}$ for the parity of direct exchanges of original labels. The [joint cycle-space theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0b2b623560c2a2326a65e9d330fbd200e5b3f8f/new/joint-acquisition-frontier/GUARDED-SUBSET-KERNEL-20270101.md#L11-L35) gives even vertex degrees, even total size and loop sign
$$
 f(S)=\sum_{\{i,j\}\subset S} k_{ij}.
$$

For clarity, compare two layer sets differing by replacing $a$ with $b$. For constant $f$, the sum of $k_{ia}+k_{ib}$ over every $(p-1)$-set outside them vanishes. Exchanging one member makes the summands constant. If $p$ is even they vanish, forcing a common edge value. For odd $p$ one obtains $k_{ij}=u_i+u_j+t$ by fixing a reference column. Indeed on the other indices subtract that column from both endpoints. All off-diagonal entries then agree by the constant-difference condition. Choose the reference bit to recover its column.

For odd $N$, even degrees force all $u_i$ equal. The complete graph has even size exactly for $N\equiv1\bmod4$, and its evaluation is $\binom p2\bmod2$. For even $N$ the constant complete graph fails the degree test. In the odd-$p$ representation the degree and size conditions are $t=\sum u_i$ and $(1+N/2)t=0$. Evaluation gives $\binom p2 t$. Consequently a uniform minus requires two disjoint cliques on odd parts, comprising all labels. The converse follows by the same equations. Empty, singleton and complementary layers always have zero loop sign.

**Tour calculus.** List the successive center labels, beginning with 0. Consecutive unequal labels $a,b$ specify exactly one call, to the current slot of $b$. It transposes those two label names in the current placement. Thus any such walk is executable in this model. A closed walk restores the center. To restore **all** slots, its successive edge transpositions must multiply to identity. This second test is essential. Rotating a closed identity walk preserves its identity by conjugacy. An identity walk can therefore be spliced at any shared vertex. Edge multiplicities add.

## The construction that scales

For every odd $m\ge3$ there is an identity tour on four new labels and $m$ old labels using exactly the six new-new edges and the $4m$ new-old edges, each once. The seed for three old labels $4,5,6$ is
$$
 0,6,3,1,2,4,3,5,1,0,2,6,1,4,0,3,2,5,0.
$$
Each required edge appears once and multiplying the transpositions restores all seven labels. This is checked in [Lean](Law.lean).

**Inflation lemma.** Replace label 4 by $s=m-2$ fresh labels $x_1,\ldots,x_s$. In its first passage $a,4,b$ use
$$
 a,x_1,b,x_2,a,x_3,b,\ldots,x_s,b
$$
alternating $a,b$ between fresh labels. In its other passage $c,4,d$ use the same rule with the fresh labels reversed. The four neighbors are distinct. Each new copy gets one edge to each of the four, and both passages keep their endpoints since $s$ is odd.

To verify identity, track the **contents of name registers**, initially distinct slot numbers. Each step exchanges two registers. On the first expanded passage, if the old contents were $A,B,X_1,\ldots,X_s$, the new ones in order $a,b,x_1,\ldots,x_s$ are
$$
 X_s,\ A,\ B,\ X_1,\ldots,X_{s-1}.
$$
This follows by applying the two swaps for each fresh label. Until the next passage the outside world behaves as if the single replaced register had initially held $X_s$. The second passage in reverse copy order returns $X_1,\ldots,X_{s-1}$ to their own registers, lets the outside receive the saved $B$, and puts into $x_s$ exactly what would have gone to the single register. This proves identity including every new slot. It also proves edge coverage without a search at new sizes.

Thus any tight clique tour can be enlarged by four labels by splicing this patch. In the two-clique construction enlarge either side using only its own labels. The [algorithm](stars.py) converts the resulting names to actual spoke indices and audits the final placement.

## Odd sizes and the two-clique lower bound

For $N\equiv1\bmod4$ every pair must appear, giving $\binom N2$. The following tight nine-label tour starts the induction. The second line continues after the first.
$$
\begin{aligned}
&0,1,3,5,1,4,6,7,2,4,3,7,0,8,5,4,0,2,6,\\
&5,2,8,3,6,1,8,6,0,3,2,1,7,8,4,7,5,0 .
\end{aligned}
$$
It covers all 36 edges once and restores every slot. At five, [exhaustive branching](stars.py) takes every unused incident edge at each step, recording all full-length leaves. All 528 rooted Euler walks displace three labels. Parity rules out eleven. The [peer word](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0b2b623560c2a2326a65e9d330fbd200e5b3f8f/new/joint-acquisition-frontier/GUARDED-WORD-TIGHT-BOUND-20270101.md#L25-L29) ABCABDCBDACD attains twelve, also replayed on the original E terms here.

For $N=2k$ the two odd parts have sizes $k-u,k+u$ with $u$ even. Their required edge count is
$$
 M+u^2,\qquad M=k(k-1).
$$
If both have at least two labels then the walk must cross between them, and each cross-edge occurs evenly. Thus imbalance costs at least $M+6$. A singleton costs at least $M+(k-1)^2$, already enough for $k\ge5$. For $k=3$ the singleton case leaves the five-clique, which cannot close at ten. At length ten no extra crossing or singleton visit is affordable. This covers the only small exception.

In the balanced case a cost below $M+6$ allows exactly two or four changes of side. With two the same edge is used twice. The internal excursions on each side must be identity tours since they restore the bridge endpoints and act on disjoint remaining labels. When $k\equiv3\bmod4$, the internal permutation on each side is odd even after adding double edges. At five, if two extra internal steps are spent, at least one side still has only ten. Hence two crossings cannot attain a lower price in either exceptional family.

## Why four crossings cannot repair the deficit

Let $P$ be the running permutation on label names and $H$ the product of just the internal transpositions so far, both updated on the left. Follow the current center in the frame $H^{-1}P$. Internal calls leave this frame unchanged. Each cross-call acts by its transposition relabeled by $H^{-1}$. At the end $P=1$, so the frame preserves the two sides separately.

With four changes, rotate to begin just before a crossing from side A. The frame follows a walk $a,b,c,d,e$ alternating sides. The last label can differ from the first a priori. If $a\ne c$ and $b\ne d$, the initial label $d$ goes to $c$ on the third step. The last step either leaves it at $c$ or, if $e=c$, immediately backtracks. In the latter case the remaining two steps $a,b,c$ cannot preserve the sides. More generally any immediate backtrack cancels, and two surviving steps must themselves backtrack for the product to preserve sides. Hence the whole walk reduces to empty, $e=a$, with $a=c$ or $b=d$. This argument does not assume in advance that the moving frame returns to its initial label. [Lean](Law.lean) checks the closed square case.

It follows that $H=1$. Each side's internal product is identity, impossible for an odd clique edge count. For $k=5$, one side's two internal trails must even concatenate to a single Euler identity tour. If $a=c$, the first departure and return use the same A endpoint in original coordinates because no A move occurs in between. The two A trails thus join across this gap. They must close by even degrees. For $b=d$ use the analogous B gap between the second and third crossings. Either outcome contradicts the five-label census.

**Attainment.** When $k\equiv1\bmod4$ use the two clique tours and one bridge out and back. At five each clique spends two extra, giving $M+6$. For $k\equiv3\bmod4$ start with the following identity tour on parts $012$ and $345$,
$$
 0,3,5,2,1,4,3,0,2,5,4,1,0 .
$$
It covers both triangles and three doubled cross-edges. Inflate each side by four repeatedly. This spends precisely $M+6$, completing the proof.
