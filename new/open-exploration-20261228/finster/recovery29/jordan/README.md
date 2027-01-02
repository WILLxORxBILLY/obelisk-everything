# 192 · How four balanced sites control an entire matrix contact graph

[Contact equation and full balanced classification 188](../../frontier28/lorentz/README.md) · [Plane dictionary 07](../../structure/planes/README.md) · [Product reduction 16](../../support/codes/README.md) · [Small-direction exclusion 74](../../consistency/packing/README.md) · [Independent finite checks](check.py) · [Exact controls](Contact.lean)

## 1. The global anchor theorem

Use a labelled tuple of **distinct trace-four shapes** in dimension four, signature $(2,2)$, with the matrix contacts
$$
 (X_iX_j-\lambda_{ij}I)^2=0,\qquad
 \lambda_{ij}=(\det X_i\det X_j)^{1/4}
 \tag{J}
$$
on the edges of either graph in 188. Thus W is the complete five-partite graph with parts of size two. D has the sixteen even sign words, adjacent at distance two. Only the designated **anchors** are assumed balanced, that is, $X_i=I+r_i U_i$ with a traceless Hermitian involution $U_i$. Here all sites are invertible, so $r_i>1$ on anchors. The remaining spectra and orientations are free.

* For W it suffices that one four-clique be balanced.
* For D take two five-cliques formed by the even neighbors of two odd words at distance two. Their intersection is an edge. Require this edge and **two further sites per clique** balanced, six sites in total. A different sufficient test is a balanced four-clique within such a five-clique, plus one balanced site outside the completed clique which sees three of its points with linearly independent spatial vectors (defined below).

Then every site is balanced in a **single** Clifford star. The entire tuple belongs to the classification of 188. For any iid weights, including zeros, $L\ge47/50$ at $\kappa=7/172$ with equality only at W or D up to common unitary. This is global in the unknown matrices, with no closeness assumption. The sufficient counts do not assert minimality. They use exact matrix equations, stronger than equal root moduli.

## 2. Local algebra without linearization

Take a balanced clique of four anchors, or a diamond (four anchors with at least five edges) already in a common star. Write the anchor shapes $I+G_j$ with $G_j^2=r_j^2I$ and $s_j=\sqrt{r_j^2-1}$. In the real Hilbert space of traceless Hermitian matrices with product $\tau(GH)=\operatorname{tr}(GH)/4$, call $G_j$ the spatial vector. On the span of the four, the ordinary Clifford identity $\{G,H\}=2\tau(GH)I$ holds. For a clique this follows directly on each pair since (J) makes both principal half traces $s_i s_j$ by 16. For a star it holds by construction. Their augmented vectors $w_j=(G_j,s_j)$ have squared length one and edge product $-1$ with the last coordinate subtracted.

An invertible unknown adjacent to all four, divided by its positive fourth determinant root, is denoted X. Write $P=(X+X^{-1})/2,\ Q=(X-X^{-1})/2$. The identity $Z+Z^{-1}=2I$ for $Z=X(I+G_j)/s_j$ is equivalent to (J). Its Hermitian and skew parts give
$$
 2Q+\{P,G_j\}=2s_j I,\qquad [Q,G_j]=0. \tag{1}
$$
Taking traces shows $s_j$ is affine in $G_j$ with the same affine functional on all four.

The four $w_j$ are affinely independent. Three that form a triangle have nonsingular Gram $2I-\mathbf1\mathbf1^t$. If the fourth were an affine combination of these three, products with the two vertices it also touches force their two coefficients to vanish. This repeats the third vertex, excluded by hypothesis. By the trace observation the $G_j$ are also affinely independent. Their linear span has dimension three or four.

