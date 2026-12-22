# From an ingoing pulse to an exterior mass

**Conditional result.** Start flat. Supply an ingoing spherically symmetric flux of null dust. Identify the relative motion in the [probe experiment](loop.md) with radial optical separation in one spherical metric. The radial equations then determine the entire metric on the stated chart. A ray crossing the radiation at an angle has a further tidal signal fixed by the earlier flux. This calculation uses neither the angular Einstein equation nor a separately specified mass profile as input.

The result is the known ingoing Vaidya geometry. See [Bičák and Hájíček, equations 2.5–2.8](https://arxiv.org/pdf/gr-qc/0308013#page=3) for the classical solution with $G=1$. The question here is which additional assumptions recover it from the probe response.

## Inputs and essential physical assumption

1. Assume an areal radius $r>0$ and advanced time $v$ on a smooth spherical chart. Take
   $$
   ds^2=-e^{2d(v,r)} f(v,r)\,dv^2+2e^{d(v,r)}dv\,dr+r^2d\Omega^2 .
   $$
   Assume the pre-pulse region is flat over the full radial domain of integration, so $f=1$ there. Asymptotic flatness alone would leave a free radial function.
2. Supply a nonnegative ingoing luminosity $L$ with finite support. In a clock normalized below write $T=L(v)\,dv\otimes dv/(4\pi r^2)$. Assume smooth square-root profiles, or use smooth pieces. This is a radiation fluid of massless particles. A single spherically symmetric source-free Maxwell wave is not being asserted. With $\ell_a=-\nabla_a v$, $\ell$ is a null gradient and hence affinely geodesic. Since $\ell^r=-e^{-d}$, $\ell^v=0$ and $\sqrt{-g}=e^d r^2\sin\theta$, the density $L/(4\pi r^2)$ makes the particle current divergence-free. Thus $\nabla_a T^{ab}=0$.
3. On each radial affine null ray with tangent $k$, encode the radiation by $|q|^2=T(k,k)/\lambda$ with the same $\lambda>0$ as for the Maxwell normalization. For example take $q=(\dot v\sqrt{L/(4\pi\lambda)}/r,0)$. Extending a pointwise Maxwell intensity rule to null dust is an assumption.
4. **Identify the probe separation with the angular separation of neighboring radial geodesics.** Varying the launch angle gives physical transverse length $r\,\delta\theta$ in a parallel screen. Normalize at $r_0$ and use $j=r/r_0$ with the actual initial slope. Assume the probe predicts this separation for both radial families. By the [loop calculation](loop.md) with isotropic response,
   $$
   \ddot r=-\frac{\gamma^2}{\lambda}T(k,k)\,r. \tag{1}
   $$
   Dots refer to the affine parameter of each ray. This identification is a real gravitational postulate. In spherical symmetry $\operatorname{Ric}(k,k)=-2\ddot r/r$ for radial null rays, so (1) carries exactly the radial null content of the Einstein equation. The pulse circuit provides a way to obtain the response of a particular probe. Why spacetime obeys it universally is open.

## Reconstruction

On the ingoing family $\dot v=0$, the source vanishes. The affine geodesic equation gives $\ddot r=-d_r\dot r^2$. For a nonzero tangent (1) gives $d_r=0$. Absorb $d(v)$ into $dV=e^{d(v)}dv$. The luminosity in this clock is $\bar L(V)=e^{-2d(v)}L(v)$ by tensor transformation. From now on $v,L$ name the normalized quantities, with ordinary flat advanced time before the pulse and $d=0$.

For the outgoing family $\dot v\ne0$,
$$
\dot r=\frac{f}{2}\dot v,\qquad
\ddot v=-\frac{f_r}{2}\dot v^2,\qquad
\ddot r=\frac{f_v}{2}\dot v^2 .
$$
The last equality follows by differentiation, with the two $f_r$ terms cancelling. Equating the two expressions for $\ddot r$ gives
$$
f_v=-\frac{2G_*L(v)}r,\qquad
G_*=\frac{\gamma^2}{4\pi\lambda},\qquad
E(v)=\int_{v_0}^{v}L(s)\,ds .
$$
Take $v_0$ before the pulse. Integration at fixed $r$ now fixes
$$
\boxed{\displaystyle f(v,r)=1-\frac{2G_* E(v)}r .} \tag{2}
$$
The scale $G_*$ is a relation between independently specifiable model parameters. Computing Newton's constant in physical units would require an independent calibration of $\gamma$ and $\lambda$.

**Independent check.** Form the Levi-Civita connection of (2) and contract its curvature. The scalar curvature vanishes. The only nonzero Einstein component is $\mathcal G_{vv}=2G_* L(v)/r^2$. Thus $\mathcal G_{ab}=8\pi G_*T_{ab}$ throughout this chart, including the angular components. The [symbolic calculation](check.py) differentiates the metric, checks conservation and tests every component. Nothing here models the center at $r=0$, the fate of the collapsing material, or a bounce.

## A prediction on rays not used in the reconstruction

Set $\mu(v)=G_*E(v)$. Rotate any nonradial ray into the equatorial plane. Its angular momentum $\ell=r^2\dot\varphi$ is constant, now using $\ell$ for a scalar. Let $e_2=r^{-1}\partial_\theta$ be the unit normal to that plane on the ray. It is parallel. Choose $e_1$ in the plane in the transverse quotient. Reflection forces the off-diagonal optical tide to vanish. Nullness and the geodesic equation give
$$
2\dot v\dot r=f\dot v^2-\ell^2/r^2,\qquad
\ddot r=-\frac{G_*L\dot v^2}{r}
+\left(1-\frac{3\mu}{r}\right)\frac{\ell^2}{r^3}.
$$

Tilting the orbital plane produces a Jacobi displacement proportional to $r\sin(\varphi-\varphi_0)$. Differentiating twice and using conservation of $\ell$ gives $K_{22}=\ell^2/r^4-\ddot r/r$. Equivalently compute $R^\theta{}_{b\theta d}k^bk^d$ directly, as in [check.py](check.py). The Ricci trace gives $K_{11}$. The result is
$$
K=\frac{G_* L\,\dot v^2}{r^2}I
+\frac{3G_* E\,\ell^2}{r^5}
\begin{pmatrix}-1&0\\0&1\end{pmatrix}. \tag{3}
$$

The first term reads the **instantaneous flux**. The second reads **integrated energy**. This is a precise source of the trace-free input $S$ in [the additional quantum loop](loop.md) for this sector. It is calculated from metric compatibility and the radial solution. An isolated qubit supplied only the local light has no access to $E$.

After the pulse, take a unit-frequency tangential null ray in a static orthonormal frame outside $r=2\mu$. Then $\ell^2=r^2$. The two eigenvalues are $-3G_*E/r^3$ and $+3G_*E/r^3$. The first [area contrast](screens.md) is $K_{11}-K_{22}=-6G_*E/r^3$. A radial ray has zero contrast. Repeating the experiment with no prior pulse gives zero in every direction. **A rule depending only on the present local radiation gives identical inputs in these two vacuum experiments and cannot predict both outcomes.** Even storing the current radial acceleration would fail.

## Familiar weak-field limits

With $L=0$ after the pulse and $\mu$ constant, set $dt=dv-dr/f$ on $r>2\mu$. The line element becomes Schwarzschild. Assuming neutral test bodies follow timelike geodesics, the coordinate acceleration of a body momentarily at rest is $-ff_r/2=-\mu/r^2+2\mu^2/r^3$. This recovers the inverse-square term with source energy $E$ in units $c=1$.

For a light ray with impact parameter $b\gg\mu$, put $z=1/r$. Its first integral is $(dz/d\varphi)^2=b^{-2}-z^2+2\mu z^3$. Differentiate and continue through the turning point to get $z''+z=3\mu z^2$. With the closest approach at $\pi/2$, the first-order solution is
$$
z=\frac{\sin\varphi}{b}+\frac{\mu}{2b^2}(3+\cos 2\varphi)+O(\mu^2/b^3).
$$
The asymptotic zeros shift to $-2\mu/b$ and $\pi+2\mu/b$ at first order, giving deflection $4G_* E/b$. These are checks on the recovered metric. The relation of this ideal radiation source to ordinary massive matter still needs a separate derivation.


## How much of the past must be retained?

Fix a time after the pulse, a calibrated radius $r>2G_*E_{\max}$ and the unit-frequency convention above. For any two past histories followed by the same future incoming flux, equation (2) gives the same future exterior on their common regular domain if the two stored energies agree. Conversely the fresh tangential contrast $C=-6G_*E/r^3$ distinguishes any two different energies. Thus **energy is a sufficient and minimal record for these exterior predictions**. This statement concerns new probes. An earlier probe already in flight can also carry its own position and velocity.

There is a finite information test. Choose $N$ possible energies whose adjacent spacings exceed $\varepsilon r^3/(3G_*)$. Their predicted contrasts are more than $2\varepsilon$ apart. Suppose a single read of the entire persistent record returns the contrast within $\varepsilon$ with average probability at least $1-\delta$ for uniform inputs. No other history-dependent side information is available. Nearest-value decoding then identifies the energy with at least this probability.

If the accessible record algebra is $\bigoplus_i M_{d_i}$, represent its states by positive block matrices $\rho_j$ of ordinary trace one. A decoder with positive effects $D_j$ summing to identity satisfies
$$
1-\delta\ \le\ \frac1N\sum_j\operatorname{tr}(\rho_jD_j)
\ \le\ \frac1N\sum_j\operatorname{tr}D_j
=\frac{\sum_i d_i}{N}.
$$
The second bound uses $\rho_j\le I$. Thus even with a quantum record the accessible block dimensions must sum to at least $N(1-\delta)$. For perfect discrimination the bound is attainable by orthogonal basis records. For example, 16 equally spaced possible energies and error tolerance below half the contrast spacing require at least four qubits for perfect single-read identification in a full matrix memory.

This is a constraint on an actual accessible algebra and a specified readout task. An overlap index by itself has not been shown to supply that capacity. A continuum of distinct expectation values estimated using repeated preparations does not imply single-read discrimination.

