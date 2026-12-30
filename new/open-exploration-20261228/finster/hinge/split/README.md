# 52 · A pencil hinge for all spectra and a uniform split band on the demicube

[Prior crossing test, 47](../../cross/wide/README.md) · [Comparison rows](../../cross/wide/Modes.obl) · [Balanced rays, 10](../../structure/probes/README.md) · [Contact compression, 17](../../support/split/README.md) · [Pairing, 25](../../joint/tube/README.md) · [Pauli proof](check.py) · [Independent exterior proof](replay.py) · [Ledger](walsh.csv) · [Scalar Lean controls](Split.lean)

## 1. The missed payment

Use the [trace normalization](../../support/mixed/README.md) at $\kappa=7/172$. Work with iid samples from one probability $\mu$ of trace-four shapes X. For the physical operators $X/4$ write $L=64(S+\kappa T)/(1+4\kappa)=\mathbb E C$, $C=.86Q-.72M^2$, where Q and M are the mean square and mean of the four product root moduli of XY. Write $\tau=\operatorname{tr}/4$ and $g_X=\sqrt{\det X}$. For physical mean-trace-one laws normalize the positive part by weighting by squared trace, then multiply the bound for L by the square of the total weight and discard nonnegative contributions from other pairs. At finite price the weight is finite, and it is at least one, with equality only for trace one.

