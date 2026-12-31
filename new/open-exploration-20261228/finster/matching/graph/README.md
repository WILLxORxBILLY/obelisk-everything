# 104 · The exact price lost by paying for conflicts separately

[Peer network](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a2818a12e0a5b9ebb993f1898b7a674d18d72cc6/new/paper-frontier/10/Network.md) · [Matching marginals](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a2818a12e0a5b9ebb993f1898b7a674d18d72cc6/new/paper-frontier/10/Information.md) · [26-ray theorem](../../structure/probes/README.md) · [Diagonal costs](../../joint/rank/README.md) · [Frame map](../../assembly/six/README.md)

At $\kappa=7/172$ there is a graph dual on **arbitrary actual matrices** which tests all linear edge charges against common conflict graphs. It permits correlations of all orders among the conflicts. On W and D together in the specified star, even this entire class of certificates has sharp ceiling $554/607<.94$. For the actual 26 points we compute exactly which payment it misses. This is a no-go for a proof strategy. The 26-ray optimum itself was established earlier.

## 1. An unrestricted graph dual

Use [trace-four shapes and iid price](../../support/mixed/README.md) C. On any finite list let $g_i=\sqrt{\det X_i}$, $b=.14$ and $F_{ij}=C_{ij}-b g_i g_j\ge0$ by AM–GM on the root moduli. Put $d_i=F_{ii}$ and $a_i=C_{ii}-t$ for a proposed lower price $0<t\le.94$. Both are positive. Indeed [23](../../joint/rank/README.md) gives self variance $V_i\ge4(1+g_i)$ and $d_i\ge .86V_i$. For $i\ne j$ set
$$
 k_{ij}=t-bg_i g_j+\sqrt{a_i a_j}>0.
$$
Here $a_i>b g_i^2$. Call a graph on this list admissible if every independent set S passes
$$
 t\min_{\lambda\ge0}\left(\lambda^2/b+
 \sum_{i\in S}\frac{(1-\lambda g_i)_+^2}{d_i}\right)\le1. \tag{1}
$$
An independent set here is a vertex set with no internal edges.

**Certificate.** For each nonnegative array of tolls $w_{ij}$ on unordered pairs require
$$
 \min_{H\ {\rm admissible}}\sum_{ij\in H}w_{ij}
 \ \le\ \sum_{i<j}w_{ij}F_{ij}/k_{ij}. \tag{2}
$$
Then **every probability** on this list has price at least t. Validity on every finite list would extend to arbitrary admissible measures by truncating and approximating as in [74](../../consistency/packing/README.md). The test requires no bounds on radii or splitting and uses actual products with multiplicity.

**Proof.** For fixed S, (1) is exactly the condition for the diagonal plus determinant cost on S to pay $t(\sum p_i)^2$ on the nonnegative cone. Apply Cauchy to
$\sum p_i\le\lambda\sum g_i p_i+\sum(1-\lambda g_i)_+p_i$.
At the minimizing $\lambda$ take $p_i=(1-\lambda g_i)_+/d_i$. Differentiation gives $\sum g_i p_i=\lambda/b$ even at zero, making both inequalities equalities. The empty set is automatic.

Given H, replace off-diagonal F by $k_{ij}$ on edges and zero elsewhere, keeping the diagonal. Subtract t from every entry of the resulting cost. The diagonal becomes $a_i$ and an edge has entry $\sqrt{a_i a_j}$. On any edge with both masses positive, slide them while preserving $\sqrt{a_i}p_i+\sqrt{a_j}p_j$. Its two-by-two contribution is unchanged, all other changes are affine. Take the cheaper endpoint. Iteration ends on an independent set, where (1) applies. This is a homogeneous inequality, so no probability normalization needs to be preserved during that reduction. The threshold k is least for this separate two-point concavity test. For any smaller entry the block is positive on every nonzero direction of opposite signs by expanding the same square.

