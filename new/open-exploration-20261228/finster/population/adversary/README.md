# 92 · The full joint price from repeated squaring

[Compact sign, 72](../../consistency/charge/README.md) · [Joint angular test, 82](../../survivors/union/README.md) · [Adaptive support, 83](../../survivors/adaptive/README.md) · [Conditional hinge, 87](../../survivors/interface/README.md) · [Split experiment, 88](../../survivors/fourier/README.md)

**Theorem.** There is an explicit sequence of joint interaction payments using only real characteristic coefficients of the actual product, comparisons and nonnegative powers. At depth m the raw estimate has absolute log-price error at most $34/4^m$ uniformly over **all** four-root multisets with positive price. The order is sharp even on an admissible one-atom iid population. Taking successive lower improvements gives an exact nonnegative remainder series for 87, with relative tail below $68/4^m$ for $m\ge3$. The resulting finite optimization in §4 tests all strict improvements with an explicit saving budget. It has not been globally minimized. There is no unrestricted sign conclusion here.

## 1. Four coefficients, one joint calculation

For the two trace-four shape draws of 82, put $Z=XY$. For $r_j=|\lambda_j(Z)|$ in decreasing order define
$$
 C(r)=.215\sum r_j^2-.045(\sum r_j)^2
     =.035\sum r_j^2+.045\sum_{i<j}(r_i-r_j)^2.
$$
Use algebraic multiplicity throughout. No diagonalizability assumption is made. The coefficients of $\det(zI-Z)$ are real by adjunction and the identity of the characteristic polynomials of XY and YX. In fact the estimates below also apply to complex coefficients.

Set $N=2^m$. From the monic polynomial with descending coefficients $(1,a,b,c,d)$ iterate the Graeffe step
$$
 (1,2b-a^2,b^2+2d-2ac,2bd-c^2,d^2)
$$
m times. This is the product of the polynomial at z and $-z$ written in $z^2$, so the resulting coefficients $c_j$ describe exactly the roots $\lambda_i^N$. Equivalently $c_j=(-1)^j\operatorname{tr}((\bigwedge^j Z)^N)$.

Let k be the last nonzero coefficient index, equal to the number of positive moduli. Over $0,\ldots,k$ take the **least log-concave majorant** $\Gamma_j$ of $|c_j|$, ignoring zeros in forming the upper hull in log coordinates. Both endpoints are retained. Define
$$
 b_j=(\Gamma_j/\Gamma_{j-1})^{1/N},\qquad 1\le j\le k,
 \qquad b_j=0\quad(j>k),\qquad C_m=C(b).
$$
Here b as a vector is separate from the former quadratic coefficient. All hull choices can be made by comparing integer powers. An edge from h to j yields the repeated value $(|c_j/c_h|)^{1/((j-h)N)}$. This uses no complex root tracking. If $k=0$, $C=C_m=0$. For $k>0$ we prove
$$
 \boxed{\quad|\log(C_m/C)|\le34/N^2.\quad} \tag{1}
$$

## 2. Why the estimate is second order

Write $P_j=\prod_{i\le j}r_i^N$, $P_0=1$, and $\epsilon_j=\log(\Gamma_j/P_j)$. The endpoint errors $\epsilon_0,\epsilon_k$ are zero. At an interior index set $x_j=N\log(r_j/r_{j+1})\ge0$, $B_j=\binom4j$. Then
$$
 -\tfrac12\log5\le\epsilon_j\le\log B_j .
$$
The upper bound follows from $|c_j|\le B_j P_j$ and log concavity of both factors. For the lower bound, average the log modulus of the polynomial on the circle of radius t. Exponentiating gives $\prod_i\max(t,r_i^N)$ by the circle mean of each linear factor, including equality on the circle by continuity of that mean. By the quadratic mean and orthogonality this is at most
$\sqrt{\sum_j |c_j|^2t^{2(4-j)}}\le\sqrt5\max_h \Gamma_h t^{4-h}$.
Choose a supporting slope $\log t$ at j so the maximum is attained there and use the product lower bound $P_j t^{4-j}$.

The following inequalities retain the dependence of the coefficient error on the same adjacent gap. Write $x=x_j$, $\epsilon=\epsilon_j$.

