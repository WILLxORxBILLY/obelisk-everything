---
title: Minimum Predictive Dimension for Stochastic Fluctuation Dynamics (Investigation VII)
status: conditional-result
layer: dynamics
sources:
  - history/STEERING_SESSION/record/turns/turn_058.md (not in repo; steering-session turn 58, the pasted Investigation VII report)
  - note: this file is the preserved proof and does not depend on that turn file being present
  - engine/checks_2031/check_predictive_state.py
  - engine/checks_2031/check_spectral_predictive_state.py
  - engine/checks_2031/check_field_predictive_closure.py
breaks_ceilings: []
---

> [!IMPORTANT]
> **Plain words.** How much information does a macroscopic state need to retain in order to predict the future stochastic evolution of a system with unresolved microscopic degrees of freedom? Investigation VII proves for the Gaussian fluctuation limit of the one-dimensional symmetric exclusion process (SSEP) that:
> 1. **Single terminal forecast:** A finite covariance matrix ($d \le r$) exactly predicts the terminal Gaussian law, regardless of infinite microscopic depth.
> 2. **Delayed trajectory forecasting ($\tau > 0$):** Exactly $d_\varepsilon(\tau, T) = \Theta(\sqrt{\log(1/\varepsilon)})$ continuous coordinates are necessary and sufficient, because diffusion exponentially suppresses high-frequency hidden modes.
> 3. **Trajectory forecasting from time zero ($\tau = 0$):** Dimension lies between $c\log(1/\varepsilon)$ and $C[\log(1/\varepsilon)]^2$, achieved by compressing the complex-analytic covariance response itself.
> 4. **Ideal continuous path in Total Variation:** Provably impossible for any finite continuous encoder (uniform error $\ge 1/2$), because continuous quadratic variation distinguishes noise intensities almost surely.
> 5. **Operational boundary:** The encoder evaluates statistics of the initial profile or future covariance response (offline preparation); online acquisition from finite microscopic samples is a separate operational cost.

# Minimum Predictive Dimension for Stochastic Fluctuation Dynamics

*Investigation VII — Restored from Steering Session Turn 58*

## How much information does accurate stochastic prediction require?

The strongest finding is that minimum predictive dimension is not a single number. It changes fundamentally with the prediction task, the observation time, and the metric used to compare probability laws.

For nonequilibrium symmetric exclusion, three different answers can be proved:

- One fixed future time: A finite number of covariance statistics gives exact prediction of the limiting Gaussian transition law, regardless of how many microscopic density modes are unresolved.
- An entire future trajectory, measured by a weak Gaussian-law metric: The required dimension grows only logarithmically or polylogarithmically as accuracy improves. Exact sufficiency requires infinitely many coordinates, but accurate prediction can be remarkably inexpensive.
- An entire continuously observed trajectory, measured in total variation: No finite-dimensional continuous representation achieves uniformly small error. Arbitrarily small differences in noise intensity remain perfectly distinguishable through quadratic variation.

The last distinction is essential. Two stochastic processes can be extremely close for ordinary forecasting purposes while their continuous-path probability measures are mutually singular.

The principal quantitative result is particularly sharp for forecasting after a positive waiting time:

\[ \boxed{ d_\varepsilon(\tau,T) \asymp \sqrt{\log(1/\varepsilon)} \qquad (\tau>0,\ T>0). } \]

This holds for a fixed finite set of generator-selected Fourier modes of the limiting SSEP fluctuation process, under the continuous-encoder criterion defined below. It remains valid over bounded-profile classes, bounded Sobolev balls, and bounded analytic-profile classes, with constants depending on the class and the waiting time.

For prediction beginning at time zero, I obtain the near-matching bounds

\[ \boxed{ c\log(1/\varepsilon) \ \lesssim\ d_\varepsilon(0,T) \ \lesssim\ C[\log(1/\varepsilon)]^2 } \]

over the unrestricted smooth density profiles bounded uniformly away from zero and one. The upper construction does not require a uniform derivative bound.

These are claims about the limiting stochastic prediction problem. The microscopic SSEP transfer has additional regularity-dependent error terms and is addressed separately below.

## 1. Define the prediction problem precisely

Let the conserved hydrodynamic density evolve on the circle:

\[ u_t=e^{t\Delta}u_0, \qquad \int_{\mathbb T}u_0=\rho. \]

Assume

\[ \delta\le u_0(x)\le1-\delta \]

for some fixed \(0<\delta<1/2\), and initially take \(\rho=1/2\).

Select a fixed number \(J\) of nonconstant low Fourier frequency levels, using the microscopic generator's eigenvectors.

Their limiting fluctuation vector satisfies

\[ dX_t=-\Lambda X_t\,dt+B_{u_0}(t)\,dW_t, \]

where \(\Lambda\) is diagonal and

\[ B_{u_0}(t)B_{u_0}(t)^\top=Q_{u_0}(t), \]

with

\[ \boxed{ Q_{ij}(t) = 2\int_{\mathbb T} u_t(x)(1-u_t(x)) \phi_i'(x)\phi_j'(x)\,dx. } \tag{1} \]

Let \(r=J(2J+1)\), the number of independent entries in a symmetric covariance matrix for \(2J\) real observed modes.

For a forecast initiated at time \(\tau\), the conditional future transition law, given \(X_\tau=x\), is Gaussian:

\[ X_t\mid X_\tau=x \sim \mathcal N\left( e^{-\Lambda(t-\tau)}x,\, C^\tau_{u_0}(t) \right), \]

where

\[ \boxed{ C^\tau_{u_0}(t) = \int_\tau^t e^{-\Lambda(t-s)} Q_{u_0}(s) e^{-\Lambda(t-s)}\,ds. } \tag{2} \]

The noise covariance depends on the unresolved hydrodynamic profile, but not on the realized value \(x\).

### The predictive metric

For this fixed Gaussian class, define

\[ \boxed{ D_{\tau,T}(u,v)= \sup_{t\in[\tau,\tau+T]} \left\| C^\tau_u(t)-C^\tau_v(t) \right\|_F. } \tag{3} \]

This is a metric on the distinct conditional Gaussian transition-law families, with profiles producing identical laws identified.