Finally (2) says precisely that the vector $F/k$ lies above the edge marginals of **one probability on admissible graphs**. This follows by separating from the closed convex hull of the finitely many incidence vectors plus the nonnegative orthant. The separating tolls must be nonnegative. Average the graph inequalities to conclude. Only tolls equal to $k_{ij}p_i p_j$ are needed for a fixed law, a possibly weaker method addressed below as well.

This uses the same convex-hull question as the peer matching obstruction. Equivalently price the choice to block independent sets failing (1) by minimum toll subject to hitting every such set with an edge. Each row of constraints is $\sum_{i<j\in S}x_{ij}\ge1$ on binary edges. These sets can overlap arbitrarily. The one-hot hypothesis that reduces the peer problem to matchings is absent. Even allowing *all* such integral blocking solutions will encounter the following obstruction.

## 2. Exact threshold on an actual contact table

Use W and D in one Clifford star with their original respective radii. The W slots are plus axes followed by minus axes. D consists of the 16 even-parity five-bit masks, one for plus. Let A record agreement of the W sign with the corresponding sign of the D label. Each W slot has eight incidences and each D slot five. By the [physical formula](../../support/codes/README.md) the within-family price matrices are $8I+.14J$ and $10I+.315J$ with J all ones. The rectangular price is
$$ .21J+\tau A,\qquad \tau=5/2 .$$
Indeed the hinge is $[(1\pm1)^2-3/2]_+$. Vary $\tau$ as a sensitivity test of this cross payment alone. Other values need not be realizable.

**True threshold.** All weights score at least $.94$ iff $\tau\ge73/50$. Uniform conditional weights on the two parts require this, since the cross mean must be at least $.94$. At $\tau=73/50$ the excess matrix on centered masses is
$$
 \begin{pmatrix}8I&\tau(A-J/2)\\\tau(A-J/2)^\top&10I\end{pmatrix}
$$
and the constant directions are null. The five sign characters are orthogonal with squared norms 16. Hence the squared operator norm of $A-J/2$ is 8, and $8\tau^2<80$. This matrix is strictly positive on centered masses. Increasing $\tau$ adds nonnegative entries. At the actual price the two uniform populations alone minimize. Arbitrary splits of each D mass among its two preimage frames are still invisible.

**Graph threshold.** At $t=.94$, (2) holds iff
$$
 \tau\ge\frac{25}{80}\left(\frac{73}{100}+\frac{3\sqrt{30}}2\right)\in(2.795,2.796). \tag{3}
$$
Only the 80 incidence edges are available. Their common threshold is $k(t)=t-.21+\sqrt{(8.14-t)(10.315-t)}$. The even sign shifts and cyclic coordinate shifts act transitively on these edges. Therefore the minimum number of edges of an admissible subgraph of A divided by 80 is exactly the smallest possible maximum marginal. Average any minimizer over this group. Conversely the sum of all marginals counts the expected number of edges.

For an independent set of n W and m D vertices, the exact cheapest diagonal plus determinant price on probabilities is
$$
 P(n,m)=\left[u+v-\frac{b(u+1.5v)^2}{1+b(u+2.25v)}\right]^{-1},
 \qquad u=n/8,\quad v=m/10. \tag{4}
$$
The minimizing $\lambda=b(u+1.5v)/(1+b(u+2.25v))$ is below $2/3$. Equivalently use the two-block quadratic after conditional uniformization. The condition is that every n W vertices have at least $e_n(t)$ D neighbors, with $e_n=16-\max\{m:P(n,m)\ge t\}$ and $P(0,0)=+\infty$. Exact substitution gives

| n | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $t=.94$ | 0 | 2 | 4 | 6 | 7 | 9 | 10 | 12 | 13 | 15 | 16 |
| Just above $554/607$ | 0 | 1 | 3 | 5 | 7 | 8 | 10 | 11 | 13 | 14 | 16 |
| $t=554/607$ | 0 | 1 | 3 | 5 | 6 | 8 | 10 | 11 | 13 | 14 | 16 |

