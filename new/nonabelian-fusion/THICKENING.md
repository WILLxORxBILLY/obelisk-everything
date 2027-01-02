# A complete negative disk bundle for seven, eight and nine Fibonacci labels

This note supplies the geometric step of [Theorem N](NINE.md). The central difficulty at nine labels is that the highest period line has a six-dimensional derivative, while the polarization has negative index ten. The four additional directions come from the lowest Hodge piece. They can be added as a **smooth** disk bundle. Its differential has strictly negative image in every real direction. This requires a sharp norm estimate on the last Higgs map.

**Theorem O.** Let $6≤n≤9$. Use the vacuum sphere block with n Fibonacci labels τ, in the noncompact embedding below. On the connected cover $Y_n$ of projective frames of the ordered fifth-root compactification $X_n$, every finite subgroup of the projective deck group has a nonempty contractible fixed locus. In particular $Y_n$ itself is contractible and pure projective monodromy on $X_n$ is faithful. The case six is included to compare directly with Ng. Only the assertion at nine, plus six-point nonvanishing, is needed in N.

## 1. Inputs and notation

* [Godfard, Hodge structures on conformal blocks, v2](https://arxiv.org/pdf/2406.07459v2), Theorems 2.34, 3.19, 5.9 and Definitions 3.1, 3.15. Use the genus-zero ribbon functor, a polarizable complex variation of weight zero, and compatibility with factorization, permutations and forgetting a vacuum. We use this general input as in [Kachon Ng, Leakage-free braids on six Fibonacci anyons, Hexagon v1](https://hexagonmath.org/pdf/2612.12609v1), §§4.1–4.4, including the dual two-point convention in (4.2) and Proposition 4.1. No compatibility of chosen polarizations across cuts is needed.
* $X_n$ has coarse space $M=\overline M_{0,n}$, with independent fifth roots of the boundary components. Each smoothing coordinate is $t=s^5$. Marking tangent roots give an additional gerbe as in Ng. Marking rotations are scalar, so projectivizations, graded Hom bundles between pieces of the same block, and the metric below descend. Degrees are rational coarse degrees. Boundary conventions follow Ng §§4–5 and [Keel](https://doi.org/10.1090/S0002-9947-1992-1034665-0).
* Apply the noncompact embedding to the category before taking the variation, $ζ=e^{2πi/5}↦ζ^3$ or its complex conjugate. After shifting marking types, the two-point lines have type zero, and the triples $(1,1,1),(1,τ,τ),(τ,τ,τ)$ have respective types $0,0,1/2$. Choose conjugation as in Ng Proposition 4.1. On the four-τ block the two lines have degrees $1/5,-1/5$ in order of descending type, and the top differential is everywhere nonzero on the root charts.
* We extend Ng's determinant argument (§5) and projection argument (Proposition 3.1). The Higgs norm bound, disk extension and their application to simultaneous meridians are the steps needed here beyond the six-point argument. These are paper proofs, independent of the finite matrix checks. No claim of priority or formal verification of this geometry.

Let $d=n-3$. Write $E_j$ for the piece j steps down from the top, using the holomorphic structure on the associated graded of the Hodge filtration and its smooth Hodge representative. Put $L=E_0$. On a trivalent comb, each internal edge may be vacuum provided no two successive edges are. One vacuum loses two all-τ vertices, hence one type. Counting independent subsets in a path gives
$$\operatorname{rk} E_j=\binom{d+1-j}{j}.$$

| n | $E_0$ | $E_1$ | $E_2$ | $E_3$ | signature, top positive |
|---|---:|---:|---:|---:|---:|
| 6 | 1 | 3 | 1 | 0 | (2,3) |
| 7 | 1 | 4 | 3 | 0 | (4,4) |
| 8 | 1 | 5 | 6 | 1 | (7,6) |
| 9 | 1 | 6 | 10 | 4 | (11,10) |

In particular $E_4=0$ throughout. This cutoff is substantive. At ten points the same disk calculation would have another neighboring piece.

## 2. The top differential is an isomorphism

The first Higgs field gives a holomorphic map
$$TX_n\longrightarrow L^*⊗ E_1.$$
At a trivalent comb smooth one edge at a time. Keeping the other labels τ, each smoothing is the four-point derivative tensored with the fixed tail lines. Its target is the line with just that edge vacuum. The d independent root parameters thus give d independent images. The determinant is a nonzero section of a line with class
$$D=K_{X_n}+c_1(E_1)-d\,c_1(L).$$

Test on a moving four-point curve with four fixed trivalent branches of sizes $s_1,\dots,s_4$ summing to n, where a singleton branch means a marking. Write r for the number of nonsingleton branches. The total coarse boundary has degree $3-r$ by the three degenerations and the r attached normals of degree −1. The canonical degree on M is $-2+r$ by adjunction, since the remaining fixed normals have degree zero. Hence $K_{X_n}$ has degree $(2+r)/5$. The top has degree $1/5$.

To count $E_1$, specialize the moving component once more to a trivalent tree. On **any** trivalent tree, loss of exactly two all-τ vertices means exactly one vacuum edge. Indeed each connected component of the vacuum edges is a tree, with at least two ends, and each vertex incident to any vacuum edge has lost its all-τ type. With two vertices there is only one edge. This yields the following decomposition over the moving curve.

* With every fixed edge τ, the lower line of the moving four-point block contributes $-1/5$.
* For any of the r incident edges changed to vacuum, the moving block has three τ's and a vacuum. It has degree zero by propagation.
* Each of the $d-1-r$ remaining fixed edges changed to vacuum retains the top of a four-τ block, contributing $1/5$.

The fixed factors and auxiliary two-point lines have zero degree, so $\deg E_1=(d-2-r)/5$ and $D$ has degree zero on all these curves.

For explicit sufficiency, permutation invariance and $\operatorname{Pic}(M_{0,n})=0$ put D in the rational span of the boundary sums $δ_j$ for smaller side j, $2≤j≤\lfloor n/2\rfloor$. Indeed fixing three marks gives a localization of a polynomial ring, and one averages the boundary expression. For the tests $(1,1,j,n-2-j)$ with $1≤j≤\lfloor n/2\rfloor-1$ the pairing matrices in increasing column order are
$$
\begin{array}{c|c|c}
 n&\text{pairing}&\det\\\hline
6&\left(\begin{smallmatrix}3&-1\\-1&2\end{smallmatrix}\right)&5\\
7&\left(\begin{smallmatrix}3&-1\\0&1\end{smallmatrix}\right)&3\\
8&\left(\begin{smallmatrix}3&-1&0\\0&2&-1\\1&-2&2\end{smallmatrix}\right)&7\\
9&\left(\begin{smallmatrix}3&-1&0\\0&2&-1\\1&-1&1\end{smallmatrix}\right)&4
\end{array}
$$
They count the three new splits minus the incident nonsingleton branches. Thus D is rationally zero. Taking a power that kills the stabilizer characters descends the determinant and its section. A nonempty effective divisor would pair positively with an ample class to power $d-1$. Consequently the map is invertible everywhere.

## 3. Curvature estimate on the last Higgs arrow

Use positive Hodge norms on the pieces, reversing the sign of the polarization on odd pieces. Write $A_j(u):E_{j-1}→E_j$ for the Higgs arrows evaluated on a tangent vector u of type $(1,0)$. Give the tangent bundle the norm from §2, so $u↦A_1(u)l$ is an isometry onto $E_1$ for any unit top vector l. The same notation for a real tangent vector uses its $(1,0)$ component.

**Lemma.** If $E_3$ is present, then $\|A_3(u)\|_{op}≤\|u\|$ pointwise.

Here are details of the sign and extremum argument. Write the flat connection in the smooth splitting as $D+ A + A^*$, with D the direct sum of the graded Chern connections. The type-preserving part is the graded Chern connection because it is metric and induces the graded holomorphic structure. The terms of flatness lowering type by one and two respectively give holomorphicity of the graded arrows and $A\wedge A=0$. The plus sign comes from the alternating polarization, and $A^*$ is the $(0,1)$ adjoint for the positive norms. The diagonal flatness equations in direction u give
$$R_j(u)=A_{j+1}(u)^*A_{j+1}(u)-A_j(u)A_j(u)^*,$$
where missing arrows vanish and the curvature convention is $[D_u,D_{\bar u}]$ in a commuting chart. Thus $R_0(u)=1$ for unit u. The isometric holomorphic identification $T=L^*⊗E_1$ gives
$$\langle R_T(u)u,u\rangle=\|A_2(u)A_1(u)l\|^2-2.$$

Maximize $\|A_3(u)b\|^2/(\|u\|^2\|b\|^2)$ over the compact base and nonzero directions in T and $E_2$. If its maximum λ is nonzero choose unit maximizers u,b and set $c=A_3(u)b/√λ$. Write $v=A_1(u)l$, $D_2=A_2(u)$ and $D_3=A_3(u)$ at this point. Singular vector equality gives $D_3^*c=√λ\,b$.

On a uniformizing chart extend u and b as local holomorphic sections with zero covariant derivative at the point. The logarithm of the ratio has nonpositive Levi derivative in the direction u. For a nonzero holomorphic section s the Levi derivative of its log squared norm is minus its normalized curvature plus the nonnegative squared perpendicular derivative divided by the squared norm. The denominator extensions have no derivative contribution. Hence
$$
0≥-\langle R_3(u)c,c\rangle+\langle R_T(u)u,u\rangle+\langle R_2(u)b,b\rangle
=2λ-2+\|D_2v\|^2-\|D_2^*b\|^2.
$$

The last subtraction is essential. For every unit tangent w, Higgs integrability gives
$$D_3 D_2 A_1(w)l = D_3 A_2(w)v = A_3(w)D_2 v.$$
Pair with c. The singular-vector identity and the definition of λ give
$$√λ\,|\langle b,D_2 A_1(w)l\rangle|≤√λ\,\|D_2 v\|.$$
As w varies, $A_1(w)l$ fills the unit sphere of $E_1$. It follows that $\|D_2^*b\|≤\|D_2v\|$. Therefore $λ≤1$. No strict bound at the maximum is needed.

## 4. Adding the missing negative directions

Let $Y=Y_n$ be the connected continued projective frame cover, as in Ng §6. It is a manifold because a local stabilizer in the projective kernel would act trivially on the top differential and hence trivially on the root coordinates. The metric of §2 is complete by compactness of the base and lifting orbifold charts. In the flat frame the polarization is a fixed form h on W, with positive index p and negative index $m=d+\operatorname{rk}E_3$. Scalar frame ambiguities are unitary.

Take the open unit disk bundle $\mathcal D$ of $\operatorname{Hom}(L,E_3)$ over Y. This construction is insensitive to scalar markings. For a unit top vector l and a fiber coordinate Z put $z=Zl$, $r=\|z\|<1$. Define
$$ F(y,Z)=[l+z]\in\mathbb P_+(W),\qquad h(l+z,l+z)=1-r^2.$$
No holomorphicity of F is assumed. Use D-horizontal transport of Z, taking l parallel at the point. In a real base direction u the flat derivative of $l+z$ is
$$ A_1(u)l + A_3(u)^* z\in E_1⊕E_2.$$
There is no lower arrow from $E_3$. This vector is h-orthogonal to $l+z$. The negative projective metric on its image is
$$\frac{\|u\|^2-\|A_3(u)^*z\|^2}{1-r^2}≥\|u\|^2.$$
Here and below the metric on a tangent vector means minus h on its derivative at a unit representative, after projection off the line. A vertical derivative $w∈E_3$ has squared length
$$\frac{\|w\|^2}{1-r^2}+\frac{|\langle z,w\rangle|^2}{(1-r^2)^2}.$$
The two types of derivatives are orthogonal. Thus the real induced metric is positive definite, dominating the base metric horizontally and $d(\operatorname{artanh} r)^2$ radially. It is complete. Indeed a metric ball projects into a compact closed ball on Y and stays in a closed fiber subdisk of radius strictly less than one. The resulting closed disk bundle over that compact set is compact, and the smooth positive metric induces its usual local topology. The real dimension of $\mathcal D$ is exactly $2m$.

## 5. Equivariant contraction

We give the real-variable version of Ng Proposition 3.1 to specify the equivariance needed for simultaneous descent. Let H be any finite subgroup of the projective deck group. Choose an H-invariant positive p-plane Q. For example average a positive definite auxiliary form over unitary lifts of the projective transformations preserving h (phase choices cancel), then take the positive spectral subspace for h relative to it. Put $B=Q^\perp$, with norm from $-h$. The disk construction is H-equivariant because monodromy transports the Hodge data on the frame cover.

On the circle bundle of h-unit representatives t of F project to $a(t)=\operatorname{pr}_B t$. Use the horizontal distribution $h(t,\dot t)=0$ on this circle bundle, distinct from the disk connection in §4. The derivative on a horizontal lift of a real vector ξ satisfies
$$\|da(\dot t)\|_B^2=\|ξ\|_{\mathcal D}^2+\|\operatorname{pr}_Q\dot t\|_Q^2.$$
It is a real isomorphism by dimension. Lift the segment $(1-s)a(t_0)$ by this inverse on horizontals. The projected speed is at most $\|a(t_0)\|_B$, so completeness, compactness of the circle fibers and the smooth ODE give existence to time one with continuous dependence. Both phase multiplication and the chosen lifts of H preserve this construction. Downstairs this is an equivariant deformation retraction to $F^{-1}\mathbb P(Q)$, fixed pointwise throughout. This set is discrete because at a zero the vertical phase derivative of a is zero and the horizontal derivative is invertible. Since $\mathcal D$ is connected it consists of one point.

Restrict to H-fixed points, include the zero section of Y and project back to Y at each time. The result contracts $Y^H$ to a point in $Y^H$, including nonemptiness since the endpoint of the disk contraction is H-fixed. For trivial H this gives contractibility and hence faithfulness of the orbifold holonomy as in Ng §6. This proves O.

**Boundary of the proof.** Adding a negative fiber without the norm bound could give a degenerate horizontal metric. Treating the six-dimensional top derivative alone as surjective onto ten negative directions would invalidate the contraction. At greater Hodge depth a new term appears in the flat derivative of z, so this proof stops at nine. The conclusion concerns the projective representation and its frame cover, not a physical preparation mechanism.
