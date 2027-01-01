# 125 · The exact price of access to the five missing axes

[Selected-square duality at 4a19003d](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4a19003d204fd74139ce31b0fbce31a70ff7b97e/new/joint-acquisition-frontier/SELECTED-SQUARE-DUALITY-20270101.md) · [Conditional radius law, 24](../../joint/mark/README.md) · [Native session, 123](../native/README.md) · [Contact price, 124](../coherent/README.md)

**Result.** The selected square has two distinct ways of realizing the ten-word value in the supplied geometry. At fixed word radius the only possible total masses on its missing profiles are **one fifth or one**. Every intermediate mass costs strictly more. We give the exact curve for arbitrary weights and signs, and a second exact curve for uniform participation within each class with arbitrary correlated radii and signs. The latter contract only attains the crossing price at mass one. No primitive selects either contract.

## 1. The map and the missing resource

The peer synthesis appeared after 124. We reran its [source](source.sha256) and checked the actual rank-eight comparisons directly. Four parent profiles $3,35,4,68$ span a nondegenerate four-space. The ten-element positive closure S consists of these four and their six pair sums. The other five nonzero profiles are $H=\{36,67,96,99,100\}$. Their pair sums label S bijectively. All five H members hit each other, two S members hit precisely on a shared endpoint and H hits S by incidence. Thus taking a positive sum within S stays in S. A single accessible H grade together with S would suffice algebraically to reach every H by an incident edge. This is the exact minimum extra grade under positive closure. It says nothing about obtaining a resident with that grade.

Represent H by the five edges from an additional vertex 0 to the five named vertices, and S by the ten ordinary edges between them. Adjacency now means a shared vertex in $K_6$. This gives a single simultaneous Pauli chart by the nondegenerate signed comparison algebra of 124, using Hermitian involutions for the grades. Phase choices are absorbed in signs. The chart is a supplied valuation of the four-space only. [Selected.obl](Selected.obl) tests all 225 entries against incidence and the [driver](native.py) reverses all fifteen judgments individually. The actual rank-eight square $7,39,103,71,7$ uses four members of S. A comparison table provides no source-bound lift.

## 2. Arbitrary weights, fixed word spectrum

Fix squared radius two, physical trace one, $0\le\beta=4\kappa/(1+4\kappa)<1/2$ and **only** the total mass t on H. Put $z=1-t$, $b=5-2\beta$. Take independent draws from one law. At the optimum signs are fair on every occupied grade. In scaled units the exact minimum is $\beta+F$, where
$$
 F=\begin{cases}
 z^2+4t^2 & 16t\le3bz,\\
 z^2+4t^2-\dfrac{(3bz/2-8t)^2}{4(8-3b^2/16)} & 3bz/16\le t\le8z/b,\\
 4z^2+2t^2 & 8z/b\le t\le bz/2,\\
 4z^2+2t^2-3(4t-2bz)^2/40 & 2t\ge bz .
 \end{cases}
$$
At the conjectured lower crossing these three switches are $177/377,100/159,59/84$. The two equality cases at the W price correspond to the exact stars in 124. In particular for $0\le t\le1/5$ the loss relative to W is exactly $5(t-1/5)^2$.

**Proof and complete equality cases.** Formula 24 removes a nonnegative sign square with equality just for sign balance. After subtracting $\beta$, the cost matrix has diagonal 4, disjoint cost b and hit cost zero. A minimizer exists on the finite simplex. If two occupied S edges were disjoint, shifting mass between them would have strictly negative quadratic coefficient $8-2b$. Thus the S support is a star or triangle. A triangle cannot minimize for $z>0$.

For fixed S weights let $d_i$ be their incident masses at the five vertices. The H problem minimizes $4\sum h_i^2+2b\sum h_i(z-d_i)$ at total t. Hence $h_i=(b d_i/4+\gamma)_+$ with common $\gamma$. In a triangle any two occupied triangle vertices would let us vary two triangle edges with opposite increments and the corresponding H masses with the same increments. Choose edges meeting the third vertex. This preserves both totals, with quadratic coefficient $16-4b<0$. If t is positive, therefore only one triangle vertex can have H mass and neither external vertex can have positive mass. Moving to a star centered on that occupied vertex strictly improves the cross term. At zero t a four-edge star has lower diagonal cost than a triangle. This excludes all triangles. The same negative direction at two different occupied star leaves excludes H mass on both.