Suppose 24 edges suffice at $.94$, padding if necessary. All W degrees are at least two and the degree-two neighborhoods are disjoint. Each degree-two vertex shares a neighbor with a larger vertex since nine other W require 15 neighbors. A vertex of degree three touches at most one degree-two neighborhood since three W require six neighbors. A degree-four vertex touches at most three since five W require nine. Degree five touches at most five. There are at least two larger vertices by disjointness. Their excess degrees over two partition four as $1+1+1+1,2+1+1,2+2,3+1$. They can touch at most $4,5,6,6$ of the respective $6,7,8,8$ neighborhoods, impossible. The [25-edge subgraph](incidence.csv) attains every required lower bound. Its first five D columns are private leaves, the next five pair the two groups of W vertices, and the last six connect the plus group as a path with two end leaves. The ledger tests every subset. This proves (3).

## 3. Sharp ceiling with the original price

For $\tau=5/2$ the largest t certified by (2) is exactly
$$ t_* =P(4,10)=554/607. $$
Indeed $8.9< k(t)<9$ for $t_*\le t\le.94$ by the endpoints and monotone decrease (differentiate and use AM–GM). The total incidence budget $200/k(t)$ lies strictly between 22 and 23. The [22-edge forest](forest.csv) satisfies the last expansion row and thus attains $t_*$ by orbit averaging.

To rule out any higher t, use the middle expansion row, necessary for every $t>t_*$. A graph with at most 22 edges on 26 vertices has at least four connected components. There are no isolates. In any union of components containing n W vertices the number of D vertices must lie between $e_n$ and $16-e_{10-n}$. In particular a union with four W is impossible since it needs seven D and the other six W need ten. The only partition of ten into at least four positive parts avoiding subset sum four is $1+1+1+7$. Indeed grouping into four parts and enumerating the three cuts among nine gaps gives only that possibility, and splitting the seven into $1+6,2+5$ or $3+4$ creates a four.

The three singleton W components together require at least five D and the size-seven component at least eleven. Hence they have exactly five and eleven respectively. The singleton components each have at most two D since nine W need 14, so one has exactly one D. The size-seven component is a tree with 17 edges by the total edge bound. Its W degrees are at least two by combining with the singleton of degree one, since two W need three D. Two degree-two vertices have disjoint neighborhoods by combining with that singleton and applying the bound for three W. By connectedness each degree-two vertex must share a neighbor with a larger W vertex. A degree-three vertex can touch only one degree-two neighborhood by the bound for four W including the singleton. Degrees four and five can touch at most three and five respectively, using the bound for six W including the singleton in the degree-four case. Excess degrees now partition three as $1+1+1,2+1,3$. The larger vertices can touch at most $3,4,5$ of $4,5,6$ neighborhoods, impossible.

If the graph may depend on the probability being tested **and must use only incidence edges**, the thresholds are still sharp. Take equal masses at all 26 vertices. The sole toll $w_{ij}=k_{ij}p_i p_j$ on allowed edges is then constant, giving precisely the edge counts above. The general test (2) itself forbids other edges by their zero budget. A weaker test that allows unrestricted law-dependent graphs and compares only total payments could transfer funds onto absent edges. That case is outside this obstruction.

[Primary checker](check.py) · [Log](check.log) · [Independent reader](replay.py) · [Replay log](replay.log). The primary reader checks all 1,024 W subsets, the second all 65,536 D subsets using the two-by-two determinant condition and explicit averages over 80 signed rotations. Prices and thresholds use rational arithmetic and squared comparisons. The general graph reduction and degree arguments are written proofs. This obstruction concerns the declared determinant baseline and separate edge concavity certificates. It excludes neither a stronger common spectral dual nor a cheaper population elsewhere.
