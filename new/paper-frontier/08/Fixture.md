# A sharp mixed obstruction and a finite closure theorem

For $x=(3,3,1)$, the answer **through order four** is the sixth root
$$
 p_* = \left(\frac{18^3}{(1-2t)(1-t)}\right)^{1/6},
 \qquad 2\cdot18^6 t^3=6^6(1-2t)^2(1-t),\quad 0<t<1/2.
$$
It is forced even with two marks and arbitrarily many ordinary rows completing their common triple. The global interval is
$$
 4.42077862 < p_* < 4.42077863,\qquad
 p_*\le P_R(3,3,1)<R(3,3,1)<4.472855 .
$$
The strict improvement over R uses [07's simultaneous correction](../07/Audit.md). The [series](Series.md) gives the unrestricted-size answer. Whether that series sums to $p_*$ here is open.

## Two marks on three columns

For general x and a permutation y, set $h_i=x_j y_k+x_k y_j$ for the complementary pair j,k. The forced price is $\sqrt{D(h)}$. Given three positive $h_i$, find q on the simplex satisfying
$$
 (h_i/D)^6=q_i^2(1-q_j)(1-q_k).
$$
These equations follow from the [suffix formula](Cuts.md) since a specified letter is last with probability one third, has one specified successor with probability one sixth, and otherwise sees the whole mass or the other successor. Equivalently $q_i^2/(1-q_i)=C h_i^6$. Each q increases strictly from zero to one with C. The unit sum determines C uniquely. Zeros reduce to the pair or singleton law. The six permutations and the two fully marked cubic tests of [07](../07/Triple.md) are therefore computable without a nonconvex search.

An especially useful choice is $y=(b,a,c)$, yielding $h=(u,u,v)$ with $u=(a+b)c$ and $v=a^2+b^2$. Put $q=(t,t,1-2t)$. For $u,v>0$,
$$
 \frac{2t^3}{(1-2t)^2(1-t)}=(u/v)^6,\qquad
 D^3=\frac{v^3}{(1-2t)(1-t)}.
$$
The completor $q_j e^{-B_j(q)}$ has R-price one. For fixed positive a,b and $c\downarrow0$ the gain in squared price is
$$
 D-(v+c^2)=\left(2^{-1/3}(a+b)^2/v-1\right)c^2+O_{a,b}(c^4).
$$
Indeed $t=2^{-1/3}(u/v)^2+O((u/v)^4)$. When the coefficient is positive the cap strictly raises the price above the unrestricted one for every sufficiently small positive c. At zero both cubic candidates are strictly below $v^{3/2}$ for $a\ge b>0$ (the second is $a v$). The reverse sign only eliminates this witness near that boundary.

In the fixture the aligned small entries give $(6,6,18)$ up to rotation. Distinct small entries give $(10,12,12)$. Substitution at $t=768310981835/10^{13}$ and the next grid point gives opposite signs and the stated interval for $p_*$. The original R optimizer has the same symmetric form with parameter s satisfying $s^3(1-s)=2\cdot3^6(1-2s)^4$. Here $R^6=(1-s)^2/(1-2s)^4$. The ratio on the left after dividing by $(1-2s)^4$ is increasing, and $s<461202327834/10^{12}$. [Mixed.lean](Mixed.lean) checks the integer barriers and the cofactor algebra. The two parameters belong to different optimizations.

## Exact finite upper certificates

The remaining issue is a single marked row with two arbitrary ordinary rows in order three, and several mixed cases in order four. A search for stationary points is insufficient. We use a rational polytope circumscribing each positive R unit ball. For each nonnegative integer vector in [planes3](planes3.json) or [planes4](planes4.json), normalize to a probability q and impose
$$
 \sum_j \lfloor10^9\exp B_j(q)\rfloor u_j\le10^9.
$$
Take zero on missing coordinates. The dual proof justifies every cut. Compute each floor by powering through $n!$, multiplying the rational suffix masses over all orders, then taking an integer root. The selection of directions was heuristic. Validity is independent of their selection.

Start with the unit cube. Intersect each new halfspace and retain vertices on the allowed side. Add intersections between strictly opposite vertices sharing at least $n-1$ tight constraints. This includes every cut edge because a polytope edge is the intersection with at least $n-1$ independent active hyperplanes. Extra pairs produce harmless additional points. An interior point of a crossing segment inherits exactly the old tight constraints common to both endpoints. [hull.py](hull.py) implements homogeneous integer coordinates, cancels common divisors and uses exact signs. Round each remaining point **up** coordinatewise in units of $10^{-5}$. Since the permanent is positive multilinear, these rounded lists still give upper bounds. Repetitions can be dropped.

There are 60 and 420 rounded points respectively. Fix the first row by column symmetry. For one mark we may order the first two coordinates of one ordinary row, since the first two weights coincide and invariance of the grid under that swap is checked. The [integer maxima](hull.log) are as follows.

| Order | Marks | Restriction | Upper bound on permanent |
|---|---|---|---|
| 3 | 1 | all | 4.4121289104 |
| 3 | 2 | small entries in distinct positions | 18.99110 |
| 4 | 1 | all | 4.420233247853010 |
| 4 | 2 | distinct supports | 19.1179147528 |
| 4 | 3 | pairwise distinct supports | 83.00606 |

The [Lean grid theorem](Vertices.lean) also checks both order-three upper bounds on the rounded lists independently of the Python matrix products. All are strictly below the matching powers of $p_*$. At order four with two marks, compare $19.1179147528$ against $p_*^2$, not 19. With repeated support use [the one-vacancy reduction](Cuts.md) and the smaller tests. With only marks use [07](../07/Triple.md), where the price is $\sqrt{19}$ since $82^2<19^3$. The smaller sizes are included by zero padding and singleton completion. These cases exhaust the tests through order four. The products in the final enumeration fit signed 64-bit integers by $n!3^k(10^5)^{n-k}$ for $n=3,4$ and $k\ge1$. All earlier hull and root operations use unbounded integers.

## Adversarial tests and the native reading

For the two orders of small entries, the comparison against squared price 19 gives different outcomes even though sorted rows agree. This is the exact information retained in [Aligned.obl](Aligned.obl). Encode each slot as $00,10,01$. The two comparisons of corresponding bits determine whether the obstruction exceeds 19. Either one alone fails. The parity of both comparisons also fails. All nine ordered slot pairs occur. [Mixed.cofactorTest](Mixed.lean) relates equality of the slots to their bits and checks the two squared cofactor lengths. Those lengths alone do not evaluate D. The analytic and polyhedral certificates label the native worlds.

In [the preparation rectangle](../04/Geometry.md), use three levels on either side, scale the active square by total mass, and compare the weighted matching sum. The two marked rows have the same individual histograms. Relative placement is essential to this mixed test. Different completors can change the observed column margins. This is not an indistinguishability claim on a fixed endpoint fibre, or a statement about signed Wilson coefficients.

[attack.py](attack.py) uses a different mechanism. Given positive ordinary rows take the Gibbs marginals by differentiating subset dynamic programming. Replace each ordinary row by its inverse unit vector for that marginal. This maximizes the expected log row weight under the previous law. The Gibbs variational inequality therefore gives ascent. Boundary entries of zero assignment probability can be dropped. Floating comparisons check ascent up to tolerance, with a floor to prevent log underflow. After filtering by marked expansion, sizes three and four cover every relative placement. Sizes five through seven use sampled placements. Across [16,364 starts](attack.json) no larger example beat the best tested local witness for the eight indicated triples. Convergence to a boundary or a stationary point is possible. Only the rational bounds above certify a finite closure.
