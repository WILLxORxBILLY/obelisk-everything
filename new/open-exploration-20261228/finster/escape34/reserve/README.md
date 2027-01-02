# 228 · The missing positive term in the cubic population bound

[Setup 15](../../support/mixed/README.md) · [Four roots 19](../../support/rank/README.md) · [Cubic trace 30](../../descent/interleaved/README.md) · [Two moments 35](../../boundary/coupling/README.md) · [All coefficients](polars.csv) · [Independent reader](replay.py)

## 1. A joint restriction on every escaping support

Let $X,Y$ be independent trace-four shapes from the **same** law. Use $C=.86Q-.72M^2$ where Q and M are the mean square and mean of the four moduli of product eigenvalues, $L=EC$. For one draw use padded eigenvalues $1+R\pm p,1-R\pm q$ as in 35. Write $g_X=\sqrt{\det X}, G=E g_X,\ t=(p+q)/2,\ z=(1-t^2)_+$. In particular z vanishes for interleaving and is one for balanced shapes.

For a pair, take the nonnegative **square roots** $s_1\ge s_2\ge s_3\ge s_4$ of its four root moduli, including zeros and multiplicities. Define
$$
 \ell=(s_1+s_2-s_3-s_4)/4,\qquad
 \Delta=(s_1-s_4)(s_2-s_3)/4,\quad J=(s_1+s_2)s_4/2,
$$
$$
 c_0=84/53,\quad c_1=4-\frac{168}{24+(29/2)\sqrt6},\qquad
 U=\Delta^2(c_0+c_1 J/\ell^2).
$$
Take U zero at $\ell=0$. This extension is continuous since $0\le\Delta\le\ell^2$. The following bound holds for **every finite-price law**, including independent draws with arbitrary internal dependencies.
$$
 \boxed{ L> \frac{157}{150}-\frac23 E z+\frac18 E[z(1-z)]
       +\frac{(G-2)^2}{40}+\mathbf E U. }\tag{1}
$$
The new quantity is the final expectation. Previously even the entire diagonal could disappear from this part of the argument. In particular any law with price at most $.94$ has
$$
 E U+\frac{(G-2)^2}{40}+\frac18 E[z(1-z)]
 <\frac23 E z-\frac8{75}.
$$
No stationarity assumption enters. Both coefficients of the **pair reserve** are sharp, as separate extremal limits in the form in §2. We do not claim sharpness of the integrated inequality.

## 2. Both trace estimates can spend the same term

For $r_i=s_i^2$ put $w^2=\prod_i s_i=g_Xg_Y$, $F=C-.14w^2$, $D_r=24M+(29/2)\sqrt{e_2(r)}$ and let $h_3$ be the complete homogeneous cubic. Then
$$
 \frac{2Q+8M^2-10w^2}{25}\le F-U,\qquad
 h_3(r)-20w^3\le D_r(F-U). \tag{2}
$$
The left side of the first inequality is nonnegative by AM–GM. To prove (2), regard the four s's as the magnitudes of a **single auxiliary** diagonal matrix with signs $++--$. If $s_2=s_3$ use the old estimates. Otherwise divide the four s's by $\ell>0$ and use homogeneity. Their signed sum is now four. In the trace-four parametrization $\ell=1,\ J=(R+1)(R-1-q)$ and $\Delta=1-((p+q)/2)^2$. The latter identity follows by multiplying the two gaps. This diagonal device evaluates the actual moduli without replacing either member of the physical pair.

Write $d=1+v+w'$ and take the scaled coordinates
$$
 p=2v,\quad q=2w',\quad h=q+u,\quad R=h+d,\qquad u,v,w'\ge0 .
$$
Here the four s's are multiplied by d, hence $s_1,s_2=R+d\pm p$, $s_3,s_4=h\pm q$. This covers all strict middle gaps by choosing $d=1/(1-t)$ in the previous normalized coordinates, then $u=d\,s_4$ before scaling. Now $\ell=d$, $J=(R+d)(h-q)$ and $\Delta=d^2-(v+w')^2$.

For slope b let $W=\prod s_i$, $g_0=(R+d)(h-q/2)$, and write
$$
 T=5300\{d^2F-(c_0d^2+bJ)\Delta^2\},\qquad
 A=T-212d^2(2Q+8M^2-10W),
$$
$$
 B=5300d^2\{h_3-10(3W-g_0^2)g_0\}-24MT .
$$
We have $2W^{3/2}\ge(3W-g_0^2)g_0$ by factoring the difference as $(\sqrt W-g_0)^2(2\sqrt W+g_0)$. Replace negative **coefficients** in B by zero to obtain $B_+$. It suffices to have coefficientwise
$$
 A\ge0,\qquad T\ge0,\qquad N=841 e_2 T^2-4B_+^2\ge0 .
$$
Indeed $B\le B_+\le(29/2)\sqrt{e_2} T$. This proves (2) including all degeneracies.

