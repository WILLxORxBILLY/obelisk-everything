# Reuse, obstruction graphs and lawful frames

[Overview](README.md) · [Return path](Return.md) · [Checks](CHECKS.md)

## 1. Precisely what the packet proves

[Reuse-rigidity](source/packet/Reuse-rigidity.md) and [Aperture](source/packet/Aperture.md) use two coordinate conventions. In the separated binary experiment $B$ is alternating, $L=FF^tB$ and $g=(LB^{-1})^{-1}$. An aggregate selector $x$ corresponds to a physical launch $L^{-1}x$. The aggregate legs $(x,y,z)$ of the new cubic use two such launches and read the result against $z$ in $g$, equivalently against $L^{-1}z$ in $B$. Indeed $BL^{-1}=g$. In reference orthonormal coordinates $g=I$. None of these coordinates is a declaration of actual elementary membership.

Assume a **single** symmetric trilinear form $C$ with $C(x,x,z)=g(x,z)$. Nondegeneracy gives a unique product $g(x*y,z)=C(x,y,z)$, commutative, bilinear and invariant, with $x*x=x$. Write $M_x y=x*y$ and $Q(x)=M_x^2+M_x$. A reuse test asks if the entire $Q(x)$ vanishes. A scalar residual asks for $g(z,Q(x)y)$.

**Kernel-checked reduction.** [Reuse.lean](Reuse.lean) proves equivalence of an orthonormal frame with coordinatewise multiplication, associativity, all reuse tests, and the tests on a spanning family and its distinct pair sums. The last statement strengthens “basis” to any spanning family. Polarizing $Q$ gives $M_xM_y+M_yM_x$. The tests force commutation on generators, hence everywhere. Moving the outer factor through the other multiplication gives associativity. Conversely associativity gives $M_x^2=M_{x*x}=M_x$.

For the step from associativity to a frame, start at any nonzero element. Visit all possible multipliers, refining to the product whenever nonzero. Commuting idempotents preserve previous decisions. The resulting nonzero element $a$ satisfies $x*a\in\{0,a\}$ for every $x$ and lies below the initial element for $a\le b$ defined by $a*b=a$. These are exactly atoms, the minimal nonzero elements. Invariance gives $g(a,y)=g(a,a*y)$, so $g(a,a)=1$ by separation. Then $x*a=g(x,a)a$. Different atoms are orthogonal. Atom coordinates separate vectors since any nonzero difference has an atom below it. They realize every binary assignment by adding missing atoms. Thus the coordinate map is bijective and sends products to AND. The Lean proof also shows every such frame equals this atom predicate. No unit or initial orthonormalization is needed for this implication. The proof starts with a representing map and metric separation. Finite nondegenerate linear algebra gives that representation for every stated cubic.

The unit is forced for a true frame. It is the characteristic vector $u$ with $g(x,u)=g(x,x)$. Once an orthonormal **reference** basis is fixed, $u$ is all ones. The [packet](source/packet/reuse-check.mjs) counts cubics with this unit already calibrated. We preserve that convention in the census.

## 2. Exact classification before the global check

Write $e_i$ for the reference axes, $M_i=M_{e_i}$. Diagonal calibration fixes all repeated coefficients. A candidate is exactly a set of unordered distinct triples toggling the reference cubic. Inserting $u$ requires an even number of triangles on each pair. Equivalently, choose any triples avoiding one anchor and complete each by toggling all four triangles of the tetrahedron with that anchor. This is a basis of dimension $\binom{r-1}3$ for the alternating defects on the quotient by $u$.

**Vertex test.** The matrix $M_i$ splits as $[1]\oplus A_i$ where the symmetric zero-diagonal link $A_i$ on the other vertices has edge $jk$ precisely for a toggled triple $ijk$. The basis tests hold iff every link is an orthogonal projection onto a nondegenerate alternating subspace of the even-weight space of the other vertices. In fact a symmetric idempotent has kernel equal to the orthogonal complement of its image. The diagonal entry of a projection equals the norm of the corresponding column. Vanishing diagonal is equivalent to the whole image being even. Conversely such a subspace has its unique symmetric projection. In particular $A_i^2=A_i$ forces all link degrees even. **On orthonormal axes the basis tests already force the unit.**

