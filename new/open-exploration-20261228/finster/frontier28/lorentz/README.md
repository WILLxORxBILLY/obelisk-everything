# 188 · Complete contact geometry and the price of joint deformations

[Rank certificate](rank/README.md) · [Scalar dual](dual/README.md) · [Two-plane dictionary 07](../../structure/planes/README.md) · [Block formula 16](../../support/codes/README.md) · [First-order rigidity 17](../../support/split/README.md) · [New spectral comparison 186](../spin/README.md)

## 1. Which contacts persist?

Use trace-four representatives of positive-trace shapes. Take a labelled tuple indexed by **W** (the ten signed axes in five dimensions, edges between different axes) or **D** (sixteen even sign strings of length five, edges at Hamming distance two). Impose exactly the following matrix equation on each edge
$$
 (X_iX_j-\lambda_{ij} I)^2=0,\qquad
 \lambda_{ij}=(\det X_i\det X_j)^{1/4}\ge0. \tag{J}
$$
All base contacts satisfy it. This condition is stronger than paying the determinant floor. Four equal moduli need not even be real. No assumption on a nonedge is made.

**Global theorem for balanced spectra.** Let all labelled shapes be distinct, balanced, at arbitrary radii and orientations. If (J) holds then (including the reflection option below), after one common unitary, the entire tuple has the form
$$
 X_i=I+\Gamma(v_i),\qquad
 w_i=(v_i,s_i)=\Lambda(v_i^0,\sqrt q),\qquad s_i\ge0,\quad
 \Lambda\in O(5,1).
$$
Here $\Gamma$ is a five-generator Clifford star, $(q,N)=(1,10)$ or $(3/2,16)$, $a=1+q$ and $v_i^0$ are the signed axes scaled by $\sqrt2$ or the sign strings divided by $\sqrt2$. For D the input list may also have one vertex or two mutually nonadjacent vertices reflected as specified in §4. Conversely every such tuple works. The Lorentz form here is a coordinate device for the product discriminant. No spacetime structure is assigned to the primitives.

**Local theorem for all spectra.** In a neighborhood of the original tuple, (J) alone already forces this form even allowing arbitrary spectral splitting. The local solution manifold has dimension exactly twenty. In particular, of the thirty first-order freedoms in 17, all ten genuine split modes are lost under exact persistence. Populations of small clouds with (J) almost surely between adjacent clouds reduce to single sites.

**Global price theorem.** Over the entire displayed family, with any site probabilities including zero, the independent price satisfies $L\ge47/50$. Equality requires the undeformed frame up to congruence and uniform probabilities. This covers coherent variations of all radii out of the band in 186, through arbitrarily large radii. There is a second price consequence of the dual that requires no adjacency at all (§6).

These are assertions about populations carried by such tuples, or extensions by labels of zero mass. One cannot apply them to arbitrary mixtures of different tuples. The missing premise in an unrestricted application is a mechanism forcing the simultaneous equations, or a quantitative substitute with enough reserve to cover the other interactions.

## 2. The edges force one common star

Write $X_i=I+r_i H(U_i)$, $r_i\ge1$ with unit simple bivector $U_i$ and $s_i=\sqrt{r_i^2-1}$. In the two principal blocks the product has half traces $1+r_i r_j(m\pm d)$ and determinant $s_i^2s_j^2$. By Cayley–Hamilton, (J) is equivalent to both half traces equalling $s_i s_j$. Thus $d=0$, the planes meet, and the vectors $(r_i U_i,s_i)$ have squared norm 1 and edge inner product $-1$ in the form spatial dot minus time product. Parallel or antiparallel bivectors on an edge are impossible. The parallel case fails the trace equation, the opposite case forces both times zero and opposite vectors, impossible with a common neighbor.

Every five-clique has Gram matrix $2I-\mathbf1\mathbf1^t$ of signature $(4,1)$, hence spatial span at least four. Pairwise meeting planes either share a line or lie in a three-space by [187](../native/README.md). The latter has bivector dimension three. Each clique therefore has a unique common line. Cliques overlapping on an edge have the same line.

For W use the cliques selecting one sign per axis, connected by single flips. For D take the five even neighbors of each odd vertex in the ordinary five-cube. Two odd vertices differing in two positions give cliques sharing an edge, and these moves connect all odd vertices. Both covers include every label. The star therefore applies simultaneously. We may identify its spatial coordinates with $\mathbb R^5$ by one rotation of the six-space, implemented on the lift by one common unitary. It remains to recover all missing inner products of unit spacelike vectors in $\mathbb R^{5,1}$.

