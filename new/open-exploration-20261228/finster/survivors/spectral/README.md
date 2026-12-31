# 85 · A sharp split penalty and a hierarchy on the spectral law

[Pairing, 25 §2](../../joint/tube/README.md) · [Unrestricted comparison at 1/8](../../residual/README.md) · [Finite reduction, 19](../../support/rank/README.md) · [Packet test, 78](../../realization/spectra/README.md) · [Realization, 79](../../realization/competitors/README.md)

**Result.** An exact change of price converts the missing spectral term at $7/172$ into a nonnegative pair remainder and an optimization on two real marks per shape. Its key coefficient is sharp on actual admissible matrix pairs for every split ratio. A two-feature lower bound works for every iid population, with arbitrary splitting, radii, weights and dependence inside one draw. The exact spectral weighting works for any two split ratios. Three already suffice to obstruct that argument. A convergent finite hierarchy measures the remaining obstruction. This does not prove the unrestricted crossing.

Use the Borel trace-four shape probability of 79 after reweighting positive traces by their squares. In physical units multiply lower bounds by the square of the original total squared-positive-trace weight, at least one. Write $M,Q$ for the mean modulus and mean squared modulus of the four roots of $XY$, $S_0=Q-M^2$, $d=2M^2-Q$, $C=S_0+.14d$, $L=E C$. The normalized price on physical representatives $X/4$ is $L=64(S+\kappa T)/(1+4\kappa)$ at $\kappa=7/172$. Take finite price throughout. Report 19 gives finite mean squared matrix norm, so all pair averages below are finite by independence and Cauchy. Decimals are exact.

## 1. The exact spectral change of price

On eigenvalues $1+R\pm p,1-R\pm q$ with $R\ge1$, $0\le p\le1+R$, $0\le q\le R-1$, put
$$
 U=(R+1+p)(R-1+q),\quad V=(R+1-p)(R-1-q),\quad
 g_X=\sqrt{UV}=\sqrt{\det X},\qquad x=\sqrt{V/U}.
$$
Set $x=1$ at $U=0$. Use y for the second ratio, $r=xy$, $g=g_Xg_Y$, $G=E g_X$. Define
$$
 w(r)=\frac{4(1-r)}{\sqrt{(9-r)(1-r)}+4.44r-.44},\qquad
 h=1.5+.29 w,\qquad \phi=1/h.
$$
The denominator is positive by the expression for K below. At the endpoints $w(0)=25/16$, $w(1)=0$, $\phi(0)=.512$, $\phi(1)=2/3$.

**Sharp pair inequality.** Write $F=C-.14g\ge0$. Then
$$
 \Xi=w(r)F-(d-g)\ge0. \tag{1}
$$
This strengthens the four-root bound $d-g\le2S_0$ whenever $r>0$ and $F>0$. For every r below one the coefficient is best possible even on commuting pairs. At one, zero is attained on balanced W self pairs.

The price now has the identity
$$
 D=1.5S_0+.5(d-g)\ge S_0,\qquad N=1.7-.5g,
 \qquad F=\phi D+.29\phi\Xi. \tag{2}
$$
The first inequality uses $M^2\ge g$. Crucially $D-N$ is **copositive**. For every nonnegative bounded function f of a shape, $E f(X) f(Y)(D-N)\ge0$ by the proved 1/8 comparison applied to the reweighted probability. This uses the independent product on both sides. It is not a pointwise lower bound. Thus any completely positive mask $0\le B(X,Y)\le\phi(xy)$, meaning a finite sum of products of the same nonnegative bounded feature on both draws, gives
$$
 \boxed{L=.14G^2+E BN+.29 E\phi\Xi+
 E[(\phi-B)D]+E[B(D-N)] .}\tag{3}
$$
Each of the last three terms is nonnegative. This is a budget for **every** strict improvement, with the full marked pair payment $\Xi$ retained. Terms involving $N$ may be signed. In particular setting $B=.512$ gives $.8704-.116G^2$ before the retained terms.

## 2. Proof and attaining products

Take the four nonnegative root moduli in the pairing of 25. Denote them by $a,b,c,e$ with $ab\ge ce$. Put $P=\sqrt{ab}, Z=\sqrt{ce}$, $u=(P-Z)^2/2$ and $\delta=(a+b-c-e)^2/8$. Then $PZ=g$ and
$$
 d-g=u-\delta,\qquad
 F=.14u+.36\delta+((a-b)^2+(c-e)^2)/8.
