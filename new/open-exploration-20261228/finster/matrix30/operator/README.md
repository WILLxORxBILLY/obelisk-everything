# 200 · A sharp inverse on ten signs and the missing linear payment

[200b · Sharp tangent theorem with arbitrary radius, tilt and split](Tangent.md)

[Contact compression, 17](../../support/split/README.md) · [Pairing](../../joint/tube/README.md) · [Rooted matrix dual, 42](../../triple/caps/README.md) · [Two-block cone, 197](../../recovery29/dual/Cone.md) · [Exact matrix reader](check.py) · [Lean scalars](Core.lean) · [Replay](verify.sh)

This report works at the supplied $\kappa=7/172$. Results concern **normalized** laws of trace-four Hermitian matrices with at most two positive and at most two negative eigenvalues. Every pair in a price uses independent draws of the *complete* marked matrix. Put $\tau=\mathrm{tr}/4,\ Z=XY,\ h=\tau Z,\ P=\tau Z^2$. Write $Q,M$ for the respective means of squared moduli and moduli of the four eigenvalues of Z with multiplicity. Then $C=.86Q-.72M^2$, $L=\mathbb E C$, benchmark $.94$.

There are two results here.

* Even the entire nonnegative matrix test of 42 with exact diagonal and extra twin payments misses a **linear** cost in an explicit 20-site population. Its relaxed table passes below $.94$. Its actual iid price rises. This diagnoses a relaxation, and gives no cheaper law.
* A shifted determinant recovers that loss. Near W it gives an explicit inequality with a **sharp leading coefficient** for two-sided splits. There is no cone restriction or condition on the relative directions in the positive and negative spin blocks. An exact inverse on triangles of the five unsigned axes supplies the sharp coefficient. The estimate includes a quantified debit for changing radii, tilting the eigenspaces and leaving the neighborhood. It gives no unrestricted crossing theorem.

## 1. A payment for any spectra

Use the ordered spectrum $1+R\pm p,\ 1-R\pm n$ with $R\ge1$, $0\le p\le1+R$, $0\le n\le R-1$. Put
$$
 d=R^2-1+pn,\quad \delta=(R-1)p+(R+1)n,\quad g=\sqrt{\det X},\quad
 H=d_Xd_Y+\delta_X\delta_Y,\qquad S=g_Xg_Y.
$$
In addition to the two payments in [42](../../triple/caps/README.md) we may always take the third
$$
 C\ \ge\ \max\left\{.14 S,\quad \tfrac23 h^2+\tfrac16 P-\tfrac{52}{75}H,\quad
 \boxed{\tfrac12(h^2+\sqrt{|\Delta|})-.36 H}\right\},
 \qquad \Delta=\det(Z-hI). \tag{1}
$$
Indeed $h$ is real and $Q-h^2$ is the mean squared modulus after shifting each root by h. AM–GM applied to these four numbers gives $Q-h^2\ge\sqrt{|\Delta|}$. Now use $2M^2-Q\le H$ from the pairing theorem. Multiplicity, Jordan defects and singular products pose no exception. On a balanced Clifford star the roots are two copies of the quadratic with mean h and product $H=(R_X^2-1)(R_Y^2-1)$. Their distances from h agree and $2M^2-Q=H$, so the third payment is exact there.

For a finite stationary candidate of cost c write $K=\frac23 h^2+\frac16P-\frac{52}{75}H-.14S$, $e_X=\frac{104}{75}((R+1)p+(R-1)n)^2$. The matrix dual retained via [42 §1](../../triple/caps/README.md) can now be strengthened to require for **every** $f\ge0$
$$
 \mathbb E(c-.14g\,\mathbb E g)f^2\ \ge\
 \mathbb E f_X f_Y \big(K_{XY}+{\bf1}_{X=Y}e_X+{\bf1}_{X\ne Y}J_{XY}\big), \quad
 J=\max\{0,-K,\tfrac12(h^2+\sqrt{|\Delta|})-.36H-.14S-K\}.
$$
This follows from the same iid Laplacian identity, retaining the off-diagonal excess. There is no second diagonal payment.

## 2. A family which fools the old tests

Let $\Gamma_i$ be five mutually anticommuting Hermitian involutions in four dimensions. Index modulo 5. Put $B_i=\mathrm i\Gamma_{i-1}\Gamma_{i+1}$. For $0<\epsilon\le.01$ take the uniform twenty atoms
$$
 X_{isz}=I+s\sqrt2\,\Gamma_i+z\epsilon B_i,\qquad s,z\in\{-1,1\}.