## 3. Recovering the Gram matrix

Call a pair **ordinary** if it is a nonedge with inner product $-3$. Consider any complete multipartite subgraph with four or five groups of two points. Write a group as $c_i\pm b_i$. The nonzero $b_i$ are mutually orthogonal and perpendicular to every center, including their own by equal lengths. Distinct centers by index have product $-1$. Each $b_i$ is spacelike. Its perpendicular contains a triangle from the other groups whose sum has negative norm. The group is ordinary exactly when $c_i^2=-1$ since $c_i^2+b_i^2=1$.

For W there are five such groups, leaving one timelike dimension for the centers. They coincide with a unit timelike vector. This proves every missing entry.

For D fix a coordinate and its sign. The eight vertices in that face are four groups, paired by complementing the remaining four coordinates. Centers lie in a space of signature $(1,1)$ and at least three coincide with a unit timelike T. Indeed if all centers are proportional the products force this. Otherwise two independent centers determine the other two uniquely by their products. Those two equal T with $T^2=-1$. The first two are $T+\alpha E,T+\beta E$ for a unit spacelike E perpendicular to T, so $\alpha\beta=0$. Thus at most one pair per face is exceptional. Each nonedge belongs to exactly one of the ten faces.

## 4. The exceptional face and the reflected vertex

Suppose a fourth group is exceptional with points $T+A_\pm$, $A_\pm=\alpha E\pm b_4,\ \alpha\ne0$, $|A_\pm|^2=2$. Each opposite-face vertex x is adjacent to one point of each group. Label x by these four choices $\epsilon_i=\pm1$. These are eight different patterns forming a whole parity class. Indeed the distance-one incident sets in the remaining four bits intersect in two points for two opposite-face vertices at distance two, and are disjoint for vertices at distance four. Thus adjacent patterns differ in two slots and nonadjacent ones in all four.

Write $r=-x\cdot T$, $e_i=b_i/\sqrt2$ for the first three groups. Then
$$
 x=rT+\frac{r-1}{\sqrt2}\sum_{i=1}^3\epsilon_i e_i+Z,\qquad Z\cdot A_{\epsilon_4}=r-1
$$
where Z lies in the Euclidean plane of $E,b_4$. Its three other products with the first three groups are all $1-2r$. Call x good if $r=2$. Every bad x consumes at least three exceptional pairs across the faces. All cross-face nonedges belong to the eight faces of the remaining coordinates, at most one exception each. Thus at most two vertices are bad.

For good x, $|Z|^2=7/2$. Good points with the same last sign have identical Z since their first three patterns differ in two places and their product is $-1$. There are at least two good points for each last sign. Good points of opposite last sign joined by an edge give $Z_+\cdot Z_-=5/2$ since just one of the first three signs differs. Such an edge exists because only one opposite-sign point per vertex is a nonneighbor. Write $Z_\pm=C\pm B$ with $C\perp B$, $|C|^2=3$, $|B|^2=1/2$.

Any bad vertex has a good neighbor of each last sign. Taking both products determines
$$
 Z=(2r-1)C/3+\epsilon_4(r-1)B .
$$
The norm equation gives $7r^2-16r+4=0$, so a bad vertex has $r=2/7$. Then $Z\cdot A_{\epsilon_4}=-5/7$ together with $Z_{\epsilon_4}\cdot A_{\epsilon_4}=1$ gives $\epsilon_4 B\cdot A_{\epsilon_4}=1$. This **saturates** Cauchy, forcing $A_{\epsilon_4}=2\epsilon_4 B$. Both signs cannot be bad since $A_++A_-\ne0$. An opposite-face nonedge from a bad vertex therefore ends at a good one. Its product is $1-2r=3/7$ by substitution. Distinct bad vertices would consume two different exceptions inside that face, impossible.

If there is a bad vertex, name its last sign plus. Then $A_+=2B$, and $A_-$ has squared norm two with $(C-B)\cdot A_-=1$. The two solutions are $-2B$ (excluded) and $(4C+10B)/7$. Direct substitution gives the following complete list.
* The bad vertex and $T+A_-$ are nonadjacent with product $-51/49$.
* Every other nonedge through either of them has product $3/7$. For the bad vertex these are the first three groups and its opposite in its own face. For $T+A_-$ they are its group partner and the three good plus-sign points.
* All remaining nonedges are ordinary.

