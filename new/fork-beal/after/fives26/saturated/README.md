# Saturation on one axis forces the full two-class bill

[Report 25, projection](../../price25/PAIR.md) · [Probe rank](../../price25/derivative/PROBES.md) · [Rigidity at equality](../../price25/derivative/EQUALITY.md) · [Slice and one redundant gate](../../price25/SLICE.md) · [Rank-two construction](../../price25/CODES.md)

## 1. Statement

Keep the original hypotheses of Report 25. On the union of the two class axes give away the local contrast functions, unit and XOR. A wire called free here is a sum of such readings and a constant. Suppose the compressed calculation uses n products, computes the two class sums separately and has rank **exactly k modulo the free functions on the k-site A axis**. Write ℓ for the number of sites on B. Then

$$\ell\le 2(n-k).$$

In particular when $k\ge\ell$ the unrestricted full bill of any such program is at least $L+k+\lceil\ell/2\rceil-2$. The diagonal construction attains this lower bound and has saturated rank on A. Indeed each diagonal restricts on A to at most one single-site product modulo free readings, and each of the k site products appears.

The rank hypothesis counts the span of **all** projected wires. The proof allows arbitrarily many redundant products, at arbitrary positions, with dependencies on earlier redundant products. For a full program of cost $L+t$, projection and chronological compression give $n\le 2+t$ as in [Report 25](../../price25/PAIR.md). The conclusion also applies whenever the rank on A of this restricted calculation is k, regardless of the rank on B.

## 2. Any inhabited affine slice

Use h independent sites, local free spaces V, and $Q=\sum_i q_i$, where each local q lies outside its local affine free bank. If Q agrees with a free function on a nonempty slice cut by d free equations then $d\ge h$.

Fix an attained tuple on the slice. Subtract all local readings and answers at its coordinates, absorbing the free function into the separate local answers. The resulting equations have zero right sides. Each local set of attainable (equation bits, corrected answer bit) now contains zero and spans $e=(0,\ldots,0,1)$ in $\mathbb F_2^{d+1}$. Otherwise the last bit would be linear in the first d by factoring the last coordinate through projection on the span, contradicting the local hypothesis.

If $h>d$, greedily take a single point from each fresh site outside the span so far, stopping when e enters that span. Such a choice exists while e is absent, since each fresh set spans e. After at most $d+1$ choices, a subset of the chosen points sums to e. Put zero on the other sites. This gives a tuple on the slice with nonzero corrected answer, impossible. For the actual cells the local span also follows directly by XORing the six test labels, whose free parities are zero and sign parity is one.

## 3. Normalize each redundant gate

Remove constants from each operand, XORing the corrections into all its uses. Thus every wire under discussion vanishes at the common origin. Scan in order and keep as pivots G the products that increase rank on A modulo free readings. There are k. For each other gate subtract a combination of earlier pivots so the residual is free on A. These triangular changes of coordinates are shared across both axes. They retain availability of the original wires by XOR.

Substitute away all residuals on A. This is a k-product computation of $Q_A$ modulo free functions. By [rigidity](../../price25/derivative/EQUALITY.md) all pivot operands there are free and the sum of all pivots is $Q_A$ modulo free functions. Independence on A makes the coefficients of earlier pivots in each pivot operand zero after changing to pivot and residual coordinates. Thus on both axes these operands involve only free readings and earlier residuals.

Consider any redundant gate in those coordinates. Its operands have the form $u+\alpha G,v+\beta G$, with u and v free plus combinations of earlier residuals, and the masks supported on earlier pivots. The masks are dependent. To see this, on A use the [integer product test](../../bank24/FOUR.md) T summing signs on h = k copies of $(0,0,0,5,13,12,14,10)$. Every free translate of the full pivot sum scores $2^k$ modulo $2^{k+1}$. Any proper subsum with free correction scores a multiple of $2^{k+1}$ because it uses at most $k-1$ free-operand products on A. If g denotes this redundant product, $2T(Q_A+g)$ vanishes modulo $2^{k+1}$ since g already lies in the pivot span modulo free readings there. Expanding the sign of g into four terms with masks $0,\alpha,\beta,\alpha+\beta$ added to the full sum would leave just one surviving term if the masks were independent.

Swap operands or add the first to the second as needed, compensating the product by XOR of the first operand under idempotence. In the new coordinates write the residual as

$$r=(u+\alpha G)v+\delta G,$$

free on A. Here u and v still involve only free readings and earlier residuals. Changing the normalization of this residual changes later masks by a triangular substitution, so the preceding reasoning applies inductively. On A at $v=0$, the sum $\delta G$ is free and $Q_A$ equals the complementary sum modulo free functions. Each complementary pivot can be killed by setting one free operand to zero on A. This gives an occupied slice at the origin with at most $1+k-|\delta|$ free equations. Section 2 gives $|\delta|\le1$.

## 4. Remove the same residuals on B