$$
The two involutions in each atom commute, with four distinct joint sign sectors, giving $R=\sqrt2,\ p=n=\epsilon$. This violates the cone in 197 since $H=1+10l+l^2$ for $l=\epsilon^2$, while its upper bound on $H-1$ is below $l$. Here $S=1-6l+l^2$ and $e=832l/75$. The exact table is

| Unsigned axes | $ss',zz'$ | $h$ | $P$ | $C$ |
|---|---|---|---|---|
| same | $+,+$ | $3+l$ | $17+18l+l^2$ | $8.14+11.16l+.14l^2$ |
| same | $+,-$ | $3-l$ | $17-6l+l^2$ | $8.14-.84l+.14l^2$ |
| same | $-,+$ | $-1+l$ | $1+2l+l^2$ | $.14+3.16l+.14l^2$ |
| same | $-,-$ | $-1-l$ | $1+10l+l^2$ | $.14+7.16l+.14l^2$ |
| adjacent | any | 1 | $1-2l+l^2$ | $C_1$ |
| two apart | any | 1 | $1+6l-l^2$ | $C_2$ |

The first four products are commuting, with all roots of the same sign within each row. The last two use the quartics
$$
 \chi(w)=w^4-4w^3+(8-2P)w^2-4(1+l)^2w+S^2,\quad
 \Delta=\chi(1)=l
 \begin{cases}
 -16+32l-12l^2+l^3,\\
 -32+36l-12l^2+l^3 .
 \end{cases}
$$
For a direct verification take $\Gamma=(Z_0\otimes X_0,Z_0\otimes Y_0,Z_0\otimes Z_0,X_0\otimes I,Y_0\otimes I)$ in terms of ordinary Pauli matrices. [The reader](check.py) multiplies all 400 ordered pairs symbolically in $\mathbb Z[\mathrm i,r,\epsilon]/(r^2-2)$ and checks these identities including the two characteristic polynomials. Clifford relations also give the table via orthogonal matrix words.

**The relaxation.** Keep the first two rows exact. Replace *only* the last four rows by $.14S$, obtaining $\widetilde C$. Then
$$
 \widetilde c=\frac{C_{++}+C_{+-}+18(.14S)}{20}=.94-.24l+.14l^2 <.94 .
$$
The first two satisfy $C-.14S=K+e$. On all other pairs $K<0$ by substitution. In particular the weights and matrices are actual, the row sums of the trial table agree, and $\widetilde F=\widetilde C-.14S$ is positive definite. It consists of ten two-by-two blocks with eigenvalues $12l$ and $16+12l$. So $\widetilde C$ is positive definite too. For every nonnegative f, $\mathbb E(\widetilde c-.14 S) f^2$ dominates the form of $\widetilde F$ by the nonnegative Laplacian. That form in turn dominates the entire matrix test, including the diagonal, clipping at zero and the full within-twin cost. This covers all nonnegative leaf weights at once and hence every dual probe of 42, whose $b$ is positive. The example does not address tests which insert additional costs on the other contacts. The relaxed table is explicitly fictitious. No new pair coupling is used to compute L.

**Actual cost.** Every row contains eight of each of the last two classes. There $|\Delta|\ge15l$ and (1) gives $C_j\ge.14+1.8\epsilon$ since $H-1\le 11l$. The four same-axis prices sum to at least $16.56$, so $L\ge.94+1.44\epsilon$. More precisely
$$
 C_1=.14+2\epsilon+O(\epsilon^2),\qquad C_2=.14+2\sqrt2\,\epsilon+O(\epsilon^2),\qquad
 L=.94+.8(1+\sqrt2)\epsilon+O(\epsilon^2).
$$
For the expansions set $w=1+t y,\ t=\sqrt\epsilon$. After division by $t^4$, the polynomial at $t=0$ is $y^4-a$ with $a=16,32$ respectively. Its simple roots continue analytically. M and Q are real analytic even functions of t since the original root multiset is unchanged by $t\mapsto-t$. From $h=1$ and the limiting roots, $Q=1+\sqrt a\,t^2+O(t^4)$. Using $|w|-\Re w=(\Im w)^2/(|w|+\Re w)$ gives $M=1+\sqrt a\, t^2/4+O(t^4)$, proving the formulas. The new payment has the same linear coefficient. No bounded multiple of mean squared split alone can recover it.

