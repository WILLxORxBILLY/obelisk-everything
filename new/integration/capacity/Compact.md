# A smaller coherent witness

For the [two-vertex experiment](Bloch.md) a one-step witness of dimension **32** costs between **1.270586289361 and 1.270586289362** bits per update. This supersedes the [48-dimensional construction](Coherent.md). Its common decoder, sign action on the output, exchange symmetrization and conversion to reversible sequential memory are the same. There are four environment coordinates before exchange. They carry the diagonal action $\mathrm{diag}(1,1,b',a)$ on input signs $(a,b')$, tensor the two local output flips. The average of the conjugates of the base matrix $M$ is denoted by $\bar M$.

Read [328 integers](compact.txt) with denominator $10^{10}$ as two row-major $16\times8$ matrices $V,W_0$ and the row-major upper triangles of symmetric $8\times8$ matrices $U,L$. Set
$$
 W=W_0-V(V^TV)^{-1}V^TW_0.
$$
For each triple $(T,Y,\sigma)=(V,U,\sigma_{0,++}),(W,L,\sigma_{1,++})$ solve
$$
 \sum_{ij} T_{ij}R T_{ij}^T =\sigma/2-P(TYT^T)
$$
using all four-by-four blocks and the partial trace $P$ over environment. The two matrices $T(Y+I_2\otimes R)T^T$ are the halves $H,G$. Again $V^TW=0$ and positivity of $M=H+G$ suffices. Twice the individual halves after sign conjugation give the required signals. Take the independent half-weight exchange copy as before. The exact Holevo maximum is $1+S(\bar M)-S(M)$ by transitivity and same-letter orthogonality.

[Checker](compact.py) · [receipt](../logs/compact.txt). Run `python3 -B capacity/compact.py`. All inverses, marginals, inertia and entropy enclosures are checked as in [Coherent](Coherent.md). Both reduced output equations hold exactly. Dropping two small spectral directions of the former environment was only a search heuristic. Reoptimizing the frames and restoring the equations was essential. A positive definite solution of this size does not imply an optimal dimension bound.
