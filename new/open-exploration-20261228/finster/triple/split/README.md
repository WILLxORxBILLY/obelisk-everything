# 39 · A quadratic split bound from the unexpanded rooted square

[Weighted root](../../boundary/radial/README.md) · [Common spinor](../../boundary/lift/README.md) · [Earlier linear estimate](../../boundary/margin/README.md) · [Split cancellation](../../joint/tube/README.md) · [Certificate](mesh.csv) · [Primary](check.py) · [Replay](replay.py) · [Lean](Split.lean)

## 1. The result

Use the normalization of [Report 37](../../boundary/margin/README.md). At $\kappa=7/172$ write $L=64(S+\kappa T)/(1+4\kappa)$. Restrict to positive trace, divide by the trace, multiply each shape by four, weight by trace squared and normalize to a probability $\mu$. Write the eigenvalues as $1+R\pm p,1-R\pm q$, $R\ge1$, $0\le p\le R+1$, $0\le q\le R-1$. Define

$$
 r=\operatorname{clamp}(R,\sqrt2,\sqrt{5/2}),\quad a=r^2,\quad A=\mathbb E_\mu a,\quad
 e=\max(p,q),\quad h=|R-r|.
$$

Use the same eigenspaces to form the reference shape $I+rU$, with $U$ the traceless Hermitian involution of the two sign groups. Complete any ties measurably. Let $X$ be the corresponding unit simple bivector, $Y$ an independent second draw, $d=|X\wedge Y|$, and $a'$ the second mark. Define

