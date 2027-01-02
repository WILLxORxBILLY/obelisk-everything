# 36.4 · A path-level error bound without a common writer chart assumption

## What is forced

**Theorem 2.** Keep the exact minimum writer, line tests and legal turns, but let the terminal sender be any isometry in any output dimensions. Put $T=N(I/256)$ for its retained channel $N$. Let $\epsilon$ be the supremum, over actual two-write paths with optional turns, of the trace norm distance of the retained state from $T$. There is no factor of one half. Write $t_M(q)$ for the mass after the leading $q$ eigenvalues of the normalized message marginal, equivalently of the normalized retained Choi matrix. Then
$$
               \alpha t_M(q)+\beta\epsilon\ \ge\ \Delta>0.             \tag{3}
$$
The [exact coefficients](data/transport.json) give these downward-rounded endpoints.

| $q$ | $r$ | $k$ | $t_M(q)$ if exact | $\epsilon$ if $Q\le q$ | worst reference failure if $Q\le q$ |
|---:|---:|---:|---:|---:|---:|
|20|16|9|$9.46460\cdot10^{-10}$|$3.18358\cdot10^{-12}$|$6.33450\cdot10^{-25}$|
|23|16|15|$1.26646\cdot10^{-10}$|$5.05223\cdot10^{-13}$|$1.59531\cdot10^{-26}$|
|24|20|11|$9.43178\cdot10^{-11}$|$2.24225\cdot10^{-13}$|$3.14230\cdot10^{-27}$|
|25|20|13|$1.14663\cdot10^{-11}$|$4.37924\cdot10^{-14}$|$1.19861\cdot10^{-28}$|

These small constants are rigorous lower bounds. We claim no optimality. The last column assumes the pair reference test specified below. In particular the theorem does not extend by fiat to approximate writers or to a service permitting only classical recovery.

## What is supplied

Use the compact closure argument and the finite subgroup $H_0$ in [§34.1](../report-34/01-reduction.md), including the absence of the inflated 50 in the hidden squared coefficient representation. Every inequality on all finite legal words holds on their closure by continuity. Only the proof takes finite averages. No probability on commands, physical averaging device, inverse control or extra history is supplied.

## Minimum repair and proof

### From optional turns to a quantitative product comparison

Fix the last write $y_0$, put $W=W_{y_0}$ and use old line $x_0$ in the 4,320-line orbit. For a Hermitian contraction $H$ on the remainder expand
$$
 N^*(H)-\operatorname{Tr}(TH)I=\sum_p G_p\otimes C_p.
$$
Use the signed representatives and support $L_0$ of $y_0$ as in Report 34. For singular grades define
$$
 \phi_p(g)=\langle U_g W x_0,C_p U_g W x_0\rangle,\qquad
 d_p(g)=\mathbf{1}_{p\in s_g L_0}.
$$
At fixed $g$, hidden-identity front conjugations give the Fourier polynomial on the sign characters with coefficients $d_p\phi_p$ up to signs. Its absolute value is at most $\epsilon$ on every character. Parseval gives $\sum_p d_p|\phi_p|^2\le\epsilon^2$. For $p\ne0$ the mean of $d_p|\phi_p|^2$ is exactly one ninth the mean of $|\phi_p|^2$ by the incidence orthogonality of §34.1. For zero grade $d_0=1$. Thus
$$
                  \sum_p\operatorname{mean}|\phi_p|^2\le9\epsilon^2 .
$$

For fixed old input, functions obtained by varying the hidden observable lie in a **left-translation invariant** function space of dimension at most $16^2$. Indeed they pair the observable with the hidden orbit of a fixed matrix. In any orthonormal basis for the counting mean, the sum of squared absolute evaluations is constant by invariance and equals the dimension by averaging. Hence $|\phi_p(1)|^2\le256\operatorname{mean}|\phi_p|^2$. This avoids a loss proportional to the size of the group. On any real front unit vector the sum of squared Pauli expectations is 16 by orthogonality, with skew expectations zero. Cauchy–Schwarz and trace norm duality give
$$
 \|N(P_y\otimes WP_{x_0}W^*)-T\|_1\le 192\epsilon=:\delta               \tag{4}
$$
for every real $y$ and orbit $x_0$, where $P_v=vv^*$. The constant is $4\cdot16\cdot3$. Precompose by $I\otimes W$ for analysis. This preserves output spectra. No new legal path was asserted.