$$
Only $u>\delta$ needs proof. This implies $P>0$, $P>Z$ and $U_XU_Y>0$. Put $v=\sqrt{\delta/u}<1$ and $t=(1+r)/(1-r)$. By pairing $P^2\le U_XU_Y$, so $Z/P=g/P^2\ge r$. In particular $r<1$. The smaller-product pair has mean at least $P-v(P-Z)>Z$. Keeping just its squared difference gives
$$
 F/u\ge .14+.36v^2+(1-v)((P+Z)/(P-Z)-v)
 \ge t+.14-(t+1)v+1.36v^2 .
$$
Take $K=1/w=(t-1.22+\sqrt{t+1.25})/2$. Subtracting $K(1-v^2)$ on the right gives $(1.36+K)(v-(t+1)/(2(1.36+K)))^2$ exactly. This proves (1) at every rank, including defective products.

For attainment choose the unique $v\in[1/2,1)$ with $(t+1)(1-v)^2=v$. This is the double root just used. Put $y_0=1-v(1-r)$ and $a_0^2=y_0+\sqrt{y_0^2-r^2}$. Then $2y_0\ge1+r^2$ since $2(1-v)\ge1-r$, so $a_0\ge1$. Take
$$
 X_0=\operatorname{diag}(a_0,a_0,-1/a_0,-r/a_0),\qquad
 Y_0=\operatorname{diag}(-1/a_0,a_0,a_0,-r/a_0).
$$
Both have positive trace $2a_0-(1+r)/a_0$. Multiply both by four divided by that trace. Before scaling the marks satisfy $U=1,V=r$ and the root moduli are $1,1,a_0^2,r^2/a_0^2$. Every inequality above is an equality and $d-g>0$. The scaling preserves (1) homogeneously. This attains an **edge** price coefficient. Independent samples also see self pairs.

## 3. Universal two-feature certificate

Let $f(x)=x(1+(1-x)/6+.09(1-x)^2)$. The [exact charts](signs.csv) give
$$
 B_*=.512+\tfrac{58}{375}f(x)f(y),\qquad
 0\le\phi(xy)-B_*\le .009 .
$$
Hence for any law, with $m=E f(x)$ and $b=E[g_X f(x)]$,
$$
 L\ge .8704-.116G^2+\tfrac{58}{375}(1.7m^2-.5 b^2)+.29 E\phi\Xi.\tag{4}
$$
In particular a strict improvement must have
$1.7 m^2-.5 b^2 < .45+.75G^2-1.875 E\phi\Xi$.
This forces a loss of spectral balance if G is below one. At $G=1$, $x=1$ almost surely it requires the impossible $1.2<1.2$. No choice of angular couplings can bypass (4). The large-determinant region, including D, still has room.

For the charts write $f(x)=x(A-Bx+Cx^2)$ with $A=377/300$, $B=104/300$, $C=.09$. At fixed $r=xy$, the product divided by r has derivative $-AB+2AC(x+y)-BCr$ in $x+y$. It is negative since $x+y\le1+r$ and both endpoint bounds are negative. Therefore $f(r)\le f(x)f(y)\le f(\sqrt r)^2$, also at zero. Check $\phi(r)\ge T=.512+(58/375)f(z)^2$ at $r=z^2$, and $\phi(r)\le T=.521+(58/375)f(z)$ at $r=z$. Set $a=1-1.5T$, $Y=1.16T(1-r)-a(4.44r-.44)$. Check $Y\ge0$ in both tests. For the lower bound $a\ge0$ by monotonicity of f (its derivative is positive), and require $a^2(9-r)(1-r)-Y^2\ge0$. For the upper bound reverse that squared inequality, which suffices even when a is negative. The chart rows y0,p0,y1,p1 certify these four signs by substituting $z=(l+h u)/(1+u)$ on every listed interval and clearing the denominator. The ascending coefficients are nonnegative.

## 4. Exact two-mark case and three-mark failure

For any two possible values of x, with no restrictions on $g_X$ or its dependence, **take $B=\phi(xy)$ itself**. Indeed $w(e^{-s})$ is increasing and concave in s. To see the second sign, use $t=\coth(s/2)$, $dt/ds=-(t^2-1)/2$. It suffices that
$$
 2tKK'+(t^2-1)(KK''-2(K')^2)\ge0 .