In fact the actual table is strictly positive definite. Write $\chi(1+x)=x^4+l(b_2x^2+b_1x+b_0)$. Substitution gives $|b_2|<13,|b_1|<34,|b_0|<33$. If $|x|\ge3\sqrt\epsilon$, division by $|x|^4$ would give $1\le(13(.3)^2+34(.3)+33)/81<1$. Thus $M\ge1$ and $C_j\le .86(1.3)^2-.72<.734$. On split-sign odd vectors each unsigned axis contributes the block with diagonal $12l$ and off-diagonal $-4l$. On split-sign even vectors the ten-by-ten matrix has diagonal at least 16 and off-diagonal row mass below $.3+16(.734)<16$. This proves the claim, so the uniform weights uniquely minimize actual cost on these twenty fixed sites.

## 3. The joint inverse theorem

Assign each sampled X an unsigned axis i and sign s. The assignments can be arbitrary marks in the law. Decompose
$$
 X=U+A+E,\quad U=I+s\sqrt2\,\Gamma_i,
 \qquad [A,\Gamma_i]=0,\qquad \tau A=\tau(A\Gamma_i)=0,
$$
with A and E Hermitian. A is an arbitrary traceless splitting in **each** two-dimensional block. It need have no isotropy, symmetry in sign, or independence from anything else on this draw. E is a residual that includes radius and axis changes. Define the following observables on a single draw, with $\|\cdot\|$ the operator norm and $\|\cdot\|_2$ the Hilbert–Schmidt norm normalized by $\tau$:
$$
 b=\|A\|+\|E\|,\quad r=\|E\|,\quad
 Y_i=(I-s\Gamma_i/\sqrt2)A,\qquad
 T=\begin{cases}107b^2+52r& b\le.01,\\ 8.14+8b& b>.01.\end{cases}
$$
Write $w_{is}$ for signed masses, $w_i=\sum_s w_{is}$. Let $\lambda=25\min_{i<j}w_iw_j$. Let $\mathbb E_*$ equalize the **five unsigned** masses while keeping their full conditional laws. Take the term with $\lambda$ to be zero if any unsigned mass vanishes. For finite first moment of b,
$$
 \boxed{\displaystyle
 L\ \ge\ .94+8\sum_{i,s}(w_{is}-.1)^2
 +\lambda\,\frac{8}{5(2+\sqrt3)}\,\mathbb E_*\|Y_i\|_2
 -2\mathbb E T .} \tag{2}
$$

For example, on ten equally weighted signs when $E=0,\ b\le.01$, nonzero splits strictly increase L if
$\mathbb E b^2\le \mathbb E\|Y_i\|_2/500$, since $214/500 < 8/[5(2+\sqrt3)]$. The simpler sufficient band $b\le 1/2500$ follows from $\|Y_i\|_2\ge(1-1/\sqrt2)b/\sqrt2>b/5$ for nonzero b. Here the factor $1/\sqrt2$ uses the two traceless blocks. The quadratic constants have slack. **The linear constant cannot be increased**, even if the coefficient of the quadratic term can be any fixed finite number.

There is also a uniform statement with **arbitrary** signed weights. Suppose $E=0$ and $b\le 1/4000$. If any unsigned mass differs from $.2$ by at least $.01$, then the quadratic mass term is at least $4(.01)^2>214/4000^2$. Otherwise $\lambda\ge .9025$ and $\mathbb E_*\|Y_i\|_2\ge (20/21)\mathbb E\|Y_i\|_2$. The coefficient $.9025(20/21)(.428)/5$ exceeds $214/4000$. Thus in either case the only equality is W. This statement concerns the specified common axes, with no assumption on how the two traceless blocks are split within a signed cluster.

### 3.1 Exact compression and inverse

