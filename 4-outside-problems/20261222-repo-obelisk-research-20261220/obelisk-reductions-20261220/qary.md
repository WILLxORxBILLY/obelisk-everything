# Wyner common information of a noisy sum on a finite abelian group

## Statement

Let $G$ be a finite abelian group of order $q\ge2$, $m=q-1$, $n\ge2$ an integer, and $0\le t\le1$. On $G^n$ take the source

$$
P_t(x)=q^{-n}\left(1-t+qt\,\mathbf 1_{\{\sum_i x_i=0\}}\right).
$$

Thus the source mixes independent uniform draws with uniform draws conditioned on a zero sum. For $G=\mathbb Z/3\mathbb Z$ the factor in parentheses is $1+2t\cos(2\pi\sum_i x_i/3)$. Define $C_W$ as the infimum of $I(X_1,\ldots,X_n;W)$ over all mixtures of product laws giving $P_t$. The coordinates must be mutually independent given $W$. Use nats and $0\ln0=0$.

Put $U$ uniform on $G$ and $p_r=(1-r)U+r\delta_0$ for $0\le r\le1$. Define

$$
f(r)=D(p_r\Vert U)
=\frac{(1+mr)\ln(1+mr)+m(1-r)\ln(1-r)}q,

$$
$$
g(u)=f(u^{1/n}).
$$

**Theorem.** With $\phi$ the greatest convex minorant of $g$ on $[0,1]$,

$$
\boxed{C_W(P_t)=n\phi(t)-f(t).}
$$

For $(q,n)=(2,2)$, $\phi=g$. Otherwise there is a unique $a\in(0,1)$ satisfying $a f'(a)=n f(a)$. Write $\tau=a^n$. Then

$$
\phi(t)=
\begin{cases}
t f(a)/\tau & 0\le t\le\tau,\\
f(t^{1/n}) & \tau\le t\le1.
\end{cases}
$$

For $n=2$, $q>2$, one has $a=(q-2)/(q-1)$. In particular the ternary pair switches at $t=1/4$. In all cases $C_W(P_0)=0$ and $C_W(P_1)=(n-1)\ln q$. The parameter restriction excludes negative correlations. The theorem concerns the Wyner mutual-information objective, distinct from minimizing the entropy of an exact synthesis seed.

## Relation to earlier results

The many-variable definition is that of [Liu, Xu and Chen](https://arxiv.org/abs/1010.3613). For two variables, relabeling $X_2$ by inversion gives the symmetric diagonal source. [Witsenhausen (1976)](https://epubs.siam.org/doi/10.1137/0131026) gives a two-variable bound in terms of the maximum permuted trace and identifies equality families. The argument here treats the pair directly. The extremal inequality on ordinary probability vectors used below is [Sakai and Iwata, Theorem 1, equation (271)](https://arxiv.org/pdf/1601.07678#page=24). The additional step for $n\ge3$, $q\ge4$ is to control the average of the $n$th powers of the nonconstant Fourier magnitudes, which need not be equal. These references establish context, without a priority claim for this theorem.

## Shape of the convex minorant

Write $d=(1+mr)(1-r)$. Then

$$
f'(r)=\frac m q\ln\frac{1+mr}{1-r},\qquad f''(r)=\frac m d .
$$

For $0<r<1$, $g''(r^n)$ has the sign of $J=r f''-(n-1)f'$. Differentiating gives

$$
J'=\frac m{d^2}\big[(2-n)+(1-n)(m-1)r+nmr^2\big].
$$

In the binary pair case $J'>0$ and $J(0)=0$. Otherwise the quadratic is negative just right of zero, has only one positive root and is positive at one. Thus $J$ first decreases and then increases to $+\infty$, with one interior zero. Since $(r f'-n f)'=J$, the same decrease and increase argument gives the unique interior root $a$ above. The ratio $f(r)/r^n$ decreases up to $a$ and increases thereafter. The chord from zero to $(\tau,g(\tau))$ therefore lies below $g$ and joins it tangentially in its strictly convex region. Convexity bounds every minorant by this chord on the first interval. Substitution gives the stated root for $n=2$. In every case $\phi$ is strictly increasing.

## Conditional products and Fourier moments

For a distribution $p$ let $\widehat p(\chi)=\sum_x p(x)\chi(x)$, where $\chi$ ranges over the $q$ characters of $G$. Define