Maintain a zero slice on B on which all processed residuals are free. Each processed pivot has free operands there, since only earlier residuals can occur in addition to free readings. At the next residual, v restricts to a free form by induction. Set it to zero by one more free equation. If $\delta$ selects one pivot, also set one of that pivot's now free operands to zero. This makes the new residual zero. All imposed forms can be chosen to vanish at the origin, so the slice remains occupied. At most two equations per residual suffice.

The output giving $Q_B$ on B and zero on A cannot have a pivot coefficient in the final coordinates, by independence on A. Thus it is free on the final B slice. Section 2 gives $\ell\le 2(n-k)$.

In particular a seven-product calculation on a pair of five-site axes must have projected ranks **six and six**. Each lies between five by the single-class lower bound and six because the opposite class sum supplies a nonzero kernel direction. Either projection of rank five is ruled out above.

## 5. Two redundant tail positions with a free optimal prefix

This additional obstruction can apply even when neither projection is saturated. Suppose a k-product prefix G computes $Q_A$ up to free correction on A. Its gates are independent there, so the optimality theorem forces both operands of each G gate to be free on both axes. All occurrences of “free” here can be checked after restricting both axes to the six-cell test. The same proof allows a selected k-element sublist G if those particular gates have free operands on both axes and their sum agrees with $Q_A$ modulo free functions on A. Granting that whole sublist before the two extra gates is harmless. Write $M G$ for the XOR with a binary mask M.

Take two additional gates g,h in that order. Let R be a combination of G,g,h that is free on A and agrees with $Q_B$ modulo free functions on B. Thus any actual computation of the separate class sums would give such an R. There are two cases ruled out for $\ell\ge5$ here.

1. **No direct dependency of h on g.** In the given coordinates each extra gate has both operands free plus masks on G.
2. **A coupled tail with two independent, well distributed masks.** The operands of g are $u+aG,v+bG$ with u,v free, a,b independent, and all three of $a,b,a+b$ of weight at least two. Either or both operands of h may use g.

The second condition is an explicit restriction. In particular this section does not classify a coupled tail in which a nonzero combination of a,b has weight one. It also does not assume a free optimal sublist exists for an arbitrary near-optimal projection.

### Coordinates and averaging on the A axis

Normalize every operand to vanish at the origin by carrying its affine correction forward. Write the two operand bits per pivot as $t_i,t'_i$, so $G_i=t_it'_i$. By [Report 25, rigidity at equality](../../price25/derivative/EQUALITY.md), the A-side t range over the full $2k$-bit cube on the six-cell test. There are local two-bit coordinates $T_s=(T_{s1},T_{s2})$ for each site s related by an invertible binary linear change to all the t bits. Each corrected local sign factors through its local pair and is nonaffine there. Indeed the sum factors by the choice of the final free correction, and other sites can be held fixed. Nonaffineness follows from odd parity on the six labels. Thus, in the exterior algebra on the span of the t variables,
$$
\sum_s T_{s1}\wedge T_{s2}=\sum_i E_i,\qquad E_i=t_i\wedge t'_i.
$$
Here and below we use the elementary fact that the top squarefree degree of a product of Boolean polynomials is given by wedging their leading forms at the sum of the degrees. Terms with repeated variables contribute only lower degree. The displayed equality compares degree two of the identity $\sum_i G_i=\sum_s(\text{corrected sign})_s$ on the full cube.

Every local pair has fibres of sizes 3,1,1,1 in some order. In fact each local coordinate has even parity on the six labels. Consequently the four fibre parities are all equal, and the odd corrected sign forces them all odd. Sum a function over the labels of each t fibre modulo two. We call this the average here only in the algebraic sense that fibre-constant values are preserved. On a free function it gives an affine function of t. Each individual local contribution has even total on the four local bit pairs, so is affine. More generally a product of j free functions has average of degree at most j. Expand into single-site contributions. At a site occurring once use the preceding fact, and at any site occurring at least twice use the degree-two bound for an arbitrary function of its two bits. Take the product across sites. These facts remain valid with one site's label and local pair held fixed, using the other $2k-2$ coordinates.

For any mask a write $A=\sum_i a_i E_i$, and likewise for other masks. Coefficients of $A\wedge B$ on the full block pairs $E_iE_j$ are $a_i b_j+a_j b_i$. In particular equality of two nonzero such forms means the two mask pairs span the same plane, by equality of their nonzero exterior two-vectors in mask space.

### Independent tail gates

If only one extra gate occurs in R then its two masks are dependent by comparing degree four on A after averaging. With no extra gate in R the conclusion follows from independence of G on A. For two uncoupled extras present in R, compare degree four again. Their mask wedges are equal. If zero, each gate can be changed to have one free operand, by swapping factors or adding one factor to the other. This changes R by only a free reading and a mask on G, which we collect into the final correction. If the common wedge is nonzero, use invertible two-by-two changes of factors on one gate to align the two mask pairs exactly. These changes alter a binary product by linear terms in its factors only, since each bit is idempotent. With alignment, the products agree when each of the two corresponding free parts agrees.