$$
 B(A)=\frac{47}{50}+\frac{(A-2)(5-2A)}{2500},\qquad
 W_2=\mathbb E_{\mu^2}[aa'd^2].
$$

**Theorem.** Every admissible law of mean trace one satisfies both inequalities

$$
 \boxed{L\ge B(A)+10^{-5}W_2-
 \mathbb E_\mu\min\{24,384h+\min(384 e,4700000 e^2)\},}
 \tag{1}
$$

$$
 \boxed{L\ge B(A)+10^{-3}W_2-384\,\mathbb E_\mu\min(1/16,h+e).}
 \tag{2}
$$

The first bound always dominates Report 37. It permits split outliers and pays quadratically for sufficiently small splits throughout the entire band. At $A=9/4$, $h=0$, the sufficient root mean square bound from (1) even without using the wedge is $1/\sqrt{94000000000}$, about 25 times the old sufficient constant for uniform splits. The second bound can pay for splitting even when the mean radius is an endpoint. For instance any law in the band satisfying $384\mathbb E e\le W_2/1000$ cannot improve the crossing. The inequalities do not decide the unrestricted problem. Both wedge terms vanish on a common star, including W and D. The functional is supplied throughout. For large splits with projected planes close to pairwise incidence, §8 gives a separate bound with coefficient 31 in place of 4,700,000 and an explicit angular penalty.

The key step is a stability theorem for **pair-dependent changes of the two angular endpoints**. The changed cosines need not form a Gram matrix. We test them against a true Gram matrix on three independent draws, with a single common spinor. Keeping the original square until its error has been inserted removes a term of first order at coincident endpoints. This is why the transfer is quadratic.

## 2. Damping the angular spread

Use $\nu=a\mu/A$ and the notation of [Report 36, §§1–3](../../boundary/lift/README.md#1-normalize-and-take-one-common-lift). For clarity $i=1-2/a$, $j=1-2/a'$, $q_i=\sqrt{(1+i)/2}$, $t_i=\sqrt{(1-i)/2}$, $q_*=q_i q_j$, $l=q_*-t_it_j$, $b=q_*+t_it_j$, $m=X\cdot Y$. Use the target of Report 37

$$
 G=(20+20ij-27(i+j))/100+(5i+5j-50ij)/50000 .
$$

Allow an arbitrary additional compact mark carried by each point. Let $0\le D\le d$ be **any continuous symmetric function of the two marked points** and let $\Delta=d-D$. Set

$$
 a_\pm=q_*+(m\pm D-l)_+,\quad
 J_D=\tfrac12(a_+^2+a_-^2)-q_*^2+.18(a_+-a_-)^2.
$$

We only clip at the positive threshold. All bounds of Report 36 §§3–5 use this much or less. Define $\beta=.00001$ in general, or $\beta=.001$ when $D=d$ identically. We prove

$$
 \mathbb E_{\nu^2}[J_D+1300\Delta^2-G-\beta d^2]\ \ge\ 0.
 \tag{3}
$$

**Minimize first.** Minimize the left side over probability laws on the compact marked space. If the minimum is nonpositive then every corresponding support row of the integrand is nonpositive by first variation. From now through §4 use such a minimizer and put $v=\|D\|_{L^2(\nu^2)}$, $z=\|\Delta\|_{L^2(\nu^2)}$. A bar averages a leaf given its root. Let $\psi$ be one uniform complex unit vector in dimension four, common to all draws, and a tilde average over it. The real inner product of the unit vectors $U_X\psi,U_Y\psi$ is $x_0=m+d\xi$ with $\widetilde\xi=0$, $\widetilde{\xi^2}=1/5$ and $|\xi|\le1$. At $d=0$ take $\xi=0$ with the variance bound interpreted as an inequality. Use the changed scalar $x=m+D\xi$. All the scalar functions $n=(l-x)_+$, $p=(x-l)_+$, $g=(x+b)p$, $w=(2-b-x)p$ below are evaluated there. In particular $\widetilde g\le J_D$ by convexity between $m\pm D$.

**Mean row.** Use the scalar inequality of [Report 33, §1](../../boundary/radial/README.md#1-one-common-five-space) on $m+D Z_0$ with $Z_0$ uniform on $[-1,1]$. The mean g is bounded by the endpoint average, hence by $J_D$. Moving the angular moments of degree two and three from D to d costs at most

$$
 (.833/3+.556)\mathbb E(d^2-D^2)\le1.668z .
$$

Thus by [harmonic positivity](../../support/codes/README.md#3-harmonic-lift-in-every-degree) and the minimizing bound,

$$
 .833\,\mathbb E(m^2+d^2/3-.2)
 \le .04002+\beta+1.668z-1300 z^2 < .042 .
$$

The [mean-row proof](../../boundary/lift/Bootstrap.md) now gives $\mathbb E(\overline{x_0})^2\le .42\,\mathbb E m$, since $.2+\sqrt{(.8+4/27)\cdot.042/.833}<.42$. Here and below a spinor-dependent row is integrated over the spinor after squaring. Since $\mathbb E(\overline{x-x_0})^2\le z^2/5$, the elementary square inequality with factors $1.05,21$ gives

$$
 .18\,\mathbb E(\bar x)^2\le .08\,\mathbb E m+.756 z^2 . \tag{4}
$$

## 3. The three-draw correction

Follow [Report 33, §2](../../boundary/radial/README.md#2-a-weighted-rooted-inequality) with $s_i=(q_i+t_i)/\sqrt2$, $d_i=(q_i-t_i)/\sqrt2$, $f_i=s_i+9d_i/2\ge1$, $U_i=f_i^{-3}$ and $\alpha_{ij}=f_i/f_j$. The weight $U_i$ here is a scalar. The rows are

$$
 T=\overline{\alpha_{ij}x n},\quad r_0=\overline{\alpha_{ij}\Delta\xi n},\quad
 M_s=\overline{\alpha_{ij}s_j n},\quad M_d=\overline{\alpha_{ij}d_j n},\quad
 N=\overline{\alpha_{ij}n^2}=s_i M_d+d_i M_s-T .
$$

With two independent leaves $j,k$ conditional on the root $i$ and spinor, project their weighted vector mean onto the true root vector. Its coordinate is $T+r_0$. In the squared norm on the right use $(x_0)_{jk}\le l_{jk}+p_{jk}+\Delta_{jk}\xi_{jk}$. The same weight inequality and exchange of root and first leaf as in Report 33 give

$$
 \mathbb E U_i[(T+r_0)^2-2M_sM_d-\bar p N]\le
 \mathbb E\frac{n_{ij}n_{ik}\Delta_{jk}\xi_{jk}}{f_i f_j f_k}.
 \tag{5}
$$

Only the right side needs a new leaf estimate. Subtract the product of the two n's at their means $m_{ij},m_{ik}$, since $\widetilde\xi_{jk}=0$. The change of the product is at most $1.2(D_{ij}|\xi_{ij}|+D_{ik}|\xi_{ik}|)$ by the Lipschitz bound and $0\le n\le1.2$. Cauchy–Schwarz in the spinor gives a factor $1/5$ for either product of absolute noises. Cauchy–Schwarz on the three draws gives at most $vz$ for either product of amplitudes. The right side is thus at most $.48vz$.

For the projection on the left use $A_i=.2-3P_i/2>0$ from Report 36 and expand

$$
 (T+r_0)^2+\bar p T=
 -2A_i(T+\bar p/2)-A_i^2-\bar p^2/4
 -(2A_i+\bar p)r_0 +(T+r_0+\bar p/2+A_i)^2 .
$$

Drop the final square **now**. Since $n(m+D\xi)$ is nonincreasing in $\xi$, $\widetilde r_0\le0$. Hence the only possible loss from the extra linear term is bounded by
$$
 \left|\mathbb E[(\bar p-\widetilde{\bar p})U_i r_0]\right|
 \le (v/\sqrt5)(1.2 z/\sqrt5)=.24vz.
$$
Indeed p is 1-Lipschitz and $U_i\alpha_{ij}\le1$, so both factors follow by conditional Jensen. Everything else in the affine expansion is unchanged. Thus [Report 36, equation (2)](../../boundary/lift/README.md#2-reroot-before-averaging-the-spinor), averaged over the spinor, holds with upper bound $.72vz$ in place of zero. This calculation does not use independent noise on different pairs and never assumes the changed scalar matrix is positive.

## 4. Row and harmonic charges

Use Report 36's notation $A_{\rm row}=.054$, $B=.046$, $B_i=(9f_i-50/9)^{-1}$, $J_i=U_i(1-i)/4$, $R_i=9B_i/4+J_i$. The two mean squares to charge are

$$
 F(P)=B_i(\bar l-i+3(P-P_i)/2)^2+J_i(P-P_i)^2,\qquad P=\overline{\widetilde p}.
$$

Write $e_0=\bar G-\overline{\widetilde g}$ and $c_0=\beta\overline{d^2}$. By stationarity $e_0\ge-c_0$. Let $w_0=\overline{\widetilde w}$. We have $0\le w_0\le\bar G-e_0$ and $2P=\bar G+w_0-e_0$. For $e_0<0$ replace the pair $(w_0,e_0)$ by $(\min(w_0,\bar G),0)$ in this last formula. This changes P by at most $c_0$ and makes the convexity weights of Report 36 legal. Both arguments of F lie in $[0,.202]$, since $\bar G\le.20002$. Also $.05\le P_i\le.1$, $|\bar l-i|\le.2$. Thus $|P-P_i|\le.16$, $|\bar l-i+3(P-P_i)/2|\le.44$ for both arguments. The change in F costs at most $(.291\cdot1.5\cdot.88+.25\cdot.32)c_0<.5c_0$.

Consequently the bound from [Report 36, §2](../../boundary/lift/README.md#2-reroot-before-averaging-the-spinor) is
$F(P)\le\bar O+A_{\rm row}w_0+B e_0+(.5+B)c_0$. For the univariate $k_i$ of §5, stationarity gives

$$
 -B e_0\ge k_i\overline{\widetilde g-G}
 +(k_i-B)\overline{J_D+1300\Delta^2-\widetilde g}-(k_i-B)c_0.
$$

Here $k_i<.25$ by the interpolation formula and its endpoint values. The total new row loss is at most $c_0$. The variance term $R_i\operatorname{Var}_\psi\bar p$ is still bounded by $R_i\overline{\operatorname{Var}_\psi p}$. Combining (4), (5) and the row charges gives the expectation inequality just before equation (3) in Report 36 with these changes:

* $J$ becomes $J_D$ and x is the changed cosine.
* Add $1300\gamma\Delta^2$ to the integrand, with $\gamma=(k_i+k_j)/2-B\ge.16$.
* The new upper bound is $.72vz+.756z^2+\beta\mathbb E d^2$.

In §5 we certify the pointwise lower bound of Report 36 (3) with $D^2(H/3+m Z+.0014)$ replacing $d^2(H/3+m Z)$. Moving the two harmonic terms back to the true spread d loses at most $.175(2vz+z^2)$, since $H/3+Z\le.175$, $Z>0$. The harmonics including their mark weights are then positive in expectation. We conclude

$$
 .0014 v^2+208z^2\le 1.07vz+.931 z^2+\beta(v+z)^2 .
$$

For $\beta=.00001$ the left minus right is positive definite by completing the square. For $\beta=.001$, $D=d$ and $z=0$, it is strictly positive unless $v=0$. Thus $d=0$ almost surely. The lower clip of the physical pair cost can still matter for differing marks, so we finish directly with the upper-only cost. With $D=d=0$ the same inequalities above have no error, and the pointwise comparison is strict away from the two equal corner pairs by §5. Therefore a nonpositive minimum requires one constant endpoint mark almost surely. At a constant mark $b=1$, lower clipping is redundant, and the [common-shell theorem](../../support/triples/README.md) excludes a negative value. This proves (3).

## 5. Closed angular certificate

Here are all changes to [Report 36, §§3–6](../../boundary/lift/README.md#3-the-two-angular-laws). In its notation use G from §2 above, $w_0=.21170$, $Z_0=.05520$ in its **interpolation** table and replace the entry $-738$ by $-620$. All other entries and the D corner values stay fixed. Write $\lambda=.0014$. Keep the same $V,\Phi,H,Z$ definitions in that report using these coefficients. The claim is

$$
 V(m)+\widetilde\Phi-\Phi(m)+\gamma(J_D-\widetilde g)-R\operatorname{Var}_\psi p
 \ \ge\ D^2(H/3+mZ+\lambda),
$$

with strict inequality away from the two equal corner pairs.

* In Report 36 §4 replace $c$ by $H/3+\lambda+l Z-2E/5$ and the spread by D. The two discriminant branches and Bernstein checks are unchanged with this replacement.
* In §5 equation (6) replace $H/3$ by $H/3+\lambda$. In the remaining case $m\ge l+D$ one can keep more of V. Its upper cubic exceeds the chord between l and 1 by
  $$(1-m)(m-l)[H+Z(1+m+l)-t-A_{\rm row}].$$
  The new tests include $H+Z(1+2l)>t+A_{\rm row}$, so the surplus is at least $Z(m-l)D^2$ using $1-m\ge D$. This allows the last test to be $(t+A_{\rm row}-R)/5+1.52\gamma>H/3+l Z+\lambda$. The chord is nonnegative and strictly positive away from the equal corner pairs.
* Add the coefficient checks $H/3+Z<.175$, $\gamma>.16$ and $\gamma>H/3+Z+.001$ for §8. The corner identities hold by the general [W identity](../../boundary/lift/Spin.lean) and the unchanged [D identity](../../boundary/radial/Radial.lean). The only zeros of the selected tests are those listed in Report 36. In particular both $V(l),V(1)$ and $V(-1)$ are strictly positive off the two equal corner pairs.

[Primary log](check.log) records 3,562 accepted closed dyadic boxes with no open cells. The minimum scalar test lower bound including the inward derivative checks is $116627\cdot10^{-13}$. [Independent log](replay.log) records 354 extra quarterings in the fixed-point implementation. The checkers inherit the proof protocols and alternate Bernstein constructions of Reports 36 and 37, with the new coefficients, inequalities and bound above. These are inequalities on the compact square of marks. The scalar spread and cosine are covered by the preceding analytic reductions. No mesh of measures, orientations or split spectra is used.

## 6. From split roots to damped endpoints

Return to physical shapes in trace-four units. Put $M,Q$ equal to the mean and mean square of the four root moduli for the product of two shapes and $C=.86Q-.72M^2$. Write $H_*=rr'$, $u=(a-1)(a'-1)$ so that $H_*q_*=\sqrt u$. At each point choose either of the following assignments:

* take $t_X=e_X$, $\eta_X=h_X$ provided $e_X\le.001$, or
* take $t_X=0$, $\eta_X=h_X+e_X$.

In the first case the perturbation of $I+rU$ is the true traceless within-group split of operator norm $t_X$ plus a remainder of norm $\eta_X$. In the second case the whole perturbation has norm $\eta_X$. Set $t=t_X+t_Y$, $\eta=\eta_X+\eta_Y$, $s=t+\eta$, $D=(d-12t)_+$. We claim

$$
 C\ge .14u+aa'J_D-40t^2-192\min(\eta,1/16).
 \tag{6}
$$

The two assignments can be mixed within any law. If $s\ge1/16$, use $t\le.002$, so $192\min(\eta,1/16)\ge11.616$. The reference on the right before the deductions is at most $3.5^2-.86=11.39$ by monotonicity of the cost polynomial on the reference box, and $C\ge0$. Take $s<1/16$ below.

**Paired quantities.** By the [indefinite pairing theorem](../../geometry/README.md#products-in-indefinite-signature) and [Report 37, §2](../../boundary/margin/README.md#2-stable-paired-roots-at-collisions), we may label two pairs of conjugate or like-sign real roots so that their half sums $a_1,a_2$, products $b_1,b_2$ and mean moduli $w_i=\max(\sqrt{b_i},|a_i|)$ satisfy

$$
 |a_i-a_i^0|\le20s,\quad a_{1,2}^0=1+H_*(m\pm d),\quad
 |b_i-u|\le5.1s,\quad \sqrt{b_i}\ge.89,\quad
 |\sqrt{b_i}-\sqrt u|\le3s.
$$

The last bound uses $5.1/1.89<3$. No simple-root assumption is used. Put $\bar b=(b_1+b_2)/2$ and $F(x,y)=(x^2+y^2)/2+.18(x-y)^2$. Then

$$
 C=F(w_1,w_2)-.86\bar b=Q/2-.36\bar b+.18(w_1-w_2)^2 .
$$

We need only a quadratic bound on $\bar b$. For a shape let $g_X$ be its determinant square root. With only the selected split perturbation present it lies in $[a-1-7t_X^2,a-1]$, by the determinant estimate of [Report 25, §2](../../joint/tube/README.md#2-paying-for-splitting-using-the-exterior-product) since $(r-1)/(r+1)+(r+1)/(r-1)\le6$. Along the remaining diagonal perturbation each positive magnitude is at least $2.35$ and each negative magnitude at least $.35$, while the square root is at most $(1+r+1/16)(r-1+1/16)<1.71$. Differentiating the square root of the product changes it by at most $1.71(1/2.35+1/.35)\eta_X<6\eta_X$. Therefore

$$
 u-11t^2-10\eta\le g_Xg_Y=\sqrt{b_1b_2}\le u+10\eta .
$$

For the upper bound expand the product, using $36\eta_X\eta_Y\le9\eta^2$ and $\eta\le1/16$. For the lower bound each nominal magnitude $a-1$ is at most $1.5$. Moreover $\bar b-\sqrt{b_1b_2}\le(5.1s)^2/(2\cdot.89^2)<17s^2$ for $s>0$. Since $s^2\le t^2+\eta/8$, we have

$$
 u-11t^2-10\eta\le\bar b\le u+17t^2+13\eta. \tag{7}
$$

**Neither endpoint active.** If $m+D\le l$, use $C\ge.14\bar b$ from $w_i^2\ge b_i$, proving (6).

**Only the upper endpoint active.** Suppose $m+D>l\ge m-D$. Then $D>0$ and $d-D=12t$. Let $V_*=H_*(m+D-l)\in[0,2.5]$, $x_*=\sqrt u+V_*+3t$, $y_*=\sqrt{b_2}+3\eta$. We have $x_*\le1+H_*(m+d)\le3.5$, $x_*\ge1$ and $.994\le1-3t\le y_*\le1.875$. Thus both derivatives of F at $(x_*,y_*)$ lie in $[0,5]$. Since $H_*\ge2$, $w_1\ge x_*-20\eta$ and $w_2\ge y_*-3\eta$. The convex tangent gives $F(w_1,w_2)\ge F(x_*,y_*)-115\eta$. Now

$$
 x_*^2-b_1\ge(\sqrt u+V_*)^2-u-5.1\eta,\qquad y_*^2-b_2\ge0,\qquad
 (x_*-y_*)^2\ge V_*^2-12V_*\eta .
$$

Indeed $6t\sqrt u\ge5.1t$ and $x_*-y_*\ge V_*-6\eta$. Substitute into $F(x_*,y_*)-.86\bar b$ and use (7). The reference is exactly $.14u+((\sqrt u+V_*)^2-u)/2+.18V_*^2$, and the losses are at most $2t^2+125\eta$.

**Both endpoints active.** Suppose $m-D\ge l$. Denote the actual product by Z and the reference by $Z_0$. Write $\tau=\operatorname{tr}/4$. Since $Q\ge\tau(Z^2)$, expand the polynomial $\tau(Z^2)/2$ around the reference. The split part of its first derivative has absolute value at most $10H_*td$, by [Report 25's block cancellation](../../joint/tube/README.md#2-paying-for-splitting-using-the-exterior-product), using $2/r+2+4r'\le10$ throughout this larger band. The remainder part of the first derivative is bounded by $(1+\sqrt{5/2})^3\eta<18\eta$ for $\eta>0$. All interpolated norms are at most three. In the half second derivative the six terms are bounded in sum by
$$
 (9/2)(s_X^2+s_Y^2+4s_Xs_Y)\le 7s^2,\qquad s_X=t_X+\eta_X .
$$
Thus $Q/2\ge\tau(Z_0^2)/2-10H_*td-7t^2-19\eta$. Use

$$
 H_*^2(d^2-D^2)-10H_*td\ge-25t^2.
$$

For $d\le12t$ this is a square. Otherwise $d^2-D^2\ge12td$. When $D>0$, $a_2^0\ge\sqrt u-12H_*t>0$ and the pairing estimates give

$$
 w_1\ge1+H_*(m+D)+4t-20\eta,\qquad
 w_2\le1+H_*(m-D)+3t+20\eta .
$$

Hence $(w_1-w_2)^2\ge(2H_*D)^2-160H_*D\eta$, valid also if $D=0$. Finally $\tau(Z_0^2)/2=(1+H_*m)^2+H_*^2d^2-u/2$ by the reference root pairs. Combine with (7). Replacing d by D in the polynomial and using the variance term at D gives exactly $.14u+aa'J_D$. The losses are bounded by $(7+25+.36\cdot17)t^2+(19+.36\cdot13+.18\cdot160\cdot2.5)\eta<40t^2+192\eta$ for positive s. This proves (6) also at threshold contacts by the same weak inequalities.

## 7. Averaging, controls and scope

Apply (3) with the additional mark $t_X\in[0,.001]$. Changing back from $\nu$ to $\mu$ gives $\mathbb E_{\mu^2}(.14u+aa'G)=B(A)$ by the [change of measure in Report 37](../../boundary/margin/README.md). The $\beta d^2$ term gives $\beta W_2$. The total quadratic loss after (6) is at most

$$
 \mathbb E[(40+1300(5/2)^2\cdot12^2)t^2]\le4700000\,\mathbb E_\mu t_X^2
$$

by $(t_X+t_Y)^2\le2(t_X^2+t_Y^2)$. The linear loss is at most $384\,\mathbb E_\mu\min(\eta_X,1/16)$. Choose the cheaper assignment at each point. Whenever $4700000e^2\le384e$ the first assignment is available. This proves (1). Choose the second everywhere for (2). In both cases the actual physical price dominates the normalized expectation of C by nonnegative omitted terms, homogeneity and total weight at least one. If the positive trace-square weight diverges, use the [established unrestricted budget support bound](../../README.md) or apply it to truncations to see that the price is infinite. The normalized formulas are asserted when the weighting is finite.

[Lean controls](Split.lean) check the shifted projection identity, mean charge, upper chord, bootstrap and final quadratic arithmetic, split absorption and cost identities. [Axiom report](lean.log) lists standard Lean dependencies. [Rational controls](constants.py) check the numerical constants and examples ([log](constants.log)). The geometric reductions, probability argument and paired spectral estimates are mathematical proofs. The closed square uses two independent enclosure implementations. Run from this directory with python-flint 0.9 and Lean 4.36 with matching Mathlib.

~~~sh
python3 -B constants.py
python3 -B check.py
python3 -B replay.py
lean -j1 Split.lean
~~~

The primary reader accepts the optional flag --write to regenerate the ledger. Neither uses a numerical root finder. A negative lower bound by itself gives no cheaper admissible law.

## 8. A second transfer for substantial splits near incidence

The large coefficient in (1) can be avoided if the projected support is close to pairwise incidence. Assume $2\le R^2\le5/2$ almost surely after the same trace weighting. **There is no restriction on the sizes of the splits** apart from the original sign conditions. Define

$$
 \sigma^2=(p^2+q^2)/2,\qquad P=\mathbb E_\mu\sigma^2,\qquad
 \mathcal F(P,W)=100P-(10\sqrt P-\sqrt W)_+^2 .
$$

Then

$$
 \boxed{L\ge B(A)-31P-W_2-\mathcal F(P,W_2)
 \ \ge\ B(A)-31P-W_2-20\sqrt{P W_2}.} \tag{7a}
$$

For pairwise incident projections $W_2=0$, as on any common star. At $A=9/4$ this permits root mean square split $\sqrt P\le1/\sqrt{620000}$, approximately $.00127$, with arbitrary correlations between splitting, radius and orientation. The gain here uses the angle between the two **projected** planes independently of the internal splitting directions.

### A direct sum of two true Grams

More generally than (3), let $\rho\in[0,1]$ be one constant, $0\le D\le\rho d$ continuous and symmetric, $\Delta_\rho=\rho d-D$. We have

$$
 \mathbb E_{\nu^2}\left[J_D+(1-\rho^2)d^2+1300\Delta_\rho^2-G-\beta d^2\right]\ge0
 \tag{8}
$$

for $\beta=.00001$, and $\beta=.001$ if $\Delta_\rho=0$ identically. Indeed, replace the Gram used for the true projection by that of the real unit vectors

$$
 \sqrt{1-\rho}\,X\ \oplus\ \sqrt{\rho}\,U_X\psi.
$$

Thus $x_0=m+\rho d\xi$. The mean-row moment of this Gram is no larger than the original by centering over $\psi$. In the bootstrap split the discrepancy as

$$
 d^2-D^2=(1-\rho^2)d^2+\Delta_\rho(\rho d+D).
$$

The first term costs at most $(.833/3+.556)(1-\rho^2)d^2$ and is paid by the added term in the minimizing functional. The second term is handled as before. In (5) and the projection error simply use $\Delta_\rho$ throughout. The scalar comparison of §5 is unchanged. The harmonic loss on the first term is at most $(H/3+Z)(1-\rho^2)d^2$, now paid by $\gamma(1-\rho^2)d^2$. The additional check $\gamma>H/3+Z+.001$ in §5 also pays for $\beta(1-\rho^2)d^2$ in the row error. The remaining argument of §4 applies to $\rho d=D+\Delta_\rho$. Strict slack in the added coefficient forces $d=0$ at a nonpositive minimum when $\rho<1$, covering $\rho=0$ too.

In particular at $\rho=0$,

$$
 \mathbb E_{\mu^2}[.14u+aa'J_0]\ge B(A)-W_2 .
 \tag{9}
$$

The weight $aa'$ comes from undoing the tilted probability. Although (9) uses the ordinary bivector Gram for projecting the root, the proof still uses the plane harmonics with their actual wedge spread.

### A global polynomial estimate in the band

For a pair write $X_0,Y_0$ for the two trace-four reference matrices, $X_1=X_0+E$, $Y_1=Y_0+F$ for the actual matrices. In normalized Hilbert–Schmidt norm $\|E\|_2=\sigma$, $\|F\|_2=\sigma'$. Write $\Sigma=\sigma^2+\sigma'^2$, $w=a-1$, $\delta=(R-1)p+(R+1)q$. The [product and determinant estimates of Report 25](../../joint/tube/README.md#2-paying-for-splitting-using-the-exterior-product) give

$$
 2M^2-Q\le (w+pq)(w'+p'q')+\delta\delta'\le u+9.25\Sigma,\qquad
 C\ge .14u-2.52\Sigma .
$$

Indeed $pq\le\min(\sigma^2,1.5)$ and $\delta^2\le14\sigma^2$. Also $0\le w-g_X\le12\sigma^2$ and the corresponding bound holds on the other side. These polynomial bounds include singular factors.

Expand $\tau((X_1 Y_1)^2)/2$ exactly. After its constant and linear parts, the remainder is

$$
 \tfrac12\tau(EY_1 E Y_1)+\tfrac12\tau(X_0 F X_0 F)
 +\tau(EY_0 X_0 F+E F X_0 Y_0+E F X_0 F).
$$

For Hermitian B and T, $\tau(B T B T)\ge-\lambda_+(T)\lambda_-(T)\|B\|_2^2$ by diagonalizing T, where the two factors are the largest positive and largest absolute negative eigenvalues, padded by zero. Their product is at most $4(a'-1)\le6$ for $Y_1$, and at most $1.5$ for $X_0$. Thus the first two terms are bounded below by $-3\sigma^2-.75\sigma'^2$. For each mixed trace take E and one F in Hilbert–Schmidt norm and the other factors in operator norm at most $1+\sqrt{5/2}$. Each mixed term costs at most $6.67\sigma\sigma'$. Taking the mean of the two orders, the remainder is at least $-(1.875+3\cdot6.67/2)\Sigma$.

The linear cost is at most $10H_*d(\sigma+\sigma')$ in absolute value by the block cancellation used in §6. Use $C=Q/2-.36(2M^2-Q)$, $Q\ge\tau((X_1 Y_1)^2)$ and $1.875+3\cdot6.67/2+.36\cdot9.25<15.5$. For $m\ge l$, the reference polynomial contributes exactly $.14u+aa'J_0+aa'd^2$. For $m<l$ use the determinant estimate. Together these yield

$$
 C\ge .14u+aa'J_0-15.5\Sigma+
 {\bf1}_{m\ge l}[aa'd^2-10H_*d(\sigma+\sigma')].
$$

Set $b_0=\mathbb E_{\mu^2}{\bf1}_{m\ge l}aa'd^2\le W_2$. The expectation of the bracket with its indicator is bounded below by $b_0-20\sqrt{P b_0}$, by Cauchy–Schwarz. Its minimum over $0\le b_0\le W_2$ is $-\mathcal F(P,W_2)$. Use (9) to obtain (7a). This excludes entire classes of split laws, without a lower cutoff on the singular values, a fixed orientation model or a support-size assumption.
