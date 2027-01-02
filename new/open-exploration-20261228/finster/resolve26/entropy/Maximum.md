# 166 supplement · Exactly where the highest action slope stops

Use [§2](README.md#2-the-maximum-and-its-lost-information). The selectors maximizing D have exactly the collision interval $[1/80,1/16]$. At the right endpoint they are precisely integral triangle decompositions off a transversal $K_5$ plus weight $1/3$ on each of its ten triangles, in edge-load units. In particular the high horizontal line in the chart ends sharply.

**Proof.** Put $w=40q/3$, so each graph edge has load one, total triangle weight is $40/3$, and the desired bound is $\sum w^2\le100/9$. Triangles heavier than $1/2$ are edge disjoint. Let m be their number and $\Delta=\sum_{heavy}(1-w)$. Remove all their edges. The residual graph R is simple with even degrees and $40-3m$ edges. Hence $m\le12$, since a single edge is impossible. Light triangles carry total weight $40/3-m+\Delta$.

If $m\le9$ or $m\ge10$ and $\Delta\ge(m-9)/2$, the sorted weights are majorized by nine ones, eight halves, one third and zeros. Indeed the first nine partial sums are trivial. From the tenth through the m-th the sum up to k is bounded by $m-\Delta-(m-k)/2\le9+(k-9)/2$. Thereafter each increment is at most a half and the total sum is fixed. This gives the squared sum bound by strict convexity. Equality would force precisely the indicated multiset, impossible because a lone third cannot complete its edges with halves.

For $m=12$, R is a four-cycle. Every light triangle meets at most two residual edges. At most one unit of weight meets two since these triangles need a diagonal and each diagonal carries less than half in lights (or is missing from the ambient graph). Thus light weight is at least three, giving $\Delta\ge5/3$.

For $m=11$ let $n_j$ count light **weight** on triangles with j edges in R. To obtain $\Delta\ge1$ it suffices to prove $7=3n_3+2n_2+n_1\le2\sum n_j+1/3$.

* If R has no triangle this holds directly.
* With a triangle, removing its three edges leaves a four-cycle. If it shares at most one vertex with that cycle, this is the sole triangle, so $n_3\le1/2$. Label the cycle c,a,b,d in cyclic order with c the possible common vertex. The two edges ab,bd require weight two counting multiplicity. Triangles with two residual edges can supply at most $3/2$ of this, because triangles using the diagonal ad can supply at most twice a half and those using bc at most a half. Hence $n_1\ge1/2$.
* Otherwise exactly two opposite cycle vertices belong to the triangle. R consists of a central edge and three common neighbors of its ends, all joined to both ends. Thus $n_3\le1$ by the central edge. A triangle meeting exactly two edges requires one of three neighbor pairs as a nonresidual edge, giving $n_2\le3/2$. Therefore $n_1\ge1$.

For $m=10$ it remains to handle $\Delta<1/2$. A vertex of R of degree two would require at least one unit of light weight on incident nonresidual edges. Indeed the unique possible triangle meeting both residual edges has weight at most a half, and every remaining incident residual load requires a nonresidual edge at this vertex. The available load there is at most $2\Delta<1$. Thus positive degrees are at least four and R with ten edges must be a transversal $K_5$.

Let y record the ten residual edge loads supplied by lights outside that clique and put $b=\sum y$. Such a triangle uses at most one clique edge and therefore at least two nonresidual edges. Hence $2b\le3\Delta$. The total outside light weight is $\Delta+b/3\le3\Delta/2$. Its squared contribution is at most $3\Delta/4$.

Index clique triangles by their complementary pair. Their edge matrix A is disjointness of two-subsets of five. Counting gives $A^2=2I-A+J$ with J all ones, so $A^{-1}=(A+I-J/3)/2$. Each inverse column has sum $1/3$ and squared norm $11/18$. Clique weights are $\mathbf1/3-A^{-1}y$. By the triangle inequality their squared sum is at most
$$
 10/9-2b/9+11b^2/18\le10/9+11\Delta^2/8 .
$$
Adding the heavy contribution at most $10-2\Delta+\Delta^2$ and the outside lights gives
$$
 \sum w^2\le100/9-5\Delta/4+19\Delta^2/8 .
$$
This is strict below the target for $0<\Delta<1/2$. At zero all heavies are integral and the clique weights are forced. The construction and interpolation of §2 prove attainability of the whole interval.

[Exact controls](maximum.py) check all ambient triples for the four square cases, the inverse matrix and the rational constants. Replay with `python3 -B maximum.py | cmp - maximum.log`. Classification and counting are written proofs.
