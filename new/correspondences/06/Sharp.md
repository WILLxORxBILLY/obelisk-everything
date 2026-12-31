# A sharp reuse test without a basis-pass promise

[Certification-gap](Certification-gap.md) supplies the calibrated model, a 3/16 lower bound and the observed 27/64 in ranks five and six. [Reuse Theory §4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6f95c3d986176a3e70dc7fa84e260a01eb521373/new/reuse-rigidity/Theory.md) proves a sharper four-axis lemma **after** reuse on each orthonormal basis direction. We use its counting argument. The new step here is to cover **all** calibrated candidates. No axis tests are assumed or charged.

## Theorem A

Let V have binary dimension r with known symmetric metric g congruent to I, characteristic c, and one fixed symmetric trilinear C satisfying $C(x,x,z)=g(x,z)$ and $C(c,x,y)=g(x,y)$. Raise the last index to define $x*y=M_xy$. Put $K_x=M_x^2+M_x$. If C does not come from a frame, then for independent uniform inputs

$$
\Pr[K_x\ne0]\ge9/16,\qquad
\Pr[K_xy\ne0]\ge27/64,\qquad
\Pr[g(z,K_xy)\ne0]\ge27/128.
$$

All three constants are attained at **each** rank $r\ge5$. At smaller ranks there is no invalid calibrated candidate. These are optimal guarantees for the indicated uniform tests. We do not claim optimality among different experiments.

### Step 1. A hyperplane of passing selectors forces a frame

Write $Z=\{x:K_x=0\}$. Calibration gives commutativity, idempotent elements and self-adjoint multipliers. Also $M_c=I$ and $Z+c=Z$. Suppose $H\subset Z$ is a hyperplane. If c is outside H then Z is all of V. Otherwise the maps $M_h$ for $h\in H$ are commuting projections since polarization gives $K_{h+k}+K_h+K_k=M_hM_k+M_kM_h$.

Split V by these projections into simultaneous eigenspaces W. They are mutually orthogonal and nondegenerate, by self-adjointness and the direct sum into image and kernel at each step. On W the eigenvalue is a linear functional $\lambda$ on H. Write $c_W$ for the orthogonal projection of c. Since $h=M_h c$, the projection of H onto W lies in $\langle c_W\rangle$. As H has codimension one, $\dim W\le2$. A two-plane must have $c_W\ne0$, hence is nonalternating. A nondegenerate line is also nonalternating. Each W has an orthonormal basis, by peeling one norm-one vector and using the nonsingular complement if necessary.

In the union of these bases, the coordinatewise AND multiplication by h is exactly $M_h$, because h has constant coefficient $\lambda(h)$ on W. The difference of the two cubics is alternating by diagonal calibration, and zero whenever one input belongs to H. It factors through the one-dimensional quotient, hence vanishes. Thus C is a frame cubic. This argument is about a linear space of passes, not the linear span of an arbitrary passing set.

If Z does not span V, contain Z in a hyperplane H. For a nonframe at least one coordinate of K restricted to H is a nonzero polynomial of Boolean degree at most two. Its support is at least a quarter of H, by taking the finite difference on a maximal monomial. Therefore $|Z|/|V|\le3/8$. This case actually gives whole-map rejection at least 5/8.

### Step 2. A passing basis need not be orthonormal

If Z spans, choose **any** basis $b_i$ from Z for the proof. Keep the actual metric pairing throughout. Put
$$D_{ij,kl}=g((M_{b_i}M_{b_j}+M_{b_j}M_{b_i})b_k,b_l).$$
Within-pair symmetry and exchange of pairs follow by expanding as the sum of two pairings of products. The three pairings of four indices sum to zero because every term occurs twice. Repeated indices give zero. For the overlapping case, the commutator on $b_i$ equals $M_{b_i}^2 b_j + M_{b_i} b_j=0$. This uses the passing hypothesis on the chosen generator only. No coordinate dot-product substitution is legal in this basis.