$$
M_j(p)=\frac1m\sum_{\chi\ne1}|\widehat p(\chi)|^j,\qquad D(p)=\ln q-H(p).
$$

We prove below the single-distribution inequality

$$
D(p)\ \ge\ \phi(M_n(p)). \tag{1}
$$

For a mixture component with marginals $p_i$, conditional independence makes the character expectation of the sum equal to $\prod_i\widehat p_i(\chi)$. Under $P_t$ that expectation is $t$ for each $\chi\ne1$. Taking real parts and applying the arithmetic-geometric mean inequality gives

$$
t\le \mathbb E_W\frac1n\sum_i M_n(p_i).
$$

The sum has law $p_t$ and each sum fiber is uniform, so $H(P_t)=n\ln q-f(t)$. By (1), Jensen's inequality and monotonicity,

$$
I(X_1,\ldots,X_n;W)
=\mathbb E_W\sum_i D(p_i)-f(t)
\ge n\phi(t)-f(t).
$$

For attainment, draw a shift vector $S$ uniformly on $\sum_i S_i=0$. Given $S$, draw independently with laws $p_r(\cdot-S_i)$. Averaging produces $P_{r^n}$ because the noise sum has all nonconstant Fourier coefficients $r^n$ and the shifts make each sum fiber uniform. Use $r=t^{1/n}$ on the curved piece. On the linear piece use this construction with $r=a$ and probability $t/\tau$, and a single independent uniform component otherwise. Include the branch and active shifts in $W$. The cost is exactly the lower bound.

## Reduction to minimizers of a scalar objective

Fix $\lambda\ge0$. The continuous function

$$
L_\lambda(p)=D(p)-\lambda M_n(p)
$$

attains a minimum on the simplex. We show that every minimizer is a translate of some $p_r$. Since $M_n(p_r)=r^n$, this implies

$$
D(p)\ge\lambda M_n(p)+\min_{0\le u\le1}\big[g(u)-\lambda u\big].
$$

Taking the supremum over $\lambda\ge0$ gives (1), since the increasing convex minorant has nonnegative supporting slopes on the interior. At $M_n=0$ the assertion is immediate. At $M_n=1$ all character magnitudes are one and Parseval forces a point mass.

For $n=2$, Parseval gives $M_2=(q\sum_x p(x)^2-1)/m$. For $q=2,3$ and any $n$, the nonconstant magnitudes coincide, hence $M_n=M_2^{n/2}$. In all these cases the objective is a constant plus $\sum_x p(x)\ln p(x)-F(\sum_x p(x)^2)$ for a smooth increasing function away from the uniform point, allowing $F$ constant at $\lambda=0$. A minimizer has full support since moving mass $\eta$ from a positive atom to a zero atom adds $\eta\ln\eta+O(\eta)$ to the objective. At a nonuniform minimizer stationarity makes $\ln p(x)-2F' p(x)$ constant. There are at most two distinct values. At the larger of two roots $b$ one has $1/b-2F'<0$. If two atoms have this value, transferring mass between them has negative second derivative, since the first derivative of the sum of squares is zero in that direction. This excludes a repeated larger root and proves the claim in these cases.

## Locating a minimizer when $q\ge4$ and $n\ge3$

Throughout the remaining argument write $k=n-1\ge2$, $m=q-1\ge3$ and $\ell=q\ln q/m$. Fix a nonuniform minimizer $p$ which is not a point mass and abbreviate $M=M_n(p)$, $H=H(p)$. Then $0<M<1$. Comparison with the uniform and point-mass competitors respectively yields

$$
\ln q-H\le \lambda M,\qquad \lambda(1-M)\le H.
$$

Eliminating $\lambda$ gives $H\ge\ln q(1-M)$.

Let $h(s)=-s\ln s-(1-s)\ln(1-s)$ and choose the unique $0<e<m/q$ with

$$
H=H_*(e)=h(e)+e\ln m .
$$

This is the entropy of $(1-e,e/m,\ldots,e/m)$. Here $e$ is an entropy parameter. The actual probability outside a heaviest atom is denoted by $\varepsilon$ later.

With $\alpha=(k+1)/k$, the finite Hausdorff–Young inequality has the normalization

$$
\left(\frac1q\sum_\chi|\widehat p(\chi)|^{k+1}\right)^{1/(k+1)}
\le \left(\sum_x p(x)^\alpha\right)^{1/\alpha}.
$$