In either case we have at most two free equations, all satisfied at the origin, under which R is a fixed mask $\delta G$ modulo free readings on both axes. On A that mask is then free. Kill each pivot outside the mask by setting one operand to zero. By Section 2, $k\le 2+k-|\delta|$, hence $|\delta|\le2$. On B kill the selected pivots instead. This makes $Q_B$ free with at most four equations. The same argument works with only one extra gate and just one free equation. This proves the first claim.

### The coupled tail

If h does not occur the previous argument suffices. Otherwise change its two factors so exactly the first uses g. A term linear in g is absorbed by the coefficient $\epsilon$. Up to a free correction,
$$
g=(u+aG)(v+bG),\quad
R=(w+cG+g)(x+dG)+\epsilon g+\delta G .
$$
All lower-case letters u,v,w,x denote free readings zero at the origin. Comparing degree six after averaging over fibres on A gives $A\wedge B\wedge D=0$. Indeed the only possible degree-six term is the product of three pivot masks. Comparing the coefficients on triples of full blocks shows that all three-by-three minors vanish. Thus d is in the span of a,b.

If $d=0$, put $X=x$. If d is nonzero, make a change of factors of g so that $a=d$, updating u,v,w,c and the final correction. This does not change the mask plane or its minimum weight. Then put $p=u+aG$ and $X=x+u$. Since $gp=g$, in the nonzero case
$$
R=(w+cG)(X+p)+g(X+1+\epsilon)+\delta G.
$$
In the zero case $R=(w+cG)X+g(X+\epsilon)+\delta G$. In both cases before averaging the highest possible degree is five in the formal t bits and free readings, and the only degree-five contribution is $X(aG)(bG)$.

We show that **X vanishes on the A test**. First, comparing degree five after averaging, the linear part of the averaged X wedges to zero with $A\wedge B$. For every block i there is a nonzero two-by-two mask minor on two blocks avoiding i. Otherwise the mask plane has a nonzero element supported only at i. Comparing coefficients using those two full blocks and either coordinate of block i forces the averaged linear part to vanish at i. Consequently the average is constant.

Suppose X varies on a fibre of a local pair $T_s$. Fix the pair at that value, compare the identity for two labels differing in X there, and average over the other labels at each remaining t fibre. In this difference each changed free reading changes by a constant, so all terms of formal degree at most four have degree at most three after differencing and averaging. The degree-four term of the difference is exactly the restriction of $A\wedge B$ to the direction space $T_s=0$. Hence
$$
A\wedge B\wedge T_{s1}\wedge T_{s2}=0.
$$
This follows by taking a basis starting with $T_{s1},T_{s2}$. The components of $A\wedge B$ having neither of those factors must vanish.

Let z be the mask of coefficients of the full blocks $E_i$ in $T_{s1}\wedge T_{s2}$. Its weight is odd. Indeed if M is the invertible change from t to T and J is the block diagonal matrix of coordinate swaps, the displayed two-form identity gives $M^t J M=J$, hence $M J M^t=J$. Its entry for the two rows of site s says $\sum_i z_i=1$. Comparing three full blocks in the last wedge equality gives $z\in\langle a,b\rangle$, so z has weight at least three by the minimum-weight hypothesis and oddness.

For any distinct i,j in its support, the component of $T_{s1}\wedge T_{s2}$ using one variable of i and one of j is nonzero. Both two-by-two projections are invertible, and that component has coefficient matrix given by sandwiching the two-coordinate swap between the transposed first projection and the second. If a mask minor on blocks outside i,j were nonzero, the corresponding two full blocks and this mixed component would contradict the wedge equality. Thus deleting i,j lowers mask rank. By minimum weight, the mask supported on exactly i,j belongs to the plane $\langle a,b\rangle$. This holds for every pair in the support of z. Two distinct such masks are independent and even, so cannot span the odd z. This contradiction excludes all hidden variation. The constant average of X is therefore its actual value, which is zero at the origin.

In the case $d=0$, degree four on A now forces $\epsilon=0$, then independence forces $\delta=0$. On B the one equation $X=0$ suffices to make R free. In the other case, when $X=0$,
$$
R=p(w+cG)+(1+\epsilon)p(v+bG)+\delta G .
$$
Comparing degree four on A gives $c+(1+\epsilon)b=\eta a$ for some bit $\eta$. Substituting this and using $p(aG)=p(1+u)$ gives, modulo free terms,
$$
R=p W+(\delta+\eta a)G,\qquad W=w+(1+\epsilon)v+\eta u
\quad\text{on } X=0 .
$$
On A the one free equation $W=0$ suffices to make the final mask free, so it has weight at most one by the complementary-pivot argument. On B, impose $X=W=0$ and kill at most one pivot, making $Q_B$ free with at most three equations. This completes the second claim.

The proof is written mathematics on the six-cell restriction. No physical comparison, extra occupied slice or probability on a fibre has been assumed. It gives no conclusion for arbitrary masks with a nonzero weight-one combination in the coupled case, or for projections with no optimal free sublist.