Coordinate and normalized signed pair lines belong to the orbit. A diagonal unit is a coordinate projector and a symmetrized off-diagonal unit is half the difference of the two signed pair projectors. Thus each of the $256^2$ retained blocks of the normalized defect in the second equation of (1) has trace norm at most $\delta/256$. The whole defect has Frobenius norm at most $\delta$.

### A stable exterior comparison

Let $P$ project onto the leading $q$ message levels and take any $k$ coordinate directions in the real front with a single old coordinate. Denote their output amplitude matrices by $W_i$, with rows on the message. Use the transpose of $T$ in the Gram convention if necessary. Put $G=\sum_i W_i^*(I-P)W_i$ and $B=T-G$. Then for every real unit $y$ on that slice
$$
     W(y)^*P W(y)\ge B-\delta I,\qquad W(y)=\sum_i y_i W_i.
$$
Indeed (4) bounds the full Gram error and Cauchy–Schwarz bounds the loss by $G$. On the spectral subspace of $B$ above $\delta$, the projected pencil is injective. The exterior comparison of [§35.4](../report-35/04-spectrum.md) limits this subspace to at most $r$ dimensions whenever some $a\le r$ fails divisibility modulo $2^{1+\lfloor(k-1)/2\rfloor}$. Here the entries in the table choose the least such $k$ for each box.

Charging all remaining eigenvalues $\delta$ apiece would lose a factor of the unknown dimension. Instead fix one selected $i$. Then
$$
 B\le W_i^*P W_i+(T-W_i^*W_i).
$$
The first term has rank at most $q$, and the second has trace norm at most $\delta$. By eigenvalue monotonicity and rank interlacing the sum of positive eigenvalues of $B$ after $q$ is at most $\delta$. Positions $r+1$ through $q$ cost at most $(q-r)\delta$. Since $T=B+G$, Ky Fan's principle bounds its tail after $r$ by these two charges plus $\operatorname{Tr}G$. Average over all slices to obtain
$$
              t_E(r)\le k t_M(q)+(q-r+1)\delta .                      \tag{5}
$$
This estimate has no dependence on the actual remainder dimension.

### Charging the row error and clipping loss

[transport.py](transport.py) expands the certificate as an equality of integer-address rows over the rationals
$$
        c=b_0 e_{\mathrm{unit}}+v+\sum_j u_j R_j,\quad
        \Delta=-b_0-\|v\|_1>0,\quad A=\|c\|_1,\quad L=\|u\|_1 .
$$
Here $R_j$ are the primitive rows of §36.2. The implementation reconstructs the entire row independently of the free-column bound (2). Every isometry row vanishes. Every product row has absolute error at most $1024\delta$. Indeed before primitive division, with $l$ marked input self-links, the comparison multiplies the normalized defect by $4\cdot16^{2-l}$. Tracing each marked input self-link costs at most $\sqrt{16}$ in Frobenius norm. The marked retained edge is not straight. Contract the remaining six unit factors by the matrix norm bound in §36.3. Exchange and conjugation preserve the estimate.

Clip the tensor to the leading $q,r$ output levels without renormalizing. In every address each of the four message edges and four retained edges can be clipped successively. A changed edge costs at most the corresponding tail mass since both endpoints have restricted norm at most its square root. All other restrictions have norm at most one. The clipped certificate is nonnegative by positivity in its own dimensions, even though its equalities may fail. Thus
$$
 \Delta\le 4A(t_M(q)+t_E(r))+1024 L\delta .
$$
Substitution proves (3) with $\alpha=4A(1+k)$ and $\beta=192[1024L+4A(q-r+1)]$.

### The reference test

Suppose for every equal coherent pair of distinct legal path names correlated with orthogonal inaccessible reference labels the restored path and reference have overlap at least $1-\eta$ with the ideal pure target, meaning its projector expectation. Purify the decoder locally. Projecting onto the target and normalizing gives a product with the environment at trace norm distance at most $2\sqrt\eta$ from the global state. For $\eta=1$ the bound below is automatic. Trace to reference and sender remainder, then dephase the reference. The two diagonal conditional remainders are unchanged by the receiver, and their mean distance to a common state is at most $2\sqrt\eta$. Their mutual distance is at most $4\sqrt\eta$. The retained mean of the actual coordinate basis paths is $T$, even with the varying twists. Convexity gives $\epsilon\le4\sqrt\eta$. At $Q\le q$, this forces $\eta\ge(\Delta/(4\beta))^2$. The receiver never obtains the reference. This is a converse for the stated test, with no claim of a matching noisy recovery protocol.
