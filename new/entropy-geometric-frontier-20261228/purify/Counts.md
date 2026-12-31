# At the crossing the sharp real bound is a strict supremum of counts

[Exact replay](counts.py) · [Rational certificates](counts.json) · [Output](counts.log)

## 1. Which quantities must be rational?

Normalize a finite nonzero net-count table by its squared length and a finite pool by its whole. Every projected squared-overlap fraction and every signed-permutation expectation is rational. A single two-by-two integer table cannot even have old axial mean $6/7$ and zero transverse mean. Its normalized double determinant would have square $13/49$, impossible for a rational number. Three partner cases suffice for this old two-row state. Use rows $(3,2,0)$ and $(0,0,1)$. This is the least number for a single integer table since a one-column state is on the circle.

For the transverse crossing put $p=13/14$, $q=1/14$, $v=4/147$. The exact leak $x_*=(1-\sqrt{5/21})/112$ is irrational. With the calibrated axial sectors, their intensities are rational for any finite net-count pool. Equality at the transverse ceiling requires exactly this leak. Independently the [product formula](Drift.md) gives
$$
 f_\perp=p^2+q^2+\frac{\sqrt{13}}{14}\sqrt{5/21}
              -(1-\sqrt{13}/7)\frac{1-\sqrt{5/21}}{112}.
$$
This is irrational since $1,\sqrt{13},\sqrt{105},\sqrt{1365}$ are independent over the rationals by the two independent square classes. The free bound is irrational too. Increasing the finite number of input histories never gives exact saturation under this reading. A single real transverse coordinate of magnitude $\sqrt{4/147}$ would already be irrational. To avoid making the question vacuous we realize **exactly** the five-axis inputs, with three equally sized rational transverse coordinates.

## 2. A family of literal signed count pools

Use [Claude's five real axes](../sync/lean/Lean.md) on three wires
$$
 XII,\ ZII,\ JIJ,\ JJX,\ JJZ .
$$
Here juxtaposition denotes tensor product. Use $ZII$ as axis. Let $U$ be the sum of the first, third and fourth questions. It has upper right block $D$, lower left $D^T$, and zeros elsewhere, with $DD^T=3I_4$. Set $V=3I_4+2(J\otimes I_2)$, so $VV^T=13I_4$. Use $\operatorname{diag}(V,I_4)/\sqrt{56}$ as old table. Its system and reference Gram matrices are both $\operatorname{diag}(13I_4,I_4)/56$.

Choose rational $x$ just above $x_*$. A conditional branch is a pool of the following tables for a fixed sign $\eta=\pm1$,
$$
 \frac12\begin{pmatrix}
 aV&\eta bD\\
 \eta cD^TV & dI_4
 \end{pmatrix}.
$$
Denote the sum of the outer products of their coefficient columns $(a,b,c,d)$ by $M$. Require
$$
 \begin{gathered}
 (M_{aa},M_{bb},M_{cc},M_{dd})=((p-x)/13,\ x/3,\ x/39,\ q-x),\\
                  13M_{ac}+M_{bd}=1/21 .
 \end{gathered}
$$
Multiplication gives the old system matrix plus $\eta U/84$. Thus the three new expectations are each $\eta\,2/21$, giving gain exactly $4/147$. The old axial expectation remains $6/7$. Pool both signs equally. The off-diagonal blocks cancel and **both complete marginals** are restored. The return is $p^2+q^2-x+(13/7)M_{ad}$.

Specify the three remaining edge values on $ca,ad,db$ below their positive Cauchy bounds. The sum of the upper contributions to $13M_{ac}+M_{bd}$ is
$$
           \sqrt{x/3}\,(\sqrt{p-x}+\sqrt{q-x}).
$$
It equals $1/21$ at $x_*$ and strictly exceeds this just to the right, by the computation in [Drift](Drift.md). Therefore rational positive choices exist solving the exact linear equation. Take $M_{ad}$ arbitrarily close from below to $\sqrt{M_{aa}M_{dd}}$. Complete the tree along paths by multiplying the edge entries and dividing by the intervening diagonal entries. This is positive definite. Starting at a root, each new coordinate has the prescribed multiple of its parent's vector and a fresh perpendicular vector of positive squared length. The stated completion is exactly their Gram matrix.

Rational positive matrices are finite sums of rational outer products by rational elimination and splitting each positive rational pivot $m/n$ into $mn$ squares of $1/n$. Clear a common denominator for both sign lists to obtain literal net counts, normalized only once. The limit gives exactly $f_\perp$. The [replay](counts.log) checks 25 strictly feasible matrices by exact elimination, reconstructs the observed five means, both entire marginals and the return. It stores the small coefficient matrices rather than expanding an enormous number of repeated histories. This is a constructive existence result with no efficiency claim.

Because the old table is invertible the reconstructed blocks are local linear maps by the [reference theorem](Tables.md). This proves feasibility for the specified table calculus and gives a mathematical isometry. Permission to synthesize every such map with a fixed set of installed physical actors would be a stronger execution claim. No identification of these inputs with the original 4,382 occurrence words was used.
