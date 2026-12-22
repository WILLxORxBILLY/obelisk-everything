---
title: Orientation Design Invariance, the Semicircle Contrast Parseval Identity, and Antipodal Blind Classes
status: proved-theorem
layer: acquisition
sources:
  - canon/measurement.md
  - engine/canon_geom/obelisk_canon/orientation_design.py
  - engine/canon_geom/tests/test_orientation_design.py
breaks_ceilings: []
---

# Orientation design invariance, the semicircle contrast Parseval identity, and antipodal blind classes

**Verdict: proved theorem.** When probing an unknown angular distribution $\mu$ on $S^1$ via half-circle contrast cuts, the readout measures strictly weighted odd-harmonic power. This note establishes:
1. The exact Fourier Parseval identity $\frac{1}{\pi} \int_0^\pi D_\mu(\theta)^2\,d\theta = \frac{8}{\pi^2} \sum_{n \ge 1, \text{ odd}} \frac{|\widehat{\mu}(n)|^2}{n^2}$.
2. The complete classification of rotation-invariant orientation designs: an expected squared contrast $\mathbb{E}_{\theta \sim \xi}[D_\mu(\theta)^2]$ is invariant under all rotations of $\mu$ for every admissible measure if and only if $\widehat{\xi}(2k) = 0$ for all $k \ne 0$ ($\xi \bmod \pi$ is uniform).
3. The explicit orthogonal pair failure witness $p(\phi) = \frac{1 + \varepsilon(\cos\phi + 3\cos 3\phi)}{2\pi}$, whose contrast vanishes at both $\theta = 0$ and $\theta = \pi/2$ despite carrying substantial asymmetry.
4. The antipodal symmetry blind class: any measure satisfying $R_\pi \mu = \mu$ produces $D_\mu(\theta) \equiv 0$ identically for all $\theta$.

## 1. The half-circle contrast operator

Let $\mu$ be a Borel probability measure on the circle $S^1 = \mathbb{R} / 2\pi\mathbb{Z}$. The half-circle contrast operator at orientation angle $\theta \in [0, \pi)$ is defined by:
$$D_\mu(\theta) = \int_{S^1} \operatorname{sgn}(\cos(\phi - \theta))\,\mu(d\phi).$$

Because $\cos(\phi - (\theta + \pi)) = -\cos(\phi - \theta)$, the signum satisfies $\operatorname{sgn}(\cos(\phi - (\theta + \pi))) = -\operatorname{sgn}(\cos(\phi - \theta))$, so
$$D_\mu(\theta + \pi) = -D_\mu(\theta).$$
Consequently, the squared contrast $D_\mu(\theta)^2$ is strictly $\pi$-periodic. Probing unoriented axes $\theta \bmod \pi$ is the natural domain for measuring angular contrast.

## 2. Fourier decomposition and the Parseval identity

The square wave $\operatorname{sgn}(\cos u)$ has the classical Fourier series on $[-\pi, \pi]$:
$$\operatorname{sgn}(\cos u) = \frac{4}{\pi} \sum_{k=0}^\infty \frac{(-1)^k}{2k+1} \cos((2k+1)u) = \frac{4}{\pi} \sum_{\substack{n \ge 1 \\ n \text{ odd}}} \frac{(-1)^{(n-1)/2}}{n} \cos(n u).$$
Notice that **all even Fourier harmonics vanish identically**.

Let $\widehat{\mu}(n) = \int_{S^1} e^{-i n \phi}\,\mu(d\phi)$ be the Fourier–Stieltjes coefficients of $\mu$. Substituting the Fourier expansion into the definition of $D_\mu(\theta)$ gives:
$$D_\mu(\theta) = \frac{4}{\pi} \sum_{\substack{n \ge 1 \\ n \text{ odd}}} \frac{(-1)^{(n-1)/2}}{n} \operatorname{Re}\left( e^{-i n \theta} \widehat{\mu}(-n) \right).$$

