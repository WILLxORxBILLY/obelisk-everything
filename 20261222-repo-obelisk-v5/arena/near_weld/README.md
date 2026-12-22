# Recovering the contact law near a weld

For small nonzero strength, two first angular exponents locally identify half-angle and strength within any one of three specified scale-free laws. A third distinguishes the laws near the weld without knowing their parameters. This is an inverse result in a declared isotropic, circular family with a Neumann top. The contact choice in decision 1 remains open. [Frozen forecast](forecast.md)

## Angular problem and first-order proof

Separate \(u=\rho^\nu Y(\beta)e^{im\theta}\), with \(\beta\) from the downward axis. On either side of \(\beta=\alpha\) the angular equation is
\[
  -(\sin\beta\,Y')'+\frac{m^2}{\sin\beta}Y=\lambda\sin\beta\,Y,
  \qquad \lambda=\nu(\nu+1).
\]
Use regularity at the pole, a Neumann equator and exterior-minus-interior jumps. The delta law has \([Y]=0,\ [Y']=cY\); the series-resistance law has \([Y']=0,\ [Y]=cY'\). The physical strengths on the cone are \(c/\rho\) and \(c\rho\), respectively, since the common normal direction is increasing \(\beta\). Use positive \(c\) for passive series resistance. The conductivity law takes unit conductivity on the cap and \(\kappa=1+\varepsilon>0\) on the band, with \([Y]=0\) and \(Y'_-= \kappa Y'_+\). This is continuity of physical flux in a common normal direction.

At \(c=0\), \(Y_0=\sin^m\beta\) is positive on the open link and is the simple first mode in sector \(m\), with \(\nu_m=m\). Integrate the angular Green identity separately on both sides:
\[
 (\lambda-\lambda_0)\int_0^{\pi/2}Y Y_0\sin\beta\,d\beta
 =\sin\alpha\bigl(Y_0(\alpha)[Y']-Y_0'(\alpha)[Y]\bigr).
\]
Taking the first derivative at the weld and dividing by \(2m+1\) gives, for \(I_m=\int_0^{\pi/2}\sin^{2m+1}\beta\,d\beta\),
\[
 d_m^\delta=c\,\frac{\sin^{2m+1}\alpha}{(2m+1)I_m}+O(c^2),\qquad
 d_m^{\rm series}=-c\,\frac{m^2\cos^2\alpha\,\sin^{2m-1}\alpha}{(2m+1)I_m}+O(c^2),
 \qquad d_m=\nu_m-m.
\]
The sign of the resistance shift follows from the stated jump convention. The calculation uses the branch continuous at the weld. A negative resistance parameter need not preserve the first-mode interpretation.

For conductivity, \([Y']=(1/\kappa-1)Y'_-\) in the same Green identity. Hence
\[
 d_m^{\rm cond}=-\varepsilon\,\frac{m\cos\alpha\,\sin^{2m}\alpha}{(2m+1)I_m}+O(\varepsilon^2).
\]
In particular, the magnitude of each first-order conductivity coefficient is the geometric mean of the corresponding delta and series coefficients.

| Observable | Delta | Series resistance | Conductivity |
|---|---:|---:|---:|
| \(d_2/d_1\) | \((3/4)\sin^2\alpha\) | \(3\sin^2\alpha\) | \((3/2)\sin^2\alpha\) |
| \(d_1d_3/d_2^2\) | \(10/9\) | \(5/8\) | \(5/6\) |

The entries are limits with \(O(|c|)\) or \(O(|\varepsilon|)\) errors, uniformly on any compact angle interval inside \((0,\pi/2)\). The regular pole and Neumann equator solutions are smooth in the spectral parameter and analytic away from their endpoints. Matching them with the two interface shears, or scaling the band derivative by \(\kappa\), gives a smooth determinant. Simplicity at the weld makes its spectral derivative nonzero. The implicit-function theorem on finitely many neighborhoods of the compact interval gives uniform second-derivative bounds for the first exponents. The first-order coefficients are bounded away from zero there, so division gives the uniform ratio remainders. This gives a sufficiently small neighborhood without a numerical radius. The rescaled coordinates \((d_1,d_2/d_1)\) extend through the weld with nonzero Jacobian because the first shift has nonzero strength derivative and the limiting ratio has nonzero angle derivative. In raw exponents the inverse angle sensitivity grows as the reciprocal of the absolute contrast or strength. At the weld all three laws have the same angle-independent data.

## Large exterior conductivity

At \(45^\circ\) in sector 1, the band Rayleigh quotient of \(\sin\beta\) is strictly below 2: integrating its eigenvalue equation over the band subtracts the positive interface term \(\sin\alpha\,Y(\alpha)Y'(\alpha)\) from twice the band norm squared. The first Neumann band eigenvalue \(\lambda_B\) is therefore below 2. The full coupled quotient of \(\sin\beta\) is also at most 2 for \(\kappa\ge1\), and the sector potential bounds the first eigenvalue below by 1.

For \(\lambda\in[1,2]\), both regular cap and Neumann band solutions have positive interface trace. They are below their first Dirichlet-interface eigenvalues, since the positive weld solution at 2 gives a Robin condition with finite coefficient on each side and imposing Dirichlet raises the first eigenvalue strictly. Write \(L_-,L_+\) for their logarithmic derivatives at \(\alpha\). The cap Wronskian against the weld solution shows \(L_-(\lambda)\ge L_-(2)=\cot\alpha>0\). The matching equation is \(L_+(\lambda)=L_-(\lambda)/\kappa\). The right-hand side goes uniformly to zero as \(\kappa\to\infty\), while \(L_+\) has a unique zero in this interval, \(\lambda_B\). In fact differentiating the ODE in \(\lambda\) shows \(L_+\) strictly increases and \(L_-\) strictly decreases, so the branch decreases from 2 to \(\lambda_B\). Thus the exponent tends to the exterior Neumann-band exponent with high conductivity on the exterior. This concerns the exponent; the trace-normalized cap solution can remain nonzero.

The sweep gives \(\nu_1=0.7217880460\) at \(\kappa=10^6\). Shooting on the band alone gives \(0.7217875943\), which rounds to \(0.721788\). [Recorded results](results.txt) · [Existing band calculation](../sectors/continuum_exponents.txt)

## Uniform error bound for a finite read

Fix a compact angle interval and a sufficiently small strength interval in the three families above. Work in one selected sector \(m=1,2,3\). In the exact conic region \(0<\rho<R\), assume a regular finite-energy harmonic field, an angular shell profile \(U\) at \(R\) with \(\|U\|\le M\), and a fixed angular aperture \(h\) with \(\|h\|\le H\). The norms are in angular \(L^2(\sin\beta\,d\beta)\) for the two jump laws and \(L^2(k(\beta)\sin\beta\,d\beta)\) for conductivity, with \(k=1\) on the cap and \(k=\kappa\) on the band. The norms are uniformly equivalent near the weld. Assume a calibrated nonzero first-mode read coefficient \(A=\langle h,Y_m\rangle\langle Y_m,U\rangle\), with \(|A|\ge a_*>0\) and \(Y_m\) normalized. The same aperture and source are used at every radius. A source at or outside \(R\) stays fixed.

The compact angular operators have positive sector spectra. For \(c>0\) the resistance quadratic form has interface penalty \(\sin\alpha\,|[Y]|^2/c\); its weld limit enforces continuity. The delta form adds \(c\sin\alpha\,|Y(\alpha)|^2\) to the continuous form. The first two roots continue their distinct welded eigenvalues by the matching determinant. These are the first two near the weld: the conductivity form and norm converge by uniform comparison of positive weights; the delta form converges by bounded trace perturbation; for the resistance form, bounded energy forces the jump to zero and compactness on the two angular intervals then gives min-max convergence. This convergence also holds along sequences of angles tending to an interior angle, by rescaling each angular interval in a neighborhood of the interface. Compactness gives uniform bounds \(0<\nu_-\le \nu_m\le \nu_+\) and a uniform positive gap \(\gamma\) in radial powers to the next mode.

Regularity eliminates the negative radial powers. Expand the shell data in angular eigenmodes and pair with \(h\); Cauchy–Schwarz gives
\[
 f(Rs)=A s^{\nu_m}+E(s),\qquad |E(s)|\le MH s^{\nu_m+\gamma},\quad 0<s\le1.
\]
For three radii \(Rs,Rs/q,Rs/q^2\) with \(q>1\), let \(D_j=f(Rs_j)-f(Rs_j/q)\), where \(s_j=s/q^j\) and \(j=0,1\). Allow arbitrary absolute error at most \(\sigma\) in each reading. In each observed difference the perturbation relative to the leading term \(A s_j^{\nu_m}(1-q^{-\nu_m})\) is bounded by
\[
 \epsilon=
 \frac{MH(1+q^{-(\nu_-+\gamma)})s^\gamma+
             2\sigma(s/q)^{-\nu_+}}
      {a_*(1-q^{-\nu_-})}.
\]
The two terms give an explicit radius tradeoff. If \(\epsilon<1\), the estimator \(\widehat{\nu}_m=\log|\widehat D_0/\widehat D_1|/\log q\) obeys
\[
 |\widehat{\nu}_m-\nu_m|\le
 \frac{\log((1+\epsilon)/(1-\epsilon))}{\log q}.
\]
This bound holds uniformly in the declared family with the stated calibration. For example, shrink the theoretical strength interval so all three ideal invariants are within \(0.025\) of their limits. If the bound in each sector is at most \(0.025|d_m|\), the measured invariant differs multiplicatively from the ideal one by at most the factors \(((1\pm0.025)/(1\mp0.025))^2\). The three resulting intervals are disjoint. The thresholds \(29/40\) and \(193/200\) separate series resistance, conductivity and delta in that order. This gives a finite-read sufficient condition; it does not validate a physical point pad, a nonzero excitation for an arbitrary drive, a numerical uniform strength radius, or separation from unrestricted material rivals. The noise requirement must tighten as the weld is approached. With \(q\) and the calibration fixed, choosing \(s\) proportional to \(\sigma^{1/(\gamma+\nu_+)}\) bounds the exponent error by \(O(\sigma^{\gamma/(\gamma+\nu_+)})\). Equivalently, \(s\) of order \(|c|^{1/\gamma}\) and \(\sigma\) at most a sufficiently small constant times \(|c|^{1+\nu_+/\gamma}\) suffice to keep each error proportional to \(|d_m|\). This is a sufficient operating rate from the bound.

## A material rival

Three exponents distinguish the three registered laws near the weld. A direction-dependent conductivity with no sharp interface can reproduce those same exponents. For a smooth angular perturbation \(k=1+t g(\beta)\), differentiate the weighted Rayleigh quotient at \(t=0\) and integrate by parts:
\[
 \left.\partial_t\nu_m\right|_0
 =-\frac{m}{(2m+1)I_m}
       \int_0^{\pi/2}g'(\beta)\cos\beta\,\sin^{2m}\beta\,d\beta.
\]
Choose three smooth unit transitions whose derivatives concentrate in disjoint bands around distinct interior angles. For sufficiently narrow bands the three-by-three derivative matrix is invertible. In the narrow-band limit it becomes, up to nonzero row and column factors, a Vandermonde matrix in the three distinct values of \(\sin^2\beta\). The implicit-function theorem then matches every sufficiently small prescribed triple of shifts with some positive smooth angular conductivity. This rival is smooth in direction but need not extend continuously to the apex. A homogeneous welded medium instead has zero shifts and the ratio is undefined.

## Replay and sources

The advisory deep review flagged the missing conductivity coupling and supplied its first-order prediction. Provenance for series resistance: the [frozen forecast](forecast.md) says "Will supplied the jump-contact first-order prediction". The prediction came from an advisory session and was relayed by Will; the forecast is left unedited because it is frozen.

Run `python3 -B arena/near_weld/check.py` with SciPy. The test shoots independently from the pole and equator, applies the relevant interface matching condition, and compares two tolerances with the frozen criteria. An independent 36-digit hypergeometric calculation matched regular pole and equator solutions and reproduced the conductivity sweep, including the exterior limit \(0.721787594293061\). [Recorded maxima](results.txt)

The v5 finite replay used a fixed drive and a family of radial read contacts under sealing; it did not implement the three near-weld laws here. The earlier numerical two-sector comparison with unknown strength already illustrates the angle–strength ambiguity. [Sector hosts](../sectors/README.md) · [Decision 1](../../decisions.md#the-law)

Related inverse diffraction work recovers a sound-soft conical obstacle using wave arrivals and diffraction coefficients on a receiver patch. Constant-strength delta interactions on conical surfaces have also been analyzed spectrally. The present bound concerns three specified scale-free laws and sector-resolved static read data. Publication priority is open. [Inverse diffraction](https://arxiv.org/html/2608.04675v1) · [Delta interactions on conical surfaces](https://arxiv.org/abs/1404.1764)