This classifies all basis survivors in every rank. Choose these link subspaces independently, retaining exactly those whose incidence entries agree across the three views of each triple. [links.cpp](links.cpp) does this by building the even-degree links from the edges avoiding their last vertex, testing projection and extending only matching rows. Uniqueness of each forced last edge and of the matching links gives a one-to-one enumeration. It avoids iterating over $2^{56}$ tensors in rank nine.

## 3. Failures on four vertices

Assume the basis tests from here through section 6. Define

$$D_{ij,kl}=g((M_iM_j+M_jM_i)e_k,e_l)
 =g(e_j*e_k,e_i*e_l)+g(e_i*e_k,e_j*e_l).$$

This is symmetric within each pair and under pair exchange. It vanishes on overlapping pairs by $M_i^2=M_i$ and calibration. On four distinct indices its three pairings sum to zero by cancellation. Summing in any index gives zero by the unit. Consequently
$$Q(x)_{kl}=\sum_{i<j}x_i x_jD_{ij,kl},\qquad Q(x+u)=Q(x).$$
A failed pair test $ij$ means $D_{ij,-}$ is nonzero. View failures as edges. A nonzero quadruple has exactly two marked perfect matchings. Their four edges fail. For a fixed failed edge, its partner edges form a nonempty even-degree graph disjoint from its endpoints.

**Universal sufficient panel.** Leaving an untested graph with no $K_{2,3}$ suffices. To see this choose a nonzero quadruple with marked matchings $ac,bd$ and $ad,bc$. If $ab$ passes then $D_{ac,bd}$ as a matrix in $c,d$ is symmetric by the three-pair identity, zero diagonal, with even row sums. It is supported on common neighbors of $a,b$ in the failure graph. A nonzero such matrix needs at least three common neighbors. Under the exclusion, $ab$ must therefore fail. The same holds for $cd$. Every nonzero quadruple would be a complete four-vertex failure graph. But $D_{ac,bd}=1$ forces a second $d'$ by summing over $d$. Two complete fours sharing three vertices give a pair with three common neighbors, a contradiction.

**Universal necessary panel.** The untested graph must contain no $K_{3,3}$. On two triples $A,B$ take the defect with all triples inside the six containing at least two elements of $A$. On indices $A=\{0,1,5\},B=\{2,3,4\}$ its quotient code is 7. A link at an $A$ vertex is the edge between the remaining two $A$ vertices plus every edge from them to $B$. At a $B$ vertex the link is the triangle on $A$. Squaring counts common neighbors mod two and gives those same matrices. Substitution in $D$ gives one for two disjoint crossing edges and zero otherwise. For instance the disjoint crossing pair $02,13$ gives one by the two inner products. For four vertices with a 3+1 split all pairings are equal by permutation symmetry, hence zero. For a 2+2 split the pairing of internal edges is zero since the other two pairings agree. The failure graph is exactly $K_{3,3}$. Extend by ordinary coordinate products on other axes. This obstruction concerns candidate products, with no guarantee of positive physical provenance.

Thus if $p_r$ is the minimum number of extra reference pairs, and $\operatorname{ex}(r,H)$ is the greatest number of edges avoiding $H$,
$$\binom r2-\operatorname{ex}(r,K_{3,3})\le p_r\le
\binom r2-\operatorname{ex}(r,K_{2,3}).$$
For example, counting triples of neighbors in a $K_{3,3}$-free graph gives $\sum_i\binom{\deg i}3\le2\binom r3$. Convexity or balancing integer degrees bounds the average degree by $2+2^{1/3}r^{2/3}$. Consequently **asymptotically almost every reference pair is required**. This statement concerns pair selectors only.

## 4. Sharp detection without choosing a panel

**Theorem.** A nonframe basis survivor fails at least $9/16$ of all directions. Independent uniform $x,y,z$ give a nonzero scalar residual with probability at least $27/128$. Both constants are exact for every $r\ge6$.