First take the [Report 47 fixture](../../cross/wide/README.md#6-a-sharp-limitation-on-the-actual-sixteen-rows). The sixteen labels are the even sign patterns in five coordinates. Write $U_i=\Gamma(i/\sqrt5)$, where $\Gamma$ is the Clifford map. Here i is a **label**. Set $a=r^2$, $x=.8-2/a$, $d\nu=a\,d\mu/A$ with $A=\mathbb E_\mu a$. Use uniform labels under $\nu$ and mark $x=\rho i_1$, $0<\rho\le1/40$. Then $A=5/2$. Shapes are $I+rU_i$.

On a pair of labels of cosine m, the hinge excess over $.14(a-1)(a'-1)$ divided by $aa'$ is
$$
 [m^2+m\sqrt{(.8-x)(.8-y)}-.2-(x+y)/2]_+.
$$
On adjacent labels (two signs differ) $m=.2$. The excess is zero unless both x and y equal $-\rho$, by arithmetic-geometric mean. Those 48 ordered low-low contacts each pay $1.2\rho$. With four signs differing the hinge vanishes, and equal labels contribute $.1$ to its average. Thus
$$
 \boxed{(L-.94)/A^2=9\rho/40.}
$$
The cubic ratio $16/875$ still exceeds $1/1300$. No favorable sign for the cubic residual is needed.

## 2. A nonperturbative pair inequality

This part permits **any** admissible X and Y. For invertible Y denote its smallest positive and smallest absolute negative eigenvalues by $\alpha,\gamma$. For either sign and any $t\ge0$, let
$$
 \lambda_1\ge\lambda_2\ge\lambda_3\ge\lambda_4
 \quad\text{be the eigenvalues of}\quad T=\pm X-tY^{-1}.
$$
Then
$$
 \boxed{ C\ge .14g_Xg_Y+\tfrac12\alpha\gamma(\lambda_2)_+
             [(\lambda_3)_++(\lambda_4)_+]. } \tag{1}
$$
Use both orders and all such t. **Also allow the negative of the entire pencil T**, recomputing the four ordered eigenvalues. This follows from the same proof with both X and Y negated. Their product and $\alpha\gamma$ are unchanged, and the argument uses only inertia, never the trace sign. At a singular denominator one may use zero extra term or take a limsup of valid charges along invertible approximations. This follows by continuity of the price and determinant floor, even at defective products.

**Sharpness, including the lower clipping hinge.** On balanced shapes in a common Clifford star, put $w=a-1,w'=a'-1,H=\tau(XY)$ and $t=|H|$. For $w'>0$ take the sign of H on X (either sign at zero). The two eigenvalues of T, each doubled, have product $(H^2-ww')/w'$ by the Clifford relations. If this is positive choose the overall pencil sign making both positive. Since $\alpha\gamma=w'$, (1) now pays exactly $(H^2-ww')_+$. For a nonpositive product it pays zero. This is precisely the excess in the common-star two-block formula. At $w'=0$ use balanced approximations $a'\downarrow1$ at that orientation for the sharp limit.

The extra sign matters in a fixed order. For $X=I+3U/2,\ Y=I-2U$ with a balanced involution U, $H=-2$, and $T=-X-2Y^{-1}=-I/3-U/6$ is negative definite. Its one-sided charge vanishes. The negated pencil pays $3(1/2)(1/6)=1/4$, exactly the missing cost. The split-cloud proof in §§3–6 only uses the positive pencil on adjacent labels and is unchanged.

**Proof.** Any pairing of the moduli as $u\pm h,v\pm k$ gives
$$
 C-.14g_Xg_Y-\tfrac12(h^2+k^2)
 =.14\big[(u^2-h^2+v^2-k^2)/2-g_Xg_Y\big]+.18(u-v)^2\ge0.
$$
This uses only the product of the four roots. It suffices to consider $\lambda_3>0$. On the top three-dimensional space let $T_3>0$ be the restriction, and B the compression of $Y^{-1}$. The largest positive and absolute negative eigenvalues $b,c$ of $T_3^{-1/2}BT_3^{-1/2}$ exist by inertia. Their product satisfies
$$
 bc\le 1/(\alpha\gamma\lambda_2\lambda_3).
$$
Indeed the exterior square has an eigenvalue $-bc$. The exterior square of B is bounded below by $-1/(\alpha\gamma)$ by eigenvalue interlacing. Congruence by $\Lambda^2 T_3^{-1/2}$ costs its squared norm $1/(\lambda_2\lambda_3)$.

The pencil $\pm X-sY^{-1}$ has at least three positive directions on $(t-1/c,t+1/b)$. This open interval excludes 0 by inertia and has positive center point t. At both 0 and large positive s there are at most two positive directions. Thus there are positive or zero roots on either side, separated by at least $1/b+1/c\ge2\sqrt{\alpha\gamma\lambda_2\lambda_3}$. Pencil roots are the eigenvalues of $\pm XY$. Pair these two moduli to obtain (1) if $\lambda_4\le0$.

If $\lambda_4>0$, the whole pencil is positive definite at t. The reciprocal shifts are the eigenvalues of $T^{-1/2}Y^{-1}T^{-1/2}$, two positive and two negative. All four roots are nonnegative by inertia at zero. Pair the outer two, then the inner two. Write u and v for the products of the absolute shifts from t in these two pairs. Interlacing the three-space test (or using its interval) yields $u\ge a_0=\alpha\gamma\lambda_2\lambda_3$. Also $uv=P_0=\det Y\det T\ge a_0 b_0$ where $b_0=\alpha\gamma\lambda_2\lambda_4$. Each squared separation is at least four times its shift product. Consequently the additional cost is at least
$$
 \tfrac12\min_{s\ge a_0}(s+P_0/s)\ \ge\ (a_0+b_0)/2 ,
$$
since $b_0\le a_0$. This proves (1), including repeated roots. There is no restriction to simple spectrum or real roots of the entire product in the three-dimensional case.

## 3. A quantitative theorem for split clouds and arbitrary orientations

Label the sixteen directions as above in one common unitary orientation. Fix **any** coupling of the actual X to a label i and reference shape
$$
 Z=I+r U_i+E,\quad |x|=|.8-2/r^2|\le.03,\quad
 [E,U_i]=0,\quad \tau E=\tau(E U_i)=0,\quad e=\|E\|_{\rm op}\le10^{-4}.
$$
E is Hermitian. Its eigenvectors inside each two-dimensional group are arbitrary. Put $\xi=\min(1,\|X-Z\|_{\rm op})$. Thus even a shape outside the band or with entirely different orientation can be included. All moments on this coupling use $a=r^2$ of the reference and $\nu$ as in §1. Let $p_i=\nu(i)$, $D=\sum_i(p_i-1/16)^2$, $V=\mathbb E_\nu x^2$, $H=\mathbb E_\nu e^2$ and
$$
 R=\mathbb E_{\nu^2}\mathbf1_{i\sim j}|x+y|.
$$
Here and below, independently draw the **entire coupled point** twice. We prove
$$
 \boxed{\frac{L-.94}{A^2}\ \ge\ D/2+V+H+R/100-16\mathbb E_\nu \xi.} \tag{2}
$$
With $\xi=0$ this proves the crossing for arbitrary label weights and arbitrary joint clouds on those projected directions throughout $200/83\le r^2\le200/77$, including the entire interval of Report 47. Equality at $.94$ requires and is attained by uniform D. This is a new split result. For the balanced restriction [Report 10](../../structure/probes/README.md) already handles all radii on a larger family of rays. With $\xi>0$ the right side is an explicit sufficient test. It can be optimized over couplings and over the common orientation. It is not universally nonnegative.

## 4. Pointwise ledger

Abbreviate $w=a-1$, $s=\xi+\xi'$, $h=e^2+(e')^2$, $v=x^2+y^2$, and
$$
 J_*=(C(X,Y)-.14ww')/(aa').
$$
On adjacent labels define $r_0=\sqrt{5/2}$,
$$
 P=\tfrac12 I-\tfrac14r_0(U_i-U_j),\quad
 J=\tfrac{r_0}{2\sqrt{3/2}}(U_i+U_j),\quad
 n=\|P(E+JE'J)P\|_{\rm op}.
$$
The first matrix is an orthogonal projector of rank two, the second a Hermitian unitary. We claim
$$
 J_*\ge -4h-8s-.4v+
 \begin{cases}
 1.6-x-y & i=j,\\
 -.268(x+y)+.21|x+y|+.078n & i\sim j,\\
 0 & \text{otherwise}.
 \end{cases}\tag{3}
$$

### Scalar bounds

For $s\ge1/4$ nonnegativity suffices, since $.14ww'/(aa')\le.14$, $n\le.0002$ and the largest branch is at most 1.66. Otherwise the actual shapes have two positive and two negative eigenvalues, all absolute values between $.299$ and $2.88$. For any such shape write its positive and absolute negative groups as $\alpha_1\ge\alpha_2$, $\gamma_1\ge\gamma_2$, and define $d=(\alpha_1\gamma_1+\alpha_2\gamma_2)/2$, $\delta=(\alpha_1\gamma_1-\alpha_2\gamma_2)/2$. Then
$$
 C\ge\max\big\{.14g_Xg_Y,\ \tau(XY)^2-.86(d_Xd_Y+\delta_X\delta_Y)\big\}.
$$
The first is AM–GM. The second follows from [Report 25 §2](../../joint/tube/README.md) using $2M^2-Q\le d_Xd_Y+\delta_X\delta_Y$ and $M\ge|\tau(XY)|$.

Each reference has $1.55<r<1.62$, $2.4<a<2.6$. The splits of Z have sizes at most e, so $0\le w-g_Z\le5e^2$ by expansion and $(r+1)/(r-1)+(r-1)/(r+1)<5$. Also $d_Z\le w+e^2$, $\delta_Z\le 3.24e$. Write $H_0=1+rr' m$. On the common star $\tau(E U_j)=0$ for all j. Indeed in the trace-orthogonal basis of five vectors and ten bivectors, the vector part of a traceless block split commutes with $U_i$ and is orthogonal to $U_i$, hence zero. Here the two commutators have separate grades. Thus $|\tau(ZZ')-H_0|\le ee'$.

