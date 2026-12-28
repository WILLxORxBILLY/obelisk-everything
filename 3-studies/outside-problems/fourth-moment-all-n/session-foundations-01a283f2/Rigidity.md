# What equality remembers

[Overview](README.md) · [Exact contraction](face.log) · [Source rechecks](source.log) · [Lean](Probe.lean) · [Interactive spectra](Atlas.html)

## 1. A complete equality theorem, relative to the signed lift

In the irreducible complex spin representation on nine modes let $P$ be an even orthogonal projection of rank 16. Write $\gamma(v)=\sum v_i\gamma_i$ for 18 anticommuting Hermitian involutions and real $v$. Define

$$S=\frac12\sum_i\operatorname{Tr}(P\gamma_iP\gamma_i),\qquad
G_{ij}=\tfrac12\operatorname{Tr}(P\gamma_iP\gamma_j).$$

$G$ is real and symmetric by cyclicity. It is the directional Gram of the off-diagonal compressed blocks. With $d=512$, $\tau=\operatorname{Tr}/d$, the length operator on even elements is $N=9I-\tfrac12\sum_i\mathrm{Ad}_{\gamma_i}$. Thus $S=\operatorname{tr}G=144-512\tau(PN(P))$.

**Theorem.** Assuming the physical inequalities of the [rank-16 reduction](../nine-mode-rank-sixteen-chirality/method.md), the following describe exactly the same projections.

1. $S=64$, equivalently $\tau(PN(P))=5/32$.
2. $G=8\Pi_L$ for an eight-dimensional real plane $L$.
3. After an oriented orthogonal change of generators, $P=I_{16}\otimes|\psi\rangle\langle\psi|$, with $\psi$ a unit five-mode spinor of definite parity.

The prior construction proves that 3 attains equality. Here the implication from 1 to 3 identifies **all** cases. The additional arguments below use ordinary finite-dimensional algebra. The finite replay checks the integer identities. The manuscript supplying physical validity of the full lift remains a dependency.

### The coefficient bridge

The [split ledger](../nine-mode-rank-sixteen-chirality/rank16.txt) puts every unbalanced split strictly below 64. At equality the balanced pair is a maximizer, so the stationarity rows apply. Use $Q=32P$. The first row of interest occurs twice at **zero-based indices 401 and 403**. Both multipliers are strictly positive integers. [face.py](face.py) reconstructs the row before reading its weights, then runs the exact verifier. In the source, $o$ evaluates to $512 S$, $SS$ to $(512 S)^2$, and the tensor in [quart.py](../nine-mode-rank-sixteen-chirality/quart.py) at index 1 evaluates to

$$\sum_i\|\Pi_1(Q\gamma_iQ)\|_{2,\tau}^2
=\sum_{ij}|\tau(\gamma_jQ\gamma_iQ)|^2=16\operatorname{tr}G^2.$$

Here $\Pi_1$ projects to words of length one. For a direct check expand the square as a trace with four ordered slots $A,B,C,D$ and insert $\gamma_i$ between $A,B$ and $C,D$. A nonzero term has empty total xor. The projected length is $|A\triangle B\triangle\{i\}|$. At a site of membership mask $m$ the starting length counts exactly masks $5,6,9,10$, then changes by $-1$ if the low two bits disagree and $+1$ otherwise. Moving the two inserted letters together gives $(-1)^{1_{i\in B\triangle C}}$ since those words are even. These are the two bit tests in the tensor routine. The factor 4 in each singleton coefficient is $32^2\cdot2/512$.

Consequently each row evaluates to

$$4\cdot512^2\left[(S-64)^2+512-\operatorname{tr}G^2\right].$$

On the maximum test interval $64\le S\le67$ this is nonnegative by filling eigenvalues up to 8. The exact dual sums nonnegative terms to a positive multiple of $64-S$. Its floor row and exchange rows are unused. At equality **each** active summand vanishes. Hence $\operatorname{tr}G^2=512$. A unit direction gives $0\le v^\top Gv=\|P\gamma(v)P\|_{HS}^2/2\le8$. Thus $\sum_i\lambda_i(8-\lambda_i)=0$ forces each eigenvalue to be 0 or 8, and the trace counts exactly eight 8s. This last step is also in [Lean](lean.log).

