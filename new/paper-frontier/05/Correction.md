# U3 · The cost of the first reversed face

[U2](Bigons.md) gives a logarithmic comparison. Here is a stronger relative estimate at fixed $n$ and fixed strictly positive real $A=\beta/2$. Use $s=1$, zero offsets, normalized Haar measure, and write $Z_0$ for the Wilson partition function and $C_k=\mathrm{per}(A\otimes J_k)/(k!)^{2n}$. Let $x$ be the maximizing doubly stochastic scaling from U2. Then
$$\frac{Z_0 W_k}{C_k}=1+\frac1k\sum_{ij}\frac{A_{ij}^2}{x_{ij}}+o(k^{-1}).$$
The partition function matters even at arbitrarily large charge. More precisely, with $\mathcal T(x)$ the sum over spanning trees of the complete bipartite graph of the products of their edge weights,
$$C_k\sim \frac{\exp(-nk\log k+kG)}{(2\pi k)^{(2n-1)/2}\sqrt{\mathcal T(x)}}.$$
In particular the log comparison for this geometry has an explicit logarithmic term and constant. These are written deductions using classical Poisson tilting, Fourier inversion and the matrix-tree identity.

**Proof.** Write $x_{ij}=a_i A_{ij} b_j$ with positive factors. Let $D$ take the positive margins with the last column total dropped. They determine the omitted margin. Write $d=2n-1$, $h$ the all-ones vector of length $d$, and $p_k(u)$ the probability of margins $kh+u$ under independent Poisson counts of means $kx_{ij}$. Then
$$p_k(0)=e^{-kn}k^{kn}\left(\prod a_i b_i\right)^k C_k.$$
Here $G=n-\sum_i\log(a_i b_i)$. For any nonnegative integer table $v$ of reversed counts the forward margins increase by $Dv$. Multiplying by the reversed weight therefore gives the exact formula
$$\frac{Z_0 W_k}{C_k}=\sum_{v\ge0}\frac{p_k(Dv)}{p_k(0)}
\prod_{ij}\frac{(A_{ij}^2/(kx_{ij}))^{v_{ij}}}{v_{ij}!}.$$

For each fixed $u$ we have
$$p_k(u)\sim(2\pi k)^{-d/2}(\det(D\,\mathrm{diag}(x)D^T))^{-1/2},\qquad
\sup_u p_k(u)=O(k^{-d/2}),$$
where the determinant is of the whole $d$ by $d$ product. Indeed the columns $d_e$ of $D$ generate the integer lattice. Edges to the deleted node give the row units and subtraction gives the remaining units. The centered characteristic function on the torus is
$$\exp\left(k\sum_e x_e(e^{i d_e\cdot t}-1-i d_e\cdot t)\right).$$
Its modulus is exponentially small outside any neighbourhood of zero and bounded by $e^{-ck|t|^2}$ within a sufficiently small one. Rescale by $\sqrt k$ and use dominated convergence in Fourier inversion. The shift phase tends to one. Taking absolute values gives the uniform upper bound. Changing signs on the column coordinates makes the covariance a reduced weighted Laplacian. Cauchy–Binet gives the tree sum because the square incidence minors vanish on cycles and have absolute value one on trees by leaf elimination.

Now the zero table contributes one. Each single reverse face has probability ratio tending to one. The sum for two or more reversed faces is $O(k^{-2})$ by the uniform bound and the exponential series. This proves both formulas. With all entries $A_{ij}=a$ the correction is $n^3a^2/k$ and $C_k=a^{nk}(nk)!/(k!)^{2n}$. At $n=1$ this agrees with the first correction in the modified Bessel series.

**What the endpoint map adds.** The same proof works on any connected allowed support with an everywhere positive doubly stochastic filling (sum over its edges). The integer span follows by the same tree determinant. In the original triangle all strictly off-diagonal entries are forced to zero on this face. One may not plug the resulting zeros into this formula. At $n=2$, a reverse count on the upper off-diagonal forces the same forward count there, with no change in either diagonal. That face supplies a whole factor $\sum_v A_{12}^{2v}/(v!)^2$ even in the leading numerator. It cancels from the normalized moment because it also factors out of $Z_0$. This is an exact example of the support requirement.
