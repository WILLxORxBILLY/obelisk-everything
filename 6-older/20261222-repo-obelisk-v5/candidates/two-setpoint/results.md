# Can a two-setpoint port read a change at the apex?

**Candidate result.** On the finite, flat-based Obelisk cone, the two setpoints of the cell $(r,h)=(3/4,1/2)$ have unequal overlap with the tip Green function for the conditions below. Raising the apex parameter from 0 to 1 decreases the mean-port return by about **0.018546** and the difference-port return by **0.005749**. At the interface cell $(1/2,1/2)$, the difference port is identically zero while the mean still responds. Zero at coalescence follows from using the same kernel twice. The nonzero response at separated sites is a result of this specified field law and these patches. The [four primitives](../../README.md) specify their centers.

## What was held fixed

- **Interior operator.** The scalar Laplacian $-\Delta$ on the full unit 45° cone, with homogeneous Neumann conditions on the lateral face and flat base and finite energy at the base rim. The ordinary Neumann realization is denoted $H_F$. A singular extension $H_\alpha$ allows $u=q/(\Omega\rho)+p+o(1)$ at the apex with $p=\alpha q$, where $\rho$ is apex distance and $\Omega=2\pi(1-1/\sqrt2)$. This uses the renormalized extension. Each value of $\alpha$ defines its own fixed realization. Only this parameter varies. [Operator domain and renormalized form, X2–X3](https://github.com/WILLxORxBILLY/obelisk-v3/blob/60077f138e0fb75b26fc4d6f2fd8c9fb764306e5/theory/dynamics/apex-reference-extension.md)
- **Spectral shift.** $z=-4$ is below both continuum spectra. To see this, cut the cone at $\rho=1$ and allow independent Neumann data on the cut, which lowers the ground energy. The outer part has nonnegative Neumann energy. In the inner spherical sector only the angular constant mode admits a singularity. For $\alpha=0$, its negative bound state has $\rho u\propto\cosh(k\rho)$, with $k\tanh k=1$ at the cut. The unique positive root is below 2. Increasing $\alpha$ to 1 adds a nonnegative term to the form. Thus both original ground energies exceed $-4$.
- **Drive and read.** At each geometric setpoint $c$ in the meridian $\theta=0$ use $w_c(X)=\exp(-|X-c|^2/(2\sigma^2))/Z_c$, with $\sigma=0.1$ in cone units and $Z_c$ its integral over the interior using Euclidean volume. Both patches have the same Cartesian width and unit integral. The boundary clips each Gaussian; normalization is per patch. For every port $w$, the drive and the read use that same function and the real $L^2(dV)$ inner product. The reported return is $R_\alpha(w)=\langle w,(H_\alpha+4)^{-1}w\rangle$.
- **Combinations.** The mean uses $(w_r+w_v)/2$ and the difference uses $w_r-w_v$, with the indicated coefficients for both drive and read. Their absolute magnitudes depend on those gains. The comparison of interest holds each gain fixed while changing $\alpha$. For the separated cell the centers $(r,h)$ are $(1/2,1/2)$ and $(3/4,1/4)$. The control uses $(1/2,1/2)$ for both.

## Individual overlaps and readings

The overlaps $g_j=\langle w_j,G_z\rangle$ use the same unit-charge defect function $G_z$ for both extensions. The parameter enters the return through $1/(\alpha-M(z))$. The table gives the finest numerical approximation below.

| Cell | $g_r$ | $g_v$ | $(g_r+g_v)/2$ | $g_r-g_v$ |
|---|---:|---:|---:|---:|
| Separated | 0.25359259 | 0.14314555 | 0.19836907 | 0.11044704 |
| Coincident | 0.25359259 | 0.25359259 | 0.25359259 | 0 exactly |

| Cell | $\alpha$ | Radial patch return | Vertical patch return | Mean return | Difference return |
|---|---:|---:|---:|---:|---:|
| Separated | 0 | 0.935208 | 1.168751 | 0.775776 | 1.104812 |
| Separated | 1 | 0.904899 | 1.159093 | 0.757230 | 1.099062 |
| Coincident | 0 | 0.935208 | 0.935208 | 0.935208 | 0 exactly |
| Coincident | 1 | 0.904899 | 0.904899 | 0.904899 | 0 exactly |

The difference-port return includes the cross response between patches. Subtracting the two individual patch returns would compute another quantity. Here $M(-4)\simeq-1.04006211$. For any one port, the change from 0 to 1 is exactly its squared overlap times $1/(1-M)-1/(0-M)$. The coincident mean changes by about $-0.030309$. Its two patches each feel the reference equally.

## How the calculation was checked

Split the defect field into $G_z=g+v$, where $g=e^{-2\rho}/(\Omega\rho)$ and $v$ solves $(-\Delta+4)v=0$ with zero lateral derivative and base derivative $b=-\partial_n g$. The base correction matters at both setpoints. Green's identity gives $v(A)=\int_{\rm base} b(g+v)\,dS$. Thus $M=-2/\Omega+v(A)$ can be computed by boundary integration and compared to the continuous finite-element value at the apex. The rank-one formula is

$$
R_\alpha(w)=\langle w,(H_F+4)^{-1}w\rangle+
  \frac{|\langle w,G_z\rangle|^2}{\alpha-M}.
$$

The [replay](run.py) assembles regular piecewise-linear elements in physical $(r,h)$ on $0\le r\le1-h$ with cylindrical volume weight. The centered Gaussians are localized in angle. Their Fourier coefficients are evaluated using scaled modified Bessel functions, and both signs of each angular harmonic enter the regular return. Only the axisymmetric component couples to the tip. A second solve retains the singular charge as an explicit unknown in a symmetric bordered matrix. Both calculations use the same weak discretization and agree for the full matrix of patch returns to the asserted numerical tolerance. The control loads are assembled from both projected centers and checked for equality before the solve.

| Divisions per coordinate | Highest angular harmonic | Separated mean, $\alpha=0$ | Separated difference, $\alpha=0$ | Change in difference, $1-0$ |
|---:|---:|---:|---:|---:|
| 32 | 20 | 0.775070 | 1.099592 | −0.00574887 |
| 64 | 28 | 0.775607 | 1.103564 | −0.00574910 |
| 128 | 36 | 0.775742 | 1.104562 | −0.00574916 |
| 256 | 44 | 0.775776 | 1.104812 | −0.00574917 |

The largest last-refinement change among the four separated absolute returns was about $0.000250$. Each individual overlap moved by less than $7\times10^{-8}$. The difference in apex-sensitive changes across the last two resolutions is below $2\times10^{-8}$ for the difference port. These are numerical refinement comparisons; a rigorous continuum error enclosure is open. Coalescence cancellation is exact by construction.

Run `python3 candidates/two-setpoint/run.py` from the v5 root with NumPy and SciPy installed (tested with NumPy 2.5.5 and SciPy 1.18.1). All operator assembly and inputs are in the replay. The experiment needs no v3 checkout or external data.

The [fixed-parameter follow-up](fixed-mode.md) resolves the negative mode and its full two-patch spectral weight at $\alpha=0$.
