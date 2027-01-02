# 168 · Two counts that have to be nearly integral at the same time

[Price and existence 142](../../closure23/phase/README.md) · [Stationarity 19](../../support/rank/README.md) · [Previous cap bound 42](../../triple/caps/README.md) · [False branch 62b](../../bridge/obstruction/README.md) · [Data](curves.csv)

Here is an obstruction for **all** spectra, including arbitrarily correlated marks, radii and angles. It uses the true independent kernel and the fact that a population optimal over weights must also be optimal against every bounded reweighting. We derive a cut inequality, with an explicit penalty for subtracting a varying determinant floor. Applied simultaneously to the whole law and to neighborhoods, it breaks the entire open false-contact branch of 62b. We quantify the price shortfall against which it must be compared. Report 42 already excludes the exact branch by a different argument. Our new obstruction measures departure from integral counts without assuming finite support, orbit homogeneity or even a five-dimensional realization. The unrestricted crossing remains open.

## 1. A test at the actual minimum

Use trace-four shapes $X$, with inertia at most $(2,2)$ and arbitrary Hermitian entries. Write $C(X,Y)=.215\sum r_i^2-.045(\sum r_i)^2$ for the four moduli of eigenvalues of $XY$ with multiplicity. The independent mean $c$ is $64(S+\kappa T)/(1+4\kappa)$ at $\kappa=7/172$ on physical $X/4$. Write $g_X=\sqrt{\det X}$. Then $C\ge .14 g_Xg_Y$ by AM–GM. Apply the following to any compactly supported probability $\mu$ minimizing over weights on its support. Any strict defeat with arbitrary integrable traces of mean one supplies such a law with $c<.94$, by [19](../../support/rank/README.md) or [142](../../closure23/phase/README.md). In particular minimization over weights of a finite counterexample suffices. The test applies also to a genuine minimizing Borel law.

On the support, $E_Y C(X,Y)=c$, and $C-c$ is PSD. Indeed varying by bounded densities of mean zero gives these two facts first on densities, then on points by continuity and using normalized neighborhoods. Let $0\le v_X\le\sqrt{.14}\,g_X$ be any measurable function. Set
$$
 V=E v,\qquad z_X=c-v_X V,\qquad F=C-v_Xv_Y,\qquad
 \theta=\min\{1,E[v_X(v_X-V)/z_X]\}.
$$
The row $z_X=E_Y F(X,Y)$ stays uniformly positive. Even the smallest possible row $c-.14g_X E g$ is continuous and strictly positive on the compact support by strict excess at every self product. Equal absolute eigenvalues at a site would contradict trace and inertia.

For **every** measurable cut A, using independent $X,Y$, put
$$
 t_A=E\,1_A(X) F(X,X)/z_X,\qquad
 H_A=E\,1_A(X)1_A(Y) F(X,Y)^2/(z_Xz_Y).
$$
Define $D(r)=\{r\}(1-\{r\})$ using fractional part. Then
$$
 \boxed{H_A\ \le\ t_A+\theta+\theta^2-D(t_A+\theta),\qquad
 D(t_A)\le t_A-H_A+2\theta.} \tag{1}
$$
One can use a different v on each application. In particular a constant floor costs no penalty. For the full determinant floor the uncapped penalty is exactly
$$
 \frac{.14 c}{2} E\frac{(g_X-g_Y)^2}{z_Xz_Y}
$$
by symmetrizing the difference quotient. This is a directly measured charge for spectral heterogeneity.

**Proof.** On real $L^2(\mu)$ let T have kernel $F(X,Y)/\sqrt{z_Xz_Y}$. It is a contraction by $2|ab|\le a^2+b^2$ applied after division of each argument by its square-root row, using $F\ge0$. It fixes $\sqrt z$. It dominates the rank-at-most-two operator with kernel $(c-v_Xv_Y)/\sqrt{z_Xz_Y}$ in quadratic form. That operator also fixes $\sqrt z$ and its remaining possible eigenvalue equals its trace minus one, $-E[v(v-V)/z]\le0$ by monotonicity of $v/(c-vV)$. Thus $1_A T 1_A$ has at most one negative eigenvalue $-s$, $0\le s\le\theta$, by the codimension-one bound and compression.