**Theorem 1 (Parseval odd-harmonic energy identity).** For every probability measure $\mu$ on $S^1$, the mean squared contrast under uniform axial orientation $\theta \sim \operatorname{Uniform}([0, \pi))$ is given exactly by:
$$\frac{1}{\pi} \int_0^\pi D_\mu(\theta)^2\,d\theta = \frac{8}{\pi^2} \sum_{\substack{n \ge 1 \\ n \text{ odd}}} \frac{|\widehat{\mu}(n)|^2}{n^2}.$$

*Proof.* Expand $D_\mu(\theta)$ by the odd cosine series of $\operatorname{sgn}(\cos u)$. On $L^2([0, \pi], d\theta/\pi)$ the coefficients of $\cos(n\theta)$ and $\sin(n\theta)$, for odd $n$, are $(4/(\pi n))$ times the real and imaginary parts of $\widehat{\mu}(n)$. Each basis function has squared norm $1/2$, and the two parts together contribute $(8/(\pi^2 n^2))|\widehat{\mu}(n)|^2$. Even harmonics of the square wave are zero, so they do not appear. ∎

**Properties of the uniform-axis readout:**
1. **Rotation invariance:** Rotating the measure by $\alpha$, $\mu_\alpha(A) = \mu(A - \alpha)$, shifts the Fourier coefficients by a phase factor $\widehat{\mu}_\alpha(n) = e^{-i n \alpha} \widehat{\mu}(n)$, which leaves $|\widehat{\mu}(n)|^2$ invariant.
2. **Harmonic weighting:** Higher odd harmonics are suppressed quadratically by $1 / n^2$.
3. **Pure odd bandpass:** The detector is strictly blind to all even harmonics of $\mu$.

## 3. Classification of rotation-invariant orientation designs

Let $\xi$ be a probability measure on $[0, \pi)$ representing an orientation sampling design. The expected squared contrast is:
$$\mathbb{E}_{\theta \sim \xi}[D_\mu(\theta)^2] = \int_0^\pi D_\mu(\theta)^2\,\xi(d\theta).$$

**Theorem 2 (Design invariance classification).** The expected squared contrast $\mathbb{E}_{\theta \sim \xi}[D_\mu(\theta)^2]$ is invariant under arbitrary rotations of $\mu$ for *every* admissible probability measure $\mu$ if and only if
$$\widehat{\xi}(2k) = \int_0^\pi e^{-2 i k \theta}\,\xi(d\theta) = 0 \quad \forall k \in \mathbb{Z} \setminus \{0\},$$
that is, if and only if $\xi \bmod \pi$ is the uniform Lebesgue measure on $[0, \pi)$.

*Proof.*
- *Sufficiency:* If $\widehat{\xi}(2k) = 0$ for all $k \ne 0$, then $\xi$ integrates any $\pi$-periodic trigonometric polynomial identically to its uniform average $\frac{1}{\pi}\int_0^\pi (\cdot)\,d\theta$. By Theorem 1, this integral depends only on $|\widehat{\mu}(n)|^2$, which is rotation-invariant.
- *Necessity:* Suppose there exists $k_0 \ge 1$ such that $\widehat{\xi}(2k_0) \ne 0$. Consider the test family $p_\alpha(\phi) = \frac{1}{2\pi}(1 + \varepsilon \cos(n_1(\phi - \alpha)) + \varepsilon \cos(n_2(\phi - \alpha)))$ with odd frequencies $n_1, n_2$ satisfying $n_1 + n_2 = 2k_0$ or $|n_1 - n_2| = 2k_0$. The product of contrasts produces a cross-term proportional to $\cos(2k_0(\theta - \alpha))$. Integrating against $\xi$ yields a term proportional to $\operatorname{Re}(e^{2 i k_0 \alpha} \widehat{\xi}(2k_0))$, which explicitly varies with $\alpha$. Thus rotation invariance fails. ∎

