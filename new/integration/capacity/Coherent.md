# A coherent extension on two complementary graphs

The [Bloch problem](Bloch.md) admits an exact one-step witness with cost between **1.270619955521 and 1.270619955522** bits. This is a sequential upper bound by the [menu theorem](HiddenQuantum.md), including all memory used to implement the witness. The graph coordinates are an offline specification of the matrices. The device has no classical sample of a predecessor or a past command available at the stop.

## Construction

In flag-first order use six copies of the four-dimensional output. Write $P$ for partial trace over the flag. The [parameter list](graph-vector.txt) consists of signed integers divided by $10^{14}$. Read the first 144 in row-major order into $A$ of size 12, then two upper triangles in row-major order (78 each), reflected to symmetric matrices $U,L$. Define
$$
 V=\binom{I}{A},\quad W=\binom{-A^T}{I},\quad
 \mathcal L(R)=3R+\sum_{i,j=1}^3 A_{ij}R A_{ij}^T
$$
using four-by-four blocks. These graphs are orthogonal. Set
$$
 R=\mathcal L^{-1}(\sigma_{0,++}/2-P(VUV^T)),\qquad
 R'=(\mathcal L^*)^{-1}(\sigma_{1,++}/2-P(WLW^T)).
$$
Indeed $P(V(I_3\otimes R)V^T)=\mathcal L(R)$, with the adjoint identity for $W$. Form
$$
 H=V(U+I_3\otimes R)V^T,\quad G=W(L+I_3\otimes R')W^T,\quad M=H+G.
$$
The rational certificate below proves invertibility, both exact marginals, and $M>0$. Thus $H,G$ are positive on their respective subspaces and each has trace one half.

For signs $z$, let $T_z$ exchange flags 0 and 3 for a negative first sign, and flags 1 and 4 for a negative second sign (zero-based). Simultaneously apply $X$ to each negative output coordinate. Conjugate $2H,2G$ by $T_z$ to get $\rho_{0z},\rho_{1z}$. Dropping the flag gives the required states. The two ranges for a fixed command remain orthogonal.

Take a half-weight direct sum of $\rho_{iz}$ and the output-swapped $\rho_{1-i,\mathrm{swap}(z)}$. This gives a 48-dimensional witness. Both summands decode by the same partial trace. The summand label has input-independent law. The uniform distribution maximizes Holevo information by concavity and invariance under sign flips and exchange (the latter interchanges the summands). Orthogonality contributes exactly one bit. Both summands give the same remaining uniform Holevo term. The cost is therefore
$$
 1+S\left(\tfrac14\sum_z T_z M T_z^T\right)-S(M).
$$
The construction applies at each destination. Only the ordinary rank, plan and clock implementation is needed. The terminal discard is part of the requested channel.

## Search and verification

A search restricted to four classical flags improved the first construction to about 1.27205. Adding two constant assignments reached about 1.27161. Varying the complementary subspaces across flag blocks improved this again. These search values have no optimality status. In particular optimizing the entries of fixed blocks cannot justify restricting the quantum problem to those blocks. Rounding a floating solution directly also loses the terminal equations. The two small inverse maps above restore them exactly.

Run `python3 -B capacity/coherent.py` from the integration directory. [Checker](coherent.py) and [receipt](../logs/coherent.txt). For each entropy, floor the entries after multiplying by $10^{18}$. The error norm after rescaling is at most $24/10^{18}$ by the row sum bound. Bisect the integer spectrum by sign changes of leading principal determinants of the shifted matrix starting at $+1$ (fraction-free symmetric elimination, no zero pivots accepted). The inertia count follows from the successive determinant ratios in $LDL^T$. Expand every enclosure by the norm error, then use the rational log bounds of [bloch.py](bloch.py). This checks positivity even for the smallest eigenvalue. Neither optimization nor floating point enters the verification. This is an arithmetic certificate with a written proof of its interpretation.