Indeed the transform from counting measure to uniform measure has norm at most one from $\ell^1$ to $\ell^\infty$ by the triangle inequality, and is isometric on $\ell^2$ by Parseval. Interpolation gives the displayed bound. By the fixed-entropy maximum of the $\ell^\alpha$ norm in [Sakai and Iwata, Theorem 1](https://arxiv.org/pdf/1601.07678#page=24), the right side is at most the norm of $(1-e,e/m,\ldots,e/m)$. Raising to $k+1$ yields

$$
\frac{1+mM}{q}\le A(e)
=\left((1-e)^{1+1/k}+m^{-1/k}e^{1+1/k}\right)^k .
$$

Consequently

$$
H_*(e)\ge \ell(1-A(e)),\qquad
\lambda\le\frac{m H_*(e)}{q(1-A(e))}. \tag{2}
$$

The next two sections establish the quantitative implication

$$
e<e_0=\min\left\{\frac1{2q},\frac1{k(k+1)\ell}\right\}. \tag{3}
$$

## Why the scalar inequality crosses only once

The function $B(e)=H_*(e)-\ell(1-A(e))$ vanishes at $0$ and $m/q$. We show that it has exactly one interior zero, crossing from positive to negative. Set

$$
s=\frac1k\ln\frac{m(1-e)}e,\qquad y=\exp(-s),\qquad
P_j=\frac m{\exp(js)+m}.
$$

Then $e=P_k$ and $s$ decreases from infinity to zero as $e$ increases. Since $A=(1-e)(1-e+ey)^k$, differentiating the original power sum gives

$$
\frac{d(1-A)}{de}=(k+1)(1-y)(1-e)(1-e+ey)^{k-1}>0.
$$

Put $R=dH_*/d(1-A)$, so

$$
R=\frac{ks}{(k+1)(1-y)(1-e)(1-e+ey)^{k-1}}.
$$

The logarithmic derivative with respect to $s$ is

$$
\frac{d\ln R}{ds}=L-e-(k^2-1)\Delta,\qquad
L=\frac1s-\frac1{\exp(s)-1},\qquad \Delta=e-P_{k+1}.
$$

For example the $s$-dependent factor apart from $s/(1-y)$ is $(1+m\exp(-ks))^k/(1+m\exp(-(k+1)s))^{k-1}$. We have $0<L<1/2$ by $\exp(s)>1+s$ and $\tanh(s/2)<s/2$. Also $L'+L^2\ge0$, equivalent to $s\ge2\tanh(s/2)$.

For $e\ge1/2$ the derivative of $\ln R$ is negative. For $1/5\le e\le1/2$ use

$$
\Delta=\frac{e(1-e)(1-y)}{1-e+ey}\ge e(1-e)(1-y).
$$

If $ks\ge c>0$, then $(k^2-1)(1-y)\ge3(1-\exp(-c/2))$. Indeed $(k^2-1)(1-\exp(-c/k))$ increases for $k\ge2$ by differentiation and $\exp(c/k)-1\ge c/k$. The three ranges below give lower bounds for $e+(k^2-1)\Delta$, each strictly above $1/2$.

| Range of $e$ | Lower bound on $ks$ | Lower bound on $e+(k^2-1)\Delta$ |
|---|---|---|
| $[1/5,1/4]$ | $\ln9$ | $1/5+3(4/25)(1-1/3)$ |
| $[1/4,3/10]$ | $\ln7$ | $1/4+3(3/16)(1-1/\sqrt7)$ |
| $[3/10,1/2]$ | $\ln3$ | $3/10+3(21/100)(1-1/\sqrt3)$ |

For $e<1/5$ we have $ks>\ln12$. Using $P_{k+1}<e$ gives

$$
\begin{aligned}
(\ln\Delta)'&=-k(1-e)+(k+1)P_{k+1}+\frac1{\exp(s)-1}\\
&<-\frac35 k+\frac15+\frac{k}{\ln12}-L<-L\le(\ln L)' .
\end{aligned}
$$

Also $(\ln e)'=-k(1-e)<-L$. Thus both $e/L$ and $\Delta/L$ decrease strictly to zero with increasing $s$ in this range. The sign of $(\ln R)'$ changes exactly once, from negative to positive. Therefore $R$ has a unique minimum.

At $e\downarrow0$ we have $R\to\infty$, and at $e\uparrow m/q$ we have $R\to qk/(k+1)>\ell$. The latter follows from $\ln(m+1)/m\le\ln4/3<2/3$. Since $B$ vanishes at both endpoints and its derivative has the sign of $R-\ell$, the minimum of $R$ must be below $\ell$. The derivative signs in increasing $e$ are successively positive, negative, positive. Hence $B$ crosses zero once in the interior as asserted.

## An explicit test point for the crossing

Put $y_0=(e_0/[m(1-e_0)])^{1/k}$ and

$$
B_0=1+(1-e_0)k(1-y_0)\left(1-\frac{k-1}{2}e_0\right).
$$

For $0<e\le e_0$, the identity $A=(1-e)(1-e(1-y))^k$ implies

$$
1-A\ge e B_0,\qquad
H_*(e)\le e\left[\ln(m/e)+1-e/2\right]. \tag{4}
$$

For the first inequality use $1-(1-u)^k\ge ku-k(k-1)u^2/2$ at $u=e(1-y)$ and $y\le y_0$. For the second use $-(1-e)\ln(1-e)\le e-e^2/2$ by the logarithmic series. We will prove

$$
\ell B_0>\ln(m/e_0)+1-e_0/2. \tag{5}
$$

This gives $B(e_0)<0$, proving (3) by (2) and the single crossing.

To check (5) uniformly, put $V=\ln(m/e_0)$, $z=V/k$. Its left side minus right side is bounded below by

$$
F(m,k)=\ell-V-1+(k\ell-1/2)(1-\exp(-z))-\frac1{k(k+1)}.
$$

Indeed $(1-e_0)(1-(k-1)e_0/2)\ge1-(k+1)e_0/2$ and $k(k+1)\ell e_0\le1$. Moreover

$$
y_0-\exp(-z)
=\exp(-z)\big((1-e_0)^{-1/k}-1\big)
\le\frac{e_0}{k(1-e_0)},
$$

by concavity of $x^{1/k}$. The resulting loss after multiplication by $k\ell-1/2$ is at most $\ell e_0\le1/[k(k+1)]$, since $\ell e_0\le1/(2k)$.

For fixed $m$, extend $k$ to real $k\ge2$. On either smooth branch of $V=\ln m+\ln\max\{2q,k(k+1)\ell\}$ put $b=\partial_k V$. Then $b=0$ or $b=1/k+1/(k+1)\le5/6$. Since $V\ge\ln(18\ell)>\ln33>2$, we have $z\ge b$. Differentiation gives

$$
\partial_k F=
\ell[1-(1+z-b)\exp(-z)]-b+
\frac{z-b}{2k}\exp(-z)+\frac{2k+1}{k^2(k+1)^2}.
$$

The first two terms together are at least $\ell(1-\exp(-b))-b\ge0$, since $(1+z-b)\exp(-z)\le\exp(-b)$ and $\ell\ge4\ln4/3>1+5/6$, with $1-\exp(-b)\ge b/(1+b)$. Hence $F$ increases with $k$, including across the continuous branch transition.

For $m\ge10$ and $k=2$, differentiate with respect to $\ln m$. Then $\ell'=1-\ln q/m$, $0<V'\le2$, and

$$
F'\ge(1-\ln q/m)(3-2\exp(-V/2))-2>0 .
$$

Indeed $V\ge\ln220$ and $\ln q/m\le\ln(11)/10$. These monotonicities leave the following finite checks. Each entry is a strict lower bound, rounded down.

| Quantity | $m$ in order | Lower bounds |
|---|---|---|
| $F(m,2)$ | $5,6,7,8,9,10$ | 0.143, 0.272, 0.342, 0.408, 0.471, 0.530 |
| $F(m,3)$ | $3,4$ | $0.367,\ 0.687$ |
| $\ell B_0-V-1+e_0/2$ at $k=2$ | $3,4$ | $0.016,\ 0.181$ |

For a rational verification of the table, evaluate $\exp(-z)$ as $(e_0/m)^{1/k}$. Enclose the square and cube roots of the indicated numbers in $[0,1]$ by 50 bisections with rational power comparisons. For logarithms of positive rational endpoints $x$, scale by $2^j$ so $w=x/2^j\in[1,2]$ and use $\ln x=j\ln2+\ln w$. For $v=(w-1)/(w+1)$ the first 20 terms $2\sum_{i=0}^{19}v^{2i+1}/(2i+1)$ bound $\ln w$ from below with error at most $2v^{41}/[41(1-v^2)]$. The same bounds apply to $\ln 2$. Using interval endpoints throughout gives the stated strict inequalities. This completes (5).

## The tail of an optimizing distribution is uniform

Translate a heaviest atom of $p$ to zero and set $\varepsilon=1-p(0)$. From (3),

$$
H=H_*(e)< H_*(1/(2q))
\le\frac{1+\ln(2q^2)}{2q}
\le\frac{1+\ln32}{8}<\ln2 .
$$

Since $H\ge-\ln p(0)$, we have $\varepsilon<1/2$. Also $H\ge h(\varepsilon)$ by grouping the tail. Because $e<1/(2q)$,

$$
h(2e)-h(e)\ge e\ln\frac{1-2e}{2e}>e\ln m.
$$

Thus $h(\varepsilon)\le H<h(2e)$ and $\varepsilon<2e$. Combining (2), (4), and (5),

$$
\begin{aligned}
\frac{\lambda\varepsilon k(k+1)q}{2m}&<
\frac{k(k+1)e[\ln(m/e)+1-e/2]}{B_0}\\
&\le\frac{k(k+1)e_0[\ln(m/e_0)+1-e_0/2]}{B_0}
\\ &<k(k+1)e_0\ell\le1. \end{aligned}\tag{6}
$$

Here $u[\ln(m/u)+1-u/2]$ is increasing on $(0,e_0]$ since its derivative is $\ln(m/u)-u>0$.

Let $p^*$ have mass $1-\varepsilon$ at zero and $\varepsilon/m$ elsewhere, and write $\delta=p-p^*$. The difference has zero sum and $\delta(0)=0$. If $v$ is the conditional law on the tail, Pinsker's inequality in nats gives

$$
D(p)-D(p^*)=\varepsilon D(v\Vert U_m)
\ge\frac{\|\delta\|_1^2}{2\varepsilon}
\ge\frac{\|\delta\|_2^2}{\varepsilon}.
$$

For the last step the positive and negative parts each have mass $\|\delta\|_1/2$, so their squared norms sum to at most $\|\delta\|_1^2/2$.

All the nonconstant coefficients of $p^*$ equal $r=1-q\varepsilon/m$. The Hessian of $z\mapsto |z|^{k+1}$ on the complex unit disk, viewed as a real plane, has operator norm at most $k(k+1)$ by radial differentiation. Every line segment between the two probability transforms stays in this disk. The linear terms in Taylor's formula cancel on summing, since $\sum_{\chi\ne1}\widehat\delta(\chi)=q\delta(0)-\sum_x\delta(x)=0$. Parseval therefore yields

$$
M_n(p)-M_n(p^*)\le\frac{k(k+1)}{2m}\sum_{\chi\ne1}|\widehat\delta(\chi)|^2
=\frac{k(k+1)q}{2m}\|\delta\|_2^2.
$$

By (6), $L_\lambda(p)>L_\lambda(p^*)$ unless $\delta=0$. This proves that every minimizer is a translate of $p_r$, and completes (1) and the theorem.

## Equality and the number of distinct components

For $0<t<1$ choose a supporting slope of $\phi$ at $t$. Equality in the bound forces each marginal in almost every component to minimize $L_\lambda$. Thus each is a translate of $p_r$ at a contact point $r^n$ of $g$ with the supporting line. On the linear piece the only choices are $r=0,a$. Beyond the join the only choice is $r=t^{1/n}$. In the strictly convex binary pair case there is only the latter choice.

Equality in the arithmetic-geometric mean inequality forces all radii within a component to coincide. Equality in taking real parts forces $\chi(\sum_i S_i)=1$ for every nonconstant character on each positive-radius component, hence the shifts sum to zero. The positive-radius probability is $t/\tau$ on the linear piece and one on the curved piece. At the join this forces all components active. For a common positive radius the conditional shift law is uniquely determined, since convolution with $p_r^{\otimes n}$ has no zero Fourier coefficient. The uniform shift law on the zero-sum subgroup already gives the desired source, so it is the unique such law.

After merging identical components, there is one at $t=0$, exactly $1+q^{n-1}$ for $0<t<\tau$ when a chord exists, and exactly $q^{n-1}$ otherwise for $t>0$. At $t=1$ every product law supported on the zero-sum fiber must be a point mass, giving the same count directly. These are counts for mutual-information optimizers. They do not determine the fewest product terms in an unconstrained decomposition.
