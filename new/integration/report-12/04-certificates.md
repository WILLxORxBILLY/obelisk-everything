# 04 · Continuous matrix certificates for the path theorem

All actual devices have $t>0$. The scaled algebra extends through zero so that one proof covers arbitrarily large degrees. Use $z=t^2,\ \beta=(1-z)/(1+z)$ and the compression of [Chapter 03](03-path.md). The six- and seven-hub tests at degree three use the original uncompressed diagram and [three.py](three.py), with rational targets $78963/100000$ for the excluded fork and $791/1000$ for the passing path. The first lies below the claimed degree-three threshold of the construction and the second strictly above $v=2/3$. The verifier sets constrained entries exactly and checks every leading principal minor.

### Dual for all higher degrees

For a tree on $m$ hubs fix a bipartition $\sigma_i=\pm1$. At internal edge $e$ use incidence vectors $f_e+t z_e$ and $f_e-t z_e$ at its positive and negative ends. Here $z_e$ is a vector, distinct from the scalar $z=t^2$. The remaining incidence at hub $i$ is $-S_i$ where
$$
 S_i=\sum_{e\ni i}(f_e+\sigma_i t z_e),\qquad Z_i=\sum_{e\ni i} z_e .
$$
Write $w_i$ for the opposite private endpoint. This is exactly the relation gauge, so these variables have no extra physical role. The edge tests (1) imply
$$
 \|z_e\|^2-\|f_e\|^2\le0,\qquad
 u_i(\|S_i\|^2+\|w_i\|^2)+2(1+t^2)\sigma_i\langle Z_i,w_i\rangle\le0,\quad
 u_i=\sqrt{l_i-1+v}.
$$
For the second formula use $\langle f_e-\sigma_i t z_e,w_i\rangle=0$ for **every** $e$ by same-color orthogonality. This verifies the signs without any symmetry assumption on the two arms.

[fork.py](fork.py) takes a positive linear combination of these forms and adds the following vanishing terms, each with free scalar coefficients.

1. Twice the inner product between two internal incidence vectors of the same color at different hubs.
2. Twice the inner product of two bank vectors of the same color.
3. Twice $t$ times the inner product of a bank vector with any same-color internal incidence vector.

For the long fork, the double forks and the side fork use $v=.636+.110t^2$. On each certification interval replace $u_i$ by its tangent at the midpoint $t_0$, namely
$$
 \frac{l_i-1+.636+.110t t_0}{\sqrt{l_i-1+.636+.110t_0^2}} .
$$
This is a lower bound by Cauchy–Schwarz. A positive definite combined matrix with these smaller coefficients still excludes the original test. For the short fork use $v=.652$ directly. The resulting matrices in variables $(f,z_e,w)$ have order $3m-2$. Positive definiteness contradicts feasibility since not all vectors vanish.

### Primal for the two short paths

[short.py](short.py) checks actual Gram matrices. Index sites $0,\ldots,m-1$ with signs $\sigma_i=(-1)^i$, and links by their left site. Write $W_i=-\sigma_i w_i$. Supply a Gram matrix $Q$ for the concatenated list $(z_e,W_i)$, a matrix $J$ and a vector $d$. The $f$ Gram $U$ has diagonal $d$ and for $e<g$ has
$$
 U_{eg}=t^2\left(-Q_{eg}+\mathbf1_{g=e+1}\sigma_g(J_{eg}+J_{ge})\right).
$$
The cross Gram from $f$ to $(z_e,W_i)$ is $t[J,\ Q_{zW}\operatorname{diag}(\sigma_i)]$. Enforce $J_{eg}+J_{ge}=0$ for nonadjacent distinct edges and $Q_{W_i W_j}=0$ for distinct sites of equal parity. These identities give every required same-color orthogonality by expansion. For adjacent links the only enforced orthogonality is on the side opposite their common site. The internal tests become $d_e-Q_{ee}>0$. The bank tests are
$$
 2(1+t^2)\sum_{e\ni i} Q_{e W_i}
 >
 u_i\left(Q_{W_i W_i}+
 \sum_{e,g\ni i}[U_{eg}+t^2(\sigma_i(J_{eg}+J_{ge})+Q_{eg})]\right).
$$
Positive definite full Gram ensures the incidences have nonzero norms at $t>0$. This gives strict feasibility, with no implicit extra dimension cost.

### Exact checks over intervals

The saved JSON rows are integer coefficients in units of $10^{-10}$ at the specified parameter nodes. They are certificate inputs. No optimization software is required to check them. The verifier uses local Lagrange interpolation on six nodes for duals and four nodes for primals. The first interval extends back to zero. The primal coordinate $t$ is in thousandths as recorded in the first entry of each data row. The dual nodes are equally spaced from $.001$ through $.289$. All coefficients and forms are specified by the scripts, including node selection near the ends.

On each interval all matrix entries and scalar tests are polynomials of degree at most eight for the dual and five for the primal. Transform the values at equally spaced nodes to Bernstein coefficients by inverting the Bernstein evaluation matrix using outward-rounded balls. If needed subdivide and repeat. Positive scalar coefficients and positive definite matrix coefficients suffice on the **entire** closed interval by nonnegativity and partition of unity. For each symmetric coefficient matrix $C$, a numerical basis $Z$ suggests a congruence. Directed rounding verifies positive diagonal dominance of $Z^t C Z$ with those specific dyadic entries. This itself proves $Z$ is invertible and $C$ is positive definite. Eigenvalue tolerances are never an acceptance test.

[Receipt](certificates/geometry.log). The finite checks comprise 252 primal Bernstein matrices and 2,223 dual Bernstein matrices, in addition to the rational checks and the uniform Fourier estimate. The proof uses independent continuous parameters for these comparisons. For a fixed degree the translation back to $v$ always uses the actual corresponding $t$.
