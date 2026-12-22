# Quantum audit | S10 and S2

20 December 2026. Written mathematical audit, exact finite algebra and targeted primary literature checks. No Lean replay, external submission or priority certification. Sources were read in place. Line references for S10 refer to [the note](../../../Downloads/Obelisk-Von-19Dec/N12-global.md) and [the local kernel](../em-p5-fermionic-mre-bound/ExactFiniteNOptima.lean). S2 references [the December 19 manuscript](../local-paper-packages-2026-12-19/paper-09-renyi-entangled-reference/main.tex).

## S10 | Closed for the stated pure, fixed-parity domain

The minimum purity is $23/128$ and maximum magic entropy is $\ln(128/23)$. Modulo scalar phase there is one Spin(12) orbit in each parity, exchanged by a Majorana. A balanced vacuum/full cat represents the even orbit. This says nothing about coherently mixing parities or seven modes.

**Prior result to credit explicitly.** The objective and finite-size question occur in [Hoshino, Matsuda and Ashida, Eq. (5) and surrounding text](https://arxiv.org/pdf/2610.02075#page=2). The decisive normal form already appears up to full particle–hole exchange in [Gigena, Diaz, Petrovich, Rossignoli and Cerezo, Eqs. (64)–(65)](https://arxiv.org/pdf/2612.02613#page=15). They maximize overlap with the filled determinant, remove the four-body amplitudes by stationarity, and use the passive skew decomposition on the two-body term. Full exchange of six modes is an even product of Majoranas. Their proof therefore gives exactly the reduction needed here. The subsequent nonunitary classification of convertibility in that paper would not by itself preserve purity. I found no matching proof of the optimum and its unitary equality orbit in the targeted literature search. The normal form should carry no novelty claim.

### Independent proof with a covariance remainder

The following derivation and [small exact verifier](quantum_identity.py) replace the large Gram certificate for this purpose. For normalized inputs let $\Gamma_{ab}=\tfrac i2\langle[\gamma_a,\gamma_b]\rangle$. A quantitative consequence is

$$
128\nu_2-23\ \ge\ \tfrac32\|\Gamma\|_F^2+\tfrac{29}{48}\|\Gamma\|_F^4.
$$

Both sides vanish on the cat and both equal 105 on the vacuum.

1. **Domain reduction.** The ordinary transpose in kernel lines 351–375 gives the second ket action. Each generator $\gamma_a P\otimes\gamma_a$ squares to $-I$ and commutes with all others. Simultaneous Spin conjugation preserves their sum by orthogonality. Simultaneous reflection by a Majorana reverses the generator sum by flipping parity, equivalent to conjugating the splitter by $P\otimes I$. For a fixed-parity input this changes the output by local unitaries and phase. Covariance undergoes real orthogonal conjugation in either case. Thus consider even input. Even flips cover the even coordinate basis, so a maximal vacuum overlap is positive. Pair creation minus its adjoint and $i$ times their sum are both tangent directions. The two first derivatives of overlap squared kill both parts of every two-body coefficient. Hodge duality and unitary skew decomposition put the four-form on the complements of three pairs, including at deficient rank. Pair phase sums act on these complements by the invertible off-diagonal-ones matrix. After fixing phases the residual six-body phase is allowed to be arbitrary across the family, not independently adjustable for a given generic state.

2. **Logical coordinates.** Encode each pair by $00,11$. The logical input has coefficients $(a,0,0,b,0,c,d,ez)$, real nonnegative amplitudes and $|z|=1$. Put $n=\langle q|q\rangle$, $R_i=\mathrm{Tr}_{\ne i}|q\rangle\langle q|$, $O_i=2R_i-nI$ acting on slot $i$, $t_i=\tfrac12\mathrm{Tr}_{i}(O_i^2)$ using the local two-dimensional matrix, and $D=a^2e^2z^2+4abcd$. The unnormalized identity is

$$
128\nu_2(q)=26n^4+4n^2\sum_i t_i+6\sum_i t_i^2+
8n\|(O_1+O_2+O_3)q\|^2-48|D|^2.
$$

Here purity uses the unnormalized kernel expression. To reproduce the finite identity directly, for each pair of encoded occupations $x,y$ put $L=x\mathbin{\mathrm{xor}}y$ and sum over all submasks $T\subseteq L$. The coefficient going to $(x\mathbin{\mathrm{xor}}T,y\mathbin{\mathrm{xor}}T)$ is
$$
2^{-|L|/2}(-1)^{|T||x|+\binom{|T|}{2}+\sum_{m\in T}|L\cap[0,m)|}.
$$
Indeed the two rotations on a mode cancel on equal occupations. On unequal occupations they combine into identity plus a signed simultaneous flip divided by $\sqrt2$ (kernel 505–512). Every preceding flip changes first-copy parity and leaves the difference mask fixed. This gives the binomial sign. The verifier builds all columns by this closed expression, sums squared column overlaps, and independently expands the displayed moments. The two polynomial dictionaries coincide exactly in all 78 Laurent coefficients. No Gram matrices, numerical fit, imported study code or phase minimization enter this calculation.

3. **Bound.** Write $q=|0\rangle u+|1\rangle v$ across any single-qubit cut, $W=[u,v]$, $J=\sigma_y\otimes\sigma_y$. Directly $\det(W^T J W)=-D$ for each cut. The two-column exterior-product Cauchy inequality applied to $\overline W,JW$ gives $|D|\le\det(W^*W)=\det R_i$. At $n=1$ this equals $(1-t_i)/4$. Therefore $48(1/16-|D|^2)\ge\sum_i(2t_i-t_i^2)$ by averaging over cuts. Also $\langle O_i\rangle=t_i$ so the squared norm term is at least $(\sum_i t_i)^2$. Subtracting 23 yields at least $6\sum_i t_i+5\sum_i t_i^2+8(\sum_i t_i)^2$. Cross-pair Majorana bilinears have zero expectation by pair parity. Among the six within-pair bilinears each logical Pauli occurs twice up to signs (the two mode parities give $Z$, the four intermode products give two each of $X,Y$). Including both triangles of the antisymmetric matrix gives $\|\Gamma\|_F^2=4\sum_i t_i$. Apply $3\sum t_i^2\ge(\sum t_i)^2$.

4. **Equality.** All three reductions must be maximally mixed. Their off-diagonals give $be=ce=de=0$. If $e>0$, normalization and equal diagonals give $a=e=1/\sqrt2$. Otherwise $a=b=c=d=1/2$ by the three diagonal equations. Both have $|D|=1/4$, hence attain the bound. The first phase can be removed by a number rotation. On each pair, quadratic rotations implement logical $iH$ since pair creation plus annihilation gives $X$ and shifted number gives $Z$ up to sign. Three such gates send the cat to the second witness up to phase. This also proves that within this domain zero covariance is equivalent to attaining the optimum.

**Additional check.** The independent Gram route in the note passed with SHA-256 `3d9849a6f6fd320c04d350d9d5648cd279564c71855620303d04d166da15a1f5`, 60 strictly positive rational pivots, 78 terms and both equalities. I inspected the first block and the sign and state definitions. Commands from the workspace root follow.

```sh
python3.12 -I -B frontier-closure-20261220/quantum_identity.py
python3.12 -I -B ~/Downloads/Obelisk-Von-19Dec/check_n12.py em-p5-fermionic-mre-bound/n12_exact_sos_cert.json
```

## S2 | Main claims survive after local repairs

The two-copy result is **every unrestricted optimal joint reference is NPT** on the bit–qutrit example for $0<\alpha<1/2$. This does not assert that the same observable detects every basis choice. The multipartite constant and rigidity concern **separately optimized product references**. For the first problem, imposing separability changes the optimum. For the second, allowing an arbitrary joint reference changes the question.

### Optimizers and entanglement

For the orthogonally labelled source of lines 140–147 one can close the weighted classification omitted by the theorem statement. For $r>1$, write $c_{yi}=t_y p_{yi}^{1/r}$, $h_i=\sum_y c_{yi}$ and $Z=\sum_i h_i^r$. Every optimizer and only an optimizer has
$$
S=\sum_i(h_i^r/Z)|\phi_i\rangle\langle\phi_i|,\qquad
\phi_i=\sum_{y:n_y\ge i}\sqrt{c_{yi}/h_i}\,f_{yi},
$$
where each row $f_{yi}$ is an ordered orthonormal eigenbasis of the row density with eigenvalues $p_{yi}$. Phases and rotations within tied row eigenspaces are allowed.

To prove necessity, compress $X=S^r$ to the source support. Its objective depends only on that compression, and any external positive mass strictly reduces $\mathrm{Tr}X^{1/r}$ after compression by eigenvalue interlacing and strict scalar increase. Rescaling would improve a positive objective. Set $Y_y=X^{1/2}E_yX^{1/2}$, $x_{yi}=\lambda_i(Y_y)$ decreasing and $s_i=\sum_y x_{yi}$. Ky Fan gives $\lambda(X)\prec s$. Strict concavity at exponent $1/r$ and equality in both Hölder steps of lines 181–190 give
$$
\lambda_i(X)=s_i=(h_i^r/Z)^r,\qquad x_{yi}=s_i c_{yi}/h_i.
$$
Each ordered spectral prefix of $X$ must maximize the trace for every $Y_y$, since the deficits are nonnegative and sum to zero. Thus the $Y_y$ are diagonal in that basis even with ties, and projecting those basis vectors onto row $y$ gives mutually orthogonal vectors of squared norms $c_{yi}/h_i$. For alignment inside each row, the positive eigenvalues of $P_y^{1/2}(E_yXE_y)P_y^{1/2}$ with $P_y=\mathrm{diag}(p_{yi})$ are log-majorized by $p_{yi}x_{yi}$ with equal determinant on the row. Equality of the $\alpha$-sums forces equality of the spectra by strict convexity of $\exp(\alpha t)$. In particular the ordinary trace is maximal. Varying the row unitary shows commutation, and exchanging any inverted eigenvalues would improve the trace. Ties in $x_{yi}$ imply ties in $p_{yi}$ by its displayed formula. This proves the claimed alignment. Conversely the construction attains each bound. For uniform input the manuscript at line 194 needs $c_{yi}=1/(m d^{1/r})$ on active entries, and $h_i=M_i/(m d^{1/r})$. Distinguish $Z$ above from $Z_M=\sum M_i^r$. The common scaling cancels.

The same majorization proof gives the pinching ratio of lines 107–115, with $\mathrm{id}_2\otimes\mathcal P$ as the positive amplification at line 137. The multi-copy criterion follows by simultaneous sorting. Nonproportional rows produce a strict order reversal on $(i,j),(j,i)$ for their two opposite tensor orders. Equality of all prefix sums would force one permutation sorting every positive-weight row. Minkowski bounds the norm above by $L^n$, and the largest type contributes at least $L^n/T_n$. Equality at finite $n$ forces normalized tensor rows proportional, hence identical normalized one-row spectra by cancellation of their positive power sums. For the rank $(2,1)$ case the tilted binomial tail at line 264 is a geometric convolution bounded above and below in $\ell_r$ by constant multiples of the mass function. The $\Theta(\sqrt n)$ central window and peak $O(1/\sqrt n)$ give the claimed $(r-1)\ln n/(2r)$ correction.

For ranks $(4,2,2,1)$ put $A=4^{r-1}, B=3^{r-1}$. After multiplying the optimum by $Z_M$, the $UV,VU$ cross block has singular values $A,B$ in any allowed bases. Partial transpose reshapes this block into a column of length $\sqrt{A^2+B^2}$ adjacent to the scalar $A$. The $UU$ corner has Hilbert–Schmidt norm $\sqrt{A^2+B^2+2}$. Positivity would imply
$$
(A^2+B^2)^2\le A^2(A^2+B^2+2)
\quad\Longrightarrow\quad A^2B^2+B^4\le 2A^2.
$$
**Delete the extra 2** multiplying $A^2B^2$ at line 255. The final obstruction is correct since $B^2+B^4/A^2=9^{r-1}+(81/16)^{r-1}>2$. At $r=2$ the vector $(1,-5/4)$ gives the stated strict bound $-16/1107$ after dividing by $27(41/16)$. The exact values $5/12,3/16$ give gain $27/25$ for cubed affinity. Compactness gives a strict PPT gap. Improve line 269 for free by using a product of one-copy optimizers, itself PPT. Thus
$$
25/144\le Q_{\rm PPT,2}^3<3/16,\qquad
0<3/16-Q_{\rm PPT,2}^3\le 1/72 .
$$
The exact PPT-restricted optimum remains undetermined here.

### Additional corrections and verification

* **Lines 45, 73.** Pinching ensures existence of a diagonal optimizer when it preserves the source. At $\alpha=1/2$, take two singleton labels with $p_y=t_y=1/2$. Then $Q=(\sqrt{S_{00}}+\sqrt{S_{11}})/2$ and every reference with those diagonal entries both $1/2$ optimizes, including a pure coherent one. Also $s^r$ is scalar convex for $r>1$. Avoid implying operator convexity throughout that interval.
* **Lines 281–295.** Rank counting forces injections on every slice, but by itself does not give surjectivity. Use $\mathrm{Tr}_{\mathrm{ran}\Pi}(\Pi E_y\Pi)=\sum_{i\le n_y}1/M_i$ or, more directly, the common first eigenvector of all $D_y$ with eigenvalue $1/m$. Any nonzero coordinate of that vector in the slice basis identifies a slice seeing all $m$ labels. Every slice has exactly $2^s$ distinct labels, hence $m=2^s$ and all slices are bijective. Take the union over valid $J$ to describe all attaining products. The Hessian follows by the trace expansion since pinched flips on distinct coordinates are Hilbert–Schmidt orthogonal. The stated strict inequalities do not settle the zero Hessian threshold.
* **Table at lines 403–410.** Keep its heading $Q^{1/\alpha}$. In the first five rows the bases in parentheses are $Q^3$ at $\alpha=2/3$, so replace each outer $3/2$ by $1/2$. In the last row enter $1/16,3/16$ without outer powers. Indeed the two-copy marginal reference on the full $4\times9$ system is uniform, and the source is uniform on nine atoms, giving $Q_m=4^{-2/3}$. The ratio verdicts survive.
* **Lines 435–440.** All four Python modules passed via the no-engine harness. Some controls use floats or Decimal, including logarithmic residuals. These scripts do not verify the typeset table or the full analysis. Do not claim a whole-paper formal proof.

### Product marginal replacement and saturation

Set $p=2\alpha$ and $X=\sqrt\rho$. On the tube of lines 323–344 the function
$$
F(z)=\left(\tau^{r/2}\otimes\bigotimes_i S_i^{(r-z_i)/2} R_i^{z_i/2}\right)X
$$
is entire and bounded on the closed tube because the real powers range over a compact set on the respective positive spectra. The support projections of $R_i$ fix $X$ on the **left** in this expression. At $v_0=r\mathbf1$ the leading contractions bound its $p$-norm by $Q_R^{1/p}$. At $v_j=-e_j$, after removing leading support phases, factor off $T_S^{r/2}$ with $2/r$-norm one. The remaining Hilbert–Schmidt norm squared is $\mathrm{Tr}(S_jP_{R_j})\le1$, since only one slot has been whitened. Singular-value product majorization gives the requisite Hölder inequality for every positive $p$ here.

The strongest convenient interpolation statement is pointwise. At any nonzero $F(z_*)$ use the exterior-power minorant of lines 346–353 with weights proportional to the positive singular values to power $p$. Scalar entropy duality gives tangency. Each nonzero-weight exterior log norm is subharmonic on a complex line, possibly taking value $-\infty$ at rank drops. Apply the bounded-above strip principle successively along line segments joining simplex faces, allowing arbitrary imaginary translation. This bounds $\log\|F(z)\|_p$ by $\lambda_0(\mathrm{Re}\,z)\log Q_R/p$ where $\lambda_0(x)=(1+\sum_i x_i)/(1+kr)$ is the **barycentric coordinate**, clarifying the undefined $z_0$ at line 416. The case $Q_R=0$ gives zero visible mass, hence every affinity is zero. Otherwise evaluation at zero gives $C_k=1+kr$. The flagged two-atom family attains it. The anchor-free near-product family approaches it by a product reference on the heavier atom, since $\ln[(1-\epsilon)^{C_k}+\epsilon^{C_k}]/\ln(1-\epsilon)\to C_k$.

If equality holds with finite positive optimum divergence, the minorant touching at the origin minus this affine majorant is nonpositive, and equals zero at an interior point. The strong maximum principle on each complex line through zero and a vertex gives equality up to each real vertex by continuity of the norm. At $v_0$, equality in the contraction forces
$R_j^{r/2}E_j\subseteq\mathrm{supp}\,S_j$ where $E_j=\mathrm{supp}\,V_j$. Indeed dropping any nonzero squared Gram summand strictly lowers the trace power, and the other slots' positive weights are bounded above and below on their supports. At $v_j$, equality forces $\mathrm{supp}\,S_j\subseteq\mathrm{supp}\,R_j$ and the normalized state filtered by $L_j=S_j^{1/2}R_j^{-1/2}$ equals $T_S$. This uses only the strict scalar tangent of $x^\alpha$ on the reference support as at line 423.

Consequently $N_jR_j^{-1/2}\mathrm{supp}\,S_j=0$, giving $N_jR_j^{(r-1)/2}E_j=0$. Now $R_j^{(r+1)/2}$ preserves $E_j$, so by self-adjointness and injective spectral calculus $E_j$ reduces $R_j$. Thus $N_jE_j=0$ and $\mathrm{supp}\,S_j=E_j$. Inverting the filter on that support gives
$Y=\tau\otimes V_j\otimes\bigotimes_{l\ne j}S_l$ in the corresponding slot order. For $k=1$ this already gives $Y=\tau\otimes V_1$. In all cases, normalizing and tracing gives $Y/u=\tau\otimes\bigotimes_l(V_l/u)$. For $u=1$ the true marginals then give zero divergence, contradicting the hypothesis. Direct substitution for $0<u<1$ gives $Q_S=u^\alpha\prod_l Q_\alpha(V_l/u\|S_l)$, $Q_R=u^{\alpha+k(1-\alpha)}$. Faithfulness gives the unique optimizer at every order, including $k=1$. This last argument avoids relying on a different slot when none exists.

The extra strict-gap remark at line 364 can be justified as follows. For $r<1$ work on $\mathrm{supp}\,R$ by compression and operator concavity. In an eigenbasis of an optimal $S$, set $M=X(\tau^r\otimes S^r)X$. Introducing an empty eigenvalue with mass $s$ and scaling the rest by $1-s$ gives an improvement of order at least $\alpha s^r\lambda_{\min}(K_B)-O(s)$ since trace powers on $[0,1]$ increase at least $\alpha$ times the trace increment. This rules out an empty eigenvalue. At an interior optimum differentiation in eigenvalue $s_i$ gives $(1-\alpha)Q=(1-\alpha)s_i^{r-1}\mathrm{Tr}(M^{\alpha-1}X(\tau^r\otimes |i\rangle\langle i|)X)$ on the fixed support, by homogeneity. Since $M\le I$, the trace is at least $\lambda_{\min}(K_B)$. Hence $s_i\ge\lambda_{\min}(K_B)^{1/(1-r)}$. At the whitened boundary the inverse filter maps $T_S$ to $\tau\otimes R$ and has squared norm at most $1/m_0$ even with the imaginary phases. Thus filtered trace distance is at least $m_0T$. Monotonicity in order from $1/2$ and the upper fidelity bound give $Q_{\rm filtered}\le(1-m_0^2T^2)^{1-\alpha}$. The whitened vertex has weight $1-\alpha$, giving the stated gap.

The proper-marginal example holds because deleting any bit makes the even-parity law uniform on the remaining bits. The grouped bound from equal parity fibers is attained by a single equatorial factor and remaining mixed factors below $1/2$, and all mixed factors reach the classical bound at and above $1/2$. The exact-expectation separation at lines 388–429 holds for the stated **fixed menu**. A traceless Hermitian direction in the kernel of a shorter menu has normalized positive and negative parts forming the orthogonal pair, and their common midpoint gives indistinguishable nonsaturation. The joint effect reads $1/2+\mathrm{Tr}(\theta\xi)/4$. This proves the separation for exact ensemble means on the binary-flag family, without a claim about finite-shot sample complexity, adaptivity, or a single universal two-copy test for every $k$.

### Primary sources and corrections for S2

* The single-slot theorem already covers both order ranges in [Schmitt, Jiang, Li and Renes, Theorems 4.1 and 4.2](https://arxiv.org/pdf/2609.05225#page=10). The first names in the bibliography should be Lukas, Gui-Long, Shi-Bing and Joseph M. [Author record](https://arxiv.org/abs/2609.05225).
* The correct title is [Jan Kochanowski, Multi-Indexed Schatten Quasi- and Anti-Norms and Additivity of Conditional Rényi Entropies](https://arxiv.org/abs/2610.04023). The compatible range in this application starts at $1/2$. The paper explicitly identifies earlier tensor-product state additivity work in its [discussion of Lemma 3.3](https://arxiv.org/pdf/2610.04023#page=9).
* **Laura Burri** already gives both relevant optimized and unoptimized bipartite pure-state values in [Remark 9, Eqs. (3.44) and (3.46)](https://arxiv.org/pdf/2406.01699#page=16). The two-qubit illustration follows from these prior formulas. Correct the author and title per the [article record](https://arxiv.org/abs/2406.01699).
* Pisier–Ricard Lemma 2.5 supports subunit interpolation. The publication is [Journal of the Institute of Mathematics of Jussieu 16, 1103–1123 (2017)](https://doi.org/10.1017/S1474748015000353). Lapidoth–Pfister is [Entropy 21(8), 778 (2019)](https://doi.org/10.3390/e21080778).
* The targeted search covered these sources and searches for prior conditional nonadditivity, entangled optimizers, simultaneous replacement, and fermionic six-mode maximal magic. I did not locate the all-optimizer NPT example or the full $k$-slot rigidity statement there. This is bounded screening evidence. Do not attribute either question as an explicit open problem posed by those authors without a direct passage.

Recheck the no-engine controls from the workspace root.

```sh
TMPDIR="$PWD/frontier-closure-20261220" python3.12 -I -B local-paper-packages-2026-12-19/paper-09-renyi-entangled-reference/scripts/verify_paper09_all.py
```