It remains to consider configurations in which **no exceptional face has a bad opposite point**. The opposite face of any exceptional face now has all nonedges ordinary, by $-4-3/2+5/2=-3$. Thus at most one pair per coordinate is exceptional. The only possible cross exceptions from the chosen face involve the fourth group. For each last sign either all four of its cross nonedges to this group are ordinary or all four exceptional, since Z is constant there. If both signs were ordinary then $Z_\pm\cdot(A_++A_-)=0$ for both independent vectors, impossible since $\alpha\ne0$. At most four cross exceptions are possible. Hence exactly one sign gives all four, and these share one vertex of the fourth group. Together with the original exception these are exactly the five nonedges through one vertex.

In this last case the other fifteen have their standard Gram matrix and span $\mathbb R^{5,1}$. Indeed affine functions on the signs have positive definite mean square even after deletion of one site, by orthogonality of the constant and five coordinates and squared evaluation norm six versus sixteen. Align them by an isometry. Write $(v,\sqrt q)$ for the missing standard vertex. Its ten neighbors span the perpendicular to $A=(v,1/(2\sqrt q))$ since their spatial vectors have fixed dot $1/2$ with v and their differences span its four-dimensional perpendicular by exchanging flipped indices. The norm and ten products therefore allow only the original vertex or its reflection
$$
 R=(v,\sqrt q)-\tfrac{12}7 A=(-5v/7,3\sqrt q/7).
$$
This has product $3/7$ on all five exceptional nonedges. Reflecting **two** nonadjacent vertices by their respective formulas gives exactly the preceding bad-vertex list including $-51/49$. The fourteen unaltered vectors still span by the same evaluation bound ($12<16$). Thus in every case the full Gram matrix determines the tuple up to isometry. The spanning argument for W is immediate. All three D patterns exist with positive times.

## 5. Local exact rigidity even for split matrices

At the standard tuple use the space of N trace-four Hermitian matrices, dimension $15N$. Invertibility and the signature restriction are open there. The real and imaginary entries of (J) are smooth functions near the base. Their [certified Jacobian ranks](rank/README.md) are $130,220$, respectively, for the ten- and sixteen-site tuples. More precisely the modular minors give those lower bounds. There are twenty independent genuine deformations.

* Fifteen come from common unitary conjugation since the generators have scalar commutant. Ten of these are the spatial rotations.
* Five more come from boosts, the time-space generators of $O(5,1)$. A velocity b gives $\dot v_i=\sqrt q\,b,\ \dot s_i=b\cdot v_i^0$, so the mean matrix variation distinguishes these five from conjugation.

All preserve (J) by §2, proving the matching rank upper bound. Pick that many independent scalar equations. Their zero set near the base is a smooth twenty-dimensional manifold by the implicit function theorem. Our unitary and boost parametrization maps a neighborhood of zero onto a relative neighborhood in this manifold by the inverse function theorem. Thus **all** nearby solutions lie on it, including those initially allowed arbitrary splittings. This is a qualitative neighborhood, with no claimed radius. Contrast the weaker first-order price test of 17, which keeps thirty freedoms.

For a family of independent clouds supported in sufficiently small neighborhoods, use Fubini to pick one sample per site satisfying the equations and with the option to replace any one by almost every draw there. With partners fixed the one-site rank is fifteen by the same certificate. A local inverse using the partners as parameters gives single-site uniqueness throughout smaller neighborhoods. Each such cloud is therefore a point mass in shapes. The argument requires all sites available, and says nothing about identity of the producing records.

## 6. A spectral test with no geometry or contact premise

For any trace-four shape let $g_i=\sqrt{\det X_i}$. For a list of at most N actual sites with iid weights $p_i$, use the determinant floor and retain the diagonal,
$$
 L\ge .14\Big(\sum p_i g_i\Big)^2+4\sum p_i^2(1+g_i). \tag{D}
$$
This even permits arbitrary split spectra. Indeed write the four eigenvalues as $1+R\pm p$, $1-R\pm n$ with $R\ge1$, $0\le p\le1+R$, $0\le n\le R-1$, grouping zeros as needed. Put $W=R^2-1$. The self cost minus $.14g^2+4(1+g)$ is
$$
 .14(W^2-g^2)+4(W-g)+
 \sum_{\sigma=\pm}[2.58(R+\sigma)^2-.72(1+R^2)]p_\sigma^2
 +.43(p^4+n^4)-.18(p^2+n^2)^2
