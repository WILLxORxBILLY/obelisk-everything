# 02 · A polynomial converse with a matrix of shared products

This strengthens the [Hessian converse](../capacity/Curvature.md). It retains the quadratic products of a **single common sign operator** through every resolvent and every command. No dimension cutoff on the device or environment enters. The second certificate uses all four signs and is a separate check. Its numerical value is slightly weaker. Neither certificate asserts saturation.

## Population and test

Use [Flow](../capacity/Flow.md) for the faithful Bloch row. It suffices to lower bound the uniform input cost of every finite extension with exact output equations. The exact-infimum reduction uses faithfulness and an input-label correction flag whose weight tends to zero. The destination is readable and the same calculation applies in both rows. The sign-pair index $z=0,1,2,3$ is ordered $++,+-,-+,--$. Suppress the fixed destination. After dilating the common decoder write, in output-first order,
$$
 M_z=(\tau_{0z}+\tau_{1z})/2,\qquad K=\sum_z M_z/4,\qquad
 R_{\rm uniform}=1+\frac{\sum_z D_{\rm nat}(M_z\Vert K)}{4\ln2}.
$$
For any one letter $t$, same-letter orthogonality gives a self-adjoint **unitary** $H_t$ with eigenvalue $(-1)^i$ on the support of $\tau_{it}$. Extend by identity on the complement. There is no relation imposed between different $H_t$. They are proof variables. No sign detector is supplied to the terminal decoder.

For density matrices $M,K$ with $\mathrm{supp}(M)\subseteq\mathrm{supp}(K)$ one has
$$
 D_{\rm nat}(M\Vert K)=\int_0^1(1-u)\sup_X\left[
 2\Re\mathrm{Tr}((M-K)X)-u\mathrm{Tr}(M X^*X)-(1-u)\mathrm{Tr}(K XX^*)\right]du .
$$
Indeed, in row eigenbasis of $K$, column eigenbasis of $M$, completion of squares gives $(m-k)^2/((1-u)k+um)$ times the squared basis overlap. Integrating gives $m\ln(m/k)-m+k$ times that overlap. Zero terms follow by limits. The trace correction cancels. Any polynomial choice of $X$ underestimates the integral. This representation avoids taking a difference of two numerical relative entropies.

## Moment matrix and cost

First use just $H=H_0$. Write $B_0=I_E$ and let the other sixteen $B_r$ be the environment blocks $H_{ab}$ for output indices $a,b=0,\ldots,3$ in row-major order. Use the same blocks in **every** trial $X_z$. If $\psi=\sum_i|i\rangle\psi_i$ purifies a population $\rho$ (possibly subnormalized), form the real Gram matrix
$$
 C_{ri,sj}=\Re\langle B_r\psi_i,B_s\psi_j\rangle .
$$
The $B$'s act by identity on the purifying factor. For a mixture this formula is linear in $\rho$. The following identities hold with $m=\Re\mathrm{Tr}_E\rho$.
* $C\succeq0$, $C_{0i,0j}=m_{ij}$ and $C_{0i,abj}=C_{0j,bai}$.
* $\sum_a C_{abi,adj}=\delta_{bd}m_{ij}$ by $H^*H=I$.
* Only for the populations $\tau_{i0}/2$ is there the extra vector relation $\psi_a=(-1)^i\sum_b H_{ab}\psi_b$. Thus their Gram matrices are supported on the columns of $N_\pm=[\pm P;I]$, where $(Pg)_a=\sum_b g_{ab,b}$. Here the sign is fixed by that population.

For each polynomial trial write the real coefficient array $x_{z;i,rj}(u)$ of $(X_z)_{ij}=\sum_r x_{z;i,rj}B_r$. The adjoint array $y$ interchanges $i,j$ and $a,b$ (generator zero is self-adjoint). Evaluate the four resolvent trials and regroup by population. With $\langle D,C\rangle=\mathrm{Tr}(D^t C)$, their sum is $\sum_z\langle D_z,C(M_z)\rangle$ where
$$
 D_z=\int_0^1(1-u)\left[
 E^t(x_z-\bar x)+(x_z-\bar x)^tE
 -u x_z^t x_z-\frac{1-u}{4}\sum_w y_w^t y_w\right]du,\quad
 E=[I_4\ 0].