Write $B_{kl}=\mathrm i\Gamma_k\Gamma_l$ for $k<l$. The six $B_{kl}$ avoiding i are an orthonormal basis for A's space by the Clifford trace relations and dimension. Multiplying by $\Gamma_i$ preserves it, exchanging complementary pairs up to a sign because the product of the five generators is $\pm I$. Let $a_{i,kl}$ be the coordinates of $Y_i$ in that basis. At distinct axes $i,j$ with signs $s,t$, write $U,V$ for the two unperturbed sites, $A,A'$ for their split marks. Put
$$
 \Pi=\tfrac12(I+(s\Gamma_i-t\Gamma_j)/\sqrt2),\quad
 D=\Pi(A'+U^{-1}A U^{-1})\Pi|_{\mathrm{ran}\Pi}.
$$
Then D is a traceless $2\times2$ Hermitian matrix with eigenvalues $\pm d_{ij}$, where
$$
 d_{ij}=\|D_{ij}\|_{\ell^2},\qquad
 D_{ij}=(a_{i,kl}+a_{j,kl})_{\{k,l\}\cap\{i,j\}=\emptyset}. \tag{3}
$$
Indeed $U^{-1}=s\sqrt2\Gamma_i-I$ and $\Pi U^{-1}\Pi=0$. Also $\Pi\Gamma_i\Pi=s\Pi/\sqrt2,\ \Pi\Gamma_j\Pi=-t\Pi/\sqrt2$. The three $B_{kl}$ avoiding both axes commute with $\Pi$, restrict to traceless anticommuting involutions and commute with $U^{-1}$. Each admissible A is a combination of these three and their products with $\Gamma_i$. Compression of $(U^{-1})^2$ gives $\Pi$, and compression of $(U^{-1})^2\Gamma_i$ gives $-s\Pi/\sqrt2$. The analogous multipliers for $A'$ are 1 and $-t/\sqrt2$. This proves (3), also checked on all 480 basis inputs in the reader.

Now draw one conditionally independent mark at **each** unsigned axis. This joint extension exactly reproduces every cross-axis conditional pair. Fix $k,l$ and let $i,j,m$ be the complementary triple. Then
$$
 2a_{i,kl}=D_{ij}^{kl}+D_{im}^{kl}-D_{jm}^{kl}.
$$
For fixed i, embed each incident $D_{ij}$ in its three coordinates of the six-space at i. The negative terms from nonincident edges occupy one coordinate each. The triangle inequality gives
$$
 2\|Y_i\|_2\le\sum_{j\ne i}d_{ij}
 +\sum_{j<m,\ i\notin\{j,m\}} |D_{jm}^{\widehat{ijm}}|,
$$
where the hat means the complementary pair. Summing over i charges twice the Euclidean norm plus at most $\sqrt3$ times the Euclidean norm per edge. Thus
$$
 2\sum_i\|Y_i\|_2\le(2+\sqrt3)\sum_{i<j} d_{ij}. \tag{4}
$$
This is the joint step. Separate conditional couplings of split marks would not justify it.

### 3.2 Uniform remainder

We prove the pointwise estimate for two draws with corresponding labels
$$
 C\ \ge\ .14+8{\bf1}_{(i,s)=(j,t)}
        +2{\bf1}_{i\ne j}d_{ij}-T_X-T_{X'} . \tag{5}
$$
If either b exceeds $.01$, the bound follows from $C\ge0$ and $d_{ij}\le2(b_X+b_{X'})$. Otherwise set $m=\max b,\ u=\max r$ for these draws, so $u\le m\le.01$. Use $X'=V+A'+E'$ for the second draw. The trace $h=\tau(XX')$ differs from $h_0=\tau(UV)$ by at most $5u+m^2$. The linear split terms vanish by trace orthogonality, and $\|U\|,\|V\|<2.415$. Eigenvalue perturbation gives $|R-\sqrt2|\le u,\ |R^2-2|\le3u,\ p,n\le m$ on each draw. Therefore
$$
 H\le(1+3u+m^2)^2+4(\sqrt2+.01)^2m^2\le 1+7u+11m^2.
$$
Also $\sqrt{\det X}\ge1-6m^2-10u$. Before the residual, its squared value is the product of the two factors $1-p^2/(1+\sqrt2)^2$ and $1-n^2/(\sqrt2-1)^2$ with p,n the block splits of A. Their reciprocal denominators sum to 6. Each absolute eigenvalue before the residual exceeds $.4$, so the determinant loses a factor no worse than $(1-2.5u)^4$.

On opposite signs of the same axis the floor in (1) suffices. For the same sign $h_0=3$, and $|P-17|\le57u+36m^2$ by expanding the four factors. All linear split terms vanish and $4(2.415)^3<57,\ 6(2.415)^2+4(.01)(2.415)+(.01)^2<36$. The second payment in (1) now yields $C\ge8.14-18m^2-35u$.

On distinct axes $h_0=1$. Use the Hermitian pencil
$$
 B=X'-hX^{-1},\qquad B_0=V-U^{-1}=4(I-\Pi).
$$
The inverse expansion around U has linear term $-U^{-1}(A+E)U^{-1}$ and remainder of norm at most $15m^2$, since $(2.415)^3/(1-.01(2.415))<15$. Also $\|X^{-1}\|\le2.5$. Hence
$$
 \|B-B_0-(A'+U^{-1}A U^{-1})\|\le18m^2+20u,\qquad
 \|B-B_0\|\le8m+12.5u\le.205.
$$
For the second bound keep the entire linear perturbations of the two factors together before accounting for $(1-h)X^{-1}$. On the complement of $\Pi$ the two eigenvalues of the diagonal block are at least $4-8m-12.5u>3.79$. The Schur complement on $\Pi$ differs from D by at most
$$
 18m^2+20u+(8m+12.5u)^2/3.79\le35m^2+21u .
$$
Both its singular values are at least $(d_{ij}-35m^2-21u)_+$. Since $\Delta=\det X\det B$, and $d_{ij}\le7m$, this proves
$$
 \begin{aligned}
 \sqrt{|\Delta|}
 &\ge(1-6m^2-10u)(4-8m-12.5u)(d_{ij}-35m^2-21u)_+\\
 &\ge 4d_{ij}-203m^2-88u .
 \end{aligned}
$$
Finally $h^2/2\ge .5-5u-m^2$. The third payment of (1) gives $C\ge .14+2d_{ij}-107m^2-52u$ as needed. Taking expectations in (5), the joint term is $4\sum_{i<j}w_iw_j\mathbb E d_{ij}$. Apply (4) to obtain (2).

### 3.3 Sharpness

Set $w_{is}=.1,\ E=0$. At each unsigned axis choose the same target $Y_i$ for both signs by inverting $I-s\Gamma_i/\sqrt2$. This gives admissible split directions. Force $D_{01}=(1,1,1)$ and all nine other edge vectors zero, using the inverse triangle formula. The five resulting norms are $\sqrt3/2,\sqrt3/2,1/2,1/2,1/2$. Thus (4) is exact.

Multiply all splits by $v\downarrow0$. To verify the actual first-order slope, at any cross contact replace h in the pencil by $1+\sqrt v\,z$. The Schur complement on $\Pi$ is
$$
 v(D-z^2 I/4+o(1))
$$
because $\Pi U^{-1}\Pi=0$ and $\Pi(U^{-1})^2\Pi=\Pi$. After division of the determinant by $v^2$ we obtain polynomial convergence on bounded z to $(z^2-4d_{ij})(z^2+4d_{ij})$ for the shifted product polynomial. This accounts for all roots, even a fourfold zero. As in [17](../../support/split/README.md), the scaled roots therefore converge as a multiset. Since $h=1+O(v^2)$, the modulus expansion of §2 gives $Q=1+4v d_{ij}+o(v)$ and $M=1+v d_{ij}+o(v)$. Thus $C=.14+2v d_{ij}+o(v)$. On opposite signs of the same axis the product perturbs $-I$ by $O(v)$ with no first-order trace, so the price has no linear term. On equal signs the two factors coincide and the linear term also vanishes by block tracelessness. Consequently
$$
 L=.94+4\sqrt3\,v/25+o(v),
$$
which proves the asserted optimal coefficient. This also explains why the determinant captures exactly the lost first-order price here.

## 4. Scope and replay

The exact identities use five calibrated Clifford axes, as already used in the W equality geometry. Choosing these coordinates and the supplied functional does not produce a native instrument, a distribution of executed comparisons or an occurrence law. No binary rank hypothesis is involved. The triangle reconstruction is a fixed thirty-coordinate inverse. Given N labeled atoms, (2) needs linear work in N and a fixed number of sums in fixed dimension, while explicitly forming all pair payments needs quadratic work and can be streamed. These counts exclude calibration, matrix acquisition, the search over common frames and arithmetic precision. The residual debit can dominate when the frame moves. In particular the estimate cannot exclude a general stationary support with no good W assignment or the D side of the transition.

Run [verify.sh](verify.sh) with Python 3, SymPy and a Lean 4.36 Mathlib environment. The [exact checks](check.log) cover the matrix table, compression, small-interval polynomial signs by a rational coefficient bound, Schur remainder constants, sharp inverse and an altered-site negative control. [Core.lean](Core.lean) checks the scalar AM–GM, payment, triangle, norm conversion and false-saving lemmas with [axioms](lean.log). Matrix perturbation, integration, inverse assembly and asymptotics are written proofs. [Replay log](verification.log).