* For $\epsilon\le0$, $x|\epsilon|\le2$. This follows from $\log\sqrt5<.81$ through $x=2.4$. Beyond that, all terms other than the leading product in the elementary symmetric function have modulus at most $e^{-x}P_j$. Thus $-\epsilon\le-\log(1-v)$ with $v=5e^{-x}\le5/11$. The logarithm series gives $-\log(1-v)\le v(1+v/(2(1-v)))\le17v/12$, and $xe^{-x}$ decreases here.
* For $\epsilon\ge0$, $\epsilon(x+\epsilon)\le(\log B_j)^2$. At a hull knot use $\epsilon\le g(x)=\log(1+(B_j-1)e^{-x})$. The function $g(x)(x+g(x))$ decreases, since its derivative times $1+w$ is $g(x)(1-w)-xw$ for $w=(B_j-1)e^{-x}$. For $w<1$ use $g\le w$ and $x\ge-\log w\ge1-w$. At a proper chord h to l across j the interpolated $\log P$ falls below $\log P_j$ by at least $x(j-h)(l-j)/(l-h)\ge x/2$ by the slope drop at j. The corresponding interpolated $\log B$ is at most $\log B_j$. Thus $\epsilon\le\log B_j-x/2$, again sufficient.

Interpolate $r_j(t)=r_j\exp(t(\epsilon_j-\epsilon_{j-1})/N)$ on the positive indices for $0\le t\le1$. Set the remaining entries to zero. The entries remain sorted by log interpolation. Use $S=\sum_i r_i(t)$. The derivative of C with respect to log entry j is $D_j=.43 r_j(t)^2-.09S r_j(t)$. Summation by parts using the two zero endpoint errors gives
$$
 \frac{d}{dt} C(r(t))=\frac1N\sum_{j=1}^{k-1}\epsilon_j(D_j-D_{j+1}).
$$
For neighboring positive entries u,v put $A=u+v,\ B=S-A$. Then
$$
 |D_j-D_{j+1}|=(u-v)|.34A-.09B|
 \le \frac{14}3 C(r(t))\log(u/v).
$$
Indeed $u-v\le A\log(u/v)/2$ by the hyperbolic tangent bound. The other two entries give $C\ge(A^2+B^2)/16-.09AB$ by Cauchy on each pair. The stated quadratic comparison follows by completing both squares, checked in Lean.

Integrate the bound on the absolute logarithmic derivative. The gap at time t equals $(x_j+t(2\epsilon_j-\epsilon_{j-1}-\epsilon_{j+1}))/N$. The resulting sum after removing the factor $14/(3N^2)$ is
$$
 \sum_{j=1}^{k-1}|\epsilon_j|
      \left(x_j+\epsilon_j-\tfrac12(\epsilon_{j-1}+\epsilon_{j+1})\right).
$$
For adjacent errors u,v their cross term $-(|u|v+|v|u)/2$ is at most $(u_-^2+v_-^2)/2$ where $u_-=\max(0,-u)$. Each negative square is therefore paid by the corresponding diagonal $-|\epsilon_j|^2$. Each negative index costs at most 2, each positive index at most $(\log B_j)^2$. The sum is at most $2+1.8^2+2$ since $\log4<1.4$ and $\log6<1.8$. Multiplying by $14/3$ proves (1), also for $k=1$ by the empty sum.

For sharp order take both shapes equal to $\operatorname{diag}(2,2,0,0)$. The positive moduli are $4,4$, and the inferred ones are $4\cdot2^{\pm1/N}$. Here $C=4$ and $C_m/C=1+(68/25)\sinh^2((\log2)/N)$ by substitution. Thus improving the exponent for this unmodified estimator is impossible. The constant 34 is an upper bound only.

## 3. Joint payments and angular polarization

At $m\ge3$ put $t_m=34/4^m,\ s_m=1-t_m$. By (1), $s_m C_m\le C\le C_m/s_m$. These preserve signs, including zero products. Choose an initial Borel homogeneous nonnegative pair floor $B_2\le C$. One choice takes the moment floor of 87, $.14g+[H_*]_+/a_r$, and replaces it by the actual price when all roots are real with one weak sign. On that branch use $.86\tau((XY)^2)-.72(\tau XY)^2$, with real-root eligibility decidable by polynomial tests. The latter substitution keeps the diagonal in 88. This choice is exact at W and D, since the balanced star hinge is exact there. Define
$$
 B_m=\max(B_{m-1},s_m C_m),\qquad P_m=B_m-B_{m-1}.
$$
Every $P_m$ is nonnegative. The identity and relative tail are
$$
 C=B_2+\sum_{m\ge3}P_m,\qquad
 0\le C-B_m\le(1-s_m^2)C\le(68/4^m)C .
