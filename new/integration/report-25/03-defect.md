# 25.3 · Reading the price from the two historical losses

## Backward recovery in the same quotient

Let every live factor have a nonempty context. With unrestricted left and right extensions, appending a fixed letter a acts on the unsigned support classes as a partial injection. Indeed, if distinct sources could feed the same live target, choose a successful exterior of that target and prefix a to its right word. This gives a common successful exterior of the sources. The disjoint-support hypothesis identifies them. Signed classes have the same property by cancellation of the common response. The argument works also for prepending. Within one unsigned source the ratio of child orientation to parent orientation depends only on source and a. This follows by evaluating both at a fixed successful exterior of the child and its pullback to the parent.

For each unsigned class i let $n_i$ be its number of words. In the paired grammar equal support forces equal length. The empty class means the singleton empty spelling, distinct from the all-denied action. Every other live class t has the exact recursion
$$
 n_t=\sum_{i,a:\ ia=t} n_i .
$$
Use the same recursion separately on the signed graph, with its actual terminal sign instead of a free polarity. The root has one word. Pack disjoint intervals of the listed widths. At the forward step add the chosen offset to the old ordinal. To invert, find the unique interval containing the ordinal. Its edge names the prior letter and class. Subtract the offset. This is the unlabelled inverse from Integration 24, now on **interior blocks**. Its necessity follows by repeated backward recovery to the actual empty word. No external clock enters. The signed forward key already provided, the least supplementary alphabet is $C=\max c_i$. With no key the closed holder has H states across the live factors. For a known split position the incoming blocks can instead be indexed by ordered pairs of factor keys composing to t. Each block has the product of its two widths, by substitution and unique splitting at that position. Summing these products is exact. Without the split convention it can double count.

On the fixture this gives the following independent checks. The linear column uses signed rows of the answer matrix over the reals. The signed edge count uses orientation as a state. The final column counts all distinct live histories.

| Domain | Linear rank | Signed states | Unsigned / signed append edges | Histories |
|---|---:|---:|---:|---:|
| Prefixes, suffix tests | 60 | 85 | 85 / 116 | 231 |
| Factors, both contexts | 327 | 452 | 456 / 581 | 820 |

The domain here has no stale audit. Integration 24's 787 states answer a different question. Knowing the last *candidate* letter is also different from recovering the actual letter.

## Projection A · append loses the branch

Use the analytical inner product in which distinct spellings are orthogonal unit vectors. No physical geometry is implied. For each i choose orientation $s_h=\pm1$ and put
$$
 u_i=\frac1{\sqrt{n_i}}\sum_{h\in i}s_h|h\rangle,\quad
 P=\sum_i u_i u_i^*,\qquad A_a|h\rangle=|ha\rangle
$$
on live appends and zero otherwise. On an admitted edge $i\to t$,
$$
 L_a=(I-P)A_aP,\quad
 D_a=L_a^*L_a=PA_a^*A_aP-(PA_aP)^*(PA_aP),\qquad
 \delta_{ia}=\langle u_i,D_a u_i\rangle=1-n_i/n_t .
$$
There are $n_i$ contributing terms with the same relative sign. Injectivity makes the different target directions orthogonal for a fixed a. Denials have zero append and zero loss, so admission must be known. Every attained path to t has
$$
 \prod_{\text{path}}(1-\delta_{ia})=1/n_t.
$$
Thus exact losses on live edges recover every class size, starting at the unit. The incoming gains also sum to one. A normalized adjoint can distribute amplitude over predecessor possibilities and still fail to print the actual prior letter.

Of the 456 unsigned factor edges 250 have positive loss and the largest is $10/11$. Splitting orientations leaves 256 positive losses among 581 edges with maximum $6/7$. For example AACB has three spellings in its unsigned class. The actual last B brings one, and A brings two. The corresponding loss is $2/3$ for the B edge. At the stationary request the gain on the exhibited path is one. [Exact histograms](data/fixture.json)

## Projection B · the sign lost inside a class