It is also a meaningful metric on the complete Gaussian path laws in this setting. For \(s\le t\),

\[ \operatorname{Cov}(X_s,X_t\mid X_\tau) = C^\tau_u(s)e^{-\Lambda(t-s)}. \]

Consequently, all finite-time Gaussian distributions are determined by the trajectory of covariance matrices in (2).

Uniform convergence in (3), together with the uniform diffusion bounds here, implies weak convergence of the corresponding continuous-path Gaussian laws.

This metric is deliberately weaker than total variation on path space.

### Stable predictive dimension

For an admissible profile class \(\mathcal U\), define

\[ \boxed{ d_\varepsilon(\tau,T;\mathcal U) = \min\left\{ d: \begin{array}{l} P:\mathcal U\to\mathbb R^d\text{ is continuous},\\ \widehat C:P(\mathcal U)\to C([\tau,\tau+T])^{r},\\ \displaystyle\sup_{u\in\mathcal U} \|\widehat C(P(u))-C^\tau_u\|_\infty \le\varepsilon \end{array} \right\}. } \tag{4} \]

The decoder must produce valid Gaussian transition covariances. The constructions below satisfy that requirement.

The encoder may depend on \(\varepsilon,\tau,T\), and the declared regularity class.

It may use nonlinear profile statistics, including future covariance-response measurements computed from the known hydrodynamic generator.

The continuity requirement prevents an exact infinite-dimensional encoding hidden in a discontinuous numerical code. It does not impose a uniform Lipschitz constant; quantitative precision and stability are considered separately in the bit-budget analysis.

The current observed fluctuation value \(X_\tau\) is supplied to the predictor. Its current probability law may also be supplied separately. Since the transition covariance does not depend on that law, the principal definition measures only the additional deterministic information about the hydrodynamic profile needed for future stochastic prediction.

This removes the ambiguity that affected earlier claims about minimum sufficient information.

## 2. The first surprise: a single terminal forecast is already finite-dimensional

Suppose only the law of \(X_{\tau+T}\) conditional on \(X_\tau=x\) is required.

Then the entire influence of the unknown profile is summarized by the one matrix

\[ C^\tau_{u_0}(\tau+T). \]

It has at most \(r\) independent real entries.

Define the encoder

\[ P_T(u_0)=C^\tau_{u_0}(\tau+T). \]

It is continuous in the profile, and the decoder is exact.

Therefore

\[ \boxed{ d_0^{\mathrm{terminal}}\le r. } \tag{5} \]

For one real observed mode,

\[ \boxed{d_0^{\mathrm{terminal}}\le1.} \]

This is exact, not approximate.

The hidden profile may be infinite-dimensional, and the mobility may be nonlinear. Nevertheless, one scalar conditional variance suffices for one fixed-horizon Gaussian forecast.

The previous infinite-dimensional no-go theorem concerned a whole family of future transition laws, not one preselected terminal time.

Thus:

A claim of infinite-dimensional minimum predictive state is false unless the prediction task requires multiple future horizons, a complete future trajectory, or a dynamically reusable state.

The covariance at a chosen terminal time is a task-specific encoding; it is not an autonomous state that can be updated without additional hidden information.

## 3. The strongest quantitative theorem: delayed forecasting

Let \(\mathcal U_\delta\) be the smooth half-filled profiles satisfying

\[ \delta\le u_0\le1-\delta, \qquad \int_{\mathbb T}u_0=\frac12. \]

Also consider the restricted classes

\[ \mathcal U_{s,R} = \{u\in\mathcal U_\delta:\|u-\tfrac12\|_{H^s}\le R\} \]

and

\[ \mathcal U_{a,R}^{\mathrm{an}} = \left\{ u\in\mathcal U_\delta: \sum_{n\in\mathbb Z}e^{2a|n|} |\widehat{u-\tfrac12}(n)|^2\le R^2 \right\}. \]

Assume each class has positive radius and contains an open family of nonconstant profiles.

### Theorem 1 — Sharp delayed predictive dimension

For every fixed \(J\ge1\), \(\tau>0\), and \(T>0\), there are positive constants \(c,C,\varepsilon_0\), depending on the class, \(J,\tau,T\), such that

\[ \boxed{ c\sqrt{\log(1/\varepsilon)} \le d_\varepsilon(\tau,T;\mathcal U) \le C\sqrt{\log(1/\varepsilon)} } \tag{6} \]

for \(0<\varepsilon<\varepsilon_0\).

This applies to all three classes above.

Equivalently, if \(E_d\) denotes the smallest achievable worst-case covariance-trajectory error using \(d\) continuous profile coordinates, then

\[ \boxed{ e^{-C(d+1)^2} \ \lesssim\ E_d(\tau,T) \ \lesssim\ e^{-c(d+1)^2}. } \tag{7} \]

The statement is asymptotic in \(d\). Small dimensions may have different behavior.

The upper bound uses ordinary Laplacian spectral coordinates. The lower bound applies to every continuous nonlinear encoder, including mobility statistics, covariance-response statistics, and nonlinear combinations of the density modes.

Thus Fourier truncation is order-optimal for delayed stochastic forecasting, although it need not have the best constants.

### Proof of the upper bound

Write

\[ h=u_0-\frac12 = \sum_{n\ne0}h_ne^{inx}. \]

Because

\[ \chi\left(\frac12+h_t\right) = \frac14-h_t^2, \]

and products \(\phi_i'\phi_j'\) have Fourier support within \(|\ell|\le2J\), every nonlinear covariance contribution comes from pairs of density frequencies satisfying

\[ n+m=\ell,\qquad |\ell|\le2J. \]

Retain the coefficients \(|n|\le K\) and construct the covariance approximation

\[ \widehat Q_{ij,K}(t) = 2\int_{\mathbb T} \left[\frac14-(\Pi_K e^{t\Delta}h)^2\right] \phi_i'\phi_j'\,dx, \]

where \(\Pi_K\) is the Fourier projection.

For every omitted pair, at least one of \(|n|,|m|\) exceeds \(K\), and the other must exceed \(K-2J\).