Choose four axes with a nonzero quadruple, ordered as two groups of two with the two crossing matchings marked. Fix all other selector bits. In this sixteen-point slice call the varying pairs $s,t\in\mathbb F_2^2$. The four cross entries of $Q$ have quadratic terms exactly $s_i t_j$, one each after reversing both indices. Terms containing an outside index are affine on this slice. Take the fifteen nonzero linear combinations of these four outputs. Nine have rank-one bilinear part and six have rank two. Their weights are at least four and six respectively. Indeed summing the sign of $s^tAt+$ affine over $s$ cancels unless $At$ equals the affine coefficient of $s$. There are at most $2^{2-\operatorname{rank} A}$ such $t$, giving absolute bias at most $2^{-\operatorname{rank} A}$. Each nonzero four-bit response contributes exactly eight across the fifteen combinations. Thus at least $(9\cdot4+6\cdot6)/8=9$ points fail in every slice. [Return.lean](Return.lean) checks the two normal-form weights for all affine perturbations and the final count.

Every nonzero $Q(x)$ is symmetric alternating by the overlap identity, hence has rank at least two. A uniform $y$ escapes its kernel with probability at least $3/4$. A uniform reader sees a nonzero result with probability $1/2$. Multiplying gives the scalar bound. For the two-triple obstruction, write $a,b$ for the selector restrictions and $J$ for the three-by-three matrix of ones. Its off-diagonal block is $((I+J)a)((I+J)b)^t$ by the crossing formula. Failure occurs exactly when neither triple is constant, with probability $(6/8)^2$. All nonzero residuals have rank two. Extra coordinate factors preserve these rates. With independent fresh trials on a fixed candidate the worst false acceptance after $t$ trials is therefore $(7/16)^t$ or $(101/128)^t$ respectively. This is conditional sampling of a fixed function. It supplies no authentication or noisy-read theorem.

**Equality structure for whole tests.** Equality forces the two rank bounds to be tight on each slice. Each output $s_i t_j+$ affine of weight four must be $(s_i+a_{ij})(t_j+b_{ij})$. Any unused variable in the affine part balances the output, and the wrong constant complements the weight. Applying the same weight-four condition to the sum along a row forces the same shift on the shared $s_i$, since otherwise a variable outside the two forms survives. Columns force the same shift on the shared $t_j$. The shifts are linear in the frozen bits, being the coefficients of the opposite variable in a homogeneous square-free quadratic. Every nonzero cross response already exhausts the failure budget. Therefore the passing set is exactly the union of two codimension-two linear subspaces with independent defining maps. The converse follows by counting their union. Every reference axis belongs to at least one, so the two maps have disjoint column supports. Each has rank two and kills the all-ones vector, forcing support size at least three. Failed pairs in this equality case form the complete bipartite graph between those supports.

## 5. Exact costs through rank nine

All rows start with the basis checks. A direction test reports only whether $Q(x)=0$. A successful transcript consists solely of passes, so the lower bounds cover adaptive pass/fail policies. Reading the matrices themselves gives a stronger interface. All counts below concern unrestricted calibrated candidates before the separate charge screen.

| Rank | Basis survivors | Frames | Distinct nonempty failure graphs | Extra pairs | Minimum labelled pair panels | Extra arbitrary directions |
|---:|---:|---:|---:|---:|---:|---:|
| 3 | 1 | 1 | 0 | 0 | 1 | 0 |
| 4 | 2 | 2 | 0 | 0 | 1 | 0 |
| 5 | 6 | 6 | 0 | 0 | 1 | 0 |
| 6 | 52 | 32 | 10 | 3 | 255 | 2 |
| 7 | 498 | 288 | 70 | 5 | 252 | 3 |
| 8 | 15,920 | 4,608 | 616 | 9 | 82,600 | 4 |
| 9 | 533,592 | 130,560 | 42,028 | 12 | 60,480 | 5 |

