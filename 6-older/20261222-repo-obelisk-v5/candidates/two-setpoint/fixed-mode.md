# One negative mode at fixed apex parameter

With the apex condition held at $\alpha=0$, the separated cell sees a negative-energy mode at $E_A\approx-1.01450$. Its radial and vertical patches overlap the same mode by different amounts. Their signed difference has amplitude $0.1501582$ and spectral weight $0.0225475$. At the coincident control the difference cancels exactly and the common patch still sees the mode.

This test uses the [candidate operator and unit-integral Gaussian patches](results.md) on the flat-based cone, with width $0.1$ throughout. The numerical search varies the energy argument of the resolvent of a single operator. The four primitives locate the probes. The boundary conditions and drive/read law are additional assumptions.

## The two-setpoint response

Choose the real unit eigenfunction $\psi_A$ positive near the tip, and write $a_i=\langle w_i,\psi_A\rangle$. The mode response is the matrix $S_{ij}=a_i a_j$. With the convention $(H_0-z)^{-1}$, the two-patch resolvent near the pole equals $S/(E_A-z)$ plus a regular matrix. Reporting $S$ gives the finite spectral weight of the mode. Rows are reads and columns are drives, in radial, vertical order. The matched drive and read give the following values at mesh size $n=256$.

| Cell $(r,h)$ | $a_r$ | $a_v$ | $S_{rr}$ | $S_{rv}$ | $S_{vr}$ | $S_{vv}$ |
|---|---:|---:|---:|---:|---:|---:|
| Separated $(3/4,1/2)$ | 0.94805757 | 0.79789937 | 0.89881316 | 0.75645454 | 0.75645454 | 0.63664341 |
| Coincident $(1/2,1/2)$ | 0.94805757 | 0.94805757 | 0.89881316 | 0.89881316 | 0.89881316 | 0.89881316 |

| Cell | Half-sum weight $[(a_r+a_v)/2]^2$ | Difference amplitude $a_r-a_v$ | Difference weight $(a_r-a_v)^2$ |
|---|---:|---:|---:|
| Separated | 0.76209142 | 0.15015820 | 0.02254748 |
| Coincident | 0.89881316 | 0 exactly | 0 exactly |

The difference reading includes both cross terms, $S_{rr}-S_{rv}-S_{vr}+S_{vv}$. At coalescence the two patch functions agree everywhere, so the signed drive and its weight vanish for every mode. At the separated cell these particular patches resolve the negative mode within one fixed realization.

## Root and normalization checks

For $E=-\kappa^2<0$, let $G_E=e^{-\kappa\rho}/(\Omega\rho)+v_E$ have unit tip charge, with $v_E$ correcting the flux at the flat base. The computed Weyl function $M(E)$ is the regular part at the tip. The eigenfunction condition for $\alpha=0$ is $M(E_A)=0$. Only the axisymmetric Fourier component of each localized patch overlaps $G_E$ by rotational symmetry. The uniqueness of the negative mode also follows from the candidate form: the regular Neumann form is nonnegative on a codimension-one subspace, and the form on the span of the constant and the singular cutoff has negative determinant. Earlier full-cone Ritz calculations gave an upper estimate of $-1.01432$. [Candidate form, X3–X4 and Ritz table](https://github.com/WILLxORxBILLY/obelisk-v3/blob/60077f138e0fb75b26fc4d6f2fd8c9fb764306e5/theory/dynamics/apex-reference-extension.md)

On the finest mesh $M(-2)=-0.58300019$ and $M(-0.5)=1.03453396$. The computed root has residual $3.6\times10^{-13}$ or smaller in the boundary-integral formula. Reading the regular part directly at the apex mesh node gives a residual of $-5.0\times10^{-6}$. The eigenfunction used for the readings is $G_{E_A}/\|G_{E_A}\|$. We integrated its unnormalized squared norm over the cone, treating the squared singular term in spherical coordinates. This gave $1.05337471$. A centered difference in energy with step $10^{-4}$ gives $M'(E_A)\approx1.05337447$, independently checking the normalization through Green's identity $M'(E)=\|G_E\|^2$.

| Divisions per coordinate | Root $E_A$ | Separated difference weight |
|---:|---:|---:|
| 32 | −1.0144887911 | 0.0225463909 |
| 64 | −1.0144977454 | 0.0225472253 |
| 128 | −1.0144999884 | 0.0225474330 |
| 256 | −1.0145005494 | 0.0225474848 |

The last refinement moved the energy by $5.61\times10^{-7}$ and the difference weight by $5.18\times10^{-8}$. These quantify observed mesh convergence. A certified continuum error bound remains open.

Run `python3 -B candidates/two-setpoint/fixed_mode.py` from the v5 root with NumPy and SciPy. The recorded run used Python 3.12.16, NumPy 2.5.5 and SciPy 1.18.1. [Replay](fixed_mode.py) · [Four-mesh output](fixed-mode-run/stdout.txt) · [Run manifest](fixed-mode-run/manifest.json)