Therefore its heat-decay factor satisfies

\[ e^{-(n^2+m^2)t} \le e^{-[K^2+(K-2J)^2]t}. \]

Cauchy–Schwarz gives, for \(K>2J\),

\[ \boxed{ \|Q_u(t)-\widehat Q_K(t)\|_F \le C_JR_s^2(K-2J)^{-2s} e^{-[K^2+(K-2J)^2]t} } \tag{8} \]

on an \(H^s\) ball. Set \(s=0\) and use the uniform \(L^2\) bound for \(\mathcal U_\delta\).

The approximation \(\widehat Q_K\) need not be positive semidefinite because a sharp Fourier truncation need not preserve positivity of the density.

This is repaired without increasing the covariance error: replace \(\widehat Q_K(t)\) by its orthogonal projection onto the cone of positive semidefinite matrices. Since the exact \(Q_u(t)\) belongs to that cone, the projection is nonexpansive in Frobenius norm.

Integrating the resulting error through the linear fluctuation evolution gives

\[ \boxed{ D_{\tau,T}(u,\widehat u_K) \le C_JR_s^2 (K-2J)^{-2s} \frac{ e^{-[K^2+(K-2J)^2]\tau} }{ K^2+(K-2J)^2 }. } \tag{9} \]

Here \(\widehat u_K\) denotes the finite-coordinate predictor, not necessarily a physical density profile.

The encoder consists of the real and imaginary parts of the density Fourier coefficients through frequency \(K\), so its dimension is at most \(2K\).

Choose

\[ K=2J+ \left\lceil C_{\tau,J}\sqrt{\log(C/\varepsilon)} \right\rceil. \]

Then the error is at most \(\varepsilon\).

This establishes

\[ \boxed{ d_\varepsilon(\tau,T) \le C\sqrt{\log(1/\varepsilon)}. } \]

For analytic profiles, the Fourier coefficients have additional exponential suppression, but the diffusive factor \(e^{-2K^2\tau}\) dominates the asymptotic accuracy scale. Analyticity improves constants and moderate-accuracy performance; it does not change the leading \(\sqrt{\log(1/\varepsilon)}\) order when \(\tau\) is fixed and positive.

### Proof of the lower bound

The key step is to construct many distinguishable future covariance trajectories while allowing an arbitrary nonlinear encoder.

Fix a prospective encoder dimension \(d\), and let \(r\) be the number of independent entries in the supplied current Gaussian covariance matrix.

Set

\[ M=d+r+2. \]

Choose an integer \(L>2J\), and use the high-frequency band

\[ k_j=L(M+j), \qquad j=1,\ldots,M. \]

Consider profiles

\[ \boxed{ u_0^{\mathbf b}(x) = \frac12+ \sum_{j=1}^M\sqrt{b_j}\cos(k_jx), } \tag{10} \]

with the weights \(b_j\) close to a common small positive value and constrained by

\[ \sum_j b_j=\text{constant}. \]

For sufficiently small weights, all these profiles lie in \(\mathcal U_\delta\).

To place the construction in a bounded \(H^s\) ball, scale the common weight as

\[ b_j^{(0)} = \frac{\beta}{ M^2(1+k_M^2)^s }. \]

For an analytic ball, use

\[ b_j^{(0)} = \frac{\beta e^{-2ak_M}}{M^2}. \]

Here \(\beta>0\) is a sufficiently small fixed constant.

The selected low-density projections are identical. Their initial Gaussian fluctuation covariance matrices are also identical because all high frequencies and their pairwise differences exceed \(2J\), and \(\sum b_j\) is fixed.

The first sine-mode noise is

\[ q_{\mathbf b}(t) = \frac12-\sum_{j=1}^M b_je^{-2k_j^2t}. \]

Its conditional variance after \(\tau\) is

\[ C^\tau_{\mathbf b}(t) = \frac{1-e^{-2(t-\tau)}}4 - \sum_j b_j \int_\tau^t e^{-2(t-s)}e^{-2k_j^2s}\,ds. \tag{11} \]

We must prove that the \(M\) weights remain quantitatively identifiable from this future variance trajectory.

Choose a short time spacing

\[ h=\frac{\gamma}{L^2M^2} \]

with fixed \(\gamma>0\), and sample at

\[ t_i=\tau+ih,\qquad i=0,\ldots,M. \]

For large \(M\), these times all lie within \([\tau,\tau+T]\).

Set \(\lambda_j=2k_j^2\). Taking the filtered variance differences

\[ C^\tau(t_{i+1})-e^{-2h}C^\tau(t_i) \]

removes the contribution from accumulated variance before \(t_i\).

For the component associated with weight \(b_j\), the remaining coefficient is

\[ \boxed{ e^{-\lambda_j\tau} \frac{e^{-2h}-e^{-\lambda_jh}}{\lambda_j-2} \left(e^{-\lambda_jh}\right)^i. } \tag{12} \]

The resulting observation matrix is a Vandermonde matrix, multiplied by positive diagonal factors.

Its nodes

\[ z_j=e^{-\lambda_jh} \]

lie in a fixed subinterval of \((0,1)\) and satisfy

\[ |z_i-z_j|\ge c\frac{|i-j|}{M}. \]

The Vandermonde determinant therefore obeys

\[ |\det V| = \prod_{i<j}|z_j-z_i| \ge e^{-CM^2}. \]

Using \(\|V\|_2\le M\) gives

