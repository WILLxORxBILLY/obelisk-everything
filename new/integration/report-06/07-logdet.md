# 07 · Sharp cost of coherent probing

## Theorem 7

For the original qubits put $a=(\ln2)/4$, $L=\log_2(1/\varepsilon)$ and $l=\log_2 T$. The following expressions times $1+o(1)$ are **unrestricted upper bounds** on $d=\log_2 D_Q$. They improve the parameter choices in 02. They are also matching lower bounds **within the implementation class specified below**, including arbitrary coherent repacking of unselected probes.

| Row | Precision | Bits |
|---|---|---:|
| 1 | $L=T^\beta,\ 0<\beta<1/2$ | $\sqrt{T\ln T/2}$ |
| 2 | $L=\sqrt T$ | $\sqrt T\,l/(2\log_2 l)$ |
| 3 | $L=T^\beta,\ 1/2<\beta<1$ | $(1-\beta)L/(2\beta-1)$ |
| 4 | $L=\lambda T,\ 0<\lambda<\infty$ fixed | $\lambda T\log_2 l/l$ |
| 5 | $L=\lambda T l,\ 0<\lambda<1/2$ fixed | $T h_2(\lambda)$ |

Consequently **every $L=o(T\log T)$ permits sublinear quantum bits**, by monotonicity and then $\lambda\downarrow0$ in row 5. Even exponentially small positive error separates the quantum and classical orders. The exact deterministic bound can improve row 5 for the unrestricted problem.

### Achievability

Use 02 with overflow at $m$, costing $K+\log_2\sum_{j<m}\binom Tj+O(\log T)$. Row 1 is proved there. For the others use these choices, rounding up and taking any fixed sufficiently small $\eta>0$.

| Row | $K$ | $m$ |
|---|---:|---:|
| 2 | $\sqrt T\, l/(\log_2 l)^2$ | $(1+\eta)L/\log_2 l$ |
| 3 | $L/l$ | $(1+\eta)L/((2\beta-1)l)$ |
| 4 | $T/l$ | $(1+\eta)L/l$ |
| 5 | $T/l$ | $(1+\eta)\lambda T$ |

The guaranteed negative log tail $m\log_2(mK/(\mathrm e a T))$ is $(1+\eta+o(1))L$ in each case. For $m=o(T)$ the log volume is $(1+o(1))m\log_2(T/m)$, and in row 5 it is $T h_2((1+\eta)\lambda)+o(T)$ when $(1+\eta)\lambda<1/2$. Let $\eta$ decrease to zero.

### Scope of the lower bound

Take $1\le K\le T/2$, $N=T-K-2$. Start with $x$ and consider $N$ independent fair position resets. These words all have side left. Impose two tests of the **internal implementation**, only on this subexperiment.

1. At each reset time there exists a common channel on the resulting memory giving the current position's pure probe from 02 with mean complementary probability at most $\varepsilon$, averaged over the words. Use $z=(1-c^{1/K})/2$, $c=1/\sqrt2$. This channel need never be applied in operation.
2. After this prefix append $c_0$ then $K$ gates setting position zero with arbitrary bank bits. There exist orthogonal projectors $P_h$ indexed by the $2^K$ bank strings capturing at least $1-\varepsilon$ of each corresponding mean state.

The construction in 02 satisfies both when the tail is at most $\varepsilon$. On survival the pending bit is exact, and the bank log remains present at the last gate. The experiment itself demands neither internal test. A device using a different encoding can evade the converse. No such extra obligation enters any unconditional claim.

### Binary write inequality

For a rectangular amplitude matrix define $F_t(A)=\ln\det(I+tAA^*)$, $t>0$. If $W_i=|\phi_i\rangle\otimes V_i$ are isometries appending the pure probes with any other isometric action on the old input, then
$$
 F_t([W_0 A,W_1 A]/\sqrt2)\ge F_{t(1-z)}(A)+F_{tz}(A).
$$
Use the column Gram determinant. Write $H=I+tA^*A/2$, $B=\sqrt{t/2}\,AH^{-1/2}$. The block determinant is
$$
 (\det H)^2\det(I-(1-2z)^2 C^*C),\qquad C=B^*V_0^* V_1 B.
$$
For every integer $j\ge1$, Schatten Hölder gives $\operatorname{Tr}|C|^{2j}\le\operatorname{Tr}(B^*B)^{2j}$. Expand the log of the second determinant in its absolutely convergent negative series since $\|B\|<1$. Its minimum occurs for aligned isometries. There the two blocks diagonalize into $I+t(1-z)A^*A,I+tzA^*A$. No eigenvalue-by-eigenvalue ordering is assumed.

### A rare spectral shell bounds actual dimension

