# 51 · An explicit width for both spectral ranges

[Previous qualitative result, 48](../../cross/isolation/README.md) · [Contact kernel and second variations, 17](../../support/split/README.md) · [Insertion on all spectra, 34](../../boundary/probe/README.md) · [Lower range, 37](../../boundary/margin/README.md) · [Upper range, 43](../../triple/upper/README.md) · [Single shell, 14](../../support/triples/README.md) · [Exact Gram spectrum](spectrum.csv) · [Matrix proof](check.py) · [Exterior replay](replay.py) · [Lean](Width.lean) · [Fourteen caps](Caps.md)

## 1. Uniform isolation with numbers

Throughout this proof use the probability $\mu$ on trace-four shapes X from [Report 48](../../cross/isolation/README.md), with the independent product law, normalized norm $|X|^2=\operatorname{tr}(X^*X)/4$ and price $L=\mathbb E C(X,Y)$ at $\kappa=7/172$. Write $c_*=47/50$ and use $d_2$ for quadratic Wasserstein distance to the union of the W and D unitary orbits of probability laws. In the physical problem use the positive-trace part, weight by trace squared, and multiply the resulting lower bound by the square of the total weight as in [Report 15](../../support/mixed/README.md). Equality at a positive target in that step requires trace one.

For sorted sign groups $1+R\pm p,1-R\pm q_0$ with the usual zero padding, set
$$
 b_I=\int\min\{1,\operatorname{dist}(R,I)^2+(p^2+q_0^2)/2\}\,d\mu,\qquad
 I_-=[\sqrt2,\sqrt{5/2}],\quad I_+=[\sqrt{5/2},\infty).
$$
**Theorem.** For any dependence between spectral parameters and orientation, with no size cutoff or support restriction,
$$
 \boxed{\min(b_{I_-},b_{I_+})\le10^{-1024}
       \quad\Longrightarrow\quad L\ge c_*+10^{-515}d_2(\mu)^4.} \tag{1}