[All case summaries](data/panels.json) · [Arbitrary selectors and explicit counterexamples](data/directions.json)

In these ranks every nonzero failure graph contains a $K_{3,3}$, by full enumeration. Since every embedded biclique occurs alone, minimum pair panels are exactly complements of maximum labelled graphs avoiding this biclique. [panels.cpp](panels.cpp) marks a minimum-degree vertex of degree $d$, fixes its neighbors by symmetry and enumerates remaining rows. Three common neighbors of a triple forbid a branch. With $m$ edges, $\max(0,m-\operatorname{ex}(r-1))\le d\le2m/r$. Deleting each vertex gives the initial bound $m(r-2)\le r\operatorname{ex}(r-1)$. Multiply counts by $r\binom{r-1}d$ and divide by the number of choices of marked minimum vertex for each graph. The first nonempty level in descending edge count is exact. We do not extrapolate the biclique equivalence beyond nine.

For general directions first require that each two-triple obstruction is hit by at least one selector nonconstant on both triples. For the lower bounds [directions.py](directions.py) checks all smaller cardinalities. Complement each selector to weight at most half, order rows by weight, and put chosen positions first in each cell of equal preceding bits by permuting axes. Discard a row covering no still-uncovered obstruction. This last pruning is used only at or below the **first possible** size of a biclique cover, where redundancy would imply a smaller such cover. At ranks 8 and 9 exactly 3 and 94 normalized surviving lists respectively pass this preliminary filter at sizes 3 and 4. Each has a genuine nonframe witness from the catalogue, independently reconstructed in Python. [directions.cpp](directions.cpp) verifies the winning lists against every nonframe. Examples in little-endian masks are $(7,11)$, $(3,13,22)$, $(7,56,75,89)$ and $(7,25,97,385,170)$. These costs do not establish a general $r-4$ rule.

## 6. A growing-rank obstruction for arbitrary directions

Another family follows by rotating the two-triple example. In either triple, the map $I+J$ is orthogonal projection onto its even plane. Rotate the second plane into **any** nondegenerate alternating plane in the complement of the first triple $I$. Such a rotation exists. The plane and the target are both symplectic planes. Each orthogonal complement in the remaining coordinate space is nondegenerate and nonalternating, since the plane contains only even vectors and the whole space contains odd ones. Nondegenerate nonalternating binary symmetric forms have orthonormal bases. Split off norm-one vectors until the remainder is alternating, and exchange a norm-one vector $c$ and a hyperbolic pair $p,q$ for $c+p,c+q,c+p+q$ repeatedly. Map the two orthogonal decompositions onto one another.

Failure now requires a nonconstant restriction to $I$ **and** a nonzero projection on the chosen plane. Every axis still passes because the supports are disjoint. Therefore for each triple $I$, restrict the selectors nonconstant on $I$ to the remaining $m=r-3$ coordinates and take their span together with the all-ones word there. Its orthogonal complement must be totally isotropic. Otherwise two vectors of pairing one there would span an unseen plane. This condition is exact for ruling out this whole family. It needs at least $\lceil m/2\rceil-1$ such selectors per triple by dimension. A selector of weight $k$ splits $k(r-k)(r-2)/2$ triples. Hence for $r\ge6$ any unrestricted direction panel has size at least

$$\left\lceil\frac{\binom r3(\lceil(r-3)/2\rceil-1)}
{\lfloor r^2/4\rfloor (r-2)/2}\right\rceil.$$

This is a linear lower bound for deterministic certification, compatible with constant rejection probability under independent random tests. Exact general decidability follows from the link classification. Enumerate compatible links, form the bad-selector subsets of each nonframe and solve the finite hitting problem. A lower-cost structural formula for all ranks remains open.

## 7. The actual quadratic bank cuts the defect span

Return to an orthonormal **positive reference frame** for the native examples. Write the physical alternating form as $B$ in that frame and set
$$q(v)=\sum_i v_i+\sum_{i<j}B_{ij}v_i v_j.$$
Each legal positive production adds two charge-one elements of comparison one, preserving charge. Distinguish odd coefficient weight from this physical quadratic charge.