Some D is nonzero, since otherwise all multipliers commute and the product is associative. The binary Boolean-ring representation then gives its atom frame. Indeed $ab=a$ orders elements by inclusion, multiplication is meet, $a+b+ab$ is join, and finite decomposition into disjoint minimal elements gives a basis by multiplication with each atom. Invariance makes distinct atoms orthogonal and nondegeneracy gives norm one.

Reorder a nonzero quadruple into two pairs so the two crossing matchings are marked. In $g(K_x b_k,b_l)=\sum_{i<j}x_ix_jD_{ij,kl}$, freeze all variables except the two pairs $s,t\in\mathbb F_2^2$. The four cross entries are the four bilinear monomials $s_i t_j$ up to permutation, plus affine functions. Of their fifteen nonzero combinations, nine have bilinear rank one and six have rank two. For $s^tAt+$ affine, summing its sign over s cancels unless $At$ equals the affine coefficient of s. The absolute bias is at most $2^{-\operatorname{rank}A}$. Thus their weights are at least four and six among the sixteen settings. Every nonzero four-bit response contributes eight ones in these combinations, so at least $(9\cdot4+6\cdot6)/8=9$ settings fail. This is the peer slice argument in a passing basis found existentially. A test never needs to find that basis.

### Step 3. Vector, scalar and sharpness

The bilinear form $g(y,K_xz)$ is alternating since
$$g(y,K_xy)=g(c,M_xy)+C(x,y,y)=g(x,y)+g(x,y)=0.$$
It is self-adjoint. A nonzero alternating matrix has rank at least two by restricting to any paired hit. A uniform y escapes its kernel with probability at least 3/4. A fresh uniform z detects any nonzero vector with probability 1/2.

For sharpness take rank five, start at the coordinatewise cubic and toggle the distinct triples of the tetrahedra on axes 0124 and 0134, summing overlaps modulo two. Each tetrahedron respects the unit since every pair occurs twice. This is quotient mask 3. The exact finite lemma in [checks.py](checks.py) constructs all sixteen products by toggling those tetrahedra and multiplying the resulting matrices. For this example 18 of 32 selectors have rank-two defect and the remaining fourteen have zero defect, giving 432 rejected pairs out of 1024. The aggregate counts are also independently reproduced by the [peer checker](certification-check.mjs). Appending ordinary one-coordinate products changes none of the probabilities and preserves both calibrations. At rank four the two possible forms are the identity and the four-column complement frame. Below four the quotient has no alternating triple.

### Operational sharpening

Uniformly sample x outside $\langle c\rangle$ and y outside $\langle c,x\rangle$. We removed only compulsory successes because $K_xc=K_xx=0$. The sharp vector rejection rate is now
$$p_r=\frac{27}{64}\frac{2^{2r}}{(2^r-2)(2^r-4)}.$$
It is 18/35 at rank five and 72/155 at rank six. The conditional constants are for this sampling rule. The second figure follows from $1728/(62\cdot60)$.

Let $u=x*y$ and $b=g(x,y)$. Its pairings with c,x,y all equal b. Use $r-3$ scalar coordinate completions to get u. Then $K_xy=x*u+u$ pairs to zero with c,x,y and also u, since $g(u,x*u)=g(x,u*u)=g(x,u)=b=g(u,u)$. Complete the remaining coordinates via binary elimination. This takes at most $2r-6$ cubic calls, or $2r-7$ if u is independent of the first three. For scalar-only rejection after retrieving u, one final cubic and a known pairing suffice. [residual](certify.py) implements the vector version. Each random trial is a one-sided falsifier under noiseless stable calibration. After n independent conditioned trials the maximum false-pass probability is $(1-p_r)^n$. It is a worst-case error guarantee, not a posterior probability of validity.

A post-fit check is different. Given a fixed proposed frame, the discrepancy from any different calibrated cubic is a nonzero alternating 3-form on $V/\langle c\rangle$. Uniform triples hit with probability at least $(7/8)(3/4)(1/2)=21/64$ by successive radical codimensions 3,2,1. Sampling only independent quotient triples divides this bound by $\prod_{j=0}^2(1-2^{j-(r-1)})$. The four-column complement attains it. This tests a **specific proposal** with one scalar call per triple. Use fresh validation after fitting and budget error across multiple proposals.
