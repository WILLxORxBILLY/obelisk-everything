---
title: Exact phase Gram certificates for the saturated three-level quartic
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/critical-three-saturated.md
  - theory/acquisition/critical-signed-scalar.md
  - engine/coherent_bridge/verify_critical_three_phase_gram.py
  - reviews/20261124-critical-midpoint-audit.md
---

# Exact phase Gram certificates for the saturated three-level quartic

At $\eta=2\sqrt2$, take three distinct occupied negative levels $-1\le y_1<y_2<y_3\le1$ in the fixed normalized spectral interval, positive unit masses $b_i$, the critical gauge, and $1/2\le s\le2/3$. We consider $r=0$, equivalently $\chi=1$. The margin is $C(1)=-\mathcal P=-F_9-(11/2700)D$ using the actual signed defect. The audited midpoint theorem, the [earlier tube and small-spare extension](critical-three-saturated.md), and the other uniform certificates remain inputs at their stated scopes.

This pass proves an additional continuous mass interval and two off-midpoint boxes, all for the full complex phase circle. The unrestricted surviving zero-spare problem remains open.

## Complete sextic Gram family and singular cases

For fixed levels, masses and $g$, use the exact shared coherence circle
$$
 \gamma_i=-\frac{g b_i(y_i-\overline y)}{V}+\zeta\omega_0 k_i,\quad
 k=(y_3-y_2,y_1-y_3,y_2-y_1),\quad
 |\omega_0|^2=\frac{(V-g^2)b_1b_2b_3}{V^2}.
$$
Here $\overline y=\sum b_i y_i$ and $V=\sum b_i(y_i-\overline y)^2$. The circle comes from port orthogonality and the same saturated budget; no measurement matrix inversion occurs. Thus it includes singular projected-measurement fibers, both phase signs, and the collapsed circle at $g=\sqrt V$. At zero negative masses or negative-level collision, use the established lower-support reductions at their hypotheses. At $r=0$, there is no off-core positive mass in any eigenspace, including repeated eigenvalues.