$$
The fourth power is sharp by [48 §4](../../cross/isolation/README.md#4-sharpness). Neither numerical constant is expected to be close to best. These are powers of ten as exact rationals. In particular either range admits a simultaneous root mean square displacement of $10^{-512}$, or an exceptional fraction $10^{-1024}$ of arbitrary outliers. The [fourteen-cap addendum](Caps.md) proves the other implication in Report 48 with $\epsilon=10^{-100000}$ and fourth-power coefficient $10^{-100005}$.

For the [Report 47 sign fixture](../../cross/wide/README.md#6-a-sharp-limitation-on-the-actual-sixteen-rows), $x=\pm\rho$ on the fixed directions of D, in the size-weighted law. The corresponding masses in $\mu$ are $(1-5x/4)/16$. For $\rho\le1/40$ the derivative of $\sqrt{2/(.8-x)}$ is at most 2. Thus $b_{I_\pm}\le4\rho^2$. Even though $B_3/V=16/875$ exceeds the sufficient threshold, (1) already applies for $\rho\le10^{-512}/2$. Section 3 gives a direct contact payment for arbitrary local perturbations. The special sign direction opens edges to first order. Variations that keep all first-order contacts closed are handled by a separate quadratic estimate.

The proof has three steps. A fourth trace power controls the linear compression at a repeated eigenvalue. A quantified local argument allows further mass anywhere. Finally an almost extremal shell is rounded back to a reference by a five-generator construction. This last step supplies the width without any approximate angular design assumption.

## 2. Contact map, including splitting directions

Use the definitions and exact kernel calculation of [17 §§1–3](../../support/split/README.md). Write $X_i=I+\Gamma(v_i)$ at a base, $a=|v_i|^2$, $q=a-1$, with the following parameters. The norm on the real Clifford coordinates is Euclidean.

| Base | N | a | ordered edge fraction $e$ | $\theta=a(2\lambda q+4/N)/(4qe)$, $\lambda=.14$ |
|---|---:|---:|---:|---:|
| W | 10 | 2 | $4/5$ | $17/40$ |
| D | 16 | $5/2$ | $5/8$ | $67/150$ |

Edges are at distance 2. On a fixed undirected edge write
$$
 n=(v_i-v_j)/2,\quad P=(I-\Gamma(n))/2,\quad J=\Gamma((v_i+v_j)/(2\sqrt q)).
$$
Then $P$ is a rank-two orthogonal projection, $J$ is a unitary involution swapping its two blocks, and
$$
 X_i=2(I-P)+\sqrt q J,\qquad X_j=2P+\sqrt q J .
$$
For traceless Hermitian displacements $R_i$ set
$$
 A_{ij}=P(R_i+J R_j J)P,\qquad \|\mathcal A R\|^2=\sum_{i<j,\ i\sim j}\operatorname{tr} A_{ij}^2 .
$$
The output uses **ordinary** trace. The input norm is $\sum_i|R_i|^2$. The kernel consists of the 30 directions in Report 17. Quantitatively, the nonzero eigenvalues of $\mathcal A^*\mathcal A$ exceed $2/5$ for W and $4/5$ for D. The diagonal block at a single vertex has minimum eigenvalue above $3/5$ for W and $13/10$ for D.

In fact the least positive eigenvalues are **exact**. Parentheses indicate multiplicity. For the single vertex these are the ordinary least eigenvalues.

| Reference | Entire graph | Single vertex |
|---|---|---|
| W | $9-\sqrt{73}$ (20) | $12-8\sqrt2$ (3) |
| D | $(28-8\sqrt{10})/3$ (3) | $14-4\sqrt{10}$ (3) |

Here is the finite certificate. In the $\Gamma_i,i\Gamma_i\Gamma_j$ basis write $f_i=\sqrt2 v_i$. The matrices $8P=4I-\sqrt2\,\Gamma(f_i-f_j)$ and $8q\,J H J=\Gamma(f_i+f_j)H\Gamma(f_i+f_j)$ give the entries by trace multiplication. The [first reader](check.py) uses the realification of the four-dimensional complex matrices, dividing their real trace by two. All intermediate integer arrays are safe in signed 64 bits. Each signed Pauli matrix is monomial, the coefficient sums for $f_i\pm f_j$ are at most ten, hence each entry of the unscaled paired block h is at most 100. The arrays for $4h$ and $h\Gamma(f_i-f_j)$ are bounded by 400 and 1000. Each real trace contraction has 64 summands, and at most ten edges meet a vertex.

The [second reader](replay.py) reconstructs the same spectrum by exterior products alone. For the second input conjugate vector coordinates by reflection $2jj^t-I$ with $j=(v_i+v_j)/(2\sqrt q)$ and bivector coordinates by its exterior square. For compressed vectors the Gram form is $2(u\cdot n)(v\cdot n)$. The mixed block vanishes. On bivectors the form is
$$
 2\{\langle B,D\rangle-\langle\iota_n B,\iota_n D\rangle-*(n\wedge B\wedge D)\}.
$$
Indeed rotate n to the last axis. Only bivectors in the first four axes survive. The trace on P pairs equal basis bivectors with value 2 and complementary ones with their signed value $-2\operatorname{sgn}(i,j,k,l,5)$ in the convention $\Gamma_1\cdots\Gamma_5=-I$. This proves the formula by linearity.

For the Gram matrix $(U+\sqrt2 V)/d$ with $d=1,3$ respectively, compute the integer characteristic polynomial of the doubled block with diagonal U and off-diagonal blocks $2V,V$. It includes both conjugates, which have the same spectrum since an odd coordinate permutation preserving the reference set reverses the wedge sign. For W one can instead reflect an axis perpendicular to a prescribed vertex. The same works in the stabilizer of a single vertex, and the graph is transitive by the orthogonal symmetries of positive determinant. [Rows](spectrum.csv) give all factors in ascending order of powers and multiplicities per embedding. Both programs check the root gaps on every nonzero factor, by shifting or homogenizing the entire forbidden interval. The zero multiplicity is 30 on the full graph and zero for a single vertex. To isolate the least positive root work in the variable $d\lambda_{\rm eig}$ and cut at 1 for W, $271/100$ for D, or 5 for the D vertex. The first program verifies a sign change of the selected quadratic and excludes all other positive factors through the cut. The second substitutes $x\mapsto cx/(1+x)$ at cut c, clears denominators and counts coefficient variations. There is one variation for the selected quadratic, zero for every other nonzero factor.

## 3. The fourth power measures the lost contact

On a tuple near a reference use shape increments $R_i$, mass increments $w_i$ summing to zero, and $\delta^2=\sum_i(|R_i|^2+w_i^2)$. Use $\delta\le10^{-50}$. Write $Z=(X_i+R_i)(X_j+R_j)$, $L_{ij}=\tau(Z^2)$ with $\tau=\operatorname{tr}/4$, $D_{ij}=\sqrt{\det Z}$. Let $z$ be uniform on the four roots, $r=|z|$, $M=\mathbb E r$. On each edge retain the surplus
$$
 S_{ij}=C-\lambda D_{ij}-(\theta/2)(L_{ij}-D_{ij}) .
$$
The [four-root inequality](../../support/rank/README.md#split-spectra-with-determinant-no-larger-than-the-word-value) gives $0\le M^2-D_{ij}\le3\operatorname{Var}r$. The characteristic polynomial is real by Hermiticity and the reverse product identity. Consequently
$$
\begin{aligned}
 S_{ij}&=(.86-\theta/2)\operatorname{Var}r+(.14-\theta/2)(M^2-D_{ij})
       +\theta\mathbb E(\Im z)^2\\
 &\ge .2\{\operatorname{Var}r+\mathbb E(\Im z)^2\}. \tag{2}
\end{aligned}
$$
This is global for those two choices of $\theta$. Locally we prove
$$
 0\le S_{ij}\le 10^3\delta,\qquad
 \sqrt{\operatorname{tr}A_{ij}^2}\le 10^4(S_{ij}+\delta^{3/2}). \tag{3}
$$

Write $N_0=X_iX_j-qI=4\sqrt q J P$, $E_1=R_iX_j+X_i R_j$, $E=Z-X_iX_j$. Operator norms satisfy $\|N_0\|\le8$, $\|E_1\|,\|E\|\le20\delta$, $\|E-E_1\|\le4\delta^2$ because $\|R_i\|\le 2|R_i|$. Since $N_0^2=0$, each $|z-q|^2\le\|(Z-qI)^2\|\le400\delta$, giving the upper bound in (3) and positive real parts. Also $|\mathbb E z-q|\le20\delta$ and $0\le M-\mathbb E z\le\mathbb E|\Im z|$. Thus
$$
 \mathbb E|z-q|^2\le
 2\operatorname{Var}r+1600\delta^2+6\mathbb E(\Im z)^2
 \le 30 S_{ij}+1600\delta^2 .
$$
For the first inequality use $(M-q)^2\le800\delta^2+2\mathbb E(\Im z)^2$ together with $|z-q|^2=(r-q)^2+2q(r-\Re z)$ and $q(r-\Re z)\le(\Im z)^2$ since $r+\Re z\ge q$ in this neighborhood.

The key identity is
$$
 2\tau(N_0 E_1 N_0 E_1)=8q^2 \operatorname{tr}A_{ij}^2 ,
$$
since $P E_1 J P=\sqrt q A_{ij}$. By cyclicity, only the two alternating words contribute at second order to $\tau((Z-qI)^4)$. Replacing E by $E_1$ in these costs at most $2\cdot8^2\cdot4\delta^2\cdot40\delta$. The cubic and quartic terms cost at most $4\cdot8(20\delta)^3+(20\delta)^4$. Together the error is at most $10^6\delta^3$. Meanwhile
$$
 |\tau((Z-qI)^4)|\le\mathbb E|z-q|^4\le4(\mathbb E|z-q|^2)^2 .
$$
These inequalities give (3), including all multiplicities. They make no use of root derivatives.

To see the hinge directly on the sign fixture, write the mark displacement $x=\pm\rho$. The vector changes by $\delta v_i=(5x/8)v_i+O(\rho^2)$ since its radius is $\sqrt{2/(.8-x)}$. On a negative-mark pair at angle cosine $1/5$, the trace compression is
$$
 -(v_i-v_j)\cdot(\delta v_i-\delta v_j)=5\rho/2+O(\rho^2).
$$
Thus (3) forces linear surplus there. The exact hinge can also be read from $g(.2)=1.2\rho$ on these pairs in [Report 47 units](../../cross/wide/README.md). These estimates do not require $B_3/V$ to be small.

## 4. Uniform local constants for tuples and clouds

Use the smooth comparison of [17 §3](../../support/split/README.md#3-a-smooth-lower-bound-and-exact-second-variations). On the diagonal use $.86 L_{ii}-.72\tau(Z)^2$, on every other pair $\lambda D_{ij}$, and add $(\theta/2)(L_{ij}-D_{ij})$ on edges. On an atom paired with itself this is exact. Also for different samples in the same cloud within $10^{-50}$ of $X_i$, the smooth diagonal formula is exact. Indeed the product differs in operator norm by at most $20\cdot10^{-50}$ from $X_i^2$. Every eigenvalue is within that distance of one of the two positive eigenvalues, since $X_i^2$ is Hermitian. The component of any unit eigenvector in the other block is below $10^{-48}$ by the spectral gap $4\sqrt a$. Thus the Hermitian form of the right factor is nonzero on the eigenvector, since its unperturbed values on the two blocks are $1\pm\sqrt a$ and the perturbation has norm below $10^{-48}$. Self-adjointness in this form gives real roots. They are positive by the same distance bound.

Let $F$ denote the smooth weighted comparison and let Q denote its quadratic Taylor term. The constant is $c_*$ and the linear term is zero by 17 §3. Uniformly,
$$
 |Q(z)|\le10^8\|z\|^2,\qquad
 |F(z)-c_*-Q(z)|\le 2\cdot10^{10}\delta^3,\qquad z=(R,w).
$$
For a unit real tuple direction take the complex parameter disc of radius $.01$. Each shape has operator norm at most 3, the inverse norm at the center is below 3 and no determinant vanishes. Use the analytic square root positive at the center, bounded by 9. The absolute weights sum to at most 1.04, each comparison is bounded by 200 and $|F|\le10^4$. Cauchy's coefficient bound and a geometric sum give the claims.

Let $\Pi$ be projection onto the unitary orbit tangent. On the kernel of $\mathcal A$, including arbitrary weights, the coefficient Q depends only on the translation vector d, split parameter B and weights w, in the notation of 17. In full it is
$$
 4a\sum_i\left(w_i+\frac{\beta(v_i\cdot d)}{8a}\right)^2+T|d|^2+U|B|^2,\qquad
 \beta=4\lambda q+16/N .
$$
The exact pairs $(T,U)$ in [17](../../support/split/README.md) are $(461/1250,11516/625)$ and $(2027/9375,1557/100)$. In particular Q controls $10^{-3}\|(1-\Pi)z\|^2$ on that kernel. To check this, discard the orbit part before projecting. The remaining shape norm squared is at most $16|d|^2+16\cdot9^2|B|^2$ by orthogonal grades and $\|qB-X_iBX_i\|_{\rm normalized}\le9|B|$. The weight norm squared is at most twice the displayed sum of squares plus $|d|^2$ by $\beta\le2.2$ and $\sum(v_i\cdot d)^2=Na|d|^2/5$. The distance to the kernel is at most $2\|\mathcal A R\|$ by §2. Comparing Q to its value on the kernel projection by the bilinear operator norm gives
$$
 Q(z)\ge .001(\delta^2-\|\Pi z\|^2)-10^9\delta\|\mathcal A R\| . \tag{4}
$$
All atom masses are at least $1/32$, so the actual cost exceeds F by at least $.001\,S$, $S=\sum_{i<j,\ i\sim j} S_{ij}$, by (2) and nonnegative off-edge surplus.

For clouds, first align the conditional means by a single least-squares unitary with unweighted sum of squared errors. Assume the independent samples in the aligned tuple satisfy $\delta\le d_*=10^{-50}$ almost surely. Set $H=\mathbb E\delta^2$, $V_c=\sum_i\mathbb E|R_i-\mathbb E R_i|^2$, $Z_c=H+\mathbb E S$. The squared orbit projection has expectation at most $V_c$ since first variation of the alignment gives $\Pi\mathbb E z=0$. From (3), the one-vertex bound and independence,
$$
 V_c\le2\,\mathbb E\|\mathcal A R\|^2
 \le 10^{20}d_* Z_c .
$$
Indeed the centered vertex contributions to $\mathcal A$ are uncorrelated, and (3) gives $\|\mathcal A R\|\le10^5(S+\delta^{3/2})$, $S\le10^5\delta$. This bounds the error in (4) after averaging by $10^{19}\sqrt{d_*}Z_c$.

Using separate draws within the same cloud changes the averaged atom price by at most $10^4 V_c$. Only diagonal labels differ. In the smooth diagonal formula, expand about each cloud mean. The first-order terms cancel. Each of the eleven terms with at least two perturbations in a four-factor product is bounded in expectation by $2^4\,3^2$ times the variance of that cloud, by Cauchy on two deviations and the uniform norm bounds on the rest. This applies to both the trace and the product of traces. Combining all errors gives for the cloud law $\lambda_c$
$$
 L(\lambda_c)-c_*\ge
 (.001-2\cdot10^{10}d_*-10^{19}\sqrt{d_*}-10^{25}d_*)Z_c\ \ge\ 10^{-4} Z_c. \tag{5}
$$

## 5. Explicit control of unbounded outliers

Suppose for either base there is at least $1/N-r_*$ of the full probability in each corresponding ball of radius $r_*=10^{-130}$. Take $R_*=10^{-56}$ and put in the clouds **all** mass in the larger balls of radius $R_*$. Write $f\le16r_*$ for the excluded fraction, $\sigma$ for that unnormalized outside mass and $T_o=\int(1+|Y|^2)d\sigma$. The conditional masses differ from uniform by at most $100r_*$. The alignment in §4 costs at most $16R_*^2$ on means before adding the cloud deviations, which are individually bounded by $2R_*$. Thus the samples meet the stipulated $\delta$ bound.

We need the following robust use of the [insertion certificate, 34 §§2–3](../../boundary/probe/README.md). For an arbitrary shape X let $g_X=\sqrt{\det X}$, $d_X=R^2-1+pq_0$, $\delta_X=(R-1)p+(R+1)q_0$. All three are bounded by $A_X=|X|^2-2$ since $d_X^2=g_X^2+\delta_X^2$ and $A_X-d_X=(p-q_0)^2/2$. Write $H_{XY}=\tau(XY)$, $P_{XY}=\tau((XY)^2)$. The [four-root](../../support/rank/README.md) and [pairing estimates](../../triple/rooted/README.md) give five simultaneous lower bounds on C.
$$
 \lambda g_Xg_Y,\quad \lambda H_{XY}^2,\quad
 P_{XY}/2-.36(d_Xd_Y+\delta_X\delta_Y),\quad
 .32 P_{XY}-.18g_Xg_Y,\quad (32/75)H_{XY}^2-(43/150)g_Xg_Y.
$$
For the third use $2M^2-\mathbb E r^2\le d_Xd_Y+\delta_X\delta_Y$ on the product roots. At $X=X_i$ weaken the third by replacing $d_Y$ by $A_Y$. These are exactly the five rows of 34 in trace coordinates. That proof uses a convex combination $B_i(Y)$ of them for each i, with $\sum_i B_i(Y)/N\ge c_*+\operatorname{dist}(Y,\{X_i\})^2/200$. Include the maximum with zero for each $B_i$ if necessary.

For $|X-X_i|\le r_*$ one has
$$
 C(X,Y)\ge B_i(Y)-500r_*|Y|^2,\qquad B_i(Y)\le 100|Y|^2 .
$$
Indeed Weyl gives changes at most $2r_*$ in each ordered eigenvalue, hence the same in each group parameter. Then $|d_X-q|,\delta_X\le20r_*$ and $|g_X-q|\le40r_*$ since $d_X-g_X\le\delta_X$. Changes in $H_{XY}^2$ and $P_{XY}$ are at most $100r_*|Y|^2$ by expanding in the two X slots and using $\|Y\|_{\rm op}\le2|Y|$. For the third row compare first to its stronger version with $d_Y$. This proves the assertion for every Y, without requiring differentiable roots.

Against an outside Y the cloud potential is at least
$$
 c_*+\frac{D^2}{200}-10^4r_*|Y|^2\ge c_*+10^{-117}(1+|Y|^2),
 \qquad D=\operatorname{dist}(Y,\{X_i\})\ge R_* .
$$
Indeed each tiny ball has conditional mass at least $1/N-r_*$ and one can discard the other nonnegative costs. Use $1+|Y|^2\le 9+2D^2\le 11D^2/R_*^2$. The large balls and their complement here refer to the original base, before alignment in §4. In particular the insertion estimate does not require a moving outside set. Expansion into the two sublaws now gives
$$
 L-c_*\ge (1-f)^2\,10^{-4} H +2(1-f)10^{-117}T_o-c_*f^2
 \ge 10^{-118}(H+T_o). \tag{6}
$$
This local assertion has no upper price hypothesis.

If $L\le c_*+10^{-510}$ then $H+T_o\le1$ by (6). Couple the conditional clouds to the aligned base by matching the smaller of each cloud mass and $1/N$, redistributing the mismatch at squared cost at most 25 per unit mass. The total mismatch is at most $2\sqrt H$ by Cauchy. Couple the outside part independently to the same base for cost at most $10T_o$. Therefore
$$
 d_2^2\le H+50\sqrt H+10T_o,\qquad d_2^4\le10^5(H+T_o).
$$
For larger finite L the general estimate $d_2^4\le (6400/7)L+72$ from [48 §3](../../cross/isolation/README.md#3-global-contradiction-and-the-cap-hypothesis) already gives (1). Infinite price is harmless. It remains to reach those tiny balls.

## 6. From spectral deficit to one nearly optimal shell

Assume $b_I\le10^{-1024}$ for one of the two intervals and $L\le c_*+10^{-510}$. Let $r$ be R clipped to I. With $X_0=I+rU$ formed from the original ordered sign groups, put $\Delta=|X-X_0|$, so $b_I=\mathbb E\min(\Delta^2,1)$. Use any measurable completion at ties. Discard $\Delta\ge1$ and normalize the remaining probability. The discarded mass is at most $10^{-1024}$. In the remaining law,
$$
 L_{\rm rem}\le c_*+2\cdot10^{-510},\quad
 \mathbb E |X|^2\le12,\quad \mathbb E\Delta^2\le2\cdot10^{-1024},\quad A=\mathbb E r^2\le30 .
$$
Use nonnegativity and the [moment inequality](../../support/rank/README.md) for these bounds.

**Uniform comparison on the projected high range.** We need an error linear in the spectral displacement even as r grows. For each pair divide both original and projected factors by their individual r. Use $h_X=\|X-X_0\|_{\rm op}/r$, $s=h_X+h_Y$. We claim
$$
 C(X,Y)\ge C(X_0,Y_0)-1000 r^2(r')^2 s . \tag{7}
$$
Here $r'$ belongs to Y. This is the [resolvent argument of 37 §2](../../boundary/margin/README.md) after rescaling. The reference factors have eigenvalues $1/r\pm1$, with norm below 2. Their product $Z_0$ has two conjugate or like-sign real pairs, each with product
$u=(1-1/r^2)(1-1/(r')^2)\in[1/4,1]$. The matrix $M_0=(Z_0+u Z_0^{-1})/2$ is Hermitian, with eigenvalues the two pair half sums counted twice, by the [two-block identity](../../support/codes/README.md). Also $\|u Z_0^{-1}\|_{\rm op}\le4$.

For $s\ge1/32$ the bound follows by nonnegativity since the reference price in scaled units is at most 16. Otherwise scaled actual product Z obeys $\|Z-Z_0\|_{\rm op}\le3s$. By [pairing](../../geometry/README.md#products-in-indefinite-signature), the products $b_j$ of each actual root pair lie between the four smaller and the four larger magnitude products, one factor per sign and shape. The two magnitudes in each shape change by at most $h_X$, changing their product by at most $(2+h_X)h_X$. Thus $|b_j-u|\le4s$ and $b_j\ge1/8$. Write $a_j$ for the real half sums. Choose the larger-modulus root z of pair one, $|z|\ge1/3$, and a unit eigenvector v. The identity
$$
 2(M_0-a_1 I)v=(I-uZ_0^{-1}/z)(Z_0-Z)v+(u-b_1)v/z
$$
shows the first half sum differs by at most $26s$ from a reference one. The bound for the other is $32s$ by the trace. The mean moduli are $\max(|a_j|,\sqrt{b_j})$, with changes at most $26s,32s$ respectively, all values at most 4. The price on the scaled pair is
$$
 (w_1^2+w_2^2)/2+.18(w_1-w_2)^2-.86(b_1+b_2)/2
$$
for these mean moduli w. Partial derivatives in w have absolute values below 7 on the box. This proves (7).

The average loss is at most $4000 A\sqrt{A\,\mathbb E\Delta^2}$ by Cauchy and independent draws. Consequently $L_0\le c_*+10^{-505}$. On the lower interval use the balanced [Report 37](../../boundary/margin/README.md) premium $(A-2)(5-2A)/2500$. On the upper interval use the [Report 43](../../triple/upper/README.md) premium $2A(A-5/2)/3125$. In either case one endpoint $a=2$ or $5/2$ satisfies
$$
 \mathbb E|r^2-a|=|A-a|\le 10^{-500}.
$$
All the squared radii lie on one side of the chosen endpoint. Project to $I+\sqrt a U$ with this same U. The balanced pair price as a function of $u=r^2,v=(r')^2$ has slope bounded by $10v$ in its first argument for $u,v\ge2$. Indeed its mean moduli $w_\pm=\max(\sqrt{(u-1)(v-1)},|1+\sqrt{uv}(m\pm d)|)$ have slopes bounded by $\sqrt{v/u}$ on each branch and size at most $1.5\sqrt{uv}$. Use the preceding price expression with both pair products $(u-1)(v-1)$. Here m and d are the cosine and wedge norm of the planes. Change one radius at a time and integrate. The shell law has cost
$$
 L_a\le c_*+10^{-496}. \tag{8}
$$

## 7. Rounding the angular support, including multiple planes

On the recovered common shell write $l=1-2/a$ and $v=(1+l)/(1+5l)$. The three contact values $1,l,-v$ are $1,0,-1$ or $1,1/5,-3/5$. Let $z=d^2$, $w=(1-m)(m-l)_+$ and
$$
 D_{\rm pair}=z+w+(m+v)^2(l-m)_+ .
$$
The [single-shell inequalities (1)–(2) of 14](../../support/triples/README.md#pair-bound-with-explicit-reserves) and (8) give
$$
 \mathbb E D_{\rm pair}\le10^{-491},\quad
 0\le\mathbb E m\le10^{-493},\qquad 0\le\mathbb E(m^2+z/3-1/5)\le10^{-493}.
$$
Indeed the linear and quadratic Gram terms have coefficients above $.1$, and $z/14,w/4$ are retained. For the last term of $D_{\rm pair}$, the pointwise slack in 14 (1) on $m<l$ is at least $K(m+v)^2(l-m)-2z$ with $K\ge1/2$. Thus the estimate follows by taking expectations. The two Gram row averages against **any** fixed anchor are bounded in absolute value by $10^{-245}$ by feature Cauchy and their diagonals at most 1.

Use a good set of directional samples consisting of rows whose conditional mean $D_{\rm pair}$ is at most $10^{-330}$. Its complement has mass at most $10^{-161}$. Classify each cosine to the nearest of the three contacts, with ties arbitrary. The classification error is at most $10\sqrt{D_{\rm pair}}$ by their separation. For $m<l$ either $l-m\ge .4$ or $|m+v|\ge.4$, and for $m\ge l$ use w. In the class of 1 the stronger inequality $1-m\le 3D_{\rm pair}$ holds.

At any good row the classified first and second moments therefore differ from 0 and $1/5$ by at most $10^{-162}$, using conditional Cauchy and the wedge bound. Invert the three-point moments, for example using the three quadratic Lagrange polynomials whose coefficients have modulus below 5. The class probabilities differ from $(1,8,1)/10$ or $(1,10,5)/16$ by less than $10^{-160}$.

**All good pairs round simultaneously.** Given good rows U and V, pick a leaf Z classified as 1 at V and with $D_{\rm pair}\le10^{-314}$ against both rows. This is possible since the two exceptional probabilities sum to at most $2\cdot10^{-16}$. Thus $|Z-V|<3\cdot10^{-157}$ while the cosine to U is within $10^{-156}$ of a contact. The wedge changes by at most $|Z-V|$ because wedging by a fixed simple unit bivector is a contraction. It follows that any two good rows have wedge and cosine error at most
$$
 \eta=10^{-155}.
$$
In the class of 1 their distance is at most $\eta$, using the same argument and the triangle inequality through Z. Other classes have distance greater than 1. Hence the class of 1 gives an equivalence relation, and inner product labels are constant between its classes. Each class of good rows has mass within $10^{-159}$ of $1/N$. There must be exactly N classes by summing those bounds and the good mass. The integer counts of the other two labels follow identically, giving one opposite per W row and five negative neighbors per D row.

At W, opposite labels give five disjoint pairs. Choose one representative from each pair as the basis labels, assigning their opposites as in W. At D, pick a vertex V and take its five negative neighbors $U_1,\ldots,U_5$ as the basis labels. No three points are mutually negative, since the squared norm of their sum would be negative. The five are therefore mutually adjacent. Their Gram matrix is within $\eta$ entrywise of $(4I+{\bf1}{\bf1}^t)/5$. In particular $|\sum U_i+3V|^2\le60\eta$. Each of the ten remaining vertices has cosine $.2$ up to $\eta$ with V. Taking the inner product with that sum forces exactly two of its five basis labels negative (the possible sums differ by $.8$). No two distinct vertices can use the same pair. To see this, let $b_i$ be the corresponding ideal basis in D and b the ideal vertex with those two negative labels. It exists uniquely by listing the even signs about the all-positive vertex. Express $b=\sum c_i b_i$ with $\sum|c_i|\le4$ by the Gram eigenvalue bound. Every actual vertex with these labels has squared distance at most $24\eta$ from $\sum c_i U_i$ by expansion. This is incompatible with distinct classes having distance greater than 1. Thus the pattern of cosines to the five basis labels is exactly the one needed in either model.

**One common unitary, with linear error.** For each good direction U with ideal unit label b use the five chosen representatives $U_i$ and ideal basis $b_i$. For good pairs the anti-commutator differs from twice the ideal cosine times I by at most $4\eta$ in operator norm. Indeed its eigenvalues are $2(m\pm d)$ by the two-angle formula. Write the coordinate vectors of the ambient ideal five-space as linear combinations of the $b_i$ and form $V_j$ by the same combinations of the $U_i$. Each coefficient vector has one-norm at most 4. Consequently
$$
 \|V_j\|_{\rm op}\le4,\quad
 \|\{V_i,V_j\}-2\delta_{ij}I\|_{\rm op}\le 64\eta,\quad
 \|\{U,V_j\}-2b_j^{\rm coord}I\|_{\rm op}\le16\eta.
$$
Round sequentially to five exactly anticommuting Hermitian involutions $E_j$. Given earlier ones, apply their commuting contractions $A\mapsto(A-E_i A E_i)/2$ to $V_j$. If all earlier errors are at most t, the change in this step is at most $2h+16t$ where $h=10^{-152}$, by telescoping the contractions on the original input. The new Hermitian matrix squares to within $h+8(2h+16t)$ of I. Taking its spectral sign changes it by at most that amount, preserves the previous anticommutations, and gives next error bounded by $200(h+t)$. The first five iterations stay below $10^{-139}$.

The first four exact generators span the full complex matrix algebra by their sixteen trace-orthogonal ordered products (every nonempty product changes sign under conjugation by some generator). Thus they are unitarily equivalent to the fixed four by the matrix algebra isomorphism on these products. The fifth is determined up to sign by their product. An orthogonal transformation of determinant minus one can be absorbed by transposing two coordinates in the ideal sign set or signed axes. More explicitly this transposition reverses the central fivefold product and preserves the unlabelled model. This identifies the resulting exact reference up to a common unitary and relabeling.

To recover each U with **linear** precision, subtract $\sum b_j^{\rm coord} E_j$. The remainder has all five anticommutators bounded by $10^{-137}$. The composed five contractions above give zero, since a matrix anticommuting with all five must anticommute with their nonzero scalar product $E_1\cdots E_5$. Telescoping gives remainder norm at most $5\cdot10^{-137}/2$, including points away from the chosen basis.

Return to the original shapes before projection. In the conditional law of §6 the fraction with $\Delta>10^{-132}$ or $|r-\sqrt a|>10^{-132}$ is at most $10^{-235}$ by the second-moment and first-moment estimates there. For the latter event use $(r-\sqrt a)^2\le |r^2-a|$. All remaining good points are within $10^{-130}$ of the aligned trace-four model. The class mass estimates, after allowing this loss and the initially discarded mass, give at least $1/N-10^{-130}$ per ball. This is exactly the hypothesis of §5 and proves (1).

## 8. Status and reproduction

The numerical neighborhood is deliberately conservative. For example the final unitarization only uses a dimension-five error recursion, while the much larger loss in the power of ten comes from demanding simultaneous tiny high-mass balls before admitting uncontrolled far points. No assertion of unrestricted optimality follows outside this region.

Use Python 3 with NumPy and python-flint and a Lean 4.36 Mathlib environment. Run from this directory with assertions enabled.

~~~sh
python3 -B check.py
python3 -B replay.py
lean -j1 Width.lean
~~~

[Primary log](check.log) · [Independent log](replay.log) · [Lean log](lean.log). The two matrix programs check the new finite spectra from independent realizations. The scalar inequalities, fourth-power extraction, rounding and measure arguments are mathematical proofs, with the indicated Lean and rational checks on component bounds. The insertion certificate, strict radial estimates, underlying first and second variations and shell inequality are the cited earlier results.