For the December signed involution use $T|h\rangle=s_h|h\rangle$. This time $T^*=T$ and $T^2=I$. By the [F09 factorization](https://github.com/WILLxORxBILLY/obelisk-everything/blob/71685c98a6bc598f5f747820e5dce4bb2b72099b/new/integration/report-08/05-defect.md),
$$
 D=P-(PTP)^2,\qquad
 D u_i=\Delta_i u_i,\qquad
 \Delta_i=1-\left(\frac{c_i-d_i}{n_i}\right)^2 .
$$
Changing the orientation convention on one support changes the sign of its mean but leaves the loss invariant. Equivalently use unsigned cell averages by conjugating with the diagonal sign matrix. Combining the two projections gives the operational identity
$$
 H=\sum_i n_i,\quad
 M=\tfrac12\sum_i n_i(1+\sqrt{1-\Delta_i}),\quad
 C=\tfrac12\max_i n_i(1+\sqrt{1-\Delta_i}).
$$
Substitute in Theorem 25. The reusable signed count is $U+\operatorname{rank}D$ on the pooled directions. Exact counts make each radical times its cell size an integer. This requires the losses **indexed by the actual cells**. For example sizes 2 and 4 with one pure and one balanced cell have the same loss spectrum whichever is balanced. M is 5 or 4, and C is 4 or 2. Rank, the defect spectrum alone and the rollback price therefore differ.

On the 327 supports, 202 have zero sign loss and 125 are mixed, including 56 at unit loss. The completed class has widths 28 and 16, loss $112/121$. On the generated AABC collision, the class has two positive histories and one negative, giving $8/9$. A unit loss is compatible with any equal orientation sizes. Under a separately supplied conditional counting law it maximizes the binary sign entropy. It does not set a chronological credit rule or the geometric crossing of the historical tape.

## When weights change the result

Give every word a positive credit $\mu_h$, and replace $1/\sqrt{n_i}$ by $\sqrt{\mu_h/Z_i}$ with $Z_i=\sum_{h\in i}\mu_h$. Projection B now gives the squared imbalance of the two **masses** subtracted from one. For A let $R=\sum_{h\in i}\mu_{ha}$. Direct inner product gives
$$
 1-\delta_{ia}=\frac{R}{Z_t}
 \left(\sum_{h\in i}\sqrt{\frac{\mu_h}{Z_i}\frac{\mu_{ha}}{R}}\right)^2 .
$$
The parenthesis is at most one by Cauchy–Schwarz. Equality holds exactly when $\mu_{ha}/\mu_h$ is constant on the edge. This is the necessary and sufficient condition for those gains to give the actual backward fractions on every live edge. With it, the gain product for w is $\mu_w/Z_t$, and summing over incoming edges gives one. With known per-edge ratios $\lambda$, the actual recurrence is $Z_t=\sum\lambda_{ia}Z_i$. The unsigned and signed totals then recover the *mass* split. Exact counts require a further counting input or within-cell uniformity with its scale handled. For example the two words AABB and BBAA on the all-positive bank have the same terminal paid inventory. Put E last, prior weights 1 and 1, successor weights 1 and 4. E is the only incoming edge at completion. Its backward fraction is one, while its projected gain is $9/10$.

There is a stronger identifiability failure for an unknown law. Even for fixed cell size four, signs with multiplicities 3 and 1 carrying credits $(1,1,1)$ and $(3)$ have the same mass, sign mean and signed loss as multiplicities 2 and 2 carrying $(1,2)$ on each side. Exact extra alphabet for the cell is three versus two. This counterexample concerns inference from weighted summaries. A disclosed full graph can of course be counted directly.

**Complexity obstruction.** Even the proportionality condition on every edge does not make all weighted prices easy. Take all n guards initially positive, so every complete sequence is a permutation of adjacent identical pairs. At the jth pair opening of actor a give the edge any positive integer multiplier $W_{ja}$. All closes and E have multiplier one. On the prefix graph assign products from the root. The terminal mass is the permanent of W. The projected gains on the single path in increasing actor order multiply to $\prod_j W_{jj}/\operatorname{per} W$. Thus a polynomial-time exact gain algorithm for arbitrary such succinct edge weights at specified live edges computes the permanent with only linearly many calls. The same restriction to prefix rows is also the restriction of the corresponding fragment histories reached as root prefixes, since their starting masks and E position are then forced. To remove zero entries in a binary matrix, add a common integer $x=1,\ldots,n+1$ to every entry and interpolate the degree-at-most-n polynomial at zero. By [Valiant's permanent theorem](https://doi.org/10.1016/0304-3975(79)90044-6) this is a counting-hardness obstruction under polynomial-time Turing reductions. It uses no hardness conjecture for the reduction itself. It does not prove a time lower bound for every weighting. The equal-count compiler below is polynomial. [Small exact permanents and the weighted success game](data/audit.json)
