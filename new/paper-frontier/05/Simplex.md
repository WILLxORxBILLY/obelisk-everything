# B2 · Which matching statistic survives centering best?

[CellPermanent](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/CellPermanent.lean#L5-L24) adds a reading to a triangular setpoint table. Take the fully allowed rectangle from the first $n$ radial to the last $n$ vertical bins on $2n$ levels. The [invisible directions](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/EndpointKernel.lean#L5-L17) supported there are precisely $PXP$ with $P=I-J/n$, extending scalars. On that rectangle let
$$F_c(X)=\sum_{\pi\in S_n}c_\pi\prod_i X_{i,\pi(i)}.$$

**Result derived here.** For $n\ge2$, iid standard circular complex Gaussian $X$ and nonzero $c$,
$$
\frac{\mathbb E |F_c(PXP)|^2}{\mathbb E |F_c(X)|^2}\le \mathrm{per}(P)^2.
$$
Equality holds exactly for constant coefficients. With only left projection the sharp fraction is $\mathrm{per}(P)$. Thus among all full matching readings, the permanent uniquely retains the most squared norm, approaching a quarter after both projections by [X3](../03/Cells.md). This concerns the highest supported degree in the background expansion, not arbitrary lower degrees. There is no assertion about a physical sampling process.

## All orders, including complex probes

**Lemma.** For $0<t\le1/n$, $A=I-tJ$ and any finite-dimensional unitary representation $U$ of $S_n$,
$$
L=\sum_g\left(\prod_i A_{i,g(i)}\right)U_g\ \preceq\ \mathrm{per}(A)I
$$
with equality space precisely the invariant vectors. This proves POT for this whole family (regular action), hence all compound bounds, and H for any complex Hermitian PSD second factor by evaluating on the tensor of Gram vectors. For nonzero such vectors equality requires all parallel by invariance under swaps. Diagonal congruence scales by the squared absolute determinant, so the result includes arbitrary positive rescalings of the regular simplex Gram. This is a special family in every order, independent of Bai's certificates.

**Proof.** Let $P_S$ average permutations supported in $S$ and $E_k$ be its mean over $k$-sets. Put $E_0=E_1=I$, $D_k=E_{k-1}-E_k$. The key is
$$D_2\succeq D_3\succeq\cdots\succeq D_n\succeq0.$$
Here are details to avoid a representation classification. Inside a fixed set of $k$ letters the mean point-stabilizer projector minus the invariant projector is supported only on copies of the standard representation. Indeed a vector fixed by the stabilizer gives an intertwiner from the permutation module by sending a basis vector to the corresponding translate. This module splits into constants and the irreducible sum-zero space (subtract a transposition and permute a nonzero difference). On each standard copy the difference is scalar by symmetry and has trace one, since fixing one letter leaves a one-dimensional fixed space. For $k\ge3$ compare with the mean of the corresponding differences on the $k-1$ subalphabets. On the standard copy each restriction is standard plus trivial, so the mean again has trace one and is scalar. On all other summands it is positive semidefinite while the original difference vanishes. Averaging over the $k$-sets proves the chain. Also $\ker D_2$ is exactly the common swap-fixed space.

Expand each matrix factor by choosing $-t$ on $s$ positions and the identity elsewhere. The remaining permutation runs over the chosen positions. With $w_s=(n)_s t^s$ (falling factorial), $L=\sum_s(-1)^s w_s E_s$. Telescope to get
$$
\mathrm{per}(A)I-L=\sum_{k=2}^n(-1)^k w_k b_{n-k}(t)D_k,\qquad
b_m(t)=\sum_{j=0}^m(-1)^j(m)_j t^j.
$$
For $m\le n-2$ one has $b_m(t)>1/2$. To see this set $a=1/t\ge m+2$. Integrate $e^{-x}(1-x/a)^m$ on $[0,\infty)$. On $[0,a]$, $e^{-x}\ge(1-x/a)^a$, giving at least $a/(a+m+1)$. Beyond $a$ the absolute integral is $e^{-a}m!/a^m\le e^{-a}/a$ for $m\ge1$. The first bound exceeds $1/2$ by at least $1/(4a)$ and $a\ge3$. For $m=0$ use $b_0=1$.

Pair an even $k$ with the next odd index. Since $b_m=1-mt b_{m-1}$, their sum dominates $w_k(2b_{n-k}-1)D_k$, also true for a last unpaired even index. In particular the gap dominates $w_2(2b_{n-2}-1)D_2$. This proves the lemma including strictness.

## Return to the actual reading

Distinct Gaussian matching monomials are orthonormal. Their Gram matrix after projection is given by Wick contraction. With $p_g=\prod_i P_{i,g(i)}$, the entry for $\pi,\sigma$ is
$$
\sum_\rho p_\rho p_{\sigma\rho\pi^{-1}}
=\sum_\rho p_\rho p_{\rho^{-1}\sigma^{-1}\pi}.
$$
The equality uses conjugacy and inversion invariance. This is the square of the regular convolution matrix, up to the choice of left or right indexing. With row projection alone one obtains the matrix itself, so it is PSD. Its norm and top line follow from the lemma. The denominator is $\|c\|^2$. This proves the result. At $n=1$ the projection vanishes. The determinant at every $n\ge2$ has zero survival.

The proof uses only Gaussian moments of order one in each **unprojected matching**, but after projection repeated entries occur. Substituting independent uniform phases can change the numerator. For instance at $n=2$ the permanent of $PXP$ is $(X_{11}-X_{12}-X_{21}+X_{22})^2/8$, giving squared fraction $28/128$ for phases versus $32/128$ for Gaussians. No hardness assumption or circuit model enters B2.
