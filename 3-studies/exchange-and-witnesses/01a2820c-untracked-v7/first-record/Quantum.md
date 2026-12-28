# Which distinction is forced by minimum quantum dimension?

[Rotate the five-mark realization](index.html#quantum) · [Decode its distinguished mark](index.html#decode) · [Hide it with shared randomness](index.html#mix)

## Statement and scope

Let $n\ge5$, $m=\binom n2$. Use the anonymous reconstruction to label the two fields by the same unordered pairs. A single quantum implementation prepares a density matrix $\rho_e$ on a common complex space of dimension $d$ and tests an effect $0\le F_f\le I$ of the opposite site. Require only

$$p_{ef}=\operatorname{tr}(\rho_e F_f)>0 \quad\Longleftrightarrow\quad e\cap f\ne\varnothing.$$

The choice to implement incidence by quantum probabilities is additional. No probabilities, preferred mark, basis, real coordinates, sharp projectors or test outcomes have been supplied. The use of **one** fixed preparation and test family excludes a free common seed. We treat such a seed separately below.

* Minimum dimension is $n-2$. At this minimum all states and effects have rank one. Even without calibration the probabilities determine a configuration of $n$ nonzero planar vectors summing to zero, up to a common similarity. This configuration must distinguish some relations among marks.
* If each matching test accepts its own preparation with certainty, exactly one mark is distinguished in every minimum implementation. It can be decoded from triangle sums. No choice of which mark is forced by the unweighted relation.
* Mark-symmetric probabilities require at least $n-1$ dimensions for a single fixed implementation. The normalized incidence differences attain this. An external common seed lets dimension $n-2$ suffice for averaged symmetry. At the least possible average overlap in that dimension, symmetric averaging forces a uniform hidden mark.

These are exact finite-dimensional statements. Small unexpected probabilities where zeros are required change the premises.

## 1. Dimension and forced purity

Use distinct anchors $a,b$ and the $n-2$ left offers $\{a,i\}$ and right offers $\{b,j\}$ on all remaining marks. Their support matrix is the identity (`minor` in [Lean](FirstRecord.lean)). For positive operators, zero trace product means orthogonal supports, since the trace is the squared Hilbert–Schmidt norm of the product of their positive square roots. Choose one state support vector at each index on which its matched effect acts nontrivially. Applying each effect in turn to a linear dependence shows independence. Hence $d\ge n-2$.

More generally a star on any proper subset of $t$ marks supplies $t-1$ independent state directions. Pair its leaves with a common outside mark for the tests. The same statement holds with the roles reversed. In dimension $n-2$ the sites disjoint from any fixed edge span at least $n-3$ dimensions by using the other $n-2$ marks. Both its state and effect must separately fit in a one-dimensional orthogonal complement on their respective sides. Each is nonzero. This proves rank one without a purity assumption.

For attainment use a regular simplex of $n-1$ vertices centered at zero in $\mathbb R^{n-2}$ and add the center as the last point. Use each edge difference as a ray for both preparation and test. Distinct simplex vertices have a common negative inner product. The differences of disjoint edges are orthogonal, while every adjacent pair has nonzero inner product. For $n=5$ this is a tetrahedron and its center. The symmetric positive semidefinite minimum rank for the corresponding Johnson graph is a known result, including this rank formula. See [*Minimum number of distinct eigenvalues of distance-regular and signed Johnson graphs*, Theorem 25](https://arxiv.org/pdf/2411.00250). The direct argument also covers separate state and effect families.

## 2. Every minimum realization has a dependence vector

Write $u_{ij}$ for a nonzero column spanning the state ray, and $b_{ij}$ for a linear functional representing the effect up to a positive scalar. Three edges of a triangle span at most two state dimensions, because opposite tests on the other $n-3$ marks have rank at least $n-4$. Any two incident states are independent by the proper-star test. Thus the three rays lie in a plane, with every pair a basis.

Choose mark $n$ temporarily as origin. Pick $x_i$ on ray $in$ and $x_n=0$. Then $u_{ij}$ for $i,j<n$ has direction $x_i-g_{ij}x_j$ with nonzero $g_{ij}$ and $g_{ji}=1/g_{ij}$. Every three of the $x_i$ for $i<n$ are independent by the star test on four marks. Linear dependence on the triangle $ij,jk,ik$ forces $g_{ij}g_{jk}=g_{ik}$. Rescale $x_i$ simultaneously so every $u_{ij}$ has direction $x_i-x_j$. For instance take one reference $r$ and multiply $x_i$ by $g_{ri}$, setting $g_{rr}=1$.

The $n$ points are affinely dependent in dimension $n-2$, and every $n-1$ are affinely independent by the same star argument. Thus there is a unique projective vector $\lambda$ with

$$\sum_i\lambda_i x_i=0,\qquad \sum_i\lambda_i=0,\qquad \lambda_i\ne0.$$

The functional $b_{ij}$ takes one common value on all $x_k$ outside $i,j$ by disjointness. Subtract this common value from its affine evaluations. The two remaining evaluations are proportional to $(\lambda_j,-\lambda_i)$. Nonzero acceptance at the matched site gives $\lambda_i+\lambda_j\ne0$. Conversely any such dependence vector works. Map the sum-zero subspace of $\mathbb C^n$ to its quotient by the line $\mathbb C\lambda$, use differences of the coordinate vectors, and use the functionals $\lambda_j e_i^*-\lambda_i e_j^*$, which annihilate that line. Normalize state vectors and scale each effect into the unit interval.

## 3. The difference is visible in the probabilities

Write $d_i=1/\lambda_i$. There are positive row and column scales $r_e,s_e$ such that, for distinct $i,j,k$,

$$p_{ij,ik}=r_{ij}s_{ik}|d_i|^2,\qquad p_{ij,ij}=r_{ij}s_{ij}|d_i+d_j|^2.$$

This follows from the preceding evaluations by absorbing $|\lambda_i\lambda_j|^2$ into the column factor. Define

$$
X_{ij,ik}=\sqrt{\frac{p_{ij,ik}p_{ik,ij}}{p_{ij,ij}p_{ik,ik}}},\qquad
L_{i|j}^2=\frac{X_{ij,ik}X_{ij,i\ell}}{X_{ik,i\ell}}
=\frac{|d_i|^2}{|d_i+d_j|^2}
=\frac{|\lambda_j|^2}{|\lambda_i+\lambda_j|^2}.
$$

The auxiliaries $k,\ell$ are distinct and outside $i,j$. They drop out. So do all positive row and column gains. Recover relative radii from $L_{i|j}^2/L_{j|i}^2=|\lambda_j|^2/|\lambda_i|^2$. Recover $|\lambda_i+\lambda_j|^2$ and subtract the two squared radii, then divide by two. This gives the entire real Gram matrix $\Re(\overline{\lambda_i}\lambda_j)$ up to scale. Its rank is at most two since each complex number is a planar vector.

Full invariance under arbitrary mark permutations would make the diagonal constant and the off-diagonal constant. Since the vectors sum to zero, a nonzero such Gram matrix has rank $n-1>2$. This is impossible. Thus a single minimum implementation must express a contrast in its probability law. The contrast need not identify one mark. For example, odd $n$ admits the regular $n$-gon of complex roots of unity for $\lambda$. Rotating the polygon permutes marks transitively and acts unitarily on the quotient with its induced metric. The separation of neighbors from more distant pairs is still detectable.

In dimension $n-1$, take $v_{ij}=(e_i-e_j)/\sqrt2$ on the sum-zero subspace and the same rays for tests. The three probabilities are 1, $1/4$ and 0 for identical, incident and disjoint offers. This realizes full symmetry. The root vectors also appeared in the [previous contact optimization](../first-event/Quantum.md), which asked a different question. Here no average game score is needed for the dimension obstruction.

**Computational control.** [phase.py](phase.py) sends genuinely different state and effect families with $\lambda=(1,i,2,-1+2i,-2-3i)$ to the kernel. From the 100 returned probabilities alone it recovers the [planar Gram matrix](phase.txt), and repeats after independent attenuation of each row and column.

## 4. Calibration selects exactly one mark

Now require $p_{ee}=1$ for every mark pair. The rank-one effects must be unit projectors onto their matched state rays. The argument below also applies if the effects are positive multiples of those projectors after dividing each column by its matched value.

In the point representation with $x_n=0$, disjointness gives $\langle x_i,x_j-x_k\rangle=0$ for distinct indices below $n$. Thus all off-diagonal entries of the Gram matrix on $x_1,\ldots,x_{n-1}$ have a common real value $w_n$, by Hermitian symmetry. Put $w_i=\|x_i\|^2-w_n$. Then the unnormalized root inner products are exactly those induced by the real diagonal form $\operatorname{diag}(w_1,\ldots,w_n)$ restricted to sum-zero vectors. Each $w_i$ is nonzero because incident rays have nonzero overlap. Each $w_i+w_j>0$ is a squared norm.

There can be at most one negative weight. If all were positive, rank would be $n-1$. Hence exactly one is negative. The restricted kernel is generated by $(1/w_i)_i$, since multiplying a null vector by the diagonal matrix must yield a constant vector. Consequently $\sum_i 1/w_i=0$. The negative mark is independent of the temporary origin. Indeed it can be recovered directly.

For a triangle $i,j,k$ add the probabilities between the three pairs of its sites. Write $x=w_i,y=w_j,z=w_k$. The total is

$$
T_{ijk}=\sum_{\rm cyclic}\frac{x^2}{(x+y)(x+z)}
=1-\frac{2xyz}{(x+y)(x+z)(y+z)}.
$$

All denominators are positive. Therefore **the triangles with sum above one are exactly the triangles containing the negative mark**. Their intersection is that mark. The denominator-cleared identity and the intersection step are `triangle_sum` and `intersection` in Lean. This proof has no measured triangle as a premise. It shows the indicator is already a function of the probability table. Estimating it from trials would be a further experiment.

## 5. Two optimality criteria give the same family

Call the negative mark $p$ and scale $w_p=-1$. Let $q_i=1/w_i$ for $i\ne p$. These positive numbers sum to one. Then

$$P_{pi,pj}=\frac{q_i q_j}{(1-q_i)(1-q_j)}.$$

The two smallest $q$ values have sum at most $2/(n-1)$. For fixed sum below one, the displayed quantity grows with their product, maximized when equal. Thus some positive contact has probability at most $1/(n-2)^2$. Equality for the worst positive contact forces all $q_i$ equal. The centered simplex attains it. Its three distinct incident values are

| Position of the negative mark | Probability |
| --- | ---: |
| Shared endpoint | $L=1/(n-2)^2$ |
| One of the other two endpoints | $H=(n-1)/(2(n-2))$ |
| Outside the triangle | $B=1/4$ |

There is a second characterization. Minimize the **mean** acceptance on distinct incident inputs over calibrated minimum realizations. Let $G$ be the Gram matrix of the $m$ unit rays. Its trace is $m$, rank $n-2$, and each row has $2(n-2)$ distinct incident positions. By Cauchy–Schwarz on its eigenvalues,

$$
\overline P=\frac{\operatorname{tr}(G^2)-m}{2m(n-2)}
\ge\frac{m/(n-2)-1}{2(n-2)}.
$$

The centered simplex meets this bound by averaging $L,H,B$ over the possible positions. Conversely equality implies $G^2=(m/(n-2))G$. For disjoint pairs $ij,kl$ the right side vanishes. On the left only four intermediate edges contribute. Cancel the common nonzero normalization of those two outer rays. Writing $a,b,c,d$ for $1/w_i,1/w_j,1/w_k,1/w_l$ gives

$$\frac1{a+c}-\frac1{a+d}-\frac1{b+c}+\frac1{b+d}=0.$$

The numerator is $(a-b)(c-d)(a+b+c+d)$, checked as `four_sum`. Put the negative index first. The last factor is strictly negative because at least one positive reciprocal weight is omitted and the total is zero. The first factor cannot vanish. This forces $c=d$ for any two chosen ordinary indices, as another ordinary index is available. All the positive weights agree. The centered simplex is therefore forced up to scale, choice of the singled-out mark, and equivalent coordinates.

## 6. When sharing a classical choice hides the distinction

Permit a classical variable independent of the inputs to choose both state and effect families. It is external to the stated dimension. Exact support zeros and matched certainty persist in almost every component, since the entries lie in $[0,1]$. For this paragraph require each component to have **positive** support on every incident pair as well. Positive entries of a mixture alone would not ensure this. Section 7 removes this condition for every $n\ge5$.

At equality in the mean bound every component must be a centered simplex with a singled-out mark. Let $\pi_i$ be the probability of that mark being $i$. The observed incident probability for $ij,ik$ is

$$B+\pi_i(L-B)+(\pi_j+\pi_k)(H-B).$$

If the probabilities are invariant under all permutations, fix $i,j$ and vary $k$. Since $H\ne B$, all mark weights must be equal (`mixture_weights`). Uniform choice suffices. Thus symmetric averaging at this optimum needs a common variable carrying a uniform $n$-way choice, with entropy at least $\log_2 n$ bits for a discrete seed. In this model the distinction has moved into the shared preparation.

At five marks the mean is $7/18$. Repeat AB against AC twice on conditionally independent fresh systems. For a shared choice the covariance of the two acceptance bits is the variance of the conditional probability, taking values $1/9,2/3,2/3,1/4,1/4$ equally often. This gives $35/648$. Resampling the choice independently gives zero. A mixture reusing it with probability $r$ gives $35r/648$. [Native and rational controls](shared.txt) and [interactive calculation](index.html#mix). The two-trial contrast is specific to this preparation model. Dependence between trials could have other causes.

## 7. Remove the per-component positivity assumption for every menu size

**Matched certainty, disjoint zeros and dimension at most $n-2$ suffice for the mean bound. At equality they force full support in almost every component for every $n\ge5$.** We can allow general effects and mixed states. The argument is independent of mark symmetry until the final inference about the distribution. Assume the shared variable is input-independent. There are finitely many entries, so the zeros and ones of the observed table hold simultaneously in almost every component.

In each component embed smaller spaces into dimension $n-2$. Independently sample a unit eigenvector $v_e$ of each state with its eigenvalue as probability. The effect $F_e$ is the identity on its state support by matched certainty. It dominates the rank-one projector of any sampled vector from that support. Disjoint vectors are orthogonal, so the expected Gram-square sum on incident entries is bounded above by the corresponding sum of acceptance probabilities. The trace lower bound of section 5 applies to every such sample, even when extra incident zeros occur.

At equality, every positive-weight vector selection in almost every component must be a tight frame, that is, the sum of its unit projectors is $(m/(n-2))I$. Changing just one eigenvector cannot leave this sum fixed. Each state is thus pure. Every effect equals its matched projector, because the positive difference has zero expectation on every frame vector and those vectors span. It remains to classify $m$ unit rays in dimension $n-2$ with disjoint orthogonality and frame sum $tI$ for $t=m/(n-2)$.

### Every proper subset spans at least its size minus one

Let $U_B$ be the span of the edge vectors within a proper subset $B$ of $b\ge2$ marks. Suppose a smallest exception exists with dimension at most $b-2$. Two marks have one nonzero edge, so $b\ge3$. On deleting any one mark, the remaining rays span at least $b-2$ dimensions by minimality. Thus each deletion still spans all of $U_B$ and its dimension is exactly $b-2$.

Any external edge omits all but at most one mark of $B$. It is perpendicular to the rays of a deletion and hence to the whole subspace. Restricting the frame sum to $U_B$ and taking its trace now gives

$$
\binom b2=t(b-2),\qquad
\frac{b(b-1)}{2(b-2)}=\frac{n(n-1)}{2(n-2)}.
$$

This is impossible. After clearing denominators, the right numerator exceeds the left by

$$
(n-b)\big((n-2)(b-2)-2\big)>0.
$$

The difference and the rank induction conditional on the isolated-subspace trace identity are checked in Lean as `trace_gap` and `proper_rank`. The argument supplying the trace identity is the orthogonality argument above. No rank theorem about Kneser graphs is needed.

In particular every triangle has dimension **exactly two**. It has dimension at least two by this result and at most two by orthogonality to the complementary $n-3$ marks, which span at least $n-4$ dimensions.

### Adjacent rays are independent

Suppose AB and AC share one line $z$, and put $W=z^\perp$. Among the edges omitting A, all except possibly BC lie in $W$ by disjointness. These $n-1$ marks span at least $n-2$ dimensions, so BC lies outside $W$. For each other mark D, the triangle BCD has dimension two. Its nonzero rays BD and CD both lie in $W$, so they must be parallel. Write $y_D$ for this common line.

Different $y_D$ are orthogonal by comparing BD with CE for $D\ne E$. Together with $z$ they give an orthonormal basis of lines. The two copies of every such line among AB, AC and all BD, CD contribute $2I$. Among the remaining rays, BC is orthogonal to every other one. Evaluating the full frame sum on BC gives $t=3$, while $t-3=(n-3)(n-4)/(2(n-2))>0$. This excludes parallel adjacent rays.

### Adjacent rays have nonzero overlap

If AB is orthogonal to AC, then for every other D the plane of ACD lies in $AB^\perp$. Indeed AC and CD are independent and both perpendicular to AB. So AD is perpendicular to AB as well. This puts every edge omitting B in $AB^\perp$, contradicting the full dimension of those $n-1$ marks.

This completes the reduction to section 5. In every optimal component there is exactly one distinguished mark and all its other weights agree. At symmetry the common choice has to encode a uniform mark as in section 6. No particular name for this mark, no detector event and no memory across uses were assumed or deduced. This is a written classification with selected steps checked in Lean.

### Why five is sharp

At four marks, prepare a single basis vector on the three edges containing A, and the other orthogonal vector on the three remaining edges. Use the matching projectors. The frame sum is $3I$ and all disjoint pairs are orthogonal. Additional incident pairs are also orthogonal. The exceptional subset BCD has dimension one, and the two trace ratios at three and four are both 3. The [independent checks](checks.txt) include this obstruction and the proper-subset ranks of the centered constructions.
