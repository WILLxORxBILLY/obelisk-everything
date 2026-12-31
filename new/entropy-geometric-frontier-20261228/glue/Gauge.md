# What pair areas identify

[Report 28](README.md) · [Formal proof and disconnected cases](lean/Lean.md) · [Numerical controls](gauge.py) · [Returns on actual contacts](Peers.md)

## 1. An exact calibration theorem

The signed multiplication $T$ at the chosen delay and conditioning $P$ give defect $PT(I-P)TP$ acting by $1-m^2$ on a record cell of bias $m$. In a three-output record only the mixed cell contributes. If it contains positive mass $p$ and negative mass $q$, the folded area is
$$
 \mathcal A=\pi (p+q)(1-((p-q)/(p+q))^2)
           =\pi H(p,q),\qquad 4\pi/\mathcal A=1/p+1/q .
$$
The section is the [December 21 disk](../history/README.md). Its Euclidean area concerns the expectation of the defect. The geometric equality does not select the law taking that expectation.

Use a fixed family of positive and negative events, with positive mass on a common law. Only authorized opposites are paired. To invert arbitrary supplied numbers on a connected bipartite graph, set a positive root reciprocal to a variable and propagate by subtracting the current reciprocal from each edge reading. Require alternating sums zero around fundamental cycles and a nonempty open interval of root values making every reciprocal positive. These are necessary and sufficient before mass constraints. The remaining changes of reciprocals are $+t$ on one side and $-t$ on the other. With multiple components take one parameter per component, including isolates. For overlapping events impose the incidence equations too.

A known total over any nonempty subset of either side fixes the parameter by strict monotonicity, if consistent. In particular signed depth gives the positive total $(1+d)/2$ for a partition. Another way is to pool two positives of the same component against one negative there. The resulting reciprocal change would have to be the sum-law change for the two positives together. If $u,v$ replace $x,y$, subtraction gives $t(xv+yu)=0$. Hence zero shift. [Lean](lean/Lean.md) checks both anchors.

Normalization alone on a nontrivial connected partition usually leaves two roots. Total mass is strictly convex in $t$, diverges at both ends, and has derivative $\sum q_j^2-\sum p_i^2$ at the candidate. Only at zero derivative is there a unique root. It is then singular. The [disconnected classification](lean/Lean.md) gives the full result with both totals. In particular several components with edges still give global uniqueness precisely when the ratios of the two sums of squares agree component by component, unless an isolated vertex supplies a different constraint. Two edge components with unequal ratios give exactly two solutions.

**Sharp single-delay counts.** The original 302 signed atoms at a delay are 269 pure plus, 17 pure minus and eight half-addresses on each side. Treat their masses as free, with both side totals known. Among graphs meeting every atom, 301 edges suffice for uniform identification over all such laws by a tree, and are necessary since a disconnected graph can have unequal ratios. At the counted law alone the sharp minimum is **299**, singular. In half units the squared totals are $1084:76=271:19$. Each component must carry a positive integer multiple of that reduced pair. Four components would each need at least three unit halves on each side by reduction modulo four, exceeding eight. Three are possible. On the plus side split the whole flats $67,67,135$ and the halves $3,3,2$. On the minus side use $4,4,9$ and $3,3,2$. Take a tree in each. Allowing an unused vertex changes the stable optimum to **300**. Isolate one, recover the other 301 by a tree and their intact side total, then subtract. Dimension gives the lower bound.

For a connected tree with an anchored positive total one also has a deterministic error bound. If two compatible data sets differ by at most $\epsilon$ per reciprocal edge, sign the reciprocal deviations oppositely on the two parts. This vertex function changes by at most $\epsilon$ along an edge. It straddles zero on the anchored side by the common total. Thus the error at any vertex is at most its largest graph distance to that side times $\epsilon$. Multiply by the two masses there to get the exact conversion to probability error. In a bipartite complete menu a tree of diameter three exists by joining two opposite centers and all their leaves. Diameter two is impossible when both parts have size at least two. This bound concerns calibrated area readings. Estimating a small area from samples is a separate problem.

## 2. A gauge that survives every delay

Use a coarsening-minimal [fixed chart](Record.md) with $c$ active names matched to a minus flat and the other $8-c$ to a plus. There are $269+c$ labels. The signed cells include $261+c$ pure plus flats and $17-c$ pure minus flats. Use units of $1/294$. Suppose all observed pair areas agree with the counted law. For every delay measure a connected spanning set of pairs, reusing the same pure flat identities across delays. The gauge is common.

All cell masses are then constant in delay. The active law is uniform within each address since the translates of $f$ span the mean-zero space. Each attached flat has mass equal to the difference between the larger and smaller signed entries in its label, with orientation fixed by that flat. Twice the unattached side is the address mass. For $L_s(t)=s/(1+st)$ normalization reads
$$
\begin{aligned}
294={}&(261+c)L_1(t)+(17-c)L_1(-t)\\
 &+(8-c)(L_{3/2}(t)+L_{1/2}(-t))\\
 &+c(L_{1/2}(t)+L_{3/2}(-t)).
\end{aligned}
$$
The right side is strictly convex, with derivative $-260+2c$ at zero. The physical interval requires positive entries and positive attached flats. In particular $t<2/3$ with any plus attachment and $t>-2/3$ with any minus attachment.

* For $c=0$ the endpoint value at $2/3$ is $1098/5<294$. No nonzero solution survives. This is the **269-label minimum**.
* For $c>0$ the endpoint value tends to infinity. There is exactly one additional root in $(0,2/3)$, and every implied flat and active mass is positive. This gives a countermodel to the entire pair family. At $c=8$ this second law even respects the source fairness. For $0<c<8$ the two kinds of active masses differ, excluding the second law under supplied fairness.

The [rational brackets](gauge.json) isolate every extra root. No hidden probability model enters the construction. The labels count $270$ through $277$ in the second case. They are minimal under further merging, though larger in cardinality.

For all cases a tree on the persistent pure flats, one edge to each of the 4,096 negative address entries, and one to each of the eight positive address entries at delay zero already realizes this classification. This is $277+4096+8=4381$ readings. The negative masses being constant over delays force the positive masses constant too. For $c=0$ this is locally stable at the count. Before normalization the linear coordinates consisting of pure masses, all negative entries and eight positive entries at zero are invertible. For an attached positive use the full-rank negative translate matrix, then subtract to recover the flat. For an attached negative use the two entries at zero for the label total and subtract negatives to obtain the positive sequence. The tree leaves one direction and the normalization derivative is nonzero.

## 3. Same size, global inverse on every positive law

Replace the eight positive-entry readings by seven, plus **one pooled edge** between two pure positives and one pure negative. The pure tree and this pooled edge determine all 278 pure weights, independent of normalization. Read all 4,096 negative entries against a known pure positive. At delay zero normalization determines the missing positive entry. The preceding linear inverse finishes. This uses 4,381 numerical areas, no cross-delay joint input, and works for every minimal chart, at every strictly positive law. It is smooth locally since the derivative of the pooled equation along the gauge is $1-(x^2+y^2)/(x+y)^2>0$ up to sign. The simplex dimension is the sharp lower bound for differentiable readings with locally Lipschitz inverse.

This construction and the [crossing panel](Panel.md) are different. Pair areas can be off the crossing. The gauges disappear by different mechanisms. No numerical statistic here is a native turn or a frequency of a physical event.