Factor the state after $x$ as $A_0A_0^*$ and recursively concatenate the two updated matrices divided by $\sqrt2$. At each depth $AA^*$ is the actual mean of trace one. Dilate the probe test isometrically after the two updates. Project each resulting isometry onto its required probe to obtain an environment contraction $V'_i$. Replace it by an isometry from the polar decomposition, enlarging the environment if needed. The squared Frobenius error on the current columns is at most twice the complementary mass since $(1-\sqrt x)^2\le1-x$. Thus one ideal step differs from the actual dilated step on the actual columns by at most $\sqrt{2\varepsilon}$ in Frobenius norm.

Embed each actual input memory by the previous test dilation. Extend the next ideal environment isometries arbitrarily from this embedded subspace, with a common new output space containing the next actual dilation. On actual inputs the bound holds. On the carried difference normalized concatenation preserves Frobenius norm. Hence the final ideal matrix $Y$ differs from the embedded actual one by at most $N\sqrt{2\varepsilon}$. The determinant inequality applies at every ideal step.

Appending any bank string preserves singular values. Some $P_h$ has rank $r\le D/2^K$. Project the actual matrix for that string, pull back by its unitary and embed. The result $X$ has rank at most $r$, squared Frobenius norm at most one and $\|Y-X\|_F^2\le9T^2\varepsilon$. Also $d\ge K$. By $YY^*\le2XX^*+2(Y-X)(Y-X)^*$ and the log determinant derivative bounded by the identity on positive increments above $I$,
$$
 F_t(Y)\le r\ln(1+2t)+18tT^2\varepsilon .
$$
Iterate the lower inequality on the ideal tree, using $\det(I+tA_0A_0^*)\ge1+t$. For **any** $0\le j\le N$, let $p_j=z^j(1-z)^{N-j}$ and take $t=1/p_j$ to get
$$
 \boxed{2^{d-K}\ln(1+2/p_j)\ge
 \binom Nj\left(\ln2-\frac{18T^2\varepsilon}{\binom Nj p_j}\right).}
$$
Since $\ln(1+2/p_j)=O(T\ln T)$ uniformly, a shell of probability at least $100T^2\varepsilon$ yields $d\ge K+\log_2\binom Nj-O(\log T)$.

### Evaluating the certificate

Take the binomial mode $j_0=\lfloor(N+1)z\rfloor$ first. Its mass is at least $1/(N+1)$. For row 1 consider $K=O(\sqrt{T\ln T})$ by $d\ge K$. Bounded $K$ costs linear bits by the mode. Otherwise $z\sim a/K$, so the mode costs $(1+o(1))aT\log_2 K/K$ in addition to $K$. On any subsequence with $\log_2 K/l\le 1/2-\xi$ for fixed $\xi>0$, the mode alone exceeds the claimed order. Thus $\log_2 K\sim l/2$ on a competitive subsequence. Arithmetic-geometric mean gives the first coefficient.

For rows 2–4 restrict $K$ to at most twice the displayed leading bit budget, hence $N\sim T$. Choose $j$ as for $m$ above, replacing $1+\eta$ by $1-\eta$ and rounding down. If $j_0\ge j$, the mode already gives at least this log volume up to $O(\log T)$, since $z<1/4$. Otherwise $Nz\le j+1$, $z\ge a'/K$ for a fixed $a'>0$, and
$$
 -\log_2\left(\binom Nj p_j\right)\le j\log_2(jK/(a'N))+O(j+1).
$$
This uses $\binom Nj\ge(N/j)^j$. The logarithm on the right is at most $(1+o(1))\log_2 l$ in row 2, $(2\beta-1+o(1))l$ in row 3 and $(1+o(1))l$ in row 4. Thus the shell has sufficient mass. Let $\eta\downarrow0$ to obtain the coefficients.

In row 5 pass to a subsequence $K/T\to q\in[0,1/2]$. Take $j$ just below $\min(\lambda T,N/2)$ by a factor $1-\eta$. Since $z\ge a'/T$ and $1-z\ge1/2$, even $p_j$ alone suffices. After $\eta\downarrow0$ the lower rate is at least
$$
 q+(1-q)h_2(\min\{\lambda/(1-q),1/2\})\ge h_2(\lambda).
$$
This proves the five conditional leading laws.
### A failed stronger spectral claim

One cannot replace the log determinant argument by saying that alignment maximizes every top eigenvalue sum. Take $AA^*=\operatorname{diag}(9/10,1/10)$ and probe overlap $9/10$. With aligned isometries the top two eigenvalues sum to $19/20$. With relative swap the two paired blocks each have trace $1/2$ and determinant $(9/100)(1-81/100)/4$. Thus the top two sum to $(1+\sqrt{1-4(9/100)(1-81/100)})/2>19/20$. The highest single eigenvalue meanwhile drops. The [exact controls](det.py) include this reversal, 108 rational determinant comparisons and 36 shell tests for the alternative rational write weight $z=1/(4K)$. The finite shell inequality holds for that weight by the same proof. The leading coefficients above use the smaller precisely calibrated weight of 02.
