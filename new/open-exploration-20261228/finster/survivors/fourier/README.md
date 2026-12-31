# 88 · Charging spectral splitting on all sixteen demicube directions

[Split hinge, 87](../interface/README.md) · [Earlier pencil method, 52](../../hinge/split/README.md) · [Cloud estimate, 54](../../hinge/orbit/README.md) · [Moving directions, 86](../tangent/README.md) · [Basis and transport, 16](../../support/codes/README.md)

**The result.** The positive hinge on the actual matrices permits a different proof near D. Its off-diagonal part pays the missing squared-split cost after averaging against one common population. Its diagonal part by itself loses linearly, even on actual iid examples. Keeping the true diagonal resolves this. The proof allows arbitrary probabilities and continuous distributions of splittings in every group. The allowed within-block splitting in trace-four units is $1/64$ on either block. This expands the splitting scale of 52 at fixed projected D, while 52 gives different freedom in the radii. Section 5 makes the new estimate a quantitative condition on **arbitrary** candidates, without assuming they are already on D.

## 1. The population inequality

Use 87's shape law, cost C and determinant convention. Write $\tau=\operatorname{tr}/4$, $R=\sqrt{5/2}$ and $u=1/64$. On the sixteen labels i of the even five-sign group let
$$
 X_i=I+2^{-1/2}\sum_{k=1}^5 i_k\Gamma_k.
$$
First take a random shape $X_i+E$ where E commutes with $X_i$, is traceless on each two-dimensional block, and has operator norm at most u. Label mass is $p_i$, the two split magnitudes are $p,q$ and $e^2=\tau E^2=(p^2+q^2)/2$. Define
$$
 z_i=16p_i-1,\quad v=\tfrac1{16}\sum_i z_i^2,\quad
 Q_*=\tfrac1{16}\sum_i E_i e^2 .
$$
Here $E_i$ is conditional expectation. Use zero splitting at a missing label. We prove
$$
 \boxed{16(L-.94)\ \ge\ 3v+2Q_* .} \tag{1}
$$
The only equality at the crossing is uniform unsplit D. Each conditional draw can use a different block basis. The two draws are independent, including when their labels coincide.

Call labels adjacent at Hamming distance two (ten neighbors) and far at distance four (five). Put $Z=X_i+E,\ W=X_j+F$. Keep the exact C within labels. On different labels keep $.14g_Zg_W$ and on adjacent ones add
$$
 .9H_*(Z,W)=.45\{\tau((ZW)^2)-g_Zg_W\}.
$$
This is a lower comparison by 87 since $\rho_Z\rho_W\ge.75$ and $a_r\le1.09$. Indeed each squared ratio is at least $(1+R-u)(R-1-u)/((1+R+u)(R-1+u))>.75$. The same lower bound works even if the signed hinge is negative. Within labels the roots are positive real by blockwise definiteness, so $C=.86\tau((ZW)^2)-.72(\tau ZW)^2$ exactly. At zero splitting this comparison gives $.315$ on every distinct-label pair and $10.315$ on the diagonal. Hence the constant part in (1) before the desired lower bound is $10v$.

## 2. The quadratic terms

Use $X=X_i,\ Y=X_j,\ f^2=\tau F^2$, and
$$
 D_i(E)=\tau(E^2(X-I)),\quad T_i(E)=7e^2-4D_i(E)=(R-1)^2p^2+(R+1)^2q^2 .
$$
Then $g_Z^2=2.25-T_i(E)+p^2q^2$. The quadratic term of $g_Zg_W$ is $-(T_i(E)+T_j(F))/2$. All linear terms vanish. In particular $YXY$ lies in the span of the identity and the five generators by anticommutation. E is orthogonal to that span, since every generator perpendicular to the axis interchanges the blocks.

The quadratic term of the product trace is
$$
 \tau(E Y E Y)+\tau(F X F X)+4\Re\tau(E F X Y).
$$
Within labels the last term is $4\tau(E F X^2)$ and $\tau ZW=3.5+\tau EF$. For uniform label weights in the **scaled** price $16L$, sum the partner contributions over a whole row and average the first label. Decompose the E law at each label into mean and centered fluctuation. All cross terms involving a centered fluctuation average to zero by conditional independence, including within the same label.

For the within-label price, the resulting mean quadratic is $13.02 e^2+10.32D_i(E)$ on a deterministic mean E. On a centered fluctuation the corresponding expression is $1.72(3.5e^2+2D_i(E))$ in expectation. This follows by expanding $X^2=3.5I+2(X-I)$. Distinct labels add $(-15\cdot.14+10\cdot.45)T_i(E)=2.4T_i(E)$ to both expressions. The adjacent trace terms add
$$
 .9\sum_{j\sim i}\{\tau(E Y E Y)+2\Re\tau(E F X Y)\},
$$
after averaging identical contributions from the two endpoints. The bilinear part is present only for the means. These formulas explain the need for a joint support calculation.