If at least two S edges are positive and $t>0$, the center is occupied, at most one occupied leaf has H mass, and no unused vertex can have H mass by the threshold formula. If only one S edge is positive, its two endpoints have equal H mass and the three remaining vertices have equal H mass. The cases $t=0,1$ follow by pure diagonal minimization within a maximum clique.

Consequently it suffices to minimize two explicit families, each wholly feasible. For a star place H masses $t-y,y$ at the center and a marked leaf. Put w on their S edge and $(z-w)/3$ on each other spoke. Equalizing the others is necessary by the diagonal term. The cost is
$$
 4[w^2+(z-w)^2/3+(t-y)^2+y^2]+2by(z-w).
$$
At fixed y in $[0,t]$ take $w=\min(z,z/4+3by/16)$. Before saturation the cost is $z^2+4t^2+(3bz/2-8t)y+(8-3b^2/16)y^2$. Afterwards it is $4z^2+2t^2+8(y-t/2)^2$. These strictly convex pieces agree in value and slope at $y=4z/b$. The first minimizer is zero until $16t=3bz$, then $(8t-3bz/2)/(16-3b^2/8)$ until $bt=8z$, then $t/2$. The first two switches are ordered since $3b^2<128$.

For a single edge put H mass o on each outside vertex and $(t-3o)/2$ on each endpoint. Completing the square gives $o=(t-bz/2)_+/5$. Until that becomes positive this family is contained at its minimum in the star family. Afterwards it strictly improves the saturated star minimum, since $8/b<b/2$. These minimizers, up to relabeling and omission of zero weights, give all equalities. By 24 a global W price requires five equal axes in a star. Its center is either 0 (mass one) or one of the other vertices (mass one fifth). They have identical geometry up to basis and different access to H.

## 3. Uniform classes, free radii

Now impose unsigned masses $t/5$ per H and $z/10$ per S, freely choosing signs and all joint conditional squared radii $1+x\ge1$. At $\beta=7/50$ the exact answer is
$$
 P+\min\{0,t(6z/5-13t/50)\},\qquad
 P=1+(1+2\lambda^2)/15+4(1-\beta)(1-\lambda^2)/5,\quad
 \lambda=(3t-1)/2 .
$$
For $t\ge1/3$ this is 24. Below that range the hit mass seen from an S site is $3z/5+2t/5$ and from H is $2z/5+4t/5$. Both are at most $3/5$. Relative to all projections, after sign averaging the change is at least
$$
 \beta(E x)^2+ E[(2-3d_i)x]
$$
where $d_i$ here denotes the full conditional hit mass. Indeed the diagonal and disjoint increases are $x+y$, and each hit saves at most $\min(1,xy)\le(x+y)/2$. Thus only projections minimize here. Counting disjoint pairs gives P for the full range. At $t=60/73$ the projection and the hybrid with $x=1$ on H alone tie. Above it only the hybrid wins. Signs are fair throughout. In particular the uniform S census costs $202/125$ while reweighting S freely gives $57/50$ even with arbitrary radii by the clique proof of 124.

**Participation is a different observable.** Under this same uniform input the ordered hit fraction is $Q=3z^2/5+4t/5$. The normalized positive-output fraction in H, if that normalization is chosen, is $4tz/(5Q)$. Its derivative at zero is $4/3$. The minimized price in this uniform contract has derivative $104/125>0$ there, while the free-weight fixed-spectrum minimum has derivative $-2$. An initial increase in normalized H production therefore gives no law of price descent. Nor does either sign of the price derivative imply occurrence or an empirical weighting. The peer's deterministic participation hypotheses must be supplied separately.

[Ordered pair evaluation](check.py) · [Independent quadratics](replay.py) · [206 exact rows](frontier.csv) · [Lean](Branches.lean) · [Native output](native.log)
