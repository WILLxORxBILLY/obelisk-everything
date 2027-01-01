# The exact price in axial depth

## How shallow can the two complements be?

In the signed product bank of [the local theorem](Return.md), let both side depths be positive and at most $E$, $0<E\le1$. Allow real unit leaves and generated sides of arbitrary finite level, with no scaling gate. This price is exact for the original shared-middle **double use**. Keep $t=d/r$ and $w=\sqrt{1-t^2}$. Set
$$
 Z=\begin{cases}1&E\ge w,\\ w E+t\sqrt{1-E^2}&E<w,\end{cases}
 \quad c_*=\frac{2t}{E+\sqrt{E^2+8t^2}},
 $$
$$
 z=\min\{Z,\sqrt{1-c_*^2}\},\quad p=E+t\sqrt{1-z^2}.
$$
Then the criterion is
$$
                 \boxed{\quad 2 k^3 r\, z p\ \ge 1 .\quad}
$$
For both side depths strictly below the present positive $d$, evaluate at $E=d$ and require **strict** inequality. For strictly below unit, do the same at one. For a *given* bank use the attained line test. A bound on a possible value does not ensure an instrument for selecting it.

**Upper bound.** Write the first side as $(e,x,z_1)$ and the second as $(f,X,-z_2)$ with positive $z_i$. The two factors $p_1=e-tx$ and $p_2=f-tX$ satisfy
$$
 wz_i\le |p_i|\le E+t\sqrt{1-z_i^2}.
$$
The lower bound is precisely the intermediate exterior test. The right side is nonincreasing and the left nondecreasing. Solving gives $z_i\le Z$ with the indicated branch. Write $z_i=\sin a_i$, $0<a_i\le\arcsin Z$. The return multiplier divided by $k^3r$ is
$$
 p_1 z_2+p_2 z_1\le E(\sin a_1+\sin a_2)+t\sin(a_1+a_2).
$$
At fixed sum the right side is maximized by equal angles. The unrestricted maximum in the quadrant satisfies $E\cos a+t\cos(2a)=0$, giving $c_*$. Clipping to the feasible interval gives the displayed bound. This includes alternatives with one negative $p_i$.

**Sufficiency including both caps.** Let $c=\sqrt{1-z^2}$ and $b=(2 k^3 r z p)^{-1/2}\le1$. The desired sides are the coefficient targets $(bE,-bc,\pm bz)$. The two intermediate depths equal $krbz$, and their squared radii are
$$
                 \frac r{2k}\left(P+\frac{t^2}{P}\right),\qquad P=p/z.
$$
If the exterior bound binds, $P=w$. Optimality at the restricted endpoint gives $pc\ge t z^2$, hence $wc\ge t z$, $z\le w$ and $t\le z$ by the formula for $Z$ on this branch. Thus $P+t^2/P\le2$. This branch includes $t=0$ where $z=E$ and $P=1$.

Otherwise $pc=t z^2$, $z\ge1/\sqrt2$ and $c\le z$. For $t>0$, $P=t z/c\ge t$, and $P=E/z+tc/z\le\sqrt2+1$. Thus $P+t^2/P\le2+\sqrt2<2k$. Both cases give legal first results and the multiplier is exactly one.

The scalar $b$ is a parameter of a preparation, **never** an instruction to shrink an existing product. The sides have positive depth and radius at most one, so the [real inverse](../native/README.md#recovering-the-frontier) makes each from unit leaves in at most three levels. Explicitly with $s=r_{\rm target}^2,\ D=d_{\rm target}^2,\ Y=1-1/(4k^2)$, use two equal-radius first crosses of squared radius $l$ and squared slope $y=1-l/(4k^2)$. Solve
$$
 4k^2 l^2 y^2 D-4k^2 l^2 y s+s^2=0.
$$
At $l=0$ the value is positive. When nonpositive at one, a root in $(0,1]$ works by choosing relative cosine $1-s/(2k^2l^2 y)$, which the equation places in $[-1,1]$. The sine has the positive orientation. Otherwise use $l=1$ and vary $y$ from $1/2$ to $Y$, starting nonpositive since $D\le s\le1$. Each required wall input satisfies the previous two-level inequality $y\le1-1/(4k^2-1)^2$. Orient leaves for the desired azimuth.

The test function increases strictly and continuously with $E$ by its maximization formula. The least depth budget is the unique positive root when the function goes from below one to at least one. If its limit at zero is already at least one, the infimum is zero and unattained. This limit divided by $k^3r$ is $2wt^2$ for $t\le1/\sqrt2$ and $t$ otherwise. Thus even an arbitrarily shallow complement need not be replaceable by zero.

## The disk without an inferred normalization

At $d=0$ the criterion reduces to $2 k^3 r E^2\ge1$. In the archived coordinates $B=(0,0,-R)$, a side $(e,u,v)$ gives $K(B,Q)=(-kRu,-kRe,0)$. **One** continuation needs $0<-u\le e$ and $kRe\le1$. In the counted convention the last test is exactly $e\le\sqrt3/(4R)$. It is an upper bound. Scale recovery imposes a lower bound as well.

In the frame $B=(0,R,0)$ the complete double test on two specified depths $e,f$ with free real directions is
$$
 0<e,f\le\min(1,1/(kR)),\qquad ef\ge1/(2k^3R).
$$
Indeed $z_1\le e,\ z_2\le f$ and the required sum is $e z_2+f z_1=1/(k^3R)$. Choose both ratios $z_1/e,z_2/f$ equal to $1/(2k^3Ref)$ and use null sides at those depths. These are generable, with a leaf at depth one. A prescribed side can even be a **first cross** up to depth $\sqrt{1-1/(4k^2)}$, since first depth $a\sqrt{1-a^2/(4k^2)}$ traverses this range, leaving enough spatial radius to choose the required $z_i$. The minimum common budget $E_*=1/\sqrt{2k^3R}$ is within first reach throughout $R>1/k$, and zero levels never work there.

At $R=1/\sqrt2$ counted, $E_*^2=3\sqrt6/128$ and the upper squared depth is $3/8$. Choose $e=f=E_*$ and $z_1=z_2=E_*$. The first crosses may have extra transverse coordinate $-a^2/(2k)$ as above. The two outgoing intermediates are positive nulls. The closing equality holds exactly. The target itself lies outside positive runtime. For every sufficiently small **positive** depth at that radius the one-level construction gives a positive-cell return, including a positive final result. None of these constructions licenses the excluded disk as a native operand.
