# 04 · How much does a calibrated reference change?

[Comparison without an origin](REPORT-03.md) · [Independent finite check](calibrated.py) · [Counts](evidence/calibrated.txt)

Keep exactly the finite table of [02](REPORT-02.md) with $k$ independent, mutually silent hidden directions. Change only the interface. Suppose we can now read the **full actual value** of a chosen fused word. This could be by comparison against a separately calibrated spanning set in $V$. A read here means a whole word and may entail many binary answers. For a fixed baseline and known column $p$ it gives $S p$. Every column can be formed. In particular the question about a calibrated value differs from the question about a relative comparison.

For every choice of up to $d$ fusions in a single presentation, retain the joint histogram of their actual values over a nonempty population. Different choices may be made in different tallies. How large must $d$ be in the worst case?

| What is retained and sought | Least $d$ |
|---|---:|
| Possible joint outcomes only, to recover the possible set of matrices | $k$ |
| Exact counts of joint outcomes, to recover the multiplicity at every matrix | $\lfloor k/2\rfloor+1$ |
| One actual presentation, to identify its matrix by whole-word reads | $k$ |

The middle result is about access to *all* such histograms, with no bound on the number of distinct settings. For $k=3$, two calibrated words per setting suffice for population counts, while [03](REPORT-03.md) requires up to seven entire presentations per comparison table when no calibration is given. These units of observation are different.

## 1 · Support and actual values

A basis of $k$ columns determines $S$. For fewer than $k$ columns, take a nonzero vector $v$ orthogonal to them in binary coordinates. The turn by $Qv$ adds $vv^T$ to $S$ and preserves the observations. Thus all matrices and all matrices except one have identical projected supports for every choice of fewer than $k$ columns. One actual matrix is likewise ambiguous. The argument works even along an adaptively chosen path because all the answers on that path remain the same.

## 2 · Counts reduce to a quadratic on turn directions

For a subspace $P$ of read columns, two matrices give the same tuple exactly when their difference annihilates $P$. Put $L=P^\perp$ for the ordinary annihilator in column coordinates. The symmetric matrices annihilating $P$ are spanned by $vv^T$ for $v\in L$. Indeed in coordinates adapted to $P$ the only free entries are a symmetric block on the remaining coordinates. Rank-one squares and the squares of pair sums span it. Transform the block back by congruence.

A mask $z$ of [03](REPORT-03.md) has its signed sum determined by those counts precisely when it vanishes on this kernel. Sufficiency follows from constancy on each observed fibre. For necessity, adding the sign $(-1)^{z\cdot S}$ to a constant population changes that sum but cancels in every bin whenever a kernel member flips the sign. The same perturbation works at once for **all** settings that miss the mask. Constants of two keep both lists strictly positive. This also works for an adaptive experiment of that depth, whose individual transcripts are just bins for particular settings.

Define a quadratic function on the original turn directions by

$$Q_z(v)=z\cdot(vv^T).$$

Here the dot uses the upper triangle once. The exact least number of calibrated reads to see this sign is

$$k-\max\{\dim L:Q_z(v)=0\text{ for all }v\in L\}.$$

Each mask may use its own best setting. Recovering every signed sum recovers all counts by inversion. Conversely if any one is missed, the common perturbation above proves nonuniqueness. This is how the F18 turn directions set the threshold.

## 3 · Sharp dimension calculation

Every such quadratic on $k$ bits vanishes identically on some subspace of dimension at least $\lfloor(k-1)/2\rfloor$. For $k=1,2$ the zero subspace suffices. In dimension at least three a nonzero zero exists. Otherwise three independent vectors and their three pair sums all have value one. The three polar cross terms are then one, so the triple sum has value zero. Here the polar form is $b(x,y)=Q(x+y)+Q(x)+Q(y)$, alternating bilinear by expansion. Take a nonzero zero $v$ and pass to the quotient of its polar orthogonal by its line. The quadratic descends since adding $v$ there does not change its value. Dimension drops by at most two. Lift a zero subspace from this quotient and regain one dimension. This proves the bound by induction.

For odd $k=2j+1$ take $\sum_{i=1}^j x_i y_i+z^2$. Its polar radical is the last line, on which the nonzero value is one. Any subspace of zeros projects injectively to an isotropic subspace of a nondegenerate alternating space of dimension $2j$, hence has dimension at most $j$.

For even $k=2j$ take $\sum_{i=1}^{j-1}x_i y_i+a^2+ab+b^2$. The polar form is nondegenerate. The sum of $(-1)^Q$ over all inputs is $-2^j$, since each paired product contributes a factor of two and the last plane contributes minus two. If a $j$-dimensional zero subspace existed it would equal its polar orthogonal. On each other coset the signs would cancel by a nontrivial linear functional, leaving $+2^j$ from the subspace itself. Contradiction. A larger zero subspace would contain one of dimension $j$. Thus the bound is sharp also here.

Subtracting from $k$ proves the middle entry. [Independent enumeration through five directions](evidence/calibrated.txt) computes the least reads both by adding the one-word masks and by listing all subspaces and testing the quadratic. For example at five directions exactly 19,096 of the 32,768 masks first become visible at three simultaneous reads.

## 4 · The inference for an individual expression

A full population law can become identifiable well before a particular realization does. Even the full set of possible one-word values at every position can leave a forbidden global case undetected. A law assigning maximum entropy to each individual expression is therefore inadequate as a rule choosing a joint realization. Selection of an occurrence, retention of an earlier word and access to a calibrated comparison are distinct additions to the problem.
