# A. Sharp minimum for separate gates

## A1. What a setting buys

The [first cycle theorem](../CYCLES.md) uses joint bins. Here each setting is a binary function $g$ of the past $A$. A fresh copy gives the law of $(g(A),K)$, equivalently the selected prefix tails plus the known margins. Only the separate laws survive. No conjunction, adaptive keep or common trial identifier is available between settings. The present bound charges distinct installed settings. A setting may be used on replicated runs at each authorized lag $0,\ldots,H$. Charging every lag separately would be a different design problem.

Differences $X$ of feasible tables have zero row and column sums. On the union of feasible positive supports every such direction is realizable after scaling about a relative interior table. Thus extremal signed witnesses suffice. Total variation (TV) is half the absolute sum. At a single time a cut $S$ has output TV

$$D_S(X)=\sum_k\left|\sum_{i\in S}X_{ik}\right|.$$

Complements cost the same. The primary stability constant is the least $C$ such that initial table TV is at most $C$ times the **largest** output TV over all installed settings and authorized lags. Infinity means failure of identification. This measures discrepancies of exact laws. It does not include sampling error, or conditioning on arbitrary rare events. Initial TV is operationally exact for a terminal menu of all binary predicates on the pair, since the positive part attains it. Pair access for this benchmark belongs to the reference controller.

### Finite prescription for any specified support and response

Choose a basis of the zero-margin space on admitted edges, e.g. fundamental circulations. Write $T$ for the desired linear response in those coordinates and $M_i$ for a supplied snapshot, including all preceding transitions. For a full history $T$ is the inclusion. To predict a finite transcript, use its likelihood rows. For multiple targets take the largest of their bounds. For a menu $J$ of settings let $I(J)$ be the snapshots it authorizes.

The exact minimum for tolerance $C$ is the first cardinality with a menu passing the following test. Check that the joint kernel of its $M_i$ is killed by $T$. If so, quotient out that kernel by keeping independent columns of the stacked matrix. Form the polytope

