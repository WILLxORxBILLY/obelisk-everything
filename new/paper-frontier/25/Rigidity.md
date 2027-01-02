# Symmetric minimax with a priced record

## Two weighted designs are necessary and sufficient

Take the **canonical simplex input** of 256 labels. For $k=1,\ldots,255$ let $M_k$ be the least support size of a nonnegative weighted 2-design with $k$-element blocks, normalized to have point sums one. At size one this just means all singletons. We count the full classical report before the question. The minimum report cardinality at the optimal error is exactly
$$
 \begin{cases}
 M_d+M_{d+1} & 1\le d<255,\\
 1 & d\ge255 .
 \end{cases}
$$
We do not solve all these finite design minima. In particular this is an exact reduction of an instrument optimization allowing continuous outcomes to a discrete design problem with linear feasibility on any prescribed support. The restriction to the simplex enters the necessity proof below where the input Gram matrix is used. The unrestricted error law needs only the zero-sum condition for its lower bound.

The endpoint $d=1$ was proved in [Design](Design.md). For $2\le d<255$, take equality in [the spectral bound](Memory.md#the-spectral-bound). Since both types of errors have positive coefficients, every individual error constraint is tight, including each ordered pair. In every nonzero refined branch the supporting functional is maximal. Optimize the binary effects by taking their positive spectral parts in the sense of projection onto positive eigenspaces of $x_i x_i^*-LbXX^*$. These maximize the same sum, hence also give equality in that branch.

Let $y$ be the unit direction of the vector of responses $u_i^* x_i$ on the active tests, where $u_i$ spans the positive eigenspace. Every such response is nonzero. There is at least one since $LaN>0$. Equality in the operator norm implies $y$ is a maximizing Gram eigenvector. It also gives $X$ up to common scaling by applying the weighted adjoint to $y$. Explicitly,
$$X\ \propto\ (aI+bUU^*)^{-1} U\,\operatorname{diag}(y) J P,$$
with $J$ the selector for active columns. Every spectral weight $w_j$ is positive. The concavity argument in Memory is now strict between endpoints. Indeed the two affine factors under the radical have different roots and the multiplier is positive for $d>1$. Therefore $z$ equals one of its endpoints.

* At $z=1/(d+1)$ the [same projection and equality argument](Design.md#no-missed-detections-give-exactly-weighted-designs) applies after adjusting test vector phases so $y$ is positive. It used no assumption about $X$ beyond spectral equality at this endpoint. There are $d+1$ tests with simplex Gram, and the adjoint formula gives exactly instrument I on that subset.
* At zero, $W$ is nonsingular and there are at most $d$ active tests. Equality in Cauchy gives the low eigenvalue $k_0/u$ on weight $1/d$ and high eigenvalue $1/u$ elsewhere, where $k_0=\sqrt{1-d/h}$. These follow by proportionality to $\sqrt{h-d},\sqrt h$ and mean one. Equality in cumulative packing puts all the $p_j$ mass in the low space. Its codimension is at least $d-1$ by the projection bound. Hence there are exactly $d$ tests and the low space is a line. Unit diagonal forces $|y_i|=1/\sqrt d$. Choosing phases gives the tilted Gram and exactly instrument II.

## Identifying the two pair measures

Both forms span the full register. There can be no tie in the spectral test. A zero eigenvector of $x_i x_i^*-LbXX^*$ must have nonzero overlap with $x_i$ and can only occur when there is no positive eigenvalue, by strict negativity on $x_i^\perp$. Adding this projector to the optimum would increase the active count by one. This would require a tilted branch to become a simplex branch, impossible since the former has all $h$ columns nonzero and the latter only $d+1<h$. Therefore the effects are uniquely determined. Each classical report has one type and one active set, even when several Kraus indices were merged.

Assign weight one to the unit-column version of I and to the displayed unnormalized matrix $X$ in Memory for II, using squared scale factors for other branches. For each label $i$ the true response on question $i$ and the total acceptance on that question summed over all inputs are fixed. In each family these two quantities are proportional to the weighted incidence of $i$, with ratios $T/A$ different between families. Indeed $T/A=(1/L-aN/A)/b$, and only I has $A=N$. Thus the point sums in each family are constant. Both are positive since neither family alone equalizes the errors. For II the inequality $n>f$ is strict by the proof in Memory.

For each pair $i\ne j$, the false alarm and the input Gram entry are constant. After subtracting terms determined by total and point masses, the coefficients of the two weighted pair incidences are
$$
 \begin{array}{c|cc}
 &\mathrm{I}&\mathrm{II}\\ \hline
 \text{Gram}&-1/d&G\\
 \text{false alarm}&1/d^2&F
 \end{array}
$$
where $K_0=w_0 u/k_0$, $K_1=w_1 u$ with $w_0,w_1$ the tilted Gram eigenvalues in Memory, and
$$
 G=\frac{u^2}{d^2}\left(\frac{w_0}{k_0^2}-w_1\right),\qquad
 F=\frac{[(K_0-K_1)/d-K_0/h]^2-(K_0/h)^2}{d}.
$$
Indeed the outer $P$ factors in $X^*X$ only change constant and point terms off diagonal. For a named active test the two possible off-diagonal amplitudes are the two quantities squared in $F$, divided by $\sqrt d$.

[Exact interval evaluation](rigidity.py) gives $|G+dF|>2\cdot10^{-8}$ at all 253 tested integer dimensions, using outward rational intervals for both radicals. The sign changes, so a guessed universal sign would be unsafe. The two rows therefore force constant weighted pair sums separately. Normalizing each family gives the lower bound. Conversely, averaging either template over its weighted design gives exactly its permutation average for all Gram entries and ordered errors, since these depend only on membership of the indicated one or two labels. Mix as in Memory. This proves the result.

## Two exact endpoints with equal report size

Complementing blocks preserves constant point and pair sums and, after rescaling, gives $M_k=M_{256-k}$. A size-two design uses every pair, and a singleton design every point. Thus **both $d=1$ and $d=254$ require exactly 32,896 classical reports** on the simplex at their respective optimal errors, while $d=255$ needs only one. At all intermediate dimensions the weighted incidence Gram is positive definite, having diagonal one and constant off-diagonal $(k-1)/255<1$. Hence each family alone needs at least 256 reports. These are exact-optimum prices. A tiny permitted excess error could change them substantially.