### From eight directions to a factor

For unit $v$, $2(8-v^\top Gv)=\|(1-P)\gamma(v)P\|_{HS}^2$. Vanishing says $\gamma(v)$ preserves the range and, by Hermiticity, its orthogonal complement. Choose an oriented orthonormal frame beginning with $L$. Its rotations are implemented by products of plane rotations $\exp(\theta\gamma_i\gamma_j/2)$. The first eight letters generate $M_{16}\otimes I_{32}$ in Jordan–Wigner order. Commuting with all matrix units makes $P=I_{16}\otimes p$. Rank gives $\operatorname{rank}p=1$. Evenness makes its line a parity eigenline. Conversely the last ten generators flip residual parity and compress to zero, and the first eight preserve $P$. This gives precisely 2 and 1. If necessary a reflection of one active and one residual axis puts the residual line in even parity using total determinant $+1$.

## 2. Exactly one continuous parameter survives rotations

For **any** five-mode pure even spinor maximize its squared vacuum overlap over generator rotations. The maximum is positive since every even occupation vector is obtained from the vacuum by an even product of letters. At a maximizing frame make the vacuum coefficient positive. The infinitesimal generators $a_i^\dagger a_j^\dagger-a_j a_i$ and $i(a_i^\dagger a_j^\dagger+a_j a_i)$ are quadratic and give both real directions of each two-particle amplitude. Stationarity sets all ten complex amplitudes to zero. Only degrees 0 and 4 in particle number remain. A unitary change of the five creation modes rotates any four-form to a multiple of the first four wedge factors, since $\Lambda^4\mathbb C^5\simeq(\mathbb C^5)^*\otimes\det$. Adjust its phase. The second coefficient cannot exceed the first by maximality. Thus

$$\psi=\sqrt{(1+c)/2}\,|00000\rangle+\sqrt{(1-c)/2}\,|11110\rangle,\qquad 0\le c\le1.$$

An odd residual line is treated by reflection. Put $w=c^2$. The length-two coefficient mass of $32P$ equals $1+4w$ since only the five occupation signs have nonzero means. This invariant proves orbit uniqueness. The earlier range $[0,5]$ can be sharpened to **$[1,5]$**. The parenthetical claim in the old manuscript that every four-mode pure even spinor is Gaussian also fails. The four-mode equal superposition has all quadratic means zero, whereas a rotated vacuum has squared mass four.

## 3. Sharp majorization for the five-mode heat channel

This statement is independent of the signed-lift hypothesis. Let $T_t=e^{-tN}$, $z=e^{-2t}$, $p=(1+z)/2$, $q=1-p$. Every five-mode even density, including mixed inputs, satisfies

$$\lambda(T_t\rho)\prec (p,q)^{\otimes5}.$$

For a pure parity line the entire output spectrum is ordered by $w$. At every finite $t>0$ the largest possible purity is attained by a Gaussian line. For an even mixed input use its spectral decomposition into parity lines and the variational formula for the sum of the largest $j$ eigenvalues. Heat is injective at finite time and squared Hilbert–Schmidt norm strictly convex, so equality of maximal purity requires a pure input. The upper spectrum is attained by the vacuum.

**Calculation.** Heat commutes with frame changes because length spaces are invariant. On diagonal occupations it flips each bit independently with probability $q$. On the first four modes the matrix unit $|0000\rangle\langle1111|$ is a product of four annihilators up to phase, hence has length four and multiplier $z^2$. The last vacuum factor supplies $(p,q)$. Put $x_j=p^{4-j}q^j$. Pair each first-four string with its complement. The eigenvalue pairs have sums $x_j+x_{4-j}$ and nonnegative differences

| $j$ | multiplicity of pairs | difference |
|---|---:|---|
| 0 | 1 | $\sqrt{z^4+w[(x_0-x_4)^2-z^4]}$ |
| 1 | 4 | $\sqrt w\,|x_1-x_3|$ |
| 2 | 3 | $0$ |