\[ \sigma_{\min}(V)\ge e^{-C'M^2}. \]

The other diagonal factors are bounded below by

\[ cM^{-2}e^{-C\tau M^2}. \]

Consequently, the map from the \(M\) spectral weights to the sampled conditional-variance trajectory has smallest singular value bounded below by

\[ \boxed{ \sigma_{\min}\ge M^{-2}e^{-C(1+\tau)M^2}. } \tag{13} \]

Now restrict the weights to a small sphere in the hyperplane \(\sum_jb_j=\text{constant}\).

This sphere has dimension \(M-2=d+r\).

Apply Borsuk–Ulam to the combined continuous map consisting of the candidate \(d\) statistics and the \(r\) independent entries of the observed current Gaussian covariance matrix.

There are antipodal weight vectors \(\mathbf b_+,\mathbf b_-\) for which all that supplied information agrees.

But their weight vectors differ by a fixed positive distance relative to the chosen amplitude scale.

The singular-value bound implies their future variance trajectories differ by at least

\[ \boxed{ D_{\tau,T}(u_+,u_-) \ge e^{-C''M^2} } \tag{14} \]

for sufficiently large \(M\).

Polynomial Sobolev-amplitude losses, and even the exponential-in-\(M\) losses required by a fixed analytic norm, are absorbed into the \(e^{-CM^2}\) bound.

Any one decoded covariance trajectory must therefore have error at least half that separation for one of the two profiles.

Since \(M=d+r+2\),

\[ \boxed{ E_d(\tau,T)\ge e^{-C(d+r+2)^2}. } \]

Inverting the inequality proves

\[ d_\varepsilon(\tau,T) \ge c\sqrt{\log(1/\varepsilon)}. \]

This completes the sharp delayed-forecast theorem.

The lower bound is not a statement about the optimality of a particular truncation algorithm. It applies to all continuous nonlinear encoders of the allowed dimension.

## 4. Forecasting from time zero: a different compression law

A forecast initiated at \(t=0\) must account for noise generated during the rapid relaxation of arbitrarily high density modes.

This is harder than forecasting after \(\tau>0\).

But it is still much easier than reconstructing the density profile.

### Theorem 2 — Near-sharp full-horizon complexity

For fixed \(J,T,\delta\), the class \(\mathcal U_\delta\), and any fixed finite-order Sobolev ball containing a nontrivial neighborhood of the uniform profile,

\[ \boxed{ c\log(1/\varepsilon) \le d_\varepsilon(0,T) \le C[\log(1/\varepsilon)]^2. } \tag{15} \]

The lower bound applies to arbitrary continuous nonlinear encoders.

The upper bound is achieved by encoding samples of the future covariance response itself, not the underlying density Fourier coefficients.

No uniform derivative bound on \(u_0\) is required for that upper bound.

### The constructive upper bound: compress the covariance trajectory

For any observed mode pair, write

\[ Q_{ij}(t) = 2\int \left[\frac14-(e^{t\Delta}h)^2\right] \phi_i'\phi_j'\,dx, \qquad h=u_0-\frac12. \]

Extend the time variable to \(z\in\mathbb C\) with \(\operatorname{Re}z>0\).

Because the heat semigroup is an \(L^2\) contraction for complex times with nonnegative real part,

\[ \|e^{z\Delta}h\|_2\le\|h\|_2. \]

Therefore each \(Q_{ij}(z)\) is holomorphic on the right half-plane and satisfies

\[ \boxed{ |Q_{ij}(z)|\le B_J \qquad(\operatorname{Re}z>0), } \tag{16} \]

where \(B_J\) is independent of the initial profile.

This uniform analyticity has an important computational consequence.

Choose an initial time cutoff

\[ t_0\asymp\frac{\varepsilon}{B_J}. \]

On the initial interval \([0,t_0]\), approximate the noise covariance by its value at \(t_0\). The accumulated covariance error is at most \(O(B_Jt_0)=O(\varepsilon)\).

Partition the remaining interval geometrically:

\[ [t_0,2t_0],\quad[2t_0,4t_0],\quad\ldots \]

until \(T\).

There are

\[ m=O(\log(B_JT/\varepsilon)) \]

such intervals.

On each \([a,2a]\), the covariance response is analytic in a Bernstein ellipse of a fixed shape contained in the right half-plane.

Chebyshev interpolation of degree \(p\) therefore has error

\[ \|Q-Q_p\|_\infty\le C B_J2^{-p}. \]

Choose

\[ p=O(\log(B_JT/\varepsilon)). \]

The encoder stores the \(r\) independent covariance entries at the Chebyshev nodes on every interval.

The dimension is

\[ d=r\,m(p+1), \]

so

\[ \boxed{ d=O_J([\log(1/\varepsilon)]^2). } \tag{17} \]

To ensure that the reconstructed covariance defines a valid stochastic diffusion, project each interpolated symmetric matrix onto the positive-semidefinite cone. That projection is nonexpansive in Frobenius norm.

Integrating the reconstructed covariance gives a valid conditional Gaussian transition process.

Its accumulated covariance error is at most \(\varepsilon\) after choosing the constants in \(t_0\) and \(p\).

This supplies the actual encoder, decoder, and prediction-error proof.

The state coordinates are dynamically generated covariance-response measurements. They are nonlinear statistics of the initial density.

This is not arbitrary finite-resolution rounding.

### Why this matters

For unrestricted smooth profiles, Fourier coefficients above an arbitrarily high frequency can influence the initial noise intensity.

A density-spectral truncation therefore needs many coordinates to reproduce the noise accurately at \(t=0\).

But the observed stochastic process does not depend on instantaneous noise intensity alone. It depends on integrated noise.

Very high density frequencies relax rapidly. Their noise contributions have correspondingly short lifetimes.

A nonlinear encoder that compresses the covariance trajectory can exploit this lifetime structure directly.

It can achieve polylogarithmic dimension even when a straightforward Fourier truncation needs a power of \(1/\varepsilon\).

## 5. The lower bound: logarithmic complexity cannot be eliminated

The upper bound alone might suggest that a cleverer nonlinear encoding could reduce the required dimension to a constant.

The next result rules that out.

### Proposition — Logarithmic minimax lower bound

For the bounded smooth-profile class, and for every fixed finite-order Sobolev ball with positive radius,

\[ \boxed{ E_d(0,T)\ge c(d+2)^{-5/2}e^{-C_s(d+2)}. } \tag{18} \]

Consequently,

\[ \boxed{ d_\varepsilon(0,T) \ge c_s\log(1/\varepsilon) - O_s(\log\log(1/\varepsilon)). } \tag{19} \]

### Proof

Set

\[ M=d+2 \]

and choose widely separated frequencies

\[ k_j=R^j,\qquad j=1,\ldots,M, \]

where \(R\) is a sufficiently large fixed integer, also chosen so that \(k_1>2J\) and \(1/(2k_1^2)\le T\).

Use the same fixed-sum spectral-weight family

\[ u_0^{\mathbf b} = \frac12+\sum_j\sqrt{b_j}\cos(k_jx). \]

For the bounded-profile class, choose common central weights of order \(M^{-2}\). For an \(H^s\) ball, scale them by \(k_M^{-2s}\).

The full initial Gaussian law of every retained low mode is constant throughout the weight family.

Borsuk–Ulam again forces two antipodal weight vectors \(\mathbf b_\pm\) with identical encoded state.

Their first sine-mode variance difference is

\[ \Delta V(t) = -\sum_j(b_{+,j}-b_{-,j})H_{k_j}(t), \]

where

\[ H_k(t)= \frac{e^{-2t}-e^{-2k^2t}}{2(k^2-1)}. \]

Sample this difference at

\[ t_i=\frac1{2k_i^2}. \]

Let \(\lambda_i=2k_i^2\), and form the matrix

\[ B_{ij}=\lambda_iH_{k_j}(1/\lambda_i). \]

It has the integral representation

\[ B_{ij} = \int_0^1 e^{-2(1-z)/\lambda_i} e^{-(\lambda_j/\lambda_i)z}\,dz. \]

Because the frequencies grow geometrically, this matrix is uniformly close to the lower-triangular matrix with diagonal entries

\[ a=1-e^{-1} \]

and entries equal to one strictly below the diagonal.

The latter matrix has an inverse uniformly bounded in the \(\ell^\infty\) operator norm. To see this, solve

\[ y_i=av_i+\sum_{j<i}v_j. \]

Writing \(S_i=\sum_{j\le i}v_j\),

\[ S_i=\frac{y_i}{a} -\frac{1-a}{a}S_{i-1}. \]

Since

\[ \frac{1-a}{a}=\frac1{e-1}<1, \]

the recurrence is uniformly stable.

For sufficiently large fixed \(R\), the perturbation does not destroy invertibility. Hence

\[ \|Bv\|_\infty\ge c\|v\|_\infty. \]

A unit vector \(v\in\mathbb R^M\) satisfies \(\|v\|_\infty\ge M^{-1/2}\), and

\[ \lambda_M=2R^{2M}. \]

The opposite points supplied by Borsuk–Ulam therefore have variance-trajectory separation at least

\[ c\,M^{-5/2}R^{-2(s+1)M}. \]

This is (18), after absorbing constants into \(C_s\).

Thus every continuous \(d\)-coordinate encoder loses at least exponentially small, but nonzero, predictive information.

Combining the two directions gives

\[ \boxed{ \log(1/\varepsilon) \ \lesssim\ d_\varepsilon(0,T) \ \lesssim\ [\log(1/\varepsilon)]^2. } \]

This is near-matching up to one logarithmic factor.

The gap remains unresolved. The proof does not establish whether the true optimum is logarithmic, log-squared, or an intermediate rate.

## 6. Comparing regularity classes and compression methods

The following table summarizes the proved asymptotic bounds. Constants depend on the fixed profile class, observation modes, and horizon.

| Initial profile class                                  | Full path from \(0\)                                                 | Conditional future after fixed \(\tau>0\) |
| ------------------------------------------------------ | ---------------------------------------------------------------------- | ------------------------------------------- |
| Smooth, uniformly bounded; no uniform derivative bound | Between \(\log(1/\varepsilon)\) and \(\log^2(1/\varepsilon)\)      | \(\Theta(\sqrt{\log(1/\varepsilon)})\)    |
| Bounded \(H^s\) ball, finite \(s\ge0\)             | Between \(\log(1/\varepsilon)\) and \(\log^2(1/\varepsilon)\)      | \(\Theta(\sqrt{\log(1/\varepsilon)})\)    |
| Bounded analytic spectral class                        | Between \(\sqrt{\log(1/\varepsilon)}\) and \(\log(1/\varepsilon)\) | \(\Theta(\sqrt{\log(1/\varepsilon)})\)    |

The analytic full-path lower bound follows by applying the band-limited Vandermonde construction of the delayed theorem with \(\tau=0\). The analytic amplitude restriction contributes an \(e^{-CM}\) factor, which is absorbed into the resulting \(e^{-CM^2}\) separation.

### Direct Fourier truncation

For a bounded \(H^s\) ball, the spectral argument also gives, from time zero,

\[ \boxed{ E_K^{\mathrm{Fourier}}(0,T) \le C_{J,s}R^2K^{-(2s+2)}. } \tag{20} \]

The extra two powers arise because the unresolved high-frequency mobility contribution is integrated over its short diffusive lifetime.

For an analytic ball,

\[ \boxed{ E_K^{\mathrm{Fourier}}(0,T) \le CR^2K^{-2}e^{-2a(K-2J)}. } \tag{21} \]

These imply

\[ d_\varepsilon^{\mathrm{Fourier}} = O(\varepsilon^{-1/(2s+2)}) \]

for finite Sobolev regularity, and

\[ d_\varepsilon^{\mathrm{Fourier}} = O(\log(1/\varepsilon)) \]

for analytic profiles.

The Sobolev Fourier bound is generally inferior to direct covariance-response compression at sufficiently high accuracy.

The analytic Fourier bound is stronger than the general log-squared covariance-sampling bound.

### What this proves about optimal observables

A density-spectral representation is not universally optimal.

For a forecast beginning at initialization, direct nonlinear measurements of the future covariance response can be substantially more efficient than retaining density Fourier coordinates.

But after any fixed positive waiting time, spectral truncation achieves the optimal dimension order even against arbitrary nonlinear continuous representations.

Thus the earlier question, “Is the optimal predictive state spectral?”, has a nonuniform answer:

At positive waiting times, spectral coordinates are asymptotically dimension-optimal. At initialization, nonlinear covariance-response coordinates can achieve better compression, and the exact optimal rate remains open.

The waiting time changes the topology of the prediction problem through parabolic smoothing.

## 7. A sharp counterexample to using total variation as the accuracy metric

The previous theorems use a weak Gaussian-law metric.

That choice is not innocuous. A different, mathematically legitimate metric gives a completely different answer.

### Theorem 3 — Infinite predictive dimension at every small total-variation tolerance

Let \(\mathbb P_u^{\tau,T}\) denote the conditional law of the complete continuous fluctuation path

\[ (X_t)_{t\in[\tau,\tau+T]} \]

for a fixed current state \(X_\tau=x\).

Measure prediction error using total variation on continuous-path space.

Then, for every fixed finite \(d\),

\[ \boxed{ \inf_{P,\widehat{\mathbb P}} \sup_{u\in\mathcal U} \left\| \mathbb P_u^{\tau,T} - \widehat{\mathbb P}_{P(u)} \right\|_{\mathrm{TV}} \ge\frac12. } \tag{22} \]

Here \(P:\mathcal U\to\mathbb R^d\) is continuous, and the infimum ranges over all decoders into path probability laws.

Consequently,

\[ \boxed{ d_\varepsilon^{\mathrm{TV}}=\infty \qquad(0<\varepsilon<1/2). } \tag{23} \]

This remains true after any fixed positive waiting time.

### Proof

For a continuous diffusion,

\[ [X_i,X_j]_t = \int_\tau^t Q_{ij}(s)\,ds \]

is its pathwise quadratic covariation.

Under the conditional Gaussian model, this is a deterministic function of time, determined by the hidden hydrodynamic profile.

If two profiles have different covariance-response signatures on \([\tau,\tau+T]\), their quadratic-covariation trajectories differ.

Hence the corresponding continuous-path probability measures are mutually singular.

Their total-variation distance is exactly one.

For any fixed \(d\), the dimension-obstruction construction from the previous sections produces two profiles with the same \(d\)-dimensional continuous statistic but different future covariance signatures.

The decoder must assign them the same predicted path measure.

By the triangle inequality, at least one prediction must have total-variation error at least \(1/2\).

This proves the theorem.

### Interpretation

A difference in noise intensity can be arbitrarily small and yet exactly observable through the quadratic variation of an ideal, continuously recorded path.

Therefore:

\[ \boxed{ \text{Weak prediction error}\to0 \quad\not\Rightarrow\quad \text{total-variation path error}\to0. } \]

Under weak covariance-based prediction, a few coordinates can be highly effective.

Under continuous-path total variation, no finite number suffices at any error below \(1/2\).

This is not a contradiction. The two metrics describe different observational capabilities.

At finite microscopic \(N\), the situation is different again. Since the inhomogeneous Bernoulli initial laws assign positive probability to every configuration, any two such initial laws are mutually absolutely continuous. Evolving them under the same finite-state exclusion process preserves equivalence of their finite-time microscopic path laws and of their observed-path pushforwards.

Thus the limiting singularity must not be transferred backward into a claim that finite-\(N\) observed path laws are mutually singular.

This is another reason quantitative Gaussian weak convergence does not automatically give quantitative total-variation convergence.

## 8. Dimension versus bits: the operational cost of precision

A \(d\)-dimensional real vector is not a \(d\)-bit state.

Without a finite precision requirement, one real coordinate can contain arbitrarily many bits.

Define a separate quantity

\[ B_\varepsilon = \left\lceil \log_2 N_\varepsilon(\mathfrak S(\mathcal U),D) \right\rceil, \]

where \(N_\varepsilon\) is the smallest number of predictive covariance trajectories needed to cover the admissible covariance-signature set within error \(\varepsilon\).

This is the number of bits needed to identify a prediction to the specified resolution, up to the chosen coding convention.

It is an operational covering-number quantity, not Shannon entropy of the microscopic configuration. A finite-resolution encoder is necessarily discontinuous at quantization boundaries; it is evaluated for error stability at the selected resolution rather than exact continuity.

### Proven bounds

For the bounded smooth-profile class, the preceding constructions imply:

| Forecasting task                     | Continuous state dimension                          | Bit budget                                                  |
| ------------------------------------ | --------------------------------------------------- | ----------------------------------------------------------- |
| One real mode, one terminal time     | Exactly 1 additional scalar in the nonconstant case | \(\Theta(\log(1/\varepsilon))\)                           |
| Full path from \(0\)               | Between \(\log\) and \(\log^2\)                 | Between \(\Omega(\log)\) and \(O(\log^3)\)              |
| Future path after fixed \(\tau>0\) | \(\Theta(\sqrt{\log})\)                           | Between \(\Omega(\sqrt{\log})\) and \(O((\log)^{3/2})\) |

Here every logarithm in the table has argument \(1/\varepsilon\).

### Upper bit bounds

For delayed spectral prediction, retain

\[ K=O(\sqrt{\log(1/\varepsilon)}) \]

Fourier modes.

Each coefficient lies in a uniformly bounded interval.

Quantizing each coefficient sufficiently accurately, with resolution of order \(\varepsilon/\sqrt K\) up to class-dependent constants, keeps the covariance-prediction error within the required tolerance.

This requires

\[ \boxed{ B_\varepsilon = O\!\left(K\log(K/\varepsilon)\right) = O((\log(1/\varepsilon))^{3/2}). } \tag{24} \]

For time-zero covariance-response sampling, there are \(O(\log^2(1/\varepsilon))\) bounded sample coordinates. Accounting for the logarithmic interpolation amplification, each can be stored with \(O(\log(1/\varepsilon))\) bits.

Thus

\[ \boxed{ B_\varepsilon=O((\log(1/\varepsilon))^3). } \tag{25} \]

### Lower bit bounds

The adversarial spectral-weight families can also be used as packing constructions.

Choose many positive weight vectors with entries differing by small signed perturbations while preserving their sum.

Balanced binary sign vectors provide exponentially many choices:

\[ \#\{\text{distinguishable weights}\}\ge2^{cM}. \]

The Vandermonde lower bound shows that their covariance trajectories remain separated by at least \(e^{-CM^2}\) for delayed prediction.

Choosing

\[ M\asymp\sqrt{\log(1/\varepsilon)} \]

produces an \(\varepsilon\)-packing containing \(2^{cM}\) predictions.

Therefore

\[ \boxed{ B_\varepsilon \ge c\sqrt{\log(1/\varepsilon)}. } \tag{26} \]

The geometrically separated construction similarly gives

\[ B_\varepsilon\ge c\log(1/\varepsilon) \]

for full-path prediction from time zero over bounded smooth and finite-order Sobolev classes.

These lower and upper bit bounds do not match. In particular, optimal state dimension and optimal finite-precision coding rate remain different optimization problems.

## 9. The actual microscopic prediction price

The macroscopic results become relevant to SSEP through the established nonequilibrium fluctuation limit.

For a fixed smooth initial profile \(u_0\), let \(Y_N\) denote the selected microscopic fluctuation modes and \(X\) their Gaussian limit.

For a sufficiently smooth finite-dimensional test \(g\), the quantitative central-limit theorem provides an estimate of the form

\[ \left| \mathbb E_{\nu_{u_0}^N}g(Y_N(t)) - \mathbb Eg(X_t) \right| \le C_{u_0,g,J,T}N^{-1/2}. \tag{27} \]

The relevant theorem is Gess and Konarovskyi's [A Quantitative Central Limit Theorem for the Simple Symmetric Exclusion Process](https://arxiv.org/abs/2408.01238?utm_source=chatgpt.com), assigned to The Annals of Probability, volume 54, issue 6, November 2026.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://rg-sais.de\&sz=32)

Stochastic Analysis in the Sciences



The authors' October 2026 follow-up establishes quantitative approximations for smooth functionals of complete fluctuation trajectories. This is the relevant path-space foundation, although its regularity and test-function hypotheses must be respected.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://arxiv.org\&sz=32)

arxiv.org



### The error decomposition

Let \(\widehat X\) be the Gaussian predictive model constructed from a \(d\)-coordinate compressed state.

For a one-time smooth test,

\[ \begin{aligned} & \left| \mathbb E_{\nu_{u_0}^N}g(Y_N(t)) - \mathbb Eg(\widehat X_t) \right|\\ &\qquad\le \underbrace{ \left| \mathbb E_{\nu_{u_0}^N}g(Y_N(t)) -\mathbb Eg(X_t) \right| }_{\text{microscopic fluctuation error}}\\ &\qquad\quad+ \underbrace{ \left| \mathbb Eg(X_t)-\mathbb Eg(\widehat X_t) \right| }_{\text{macroscopic compression error}}. \end{aligned} \]

For \(g(x)=\cos x\), Gaussian covariance comparison directly bounds the second term by a constant times the covariance-metric error.

Thus, for fixed sufficiently regular \(u_0\),

\[ \boxed{ \text{prediction error} \le C_{u_0,J,T}N^{-1/2} + C_J\varepsilon. } \tag{28} \]

For multitime smooth tests, the covariance-trajectory estimate controls the joint Gaussian covariance matrices; a Gaussian interpolation argument then controls expectations of tests with bounded second derivatives.

For genuinely path-dependent tests, the separate path-space fluctuation approximation must be used. I have not derived a general quantitative bound for all bounded-Lipschitz path functionals.

### The nonuniformity problem

The coefficient \(C_{u_0,J,T}\) depends on the regularity assumptions used in the microscopic fluctuation theorem.

Over the class of all smooth profiles with no uniform derivative bounds, there is no established uniform finite-\(N\) constant from that theorem.

The high-frequency adversarial profiles used in the lower bounds become increasingly oscillatory as \(\varepsilon\to0\).

Therefore their microscopic size must grow sufficiently quickly to resolve those oscillations and satisfy the fluctuation approximation.

A joint limit must account for that dependence.

If a high-regularity class supplies a uniform quantitative microscopic bound \(C_RN^{-1/2}\), then a sufficient condition for total prediction error \(O(\varepsilon)\) is

\[ \boxed{ N\gtrsim(C_R/\varepsilon)^2 } \tag{29} \]

together with microscopic spatial resolution of every retained frequency.

For the delayed spectral encoder this also requires

\[ N\gg\sqrt{\log(1/\varepsilon)}. \]

Without a uniform fluctuation estimate for the chosen profile class, (29) is only a conditional sufficient scaling, not a proved uniform microscopic minimax theorem.

### If the initial profile is not known

The preceding compression results assume the initial hydrodynamic profile, or its predictive statistics, are available through the preparation protocol.

If instead only one microscopic configuration is observed, those statistics must be estimated.

For example, the empirical Fourier estimator

\[ \widehat h_n = \frac1N\sum_{j=0}^{N-1} \left(\eta_j(0)-\frac12\right)e^{-inx_j} \]

has, under the product initial ensemble,

\[ \operatorname{Var}(\widehat h_n)\le\frac1{4N}. \]

Estimating \(K\) modes gives an aggregate root-mean-square coefficient error of order

\[ \sqrt{\frac KN}. \]

Since the finite-mode covariance formula is locally Lipschitz in these coefficients on bounded-density classes, this contributes a further prediction-error term of the same order, alongside spatial discretization bias.

A corresponding sufficient sample-size condition is approximately

\[ N\gg K/\varepsilon^2. \]

For delayed prediction with \(K\asymp\sqrt{\log(1/\varepsilon)}\), this is still a manageable scaling.

This estimator calculation is elementary. A full microscopic conditional-prediction theorem based on a single realized configuration would require additional work. In particular, convergence of joint path laws does not automatically give uniform convergence of regular conditional transition kernels.

## 10. What is established and what is potentially new

The literature already contains the major analytic ingredients.

Quantitative nonequilibrium SSEP fluctuation theory supplies the microscopic stochastic limit. Classical polynomial approximation gives exponential accuracy for analytic functions away from singular endpoints. Geometrically graded \(hp\) approximation and related rational approximation methods exploit the same multiscale mechanism used in the covariance-response encoder.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://arxiv.org\&sz=32)

arxiv.org+2



The abstract idea of minimizing approximation error over continuous nonlinear encoders and decoders is established as manifold width or nonlinear width theory. Jonathan Siegel's 2024 work develops sharp lower bounds for important Sobolev and Besov classes using related topological arguments.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://www.sciencedirect.com\&sz=32)

sciencedirect.com



Thus the tools are not new.

The deductions established in this investigation are more specific:

| Result                                                                                                                    | Status                                                             |
| ------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------ |
| Single-terminal Gaussian prediction requires only a finite covariance matrix                                              | Elementary consequence of Gaussianity                              |
| Delayed predictive dimension \(\Theta(\sqrt{\log(1/\varepsilon)})\) for SSEP mobility and arbitrary continuous encoders | Proved here                                                        |
| Full-path prediction from initialization has dimension between \(\log\) and \(\log^2\)                                | Proved bounds; sharp rate unresolved                               |
| Covariance-response sampling beats naive density truncation for finite Sobolev regularity                                 | Constructive deduction                                             |
| Total variation makes continuous-path compression impossible below error \(1/2\)                                        | Proved from quadratic variation and the topological obstruction    |
| Precision-dependent bit bounds                                                                                            | Derived, not sharp                                                 |
| Finite microscopic size plus compression error                                                                            | Supported for stated smooth tests by the cited fluctuation theorem |
| Uniform microscopic minimax compression across arbitrary smooth profiles                                                  | Not established                                                    |
| Publication-level originality of the quantitative dimension bounds                                                        | Not verified                                                       |

The literature searches did not establish a matching published theorem for the precise predictive covariance-signature family used here. They also did not exclude the possibility that these estimates are consequences of known nonlinear-width results in a different formulation.

Accordingly, the dimension theorems should be treated as mathematical deductions with supplied proofs, not certified new research discoveries.

## 11. Final conclusion — The quantitative law of predictive compression

The investigation has now resolved the central practical ambiguity in the earlier impossibility result.

Exact predictive sufficiency may require infinitely many variables, while accurate stochastic prediction can require astonishingly few.

For the natural, conservative symmetric exclusion process, this occurs because the nonlinear mobility transfers unresolved density information into observed noise, but diffusion suppresses the future influence of that information according to its spectral scale.

The required dimension is controlled not merely by how much hidden information exists, but by how long hidden information remains predictively active.

At a single selected terminal time, one covariance statistic per independent covariance entry is sufficient.

For a fixed-window encoding of the covariance trajectory after a positive waiting time, the minimax dimension grows as

\[ \boxed{ d_\varepsilon\asymp\sqrt{\log(1/\varepsilon)}. } \]

For an entire forecast starting at initialization, the proved bounds are

\[ \boxed{ \log(1/\varepsilon) \lesssim d_\varepsilon \lesssim \log^2(1/\varepsilon). } \]

These hold in the stated weak Gaussian-law metric and for the specified classes of profiles.

The contrast with total variation is absolute: ideal continuous-path quadratic-variation measurements preserve arbitrarily small distinctions, producing an infinite-dimensional requirement at every tolerance below \(1/2\).

This identifies the mathematical boundary between irreducible predictive complexity and usable macroscopic simplicity.

It is not determined by spatial dimension alone, nor by Shannon entropy alone, nor by the mere existence of a conserved density.

The decisive object is the time-dependent observability of hidden mobility information through the selected collective stochastic modes.

For SSEP, that observability has a quantitative compression law.

The principal unresolved theorem is now narrow and consequential: determine whether the full-horizon covariance-signature manifold width is logarithmic, log-squared, or intermediate, and whether its optimal finite-precision coding rate can be characterized independently of a particular encoder.


---

## 12. Operational Boundary: Representation vs. Identification

The critical distinction established in the audit of Investigation VII is between **representation**, **identification**, and **prediction**:

- **Representation:** How many continuous coordinates $d$ are sufficient to parameterize the future conditional covariance trajectory within error $\varepsilon$? Investigation VII proves this is $\Theta(\sqrt{\log(1/\varepsilon)})$ for $\tau > 0$.
- **Identification:** How many physical observations (or how many microscopic configuration samples) are needed to discover those coordinates if the initial hydrodynamic profile $u_0$ is unknown?
- **Prediction:** What accuracy can those estimated coordinates support at finite system size $N$?

### Why Offline Encoders Differ from Real Observers

The encoders constructed in Theorems 1 and 2 access the initial profile $u_0$ through the preparation protocol and evaluate future covariance-response statistics:
$$Q_{ij}(t) = 2\int_{\mathbb T} u_t(x)(1 - u_t(x)) \phi_i'(x)\phi_j'(x)\,dx.$$
This is legitimate for proving existence of a low-dimensional predictive representation (an approximation theorem). However, a physical observer does not receive $u_0$; they receive discrete microscopic configurations or collective boundary measurements.

### The Unified Error Decomposition

For an observer predicting slow fluctuation modes from finite microscopic data, the total error decomposes into four distinct contributions:

$$\text{Total Error} \le \mathcal E_{\text{micro}}(N) + \mathcal E_{\text{est}}(M) + \mathcal E_{\text{approx}}(d) + \mathcal E_{\text{quant}}(B).$$

1. **Microscopic-to-Gaussian CLT error ($\mathcal E_{\text{micro}}$):** Controlled by Gess & Konarovskyi's quantitative CLT for SSEP (Ann. Probab. 54(6), 2026):
   $$\left|\mathbb E_{\nu_{u_0}^N} g(Y_N(t)) - \mathbb E g(X_t)\right| \le C_{u_0, g, J, T} N^{-1/2}.$$
2. **Estimation error ($\mathcal E_{\text{est}}$):** Recovering the low Fourier modes from a single configuration has empirical variance $O(N^{-1})$; identifying adversarial high frequencies $k_j \sim \sqrt{\log(1/\varepsilon)}$ requires sample density $N \gg \sqrt{\log(1/\varepsilon)}$.
3. **Compression error ($\mathcal E_{\text{approx}}$):** For $\tau > 0$, retaining $d = \Theta(\sqrt{\log(1/\varepsilon)})$ coordinates bounds the covariance error by $\le \varepsilon$.
4. **Finite-precision bit budget ($\mathcal E_{\text{quant}}$):** Quantizing the $d$ coordinates requires $B_\varepsilon = O((\log(1/\varepsilon))^{3/2})$ bits.

This operational boundary separates the mathematical existence of a compact predictive state from the protocol needed to acquire it in finite-sample environments.