$$
After multiplication by $(t+1.25)^{3/2}$ its coefficients in $z=\sqrt{t+1.25}-1.5$ are $72/25,111/25,229/100,179/100,891/400,57/50,3/16$, ascending. The endpoints follow by continuity. Thus $\log\phi(e^{-s})$ is convex, giving $\phi(xy)^2\le\phi(x^2)\phi(y^2)$. This nonnegative two-by-two PSD matrix has a nonnegative Cholesky factor. In contrast at $x=1,1/2,0$ the three-by-three matrix has determinant strictly below $-.00028$ by two rational enclosures. All three marks are admissible, using $q=(R-1)(1-x^2)/(1+x^2)$, $p=0$, $R>1$. Continuity even allows three nonsingular marks. So the exact mask cannot be inferred from copositivity in general.

[The ledger](bands.csv) fixes determinant root g on each shape (column g), and gives the constant-mask, two-feature and exact single-ratio floors, dropping the last three terms of (3). Its last columns enclose the threshold mass p on mark x, with remaining mass on mark one, for which the two-mark lower floor first falls to .94. Explicitly the floor is
$$
 .14g^2+(1.7-.5g^2)\left[\tfrac23(1-p)^2+2p(1-p)\phi(x)+p^2\phi(x^2)\right].
$$
A threshold of 2 means the floor stays strictly above target throughout. At $g=.7$ and $x=.5$ a cheaper law requires $p>.6204682066598$. At $g=.7$ and $x=.75$ no mixture can work. Every $x>0$ at constant $g>0$ is realized by the preceding q with $R^2=1+g(1+x^2)/(2x)$. At $x=0$, $g>0$ the ledger gives a limit only. These are necessary conditions, not claims of optimal orientations.

## 5. Finite spectral hierarchy with an error budget

Fix the marginal law of $(x,g_X)$. Let $V_*$ be the supremum of $E BN$ over the bounded completely positive masks on these marks with $B\le\phi$. For a finite partition use one nonnegative feature vector per cell, require their Gram matrix to be below the infimum of $\phi$ on each rectangle and maximize the same objective using the actual cell masses and determinant means. Call this maximum $V_n$. This is a finite semialgebraic program for algebraic inputs. With k cells at most $k(k+1)/2$ coordinates suffice by conic Carathéodory, and bounded diagonals give compactness. It is a specification, not an assertion that these large programs have been solved.

For n equal x bins and any determinant refinement, write $g_0$ for the cell-conditional mean of $g_X$. Then
$$
 0\le V_*-V_n\le
 \frac{2}{3} G E|g_X-g_0| + \frac{1.7\cdot(2/3)\cdot1.65}{n}. \tag{5}
$$
Indeed $|w'(r)|=2K'(t)/((1-r)^2K^2)\le(4/3)/.64^2$ since $(1-r)K\ge.64$, hence $|\phi'|<.42$. Average every nonnegative feature in each cell. The new matrix is the rectangle average of B and exceeds the rectangle minimum of $\phi$ by at most $.84/n$. Divide it by $1+1.65/n$ using $\phi\ge.512$. Before rescaling, replacing the determinants by their cell means costs at most the first term of (5) by independence. Rescaling loses at most the second term since $B\le2/3$. For determinant bins of width $R/n$ up to R plus one tail, $E|g_X-g_0|\le R/n+2E[g_X1_{g_X>R}]$. This gives convergence even on unbounded laws. For a finite stationary witness one can use $R=157$ by [63](../../bridge/adj/README.md). A nested sequence of partitions gives monotone maxima.

For finite singleton cells the mask optimum equals the minimum of $E\phi D'$ subject to $D'\ge0$ entrywise and $D'-N$ copositive. Absorb masses into the dual nonnegative Gram via diagonal scaling. The dual cones of entrywise nonnegative and copositive matrices are respectively entrywise nonnegative and completely positive matrices. Strict primal feasibility follows by adding a sufficiently large positive diagonal and a positive constant matrix to N. Finite-dimensional conic duality gives the assertion. For three marks use $g_X=0$ at x zero and $g_X=.7$ elsewhere. Then N is strictly positive, so the failure of the exact mask gives a strict loss below $E\phi N$ for any positive three weights. This specifies the limitation precisely. Actual product matrices retain more restrictions, including (1), angular contacts, packing and independent extension. No particular finite depth is claimed to solve the action.

## Reproduction

[Generator](check.py) · [Independent interpolation, root bisection and attaining pairs](replay.py) · [Lean algebra](Hinge.lean) · [Check](check.log) · [Replay](replay.log) · [Axioms](lean.log).

Run with assertions enabled. The Lean checks cover the pairing identity, scalar charging, completed square, mask multiplication, exact price identity and a row determinant implication. The spectral pairing input and measure arguments are written mathematics.

~~~sh
python3 -B check.py
python3 -B replay.py
lean -j1 Hinge.lean
~~~