Set $J=i\sqrt2$, $d=1+2t^2$ and $\zeta=(1+Jt)/(1-Jt)$. Use the [exact saturated polynomial](critical-three-saturated.md#exact-zero-spare-phase-test), $C(1;t)=S_6(t)/d^3$ with $S_6=\sum_{k=0}^6a_kt^k$. Its complete real Gram family in the order $(1,t,t^2,t^3)$ is
$$
 G(x,y,z)=\begin{pmatrix}
 a_0&a_1/2&x&y\\
 a_1/2&a_2-2x&a_3/2-y&z\\
 x&a_3/2-y&a_4-2z&a_5/2\\
 y&z&a_5/2&a_6
 \end{pmatrix}.
$$
Each coefficient fixes one anti-diagonal sum, giving exactly three free real variables. A PSD member represents a sum of real squares of cubics. Conversely a nonzero real polynomial nonnegative on $\mathbb R$ has even degree, positive leading coefficient, even multiplicity at each real root, and pairs of conjugate nonreal roots. Put half of each real root multiplicity and the full multiplicity of one member of each conjugate pair into a complex polynomial, scaling by the positive square root of the leading coefficient. Its squared modulus is $S_6$, giving a Gram of rank at most two. The zero polynomial has the zero Gram. The omitted phase has value $a_6/8$ by continuity. A PSD Gram has diagonal entry $a_6\ge0$, so the equivalence covers the omitted point as well.

The same criterion applies at lower degrees. In a PSD matrix a zero diagonal forces the whole row and column to vanish, by its $2\times2$ principal minors. For example $a_6=0$ forces $a_5=y=z=0$, leaving a $3\times3$ family. If then $a_4=0$, it forces $x=a_3=0$. Likewise $a_0=0$ forces $a_1=x=y=0$. All principal minors, including the non-leading ones, give a division-free test. If all are nonnegative, $\det(\lambda I+G)$ has nonnegative coefficients and positive leading coefficient, ruling out a negative eigenvalue. The collapsed circle has $S_6=C(1)d^3$, with explicit diagonal Gram $C(1)\operatorname{diag}(1,6,12,8)$ when $C(1)\ge0$.

## A phase-dependent Gram choice

Write the exact phase function as $m_0+2\Re(m_1\zeta+m_2\zeta^2+m_3\zeta^3)$. To bind all coefficients to one symbol, put $v=\sqrt b$, $a=(y-\overline y)\odot v$ and $\lambda=g/\sqrt V$. In the unit positive port use
$$
 u=U+\zeta W,\qquad
 U=-\lambda a/\sqrt V,\qquad
 W=\sqrt{1-\lambda^2}(v\times a)/\sqrt V .
$$
This is the same physical circle with a possible reversal of the phase coordinate. Expand $X_9=Q_0+\zeta Q_1+\bar\zeta Q_1^*$ using $Q_0=K^f\circ(UU^*+WW^*-vv^*)$ and $Q_1=K^f\circ WU^*$. Use convolution in $-w^*(X_9^3+X_9^2/3)w$ for the filtered part of $m_j$. The defect is computed with the same $U,W,v$, including $-8g/9$, $\Re\sum \sigma_0(y_i)\gamma_i$ and $-\sum L(y_i)|u_i|^2$. There is no transfer from physical $F$ in this certificate.

If $c=|m_1|>0$, write $z=(m_1/c)\zeta=x+iy$ and $P+iQ=m_2(\bar m_1/c)^2$, $U_3+iW_3=m_3(\bar m_1/c)^3$. These are scalar Fourier coefficients; $x,y$ in this section are cosine and sine coordinates. The first two harmonics sum to $2cx+2P(2x^2-1)-4Qxy$. The third harmonic is bounded by its exact square with cost $2|m_3|$:
$$
 2|m_3|+2\Re((U_3+iW_3)z^3)
 = |m_3|\left|1+\frac{U_3+iW_3}{|m_3|}z^3\right|^2.
$$
When $m_3=0$, omit this term.

For $P\ge0$ and $A=2c-8P>0$, the first two harmonics, after retaining their signed constant part, have the identity
$$
\begin{aligned}
 C(1)={}&B_{\rm ep}
 +4P(1+x)^2+\tfrac A2|1+z-i4Qx/A|^2+\tfrac{8Q^2}{A}y^2
 + \text{third-harmonic square},\\
 B_{\rm ep}={}& m_0+2P-2c-2|m_3|-8Q^2/A.
\end{aligned}
$$
The two terms with $A$ are omitted together if $A=Q=0$, and the formula uses $B_{\rm ep}=m_0+2P-2c-2|m_3|$ there. For $P>0$ there is a second choice, valid regardless of the sign of $A$. Set $h=-c/(4P)$ and $\theta=Qh$. Then
$$
\begin{aligned}
 C(1)={}&B_{\rm int}
 +4P(x-h-Qy/(2P))^2+\tfrac{Q^2}{P}x^2
 +2|\theta|\,|1+i\operatorname{sgn}(\theta)z|^2
 +\text{third-harmonic square},\\
 B_{\rm int}={}&m_0-2P-c^2/(4P)-2|m_3|-(Q^2+c|Q|)/P.
\end{aligned}
$$
Omit the term with $\theta$ at $\theta=0$. The formulas follow by expansion using $x^2+y^2=1$. On either branch a nonnegative $B$ gives a PSD Gram. Multiplying each Laurent factor by $z$ as needed preserves its modulus and makes it a polynomial of degree at most three. Pull each factor back from $z=(m_1/c)\zeta$ by replacing $\zeta^j$ by $(1+Jt)^j(1-Jt)^{3-j}$. The real and imaginary coefficient rows of each lifted factor contribute their positive weighted outer products to $G$. The entries $(G_{02},G_{03},G_{13})$ then select the three free variables above. This is a factorization proof including zero weights and singular Grams. If a denominator guard fails, use the other applicable branch, the triangle bound, or the exact root test. At $g=0$ the filtered part is phase invariant and the remaining signed defect has only one harmonic, so $m_0\ge2|m_1|$ is exact there.

### Exact quadratic-circle slice

One can also solve the best certificate that budgets $2|m_3|$ for the third harmonic. Set $a=m_0-2|m_3|$, let $B$ have diagonal $(2P,-2P)$ and off-diagonal $-2Q$, and put $b=(c,0)^\top$. For $c=0$ the phase rotation can be chosen arbitrarily. Positivity of the quadratic $a+2b^\top z_R+z_R^\top Bz_R$ on unit real $z_R=(x,y)$ is equivalent to the existence of $\tau$ satisfying
$$
 \begin{pmatrix}a-\tau&c&0\\c&\tau+2P&-2Q\\0&-2Q&\tau-2P\end{pmatrix}\succeq0.
$$
Indeed put $\beta=2\sqrt{P^2+Q^2}$ and $A=B+\tau I$. For $\tau>\beta$, the norm $\|A^{-1}b\|$ decreases from its endpoint limit to zero. If the limit exceeds one, choose the unique $\tau$ with norm one. The unit point $-A^{-1}b$ attains the completed-square lower bound. Otherwise $b\in\operatorname{ran}(B+\beta I)$, and at $\tau=\beta$ add a kernel component to $-A^\dagger b$ to obtain a unit point. This attains the same exact lower bound by completing the square on the range. Thus the scalar Schur condition is necessary at the selected $\tau$ and sufficient everywhere it holds. For $\tau>\beta$ the test reduces to $a-\tau\ge0$ and
$$
 (a-\tau)(\tau^2-\beta^2)\ge c^2(\tau-2P).
$$
At $\tau=\beta$, use the full principal-minor test or the range condition and the pseudoinverse. This handles the zero-pivot case. The only part of the cubic sign problem lost by this slice is the independent third-harmonic cost.

### A selector retaining the third harmonic

Put $d_+=1+x$ and
$$
 A_3=2c-8P+18U_3,qquad B_3=4P-24U_3,qquad
 V_3(z)=Q(z-1)+W_3(z^2-z+1).
$$
The full phase identity is
$$
 C(1)=m_0-2c+2P-2U_3+A_3d_++B_3d_+^2+8U_3d_+^3
              -2\Im((1+z)V_3(z)).
$$
In particular the actual third-harmonic value at $x=-1$ stays in the constant term. When $A_3>0$, the linear term and phase-odd terms become
$$
 \frac{A_3}{2}\left|1+z-\frac{2i}{A_3}\overline{V_3(z)}\right|^2
       -\frac{2|V_3(z)|^2}{A_3}.
$$
Set $H=2|Q-W_3|+|W_3|$, the sum of the moduli of the coefficients of $V_3$. The difference $H^2-|V_3|^2$ is itself an exact square sum. For nonzero coefficients $c_j$ use unit monomials $u_j(z)=c_j z^j/|c_j|$ and sum $|c_jc_k|\,|u_j-u_k|^2$ over $j<k$. The even remainder splits into two nonnegative factors when $B_3+16\min(U_3,0)\ge0$. For $U_3\ge0$ use $B_3d_+^2+8U_3d_+^3$. For $U_3<0$ use $(B_3+16U_3)d_+^2-8U_3d_+^2(2-d_+)$. As $d_+=|1+z|^2/2$, the resulting factors have degree at most three after removing negative powers by multiplication by a unit monomial. Hence a third explicit PSD Gram is obtained when the guards hold and
$$
 m_0-2c+2P-2U_3-2H^2/A_3\ge0.
$$
If $A_3=0$ and $V_3=0$, omit the odd square and use the constant without its quotient, provided the same even guard holds. The other cases retain the exact phase test.

## Validated regions and physical ansatz failures

All the following numerical bounds are outward-rounded Arb enclosures of the full coefficient identities.

- Take radius $10^{-6}$ independently in the levels around $(-998,3,999)/1000$ and in $\lambda$ around $887/1000$. Allow the **entire** middle-mass interval $3/20\le b_2\le6/25$ and set $b_1=(1-b_2)/2-1/1000+e$ with $|e|\le10^{-6}$. Then $C(1)>1/1000$ for all phases. Closed subdivision of $b_2$ proves the guards and one rotated Gram bound on 6,640 leaves with 6,639 splits. The Fourier triangle test is strictly below $-1/1500$ throughout the covered set. The independent coordinate box of radius $10^{-6}$ about $(y_1,y_2,y_3,b_1,b_2,\lambda)=(-998,3,999,403,192,887)/1000$ is also certified with $C(1)>1/1000$.
- Take radius $10^{-9}$ independently in $(y_1,y_2,y_3,b_1,b_2,\lambda)$ about $(-99999/100000,3/1000,99999/100000,4896/10000,214/10000,993/1000)$. The full-cubic Gram gives $C(1)>359/10^7$ uniformly. The simpler endpoint Gram gives $C(1)>3/100000$, while the interior selector's slack is strictly negative throughout this box.

The checker also constructs two exact rational physical symbols. For inputs $p,q,t_0$, set
$$
 v=\frac{(2p,2q,1-p^2-q^2)}{1+p^2+q^2},\quad
 x=\frac{(1-t_0^2,2t_0,0)}{1+t_0^2},\quad
 u=x-\frac{(e_3-v)^*x}{1-v_3}(e_3-v).
$$
This reflection sends $e_3$ to $v$, so $u,v$ are orthonormal. Use $(p,q,t_0)=(45/116,34/127,-199/185)$ at the first box's center levels and $(7/17,13/151,-430/103)$ at the higher-gauge center levels. Their masses and gauge are those induced by these exact ports. The first has $A<0$, so the endpoint Gram is unavailable. For the second, the fixed Hermitian Toeplitz selector $T_{jk}=m_{k-j}/(4-|k-j|)$ with $m_{-j}=\overline m_j$ has $\det T<-8/10^{17}$. Its Cayley pullback is real by conjugate reversal symmetry and congruence with an invertible coefficient matrix, so that particular real Gram also fails. Both exact sextics have positive signs at every isolated finite stationary root and the omitted phase. This separates failure of those choices from positivity of the sufficient quartic.

## Exact remaining coefficient test

The direct stationary polynomial is
$$
 N=dS_6'-12tS_6 .
$$
Its degree is at most six by cancellation of the degree-seven term. If $N\equiv0$, the phase function is constant and equals $a_0$. Otherwise use the omitted value $a_6/8$ and the signs of $S_6$ at all real roots of $N$. The executable rational test isolates the square-free roots, uses $\gcd(N,S_6)$ for exact zero signs and refines the coprime roots to intervals free of roots of $S_6$. A strictly negative sign can be sampled at a nearby rational phase and verified by the actual symbol constructor. The checker reports its exact $\mathcal P,F_9,F$ separately if that occurs.

Equivalently, for a nonzero sextic of actual degree $d_*$, write its square-free decomposition as $S_6=L\prod_j f_j^j$ with monic factors and put $O=\prod_{j\ {\rm odd}}f_j$. The exact coefficient obligation on each surviving circle is
$$
 d_*\text{ even},\qquad L>0,\qquad
 \operatorname{Var}_{-\infty}\operatorname{Sturm}(O)
 =\operatorname{Var}_{+\infty}\operatorname{Sturm}(O).
$$
Use zero real-root count for constant $O$ and accept $S_6\equiv0$ directly. The variation condition rules out any sign-changing real root and follows from full-phase nonnegativity. It includes the degree and repeated-root exceptional sets, and is equivalent to feasibility of the three-free-variable Gram family. Thus the remaining task is a uniform physical coefficient inequality, with the Gram quantifier eliminated, beyond the proved selectors and other established regions.

The remaining outer parameters satisfy positive unit masses, distinct ordered levels in $[-1,1]$, $0\le g\le\sqrt V$, $V>107/1000$, $1/2\le s\le2/3$, $\mu_2<15/32$, $1-g^2>10^{-22}$, and $g<3/4$ or $\mu_2<23/50$, with the earlier applicable signed-scalar and pointwise exclusions retained. The phase-fiber and signed-defect coefficients come from the same admissible data. This pass gives no negative full phase margin. The [interior-budget partition and at-most-one-minimum result](critical-three-saturated.md#partition-of-a-fixed-normalized-budget-ray) remain established as separate inputs.

Run from the repository root with Python FLINT and SymPy:
```sh
python engine/coherent_bridge/verify_critical_three_phase_gram.py --bindings --cover
```
Use `--fiber` with JSON keys `levels`, `masses`, and `gamma` for an exact rational realization, with coherence stored as pairs in $\mathbb Q(i\sqrt2)$. The frozen source for the original phase polynomial, tube, and budget partition is `critical-three-saturated-97412e9c0b56`. The midpoint theorem and audit are bound by that source. The checker compares the frozen phase note and code byte-for-byte before replay.

The replay passed all symbolic coefficient identities and zero-pivot examples, both algebraic stationary-root replays, the complete 6,640-leaf mass cover, and both coordinate boxes. The checker SHA-256 is `0ee04438cd22543574860f60df24ac12a722e872f0dfbfdd9bd70393d054fd9f`. The frozen parent checker and note fingerprints are `4abbe20b35e2a9366be2daec4ca2605288e2843a5aeac1a2de3608742f87f500` and `5b85b3d891bc318b50ea26c1019c767feaf2ad07c8bfcf7940b0a5eaa8488cf4`.