**Exact lower eigenvalue.** The resulting full quadratic average is at least $(156/25)Q_*$. This coefficient is sharp for this particular quadratic lower form. To see this, use at label i the signed generators $G_k=i_k\Gamma_k$ and the real basis
$$
 B_{ab}=\mathrm i(G_aG_b-G_aG_5+G_bG_5),\qquad 1\le a<b\le4 .
$$
These are the exterior products of the four independent differences perpendicular to the all-ones direction in the signed basis. They commute with X, have zero trace on each block, and span by independence and real dimension six. Even sign changes are implemented by common unitary conjugation, for example a two-sign flip by a product of the corresponding generators. Therefore in these coordinates the bilinear matrices depend only on the group difference. The squared norm matrix is $L_0=(\tau B_{ab}B_{cd})$.

Use the sixteen real orthogonal characters $\chi_S(i)=\prod_{k\in S} i_k$ for $|S|\le2$. Distinct characters here are orthogonal since subsets are identified only up to complement. A single mode has mean coordinates $\chi_S(i)b$. Thus calculate the mean block at the all-positive label using partner coordinates $\chi_S(j)b$ on the ten neighbors. Orthogonality kills all different modes. The fluctuation block has no bilinear term and is common to all labels.

The following are the generalized characteristic polynomials up to positive factors, z measured relative to $L_0$.

| Block | Polynomial |
|---|---|
| Fluctuation | $(625z^2-40900z+658884)^3$ |
| Empty subset | $(625z^2-51900z+1064484)^3$ |
| Singleton | $(625z^2-50100z+886068)^3$ |
| Two coordinates | $(25z-156)(25z-858)^2(25z-1182)^2(25z-1668)$ |

The [Pauli calculation](check.py) checks all 17 blocks, including the signs of the shifted coefficients. The spectra are real by symmetry and positive definite norm. The [second calculation](replay.py) uses real Clifford words with fivefold product $-I$ and two factors of the imaginary unit, checking all 357 upper-triangle entries of the [ledger](blocks.csv). For a shifted matrix $A+\sqrt2 B$ it verifies the rational PSD form with blocks $A,2B,2B,2A$, which is congruent to the direct sum of the matrix and its conjugate by sending $(x,y)$ to $(x+\sqrt2 y,x-\sqrt2 y)/\sqrt2$. Both procedures locate the same null modes. The two-coordinate modes are the weakest. Every coefficient direction can be scaled into the admissible split ball. This proves the stated sharpness for the quadratic form.

## 3. Error and arbitrary mass

All pair bounds here are multiples of $b=(e^2+f^2)/2$. Write $\delta=1.5-g_Z$. Since $0\le T_i\le14e^2$, $g_Z\ge1.49$ and $0\le\delta\le5e^2$. From $3\delta-\delta^2=T_i-p^2q^2$ it follows that $|1.5\delta-T_i/2|\le13u^2 e^2$. Thus the product determinant remainder has magnitude at most $52u^2 b$ including the product of the decrements.

The four cubic terms of the product trace cost at most $4(2.6)ub$ by trace Cauchy and the operator bound on one perturbation. The quartic costs $u^2 b$. Within a label the other price term has only the additional quartic $(\tau EF)^2\le u^2 b$ beyond the quadratic expansion. Therefore absolute error coefficients, summed over a row with b factored out, are at most
$$
 (9u+2u^2)+10(.45)(10.4u+u^2)
 +(10\cdot.31+5\cdot.14)52u^2
 \ \le\ 56u+249u^2<1 .
$$
The quadratic coefficients in absolute value are bounded by 40 on the diagonal, 23 adjacent and 2 far. Indeed the product trace costs at most $6(2.6)^2 b$, and within labels $\tau X^2=3.5$ in the other term. On adjacent pairs the determinant coefficient costs at most $.31\cdot14$ in addition to the trace term times $.45$. Thus a symmetric nonnegative majorant for the entire change has constant row sum at most $40+230+10+1=281$.

For clarity, restoring the weights multiplies every row entry by $(1+z_i)(1+z_j)$. If $q_i=E_i e^2$, then $q_i\le u^2$ and its normalized Euclidean norm is at most $u\sqrt{Q_*}$. Bound $|z_i+z_j+z_i z_j|$ by the sum of absolute terms. For the linear terms use Cauchy on $|z_i|q_i$ and the row-sum operator bound on $|z_i|q_j$, with the symmetric copies. For the product use $b\le u^2$. The total extra error on the scaled quantity is at most $281(2u\sqrt{v Q_*}+u^2v)$. It follows that
$$
 16(L-.94)\ge 10v+5.24Q_*-281(2u\sqrt{vQ_*}+u^2v)\ge3v+2Q_* .
$$
The final positive quadratic determinant is checked exactly. This proves (1).

## 4. An actual obstruction at every moment resolution

For each label take one split matrix with **both** split sizes equal to $t\in(0,1/64]$, arbitrary block eigenbases and uniform label masses. For example take $E=t\,\mathrm i\,G'_1G'_2$ with any orthonormal pair of Clifford vectors perpendicular to the label direction. This is a trace-one physical law after division by four. Equation (1) gives $L\ge.94+t^2/8$. Nevertheless every row of the moment-only bound (3) of 87, omitting $\Xi$, is strictly **below** $.94$ even at infinite resolution.

