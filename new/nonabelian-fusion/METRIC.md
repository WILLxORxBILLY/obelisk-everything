# A sharp estimate on the root cylinder

[MetricExtension.lean](MetricExtension.lean) strengthens the one-variable argument in [Variation §3](VARIATION.md). It separates the local Hodge identities from their analytic consequences. The method is a scalar Ahlfors–Schwarz comparison on a periodic strip. No priority claim is intended.

Let $w=x+iy$, $s=\exp(-w)$, $x>0$. The pullback of the squared Hilbert–Schmidt norm of the lowering coefficient is $E(x,y)=|s|^2 E_s(s)$. On a punctured root disk it is periodic in $y$ with period $2\pi$. Let $K>0$ bound the squared Hilbert–Schmidt norm of a grading operator $J$ increasing by one in the lowering direction. Then

$$
 |s|^2\log^2(1/|s|) E_s(s)\le K/2 .
$$

At nine with the graded ranks $1,6,10,4$, centering the grading at $38/21$ gives $K=278/21$, hence the upper bound $139/21$. The constant improves the elementary disk estimate of Variation by a factor of four. It is sharp at the level of the scalar differential inequality. This does not assert sharpness for the Fibonacci variation.

## 1. From graded curvature to the scalar inequality

Work where $E>0$. In the Hilbert–Schmidt space at the center take $v=A/\sqrt E$ for the coefficient in $w$, and use that same **constant** normalization for the local holomorphic section. Put $m=[v,v^*]$ and $L(X)=[X,v]$. The identities used by Cusp.commutator are

$$
 L(J)=v,\quad \langle X,m\rangle=\langle L(X),v\rangle\quad(X=J,m),
 \qquad Rv=-E L(m).
$$

The middle identity follows by cyclicity of the trace. The last uses the curvature on endomorphisms induced by $-[A,A^*]$. Cauchy–Schwarz gives $1\le K\|m\|^2$, while $-\operatorname{Re}\langle Rv,v\rangle=E\|m\|^2$. The axis derivatives from [Chern.Sample](Chern.lean) and differentiation of the logarithm give

$$
 \Delta\log E \ge 4E/K .
$$

The nonnegative summand discarded is four times the squared perpendicular derivative of the normalized section. Cusp.fromAxes constructs Cusp.Energy from the pointwise graded identities, metric differentiation data and local equalities of the normalized section norms with the axis restrictions of $E/E(x,y)$. Only germs at the chosen point enter. There is no logarithm condition at a zero of E.

## 2. The sharp strip comparison

Assume more generally $\Delta\log E\ge CE$ at positive values with $C>0$. On $0<l<t<R$ maximize $E(x,y)(x-l)^2(R-x)^2$ on the compact strip modulo periods. If $E(t,u)>0$ the maximum occurs at an interior x. Periodicity allows the second derivative test even at the angular seam. At the maximum,

$$
 CE(x,y)\le 2/(x-l)^2+2/(R-x)^2.
$$

Multiplying through and comparing with $(t,u)$ gives

$$
 CE(t,u)(t-l)^2(R-t)^2\le 2(R-l)^2.
$$

Set $R=t+1/l$, multiply by $l^2$ and let $l\downarrow0$. This gives $CE(t,u)t^2\le 2$. Cusp.schwarz proves the estimate with actual real derivatives and Cusp.saturated verifies the equality case $E=2/(Cx^2)$. In the Hodge application $C=4/K$.

## 3. The positive metric needs no inner boundary value

For a nonzero single-valued flat vector, let $f$ be its positive squared metric. In an orthonormal frame write $v$ for the vector, $w=Av$, $z=A^*v$, $a=\langle v,w\rangle=\langle z,v\rangle$. The Hodge input in Cusp.metric consists of the scalar jet identities

$$
 f=\|v\|^2,\qquad f_x=-4\operatorname{Re}a,\quad f_y=4\operatorname{Im}a,
 \quad \Delta f=8(\|w\|^2+\|z\|^2),\qquad \|w\|^2\le Ef.
$$

Cusp.pairing applies both Cauchy–Schwarz bounds. For $U=\log f$ the formal proof deduces $\Delta U\ge0$ and $xU_x\le \sqrt{32/C}$. Fix $l>0$ and $M$ bounding U on $x=l$. If $U(t,u)>M$, choose $\epsilon>0$ so $\epsilon t<U(t,u)-M$. Take $R>t$ with $\epsilon R>2\sqrt{32/C}$. The periodic function

$$
 U(x,y)-\epsilon x+\epsilon x^2/(4R)
$$

has a maximum on the closed cylinder $[l,R]$. It cannot be on the left by the chosen strict excess. Its x derivative on the right is strictly negative, excluding a right maximum. Its Laplacian is strictly positive, excluding an interior maximum. Thus $U\le M$ throughout. Cusp.uniform checks the one-sided derivative argument as well as the interior test. No finite radial length or limit for f is used. Single-valuedness matters. For example $U=y$ on the universal cover has zero Laplacian and zero radial derivative but no finite maximum on a full angular orbit.

## 4. From angular speed to analytic extension

Use the ambient real normed space of tuples of ordinary orthogonal projectors for flag coordinates. Assume the squared angular speed in this space is at most $DE$ for all sufficiently large x. Then any two values on a circle differ by at most $2\pi\sqrt{2D/C}/x$, by the real mean value inequality applied between their principal arguments. Cusp.oscillation proves this implication in the form of shrinking oscillation on the punctured disk. Cusp.extend calls [RootExtension.shrink](Removable.lean), obtaining a limiting point in the compact range closure and an analytic coordinate extension.

The formal conclusions require local Hodge data for the actual flat system. The global variation, realization of the Chern and flat jets, uniform comparison of the positive metric and its inverse with an ambient metric, compactness of the polarized flag range, the speed estimate in ambient coordinates and the holomorphic windows remain geometric inputs. The one-variable estimates do not themselves prove joint analytic extension in multiple variables.