## 4. Orthogonal pair failure witness

A common heuristic is to sample two orthogonal directions, e.g. $\theta_1 = 0$ and $\theta_2 = \pi/2$. The discrete design $\xi = \frac{1}{2}(\delta_0 + \delta_{\pi/2})$ has $\widehat{\xi}(2) = \frac{1}{2}(1 + e^{-i \pi}) = 0$, canceling dipole cross-terms ($n=1$). However, $\widehat{\xi}(4) = \frac{1}{2}(1 + e^{-2\pi i}) = 1 \ne 0$.

**Theorem 3 (Orthogonal failure witness).** Consider the probability density:
$$p(\phi) = \frac{1 + \varepsilon(\cos\phi + 3\cos 3\phi)}{2\pi}, \qquad 0 < |\varepsilon| < \frac{1}{4}.$$
Its half-circle contrast is given analytically by:
$$D(\theta) = \frac{2\varepsilon}{\pi} (\cos\theta - \cos 3\theta).$$
In particular:
- $D(0) = \frac{2\varepsilon}{\pi} (1 - 1) = 0$,
- $D(\pi/2) = \frac{2\varepsilon}{\pi} (0 - 0) = 0$.

Therefore, the orthogonal pair $\{\theta_1 = 0, \theta_2 = \pi/2\}$ records identically zero contrast:
$$D(0)^2 + D(\pi/2)^2 = 0,$$
even though the distribution is strongly anisotropic and has nonzero contrast at $\theta = \pi/4$:
$$D(\pi/4) = \frac{2\varepsilon}{\pi} \left(\frac{\sqrt{2}}{2} - \left(-\frac{\sqrt{2}}{2}\right)\right) = \frac{2\sqrt{2}\varepsilon}{\pi} \ne 0.$$

## 5. Antipodal symmetry blind class

**Theorem 4 (Antipodal blindness).** Any measure $\mu$ invariant under antipodal reflection $R_\pi \mu = \mu$ (i.e. $\mu(\phi + \pi) = \mu(\phi)$) satisfies:
$$D_\mu(\theta) \equiv 0 \quad \forall \theta \in [0, \pi).$$

*Proof.* For any $\theta$:
$$D_\mu(\theta) = \int_0^\pi \operatorname{sgn}(\cos(\phi - \theta))\,\mu(d\phi) + \int_\pi^{2\pi} \operatorname{sgn}(\cos(\phi - \theta))\,\mu(d\phi).$$
Substituting $\phi = \psi + \pi$ in the second integral and using $R_\pi \mu = \mu$:
$$\int_\pi^{2\pi} \operatorname{sgn}(\cos(\phi - \theta))\,\mu(d\phi) = \int_0^\pi \operatorname{sgn}(-\cos(\psi - \theta))\,\mu(d\psi) = -\int_0^\pi \operatorname{sgn}(\cos(\psi - \theta))\,\mu(d\psi).$$
The two integrals cancel identically, giving $D_\mu(\theta) = 0$. ∎

*Example (Quadrupole):* The distribution $p(\phi) = \frac{1 + \varepsilon\cos 2\phi}{2\pi}$ has $D_\mu(\theta) = 0$ everywhere on $[0, \pi)$, despite being nonuniform.

## 6. Structural implications for Obelisk

In Obelisk's measurement architecture:
1. **Separation of roles:** Paired orthogonal arms in the local right-triangle construction define coordinate setpoints; they do **not** provide rotation-invariant angular coverage.
2. **Need for higher-order designs:** Detecting third-order harmonics (octupole) requires at least a 3-design or continuous axial integration $\theta \bmod \pi$.
3. **Odd vs. even asymmetry:** Half-circle contrast measures **antipodal asymmetry** (odd harmonics), complementing signed scalar association and triangle-loop invariants, which resolve even-order and chiral geometric features.
