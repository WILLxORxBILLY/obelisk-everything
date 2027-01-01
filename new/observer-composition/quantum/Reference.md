# How large a reference can expose the wrong orientation?

[Exact checker](Boundary.py) · [On the actual rank-eight grades](roster.py) · [Exact matrices](certificate.json) · [Common endpoints](native/README.md) · [Four-axis comparison](descent/Synthesis.md)

## The test

Take the five self-adjoint involutions $G_1,\ldots,G_5$ with pairwise anticommutation and **specified scalar volume** $G_1\cdots G_5=\pm1$. Use the same volume at input and output. The scalar-volume condition is true of the signed five points of the actual chart. It would be false on a direct sum containing opposite orientations. The following distinguishes two menus.

* In the actual rank-eight signed word algebra, allow positive tests from sums of adjoint squares and the indicated two commuting sets of five words. This gives an exact obstruction using only rational coefficients.
* For the reference hierarchy take the complex completion of the derived word algebra in one volume sector. Use the matrix order inherited by the subspace $S=\operatorname{span}_{\mathbb C}\{1,G_1,\ldots,G_5\}$. At reference size k admit all positive inputs in $S\otimes M_k$ and test their image on all joint vectors. This is a **supplied continuation menu**. The sizes are dimensions of a complex reference, not a count of visits, native ports or classical labels.

A map called k-positive passes those tests with the identity on the reference. Complete positivity (CP) asks for every k. The map acts on S, so CP is also the question of a CP completion to the full algebra in the cases proved below. Do not use the cutoffs for a different map that has already specified its ten hidden responses.

**Theorem.** Reverse the five axes at strength $0\le t\le1$ by
$$F_t(1)=1,\qquad F_t(G_i)=-t G_i.$$
The following upper bounds on t are necessary and sufficient. Equality passes.

| Reference k | Maximum t | What supplies the certificate |
|---:|---:|---|
| 1 | 1 | Local square law |
| 2 | 1 | A different proper rotation can match each input |
| 3 | $(7+4\sqrt2)/17$ | A common three-output compression with explicit Kraus factors |
| 4 or larger | $3/5$ | A single channel on the entire algebra |

For example $7/10$ passes every size-three test but has no CP completion. At $3/4$ a size-three reference is necessary and sufficient to witness failure. The fully reversed signed points are locally as sharp as the original points. If the **output** representation is allowed to have opposite volume, sending $G_i$ to $-G_i$ instead defines a representation between the corresponding presentations. The obstruction concerns a common calibrated sector.

## Proof from five words

First take a single grade frame. The word basis consists of identity, five axes and ten pair products, orthogonal for the identity-coefficient trace. This follows by anticommutation, the scalar-volume equation and the distinct 16 degrees. In the complex completion the algebra is $M_4$. One explicit derivation uses the following four by four matrices. For a complex column z of length two put
$$
 J=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad
 Q(z)=[z,\ J\overline z],\qquad
 G(z)=\begin{pmatrix}0&Q(z)\\Q(z)^*&0\end{pmatrix}.
$$
Take $z=e_1,ie_1,e_2,ie_2$ and add $D=\operatorname{diag}(1,1,-1,-1)$. They satisfy the relations with positive volume. Change one sign for negative volume. The 16 basis images are trace-orthogonal, proving faithfulness and exhaustion by dimension. This is a representation of the given relations, not an assumption of a four-dimensional physical system.

### A. Levels one and two

For $v\in\mathbb R^5$ one has $G(v)^2=(\sum v_i^2)1$ by expanding $G(v)=\sum v_iG_i$. Hence $s1+G(v)$ is positive precisely for $s\ge |v|$. All proper rotations of the five coordinates act by unitary conjugation. The two-coordinate rotors are $\cos(\theta/2)1+\sin(\theta/2)G_iG_j$, and plane rotations generate the group. Continuous rotations are mathematical witnesses for positivity. Only specifically admitted words can be executed.

An arbitrary self-adjoint two-reference test has five Hermitian coefficient matrices of size two. They lie in a real space of dimension four. Rotate the frame so that one coefficient vanishes. Negating the remaining four directions is proper. Thus every **individual** test has a unitary explanation of its antipodal image. Smaller strengths follow by mixing with the trace-to-identity map. A single unitary explaining them all would have to reverse five axes, contradicting the scalar volume. The argument works whenever the tested vector directions have span at most four, regardless of reference dimension.

### B. Size four and the actual second set of five

For a complex reference set $C=\sum_i G_i\otimes G_i^{\mathsf T}$. The five factors are commuting involutions with product one. Every pattern of four signs occurs once by taking the trace of its joint projector, since all nonempty subproducts of the first four have trace zero. The fifth sign is the product of the first four. C consequently has eigenvalues $5,1,-3$ with multiplicities $1,10,5$. Apply the map to $3I+C\ge0$. The output $3I-tC$ has a negative test exactly for $t>3/5$. A witness is the unnormalized sum of four matched basis pairs. At $3/5$, conjugating by each $G_i$ and averaging the five results sends each axis to $(1-4)G_i/5$. This is one CP extension. Mix with the completely depolarizing map below the cutoff. Failure at four embeds into every larger test.

