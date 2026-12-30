# 06 · Arbitrary weights and both radii on all six Beal frames

[Native words and counts](../../frames/Stars.obl) · [Selector theorem](../../frames/README.md) · [3,600 ordered pair checks](six.py) · [Output](six.log) · [Interactive frames](../atlas/index.html)

Use all fifteen Pauli axes in the fixed two-pair presentation. Take both signs at squared radii 1 and 2. There are 60 atoms. Allow arbitrary probability weights, with no assumption that an actor sequence generated them. This problem differs from [Report 05](Neighbors.md), which includes a cube and restricts the directions.

**Result.** The words are optimal on this set for $0\le\kappa\le1/6$. Below $1/6$ every minimizer is a uniform signed star at squared radius 2. At $1/6$ the other minimizers are precisely uniform signed stars at squared radius 1. The latter minimize from $1/6$ through $5/4$, and the uniform 30-atom projection law minimizes from $5/4$ onwards. The cube beats W below $1/36$ in the larger ambient problem. This shows directly how much the restriction to Pauli axes matters.

## The disjoint-edge term

Use $s=256S,t=256T$ and $z=16\kappa/(1+4\kappa)$. The [six-star theorem](../../frames/README.md) identifies the axes with edges of the complete graph on six vertices. Distinct axes commute exactly when their edges are disjoint. On edge i write $w_i,p_i$ for the total masses at squared radii 2 and 1, and $x_i,y_i$ for the corresponding positive-minus-negative masses. Write $w=\sum w_i$, $p=1-w$, $b_i=2w_i+p_i$, and $D=\sum_{i\cap j=\varnothing}(w_i+p_i)(w_j+p_j)$ over ordered pairs.

For disjoint axes every joint sign occurs once, so multiplying the commuting eigenvalues gives $(s,t)$ of $(12,16),(16,32),(20,64)$ for the three radius combinations in increasing order. On equal or adjacent edges use the [two-generator calculation](../../range/README.md). Summing gives
$$
\begin{aligned}
 t&=16w^2+4s-32D,\\
 \frac{s+\kappa t}{1+4\kappa}
 &=4p^2+8wp+zw^2+8\|y+\sqrt2 x\|^2\\
 &\qquad+4\left(\sum b_i^2+\sum_{i\cap j=\varnothing}b_i b_j\right)+(4-2z)D.
\end{aligned}
$$

The parenthesis is at least $(2w+p)^2/5$. To see this, maximize the complementary sum of products over intersecting **distinct** edges at fixed total b. Among maximizers choose one with fewest positive entries. If two supported edges were disjoint, moving their combined mass to one of them could only improve the objective for one choice, by linearity. Thus the support is pairwise intersecting. It has at most five edges, and a five-edge family must be a star. Indeed edges meeting two intersecting edges either share their common vertex or close a triangle, in which case only those three edges can all meet. Apply Cauchy to the squared masses.

Consequently for $0\le z\le2$ the normalized objective is at least $(24+8w-16w^2)/5+zw^2$. Uniform signed stars realize it at each w. For $z<2$, equality forces $D=0$, all five b masses equal on a single star, and $y=-\sqrt2 x$. At $w=0$ or 1 this leaves just the uniform signed star. The endpoint argument of [Report 05](Neighbors.md) gives the switch at $1/6$. This covers multipliers through $1/4$. The [projection theorem](../../range/README.md) now applies from the positive root of $44144k^2+10072k-3841$, strictly below $1/4$, and gives the remaining phases. At $5/4$ additional ties occur, including every mixture on the known global lower-budget segment.

## A sharp execution distinction

For **independent pointwise** resampling from the starting star with the original F18 actor law, the frame bias is $\lambda=\mathbb E[(5/8)^N]$. Substitution in the [exact frame costs](../../frames/README.md) gives, at squared radius 2,
$$
 S+T/8-17/640=\frac9{320}(1-\lambda^2).
$$
Thus the exact two-pair Beal target has a **minimum excess** of $1377/54080$, since $\lambda\le4/13$. It is attained by the selector on counts 0, 2 and 3 with probabilities $(3,24,64)/91$. At squared radius 1 every such resampling instead minimizes the action at its own budget $1/15+\lambda^2/120$. Applying one sampled common transport to the entire measure preserves its costs at either radius.

The distinctions in the [December 21 memory analysis](../../../beal/Memory.md) survive. N counts requests. An actor can leave the chosen frame fixed while changing axes. Entropy of the external selector, predictive state storage, entropy rate and expected enacted edits price different experiments. Neither the Finster objective nor the bound on T is a consequence of the word relation. This argument uses the two-pair frame model and leaves sharp selector support for general m open.
