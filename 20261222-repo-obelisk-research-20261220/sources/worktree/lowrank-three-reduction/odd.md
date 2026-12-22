## The Odd Inertia Theorem

This necessary condition uses no shared eigenbasis, no invertibility of the reservoir, and no division by the smallest logarithmic gap. Use the aligned coordinates of the previous closure. Write $D_X,D_Y$ for the two diagonal operators of the compressed odd KKT slack. They are the logarithmic differences plus $3c+F$ on their individual matrix spaces. Let $C$ be orthogonal projection from the $Y$ space to the $X$ space, as embedded in all four by four matrices. It has norm at most one. Define
$$L=\begin{pmatrix} D_X&cC\\cC^*&D_Y\end{pmatrix}.$$
If $r$ is the odd support rank at a physical maximizing stationary point, then
$$n_-(L)\le1,\qquad n_{\le0}(L)\ge r-1,\qquad \dim\ker L\ge r-2.$$
Here counts include multiplicity. More concretely let $\alpha_i,\beta_j$ be the increasing eigenvalue lists of $D_X,D_Y$. Then
$$\boxed{\alpha_i\beta_j\le c^2\quad(i,j\ge1,\ i+j=r)}.$$
These numbers are obtained just by sorting the log differences from the marginal spectra. For example $D_X$ has eigenvalues $\ln \lambda_k(A_+)-\ln\lambda_l(B_-)+3c+F$ for positive reservoir eigenvalues. Both lists are nonnegative by positivity on each layer.

**Proof.** With $x=\operatorname{tr}X,y=\operatorname{tr}Y$, the odd slack quadratic form equals
$$L[X,Y]+\tfrac c2|x-y|^2-\tfrac c2|x+y|^2.$$
On $\ker(x-y)$ the base form must be nonnegative. On the odd support intersected with $\ker(x+y)$ it must be nonpositive. Those are losses of at most one dimension each, proving the inertia claims. On the intersection with both trace kernels even the uncompressed base equations hold by zero leakage.

Discard the first $i-1$ eigenvectors on the first side and $j-1$ on the second. This costs $r-2$ dimensions. On what remains the base quadratic form is bounded below by
$$\alpha_i\|X\|^2+\beta_j\|Y\|^2-2c\|X\|\|Y\|.$$
A strict product above $c^2$ makes this positive definite, contradicting the required $r-1$ nonpositive directions.

When $D_X,D_Y$ are positive definite, congruence by their inverse square roots shows that $cD_X^{-1/2}CD_Y^{-1/2}$ must have at least $r-2$ singular values exactly one and at most one strictly above one. Thus odd rank five needs a triple unit singular value and odd rank four needs a double. Odd rank two only needs the top singular value at least one. If a diagonal layer is singular use the original inertia formulation.

[inertia.py](inertia.py) verifies the matrix decomposition for the two support types, and two controls where the rank-one loss is attained. The controls are abstract block slacks. They need not arise as logarithmic differences. Lean checks the discrete implications, with the variational and dimension premises supplied by this proof. This condition does not exclude every compatible spectrum.

