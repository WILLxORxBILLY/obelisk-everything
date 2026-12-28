# The coordinate ledger

The recovered [5:51–7:29 sequence](history/README.md) changes its question several times. The distinction between *which disk* and *whose entropy* resolves the apparent contradiction about the center. All entropies below are in bits. The archive sometimes uses natural logarithms, so divide those entropies by $\ln 2$.

## Original cell and the half-ball

Follow [Primitives](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Primitives.lean#L30-L66), [Geometry](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Geometry.lean#L24-L100) and [Pairs](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Pairs.lean#L28-L63). Write $d=1-h$ for **depth**, reserving $\ell=r-d$ for the departure called `d` in some files. At fixed meridian the two setpoints are

$$
P_h=(d,h),\qquad P_v=(r,1-r).
$$

The radial arm $r-d$ and vertical arm $h-(1-r)$ are equal. Requiring both feet on the finite cone and a below-apex point gives $0<d\le r\le1$. The entire disk $d=0$ belongs to its closure only. The bottom $h=0$ is just the circumference $d=r=1$. Any azimuth of a radius-zero point is redundant in the plotted quotient.

In the [Archimedes chart](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/ArchimedesChart.lean#L8-L78) the transverse radius $s\ge0$ satisfies $s^2=r^2-d^2=\ell(r+d)$. Fixing axial depth and total length determines it uniquely. At fixed $d$, $s\,ds=r\,dr$, so corresponding annular slices preserve area. On either sign branch the [Bloch reading](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/BlochHalfBall.lean#L48-L139) is
$$
\mathbf b=(s\cos\theta,s\sin\theta,\pm d),\qquad
\rho=(I+\mathbf b\cdot\boldsymbol\sigma)/2.
$$
Then $|\mathbf b|=r$ and $\det\rho=(1-r^2)/4$. The cone maps to the axis, the outer wall to the unit hemisphere, the cleavage to its pole, the top slice to the equatorial disk and the apex to the center. The meridian can remain a meaningful occurrence label even when its image has $s=0$.

**Unfurling.** On $r=1$ the spherical area element at fixed sign is $|dd|\,d\theta$, equal to cylindrical wall area in height and azimuth. For example a parametrization uses transverse radius $\sqrt{1-d^2}$, with orthogonal tangent norms $1/\sqrt{1-d^2}$ and $\sqrt{1-d^2}$. At the pole use a limit. For uniform volume the full pushforward is $(3/2\pi)r\,dr\,dd\,d\theta$ on the triangular domain. Integrating gives height density $\tfrac32(2h-h^2)$ and radial density $3r^2$. For uniform area the height density is 1. These are statements about specified measures. Neither uniformity nor any measure follows from the chart.

![Original exterior, corresponding half-ball, setpoints and densities](atlas/plate1.png)

## The two entropy readings

Write $g(a)=h_2((1-a)/2)$, with $0\log 0=0$. The eigenvalues are $(1\pm r)/2$. An axial observation gives $(1\pm d)/2$ up to order. Thus the same function $F(v)=h_2(v/2)$ reads the setpoint heights as $S=F(1-r)=g(r)$ and $H=F(h)=g(d)$. The [form theorem](../../2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/FormEntropy.lean#L49-L139) and [directional extension](../../2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/BlochBall.lean#L131-L174) give the spectral and basis-dependent versions.

| Quantity | Maximum in the closure | Zero set |
|---|---|---|
| $S$ | 1 at $A$, $r=d=0$ | $r=1$ |
| $H$ | 1 on the entire upper disk | bottom cleavage |
| $H-S$ | 1 on the upper circumference | cone $r=d$ |
| $C=H(X\mid R)$ with the operational identification | 1 on the upper circumference | cone |
| $I(X;R)=H-C$ in that experiment | 1 at $A$ | wall |

For the positive cell none of the one-bit maxima is attained. All are sharp suprema for the corresponding continuous reading. On the strict exterior $S<H$ because $g$ is strictly decreasing on $[0,1]$. In general neither $C$ nor the information acquired from $R$ is the dephasing gain. On the wall $C=H$ by independence and $S=0$.

The exact interior derivatives are
$$
g'(a)=-\frac{\operatorname{atanh}a}{\ln 2},\qquad
g''(a)=-\frac1{(1-a^2)\ln 2},\qquad
H-S=\int_{1-r}^{h}\frac12\log_2\frac{2-v}{v}\,dv.
$$
At cleavage $S=H=H-S=0$. Increasing $h$ from 0 at $r=1$ increases $H$ with infinite right derivative. Increasing $r$ toward 1 decreases $S$ with derivative tending to $-\infty$. An inward change increases it. The separate derivatives of the gain in $h,r$ are positive and diverge near the corner. A fixed-$h=0$ inward radial step would leave the cell, so interpret the radial derivative as a scalar limit from admissible interior slices. Along $r=d$ the gain remains identically zero. Indeed $F(v)=v\log_2(2e/v)/2+O(v^2)$ and the divergence is integrable. The arm length, port bracket in the corresponding real representation, signed discriminant and state determinant all vanish there. They do not generally have the same zero set.

![Pointwise entropy, disk circles and conditional entropy band](atlas/plate2.png)

## Orthogonality depends on the pairing

* In the signed-form **state disk** a pure direction has $\rho_\theta=(I+\cos\theta\,X+\sin\theta\,Z)/2$. The average is $I/2$ precisely when both first trigonometric moments vanish. Uniform angular measure, equal weights on a regular polygon and an antipodal pair work. Equal weights on arbitrary positions need not. For $n$ distinct labels a uniform population has $\log_2 n$ bits, each pure member zero and the balanced average state one. A continuous population needs a specified reference for differential entropy. The signed-form disk center at depth one lies outside the original cell. Nor does averaging original bottom points *after* the half-ball map produce this center, since on one sign branch they all map to a single pole.
* $\operatorname{tr}((I/2)A)=0$ exactly for traceless $A$. For any normalized state $\operatorname{tr}((I/2)\rho)=1/2$. For a basis axis $\mathbf n$ the zero-bias condition is $\mathbf b\cdot\mathbf n=0$. At $\mathbf b=0$ every axis works. Two pure states are orthogonal as vectors in Hilbert space iff their unit Bloch directions are antipodal, since their projector overlap is $(1+\mathbf b\cdot\mathbf b')/2$.
* In the occurrence pairing, signs $A,B$ obey $\langle A,B\rangle=E[AB]$. Orthogonality gives balance of their comparison. Orthogonality of that outcome to all record functions gives a full hidden bit. Orthogonality to the kernel of the record projection gives recovery. Only the last test can be phrased as constancy on attained fibres without a law.
* For a bank of $n$ directions the linear map of populations to $(\sum w_i,\sum w_i\cos\theta_i,\sum w_i\sin\theta_i)$ has kernel dimension $n-3$ at full row rank. Small displacements in it preserve a strictly positive balanced law. On four cardinal directions, alternating a signed increment around the circle preserves the center and changes total horizontal mass. This is an explicit latent distinction when a subsequent probe can ask about orientation.

The [fold cost](../../2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/BoundaryEntropy.lean#L47-L107) on the eigenvalue law is $1-S$ in bits, so the difference of two such costs is $H-S$. [UnreadEntropy](../../2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/UnreadEntropy.lean#L136-L160) gives the chord $1-S\le r^2$. [FoldChannel](../../2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/FoldChannel.lean#L28-L90) projects operators by $(A+\eta A\eta)/2$ for an involution. [FoldDefect](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/Information/FoldDefect.lean#L38-L77) checks the sizes 3 and 4 and odd-site erasure. [FoldedWall](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/Information/FoldedWall.lean#L85-L137) distinguishes two entangled graph vacua from product alternatives. None identifies those operator or finite wall models with every record projection. For a fair two-point hidden switch the swap of the two cases *does* average to $P$ on functions, which is an explicit instance of the common mechanism.

## Fisher normalization and two azimuths

For an interior signed bias $x$, binary Fisher information is $1/(1-x^2)$. In $\alpha=\arcsin r,\ \beta=\arcsin d$ take a **diagonal** product meridian metric $c_1\,d\alpha^2+c_2\,d\beta^2$ with positive constant weights. The diagonal interface makes squared cosine $c_2/(c_1+c_2)$ with the $\beta$ axis. Exactly equal weights give $45^\circ$. With unit weights and the angular term $\sin^2\alpha\,d\theta^2$ the interface has arc coordinate $l=\sqrt2\alpha$ and profile $\sin(l/\sqrt2)$. Thus $-f''/f=1/2$ at regular points, versus 1 for base profile $\sin l$. Common rescaling changes absolute curvature. This is [the metric qualification](../../2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/FormEntropy.lean#L141-L208), separate from Euclidean slope, the packet reading and the log-partition Hessian.

For the **variance sphere** use $(d,\sqrt U,\sqrt V)$, a unit vector of component lengths. Write $\sqrt U=\sqrt{1-d^2}\sin\phi$, $\sqrt V=\sqrt{1-d^2}\cos\phi$. The nonnegative convention covers only a quadrant of azimuth. Differentiating gives
$$
ds^2=\frac{(dd)^2}{1-d^2}+(1-d^2)d\phi^2,\qquad dA=|dd|\,d\phi.
$$
The product of coefficients equals one. This unfurling measures recoverability. The oriented signed interaction uses $\theta$ instead. Simultaneously rotating both incident rim directions leaves the scalar product output $d,r$ unchanged and rotates its transverse pair. Hence $\phi$ cannot determine $\theta$. At $d=1$ both variances vanish and $\phi$ is undefined.

## Crossings and the two circles

In the symmetric signed occurrence normalization take $P=(d,x,z), Q=(e,u,v)$ and $K=k(zu-xv,ze-dv,du-xe)$ with $k=4/\sqrt3$. Paired-frame interaction uses $4$. Neither constant can simply replace the other. At the disk representative $D=(0,0,-R)$ the output is $(-kRu,-kRe,0)$. A unit-rim input yields the critical radius $R=1/k=\sqrt3/4$, since $r'=kR$. All positive wall depths follow at that radius by choosing $u<0$. Zero is limiting. At the equilibrium $R=1/\sqrt2$, a unit incident rim exceeds the cap. The necessary and sufficient radial condition is $e\le1/(kR)$ for $R>0$. One must additionally have $0<-u\le e$ for a positive cell. A disk intermediate requires the extended algebra.

![First crossing, cone gap and pivotal cutoff](atlas/plate3.png)

For $t=r^2$ the first shell has $U=3t^2/64$. The exact two-level condition for a non-leaf in the symmetric calibration is $3721U\ge3t(64t-61)$. Thus the cone ends at $\sqrt{61}/8$ in two levels and the wall needs $\sqrt U\ge3/61$. The positive-cell proof and closed-disk limit, including the hypotheses for three levels, appear in [the crossing derivation](native/README.md). The [packet theorem](crossing/README.md) cuts a different subarc out of the first shell. It depends on which distinctions are hidden. The three-level reach result alone makes no such identification.

![Bias fibres, retained parent test and collapsed directions](atlas/plate4.png)

## How to read the fourth plate

The lower left plot asks what can still be done if an old observation may never be forgotten. Start with twenty equally weighted occurrences. The old label separates two groups of ten with plus/minus counts $(5,5)$ and $(9,1)$. Their biases are $0$ and $4/5$. The overall depth is $2/5$ and the old second moment is $8/25$. The plot shows continuous bounds when labelled occurrences may be split. Here are three exact partitions requiring no split of an individual occurrence.

* **At $Q=1/2$ with the most entropy left**, split the first group into $(4,1)$ and $(1,4)$. Keep the other intact. The conditional entropy is $[g(3/5)+g(4/5)]/2$. All three fibres are free. The unrestricted value $g(1/\sqrt2)$ would require decreasing the largest old bias on average, which an extension of that record cannot do.
* **At exactly the same point with the least entropy left**, retain the first group intact and split the other by sign. This gives $1/2$ bit. One free fibre survives. Both experiments have $r^2=33/50$ and each needs one new bit. Their minimal signed carriers have dimensions six and four respectively, counting the three visible directions in each.
* **At $Q=3/5$ with the least entropy left**, take $(2,0),(0,2),(3,3)$ in the first group and $(8,0),(1,1)$ in the second. This gives $2/5$ bit. The lower-bound test in the next chapter requires an increase of $1/5$ over the mean absolute bias to be a subset sum of $1/2,1/10$ if only one extra bit is available. It is not. The indicated three-way split attains the bound with two extra bits.

The [finite check](verify.py) goes through every unordered pair of child tables for these parent counts. The top two plots use a separate 64-row experiment. The lower right panel uses only acceptance of three later probes. A passing probe reads a distinction invisible at the folded pole.