$$s^\top M_i x\le1\qquad(i\in I(J),\ s\in\{-1,1\}^{\#\mathrm{outcomes}(i)}).$$

The largest $\|Tx\|_1$ over its vertices must be at most $C$. For a sum budget concatenate all outcomes before taking signs. For unrestricted finite stability only the kernel check is needed. A zero target needs zero settings.

**Proof.** Signs give precisely the absolute sum. The reduced test has no common null vector, so its unit ball is bounded by compactness of the sphere. Every point is a convex combination of vertices and the objective is convex. Every maximizing direction rescales to a feasible pair. Conversely a failed kernel check supplies an exactly invisible difference. This proves necessity, sufficiency and attainment, including arbitrary sparse graphs. [Exact solver](design.py) uses exhaustive rational elimination. Complexity can be exponential.

<!-- page -->

## A2. What unlimited settings cannot repair

Write $m$ for the number of pasts and $n$ for the number of stops. Assume complete support, positive margins and both sizes at least two. At one tick exactly $m-1$ separate settings give the minimum for *finite* distortion. Each supplies at most $n-1$ dimensions of the $(m-1)(n-1)$ unknowns, and singletons except one suffice.

With two stops every nonconstant cut up to complement is required for distortion one. Indeed $X=(x,-x)$ with $\sum x_i=0$. Its TV is $2\max_S|\sum_S x_i|$. Choose $x$ strictly positive inside any desired cut and strictly negative outside. Only that cut and its complement attain the maximum. Hence the sharp count is $2^{m-1}-1$. For $m\ge4$ the best constant after dropping just one setting is $(m-1)/(m-2)$. Uniform positive and negative masses within the omitted shores lose at least $1/(m-1)$ of the signal on every other cut. Conversely omit a singleton $i$. The average of $x_i+x_j$ over $j\ne i$ is $(m-2)x_i/(m-1)$.

**Rectangular obstruction.** For all cuts together the denominator is $2\max_{S,T}|\sum_{S\times T}X_{ik}|$, symmetric under transpose by the zero margins. Thus with $q=\min(m,n)$ the best constant is at most $q/2$ by averaging singleton errors on the smaller side. With $q=3$ this is sharp by padding the zero-sum matrix $3I-\mathbf1\mathbf1^\top$ of order three. It has TV 6 and maximum error 4. With $q\ge4$ a lower bound of 2 follows from the four columns $u,-u,v,-v$ with $u=(1,1,-1,-1)$ and $v=(1,-1,1,-1)$, padding by zeros. TV is 8 and maximum error 4. This settles $q=4$ as well. Multiple transfers in the same column can cancel, so counting separated pairs alone does not prove a general upper bound.

### An exact reduction when there are many stops

For fixed $m$, take $1\le j,s\le\lfloor m/2\rfloor$. Define $L_{sj}=E|B/j-(s-B)/(m-j)|$ with $B$ hypergeometric, sampling $s$ rows without replacement from $m$ with $j$ marked. Put $v=\min_{\pi}\max_s(L\pi)_s$ over probability vectors on $j$. Then $1/v$ bounds the unlimited-menu constant from above and is attained with sufficiently many columns.

Indeed normalize each nonzero column to unit TV. Assign its zero entries to either shore, reverse its sign if needed, and average permutations within each shore. Convexity shows that the mean loss in absolute cut signal from this equalization is nonnegative. The equalized column has values $1/j,-1/(m-j)$. Its uniform size-$s$ cut average is $L_{sj}$. Mix with weights proportional to the original column TVs. The best actual cut has at least the resulting maximum average. For equality take every size-$j$ marked set with equal weight within its orbit, using an optimizing mixture. Each orbit sums to zero and all cuts of a given size tie. For even $m$ and $j=m/2$ this construction uses **both** complements. A sufficient column count is therefore $\sum_{j=1}^{\lfloor m/2\rfloor}\binom mj$.

<!-- page -->

## A3. Four pasts, all stop counts

Order the pasts $00,01,10,11$. Cuts $U,V,Z=U\oplus V$ are the three pairs. Lowercase $a,b,c,d$ denote the four singleton cuts in order. In each zero-sum column let $x,y,z$ be the sums on $U,V,Z$. Its entries are
$$\tfrac12(-x-y-z,-x+y+z,x-y+z,x+y-z).$$
Its TV, the largest absolute cut, is
$$h(x,y,z)=\max\{\|(x,y,z)\|_\infty,(|x|+|y|+|z|)/2\}.$$

| Stops | Best constant | Fewest settings achieving it | One such menu |
|---|---:|---:|---|
| 2 | 1 | 7 | all |
| 3 | $3/2$ | 7 | all |
| at least 4 | 2 | 4 | $a,b,c,d$ |

**Proof of the counts.** For three stops omit a pair and use opposite columns on that coordinate alone, with the third zero. Singleton errors see at most half the full discrepancy. Omit singleton $a$ instead and use columns in pair coordinates $(1,1,1),(-1,0,0),(0,-1,-1)$. Their TV totals $7/2$. Every remaining error is at most 2. Permuting the pasts covers each omission.

For at least four stops all singletons achieve 2. The three pairs alone miss the target on columns $(1,1,1),(-1,0,0),(0,-1,0),(0,0,-1)$, with TV $9/2$ and errors 2. Every other triple already fails on two stops. Here are representatives up to permutation, using an entry vector opposed by its negative. The middle two rows distinguish whether the two singled-out pasts lie on one shore.

| Settings | Vector | Ratio |
|---|---|---:|
| $UVa$ | $(1,-2,-2,3)$ | 4 |
| $Uab$ | $(0,0,1,-1)$ | infinite |
| $Vab$ | $(1,-1,-2,2)$ | 3 |
| $abc$ | $(1,1,1,-3)$ | 3 |

Thus the minimum count **falls** from seven to four when the optimum itself worsens. Counting settings without stating the target precision can conceal the loss.

### Every static budget

In fact the entire optimal frontier is as follows. Fewer than three settings always fail.

| Stops | Three settings | Four through six | Seven |
|---:|---:|---:|---:|
| 2 | $3/2$ | $3/2$ | 1 |
| 3 | $7/4$ | $7/4$ | $3/2$ |
| 4 | $9/4$ | 2 | 2 |
| 5 | $5/2$ | 2 | 2 |
| 6 or more | 3 | 2 | 2 |

**Proof.** For $UVZ$ normalize the maximum error to 1. Each pair-coordinate row across stops is independently zero-sum with absolute sum at most 1. It is a convex combination of half differences of unit vectors by matching its positive and negative masses, using opposite pairs for any slack. The convex TV attains its maximum at a triple of such transfers. Draw one edge per transfer on the stops, allowing repetition. At a stop of positive degree $j$ the column contributes $\max(1/2,j/4)$ by the formula for $h$. Summing gives $3/2$ plus one quarter of the number of degree-one stops. Six endpoints, degree at most three, give maxima $0,1,3,4,6$ for the five rows. Attain them by three parallel edges, a doubled edge with a pendant edge, a three-star, a two-edge path plus an isolated edge, and three disjoint edges respectively. Every other triple costs at least 3 by the witnesses above. For three stops the omitted-cut witnesses force at least $7/4$ until all seven are available. The remaining entries follow from A2 and the singleton construction.

<!-- page -->

## A4. Dynamic design theorem

Now use two stops and four pasts. After each tick replace $(u,v)$ by $(v,u\oplus v)$. Independently, keep $K$ with probability $\rho$ and otherwise refresh it fairly. No pulse or selection is made in this calibration panel. Each initial column difference $x$ becomes $\rho^t$ times its permuted copy. In pullback order the seven cuts have orbits $(U,V,Z),(b,c,d),(a)$. Thus a reading at lag $t$ costs the corresponding initial absolute cut times $2\rho^t$. Later than lag 2 never improves a maximum norm.

**Theorem.** Put $r=1/\rho$ if $\rho>0$, and allow an entry involving $r^j$ only when $\rho>0$ and $H\ge j$. Remove unavailable terms, taking an empty choice as infinite. The optimal maximum-error constants with $b$ installed settings are as follows. The answer for a requested bound is the first row meeting it.

| $b$ | Best constant | Attaining choices |
|---:|---|---|
| 1 | $\max(r^2,(1+r+r^2)/2)$ | $U$ |
| 2 | $\max(r,1+r/2)$ | $UV$ |
| 3, 4 | $\min(3/2,r^2)$ | $UVZ$ or $Uab$ |
| 5, 6 | $\min(3/2,r)$ | $UVZ$ or $UVabc$ |
| 7 | $1$ | all |

The first two rows require lags 2 and 1 respectively. Supersets may fill unused slots. For the first row one pair gate gives the box of pair-coordinate radii $(1,r,r^2)$. Maximizing $h$ proves the formula. One moving singleton gives three independently bounded singleton values. Choosing them all positive makes the remaining singleton attain $1+r+r^2$, also the upper bound. The fixed singleton alone fails.

With two pairs the radii are $(1,1,r)$ up to permutation. For any two gates a nonzero direction is absent at tick zero, giving a lower bound $r$ by contraction. When $1\le r\le2$ choose a pair absent at zero and a singleton absent throughout. Such a singleton exists because the two orbits of singletons are fixed and moving, **except** when the menu uses both kinds. In that exception no pair is ever measured and a pure pair direction gives at least 2. Otherwise use pair magnitudes $(r,1,1)$, the first on the missing pair, with signs aligned at the absent singleton. Every other singleton is at most $r/2$ in magnitude. Every measured cut after attenuation costs at most 1 in these units, yet $h=1+r/2$.

For any bound $C<3/2$ each cut must be seen with weight at least $1/C$. A pure pair isolates its pair to within a factor $1/2$. A singleton with entries $(3,-1,-1,-1)$ isolates itself to within $2/3$. This necessary cover is sufficient by the cut formula. In the two cycles of length three plus one fixed point, allowing zero, one or two lags of sufficient weight requires respectively seven, five or three settings. The instantaneous triple $UVZ$ always achieves $3/2$. This proves every row.