Indeed $g_Zg_W=2.25-7t^2+t^4$ for all pairs and $1-r=4Rt/(1.5+2Rt+t^2)\ge4t$. The denominator of w in 85 is at most seven, hence $a_r\ge1+.72t$. Relative to the unsplit hinge input, the change in $H_*$ is bounded above by $25t^2$, using the same trace estimates of §3 with u replaced by t and the exact determinant. The original clipped hinge averages $10/16$ on every row. Hence the limiting moment floor without $\Xi$ is at most
$$
 .315+\frac{.625+25t^2}{1+.72t}<.94 .
$$
Every finite coarsening is no larger. Even keeping **only** the true self price and determinant floors across different labels fails here. Direct expansion gives $C_{ii}-.14g_i^2=10+14t^2$, so the resulting floor is $.94-.105t^2+.14t^4$. The successful proof needs the off-diagonal charge together with the diagonal. The false saving is an obstruction to these separate lower estimates on real populations. It is unrelated to nonextendible abstract pair arrays.

## 5. A transport bound for arbitrary candidates

Couple any shape law to labeled comparison matrices Z of §1. Let $\xi=\|X_{\rm actual}-Z\|_{\rm op}$ and independently repeat the coupling in the second slot. For any such assignment
$$
 L_{\rm actual}\ge .94+(3v+2Q_*)/16-2E h(\xi). \tag{2}
$$
Here the cap represents discarding a pair at high transport cost. To verify it, use the lower comparison of §1 at the reference pair. It is at most 12 by §3, including all cubic and quartic errors. If either displacement exceeds $1/32$, one can charge 12 to that endpoint. Thus use
$$
 h(\xi)=\begin{cases}62\xi&\xi\le1/32,\\12&\xi>1/32.\end{cases}
$$
This also allows arbitrary outliers and couplings, with a correspondingly weaker exclusion.

When both displacements are at most $1/32$, eigenvalue perturbation gives squared ratios above $.75$ by replacing u with $u+1/32$ in §1. At a common label both actual matrices are within $.05$ of its unsplit X. Their product is within $.263$ of $X^2$. The two spectral disks about $(R\pm1)^2$ are disjoint and lie in the right half-plane. For any eigenvector of the product its projection on the opposite block has norm at most $.263/(4R-.263)<.05$ by the eigen-equation. Its quadratic form under the second matrix is therefore nonzero and of the corresponding sign. The product is self-adjoint for that Hermitian form, forcing its eigenvalue real and hence positive. The exact diagonal formula still applies. Along both interpolation segments norms are below 2.65, inverse norms below two and determinant roots below two by the eigenvalue bounds. Each determinant root has derivative at most eight per unit operator displacement by the trace derivative. The derivatives of $\tau((ZW)^2)$ and $(\tau ZW)^2$ in one variable cost at most $2(2.65)^3<38$. Thus the diagonal, adjacent and far comparison values change by at most 62 times the sum of displacements.

[Pauli log](check.log) · [exterior log](replay.log) · [formal controls](Bill.lean) · [axioms](lean.log).

## 6. Independently enclosed physical experiment

Use §4 with $t=1/100$ and, in the signed generators of §2,
$$
 E=\mathrm i(G_1-G_2)(G_3-G_4)/200.
$$
The two normalized differences are orthogonal and perpendicular to the label axis. Thus $E^2=10^{-4}I$, with block traces zero. Every row is a permutation by the common even sign action. Price the product of the uniform sixteen-point law with itself. One row contains each group difference once. The four product roots used in the calculation are those **before** dividing both matrices by four.

| Quantity | Rounded value |
|---|---:|
| Physical S | .01000350167847 |
| Physical T | .18060883058334 |
| Normalized L | .95515651288973 |
| Limiting moment floor without $\Xi$ | .93193784626588 |
| Self and determinant floor | .93998950140000 |

The [exact source](example.py) uses Pauli matrices, characteristic coefficients by the trace recurrence and squarefree decomposition over $\mathbb Q(\sqrt2)$. The [ledger](example.csv) gives coefficients in descending order as pairs $(a,b)$ for $a+b\sqrt2$, and disks with centers $(a+\mathrm i b)10^{-43}$, radius $10^{-38}$ and integer multiplicity. The five price columns and [row averages](example.log) use integer lower endpoints in units of $10^{-28}$ with open width three such units.

The [independent reader](disks.py) constructs spin matrices by bit flips and phases, evaluates each original determinant by all permutations and checks the polynomial coefficients by directed intervals. For the original quartic expanded about each center it checks $|c_m|r^m>\sum_{k\ne m}|c_k|r^k$. Rouché gives m roots inside, disjoint disks count four, and the triangle inequality encloses the moduli. It checks both separate estimates and all price brackets, including the averages. [Replay log](disks.log). No rounded root is used as a bound.
