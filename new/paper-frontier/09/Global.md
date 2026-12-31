# The global price and a sharp order-three cutoff

Mark any number of rows, independently permuted and padded, from the following set and its positive multiples:
$$
 \rho(3,3,1)\le (a,b,c)\le(3,3,1),\qquad \rho=1999/2000 .
$$
The inequalities are coordinatewise after sorting. Other rows pay Nguyen's R. The optimization is over symmetric, zero-padding invariant functions bounding every nonnegative permanent by a product of row prices, with the **additional ceiling** $N\le R$ everywhere. This sharpens the question in [Nguyen v1 §11 Q5](https://arxiv.org/pdf/2612.40351v1#page=19). [08](../08/Series.md) established a general limit without a dimension rate.

For reference, take a uniform order on the positive support of a probability row q. Let $B_j(q)$ be the expected log of the total mass at and after j. In nats,
$$
 \Lambda(q)=\sum_{q_j>0}q_j(B_j(q)-\log q_j),\qquad
 \log R(x)=\max_{q}\{\Lambda(q)+q\cdot\log x\}
$$
where q is supported on positive entries of x, and $R(0)=0$. Thus a mark is a row charged the proposed reduced price, and an ordinary row uses this original factor.

## Result

Write $D(h)=\max_{R(y)\le1}h\cdot y$ and
$$
 u=(a+b)c,\qquad v=a^2+b^2,\qquad
 \frac{2t^3}{(1-2t)^2(1-t)}=(u/v)^6,\qquad 0<t<1/2 .
$$
The right price for each such mark is
$$
 \boxed{P_R(a,b,c)=\sqrt{D(u,u,v)}
       =\left(\frac{v^3}{(1-2t)(1-t)}\right)^{1/6}.}
$$
All these minima hold **simultaneously**. One may keep every other row at R. An unconditional norm attaining the same minima under the ceiling also exists. At $(3,3,1)$ the price lies strictly between $4.42077862$ and $4.42077863$. The unrestricted minimum $\sqrt{19}$ and the original ceiling above $4.47285$ are distinct. For the ceiling use the inverse formula in [08](../08/Fixture.md), or a dual lower trial at $(0.461202,0.461202,0.077596)$.

