# Which gravitational equation follows?

## No radial force in the update

Write $h$ for a length scale and $\varepsilon_h$ for energy per incident event. Start all layers with the flat coefficients. Each received event writes once at every coincident address. Assume the same history $k_h(v)$ at a fixed ingoing label $v$, so $E_h(v)=\varepsilon_h k_h(v)$. In a radial chain with successive layers separated by $h$ this history can be relayed in one clock tick of length $h$ per link. A packet reaching layer $n+1$ at time $t$ reaches layer $n$ at $t+h$, preserving $t+r$. This is a proposed transmission law in the direction already left unchanged by the symbol. Spherical synchronization and preservation of the packet tally are assumptions.

A count of $n^2$ internal addresses does not specify a physical area. Assign area $4\pi h^2$ per address on a round screen. Its areal radius is then $r=hn$. With the [table result](dynamics.md), the dimensionless response at layer $n$ becomes
$$
u_h(v,hn)=\frac{\beta k_h(v)}{n}
=\frac{2G_h E_h(v)}{hn},\qquad G_h=\frac{\beta h}{2\varepsilon_h}.
$$
The count supplies the inverse power. This normalization leaves the physical coupling free. Replacing the packet energy by $c\varepsilon_h$ without changing the events divides $G_h$ by $c$. The computed example uses unit variance and $\varepsilon_h=h$, so $G_h=1/2$ in its test units.

Assume $G_h\to G_*>0$ and $E_h\to E$ locally uniformly for a smooth nondecreasing history, on a chart away from $r=0$. Nearest-layer extension of the coefficients converges locally uniformly to $u=2G_* E(v)/r$. Indeed $1/r$ is Lipschitz on each such compact interval. A tree delay bounded by $C h\log(1/h)$ adds an error bounded by the modulus of continuity of $E$ on that scale, times a bounded radial factor, in addition to the uniform approximation error. This argument concerns coefficient values. In particular it does not differentiate integer counts.

## Independent geometric test

For a general smooth response $u(v,r)$, the [propagation calculation](dynamics.md) gives
$$
ds^2=-(1-u)\,dv^2+2dv\,dr+r^2 d\Omega^2 .
$$
Directly differentiating this metric, the mixed Einstein tensor has the following possible nonzero entries,
$$
\mathcal G^v{}_v=\mathcal G^r{}_r=-\frac{\partial_r(ru)}{r^2},\qquad
\mathcal G^\theta{}_\theta=\mathcal G^\varphi{}_\varphi=-\frac{\partial_r^2(ru)}{2r},\qquad
\mathcal G^r{}_v=\frac{\partial_v u}{r}.
$$
Consequently a pure ingoing source on a connected radial interval requires $ru$ to be independent of radius. Any radial profile failing this condition adds stress. For example, adding $c/r^2$ gives an extra mixed tensor $c\,\operatorname{diag}(1,1,-1,-1)/r^4$ with **zero trace**. Checking only the scalar curvature would miss this error.