Passing to the actual shapes changes each d and $\delta$ by at most $4\xi$ by Weyl's inequality and the two products. Also $d+\delta=\alpha_1\gamma_1\le (2.62+.2501)(.62+.2501)<2.5$. The change of g is at most $10\xi$ by differentiating the geometric product on the segment between the two ordered spectra. Throughout that segment $g\le 1.87^2-1<2.5$, by the group means, and the derivative sum is at most $2.5(1/2.299+1/.299)<10$. Finally $|\tau(XY)-\tau(ZZ')|\le2.88s$. These bounds give
$$
 J_*\ge -.2h-.61s,\qquad
 J_*\ge m^2+m\sqrt{(.8-x)(.8-y)}-.2-(x+y)/2-2h-6s . \tag{4}
$$
Indeed the scalar losses before division by $aa'$ in the second inequality are at most $[3.6+.86(1.6+10^{-8}+2\cdot1.62^2)]h+[2\cdot3.601\cdot2.88+.86\cdot10]s$.

The square root differs downwards from $.8-(x+y)/2$ by at most $(x-y)^2/(8\cdot.77)$. This proves (3) at equal labels and (4) already handles the distant pairs. On adjacent labels (4) gives
$$
 J_*\ge .3|x+y|-.3(x+y)-.04(x-y)^2-2h-6s. \tag{5}
