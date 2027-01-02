# 39.3 · What the message itself can reveal

## What is forced

**Theorem 2.** In the aligned real product problem, for any real eight-plane $L$ on either input, the message support swept out by $L$ and the whole other slot has dimension at least $\max(18,r)$. If $q\le32$, complementary halves have at least $2\max(18,r)-32$ common dimensions. No nonconstant real local sharp question can be read from the message. In fact any readable nontrivial local projection $P$ must satisfy
$$
 \|P-\bar P\|=1,\qquad r\le22 .
$$
At $17\le r\le22$ the only remaining form is $\bar P=I-P$. Even this case is conditional. No existence is asserted.

## What is supplied

Use the exact common isometry $V:A\otimes B\to E\otimes M$, dimensions $16,16,r,q$ and $N=\operatorname{Tr}_M V(\cdot)V^*$ from [34.1](../report-34/01-reduction.md). Its remainder on every real unit product is $T=N(I/256)$. A local question means that some effect $0\le H\le I$ satisfies $V^*(I\otimes H)V=P\otimes I$. We can exchange the input slots in this statement. A complex projection refers to this full operator equation. No unrequested measurement is built into recovery.

## Minimum repair and proof

**Large slices.** The message support of a subspace is the span of all its output vectors contracted against arbitrary retained bras. It also equals the support of the message marginal for the uniform basis mixture there. A real product alone requires $r$ dimensions. If the indicated $8\times16$ slice fit 17 message levels, its real products would have the original retained marginal. The 16-direction exterior test gives $r\le C_{16}(17)=12$. Embed into the ambient $12\times17$ output box. This contradicts [39.2](02-certificate.md). The intersection assertion follows by dimension. At $r=25$ at least 18 dimensions belong to both halves.

**Two outcomes.** Saturation on the two eigenspaces forces their message supports into orthogonal eigenspaces of $H$ with eigenvalues one and zero. Thus all retained observables pulled back by $V$ commute with $P\otimes I$. For a real $P$ both restrictions are real product problems. Write $s\le16$ for the smaller message allocation after padding to 32, and $m$ for its input rank. Then $m\le7$. The other sector has at least eight real dimensions, so $32-s\ge18$. Thus $s\le14$ and $r\le C_{16}(14)=8$. Volume forces $r=8$, the isometry is onto and $s=2m$. Since $C_{16}(11)=5$, only $(m,s)=(6,12),(7,14)$ survive. Both violate [39.2](02-certificate.md). Dimension, rather than a presumed separate classical bit charge, forces the contradiction.

**Complex cuts.** For any Hermitian retained observable $D$ compress its pullback at an arbitrary real unit vector of the other slot. Subtract $\operatorname{Tr}(DT)I$ and call the result $S$. Real polarization gives $S^t=-S$. It is Hermitian and commutes with $P$ and $\bar P$. On each answer space choose orthonormal columns $W$ by Takagi factorization so $W^tW=\Lambda$ is diagonal nonnegative. With $C=W^*SW$, invariance gives
$$
 C^t\Lambda+\Lambda C=0 .
$$
Thus $C$ vanishes between unequal diagonal values, and is skew on each positive equal-value space. On the entire positive part one therefore has the original product law in the real coordinates given by $W$. This comparison works for all $D$ and all real inputs of the other slot simultaneously.

For $K=\operatorname{im} P$, the zero part is $K\cap\bar K^\perp$. For $K^\perp$ it is its conjugate, of equal dimension $h$. If $h=0$, the two restrictions obey the same real rules just excluded. Hence $h>0$, giving a vector on which $P-\bar P$ is identity. The norm of a difference of projections is at most one.

Take a unit zero-part vector $u$ and its conjugate. At fixed real input on the other slot, the two outputs have orthogonal message supports. Their retained marginals sum to $2T$ by taking the real vector $(u+\bar u)/\sqrt2$. Together they cost at least $r$ message dimensions. Every nonempty positive part costs another $r$, using one real-coordinate vector on it. Indeed the retained matrix element between it and the zero part vanishes for all $D$, so their message supports are orthogonal at this fixed input. The two outcomes are already orthogonal. Consequently for $r>16$ there can only be two conjugate zero parts of size eight.

**Packing those two parts.** Fix the other real input. In this last case write an arbitrary real input as $(\sum z_i u_i+\bar z_i\bar u_i)/\sqrt2$ for orthonormal $u_i$ in $K$. Stack the two output amplitudes, absorb $1/\sqrt2$, and whiten on the right by the retained Gram. With $s+t=32$ including padding, the top $s$ rows are $\sum z_i X_i$ and the bottom $t$ rows $\sum\bar z_i Z_i$. The real product law gives
$$
 X_i^*X_j+Z_j^*Z_i=\delta_{ij} I_r .
$$
Choose a generic unitary basis in $K$ so all $U_i=\ker Z_i$ have a common dimension $a$ and all $\ker X_i$ have dimension $b$. This uses only finitely many simultaneous maximal ranks, as in §39.1. Write $P_i$ for projection onto $U_i$. Then $P_j\le X_j^*X_j$ because $X_j$ is isometric there. For $i\ne j$, $X_j U_i$ is orthogonal to the image of $X_i$. Thus
$$
 \operatorname{Tr}(P_iP_j)\le\|X_j P_i\|_F^2\le s-r+b .
$$
Apply the trace-square inequality to $\sum P_i$ and repeat with the two roles exchanged:
$$
 8a^2/r\le a+7(s-r+b),\qquad 8b^2/r\le b+7(t-r+a).
$$
Adding and completing squares gives
$$
 10r+\tfrac8r[(a-r/2)^2+(b-r/2)^2]\le224 .
$$
This forces $r\le22$. The whole argument is independent of the descended rank bound.

## Next irreducible reduction

The earlier [33.5](../report-33/05-old.md) obstruction concerns the **retained** output. This theorem concerns the **sent** output. Even an onto sender need not make any of its many joint questions local. Excluding a real sharp message record does not by itself exclude a coherent sender. On the actual latest coordinate paths the old inputs span the whole other factor for each fixed latest basis vector, whatever the writer twist. Thus an exact decision on those latest labels really would force the real local projection. A decision on old path names with a latest-dependent rotation requires its own identification with such a projection.