In dimension three a linear relation on $G_j$ must have nonzero coefficient sum. Applying that relation to (1) forces Q scalar. In dimension four use four orthonormal Clifford generators. Their sixteen ordered subset products are trace orthogonal, since each nonempty monomial anticommutes with some generator and hence has trace zero. They span the full complex matrix algebra, so its commutant is scalar. Thus Q is scalar in either case. Now $P^2=I+Q^2$ and signature $(2,2)$ force P to have two eigenvalues of each sign and to be traceless. The shape before determinant normalization is balanced. This argument does not need a prior choice of star in the clique case.

If the four already lie in one star, this balanced shape also belongs to it. In coordinates with Clifford generators $\Gamma_1,\dots,\Gamma_5$ the traceless Hermitians split as vectors and bivectors $i\Gamma_a\Gamma_b$. The scalar anticommutator of P with each of three independent vectors rules out a bivector component. In an adapted orthonormal basis the bivector must contain the first index in each term, then the second, then the third. This follows since the surviving triple products in the anticommutator are trace orthogonal and traceless. No two-index term qualifies.

## 3. Propagate on the actual joint graph

In either graph a four-clique of the indicated kind now completes to a balanced five-clique by (1). By [188 §2](../../frontier28/lorentz/README.md) its planes meet on one common line, giving the star. On W each remaining vertex is adjacent to four vertices of this clique.

For D use the two completed cliques. They share two planes meeting in a unique line, so the stars agree. In the alternative test a further balanced vertex meeting three linearly independent spokes must belong to their star. Otherwise it meets each in a line away from the center and its image modulo the center contains three independent directions, impossible for a plane.

Translate the D labels by the odd center of the first clique. The first clique now consists of the five singleton subsets. The added balanced vertex is a triple. This also applies to any of the three new vertices from the second clique. Any triple sharing two indices with the known triple sees that triple and its own three singletons. The four contain a diamond, so (1) applies and the new vertex joins the star. Consecutive single-index swaps connect all triples. The last vertex, the set of all five indices, sees every triple, including a four-clique on any four indices. This proves the theorem. The graph reader verifies these closures exhaustively over four-cliques in the designated five-cliques and over triple choices.

## 4. Singular alternatives and a one-law price inequality

Dropping invertibility changes the answer. Fix a Clifford star. For any **singular** site X adjacent to full-rank balanced sites $Y_j=I+\Gamma(v_j)$ in it, (J) gives $XY_jX=0$. Thus every compression of $Y_j$ onto the range of X is zero. For a unit vector u therein put $n_k=u^*\Gamma_k u$. This is a unit five-vector. Indeed the rank-two projector onto the $+1$ space of $\Gamma_5$ and its negative partner split u into two components. The four off-diagonal blocks of $\Gamma_1,\dots,\Gamma_4$ applied to the second component are a real orthogonal basis of the first complex two-space of equal lengths (unless the second component vanishes). Thus $\sum_{k\le4}n_k^2$ is four times the product of the two squared component norms. Adding $n_5^2$ gives one. Equivalently $\Gamma(n)u=u$.

Here $n\cdot v_j=-1$ for every neighbor. If their spatial span has dimension at least four the possible unit n form at most two points, so by connectedness of the unit sphere in the range of X, n is fixed. The same holds for four affinely independent spatial vectors, since the common equation $n\cdot v_j=-1$ then forces linear independence. Consequently X is supported on $P_n=(I+\Gamma(n))/2$.

**Joint price theorem, no graph assumed.** Take any independent law on a balanced Clifford star with arbitrary admissible radii together with any law of trace-four Hermitians supported on the signed planes $P_n$ of that star. In the same probability measure replace each plane-supported point by $2P_n$. This operation cannot raise the normalized crossing price, and lowers it strictly at finite price if any nontrivial replacements have positive measure. There is no centering or sign symmetry requirement. It includes arbitrary splitting of the positive block through collapse, indefinite rank two with unbounded spectral size, and every positive rank-one point in the ambient space.