$$
Indeed $x_z$ acts on the list of vectors $B_r\psi_j$ and $E$ selects $\psi_i$. The real Gram argument applies without any real-state restriction.

Split the first population into its two halves. On each of these two rows and the other three whole rows, form $T$ by the following edits to $D_z$.
1. Replace the top four-by-four block by $A$. Add $I_a\otimes\Lambda$ to the generator-generator block.
2. On the top-right block replace $v$ by $(v+v^\sharp+W-W^\sharp)/2$ with $v^\sharp_{i,abj}=v_{j,bai}$. Set the other block by transposition. This edit costs zero by the first moment identity.
3. Test $N_\pm^tTN_\pm\succeq0$ for either first half, and $T\succeq0$ on each remaining row.

The tests imply a lower contribution
$$
 \langle D_{z,00}-A,m\rangle-\langle \Lambda,I_b\otimes m\rangle
$$
on that row, by the Gram identities. No solution of the moment relaxation has been assumed to extend to an actual quantum memory. Its dual inequalities alone suffice.

## Four-sign check

Use 64 generators besides identity, with group $t$ given by the blocks of $(P_t\otimes I)H_t(P_t\otimes I)$ where $P_t$ flips output bits according to $t$. At $z$, use for group $t$ the stored generator coefficients for $z\oplus t$, conjugating the **output** by $P_t$. Leave the stored identity-generator coefficients at $z$ unchanged. These latter coefficients must also be covariant under the flips for the two-row verification. The checker verifies this separately. Consequently at a different reference letter $s$ one can change output basis by $P_s$, reindex groups by XOR with $s$, and recover exactly the two reference tests. In particular the relation for that letter then uses generator group zero. Apply an independent $\Lambda$ and a free skew edit to each group. Retain all cross products between groups. The two half-population lower contributions are now repeated four times.

## Rational data and verification

Run `python3 -B dual.py`. [One sign](certificates/dual1.txt) and [four signs](certificates/dual4.txt) list integers in row-major order. First read $n$ coefficient arrays of shape $(4,4,68)$ divided by $10^{13}$, in increasing degree, with $n=10,11$ respectively. Then read $A,\Lambda,W$ divided by $10^{17}$ with shapes $(r,4,4),(r,k,16,16),(r,k,4,64)$ for $k=1,4$ groups and $r=5,2$ population rows. The sign order and half-state order above fix the indexing.

Use $p_i=P_i^{(1,0)}(2u-1)$, the shifted Jacobi polynomials. Weight $1-u$ gives squared norms $h_i=1/(2i+2)$. The entries of multiplication by $u$ in the integral are zero beyond the first off-diagonal. They equal $h_i(1-1/((2i+1)(2i+3)))/2$ on the diagonal and $h_{i+1}(i+2)/(4i+6)$ at $i,i+1$ by the Jacobi recurrence. Thus even the highest-degree integral is rational with no quadrature remainder.

The checker performs the integrations after clearing denominators. For each required symmetric matrix it chooses a candidate integer change of coordinates by numerical eigendecomposition, then proves the resulting congruence strictly diagonally dominant with positive diagonal **in integers**. This also proves invertibility of the change of coordinates. An upper bound on $\ln 2$ uses 32 terms of the atanh series at $1/3$ and the geometric tail. The [receipt](certificates/dual.json) records the exact nats beyond the origin term, the integer positivity margins on the scaled matrices and downward rounded bits for the entire rate.

| Trial | Strict lower bound |
|---|---|
| Degree 9, one sign | 1.270445769092 |
| Degree 10, four signs | 1.270445697787 |

The search used a log-determinant barrier on these positive slacks, with a lift of the output-only resolvent as starting point. More generators do not force a better **found** certificate. The check never trusts the optimization status.
