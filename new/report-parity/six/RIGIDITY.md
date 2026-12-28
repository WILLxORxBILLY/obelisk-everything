# Recovering the geometry without the ideal labels

In four bits, call a point set saturated when every nonzero gap has at least one unordered representation. This uses the [earlier saturation condition](../IDEALS.md) on actual point differences. It assumes neither an order on the sites nor a probability distribution.

## Every saturated seven is the same up to affine coordinates

Let $S$ consist of seven distinct points in $\mathbb F_2^4$ and be saturated. Write $r(g)$ for the number of unordered pairs with gap $g\ne0$.

1. A gap with three representations would use three disjoint pairs. Translate to write these six points as $0,g,a,a+g,b,b+g$. All their differences lie in the span of $a,b,g$, of size at most eight. The last point contributes at most six more gaps. This reaches at most $7+6=13$, a contradiction.
2. The 21 pairs therefore give nine single gaps and six double gaps. The four endpoints of a double gap form an affine plane. Each such plane accounts for three double gaps. No double gap can belong to two different planes because its two pairs already specify the four points. There are exactly two planes.
3. The planes meet since they have four points each. Sharing two points would give a common gap and two distinct planes for it. So they meet in a unique point $c$ and their union is $S$. Their direction spaces are complementary. The XOR of all four points of an affine plane is zero. It follows that $c=\bigoplus_{x\in S}x$.
4. Translate by $c$. Each plane contributes three nonzero points summing to zero. The nine mixed gaps have a unique pair each. Removing any noncentral point destroys three of them. Removing the centre leaves exactly one pair for **every** nonzero gap.

Consequently $Q(0)=0$, $Q(g)=r(g)-1$ for $g\ne0$ recovers the two punctured planes and the [nondegenerate polar pairing](README.md) with no chosen ideal labels. The two triples are the two connected components on these six directions using $B=1$ as adjacency. This is an unsigned conclusion. Under the [common independent preparation hypothesis](SixLaw.lean) the unique law follows by change of affine coordinates. An invertible linear map just permutes the nonzero gaps and the nonconstant parity characters.

Conversely every pair of complementary planes with a common centre works. There are 16 centres, $15\cdot14/6=35$ choices of first direction plane, and 16 complements (graphs of the sixteen linear maps from a fixed complement to the first plane). Divide by two for the order. This gives 4,480 saturated sevens. Every perfect six extends in ten ways by adjoining any absent point. The deletion theorem recovers it each time, so there are 448 such six-sets. As [the origin analysis](SIGNS.md) explains, the bare affine six retains ten possible centres.

**Checks.** Every saturated set affinely spans the space, since its differences span. Choose a point and four independent differences from it to other members. In those coordinates the set contains $0,1,2,4,8$ in binary integer notation. [Normal](Normal.lean) checks the remaining 11 or 55 choices in the Lean kernel, finding one covering six and 25 covering sevens in this frame. It verifies the XOR, the translated triples, unique deletion and exact ordered multiplicities on the sevens. The affine basis reduction above is a hand argument. [classify.py](classify.py) also checks all raw subsets of sizes 6 through 8 independently and all ten extensions of each perfect six. See [log](logs/classify.txt).

## Removing even the seven-point restriction

Allow an arbitrary real probability law $p$ on all sixteen words. Continue to require independent identically distributed draws with positive and equal masses at all nonzero gaps. Then

* The possible support sizes are exactly **6, 9, 10, 12, 13, 14, 15 and 16**.
* Every law supported on at most eight points is uniform on a perfect six. Nine points already allow a different preparation. Take one point of mass $1/3$ and all eight points of an affine hyperplane missing it, each of mass $1/12$. A nonzero within-hyperplane gap has eight ordered representations there, giving $8/144=1/18$. Every other gap uses the heavy point and one light point in either order, also giving $1/18$.
* Six and this nine-point preparation have identical **entire** single-gap histograms, collisions included. Keeping one more state statistic can matter.

Here is a direct argument and an independently replayable classification. Write $\chi_s(x)=(-1)^{s\cdot x}$ using the coordinate dual. The [IID character identity](../TwoDraws.lean) and inversion give an equivalent parametrization. All nonconstant character means have the same absolute value $t$, where $C=\sum_x p_x^2=(1+15t^2)/16<1$. For $t>0$ write their signs as $\epsilon_s$ and put

$$H_x=\sum_{s\ne0}\epsilon_s\chi_s(x),\qquad
p_x=\frac{1+tH_x}{16},\qquad m=-\min_x H_x.$$

The integers $H_x$ are odd and sum to zero. Hence $m$ is positive and odd. Feasibility is exactly $0<t\le1/m$, with $t<1$. At $t=0$ one gets the uniform law on all words. Strictly before each endpoint there is full support. A missing word requires $t=1/m$ and $m\ge3$.

At an endpoint $u_x=4mp_x=(m+H_x)/4$ is a nonnegative integer, since each difference of two $H$ values is twice a sum of eight signs. In fact $u_x\le4$ by the same observation, comparing with a zero entry. We have

$$\sum_x u_x=4m,\qquad\sum_x u_x^2=m^2+15,\qquad
\sum_x u_x u_{x+g}=m^2-1\quad(g\ne0).$$

If the support size $k$ is at most nine then $1/k\le C$ implies $m=3$. Now every two positive entries at different points satisfy $2u_xu_y\le8$. If the largest is at most two, $\sum u_x^2=24=2\sum u_x$ forces six twos. Otherwise only one entry $M$ can exceed one, and $M(M-1)=24-12=12$. This gives one four and eight ones. This proves the six-point conclusion by hand even without any prior ambient seven.

For completeness $k=11$ is impossible too. The same bound leaves $m=3,5$. The first was just exhausted. For $m=5$ the eleven positive entries satisfy $\sum_{u_x>0}(u_x-2)^2=40-80+44=4$. There are at most four odd entries. But $u$ modulo two is affine linear. Indeed its second difference in two independent directions is a signed sum of four signs, one for each character odd on both directions, hence even. For dependent directions the second difference is even as well. Therefore its number of ones is 0, 8 or 16. All entries would be even, requiring total at least 22 instead of 20.

**Finite classification.** [classify.py](classify.py) visits all $2^{15}$ signs, checks each endpoint by direct integer convolution, and groups them by the histogram of $u$ and $m$. Within each group it verifies connectivity by translations, coordinate swaps and a binary row addition. These moves are invertible affine maps, and different groups have distinct affine invariants. The [14 rows](logs/classify.txt) are thus exactly 14 affine classes of endpoints, one excluded because its collision probability is one. The excluded endpoints still give valid full-support laws on their open segments toward the uniform law. Every listed support occurs. This count is an exhaustive Python check with the stated mathematical reduction. It is separate from the Lean normal-form checks and the native table.
