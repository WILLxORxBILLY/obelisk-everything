# Two sharp ceilings for every finite controller

## From the path to an extremal problem

Take any nonempty closed service walk in a graph satisfying the cycle criterion. Count one occurrence per event. Let the charge be $\sigma e_F$, with $\sigma=\pm1$ the outcome on the **edge** and $F$ its service label. Suppose the observer sees the departure state and $F$. The controller has at most $K$ attained states, $K\ge2$. This is a different premise from knowing just the label. If state alone fixes the sign the result is trivially zero.

By the potential theorem project the walk to heights. Holding the other coordinates fixed, each move of type $F$ lies on a unit lattice line. For multiple labels the flow on an individual line need not be stationary. In particular an oriented square can circulate. We give bounds which require **no** separate line balance.

Partition each coordinate line into contiguous runs of attained heights, of lengths $\ell\le K$. For a run index its vertices $1,\ldots,\ell$ in increasing order. A move advances by a signed unit. The following proof first treats one label. For many labels use the **scalar** potential $h=\sum_f H_f$. Every move changes $h$ by its sign. The image is a contiguous integer interval of at most $K$ points on the walk. The full observation refines $h$. Thus each scalar bound is universal, sharp already with one label. Equality for the full reading additionally requires identical conditional means above each scalar height.

For a closed scalar walk the number of up-crossings of boundary $i$ equals the number of down-crossings, say $x_i$. Write $x_0=x_K=0$, padding unvisited levels at the end, and $s=\sum x_i$. Height $i$ has stock $x_{i-1}+x_i$ and mean $a_i=(x_i-x_{i-1})/(x_i+x_{i-1})$. Every positive integral edge inventory occurs by an Euler tour, since taking $x_i$ copies in each direction gives a connected balanced directed graph. Thus positive rational proportions and their closure suffice for sharp suprema. This proof prices a constrained finite language. A particular walk still has to occur.

## Conditional entropy in bits

The exact supremum over such walks is
$$
                 C_K=\log_2(2\cos(\pi/(K+1)))<1 .
$$
Set $v_i=\sin(i\pi/(K+1))$, $v_0=v_{K+1}=0$ and $\lambda=2\cos(\pi/(K+1))$. For each available direction $\epsilon$ use the normalized comparison numbers $q_i(\epsilon)=v_{i+\epsilon}/(\lambda v_i)$. They sum to one by sine addition. These numbers are used in a proof of a bound, with no claim that service follows them. If $p$ is the actual within-record sign frequency, averaging cross entropy telescopes along the walk.
$$
                C_K-C=E\,\mathrm{KL}_2(p\Vert q_h).
$$
Indeed the log of the height ratio cancels. This proves the bound, equality and an exact stability law. Equality requires the indicated transition fractions in every used cell, thus all levels and $x_i$ proportional to $v_iv_{i+1}$. Approximation by integral flows proves sharpness.

Finite counting attains the bound exactly for $K=2,3,5$. For $K>2$ the down fraction from height two must be $1/\lambda^2$, so $\lambda^2=2+2\cos(2\pi/(K+1))$ is rational. This sum of roots of unity is an algebraic integer, hence an integer. Strict increase and the upper limit four leave just the listed sizes. Edge inventories $(1),(1,1),(1,2,2,1)$ attain them. Extra sign restrictions or separate service obligations can lower this bound. It also implies a necessary carrier size for a requested visible ambiguity $c<1$, namely $K\ge\pi/\arccos(2^{c-1})-1$, rounded upward for integer states.

## Compression residual

Normalize $\sum x_i=1$. The exact F09 ceiling is
$$
 U_K=\max_{x\ge0}\sum_{i=1}^K\frac{2x_{i-1}x_i}{x_{i-1}+x_i}
     =\min_{b_1,\ldots,b_K}\max_{i<K}\frac{(1-b_i)^2+(1+b_{i+1})^2}{2}.
$$
Zero over zero contributes zero. The last expression uses a proposed sign predictor at each height. Its mean squared loss is a convex combination of the displayed edge prices, so bounds $U$ from above. For a nonnegative inventory a maximizer exists by continuity. Every maximizer is positive. Otherwise add a small amount to a missing edge adjacent to a used one. The new one-sided derivative of the homogeneous objective is at least two, whereas renormalization costs at most one. Each summand is concave by differentiation, with equality along rays only when the ratio of its entries is fixed. This gives uniqueness on the positive simplex for $K\ge3$, and $K=2$ is immediate.

The derivative with respect to $x_i$ is precisely the edge price with $b=a$. At the maximum all prices equal $U_K$ by homogeneity. This proves the dual formula and determines the unique predictor, with $b_1=1,b_K=-1$ and
$$
 b_{i+1}=\sqrt{2U_K-(1-b_i)^2}-1.
$$
Conversely an equalizer with positive implied flux ratios gives the maximum. The exact loss from it, even for a more detailed reading $J$ including the controller state, is
$$
                 U_K-U_J=E(m_J-b_h)^2.
$$
This follows by expanding the mean squared prediction error. For $K\ge4$ the two optimizing flow profiles differ. At the entropy solution write $p_i=q_i(+)$. Since $p_i(1-p_{i+1})=\lambda^{-2}$, the residual edge price is $2[1+(p_i-p_{i+1})^2-2/\lambda^2]$. The $p_i$ strictly decrease by the sine formula. Equal prices would force an arithmetic progression from one to zero. The required product would then vary with $i$ when $K\ge4$.

[Exact enclosures](bounds.json) are in billionths. [The solver](bounds.py) uses numerical suggestions only to obtain positive integer test vectors. Ratios of the path adjacency applied to that vector enclose $\lambda$ by averaging with the positive sine eigenvector. Outward integer squaring encloses the logarithm. For $U_K$, the smallest and largest rational edge prices from a trial flow enclose the optimum by the two formulas above. The plots distinguish these bounds from attained counts. Both ceilings approach one, for example by using equal edge stocks with only the two ends pure. Neither gives exact full ambiguity with the whole finite recurrent controller exposed.