Each pair spreads monotonically, since $(x_0-x_4)^2-z^4=z^2(1-z^2)^2/4$. Mixing within pairs gives a doubly stochastic map from larger $w$ to smaller $w$. Tensor with the last bit and set $w=1$ to obtain the assertion. This proves simultaneously the entropy minimum and every convex spectral upper bound. It gives no relative entropy contraction ratio for arbitrary mixed inputs.

## 4. Exact recovery and optimal experiment

Return to $\rho=P/16$ with maximal score. The first four modes stay maximally mixed. Set $u=e^{-4t}$ and $Y=\operatorname{Tr}(T_t\rho)^2$ where the square is **inside** the trace. The table gives

$$512Y=(1+u)^5-4(1-w)u(1-u)^2(1+u).$$

Thus the same $G$ and the same carrier rank, score and first heat derivative can conceal a continuum of future spectra. For $u=1/2$ the two extreme purities are exactly $219/16384$ and $243/16384$. Every interior reading recovers $w$ by linear inversion and therefore every other heat spectrum. Conversely any record sufficient for this whole response must distinguish all $w$. Thus the least number of additional exact scalar heat-purity readings is one. No fixed finite number of bits works on the continuum. On an ordered $m$-point grid the least arbitrary binary probes is $\lceil\log_2m\rceil$ by counting and binary labelling. The [native probe](native.log) tests four grids. Phase-sensitive or laboratory-axis targets may require further data.

For constant absolute error in the purity reading the slope is $f(u)/128$, $f=u(1-u)^2(1+u)$. Its derivative is $(1-u)(1-u-4u^2)$. The most sensitive single time has $u_*=(\sqrt{17}-1)/8$, $t_*=-\ln(u_*)/4$. With adversarial error at most $\eta$ the exact minimax absolute error in $w$ at any interior $u$ is $\min(1/2,128\eta/f(u))$. The midpoint of the feasible interval attains this and two parameters with intersecting observation intervals attain the lower bound. Two-copy swap expectation equals purity, so this read uses two independently prepared outputs. Statistical sampling error is a separate model.

## 5. An unconditional stability estimate for every power-of-two rank

For any $n\ge k\ge1$ and even projection of rank $R=2^k$, put $a=R/2$, use the same directional Gram and list its eigenvalues decreasingly. Set

$$b=2ka-\sum_{i\le2k}\lambda_i,\qquad \delta=aS-\operatorname{tr}G^2,\qquad \varepsilon=2ka-S.$$

Let $\mathcal F$ consist of the rotated $I_R\otimes p$ with a parity line on $n-k$ modes. In ordinary Hilbert–Schmidt norm,

$$\frac{b}{2k}\ \le\ \min_{F\in\mathcal F}\|P-F\|_{HS}^2\ \le\ 2b,\qquad
b\le\delta/a+\max(\varepsilon,0).$$

Indeed the missing mass $b$ is the minimum over orthonormal $2k$-frames of $\sum_i\|(I-\mathrm{Ad}_{\gamma_i})P/2\|_{HS}^2$ by the trace maximum principle. Each term is a projection norm and vanishes on the corresponding factor, giving the lower bound. In a minimizing frame the conjugations commute as superoperators. Averaging over them projects onto the commutant and loses squared mass at most $b$ by simultaneous diagonalization. The average is $I_R\otimes\sigma$, with $\sigma$ a parity-preserving density. Then $R(1-\operatorname{Tr}\sigma^2)\le b$. A top parity eigenline has overlap at least $\operatorname{Tr}\sigma^2$, giving the upper bound. Finally split the sum of $\lambda_i(a-\lambda_i)$ at $2k$. With $h=\lambda_{2k}$, it is at least $hb+(a-h)(b-\varepsilon)$. This proves the last estimate.

This estimate needs a directional statistic. The maximum-only dual does **not** supply a bound on $\delta$ for arbitrary near-maximizers. Getting a rate from score alone is a separate question.