$$
with $p_+=p,p_-=n$. The positive coefficient is positive, the negative-block coefficient exceeds $-2$ by completing the square. For $R>1$, $4(W-g)\ge2(R+1)n^2/(R-1)$ by the square-root tangent. At $R=1$, $n=0$. The quartic is at least $.07(p^4+n^4)$. Hence the diagonal comparison is strict under any nonzero splitting.

Set $h=8a/N+.28q^2$ (here $h=1.88$ in both cases) and $F(g)=[h-.28qg]_+^2/(16(1+g))$. Tangent the first square in (D) at q and minimize the resulting scalar quadratics independently over nonnegative masses after subtracting $h\sum p_i$. This gives
$$
 L\ge h-.14q^2-\sum_i F(g_i).
$$
Thus the spectral condition $\sum F(g_i)\le4a/N$ suffices on its own, independent of directions and even in the presence of splitting.

In particular suppose on N slots, allowing zeros of mass, the determinants alone satisfy
$$
 g_i=q(1+zY_i)^2/(1-z^2),\quad 0\le z<1,\quad
 |Y_i|\le\sqrt{a/q},\quad E Y=E Y^3=0,\quad E Y^2=a/(5q),
$$
with $E Y^4\le4418/11637$ additionally for D parameters. Here the expectations are uniform **over slots**, irrespective of the population weights. The [sharp dual](dual/README.md) proves the condition, strictly at nonzero z. At zero equality requires uniform weights by strict convexity and zero splitting by (D), hence W or D by [14](../../support/triples/README.md) on the respective shell. The sharpness result in the dual is for the scalar test, not for actual variational defeat.

This covers every standard Lorentz image. The time row of the isometry gives $s_i=(\sqrt q+z\,u\cdot v_i^0)/\sqrt{1-z^2}$ with u a spatial unit vector (the time orientation follows by the sum of times). Take $Y_i=u\cdot v_i^0/\sqrt q$. The moments follow by isotropy and sign cancellation. For D the first four coordinate sign moments are those of independent signs, so $E(Y\sqrt{q/a})^4=(3-2\sum u_j^4)/25\le.104$, below $4418/32325$. Thus **even replacing all the orientations and splitting the eigenvalues while preserving the determinant list cannot lower the standard population below the crossing**.

The same proof works whenever an atomic sublist alone pays the dual while remaining sites have $g\ge h/(.28q)$, even with diffuse remaining mass. Use the tangent of the total determinant expectation and retain self excess only on the sublist. The remaining mass contributes a nonnegative linear term after subtracting h. For arbitrary physical traces normalize on positive traces as in 186, restoring their positive second moment squared. On a finite shape list any infinite trace second moment gives infinite cost by a diagonal term. The extra high-determinant tail is controlled by the determinant floor.

## 7. The two additional D families

The scalar test in §6 can fail after reflection. For instance at the unboosted single reflection $g_R=27/98<q$, so replacing one term strictly raises $\sum F$. Instead use all interactions changed by a reflection with the unreflected sites. On each of its ordinary-site distance-four pairs the Lorentz product is $3/7$. The actual hinge over the floor is
$$
 (1+3/7)(1+3/7+2s_Rs_i)=100/49+20s_Rs_i/7 .
$$
With two reflections these sets of ordinary neighbors are disjoint because the distance-four graph has no triangles. We may drop the excess on the pair of reflections. The [integer proof](mirror/README.md) retains the reflected masses as free variables while completing the other squares. It proves strictly $L>.94$ on both entire families including the singular endpoints and arbitrarily large boosts. This closes the converse for every balanced tuple satisfying (J).

**Scope.** The local theorem uses full differential rank, the global classification uses incidence and a form of index one, and the price proof uses the supplied spectral objective and the actual weights twice. Having one of these ingredients does not supply the others. There is no assumption that a comparison schedules its repetition or measures a calibrated matrix. The noncompact coordinate changes here are comparison parameters only.

[Exact instances](instances.py) independently check the actual four-by-four Clifford product identity and (J) for each pair type and sum all ordered pairs for all [57 patterns](patterns.csv) at zero boost. The uniform normalized prices are $47/50$, $571307/548800$ and $74299/68600$ for zero, one and two reflected vertices. [Lean](Contact.lean) verifies the scalar obstruction, saturation, two-case split and price inequalities. The geometric classification and inverse-function argument are written proofs. [Full replay](verify.sh).