Write $X=2P_n+Z$, $Z=P_n Z P_n$ traceless. Since $P_n\Gamma(v)P_n=(n\cdot v)P_n$, Z is orthogonal to the scalar and vector parts. Against any balanced Y the nonzero roots of XY are those of X on the plane multiplied by $1+n\cdot v_Y$. Against any other plane-supported site the product has at most two nonzero roots. For either type, $M^2\le Q/2$ for the mean and mean square root moduli. Hence
$$
 C=.86Q-.72M^2\ge Q/2\ge \tau(XY)^2 .
$$
The projected costs equal the squared normalized product trace whenever at least one point is replaced, by the Clifford block formula. In a mixed pair that trace is unchanged. For two plane-supported sites the difference is bounded below by
$$
 2(1+n\cdot n')\tau(ZZ')+\tau(ZZ')^2 .
$$
Only the **joint law** pays the signed term. Let $\rho$ be the subprobability of plane-supported points. Integrating gives the lower bound on the price drop
$$
 2\Big\|\int(1,n)\otimes Z\,d\rho\Big\|^2+
 \Big\|\int Z\otimes Z\,d\rho\Big\|^2 ,
$$
with normalized trace inner product on Hermitians. The last term vanishes only for $Z=0$ almost surely. For unbounded support truncate the whole law to bounded norms without renormalizing and pass by monotone convergence of both prices. The last term is the increasing integral of a square and the truncated signed term is nonnegative, retaining strictness.

## 5. A global singular extension and exact counterexamples to spectral rigidity

Suppose **one site, or two nonadjacent sites**, are singular and all others balanced and invertible. Keep the distinctness and edge hypotheses of §1. Then $L>.94$. The same proof allows clouds sharing a fixed plane per singular slot.

Indeed, the remaining D sites lie in one star since the unaffected five-cliques cover them and are connected by shared edges (checked for both deletion patterns in the reader). For W, each surviving clique selecting one from four intact groups has spatial rank four. Otherwise its augmented vectors span the full three-dimensional spatial span plus time since their Gram has signature $(3,1)$. The singular contact supplies a purely spatial vector with products $-1$ against all four, by taking the pure-state expectations on the three orthonormal Clifford coordinates in the span. Its spatial projection onto the three-space cannot equal the unique vector there plus time with these products, namely half the sum of the four augmented vectors, which has square $-2$. Thus the four planes are a star by the incidence argument of 188, and single sign flips connect the cliques by shared edges. Any surviving fifth-group site joins that star by its balanced five-clique. The same rank argument applies on D to any four-clique neighboring a deleted site, of which there is always one unaffected because the deletions are nonadjacent.

Section 4 puts every singular site on a plane $P_n$. Replace it by $2P_n$. The projected shape has (J) with all its neighbors by their zero compression.

If these projected shapes are distinct use 188. The singular sites exclude equality with positive weight, and dropping a site also excludes equality. If the two projected shapes agree, W is covered by [74](../../consistency/packing/README.md) on at most nine balanced points. For D such agreement is impossible, as follows.

Every surviving D vertex neighbors at least one of the two deleted ones, since distance-four pairs form a triangle-free graph. Thus for a common projected direction n all surviving $v_i=-n+u_i$ with $u_i\perp n$. The vectors $(u_i,s_i)$ have square zero in signature $(4,1)$ and edge product $-2$. Choose the untouched eight-point face opposite the bit shared by the two deletions. Its four opposite pairs have mutually perpendicular nonzero half-differences, perpendicular to every center. Each half-difference is spacelike since its perpendicular contains a triple with timelike sum. The common perpendicular is timelike one-dimensional, so the four centers coincide with square $-2$. In Lorentz coordinates the eight vectors are $(\pm\sqrt2 e_i,\sqrt2)$. Each of the other six vertices sees one per pair. At time r its four spatial coordinates must therefore be $\epsilon_i(r-\sqrt2)$ for its four incident signs. The null condition gives $r=2\sqrt2/3$ or $2\sqrt2$. Two adjacent such vertices (they exist) share precisely two of their choices, by counting single bit flips in four bits. Their spatial dot vanishes, yet the product of the two times cannot be two, a contradiction.

**Realized failure of unconditional balanced rigidity.** For W choose $v_i=e_5\pm\sqrt2 e_i$ for $1\le i\le4$, and for the missing fifth group take two different trace-four Hermitians on $P_{-e_5}$, for instance rank one and rank two indefinite. All eight other sites have $s_i=\sqrt2$ and zero compression to this plane.

For D choose the all-plus vertex and the unit spatial direction u of that vertex. Apply the Lorentz boost along u with hyperbolic cosine $5\sqrt{10}/14$ and sine $3\sqrt6/14$ to the other fifteen standard augmented vectors of 188. On the ten neighbors the new spatial u component is 1. On the five nonneighbors it is $-3/7$. Their times are respectively $2\sqrt{15}/5$ and $8\sqrt{15}/35$. Complete the missing slot by any trace-four Hermitian on $P_{-u}$. In both examples all prescribed products satisfy (J), while the new spectra need not be balanced. The actual costs are excluded by the theorem, not used to infer a cheaper law.

[Exact replay](verify.sh) runs an exhaustive graph control and independent complex matrix products of every edge for the two examples. It also exhibits a negative pair payment with positive iid payment, checks scalar Lean lemmas, and requires a broken contact to fail. For fixed dimension, given all calibrated matrices the anchor sweep can be done with a fixed finite table. The joint Gram correction uses a linear number of arithmetic operations on an explicitly weighted population via the two moment sums. No contact acquisition, shared random draw or physical realization is postulated. The unresolved case still includes tuples with no balanced seed and general populations paying low price without exact (J).

## 6. Quantitative converse for approximate rows

Even without (J), the same algebra yields a row constraint for every invertible unknown and every balanced anchor quartet as in §2 **provided their spatial vectors are affinely independent**. This is an additional condition off the exact graph. Normalize the unknown as before, let $t=(\det X_{\rm raw})^{1/4}$, and write $p,n$ for half the two eigenvalue gaps within the positive and negative blocks of the trace-four shape. Set $Z_j=X(I+G_j)/s_j$ and
$$
 D_j=s_j(Z_j-I)^2 Z_j^{-1},\qquad Q_0=Q-\tau(Q)I.
$$
If spatial rank is four, let c be the smallest singular value of the four columns $G_j$ in spatial coordinates. In rank three let $c=1/\|\alpha\|_2$ where $\sum\alpha_j=1,\ \sum\alpha_jG_j=0$. Both constants are positive. Then
$$
 \boxed{\sum_{j=1}^4\|D_j\|^2\ \ge\ 4c^2\|Q_0\|^2\ \ge\ \frac{c^2}{2t^2}(p^2+n^2).}
$$
All matrix norms here are normalized Hilbert–Schmidt. In rank three, take the traceless part of $\sum\alpha_jD_j=2Q-2(\sum\alpha_js_j)I$ and use Cauchy. In rank four, discard the Hermitian part and bound the commutator sum below by $c^2$ times the commutator sum against the four orthonormal generators. Each nonconstant Clifford monomial anticommutes with at least one generator. For a fixed generator its nonzero commutator images are twice distinct orthonormal monomials up to phases. This proves the first inequality. For the second, the scalar function $(x-x^{-1})/2$ has derivative at least $1/2$ on each sign interval. Subtracting separate block means only reduces the variance, and the two within-block differences are at least $p/t,n/t$.

In particular if each of four fixed anchors has mass at least b in the independent shape law, the actual mean squared directed residual on those partner slots is at least $bc^2/2$ times the integral of $(p^2+n^2)/t^2$ over invertible roots. This estimate has no perturbative cutoff. It requires the matrix residual and cannot be substituted into a price bound without a further payment. Even at the W spectrum, two different signed shapes on opposite rays have normalized product $-I$, positive residual and exactly zero excess over their determinant floor.