For a frame cubic let $\Delta=C_F+C_E$. Form the contraction
$$\kappa_B(\Delta)_k=\sum_{i<j}B_{ij}\Delta(e_i,e_j,e_k).$$
**Exact test on the frame orbit.** Every orthonormal column has odd weight. Expanding gives
$$\kappa_B(\Delta)=\sum_{v\in F}(q(v)+1)v.$$
Independence makes vanishing equivalent to charge one at every column. The unit and diagonal alone only put the candidate defect in $\Lambda^3 W$ in coefficient-vector notation, $W=u^\perp$. In rank $r\ge6$ for separated alternating $B$, contraction onto $W$ is surjective. The restriction of $B$ to the hyperplane $W$ has rank $r-2$. Given nonzero $w\in W$, restricting further to $B$-orthogonality to $w$ costs at most two ranks, leaving a pair $p,q$ of comparison one. Contracting $w\wedge p\wedge q$ gives $w$. Consequently the charge kernel has dimension $\binom{r-1}3-(r-1)$. This improves the unrestricted span statement for a **fixed** native bank.

| Native reference | Unrestricted span | Kernel | Charge-one frames | Same positive closure | Their span | False basis survivors after contraction |
|---|---:|---:|---:|---:|---:|---:|
| 5-edge rank six | 10 | 5 | 2 | 2 | 1 | 2 |
| Cube rank eight | 35 | 28 | 192 | 176 | 28 | 592 |

The rank-eight count separates three logically different conditions. Charge is necessary. Sixteen charge-qualified frames fail full positive closure. The remaining 176 span the entire 28-dimensional kernel. With the four high pins only $E,U$ remain. At rank six charge and closure leave exactly the two original 5/9-edge frames. [charge.py](charge.py) builds the full orthonormal sets independently and checks all codes against the compatible-link enumeration, then constructs the positive closures and measures binary ranks. For the two banks, equality of positive closures is the stated algebraic admission test. It is silent about installed wires.

A linear charge screen on arbitrary tensors can be applied **before** testing reuse. It is not sufficient for a frame. After the screen the additional pair minima are 1 and 4, and arbitrary whole-selector minima 1 and 3 respectively. For the cube, pairs 01, 25, 34, 67 or selectors 3, 69, 105 work. [Exact counts](data/charge.json) use every residual support and all smaller subsets of the test menus. This comparison assumes the contraction is supplied or computed from observed tensor entries. Its acquisition is a separate charge. For a sparse reference graph all distinct triples containing a contact suffice to compute it. Repeated legs of the defect are zero.

### Two scalar experiments on the minimal positive bank

Take rank six with $B$ rows $(36,20,11,4,2,1)$ and $L=B$. Write the three physical positive profiles as $(a,b,c)$ and read
$$B(c,Q(La)Lb).$$
After basis success use **$(1,2,16)$ and $(45,1,27)$**. The twenty false products split into eight returning 10 and twelve returning 01. The true frames return 00. No single scalar works even with arbitrary inputs. For any selector at least three of six bits agree, so some false two-triple candidate passes the whole direction. After a supplied zero contraction, only false codes 656 and 800 remain, and one positive experiment **$(18,1,39)$** rejects both. A single test is necessary as these candidates really pass the preceding checks. The local costs are for scalar residuals. The first multiplication, preparation of its result for the second call, and comparison against the first are part of each experiment. The data legs are positive launches and a positive reader. Intermediate profiles may be general computed values.

[Cubic.obl](native/Cubic.obl) produces those input names' values by lawful positive additions, then computes both products and compares the residual for all twenty alternatives and the two actual frames. A quotient defect block is the XOR of a four-axis frame cubic and its complementary-triples cubic. This allows a native sum of ordinary local terms for every candidate, using computed profiles and cancelling duplicate terms. This is deliberately a simulator for adversarial candidates. Its redundant actors need not be a positive elementary frame, even when its output passes basis tests. No impossibility of computing a false product follows from its failure to arise from a single frame.