The operator is trace class with trace $t_A$ and squared Hilbert–Schmidt norm $H_A$. Indeed the continuous PSD kernel C on compact support has a continuous bounded Gram map into a separable Hilbert space by completing the span of its formal symbols. Multiply by $1_A/\sqrt z$. Integrating the squared coordinates and summing gives the diagonal trace by monotone convergence. Subtract the explicit rank-one term. This argument does not assign diagonal probability to any nonatomic site.

The positive eigenvalues are at most one and sum to $t_A+s$. Their squared sum is bounded by $J(t_A+s)$, $J(u)=\lfloor u\rfloor+\{u\}^2$, by concentrating two fractional entries into one and a boundary value. Pass from finite lists to infinite ones by continuity. Add $s^2$ and use monotonicity to obtain the first inequality. Since $D(r)-D(r+s)\le s(1-s)$ for $0\le s\le1$ by splitting at a wrap, the second follows. The packing bound on the eigenvalues is sharp with only their sum and cap specified.

**What the difference measures.** If $G_X$ are Gram vectors of C and $a_X=1_A(X)/z_X$, expansion gives
$$
 t_A-H_A=\tfrac12 E F(X,Y)
 \big[\|a_X G_X-a_Y G_Y\|^2-(a_Xv_X-a_Yv_Y)^2\big].
$$
This prices dispersion inside the cut and leakage across it with the *same* interactions. Dropping the subtraction gives a simpler upper estimate. For a constant v and the whole law, equality $t=H$ makes T an orthogonal projection. Its kernel is continuous, nonnegative, with unit rows. Each continuous function in its range is constant across every positive edge, by the zero integrated square difference. This applies to the kernel columns by idempotence and continuity. Thus components under positive edges have identical rows within each component and zero interactions across components. They are open by positive self entries and are finite in number by compactness. Each block is constant at inverse component mass and there are exactly t blocks. Hence C has positive rank t, and any minimizing law with this property compresses to t representatives. The matrix shapes within a block need not be identified by the row alone.

**Adversarial check.** Equal weights on two balanced star shapes with squared radius two and cosine $.999$ minimize over those weights. Their diagonal price is $8.14$, their mutual price $.14+(1+2(.999))^2-1$. The Gram is positive definite. Taking v equal to $\sqrt{.14}$ at one and zero at the other makes the residual indefinite and $H>t$. Omitting the variable-floor correction would fail on a real iid law.

**Direct lower bound on the price.** With a constant lower floor $b=v^2$ use
$$
 P=E 1_A(X)(C(X,X)-b),\qquad Q=E 1_A(X)1_A(Y)(C(X,Y)-b)^2.
$$
If $\mu(A)>0$, both are positive by continuity and strict self excess (use a support point of the restricted measure). For $r=Q/P^2$, let $t_r\ge1$ solve $J(t_r)/t_r^2=r$. Then
$$
 \boxed{c\ge b+P/t_r\ge b+Q/P.}
$$
Indeed (1) gives $r\le J(t_A)/t_A^2\le1$, where $t_A=P/(c-b)$. The function $J(t)/t^2$ is one up to one and then strictly decreases to zero, with derivative $2\lfloor t\rfloor(\{t\}-1)/t^3$ between integers. Hence $t_A\le t_r$. The second bound is strict unless $1/r$ is integral, since $J(t)\le t$ with equality only at integers. The inverse uses just one quadratic on $[\lfloor1/r\rfloor,\lfloor1/r\rfloor+1]$. W and D saturate for their respective determinant floors on the whole law. With $b=0$ these same laws have one eigenvalue one and many strictly fractional eigenvalues in the normalized operator, so one must choose the floor with care.

## 2. The sharp two-count penalty

At the lower crossing put $0\le l\le1/5$. The formal minimizing rows of [62b](../../bridge/obstruction/README.md) have squared radius $a=2/(1-l)$, cosine $1,-w,l$ with $w=(1+l)/(1+5l)$, and masses $p,h,1-p-h$ respectively, determined by moments $0,1/5,0$ of degrees one through three. Define
$$
 n=\frac1p=\frac{10(1-l)(1+3l)}{1-5l^2},\qquad
 k=\frac hp=\frac{(1-l)(1+5l)^3}{(1+2l+5l^2)(1-5l^2)}.
$$
The formal price is $.14(a-1)^2+4ap$. Its saving below $.94$ is
$$
 B(l)=\frac{6(1-2l)}{5(1-l)^2(1+3l)}l(1/5-l).
