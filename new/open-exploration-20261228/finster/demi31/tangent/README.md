# 210 · Seven labels suffice near the demicube, including spectral splitting

[Dual and full floor, Report 207](../../matrix30/blocks/README.md) · [First and second variations, Report 17](../../support/split/README.md) · [Gram eigenvalues, Report 51](../../hinge/width/README.md) · [Exact controls](check.py) · [Scalar formalization](Tangent.lean) · [Replay](verification.log)

A fixed fractional cover on **seven labels** certifies the sign at D for arbitrary nearby trace-four Hermitian shapes, with unequal weights, different radii, orientation changes, splitting and independent conditional draws. It can discard nearly half the contacts in aggregate and **all** excess on distinct noncontacts. The key is a uniform estimate on the fourth power of the product shift. One block must occur in each cyclic cubic word. That block is precisely the compression whose cost was missing. Keeping it changes the explicit compression error from order $r^{3/2}$ in Report 51 to order $r^2$.

## 1. The certificate

Use $\kappa=7/172$, $\lambda=7/50$, $\tau=\operatorname{tr}/4$, $|R|^2=\tau(R^*R)$. The sixteen vertices are $X_i=I+\Gamma(v_i)$ with even parity signs $v_i\in\{\pm1/\sqrt2\}^5$, $a=|v_i|^2=5/2$, $q=a-1=3/2$. Edges $i\sim j$ have Hamming distance two. For a pair $Y,Y'$ let $z$ be uniform on the four roots of $Z=YY'$ with multiplicities. Denote the root average by a bar. Set