[check.py](check.py) expands all polynomials over the rationals. It checks at $b=1.1773056>c_1$ where A and T have nonnegative coefficients. Lowering b increases them coefficientwise and decreases B coefficientwise because J and $\Delta^2$ have nonnegative coefficients in these variables. Thus N increases coefficientwise. The only five negative coefficients at the upper slope are exactly zero at $c_1$. Their indices $(u,v,w')$ are $(7,0,0),(7,1,0),(8,0,0),(8,0,1),(8,1,0)$. The program checks that clipping is affine coefficientwise on $[1,b]$, interpolates those quadratic coefficients and evaluates at the radical. [replay.py](replay.py) instead uses Newton identities, two polynomials over the rationals for each expression over $\mathbb Q(\sqrt6)$ and direct signs by squared comparison. It separately reproduces the 845-monomial ledger at the upper rational slope. No floating optimizer enters.

For tightness use $s=(1+R,1+R,R-1,R-1)$ with $x=R^2\ge1$. These occur at actual balanced self pairs. The available cubic remainder is
$$
 F-\frac{h_3-20w^3}{D_r}
 =4x-\frac{168x^2+48x+40}{24(x+1)+(29/2)\sqrt{6(x+1)^2-8x}} .
$$
It equals $84/53$ at one, and divided by x tends to $c_1$. Since $J=x-1$ and $\ell=\Delta=1$, increasing either coefficient fails.

## 3. Transfer to populations

Triangularization bounds the actual symmetric square and cube product traces by $2Q+8M^2$ and $h_3$ respectively. As in [30 §2](../../descent/interleaved/README.md), Cauchy on the matrix and on its exterior square gives $D_r\le\sqrt{D_XD_Y}$ with $D_X=24\tau(X^2)+(29/2)\sqrt{e_2(X^2)}$. Hence the two inequalities of [35 §2](../../boundary/coupling/README.md) hold with F replaced simultaneously by $F-U\ge0$. Their local weights are nonnegative with combined coefficient at most one by Cauchy. The remainder of 35 therefore bounds $L-EU$ exactly as it bounded L, including the $G\ge3$ branch since $C-U\ge.14g_Xg_Y$. The strict margin survives via the uniform slack of that certificate. Bounded restrictions exhaust arbitrary laws by monotone convergence on the unnormalized integrals, using $0\le U\le C$. This proves (1). The same replacement applies to [232](../tail/README.md).

## 4. Mixed spectra with arbitrarily many exceptional orientations

A common ordered plane means a shared two-dimensional positive block with complementary negative block, null slots allowed. Write the smaller and larger positive magnitudes as $a,A$ and the larger and smaller negative magnitudes as $b,B$. For $t<1$ one has $a>b$. Suppose X and Y share this plane, both with $t<1$. Their product roots are nonnegative, and
$$
 \Delta^2\ge z_X z_Y . \tag{3}
$$
Indeed the larger two roots are those of the positive block since $s_2\ge\sqrt{a_X a_Y}>\sqrt{b_X b_Y}\ge s_3$. We also have $s_1\le\sqrt{A_X A_Y}$ and $s_4\ge\sqrt{B_X B_Y}$. The two block determinants fix $s_1s_2$ and $s_3s_4$. Thus $s_1s_3+s_2s_4$ is maximized at the aligned extremes by monotonicity of $x+c/x$ for $x\ge\sqrt c$, taking $x=s_1s_3$ and c the product of the s's. The zero cases follow by continuity. This minimizes $4\Delta$. At those extremes apply
$$
 \sqrt{ad}-\sqrt{bc}\ge\sqrt{(a-b)(d-c)}\qquad(a\ge b\ge0,\ d\ge c\ge0)
$$
to both gaps. The difference of the squared sides is $(\sqrt{ac}-\sqrt{bd})^2$. Use $(A-B)(a-b)=4z$ to obtain (3).

If both sites have $B/A\ge r$, then $s_4/s_1\ge r$. With $m=(s_1+s_2)/2$ we have $2\ell\le m-s_4$ and $J=ms_4$, hence $J/\ell^2\ge4r/(1-r)^2$. Define $h(r)=c_0+4c_1r/(1-r)^2$.

Partition only part of the probability into k groups of sites with $t<1$, each on its own ordered plane and satisfying its own lower ratio $r_i$. Allow arbitrary internal orientations, singularities where permitted, radii, splits, probabilities and dependencies. Let $x_i$ be the integral of z on group i and y the integral on the ungrouped remainder. Equations (1) and (3) give
$$
 \boxed{ L>157/150-2y/3+\sum_i\left(h(r_i)x_i^2-2x_i/3\right)
 \ \ge\ 157/150-2y/3-\sum_i\frac1{9h(r_i)}. } \tag{4}
$$
This restricts every partition of every candidate, since the actual measure has the indicated product masses. In particular allow the entire remainder on $d=(a-b)_+/(a+b)\le\epsilon$ with $0/0=0$. At $L\le.94$, [35 §4](../../boundary/coupling/README.md) gives $E[\tau(X^2)-1]<8$ so $y\le8\epsilon$ even when that remainder has almost all the mass. Each row below contradicts $L\le.94$.

| Ordered planes allowed on the remaining sites | Minimum $B/A$ there | $\epsilon$ on the arbitrary tail | Lower bound under the contradiction hypothesis |
|---:|---:|---:|---:|
| 1 | 0 | $1/160$ | $17827/18900$ |
| 2 | $1/9$ | $1/1000$ | $40407554303/42875372250$ |
| 3 | $11/50$ | $1/2000$ | $3122847699/3312964750$ |

These are rational bounds using $c_1>1.1773$. They are implications under the stated price hypothesis. In particular the first allows a completely arbitrary singleton core with no radius or splitting qualification.

## 5. Where the bound stops

For W all distinct pairs have constant root modulus so $U=0$ there. On a diagonal $\ell=\Delta=1,J=1$. The resulting term is $(c_0+c_1)/10$. For D the corresponding payment is $(c_0+3c_1/2)/16$. Neither saturates (1), even including G. The global bound still permits spread-out nonmodel populations. Computation of U uses product roots, which are supplied geometric data and cannot be recovered merely by counting comparison labels.
