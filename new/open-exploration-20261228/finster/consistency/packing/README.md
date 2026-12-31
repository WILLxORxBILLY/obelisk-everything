# 74 · Seven separated directions are necessary even with small splitting

[Symmetric square, 42](../../triple/caps/README.md) · [Actual contact cost and Gram obstruction, 68](../extension/README.md) · [Rooted row condition, 19](../../support/rank/README.md) · [Balanced pair identity](../../support/codes/README.md) · [Lean](Packing.lean) · [Log](lean.log)

Use the same positive-trace shape law as in 68 at $\kappa=7/172$. Two directions are **separated** if their oriented simple-bivector cosine is strictly below $.996$. The packing number counts mutually separated directions. All assertions permit arbitrary radii, weights and dependence within one draw.

1. If $\max(p,q)\le(1+R)/16$ for the two absolute splittings and the packing number is at most six, then $L\ge .981$. Even if **only 98 percent** of the normalized mass obeys this joint restriction, with the rest completely arbitrary, $L\ge .981(.98)^2>.94$.
2. In particular this excludes the two thickened angle bands of 68 for every $\ell\in[.08,.112]$, allowing also the entire near-diagonal region $m\ge.996$. Indeed if every pair of the retained mass is near-diagonal or in one of the two good bands almost surely, then by the six-clique obstruction of 68 there cannot be six separated points in an iid finite sample. This works in six ambient dimensions without a common star. No lower bound on the first radial moment is needed.
3. In the balanced case $p=q=0$, packing number at most nine implies $L\ge .95$. Thus **ten** is the sharp minimum number of separated directions at the W price, attained by W. It is stronger than a count of atoms since a single direction can carry infinitely many radii. It does not rigidify all populations with packing number ten.

## Proof

It suffices to prove each floor on finite configurations. Restrict a law to bounded radii and renormalize. Sample n times and form the empirical probability, retaining every pairwise condition almost surely. Its expected price is $(1-1/n)L+E C(X,X)/n$ in that restriction. Take n to infinity and exhaust the law by bounded restrictions. To allow any discarded mass multiply the conditional lower bound by squared retained probability using $C\ge0$.

On a finite configuration minimize over weights and keep the active support. Denote this minimum c and the minimizing law by μ. The price against μ of each active vertex equals c by mass transfer. Write $A=E R^2$ and $a=R^2+(p^2+q^2)/2$. The symmetric-square inequality of 42 with unit test, dropping only its nonnegative diagonal correction, gives
$$
 c\ge \frac{(10+2E a)^2}{120}
 -\frac{52}{75}\left[(E(R^2-1+pq))^2+(E((R-1)p+(R+1)q))^2\right]. \tag{1}
$$
Indeed the determinant terms cancel. The ten-dimensional trace of $\operatorname{Sym}^2 X$ is $10+2a$, so Cauchy gives the stated first term. The negative terms are squares of means with both factors from the same population.

For case 1 the two means are bounded by $65A/64-1$ and $A/4$, since $R\ge1$. Thus (1) bounds c below by a concave quadratic of A. At $1,1.73$ it equals respectively $1.1564973958\ldots$ and $251577401/256000000$, both above $.981$. If $c\le.981$ we must have $A>1.73$.

Now take a point of **largest remaining R** and delete it and all its remaining neighbors of cosine at least $.996$. Repeat. The chosen points are separated. For every deleted point of radius T, including the chosen point, the cost against that center is at least $3.42 RT\ge3.42 T^2$ by 68 §5. The row c against the original active law therefore pays at least 3.42 times the unnormalized second moment of that batch. There are at most six batches. Thus $6c\ge3.42A>3.42(1.73)$, a contradiction. Using separate radii for each edge would destroy this deletion argument.

In case 3 suppose $c\le.95$. Equation (1) now has the subtraction $(52/75)(A-1)^2$. The concave lower bound exceeds $.95$ from 1 through $1.98$ by checking endpoints. Thus $U=A-1>.98$. In every row subtract the pointwise determinant floor $.14(R^2-1)(T^2-1)$. The residual is nonnegative, and its row sum $c-.14(R^2-1)U$ implies $R^2<8$. The balanced hinge identity, dropping clipping and using the mean of the two squared cosines $m^2+d^2\ge m^2$, bounds this residual below by
$$
 R^2+T^2+2RTm-R^2T^2(1-m^2)\ge
 RT[4-2(1-m)(1+RT)]\ge3.928 RT
$$
on the deleted batch. Each center dominates every radius in its batch. Divide its payment by $c-.14(R^2-1)U$, positive due to the self term. Summing and using convexity of the increasing function $x/(c-.14(x-1)U)$ gives
$$
 9\ge E\frac{3.928 R^2}{c-.14(R^2-1)U}
 \ge\frac{3.928 A}{c-.14 U^2}.
$$
This is impossible at $A>1.98,c\le.95$. W has all ten directions separated. This proves the claims.

These are sufficient exclusions for the actual price. A population can have more separated directions or more heavily split mass. The unrestricted sign remains open.