$$
 C=.86\overline{|z|^2}-.72\overline{|z|}^{\,2},\quad
 g(Y)=\sqrt{\det Y},\quad D_{YY'}=g(Y)g(Y'),\quad
 L=\tau(Z^2),\quad F=C-\lambda D_{YY'}.
$$

The supplied price in these units is $64(S+\kappa T)/(1+4\kappa)$ on the original trace-one law. We use $C$ for its pair kernel. $F\ge0$ follows from arithmetic and geometric means.

For each label take any probability profile supported on trace-four Hermitian $Y_i$ with $|Y_i-X_i|\le4\cdot10^{-9}$, up to a single common conjugation. All such matrices have signature $(2,2)$ by the base spectral gap. Integrate the kernel with independent profile draws at both endpoints, **including the diagonal**. Put $G_i=\mathbb E g(Y_i)$, $b_i=\sqrt\lambda G_i$, $F_{ij}=\mathbb E F(Y_i,Y_j')$. Take the 80 sets B obtained by fixing any coordinate sign and removing any one of the eight remaining vertices. Each label lies in 35 sets, each edge in 18. Write $\rho=18/35$ and $\theta=67/150$. For this one cover set

$$
 U=\min_{t\ge0}\left[t^2+\frac1{35}\sum_B
 \max_{y\ge0}\{2(\mathbf1-t b_B)^\top y-y^\top F_{BB}y\}\right].
$$

Align all profile means to the base by one least-squares unitary as in §3. Write $R_i=Y_i-X_i$ in these coordinates. Define

$$
 H=\sum_i\mathbb E|R_i|^2,\quad
 S_{ij}=\rho F(Y_i,Y_j)-\frac{\theta}{2}(L-D_{Y_iY_j}),\qquad
 \mathcal S=\sum_{i<j,\ i\sim j}\mathbb E S_{ij}.
$$

Here and below $S_{ij}$ denotes a contact remainder. The original action S does not enter these sums.

**Theorem.** With $p$ any probability vector on the labels,

$$
 \boxed{\quad p^\top(bb^\top+F)p\ \ge\ 1/U\ \ge\ .94+.003(H+\mathcal S).\quad} \tag{1}
$$

In particular the optimized order-seven bound of 207 also suffices on this table. Equality at price $.94$ requires the uniform demicube up to unitary. The estimate applies even if some profiles have zero mass, by filling them in at the corresponding vertices. For a finite cloud the table dimension counts **labels**. If several distinct sites occur at one label, forming its profile assumes their true conditional proportions. On a list of sixteen atoms with one per label the certificate applies to the original sites without any aggregation.

## 2. A sharper bound on a defective contact

On one edge put $r_i=|R_i|$, $r=(r_i^2+r_j^2)^{1/2}\le10^{-6}$. As in [51 §2](../../hinge/width/README.md#2-contact-map-including-splitting-directions),

$$
 P=(I-\Gamma((v_i-v_j)/2))/2,\qquad
 J=\Gamma((v_i+v_j)/(2\sqrt q)),\qquad
 A=P(R_i+J R_j J)P,\quad m=\sqrt{\operatorname{tr}A^2}.
$$

Use ordinary Frobenius norm on the compression. We prove

$$
 0\le S_{ij}\le17r,\qquad F(Y_i,Y_j)\le17 S_{ij},\qquad
 m\le10 S_{ij}+100r^2. \tag{2}
$$

Write $N=X_iX_j-qI=4\sqrt q JP$, $N^2=0$, $E=Z-X_iX_j$, $E_1=R_iX_j+X_iR_j$. Since $\|X_i\|_{\rm op}<2.582$ and $\|R_i\|_{\rm op}\le2r_i$, we have $\|E\|_{\rm op}\le7.31r$ and $\|E-E_1\|_{\rm op}\le2r^2$. Acting on an eigenvector with $((z-q)I+N)((z-q)I-N)$ gives
$|z-q|^2\le7.31r(|z-q|+4\sqrt q)$. The positive root is below $.007$, hence $|z-q|^2\le37r$.

Let $V=\operatorname{Var}|z|$, $M=\overline{|z|}$, $B=M^2-D_{Y_iY_j}$, $I_z=\overline{(\Im z)^2}$, $V_z=\overline{|z-q|^2}$. Taylor's theorem for $-\log$ about M bounds the geometric mean loss by $0\le B\le(1.507/1.493)^2 V\le1.02 V$. Indeed $D_{Y_iY_j}=\exp(2\overline{\log |z|})$ and $1-e^{-x}\le x$. The characteristic polynomial is real by Hermiticity and the reverse product identity. Therefore

$$
 \begin{aligned}
 F(Y_i,Y_j)&=.86V+.14B\le1.01V,\\
 S_{ij}&=(.86\rho-\theta/2)V+(.14\rho-\theta/2)B+\theta I_z,\\
 .06(V+I_z)&\le S_{ij}\le.45(V+I_z)\le.45\cdot1.005 V_z .
 \end{aligned}
$$

The last inequality uses $V_z=V+(M-q)^2+2q(M-\bar z)$ and $M-\bar z\ge I_z/3.014$. Traceless increments imply $|\bar z-q|\le\sqrt{2a}\,r+r^2/2\le2.237r$. Also $0\le M-\bar z\le I_z/2.98$ by rationalizing each modulus difference. Hence

$$
 V_z=V+(M-q)^2+2q(M-\bar z)
 \le V+1.02 I_z+11r^2\le17 S_{ij}+11r^2
$$

using $I_z\le37\cdot10^{-6}$ in the squared term.

To control m without losing a half power put $K=PEJP$. Then $PE_1JP=\sqrt q A$ by $X_i=2(I-P)+\sqrt q J$, $X_j=2P+\sqrt q J$. Thus $\|K-\sqrt q A\|_F\le2\sqrt2 r^2$. Cyclicity gives exactly

$$
 \tau((Z-qI)^4)=8q\operatorname{tr}(K^2)+4\tau(NE^3)+\tau(E^4).
$$

The real part of the first term is at least $18m^2-84r^2m-96r^4$. For the next term take $Q_0=I-P$. The identity $PE^nQ_0=PEP E^{n-1}Q_0+PEQ_0 E^{n-1}Q_0$ implies by induction

$$
 \|PE^3 Q_0\|_F\le3\|E\|_{\rm op}^2\|PEQ_0\|_F
 =3\|E\|_{\rm op}^2\|K\|_F.
$$

Since $4\tau(NE^3)=4\sqrt q\operatorname{tr}(PE^3 JP)$, its modulus is at most $1120r^2(1.225m+2.829r^2)$. Use $\|E\|_{\rm op}^4$ on the last term and $|\tau((Z-qI)^4)|\le4 V_z^2$ on the left. This yields

$$
 18m^2\le4V_z^2+1500r^2m+6300r^4,
 \qquad m\le.48 V_z+90r^2 .
$$

The latter follows by substitution and monotonicity of the quadratic above this threshold. These bounds prove (2), including coincident roots.

## 3. From profile draws to one matrix

Minimize $\sum_i|\mathbb E Y_i-X_i|^2$ over a common unitary conjugation of the $Y_i$. A minimizer exists by compactness. Stationarity gives $\Pi\mathbb E R=0$, where $\Pi$ projects onto the simultaneous orbit tangent of the base. Each aligned mean is within $4\cdot(4\cdot10^{-9})$ of its vertex by the sum of squares before alignment. A draw is within $2\cdot(4\cdot10^{-9})$ of its mean. With **one independent draw per label** put

$$
 d^2=\sum_i r_i^2,\quad d\le\delta=5\cdot10^{-8},\quad
 V_c=\sum_i\mathbb E|R_i-\mathbb E R_i|^2,\quad H=\mathbb E d^2 .
$$

The d bound uses the triangle inequality for the whole tuple, giving $d\le(4+8)\cdot4\cdot10^{-9}$. Write $\mathcal A R$ for the stacked compressions with squared norm $\sum_{i<j,\ i\sim j}m^2$. Equation (2) gives

$$
 \mathbb E\|\mathcal A R\|\le10\mathcal S+317 H,\qquad
 V_c\le\mathbb E\|\mathcal A R\|^2\le3400\delta\mathcal S+200000\delta^2 H . \tag{3}
$$

Indeed $\sum_{\rm edges} r^4\le d^2\sum_{\rm edges} r^2=10d^4$. For the first estimate use the triangle inequality and $100\sqrt{10}<317$. For the second square (2) with factor two and use $S_{ij}^2\le17\delta S_{ij}$. Independence makes the centered vertex contributions uncorrelated and the one-vertex Gram minimum $14-4\sqrt{10}$ exceeds one by [51 §2](../../hinge/width/README.md). This proves the lower estimate in (3).

Put $T_{ij}=F_{ij}$ on diagonal and contacts, zero elsewhere. Define the matrix
$C_\rho=bb^\top+\operatorname{diag}(T)+\rho(T-\operatorname{diag}(T))$
where $\operatorname{diag}$ keeps the diagonal and zeroes the rest. Its base value is $C_* =.315\mathbf1\mathbf1^\top+10I$. For the cost that is left after deleting distinct noncontacts and retaining a fraction $\rho$ of the contact excess, use the following smooth comparison f from [17 §3](../../support/split/README.md).

* In a diagonal cell use the exact cost $.86L-.72\tau(Z)^2$.
* In distinct cells use $.14D_{YY'}$ and add $(\theta/2)(L-D_{YY'})$ only on contacts.

To justify the first line, the product differs from $X_i^2$ by less than $8\cdot10^{-6}$ in operator norm. Any eigenvalue is that close to one of $(1\pm\sqrt a)^2$ by the resolvent of the Hermitian base. A normalized eigenvector has projection of norm below $2\cdot10^{-6}$ on the other base eigenspace, by projecting its eigen-equation and using the separation $4\sqrt a$. Thus its quadratic form under the right factor is nonzero, since $|1-\sqrt a|>.58$. The product is self-adjoint in this form, so the eigenvalue is real and positive. This argument applies to independent draws in the same cell.

Write $f_\ell$ for the homogeneous coefficient of degree $\ell$ in the two perturbations. The following uniform bounds use $r_i,r_j$ for their respective normalized norms, also on a diagonal cell,

$$
 |f_1|\le8(r_i+r_j),\qquad |f_2|\le65(r_i^2+r_j^2),\qquad
 |f-f_0-f_1-f_2|\le30000\max(r_i,r_j)^3. \tag{4}
$$

For $f_1$ the one-endpoint derivative of the diagonal function is $(4+2\lambda q)v_i\cdot u_i$ with $u_i$ the vector part of $R_i$, by [17 §1](../../support/split/README.md). On other cells the determinant floor contributes at most $2\lambda q\sqrt a\,r_i$ per endpoint, and the edge addition has derivative $2q\theta\operatorname{tr}A$ with $|\operatorname{tr}A|\le2(r_i+r_j)$ by the trace formula of 17. For $f_2$ each four-factor trace or product of two traces has six degree-two terms. Each is bounded by $2.582^2\max(r_i,r_j)^2$ by normalized Hilbert–Schmidt Cauchy on two factors. For $W=X_i^{-1}R_i$ the second determinant-root coefficient is $q(2\tau(W)^2-\tau(W^2))$, bounded by $8r_i^2$ since $|\tau W|\le\sqrt a\,r_i/q$ and $\|X_i^{-1}\|_{\rm op}<1.73$. The product $D_{YY'}$ therefore has second coefficient bounded by $17(r_i^2+r_j^2)$ using $|g'_i|\le2\sqrt a\,r_i$. These give the first two estimates. For the last, divide both directions by their maximum norm when nonzero. On the complex parameter disk of radius $.2$ each factor has norm below 3 and nonzero determinant since $.4\cdot1.73<1$. Analytic determinant square roots then have modulus at most 9. Each f has modulus below 200, so Cauchy's coefficient bound and a geometric sum prove (4).

With $\sigma_i^2=\mathbb E r_i^2$ this yields

$$
 |(C_\rho-C_*)_{ij}|\le22(\sigma_i+\sigma_j),\quad
 |(T-10I)_{ij}|\le40(\sigma_i+\sigma_j).
$$

In fact $\lambda D_{YY'}$ varies by at most $r_i+r_j$ by the same determinant estimates, and the edge excess is bounded by $1.01\cdot37 r$ in §2 before multiplying by $\rho$. Use (4) on diagonal entries. The corresponding operator bounds are $176\sqrt H$ and $320\sqrt H$ by Frobenius norm. Thus $T\succeq9I$. Minimize $p^\top C_\rho p$ on the affine hyperplane $\mathbf1^\top p=1$. Write $p=\mathbf1/16+w$, $c=p^\top C_\rho p$. Projecting the stationary equation onto zero-sum vectors gives

$$
 C_\rho p=c\mathbf1,\qquad
 \|w\|\le176\sqrt H/(4\cdot9)\le5\sqrt H,\qquad
 .062\le p_i\le.063,\qquad c\le1.
$$

Here we used $C_\rho\succeq9I$ and tested the uniform vector for the upper bound. The affine minimizer is therefore interior.

## 4. Paying for all null directions

For one sample tuple use $z_0=(R,w)$ and the smooth weighted sum $\sum_{ij}p_i p_j f(Y_i,Y_j)$ with **the same draw** on its diagonal. The constant is $.94$, the linear term vanishes on the simplex by [17 §3](../../support/split/README.md), and its quadratic Taylor form Q satisfies

$$
 |Q(z_0)|\le10\|w\|^2+32\|w\|d+(65/8)d^2\le26\|z_0\|^2 .
$$

Indeed (4) bounds the mixed term by $\frac2{16}\sum_{ij}|w_i|\,8(r_i+r_j)$. The expected absolute remainder is at most $20000\delta H$. The terms with $w_i w_j f_1$ cost at most $256\delta\|w\|^2$. The $f_2$ terms beyond degree two cost at most $1040\delta d\|w\|+2080\delta^2\|w\|^2$, using $\sum_i|w_i|\le4\|w\|$. The tail of f costs at most $60000\delta\max_i p_i\, d^2$. Take expectations and use $\|w\|\le5\sqrt H$.

For clarity, the only imported Hessian calculation is on $\ker\mathcal A$ where [17 §§2–3](../../support/split/README.md) gives exactly

$$
 Q=10\sum_i\left(w_i+\frac{1.84(v_i\cdot u)}{20}\right)^2
   +\frac{2027}{9375}|u|^2+\frac{1557}{100}|B|^2 .
$$

The shape kernel consists of common infinitesimal conjugations, translations $\Gamma(u)$ and $qB-X_iBX_i$ for a common Hermitian Clifford bivector B. For the squared distance to the orbit tangent, discard the conjugation summand before projecting. The remaining shape norm squared is bounded by $16|u|^2+1296|B|^2$ by orthogonal grades and $q+2.582^2<9$. The weight norm squared is at most twice the sum of completed squares above plus $|u|^2$, by isotropy. Hence $Q\ge.01\|(1-\Pi)z_0\|^2$ on the kernel, with $\Pi$ acting as zero on weights. By [51 §2](../../hinge/width/README.md) the distance to the kernel is at most $1.12\|\mathcal A R\|$, since the least nonzero Gram eigenvalue exceeds $.8$. Projecting to the kernel and using the bilinear operator bound 26 gives

$$
 Q(z_0)\ge.01(\|z_0\|^2-\|\Pi z_0\|^2)-60\|z_0\|\,\|\mathcal A R\| .
$$

Indeed the bilinear loss is at most $52\|z_0\|$ times the projection distance, and the lost squared distance term has coefficient $.01$. The expected squared orbit projection is at most $V_c$ by alignment.

Returning to independent diagonal draws costs at most $2 V_c$. For each of the two expectations expand the diagonal formula about the mean of that profile. First-order terms cancel. In the eleven terms with at least two displacements, Cauchy on two normalized Hilbert–Schmidt norms bounds their expected product by the profile variance. Each other factor has operator norm at most 3. This works for both a single trace and a product of traces. Summing with weights $p_i^2$, the coefficient is at most $2\cdot1.58\cdot11\cdot9\cdot.063^2<2$.

The retained matrix price exceeds the integrated smooth comparison by $2\sum_{i<j,\ i\sim j}p_i p_j\mathbb E S_{ij}$. Combining $\|z_0\|\le6\delta$ with (3) now gives

$$
 c-.94\ge .01 H+.0076\mathcal S-3V_c
 -360\delta(10\mathcal S+317 H)-20000\delta H . \tag{5}
$$

In particular $c\ge.94$. This already gives a sign certificate by convex minimization of a single matrix. To certify the sign with the separate seven-label maxima, their optimizing weights may disagree and we must pay that additional loss.

## 5. The local price dual

The left side of (1) follows by completing the square as in [207 §1](../../matrix30/blocks/README.md). For the right side first replace $F$ by $T$ inside the local maxima, which increases them weakly since $y\ge0$. Evaluate the outer objective at $x=p/c$, $t=b^\top x$, using the minimizing p of §3. Using $x_B$ in each quadratic gives in total

$$
 t^2+\frac1{35}\sum_B\{2(\mathbf1-tb_B)^\top x_B-x_B^\top T_{BB}x_B\}
 =2\mathbf1^\top x-x^\top C_\rho x=1/c .
$$

The half-gradient in cell $i\in B$ is
$h_{B,i}=\sum_{j\sim i}(\rho-\mathbf1_{j\in B})T_{ij}x_j$
by stationarity. The whole diagonal cancels, including any conditional variance. Optimizing each block separately adds at most $\|h_B\|^2/9$ by $T\succeq9I$. As $x_i<.07$, each row has ten contacts, and every label has total membership one,

$$
 U\le1/c+\frac{20\cdot.07^2}{9}\sum_{i<j,\ i\sim j} T_{ij}^2
 \le1/c+8\delta\mathcal S .
$$

Here $T_{ij}\le40\delta$ on contacts by §2, and $T_{ij}\le17\mathbb E S_{ij}$. Thus $1/U\ge c-8\delta\mathcal S$ since $c\le1$. Substituting (3) into (5), the coefficients of H and $\mathcal S$ remaining after this correction are at least

$$
 .01-(360\cdot317+20000)\delta-600000\delta^2>.003,\qquad
 .0076-(3\cdot3400+3600+8)\delta>.003.
$$

This proves (1). At $H=0$ all profiles are their aligned point masses. Then $F=10I$, the fixed cover certifies $.94$ exactly and strict convexity forces uniform actual weights. A trace-one average with varying positive traces $s$ and normalized shapes $Y$ in these balls reduces to this theorem by tilting the law by $s^2/\mathbb E s^2$ and multiplying price by $(\mathbb E s^2)^2$. Infinite second moment forces infinite price by the determinant floor, and equality otherwise forces constant trace.

## 6. Exact retention threshold

The argument extends to **any** fractional cover with edge memberships $a_{ij}=\sum_{B\supset\{i,j\}}a_B$ and exact label memberships one. Suppose every contact has $a_{ij}\ge\rho'>\theta$, with $\rho'\le\rho=18/35$ after truncation. Put

$$
 h=\frac{\rho'-\theta}{\rho-\theta}\in(0,1].
$$

Then (1) holds for this cover with $\rho'$ in $\mathcal S$ and input width $4\cdot10^{-9} h^2$. For covers **constant on contacts**, $\theta=67/150$ is the exact open lower endpoint of the sign property in a neighborhood. In particular this is a threshold for joint optimization of all the local prices, even when they can choose their own weights.

For sufficiency set $\delta=5\cdot10^{-8}h^2$. The root radius is below $.007h$ and

$$
 B\le\left(\frac{1.5+.007h}{1.5-.007h}\right)^2V
 \le (1+.02h)V .
$$

The new $S_{ij}$ is at most the old one and at least $.06h(V+I_z)$ since
$\rho'-\theta-(\theta/2-.14\rho')\cdot.02h\ge.06h$. In (2) the upper bound $17r$ is unchanged, and in the next two inequalities replace $17 S_{ij}$ by $17 S_{ij}/h$ and $10 S_{ij}$ by $10S_{ij}/h$. Thus in (3) the terms with $\mathcal S$ gain factors $1/h$ and $1/h^2$ respectively. The smooth comparison is unchanged. Use $C_{\rho'}$ in §3. In each block retain $T_{ii}$ and $(\rho'/a_{ij})T_{ij}$ on contacts. This only increases the local maxima. The same Frobenius deviation bound from $10I$ applies, and each half-gradient coefficient $\rho'-(\rho'/a_{ij})\mathbf1_{j\in B}$ has modulus at most one. The final dual correction is at most $8\delta\mathcal S/h$. Every new error coefficient is therefore no larger than the one in §5.

For necessity let the contact memberships all equal $s\in[0,\theta]$. Change the common squared radius to $a'=5/2-x$ with small $x>0$, keeping directions and weights uniform. The distinct noncontacts have zero excess and each contact has excess
$(1+a'/5)^2-(a'-1)^2=24a'x/25$
by the balanced formula of [17 §3](../../support/split/README.md). Using one shared uniform trial vector in all local maxima, then completing the scalar square as in 207, gives

$$
 \frac1U\le .14(a'-1)^2+\frac{4a'}{16}+\frac58 s\frac{24a'x}{25}
 = .94+1.5(s-\theta)x+(.14-.6s)x^2 .
$$

This is strictly below $.94$ for sufficiently small x, even at $s=\theta$ because $.14-.6\theta=-.128$. The actual law uses coefficient $s=1$ and its price rises. The obstruction concerns this certificate. Nonuniform membership can trade one contact against others and the necessity argument only constrains their average.

For a fixed cover with constant contact membership s the first directional derivative of $1/U$ at D on the sixteen-site problem is

$$
 2q\frac58\, \mathbb E_{\rm edge}
   \big[s\operatorname{tr}(A)_+ -\theta\operatorname{tr}A\big] ,
$$

where $\operatorname{tr}(A)_+$ sums the positive eigenvalues and A uses velocity inputs. Indeed the uniform trial vector as above bounds the reciprocal from above by the price with all excesses multiplied by their pair memberships. The lower bound from §5 differs at most quadratically from that price for perturbations of size t. The gradients are $O(t)$ and the optimizing mass change costs $O(t^2)$ by §3. The noncontact excess is $O(t^2)$ by diagonalizability at D, as in [17 §1](../../support/split/README.md). The calculation through the gradient estimate needs only positive definiteness near the base, valid for $0\le s\le1$ by continuity. The derivative follows by the root splitting formula of 17. In particular for $s>\theta$ it vanishes exactly on the thirty-dimensional compression kernel. The finite-width estimate also controls those invisible perturbations modulo conjugation.

## 7. Verification and scope

Run `bash verify.sh` from this directory with Python 3.10+ and Lean 4.36 with Mathlib on the module path. The rational reader checks the cover incidence, the numerical inequalities above, radial endpoint control and a family of exact fourth-power tests. Lean verifies the scalar implications listed in [Tangent.lean](Tangent.lean). The Clifford geometry, analytical estimates, expectations, and dual argument are written proofs using the cited earlier results. The certificate needs conditional pair averages as input. For finite profiles with n sites these cost up to $n^2$ four-root evaluations before solving for the 16 masses and evaluating 80 systems of size seven. The displayed error bounds are mathematical, without finite-precision claims for measuring unknown inputs.

This local sign theorem allows arbitrary dependence of displacement, orientation and splitting inside each draw. It still requires one common alignment and the specified support radius. No claim about remote supports or unrestricted minimizers follows from the sharp threshold for covers near D.