Substitute the cell-derived response *after* computing the tensor. The radial and angular terms vanish. Setting $L=E'$ gives the ingoing Vaidya solution with
$$
\mathcal G_{ab}=8\pi G_* T_{ab},\qquad T_{ab}=\frac{L(v)}{4\pi r^2}(dv)_a(dv)_b .
$$
The [symbolic checker](continuum.py) verifies every component and the divergence of $T$ for arbitrary profiles. See [Bičák and Hájíček, equations 2.5–2.8](https://arxiv.org/pdf/gr-qc/0308013#page=3) for the classical comparator in units $G=1$. This is a stream of massless particles described as null dust. It is not a spherically symmetric source-free Maxwell wave. The rate $L$ is the physically assigned energy per packet times the arrival rate. The model does not compute a stress tensor of the internal logic gates.

For a weak version of the convergence statement, the displayed *mixed* Einstein expressions are linear differential operators with smooth coefficients for $r>0$. Apply them to smooth approximations of the layer profiles converging in local $L^1$. In distributions, derivatives pass by integration against derivatives of compactly supported tests. Thus the mixed expressions converge weakly to those of the limit. This does not assert convergence of every curvature component of an arbitrarily rough discretization.

## After the pulse

Once $E$ is constant, write $A=2G_*E$ and $f=1-A/r$. Outside $r=A$, setting $dT=dv-dr/f$ gives
$$
ds^2=-f\,dT^2+\frac{dr^2}{f}+r^2d\Omega^2 .
$$
The metric is Schwarzschild. At rest in this chart, a neutral timelike geodesic has initial coordinate acceleration $-ff'/2=-G_*E/r^2+2G_*^2E^2/r^3$. The same mass coefficient determines the leading bending $4G_*E/b$ at impact parameter $b\gg A$, as derived in the [earlier calculation](../gravity-recovery/spherical.md).

A more demanding check uses a **fresh** null ray. Normalize its frequency to one in the static orthonormal frame and let $\alpha$ be its angle to the radial axis. Take the first transverse direction in the plane of the ray and center and the second normal to it. With geodesic deviation $J''=-KJ$ and $K_{ij}=R_{i k j k}$, contraction gives
$$
K=\frac{3G_* E\sin^2\alpha}{r^3}\begin{pmatrix}-1&0\\0&1\end{pmatrix}.
$$
The trace is zero in every direction. A radial probe sees zero directional contrast. A tangential probe sees $C=K_{11}-K_{22}=-6G_*E/r^3$. Doubling the radius reduces its magnitude eightfold. The [earlier screen protocol](../gravity-recovery/screens.md) describes how initially sheared areas can measure this contrast. Here it was calculated geometrically from the emitted coefficients.

### Why the discrete error falls by about four

The scoring code does not interpolate a mass law. It uses the measured metric at $r-h,r,r+h$. There is a separate analytic check of the stencil. Use the static region of the advanced chart, with $g_{vv}=u-1$. At the equator a unit static time vector is $\partial_v/\sqrt f$ and the outward radial unit vector is $\partial_v/\sqrt f+\sqrt f\,\partial_r$. The four independent orthonormal components needed for a tangential ray are $-u''/2$, $u'/(2r)$, $-u'/(2r)$ and $u/r^2$ in the planes time–radial, radial–azimuthal, time–polar and polar–azimuthal respectively. The sum of the first two minus the last two gives
$$
C_h=-\tfrac12\delta_h^2 u+\delta_h u/r-u/r^2 .
$$
Here $\delta_h$ and $\delta_h^2$ are the three-point centered first and second derivatives. This replacement is valid in the $t$ or $v$ chart since the change is linear and the recorded metric is stationary. The angular $r^2$ coefficients differentiate exactly. For $u=A/r$ the two differences are $-A/(r^2-h^2)$ and $2A/[r(r^2-h^2)]$. Hence
$$
\frac{C_h}{C}-1=\frac{2h^2}{3(r^2-h^2)},\qquad r>h,\quad A\ne0 .
$$
This explains the finite errors *after* scoring. It is independent of the full Riemann contraction in [score.py](score.py). The predeclared target and thresholds were kept in [protocol.md](protocol.md).

## Where the single-stream law stops

Writing at a different port is a real extra operation. For two rank-one projectors $P,Q$ define $D_P(H)=\operatorname{tr}((I-P)H)P$. Then
$$
D_P D_Q(H)=(1-\operatorname{tr}(PQ))\operatorname{tr}((I-Q)H)P .
$$
With positive weights the square of a sum of such increments vanishes only for a single common direction. To see necessity, evaluate on $I$ and take the trace. Each unequal pair contributes positively. In the [opposite-port test](wires.py), applying the two updates to $I$ in the two orders gives $\operatorname{diag}(2,3)$ and $\operatorname{diag}(3,2)$. Ordinary addition would give $2I$.

This rules out extending the one-direction proof to colliding streams merely by applying it twice. A useful next test would fix a local rule for two incident streams without choosing an order from the observer’s frame, compute the resulting geometry and stress, and check covariant conservation. Free gravitational waves and ordinary matter require additional data and dynamics as well.