$$
Everything applies with correlated radius, orientation, splitting and eigenbases **inside** a single draw. Under the product law all terms are taken on that same joint pair. The approximation uses four real characteristic coefficients including the exterior cube. It does not keep the best separate coefficient from each of several incompatible realizations.

To make the connection explicit, now use the compactly scaled pair of 82 (replace X,Y above by $xX,yY$) with reweighted law $\nu$. Under the conventions of that report put $I_2=B_2-.14\omega\omega'-[H+.96z]_+$. Then
$$
 \frac{L-.94}{A^2}
 = E_{\nu^2}(K+P+R_*+I_2-D_*)+\sum_{m\ge3}E_{\nu^2}P_m.
$$
Here P without index is the radial reserve. The positive series converges by monotone convergence and finite price. A population saving $\eta>0$ must supply angular debit $ED_*$ at least
$\eta/A^2+E(K+P+R_*+I_2)+\sum_{3\le j\le m}EP_j$ **at every depth**. These are simultaneous constraints on all survivors, subject to the polarization mass upper bound of 82. The missing amount is at most $68 L/(4^m A^2)$. A possibly negative $I_2$ remains, so the test does not force polarization in isolation. Inside the transported D geometry one may additionally impose [88 §5](../../survivors/fourier/README.md#5-a-transport-bound-for-arbitrary-candidates) on the same population. When the reference and actual law coincide on the 88 family, its sharper lower bound $16(L-.94)\ge3v+2Q_*$ already precludes savings.

## 4. Finite compression and an exact strict-violation alternative

Use [72](../../consistency/charge/README.md) on compact shapes z with $\tau z^2=1$, $u=\tau z\ge0$, and the original inertia bounds. Then $u^2\le1/2$ by Cauchy on at most two positive eigenvalues. Let $\delta$ be the global minimum of the compact excess, $\delta_n$ its minimum using at most n atoms, and take any proved budget $0\le\delta_n-\delta\le E_n$ such as [83 §1](../../survivors/adaptive/README.md). Define $U_{n,m}$ as the infimum on these same n-atom trials with upper price $C_m/s_m$ in place of C, still subtracting $.94u^2(u')^2$. This is a finite real algebraic optimization via the preceding hull and positive-power rules. Exact repeated sampling probabilities include every self pair. We have
$$
 s_m^2 U_{n,m}-.235(1-s_m^2)-E_n\le \delta\le U_{n,m}.
$$
The right inequality is immediate. For the left insert a true n-atom minimizer in the upper test, use $s_m C_m\le C$, and bound $.94(Eu^2)^2$ by $.235$.

Consequently a physical saving of at least $\eta$ in normalized units forces $U_{n,m}<0$ whenever $E_n+.235(1-s_m^2)<7\eta/752$, by 72. Conversely a negative upper test at **any** n,m is a rigorous counterpopulation after discarding zero traces and undoing the reweighting in 72. This is an exact strict-sign alternative with a finite detection budget for any positive proposed saving. There is no finite stopping result for zero. A constant-depth truncated estimate cannot answer the unrestricted question just by matching two extremizers.

## 5. The actual split experiment

On [88 §6](../../survivors/fourier/README.md#6-independently-enclosed-physical-experiment), the two old floors round to .931938 and .939990. At m=6 the raw repeated-squaring test alone brackets the normalized price between .9475934499553375 and .9635230484655426. At depth five its lower bound is still below .94. On this sixteen-element sign orbit each estimated matrix is a convolution on the even sign group. Every nonconstant Walsh eigenvalue at depth six after lower scaling is at least 9.8257786224408397 by the [mode ledger](modes.csv). Therefore **all weights** w on the same sixteen shapes satisfy
$$
 L\ge.9475934499553375+9.8257786224408397\sum_i(w_i-1/16)^2.
$$
This follows by the orthogonal Walsh expansion about uniform weights. The precise uniform price in 88 is about .955157. This check exercises the joint series on the actual pair matrices without using the optimized orientation assignment, the local quadratic form, or the exact prices as input.

[Generator](check.py) uses directed Arb arithmetic on the coefficients of 88. [Independent reader](replay.py) forms exterior powers of Pauli products, squares those matrices in directed intervals and enumerates possible upper hull knot sets. It checks all 128 price entries, 128 Walsh coefficients, all eight [curve rows](curve.csv) and the directed prices of 88. The two prior columns in the curve are rounded down. [Generator log](check.log) · [reader log](replay.log) · [Lean algebra](Graeffe.lean) · [axioms](lean.log). The analytic argument, including Jensen's formula and interpolation, is written mathematics.