$$
For any genuine stationary law as in §1, take any measurable cuts $A_U$ indexed by an independent anchor U, with measurable incidence. For instance take the normalized centered trace cosine with U below $-1/3$. Use t,H for the whole-law values. Then
$$
\begin{aligned}
 &|t-n|+t-H+E_U[|t_{A_U}-k|+t_{A_U}-H_{A_U}]+4\theta\\
 &\quad\ge D(n)+D(k)\ \ge\ C_* l(1/5-l)\ \ge\ 2.7\,B(l).
\end{aligned} \tag{2}
$$
Here $C_*=3.243931\ldots$ is **sharp for the middle scalar comparison**. With $l_0=(\sqrt{205}-10)/35$ it is exactly $D(k(l_0))/(l_0(1/5-l_0))$. There is no claim of sharpness on the class of physical measures. The left side uses at most three independent draws after row normalization. Equivalently one may fix the anchor, including a single worst cut, since the inequality holds separately before averaging.

Indeed D is 1-Lipschitz. Apply (1) twice. For the last step use $1-2l\le(1-l)^2(1+3l)$. For sharpness, subdivide only at integer crossings of n and k. Both functions are strictly increasing. For $u=n,k$,
$$
 2(u')^2\pm u''>4.
$$
These six rational signs follow by substituting $l=x/(5(1+x))$ and clearing denominators. The numerator and denominator have nonnegative coefficients with strictly positive constant and leading entries (including the limit at infinity with equal degrees). Consequently $D(n)+D(k)-C_* l(1/5-l)$ has strictly negative second derivative on each open piece, since $C_*<4$. At both endpoints it vanishes. At all interior breakpoints the quotient by $l(1/5-l)$ is greater than four except at $n=13$, where it lies in $(3.243931,3.243932)$. The [checker](test.py) proves the sign and endpoint claims with polynomial arithmetic and 96 rational bisections for each of eight monotone equations. It evaluates the other function at both endpoints of each enclosing interval. The floor is the same throughout, so multiplying the positive enclosing factors and dividing by the separately bounded positive denominator certifies each comparison. [Log](test.log).

For the exact false rows in the star the full determinant floor is constant and the residual equals $4a$ on the self class and zero elsewhere. The normalized T would be n on that class, zero elsewhere. Self cosine means the same point, so every cut has $t_A=H_A=n\mu(A)$. Every far cut has mass h. Hence the left side of (2) would vanish. Neither the nonintegral n problem nor its five exceptional interior integer shells survive the simultaneous test. W and D instead give $(n,k)=(10,1),(16,5)$ with zero penalty, and the full cap price is $.94$ in both cases. No triple probabilities are inferred from an isolated pair prescription in this argument. We derive their required values assuming an iid realization.

For a concrete tolerance statement suppose $|t-n|$, $|t-H|$, $E|t_{A_U}-k|$, $E|t_{A_U}-H_{A_U}|$, $\theta$ are each at most $\epsilon$. Necessarily $\epsilon\ge C_*l(1/5-l)/8$. This exclusion holds without assumptions on orientation, splitting or support size. Both the common determinant and changing marks are permitted. In particular, a low-price search must accommodate joint dispersion or a change in the weighted counts or determinant penalty. **No inequality here forces a putative saving to have smaller dispersion than (2) allows.** That missing direction prevents a conclusion about the unrestricted sign.

## 3. Replay and scope

From this directory with assertions enabled, SymPy and Lean 4.36.0 with Mathlib on its search path, run

~~~sh
set -eu
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for name in test audit; do
  python3 -B "$name.py" > "$tmp/$name"
  cmp "$name.log" "$tmp/$name"
done
lean -j1 Count.lean > "$tmp/lean"
cmp lean.log "$tmp/lean"
~~~

[Independent controls](audit.py) derive p,h from the moment equations and independently check all 1,001 rational plotting rows, the endpoints and the two-site sign control. Pass --write to regenerate [curves.csv](curves.csv). Those sampled rows are illustrative. The continuous inequality uses the sign and isolation certificate. [Lean](Count.lean) checks the scalar concentration, wrap, comparison and square identities only. Operator theory, compactness, the passage to measures and the cut argument are written proofs. For an N-site population with supplied prices, all whole-law numbers use $O(N^2)$ arithmetic operations and all N rooted cuts $O(N^3)$ by direct summation. There is no eigensolver in the scalar rejection step. Checking the hypotheses or obtaining prices is separate. The determinant floor, sampling, operator representation and actual eigenvalue readings are supplied. Neither a binary judgment nor the acquisition of a source token alone measures this price.