$$
This implies (3) when $s\ge.01$, because the unused $2s$ alone pays for $.078 n$.

### Matrix hinge on the remaining adjacent pairs

Use $s\le.01$. In (1) take the positive sign and $t=w'$. First use references. Set $B=I+r'U_j$ and $\Delta=Z-t(Z')^{-1}-4(I-P)$. The first-order expansion in $E'$ gives
$$
 \Delta=(r-r_0)U_i-(r'-r_0)U_j +E+tB^{-1}E'B^{-1}+\mathcal R,\qquad
 \|\mathcal R\|_{\rm op}\le8.5(e')^2 .
$$
Indeed the inverse tail coefficient is at most $(r'+1)/[(r'-1)(r'-1-e')]$. The two coefficients on the split blocks in the linear term are $(r'-1)/(r'+1)$ and its reciprocal. Hence
$$
 \|\Delta\|_{\rm op}\le 1.06(|x|+|y|)+e+4.7e'<.07 ,
$$
using $|dr/dx|\le1.06$. Replacing those two coefficients by their values at $r_0$ costs at most $7.1 |y|e'$ by differentiation. After compression the resulting linear term is $PJE'JP$, since $P(r_0 U_j-I)=\sqrt{3/2}\,PJ$. The radial term compresses to $-(r+r'-2r_0)P/r_0$ by the Clifford relations. The largest eigenvalue of $P(E+JE'J)P$ on P equals n because its trace vanishes. Taylor's theorem gives $r/r_0\le1+.625x+.66x^2$.

Let b be the largest eigenvalue of $P\Delta P$ on P. Restrict to its corresponding line and the two high directions. The minimum there is at least $b-\|\Delta\|_{\rm op}^2/3.8$ by the Schur complement, since the high block exceeds 3.93 and $|b|<.07$. Therefore the third eigenvalue of the reference pencil is at least
$$
 n-.625(x+y)-4v-28h .
$$
Explicitly, $7.1|y|e'\le2y^2+(7.1^2/8)(e')^2$ and
$\|\Delta\|_{\rm op}^2\le4(1.06)^2v+2(1+4.7^2)h$.

Returning to X,Y costs at most $5.6s$ in eigenvalues by the resolvent identity. The second eigenvalue still exceeds 3.87, giving $\alpha\gamma\lambda_2/(2aa')>.39$ since the smaller group magnitudes exceed $2.5399,.5399$ respectively. Combining (1) with the first estimate of (4) yields
$$
 J_*\ge .39[n-.625(x+y)-4v-28h-5.6s]-.2h-.61s .
$$
Taking one fifth of this estimate and four fifths of (5) proves (3). The raw coefficient on $x+y$ is $-.28875$, so changing it to $-.268$ uses only $.02075$ of the available $.24$ absolute-value coefficient.

## 5. Contact coercivity on split directions

For a deterministic assignment of one admissible block direction $E_i$ per label, with arbitrary magnitudes, there is an **unweighted** inequality
$$
 \sum_{i\sim j} n(E_i,E_j)^2\ \ge\ \tfrac45\sum_i\tau(E_i^2). \tag{6}
$$
The sum is directed. Reversal sends P to $I-P=JPJ$. Hence n is symmetric on reversing the directed contact. Each compressed split is traceless by vector–bivector orthogonality, even after conjugation by J. In particular the squared norm on the left is the quadratic form
$\tfrac12\operatorname{tr}[(P(E_i+JE_jJ)P)^2]$.

Here is a proof with an exact finite certificate. A flip of two coordinates in $\mathbb R^5$ is implemented by conjugation by the product of the corresponding Clifford generators. Thus the even-sign group acts by conjugation, without ambiguity from central phases. Transport each label's split back by its own sign flip to the all-positive label. At that label the six real coordinates in the basis
$$
 B_{ab}=\mathrm i\big(\Gamma(u_a)\Gamma(u_b)-I\big),\qquad
 u_a=e_a-e_5,\qquad 1\le a<b\le4
$$
are free. Indeed the $u_a$ span the tangent four-space, so their exterior products are a basis of the bivectors commuting with the radial vector. This space has dimension six, as do the two traceless Hermitian blocks. Let M denote its Gram matrix for $\tau(H^2)$.

Transform the six sequences by the real Walsh characters $\chi(i)=\prod_{k\in K}i_k$, $|K|\le2$. They are the sixteen distinct characters since $K$ and its complement give the same function. For the edge from i to $is$ the partner's transformed split is acted on by the sign flip s and acquires factor $\chi(s)$. Orthogonality in the starting label i now expresses the left of (6) as sixteen times the sum of forms on the average-normalized Fourier coefficients. Each form is
$$
 M_\chi(H)=\sum_{s:\ \sum s_k=1}
 \tfrac12\operatorname{tr}\left[\big(P_s(H+\chi(s)J_s H_s J_s)P_s\big)^2\right].
$$
Here $H_s$ is H flipped by s, $P_s=(I-\Gamma((1-s)/2)/\sqrt2)/2$ and $J_s=\Gamma(1+s)/\sqrt{12}$, the contact matrices out of the all-positive label. Parseval gives the same factor sixteen on the right with form M.

* [check.py](check.py) constructs $11520(M_\chi-.8M)$ over $\mathbb Z[\sqrt2]$ and verifies all 96 positive leading minors by exact integer comparison. The [ledger](walsh.csv) stores $a,b$ in columns rational and rho for $a+b\sqrt2$. In the Pauli matrices the real and imaginary arrays are integral. The basis entries have each component at most 33, and those of the numerator $12H+\chi(s)\Gamma(1+s)H_s\Gamma(1+s)$ for one basis element are bounded by $12\cdot33+8^2\cdot6^2\cdot33<10^5$. Even four-factor traces with two additional factors of $\Gamma((1-s)/2)$ fit in signed 64 bits by $4\cdot8^3\cdot 2^2\cdot10^{10}$. Determinants use unbounded integers. Sylvester's criterion proves (6).
* [replay.py](replay.py) starts from real exterior products instead. Write $H=\mathrm i\sum_{a<b}Z_{ab}\Gamma_a\Gamma_b$ with Z skew. For $P=(I-\Gamma(z))/2$ and unit z, expanding the Clifford products gives
$$
 \tfrac12\operatorname{tr}[(PHP)^2]=\sum_{a<b}Z_{ab}^2-|Zz|^2
 -\sum_{a<b,c<d,h}\epsilon_{abcdh}Z_{ab}Z_{cd}z_h .
$$
Indeed the first two terms come from retaining the tangent bivector, since conjugation by $\Gamma(z)$ acts by $2zz^\top-I$. The last term comes from the four-vector part of $H^2$, using $\Gamma_1\cdots\Gamma_5=-I$. Substituting this formula, interpolating determinants of the resulting affine matrices in the radical at integers zero through six, and evaluating at $\sqrt2$ recovers the entire ledger. The [characteristic polynomials](replay.log) for $M^{-1}M_\chi$ even give the sharp constant $(28-8\sqrt{10})/3>.9$ from the trivial character. We use only $4/5$ below.

## 6. Independent clouds, label imbalance and the radial bill

Write $N=\mathbb E_{\nu^2}\mathbf1_{i\sim j}n$, $\delta_i=p_i-1/16$. Choose independently one conditional point at each label, putting zero splits at missing labels. There are no loops in the adjacency graph. Apply (6) to $p_i E_i$ before averaging. The difference between the desired weighted sum of squares and this left side is exactly
$$
 \sum_{i\sim j}\left[p_i p_j n(E_i,E_j)^2-n(p_iE_i,p_jE_j)^2\right]
 =2\sum_{i\sim j}p_i(p_j-p_i)n(E_i,0)^2.
$$
The bilinear terms cancel. In each row $\sum_{j\sim i}|p_j-p_i|\le(10+\sqrt{10})\sqrt D$. Since $\tau(E_i^2)\ge e_i^2/2$, $p_i\ge1/16-\sqrt D$ and $n(E_i,0)\le e_i$, averaging gives
$$
 \mathbb E_{\nu^2}\mathbf1_{i\sim j}n^2
 \ge (.025-27\sqrt D)H .
$$
Use $n\le.0002$ and $\sqrt H\le.0001$. The split contribution in (3) after averaging therefore satisfies
$$
 .078N-8H\ \ge\ 1.75H-1.053\sqrt{DH}\ \ge\ H-.37D. \tag{7}
$$

Write $m_x=\mathbb E_\nu x$. Because $1/A=.4-m_x/2$,
$$
 (L-.94)/A^2=\mathbb E_{\nu^2}J_*-.1+.46m_x-.2m_x^2 .
$$
Let G be the adjacency matrix. Direct counting gives $G^2=4I+6\mathbf1\mathbf1^\top$ and $G\mathbf1=10\mathbf1$. Thus the restriction to centered vectors has norm two. Put $u_i=p_i\mathbb E_\nu[x\mid i]$, $q_i=p_i\mathbb E_\nu[x^2\mid i]$, zero on missing labels. If $p_*=\max_i p_i$ then $|u|\le\sqrt{p_* V}$ and $|q|\le.03\sqrt{p_* V}$. The linear terms from (3) after adding $.46m_x$ reduce to
$$
 -u^\top(2I+.536G)\delta\ge-3.072\sqrt{p_* D V}.
$$
Also the constant term is $1.6D$, and $-.2m_x^2-.8V\ge-V$. By (7), apart from $H+.01R-16\mathbb E_\nu\xi$, it remains to lower bound
$$
 1.23D-V-3.072\sqrt{p_* D V}+.2R.
$$
When $p_*>1/4$ we have $\sqrt D>3/16$ and $\sqrt V\le.03\le.16\sqrt D$. Dropping R leaves at least $.5D+V$.

For $p_*\le1/4$, use the whole adjacent row. Since $|x+y|\le.06$,
$$
 .03R\ \ge\ q^\top Gp+u^\top Gu
 \ \ge\ q^\top(G-2I)p\ \ge\ .5V-.12\sqrt{p_* D V}.
$$
The middle step uses $u_i^2\le p_i q_i$. Thus the remaining contribution is at least
$1.23D+\tfrac73 V-1.936\sqrt{D V}\ge .5D+V$. This proves (2). Given the ordered labels, each endpoint is drawn independently from its own conditional distribution. A shared mark that correlates the endpoints does not justify this averaging.

### Scope and reproduction

The width in (2) refers to **commuting block splits at the projected directions**. The error $\xi$ allows arbitrary violations at a quantified price. This does not settle unrestricted optimality. The remaining issue for this test is to replace a possibly large first-order displacement debit by a payment from the actual pencils when the planes move, or to find a cheaper law. Equation (1) itself has no proximity or label condition.

From this directory run the following with NumPy, SymPy and Lean 4.36 with Mathlib on the search path.

~~~sh
python3 -B check.py
python3 -B replay.py
lean -j1 Split.lean
~~~

The two Python paths independently verify the contact matrix inequality, with additional rational checks on the scalar estimates. The Lean file checks ten scalar implications and identities, with dependencies printed in [lean.log](lean.log). The pencil, compression and probabilistic arguments are mathematical proofs in the text. No floating-point root estimate enters the certificate.