**The existing chart supplies the algebraic witness.** In the reversed eight chart let
$$H=(96,132,164,131,195),\quad A=(55,86,105,231,239).$$
Here and below a grade in a product means its signed representative in the [declared section](native/README.md). Each list is a positive clique of involutions. Every cross pair is silent. Each product of five is scalar and their signs agree in this section. Replace the five terms of C by $H_i A_i$. They have exactly the same sign patterns, since any proper nonempty product has nonzero grade. The joint projections
$$e_s=2^{-4}\prod_{i=1}^4(1+s_i H_i A_i)$$
are self-adjoint squares with trace $1/16$. Thus $3+C$ is a nonnegative rational combination of these squares, and the all-plus projection evaluates the image at $3-5t$. The weights here follow from cancellation. Multiples by positive rationals can also be written as sums of rational squares. This construction never invokes an entangled source by name. It requires access to the **joint positive preparation or effect**, and a demand that the second family return as the same reference. The native grade table alone does not deliver either resource.

### C. The intermediate reference, sufficient direction

A map passes size k if all its compressions on output subspaces of dimension k are CP. Indeed any test vector in the output tensor reference has support in some such subspace on the first factor. Compress there and apply the CP map. For k equal to three it is enough here to use the first three coordinates. Quaternionic unitary two by two matrices in the displayed block model act transitively on complex unit vectors of length four and preserve S. To see transitivity, identify a vector with the two quaternion entries whose first columns are its two blocks. Extend that unit quaternion column to a quaternionic orthonormal basis by subtracting its projection from an independent vector and normalizing. Their complex matrices conjugate the quaternionic Hermitian matrices, exactly the self-adjoint part of S, into themselves. They preserve the trace and hence commute with $F_t$. Moving the one-dimensional omitted direction proves the compression claim.

Write $a=(1-t)/2,\ b=(1+t)/2$. At the claimed critical value,
$$t=a+b/\sqrt2.$$
Use input blocks of size two. The three maps below send $(p,\ell)\in\mathbb C^2\oplus\mathbb C$ to $\mathbb C^2\oplus\mathbb C^2$.
$$
 V_0(p,\ell)=\sqrt a\,(p,-\ell,0),\qquad
 V_m(p,\ell)=\sqrt{b/2}\,(-Je_m\ell,0,\sqrt2\,p_m),\quad m=1,2 .
$$
Direct multiplication gives $\sum V_j^*V_j=I_3$. On D the sum $\sum V_j^* D V_j$ is its first three coordinates scaled by $-t$. On $G(z)$ the upper-right column is $-az-bz/\sqrt2$, and diagonal blocks vanish. This is precisely the required compressed map on S, with a CP completion on the full algebra. Scaling by a mixture with the depolarizing map treats smaller t.

### D. Size three, necessary direction

Let $P=\operatorname{diag}(\sqrt2,\sqrt2,1)$ and $Q=\operatorname{diag}(1,1,\sqrt2)$ on a three-level reference. With reference matrix units $E_{ij}$ form the six by six matrix
$$
 B=\left[\sum_{m=1}^2 e_m\otimes E_{m3}\ ,\
          \sum_{m=1}^2 Je_m\otimes E_{3m}\right].
$$
The twelve by twelve matrix
$$
 A=\begin{pmatrix}I_2\otimes P&B\\B^*&I_2\otimes Q\end{pmatrix}
$$
belongs to $S\otimes M_3$. The second block column uses the adjoints of the first column's entries with J, precisely the quaternionic coefficient condition. Decomposing $E_{m3}$ into its Hermitian real and imaginary parts gives the four stated generators. B has one singular coupling of strength $\sqrt2$ between two diagonal weights $\sqrt2$ and two unit couplings between unit weights, on mutually orthogonal coordinate subspaces. The remaining diagonal directions have positive weights. Hence A is positive.

After applying $F_t$, the upper and lower diagonal blocks use $aP+bQ$ and $bP+aQ$. The off-diagonal block becomes $-tB$. The unit vector
$$
 \tfrac12(|1,1\rangle+|2,2\rangle+\sqrt2|3,3\rangle)
$$
gives $a\sqrt2+b-t\sqrt2$. Its zero is $(7+4\sqrt2)/17$, and it is strictly negative above. This closes both bounds without numerical optimization. The written proofs use the supplied complex matrix-order experiment. [Boundary.py](Boundary.py) verifies membership, positivity, the compressed Kraus equations, the joint eigenspaces and strict separations symbolically. The [Lean test](formal/Carrier.lean) treats a separate smaller full-matrix example.

## General unital trace-preserving boundary law

For an arbitrary real linear transfer $v\mapsto Tv$ on the five coordinates, local positivity is exactly $\|T\|_{\rm op}\le1$. **A CP completion exists iff $T\in\operatorname{conv} SO(5)$.** This is also exactly what the joint five-pair test determines when proper changes of frame are admitted in the test.

Take a singular value decomposition using proper left and right rotations and one possible signed singular value. These rotations and their inverses are CP on the full algebra. For the resulting diagonal $d$, the test $3I+C$ requires $\sum_i s_i d_i\ge-3$ for all even-minus patterns s. Equivalently $r\cdot d\le3$ for all odd-minus r. With $|d_i|\le1$ these are precisely the facets cutting the cube down to the convex hull of even-minus vertices. For a direct proof, at a point with m fractional coordinates a tight odd cut spends total distance two from its corner. If m is one, all other coordinates contribute multiples of two, so no cut can be tight. If two distinct cuts are tight, the triangle inequality forces their corners to differ on exactly two coordinates, with every common coordinate already fixed. On those two free coordinates the cuts have opposite normals. Thus for m positive the active cuts cannot isolate a fractional vertex. Every surviving cube vertex has even parity. Each is conjugation by a frame word. Mixing these and undoing the rotations gives a single CP completion. This agrees with the known rotation-orbitope diagonal section in [Saunderson, Parrilo and Willsky](https://arxiv.org/abs/1403.4914). There is no uniqueness or unrestricted reachability claim for the mixtures.
