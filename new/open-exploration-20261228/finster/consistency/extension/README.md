# 68 · The exact exchangeability order of the three-angle obstruction

[Price and false pairs, Report 64](../../bridge/obstruction/README.md) · [Independent population charge, 66](../../bridge/population/README.md) · [Plane representation](../../structure/planes/README.md) · [Pair formula](../../support/codes/README.md) · [Spectral coordinates](../../bridge/adj/README.md)

**The false optimizer at the lower endpoint extends to six exchangeable draws, but never seven.** The same holds at the full-rank split example $\ell=1/9$ with independent spectral labels. This order is exact for the unmarked angle-law question. The [degree-six or degree-eight moment contradiction on triples](../../bridge/obstruction/README.md#2-a-sharp-degree-theorem-for-the-third-draw) uses extra constraints on joint moments that exchangeability does not imply. The distinction changes what a certificate must measure.

In the entire open range $0<\ell<1/5$ the maximum order is five, six, seven or eight. Six isolated algebraic angles change the answer. The classification also gives an **attained variational price with all equality cases** under the exact contact set. The last section gives a robust converse on arbitrary orientations and spectra, with no fixed radius or independence of radius and direction.

## 1. Exact classification

Consider the exchangeable pair of unit vectors on $S^4$ obtained by choosing the inner product and then applying a common uniform rotation. The inner product has respective masses $x,y,1-x-y$ at $1,n,\ell$, where
$$
 n=-\frac{1+\ell}{1+5\ell},\quad x=\frac{1-5\ell^2}{10(1-\ell)(1+3\ell)},\quad
 y=\frac{(1+5\ell)^3}{10(1+3\ell)(1+2\ell+5\ell^2)}.
$$
Equivalently use planes in the same Clifford star, or use the independent block and mark lift of Report 64 §3. The extracted five coordinates of a lifted matrix are $R$ times the direction, with $R>0$, so the matrix extension pushes to an angular extension. Conversely apply the same independent block choices and fresh labels to each slot. The answer even remains the same if only the cosines and zero wedge defects are prescribed for simple bivectors in six dimensions. Indeed every finite draw is then a family of pairwise meeting planes. Two distinct planes fix a common line and span a three-space. A third missing the line lies in that three-space and forces every plane containing the line into it too. Consequently the bivectors span at most five dimensions. A common random rotation of a star gives the matching construction.

An extension of order N is an exchangeable N-tuple with the specified pair law on every pair of **different slots**. Define
$$
 u=(\sqrt{445}-20)/45,\qquad v=(\sqrt{13}-2)/9.
$$
Except in the table below, the **maximum** N is
$$
 N_{\max}=\begin{cases}
 7 &0<\ell\le u,\\
 6 &u<\ell\le v,\\
 5 &v<\ell<1/5.
 \end{cases}
$$
Each exception is the unique interior determinant root of the indicated six-vertex graph within the rational interval in [phase.csv](phase.csv). The graph records only edges of value n, and unlisted vertices are isolated. Order equals the table entry **at** that root.

| $\ell$ (rounded) | Edges on vertices 0 through 5 | Maximum N |
|---:|---|---:|
| .126598632 | 01 05 12 23 34 45 | 7 |
| .144015470 | 02 12 13 35 | 8 |
| .149799159 | 01 12 13 24 35 | 8 |
| .152282298 | 01 02 03 34 35 | 8 |
| .153592895 | 01 04 12 15 23 34 | 7 |
| .167175794 | 12 13 | 7 |

At the endpoints 0 and $1/5$ the order is unbounded. Draw independently from W or D respectively after one common uniform rotation. The resulting pair is a mixture of product laws. It is dependent without conditioning on the rotation.

## 2. From pairs to integer counts

In each finite tuple collapse repeated directions. For the graph A of negative edges on m distinct directions the Gram matrix is
$$
 B=(1-\ell)I+\ell J+(n-\ell)A
$$
with J the all-ones matrix. Conversely any PSD B of rank at most five realizes such directions by Gram factorization. A triangle of negative edges is impossible because $1+2n<0$. A matching of up to five vertices, including an empty graph, is always feasible. The smallest eigenvalue is bounded below by $1+n-2\ell=2\ell(1-5\ell)/(1+5\ell)>0$ by dropping $\ell J$.

**Six directions.** The [complete classification](classes.csv) has 5,789 labelled triangle-free graphs in 38 permutation classes. For six directions $\det B=0$ is necessary. Only ten roots occur across these classes inside $(0,1/5)$, and the lower elementary coefficients leave exactly the six in the table, all of rank five. The [root signs](roots.csv) determine feasibility since a real symmetric matrix with nonnegative elementary coefficients has no negative eigenvalue. No seven distinct directions occur. Otherwise every deletion gives the same six-vertex isomorphism type, so the seven-vertex graph is regular. Counting retained edges shows the common six-vertex edge count is a multiple of five. The two five-edge types both contain a vertex of degree three, impossible for deletions of a regular seven-vertex graph of degree two.

**Convex criterion.** Give the m vertices positive integer multiplicities $w_i$ summing to N. Each such realization contributes
$$ E=\sum_i\binom{w_i}2,\qquad H=\sum_{ij\in A}w_iw_j $$
to the counts of collisions and negative edges, using unordered pairs. The target $(E_*,H_*)=\binom N2(x,y)$ must and need only lie in the convex hull of these count vectors. Sufficiency uses a random permutation of the repeated vertices followed by a uniform rotation. At most three count patterns are needed by planar convexity. Necessity holds by conditioning on actual tuples, even without any prior directional symmetry assumption on the tuple.

**Upper bounds.** With at most k distinct vertices $E\ge N-k$. The function x strictly decreases from $1/10$ to $1/16$ with $x(u)=2/21$, $x(v)=1/15$. For nonexceptional angles, testing respectively $N=8,7,6$ with $k=5$ gives the asserted upper bounds. At the three order-eight exceptions test $N=9,k=6$. At the last two order-seven exceptions test $N=8,k=6$. At the first exception and $N=8$ one needs $H+10E\ge30$. Indeed $E=2$ requires duplicating two vertices of the six-cycle, giving at least $6+2+2$ negative edges. Otherwise $E\ge3$. The target fails that inequality. No larger extension can pass after a smaller one fails, by restriction to fewer slots.

## 3. Constructions and certified converse on the contact set

In the generic range $H=0$ is available for the whole collision segment from $E=\max(0,N-5)$ to $\binom N2$ by the empty graph and an all-identical tuple. The table gives a second chord **above** the target. Interpolate horizontally along that chord to $E_*$ and mix vertically with zero negative edges there. In the table, intersect each row with the generic interval for its N. The notation 01 23 / 22111 gives the edges and then the vertex multiplicities in order starting at vertex zero.

| N | $\ell$ | Left pattern | Right pattern | $(E,H)$ endpoints |
|---:|---|---|---|---|
| 7 | through .025 | 01 23 / 22111 | one vertex / 7 | (2,5), (21,0) |
| 6 | through .109 | 01 23 / 21111 | 01 23 / 2211 | (1,3), (2,5) |
| 6 | .109 to .12015 | 01 23 / 21111 | 01 02 / 2211 | (1,3), (2,6) |
| 6 | .12015 to .123 | 01 23 / 21111 | 01 12 23 / 1221 | (1,3), (2,8) |
| 6 | .123 to .179 | 01 12 23 34 / 12111 | one vertex / 6 | (1,6), (15,0) |
| 5 | .178 onward | 01 12 23 34 04 / 11111 | one vertex / 5 | (0,5), (10,0) |

At the exceptional angles take the three count vectors in [phase.csv](phase.csv) and use their unique barycentric weights for the target. In order of the table their patterns are as follows. A six-digit word uses that row's exceptional graph. M uses 01 23, C uses the five-cycle, and a dash denotes an empty graph.

| Order of root | Multiplicities for the three patterns |
|---:|---|
| 1 | 211111, –22111, M22111 |
| 2 | 211121, 122111, –22211 |
| 3 | 211121, 122111, –22211 |
| 4 | 122111, 211211, –22211 |
| 5 | 111112, –22111, M22111 |
| 6 | 121111, –22111, C22111 |

The two readers certify the Gram signs, chord inequalities, strict barycentric signs and strict upper obstructions without floating-point decisions.

**Attained variational theorem.** At $a=2/(1-\ell)$ take arbitrary iid balanced orientations with zero pair wedge and angles restricted to the three values. Let k be six at the isolated roots, five elsewhere in the open interval. Then at the crossing
$$
 \boxed{\min L=\frac{7}{50}\left(\frac{1+\ell}{1-\ell}\right)^2+\frac{8}{k(1-\ell)}.}
$$
Equality requires and suffices that all k masses are $1/k$ and their Gram graph is feasible. These are all maximally sized feasible graphs, including the empty graph for nonexceptional angles and the single listed type at each exceptional root. The three-space alternative for incidence cannot add a separate extremizer since the feasible directions used in a three-space would also be represented by their Gram data inside a star. To see the price formula, the [pair hinge](../../support/codes/README.md) vanishes at either off-angle and contributes $8/(1-\ell)$ at coincidence. The support obeys the closed restrictions everywhere by continuity. Its size is at most k, so the iid collision probability is at least $1/k$ with equality just as stated. Thus this entire contact class loses strictly to W and D, although the pair witness underprices them at the relevant angles. With mean trace one and these assumptions on the positive shapes the usual trace reduction forces constant trace at equality.

For clarity, the finite exchangeability problem fixes all three pair masses, whereas the attained variational theorem fixes only the allowed contact set. In the first problem the iid masses are impossible. In the second they must be optimized.

## 4. A uniform angular obstruction in six dimensions

Fix $\ell\in[.08,.112]$, covering both the false optimal angle and the split example. On unit simple bivectors write $m$ for the cosine and $d$ for the norm of the wedge. Call an edge good when
$$
 \min(|m-n|,|m-\ell|)\le .004,\qquad d\le .0015.
$$
**There is no six-clique of good edges.** Round the off-diagonal cosines to n or $\ell$. There is no n-triangle even before rounding back since $n+.004<-1/2$. The [uniform signs](classes.csv) show that the smallest eigenvalue of the rounded Gram matrix is either above $.035$ (matching) or below $-.035$ (every other graph). The error operator norm is at most $.020$ by row sums. PSD therefore forces the true Gram matrix to have smallest eigenvalue at least $.015$.

Let U be the resulting six-dimensional span. Every unit vector of U has expansion coefficients of Euclidean norm at most $1/\sqrt{.015}$. Since the six generators are simple and pairwise wedge at most $.0015$, every unit vector w of U satisfies
$$ \|w\wedge w\|\le 5(.0015)/.015=1/2. $$
The same bound holds for any two unit vectors of U by the same expansion and the norm five of the off-diagonal all-ones matrix.

This is impossible. Use a simple generator $e_1\wedge e_2$ and write $W=\langle e_1,e_2\rangle^\perp$. Every unit element has $\Lambda^2 W$ component of norm at most $1/2$ by wedging with that generator. The projection onto $e_1\wedge e_1^\perp$ has rank at most five. Thus U contains a unit element $\alpha=e_2\wedge a+D$, with $a\in W,D\in\Lambda^2 W,\ |a|^2\ge3/4$. Likewise obtain $\beta=e_1\wedge b+E$, $|b|^2\ge3/4$. Choose a unit element
$$ w=e_1\wedge A+e_2\wedge B+F,\qquad A,B\in W,\ F\in\Lambda^2 W,\quad A\perp a,\ B\perp b .$$
This imposes just three homogeneous linear conditions on U. The components of $\alpha\wedge w$ and $\beta\wedge w$ containing both $e_1,e_2$ have norms $|a||A|$ and $|b||B|$ respectively. Thus $|A|^2,|B|^2\le1/3$. Adding $|F|^2\le1/4$ gives less than one.

For iid draws from **any one law** the probability of a nongood edge is consequently at least $1/5$, by the random-order argument of [66](../../bridge/population/README.md#2-why-a-definite-share-must-be-paid-at-the-cheaper-rate) applied to the complementary graph. This bound is sharp using five equiprobable equiangular star directions with cosine $\ell$. A seven-exchangeable extension needs at least two nongood unordered edges in each tuple (deleting one vertex from a lone exception would leave a six-clique), hence probability at least $2/21$. The two marked fixtures cannot even approximate that condition without a positive error. In particular the total variation distance of their $(m,d)$ marginal from any iid one is at least $1/5-x$. Any coupling has expected cost at least that much in the metric $\max(|m-m'|/.004,|d-d'|/.0015)$, since transportation from either ideal off-angle to the nongood complement costs at least one.

## 5. Quantitative mixed-spectrum price

Work with the [positive-trace shape probability](../../support/mixed/README.md). In trace-four units write
$$
 X=I+RU+D,\qquad Y=I+TV+E,\qquad R,T\ge1
$$
with $U,V$ balanced sign involutions, $D,E$ traceless block splittings commuting with their corresponding sign, and $\operatorname{tr}UD=\operatorname{tr}VE=0$. Sort the positive and negative groups, padding by zeros as usual. Denote $e_X=\|D\|_{\rm op}$, $e_Y=\|E\|_{\rm op}$. Retain the set $\mathcal B$ of points with $e_X\le(1+R)/16$. Use any measurable sign choices, and use their associated planes. Set
$$
 M=E[R\,1_{\mathcal B}],\qquad d\nu=R\,1_{\mathcal B}\,d\mu/M,\qquad
 b=P_{\nu\otimes\nu}(\text{nongood and } m<.996).
$$
The case $M=0$ gives the trivial zero bound, and finite price ensures integrability by [15](../../support/mixed/README.md). Then at the lower crossing
$$
 \boxed{L\ \ge\ \frac{171}{50}\,M^2\left(\frac15-b\right).}
$$
There is no assumption of conditional angular moments, equal radii, independent labels within a draw, or zero wedge. Outside the retained subset the price stays nonnegative. For example if $M\ge1.4$, tying or beating W requires $b\ge 1/5-.94/(3.42\cdot1.4^2)>.059$. The exact angle law has zero such spill. This is a necessary condition on actual mixed contenders, not a proof against arbitrary spill.

**Proof.** Below $\tau=\operatorname{tr}/4$. For absolute eigenvalues of $XY$, the normalized price at $7/172$ is $.86\overline{r^2}-.72\bar r^2$. Triangularization and the trace norm give the lower bound
$$
 C\ \ge\ .86\,\tau(XYXY)-.72(1+R^2+e_X^2)(1+T^2+e_Y^2).
$$
Here $\tau(XYXY)$ is real, and $\bar r\le\|XY\|_1/4\le\sqrt{\tau(X^2)\tau(Y^2)}$. For $m\ge.996$ the unsplit trace is $2[(1+RTm)^2+R^2T^2d^2]-(R^2-1)(T^2-1)$ by the two-block formula. Thus the unsplit right side is bounded below by
$$
 .14(1+R^2+T^2)+3.44(.996) RT+cR^2T^2,\qquad c=1.72(.996)^2-1.58 .
$$

To control the linear splitting term, put $X_0=I+RU,\ Y_0=I+TV$. If a Hermitian A commutes with U, then $|\tau(A(Z-U))|\le\|A\|_{\rm op}(1-\tau(UZ))$ for any Hermitian involution Z. In a common eigenbasis of Hermitian A and U the absolute diagonal differences sum to that expression after normalization. Apply this for the Hermitian matrices $D,DU$, to $Z=V$ and $Z=VUV$, using $\tau(UV)=m$ and $\tau(UVUV)=2(m^2+d^2)-1\ge1-4(1-m)$. Expanding the product and using the two zero traces gives
$$
 |\tau(DY_0X_0Y_0)|\le e_X(1-m)(2T+2RT+4RT^2).
$$
Take $\epsilon=1/16$, $P=(1+R)^2(1+T)^2$. This last bound is at most $5\epsilon(1-m)P$ since $2T/(1+T)^2\le1/2$. Add the two positions of D and the two analogous E terms. The higher powers cost at most $(6\epsilon^2+4\epsilon^3+\epsilon^4)P$ by operator norms. The change in the trace-norm product bound costs at most $(2\epsilon^2+\epsilon^4)P$ before its price coefficient. The combined loss divided by P is at most
$$
 .86(20\epsilon\cdot.004+6\epsilon^2+4\epsilon^3+\epsilon^4)+.72(2\epsilon^2+\epsilon^4)
 =2535031/81920000<c/4 .
$$
Since $P\le4(1+R^2)(1+T^2)$ and $c<.14$, the surviving price is at least $3.42 RT$. Under $\nu$ the probability of such edges is at least $1/5-b$ by §4. Multiply by the weights and integrate to conclude.

## Reproduction

[Generator](check.py) and [independent reader](replay.py) use SymPy and python-flint respectively. Run with Python 3 and assertions enabled. [Lean controls](Extension.lean) use Lean 4.36.0 and matching Mathlib. Logs are [generator](check.log), [reader](replay.log) and [Lean](lean.log). The Lean code checks scalar implications only.

Masks encode edges in lexicographic order from bit zero. The last entries of each [class row](classes.csv) are the ascending coefficients of $\det((1+5\ell)B)$. For a nonmatching graph the gap witness k is a strictly negative kth elementary coefficient for $(1+5\ell)(B+.035I)$ throughout the closed interval in §4. The generator uses the positive coefficients of the homogeneous substitution $\ell=(a+bt)/(1+t)$ on marked intervals. The independent reader reconstructs each degree-at-most-twelve coefficient polynomial by integer matrix characteristic polynomials at thirteen arguments, then uses Sturm sign tests. It enumerates all labelled triangle-free masks, checks the full orbits, covers every interior determinant root, and reconstructs the convex comparisons by positive compositions of N. The reader uses a rational input grid for all decisions. Numerical centers in the phase table are display values only. The probability arguments, wedge proof and matrix comparison are written proofs.