**Necessity.** Place $(a,b,c)$ and $(b,a,c)$ above a unit ordinary row y. Their cofactor vector is $(u,u,v)$. The unique positive root above and the attaining y follow from [08's polar calculation](../08/Fixture.md). For $q=(t,t,1-2t)$ use $y_i=q_i\exp(-B_i(q))$. The two prices multiply to at least $D(u,u,v)$ by the ceiling, without assuming homogeneity of the competitor. This also shows the proposed price is at most R by the ordinary bound. On the normalized band every proposed price is at least $\rho P_R(3,3,1)>4.418$ by coordinatewise monotonicity of the displayed lower bound. The lower bound here uses the explicit witness value even before sufficiency is proved.

## Induction on size

Normalize the marked rows to the displayed band. The candidate is homogeneous, so this is legitimate for sufficiency. An all-ordinary square is settled by [Nguyen Prop. 1.1](https://arxiv.org/pdf/2612.40351v1#page=2). Any impossible matching has zero permanent. During the induction a row dominated by a convex mixture of legal rows of the same cost can be used for that cost by positivity and multilinearity. A truncated mark retaining at most two entries can always be treated as ordinary at cost at most $\sqrt{19}$.

First consider repeated marked triples. The [equality analysis](Equality.md) also gives an exponential bound in the number of supports occurring exactly once.

* Three marks on the same triple force the entire block. Its permanent is at most 82 by dominance by permutations of $(3,3,1)$ and [07's three-row calculation](../07/Triple.md), below $4.418^3$. Factor it off and apply induction. Four on that triple cannot be matched.
* For two on the same triple let h be their cofactor vector. By [the two-mark lemma](Pair.md), $D(h)$ is at most the product of their prices. Replace the three columns by one. Each remaining row with local part w receives the new entry $h\cdot w/D(h)$. Expansion by the owner of that column gives equality after multiplying the smaller permanent by $D(h)$. For ordinary rows use [08's grouping lemma](../08/Cuts.md). A mark touching once only shrinks, and one touching twice becomes an ordinary pair costing at most $\sqrt{19}$. A third mark on the triple was already handled.

### Eliminating a single mark with no repeated support

Choose a mark on three columns S and order them with the small weight last. Every other mark touches S at most twice. For two other rows with restrictions $x=(x_1,x_2,x_3)$ and y, define
$$
 K(x,y)=x_1 y_2+x_2 y_1+3((x_1+x_2)y_3+x_3(y_1+y_2)),
 \qquad J(h,k)=h_1k_2+h_2k_1 .
$$
K is the local permanent with the chosen mark enlarged to $(3,3,1)$. Exactly two other rows must enter S. For each unordered pair $i,j$ let $m_{ij}$ be the permanent on the exterior columns with those two rows and the chosen mark deleted. The empty permanent is one. Thus
$$
 \operatorname{per}A\le\sum_{i<j}m_{ij}K(x_i,x_j).
$$
We construct **one pair $h_i$ per row**, valid for all partners, without increasing the row's allowed exterior cost. For every pair simultaneously,
$$
 K(x_i,x_j)\le(4.41/\rho^2)J(h_i,h_j).
$$
Then the sum on the right with J is exactly the permanent with S replaced by two columns and the chosen row removed. The exterior minors have not changed. Since $4.41/\rho^2<4.418$, induction concludes. This argument charges no factor depending on the number of other rows, exterior columns, or overlapping triples.

## The transport certificate

First take the unscaled pattern $(3,3,1)$. Sort the first two entries of each local row in descending order for **the table only**. Relative to the true columns the worst pairing orders them oppositely. Thus bound K by
$$
 K^+(x,y)=x_1y_1+x_2y_2+3((x_1+x_2)y_3+x_3(y_1+y_2)).
$$
Use this bound on the sorted representatives. Sorting is not an independent physical permutation of the columns.

For an ordinary nonzero restriction divide it by its own three-entry R. The positive R ball is inside a rational polytope defined by coordinate planes and 63 upper planes. For a supplied nonzero integer vector p and $q=p/\sum p$, one upper plane has normal
$$
 n_i=10^{-9}\lfloor10^9(q_i^2(q_i+q_j)(q_i+q_k))^{1/6}\rfloor .
$$
Its upper value is one by the dual formula for $e^{B_i(q)}$. Missing letters have normal entry zero. Three of the planes are the coordinate upper bounds. The [input directions](cuts.json) were found by cutting violating vertices in a floating search. All final claims use integer arithmetic.

The [certificate](Transport.lean) contains 128 rational points, each rounded **up** after sorting to a box of mesh $10^{-7}$. Except for zero there are 69 different sorted boxes. Each box v is assigned a pair h satisfying
$$
 \|h\|_2\le1,\qquad \max v_i\le1,\qquad h_1+h_2\le g(\max v_i)
$$
with g from [Context](Context.md). To reproduce the table put $f=162(v_1+v_2)$ and $l=200v_3+31(v_1+v_2)$. Take the longer feasible multiple of $(f,l)$ along that ray with length and chord limits rounded inward as in [certify.py](certify.py). On the third axis use $(0,v_3)$. The proof only needs the listed pairs and the inequalities. For different orientations of each box use the same pair. For the origin use zero.

Here is why the points suffice, independently of trusting a hull routine. At each listed point three valid bounding planes are tight. For each of those planes a listed neighbor is strictly on its inner side and still tight on the other two. The three directions to those neighbors map under the three linear forms to a diagonal matrix with negative diagonal. They form a basis, and every feasible displacement from that point is a nonnegative combination of them. Maximize any linear functional over the finite list. At a maximizing point none of its three directions increases the functional. Hence no feasible point can exceed the finite maximum. Separation gives containment in the convex hull. The Lean theorem **Global.cover** with **Global.planes_valid** verifies precisely the incidence and plane data for this argument. The Python check separately enumerates all 45,760 triples of planes.

Represent an actual normalized local input as a convex combination of the listed points, then use the same coefficients on their assigned pairs. The norm bound and sum bound persist by convexity, the concavity of g and its monotonicity under upward rounding. [Context](Context.md) now gives the price inequality on appending **any** exterior. Rescale by the local R, or use zero for zero restriction.

### Other marked rows

The seven further representatives below use unscaled pattern weights. The entries of the new pair are in a common order for every row.

| Sorted local part | Replacement | Justification with exterior |
|---|---|---|
| $(3,3,0)$ | $(4.17,0.80)$ | With the remaining 1 the ordinary price is at most 4.41 |
| $(3,1,0)$ | $(3,1)$ | Permutation |
| $(3,0,3)$ | $(3,3)$ | Permutation |
| $(3,0,1)$ | $(2.9,1.1)$ | 95 percent unchanged, 5 percent exchanged |
| $(1,0,3)$ | $(1,3)$ | Permutation |
| $(1,0,0)$ | $(0.835,0.165)$ | Mixture of the two slots, also scaled by 3 for weight 3 |
| $(0,0,1)$ | $(0,1)$ | Unchanged, also scaled by 3 for weight 3 |

For the first entry use $q=(89608,4323,6069)/100000$. The output with exterior 1 is dominated by $4.41(q_i e^{-B_i(q)})_i$, tested by sixth powers. For a nearby mark enlarge its **input** to the base pattern on the same slots and use **$\rho$ times** the listed output pair, leaving its true exterior unchanged. Each claimed mixture dominates this new row using permutations of the actual mark, with exterior positions held fixed. The ordinary exception still costs at most 4.41. Untouched marks stay untouched.

For all $76^2$ ordered pairs of nonzero boxes and marked representatives the checked inequality is $100K^+\le441J$. The largest observed ratio is $220452633938384/49999984885653<4.41$. Bilinearity, positivity, unfolding of orientations, and interpolation give the same inequality at the unscaled pattern. Damping at most two outputs by $\rho$ proves the asserted transfer. [Global.joint, mixtures and allMinors](Transport.lean) check the finite table and natural-coefficient lifting. The real analytic and geometric arguments are written proofs.

## Consequences for the price and the dimension tail

Together these cases prove the product bound for every mixture of ordinary and band rows. The [atomic construction of 08](../08/Series.md) with **all** normalized band marks added to the R ball gives one unconditional norm attaining their minima. The atoms are uniformly bounded and all tested truncations are dominated after padding. The theorem asserts simultaneous attainment on this band only.

For $M_n$ from [08](../08/Series.md), $M_n=P_R$ for every $n\ge3$ by padding the attaining pair. This is a sharp cutoff since a three-entry row first fits in order three. In the diagonal coefficient approximation let $r=n^4$ and
$$
 E_n=\frac{\log(n(n-1)(n-2))+(n-1)\log {r+n-1\choose n-1}}r .
$$
Each finite count loss $\log D_{nkr}/(kr)$ is at most $E_n$. Hence the upper sequence divided by the exact price is between 1 and $\exp E_n$, and the lower between $\exp(-E_n)$ and 1. This is a certified $O(\log n/n^2)$ relative rate, including the dimension tail, on the stated band. The direct formula avoids evaluating the large coefficients.

For **any** triple the same proof gives a sufficient transport test. Require the fully marked and repeated-support inequalities, context-admissible replacements for every other row and a simultaneous pair bound for the actual local kernel. Pairwise optimization with different replacements for different partners is insufficient for this test. Its necessity for arbitrary triples is unknown.
