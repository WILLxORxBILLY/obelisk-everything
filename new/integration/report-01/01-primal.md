# 01 · The exchange flag can be removed

Use the [unchanged Bloch task](../capacity/Bloch.md). Denote the two-qubit swap by $S$, set
$J=I_2\otimes\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$
and $T=J\otimes S$ in environment-first order. Let $L$ embed two copies of the output into environment positions 0 and 2. The columns of $L,TL$ together form an orthonormal basis and $T^2=-I$. Use symmetric real $8\times8$ matrices $A,Y$ given by successive row-major upper triangles of [72 integers](certificates/frame16.txt) divided by $10^{14}$. Put
$$
 V=L+TL A,\qquad H=V(Y+I_2\otimes R)V^t,\qquad G=THT^t .
$$
Choose the symmetric $4\times4$ matrix $R$ by the ten linear equations $\mathrm{Tr}_E H=\sigma_{0,++}/2$. The rational solve is nonsingular. Since $V^tTV=A^t-A=0$, $HG=0$. The certificate proves $M=H+G>0$, so both halves are positive, each of rank eight and trace one half. They have exactly the required partial traces, related by the swap.

Use $U_{ac}=\mathrm{diag}(1,1,c,a)\otimes X^{[a<0]}\otimes X^{[c<0]}$.
The signals are the conjugates of $2H,2G$ by $U_{ac}$. The relation $T U_{ac}=U_{ca}T$ makes the exchange symmetry exact. Conjugation by $T$ exchanges the origins and swaps the command signs. Together with the flips it acts transitively, so concavity gives the uniform worst prior without a second summand. All real eigenvalues of both $M$ and $\bar M=\sum U_{ac}M U_{ac}^t/4$ have even multiplicity since $T$ preserves each real eigenspace and squares to minus identity. The environment is dropped by one common terminal partial trace. Use this same row for each readable destination and the charged sequential implementation in [HiddenQuantum](../capacity/HiddenQuantum.md).

## Independent arithmetic

[primal.py](primal.py) uses python-flint 0.9.0. It reconstructs the previous [32-dimensional witness](../capacity/Compact.md) and this one with fresh matrix code and symmetric ten-variable solves. The old graph is checked before adjoining its exchange copy, which does not alter the uniform cost. All signs, both marginals, products and normalizations are exact. For each rational symmetric matrix count roots strictly above a dyadic point by variations in the translated characteristic polynomial. Descartes is exact here since all roots are real (apply to both signs after removing zero roots). The triangular shift in the code acts on $2^{nd} p(t/2^n)$ at integer $t$ for polynomial degree $d$. The resulting [integer intervals](certificates/spectra.json) of width $2^{-68}$ include multiplicities. Arb ball arithmetic encloses $1+S(\bar M)-S(M)$ at 240-bit precision.

| Witness dimension | Cost in bits per update |
|---|---|
| 32 | $1.270586289361818224\pm 7.56\cdot10^{-19}$ |
| 16 | $1.270586289361807934\pm 4.32\cdot10^{-19}$ |

The strict improvement is tiny. The main gain is exact covariance at half the auxiliary size. Near-degeneracy motivated a search for the signed swap intertwiner, then fitting the symmetric graph, reoptimizing its parameters and restoring the equations. These arithmetic results do not establish a minimum at this dimension. Transitivity justifies a symmetric direct sum in general. It does not force the four-dimensional environment representation above.
