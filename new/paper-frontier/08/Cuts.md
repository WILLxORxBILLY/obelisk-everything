# Which mixed obstructions really require more columns?

The formula in [Series](Series.md) can ignore entire classes of squares. We give the analytic cost of a block with a single free place, two elimination rules and a description of the remaining irreducible tests. Prices refer to nonnegative inputs. Write $P_0$ for the [uncapped answer](../07/Triple.md), and use a trial price $P_0(x)\le p\le R(x)$ for every mark.

## A dual norm and its grouping law

Use $L=H-\Lambda$ as in [Nguyen (2.2)](https://arxiv.org/pdf/2612.40351v1#page=5), where $H$ uses nats. For $q$ in a positive probability face put $B_j(q)=\mathbb E_\pi\log q(\pi_{\ge j})$. For a nonzero vector h the polar factor is
$$
 D(h)=\max_{R(u)\le1}h\cdot u
     =\exp\max_q\{L(q)+q\cdot\log h\}.
$$
Restrict to positive support and set $D(0)=0$. The Gibbs formula for $\log(h\cdot u)$ and the definition of R give the upper bound. To see attainment, on the positive cone the Bernoulli formula gives $\partial_j L=-1-B_j$ and $\partial_j\Lambda=-\log q_j+B_j$. L is concave because it integrates $\eta(z)=-z\log z$ applied to linear forms. It is strictly concave on the simplex by the singleton events. The optimizer q has full positive support there. Moving a small mass t to a missing letter gains order $t\log(1/t)$ from singleton events while losses on nonzero subset masses are $O(t)$ in this fixed dimension. Thus
$$
 h_j=D(h)e^{B_j(q)},\quad
 u_j=q_j e^{-B_j(q)},\quad R(u)=1,\quad h\cdot u=D(h).
$$
The multiplier follows by averaging the log equation against q. Concavity of $\Lambda$ ([Lemma 2.2](https://arxiv.org/pdf/2612.40351v1#page=6)) makes q optimal for u. The latter inverse construction works for **any** face probability q, with zeros outside the face.

Conversely at the optimizer q for a positive row u in R the first variation gives $u_j=R(u)q_j e^{-B_j}$. Full support follows from the [suffix proof](../06/Row.md). Therefore $e^B$ exposes R, which is a supremum of positive linear forms. Extend by absolute values to get unconditional norms. Both factors are invariant under padding by zeros, and pairs have ordinary Euclidean norm.

**Grouping lemma.** For any disjoint vectors u,v,
$$
 R(u,v)\ge R(R(u),v),\qquad
 R(u,v)^2\ge R(u)^2+R(v)^2 .
$$
To verify the first inequality, split a coordinate of mass $\alpha$ into $\alpha q$. At Bernoulli parameter t write $Z$ for retained exterior mass, $X=q(S_t)$ and $Y$ for a single Bernoulli(t) variable. Given $Z=z$, the difference $\mathbb E[\eta(z+\alpha X)-\eta(z+\alpha Y)]$ decreases with z. Indeed $-\log(z+\alpha x)-1$ is convex in x for $z>0$ and the chord bound uses $\mathbb EX=\mathbb EY=t$. At zero the difference is $\alpha\mathbb E\eta(X)$. Integrating with $dt/t$ shows L increases by at most $\alpha L(q)$. H increases by exactly $\alpha H(q)$. Insert the optimizing q for u into the split and optimize the outer row. Repeat for v and use the pair formula. Boundary cases follow by continuity. In particular $R\ge\|\cdot\|_2$ and $D\le\|\cdot\|_2$.

## Exact elimination of a block with one vacancy

Take m marked rows supported in $m+1$ columns S, with cofactor vector h on S. Its j-th entry is the permanent of these rows with j omitted. Assume $h\ne0$. Even in arbitrary dimension this part of the test can be replaced by **one column**. For each remaining row write $(u,v)$ on S and its complement. Replace it by
$$
 \big(h\cdot u/D(h),\ v\big).
$$
The original permanent equals $D(h)$ times the new permanent. Expand by the unique remaining row assigned in S. The cost of an ordinary row cannot rise by the polar inequality and grouping. If a remaining mark touches S once, the new entry is no larger than the old one since $D(h)\ge h_j$. It can be dominated by another mark. If it touches S in two or three places, then $R(u)\le\|u\|_2$ for at most two, and the resulting row costs at most $\|x\|_2$ in that case. For **three** places the estimate $R(u)\le\|u\|_2$ would be false. Handle that case separately below.

If any additional mark lies entirely in S, these $m+1$ rows force an entire square. Factor it off and delete its columns. Its price bound is the unrestricted marked theorem, and other truncated rows remain dominated. More generally any set of j marked rows on j columns factors the same way. Fewer than j columns makes a matching impossible. In all reductions, truncating a mark to at most two positive entries permits charging it as ordinary at cost at most p. When $h=0$ the permanent vanishes.

Consequently the **exact test for the block itself** is $D(h)\le p^m$. Necessity uses just one ordinary row attaining the dual. Sufficiency uses the reduction and the remaining smaller tests. With only ordinary rows outside, $D(h)$ is the maximum normalized permanent even allowing arbitrarily large completions, attained already in size $m+1$. Any fixed larger dimension allows singleton padding. The [Lean transfer](Mixed.lean) checks the rational weighted sum step for two marks and arbitrary lists of exterior minors.

## A second elimination and the surviving supports

A column of degree one forces its single edge. For degree two write the incident rows $(a,u),(b,v)$. Drop the column and replace the two rows by the ordinary row $av+bu$. This preserves the permanent. Its cost is at most
$$
 aR(v)+bR(u)\le\sqrt{a^2+R(u)^2}\sqrt{b^2+R(v)^2}.
$$
Each factor is at most the old price, by grouping for an ordinary row and the pair formula for a marked row. The exact squared remainder is $(ab-R(u)R(v))^2$. This handles every mixture of the two kinds of rows.

Suppose a smallest dimension fails. Delete edges lying on no matching, allowing truncated marks to become ordinary. Equivalently, factor into diagonal matching components first by naming columns from a fixed matching and using the strongly connected components of the row-to-column digraph. Only internal arcs can occur on permutation cycles. Each remaining nontrivial component is fully indecomposable. At the minimum a violation still exists with a fully indecomposable support. Choose a maximum in that dimension for the surviving marked placements, among normalized ordinary rows. The optimum may split, but a violating split would give a smaller example. Every ordinary row must have all n columns. In fact each cofactor in a fully indecomposable component is positive, by closing a proposed edge with a directed path back to its source. Optimizing one ordinary row then gives the full-support dual solution.

It follows that a smallest violation beyond size three has a representative with all column degrees at least three, with full ordinary rows and no repeated marked triple. Every nonempty proper subfamily of j marks uses at least $j+2$ columns. The same holds for all marks together except possibly when there is exactly one ordinary row. In that case $D(h)$ gives the exact test. To justify the support statements, a proper block using $j+1$ columns would either fail its own smaller test or reduce to a smaller violation. Singleton marked subfamilies have three columns. A square with only marks is already settled. These conditions permit arbitrarily large supports. For example a single mark and $n-1$ ordinary full rows for $n\ge4$ meet the degree and expansion tests. No claim that these examples violate the bound is implied.
