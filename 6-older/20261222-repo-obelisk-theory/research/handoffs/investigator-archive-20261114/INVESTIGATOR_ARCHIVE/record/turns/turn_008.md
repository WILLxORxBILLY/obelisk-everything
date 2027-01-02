# Turn 8

User node: `284ea931-d40f-45a8-8352-eaa01bd6a4b1`
When: 2026-11-14 03:23 PM CT

## Shown in the chat

### User · `284ea931-d40f-45a8-8352-eaa01bd6a4b1` · 2026-11-14 03:23 PM CT

Continue the same investigation. Choose **Microscopic Minimax Transfer**, but make the primary goal the operational cost of prediction, not merely transferring another Gaussian approximation bound.

# INVESTIGATION VIII — THE OBSERVATION–COMPRESSION–PREDICTION LAW

Your Investigation VII establishes candidate sharp delayed predictive-dimension bounds and near-sharp time-zero bounds for nonequilibrium SSEP fluctuation laws.

Do not restart. Do not first spend the entire session closing the remaining logarithmic gap.

**The new decisive question is whether the low-dimensional predictive representation can actually be acquired from finite microscopic observations at a comparable informational cost.**

Your existing optimal encoders are permitted to know the initial hydrodynamic profile and evaluate future covariance-response statistics. This is appropriate for existential approximation theory, but it does not establish the observation or computational cost of obtaining those statistics.

We must now distinguish the existence of a compact predictive representation from the ability of a finite observer to discover it.

## First: audit the present theorem

Before extending it, check the delayed lower-bound construction, the Vandermonde singular-value estimate, the Borsuk–Ulam dimension count, and the hypotheses behind the claimed sharp scaling.

Verify that all proposed profile families remain admissible with the claimed uniform constants.

Explicitly preserve the distinction between a task-specific future-response encoder and a dynamically reusable autonomous collective state.

Do not call the original dimension theorem independently verified until those obligations are discharged.

## Primary problem

Consider a finite one-dimensional SSEP with N sites, initialized from a natural family of nonequilibrium product ensembles with profiles in a fixed bounded Sobolev class.

The observer does not know the true initial hydrodynamic profile.

Instead, the observer receives a specified finite observation: initially one microscopic configuration, then optionally a bounded number of discrete-time observations or a restricted set of collective measurements.

Fix a finite set of slow generator-selected fluctuation modes, a positive forecasting horizon, and a predictive-law metric appropriate to finite observations.

**Determine the minimum observational and representational resources needed to predict those modes to error ε.**

Separate and quantify:

- The information supplied by the physical observations.
- The error of estimating predictively relevant statistics.
- The approximation error caused by restricting the macrostate to d coordinates.
- The microscopic-to-Gaussian approximation error.
- The cost of precision, including bits and observational resolution.

For the first theorem, choose the smallest natural statistical experiment that is genuinely tractable.

Do not introduce arbitrary restrictions simply to force a clean result.

## The target theorem

Seek a rigorous bound that combines finite microscopic size, observation quality, and predictive compression.

A schematic objective is:

prediction error ≤ microscopic approximation error + observation/estimation error + compression error.

Establish every term under explicit assumptions.

Where possible, prove matching lower bounds using statistically indistinguishable microscopic preparations that nevertheless produce different future collective laws.

Determine whether the delayed logarithmic compression advantage survives the actual cost of learning the retained predictive state.

Crucially, distinguish convergence of unconditional fluctuation laws from convergence of conditional predictive laws given an observed configuration. The former does not automatically imply the latter.

## The deeper question: observability changes the answer

Investigation VII shows that ideal continuous-path total variation is extremely sensitive to noise covariance, whereas weaker Gaussian-law metrics permit efficient compression.

Investigate what happens when observations have finite sampling frequency, finite precision, and nonzero measurement noise.

Can the apparent infinite-dimensional distinguishability of complete continuous paths disappear under finite-bandwidth observation?

Can you derive a quantitative relationship between temporal resolution, predictive accuracy, and the number of additional state variables required?

Do not artificially assume a physical measurement model that produces a desired result. Derive what follows from a clearly specified observation experiment.

## Standards

Work as one principal investigator. Use at most one independent mathematical refuter if indispensable.

Use the existing SSEP fluctuation theory as established prior art. Carefully check the hypotheses of the 2026 Gess–Konarovskyi results, including the path-space paper, before transferring their estimates.

Prefer a sharp theorem for one clean finite observation experiment over a vague general statement about all collective systems.

If the optimal operational state requires significantly more information than the abstract predictive dimension, quantify that gap.

If it does not, prove the circumstances under which the cheap predictive representation can actually be learned cheaply.

Do not claim the theorem applies to arbitrary social, biological, or quantum systems.

## Final objective

**Determine whether a complex microscopic system can be not only cheaply represented for stochastic forecasting, but cheaply observed and learned for stochastic forecasting.**

This is the missing step between mathematical compression and a usable scientific theory.

Produce the strongest theorem, the sharpest counterexample, its assumptions, verification, prior-art comparison, and the single remaining obstruction.

### Tool · `c247e586-d52b-48c8-beca-3e7824bcb95b` · 2026-11-14 03:23 PM CT

The output of this plugin was redacted.

### Tool · `2ba265c7-bde8-4eb9-b71c-c73b3a9ccbe7` · 2026-11-14 03:23 PM CT

The output of this plugin was redacted.

### Tool · `f0a76d06-199c-4d2b-9695-6bbeb80f73f6` · 2026-11-14 03:23 PM CT

The output of this plugin was redacted.

### Assistant · `b4c40f6a-70f9-474e-a997-66cac9df8761` · 2026-11-14 03:23 PM CT · thoughts

I’m reviewing the proposed argument for hidden errors, especially the Vandermonde separation estimate and whether the claimed exponential bounds genuinely follow. I’ll independently verify the analytical steps before presenting conclusions.

I’m checking the construction’s frequency spacing, Sobolev scaling, analytic decay, and dimensional argument. A key question is whether one-shot observations truly create exponential sample complexity after smoothing, or whether quadratic-functional estimators achieve parametric rates.

I’m now distinguishing worst-case estimation from special equilibrium cases. The likely result is parametric \(N^{-1/2}\) accuracy for smoothed quadratic observables, while a direct Fourier plug-in estimator may require bias correction but not exponential sample sizes.

I’m separating deterministic evolution from stochastic future noise. With the full initial configuration observed, the conditional mean can be propagated directly, while the remaining covariance depends on the smoothed profile and may be estimated at parametric rates.

I’m developing a coupling argument: observing only \(m\) initial sites changes a resampled configuration at at most \(m\) locations, so normalized low-mode forecasts differ by roughly \(m/\sqrt N\), uniformly over time.

I’m narrowing the claim to finite-time forecasts and sparse initial observations, where coupling controls conditioning effects and heat smoothing yields \(m^{-1/2}\) estimation error. I’ll avoid stronger pathwise or exact-current-state claims unless separately justified.

Assessed theorem, bounds, forecasting, and experimental design

### Assistant · `a46dd735-9180-4f21-80d0-eb5e7b0b8e5b` · 2026-11-14 03:26 PM CT · text

I’m auditing the claimed delayed dimension rate before using it. Then I’ll use the smallest observation experiment that supports an exact proof: sample distinct sites from one inhomogeneous Bernoulli preparation, estimate the future mobility covariance, and predict selected SSEP fluctuations. I’ll separate prediction conditional on that sparse observation from prediction conditional on the full microscopic state; those are not interchangeable.

### Assistant · `fa5ea19e-b172-401d-bbfe-8e3637d6c7ba` · 2026-11-14 03:26 PM CT · text

_[empty]_

### Tool · `fdf0281a-4e7e-40e4-825b-bb1508f324ed` · 2026-11-14 03:26 PM CT

The output of this plugin was redacted.

### Tool · `547d8246-4d9a-43f3-b086-1b66196b123a` · 2026-11-14 03:26 PM CT

The output of this plugin was redacted.

### Assistant · `431f12e1-2879-4bb4-99e7-1c0da0a65dee` · 2026-11-14 03:26 PM CT · text

_[empty]_

### Tool · `9d8460cf-4a2d-49ee-a5ca-23ca05621725` · 2026-11-14 03:26 PM CT

The output of this plugin was redacted.

### Assistant · `a82ad261-7182-4a07-b231-ec5d95653d22` · 2026-11-14 03:26 PM CT · thoughts

I’m refining the main result around future innovations rather than exact current-state conditioning. A coupling argument supports uniform sparse-observation control, while finite-time Gaussian limits keep the claim rigorous and appropriately scoped.

I’m focusing on a rigorous theorem for finite-time future innovations under sparse initial sampling. Smoothness assumptions can be made explicit, while avoiding unsupported claims about full-path or exact-state conditioning.

I’m specifying randomized initial-site sampling, a smooth product-density class, and finite-time innovation forecasts. I’m keeping the observable operational while avoiding claims that require conditioning on an exactly observed collective state.

Strengthened the theorem, settled the main result, and defined the experiment

### Assistant · `8855d519-0e4d-4e4c-b19a-9060645a80cb` · 2026-11-14 03:27 PM CT · text

_[empty]_

### Assistant · `68a2d9f4-0dca-43d4-9e56-37cead21fead` · 2026-11-14 03:27 PM CT · thoughts

I’m choosing a finite-time forecasting theorem conditioned on sparse randomized observations. This supports parametric sampling rates and distinguishes accumulated fluctuations from delayed innovations without overclaiming exact-state conditional results.

Formalized the target

### Assistant · `ddeed7ce-70c6-45c6-a05c-22afafe6c534` · 2026-11-14 03:27 PM CT · text

_[empty]_

### Tool · `917c9fa7-cefa-48a6-a549-2b9d61086f50` · 2026-11-14 03:27 PM CT

The output of this plugin was redacted.

### Assistant · `677bc063-b959-4b4a-b6c1-a410cc882fff` · 2026-11-14 03:27 PM CT · thoughts

Searched 10 websites

### Assistant · `c7288f81-5373-4847-bc76-5a3b86a22143` · 2026-11-14 03:27 PM CT · text

The observation calculation gives a stronger result than the earlier heuristic \(K/N\) estimate. For forecasts after a fixed positive waiting time, estimating \(K\) spectral coordinates from \(m\) randomly sampled sites has **prediction error \(O(m^{-1/2})\) with a constant independent of \(K\)**. Heat smoothing suppresses the estimation noise in high modes.

There is also a direct conditional-prediction argument: using the same exclusion stirring clocks, conditioning on \(m\) observed initial sites changes any normalized slow-mode trajectory by at most \(O(m/\sqrt N)\). This permits a rigorous forecast conditional on sparse observations, rather than relying only on unconditional Gaussian convergence.

### Assistant · `f0c2b798-f9d6-4b60-8c8a-c1dfcdf290e7` · 2026-11-14 03:28 PM CT · thoughts

I’m combining coupling, finite-time fluctuation limits, and covariance estimation. The resulting picture is parametric \(m^{-1/2}\) sampling, with additional finite-size and truncation errors, not exponential measurement growth.

I’m narrowing the result to finitely many future innovation times. Randomly sampling \(m\) initial sites estimates the smoothed profile at parametric rate \(m^{-1/2}\), while heat-flow truncation contributes only rapidly decaying spectral error.

The Gaussian predictor can use the estimated covariance; conditioning on sampled sites changes low-mode observables by \(O(m/\sqrt N)\). Thus the total error is roughly \(m^{-1/2}+N^{-1/2}+m/\sqrt N\).

A two-profile testing argument shows \(m\gtrsim\varepsilon^{-2}\) samples are necessary for accuracy \(\varepsilon\), even though only \(K\sim\sqrt{\log(1/\varepsilon)}\) Fourier modes may need encoding.

I’m separating three errors: finite-system Gaussian approximation, estimating the smoothed density from \(m\) sampled sites, and conditioning on those observations. The key bound is \(m^{-1/2}+m/\sqrt N\), with spectral truncation controlled by heat smoothing.

Formulated and refined the forecast theorem with resource bounds

### Assistant · `b16ad331-82da-4862-b339-702b9c549ad8` · 2026-11-14 03:34 PM CT · thoughts

I’m narrowing the claim to finite future-time innovation vectors, conditioned on randomly sampled initial sites. The argument combines smoothing, Gaussian approximation, stirring-based coupling, covariance estimation, and a matching information lower bound.

I’m formulating a rigorous sparse-observation result for exclusion dynamics: estimating finitely many future innovation laws from \(m\) sampled initial occupations, with Sobolev regularity \(s\ge12\).

The central error terms are
\[
m^{-1/2}+\sqrt{m/N}+N^{-1/2}+K^{-2s}+m^{-s},
\]
plus quantization error. Here \(m^{-1/2}\) is statistical estimation, \(\sqrt{m/N}\) is conditioning on the observed microscopic bits, \(N^{-1/2}\) is the fluctuation approximation, and the final terms are spatial truncation errors.

I’m defining the forecast target as
\[
Z_N^\tau(t)=Y_N(t)-e^{-\lambda_N(t-\tau)}Y_N(\tau),
\]
where \(Y_N\) is a selected low Fourier fluctuation mode. This innovation has zero conditional drift after time \(\tau\), so the estimator does not need to know the realized microscopic state at time \(\tau\).

For a profile \(u=\tfrac12+h\), the limiting innovation covariance depends on
\[
Q_u(r)=2\int \chi(u_r(x))\,\phi'(x)\phi'(x)^\top\,dx,
\qquad
\chi(q)=q(1-q),
\]
with \(u_r\) obtained by heat evolution. I’m estimating finitely many Fourier coefficients of \(h\), evolving them under the heat semigroup, and inserting the result into this covariance formula.

With \(m\) uniformly spaced samples,
\[
\widehat h_n=\frac1m\sum_{a=1}^m
\left(\eta_0(x_a)-\tfrac12\right)e^{-inx_a}.
\]
For \(|n|\le K\), the estimation error is \(O(m^{-1/2})\), uniformly over the Sobolev ball; high-frequency aliasing contributes \(O(m^{-s})\). A positive-semidefinite projection keeps the estimated covariance valid.

The conditional-versus-unconditional discrepancy follows from stirring: resample the observed occupations independently, keep all other sites unchanged, and use the same particle motion. Only \(m\) occupations differ, so each normalized low mode changes by \(O(\sqrt{m/N})\) in mean square. This gives a deterministic observation penalty after averaging.

For a fixed finite collection of future times and smooth bounded test functions, the resulting predictive-law error is therefore bounded by
\[
C\left(
m^{-1/2}+\sqrt{m/N}+N^{-1/2}+K^{-2s}+m^{-s}+\text{quantization}
\right).
\]
Choosing \(m\asymp\varepsilon^{-2}\), \(K\asymp\sqrt{\log(1/\varepsilon)}\), and sufficiently large \(N\) yields error \(O(\varepsilon)\).

I’m also checking sharpness. Consider profiles
\[
u_a(x)=\tfrac12+a\cos(kx),
\]
with \(k\) outside the predicted low modes. The future innovation variance changes linearly with \(a\) near any fixed nonzero \(a\), while each sampled Bernoulli observation has Kullback–Leibler divergence \(O((a-a')^2)\). Taking \(|a-a'|\asymp m^{-1/2}\) makes the observation laws difficult to distinguish, but changes the target law by order \(m^{-1/2}\). Le Cam’s argument therefore gives an \(m^{-1/2}\) lower bound, up to finite-\(N\) corrections.

With bit-flip noise of rate \(p<1/2\), the same construction works after debiasing; the sampling error becomes \(O(((1-2p)\sqrt m)^{-1})\). At \(p=1/2\), the samples contain no profile information.

I’m keeping the claim deliberately narrower than a full quenched theorem conditioned on the entire current fluctuation state. The result treats sparse initial observations and finite-dimensional future innovation laws, where the coupling and quantitative central-limit estimates are directly controlled.

Formulated and clarified the forecast theorem

### Assistant · `eeab84c5-eb38-4e55-839c-bfc0edf3198a` · 2026-11-14 03:37 PM CT · text

_[empty]_

### Tool · `30e1cbf7-2242-48f8-86d4-5fbcf6a0e802` · 2026-11-14 03:37 PM CT

The output of this plugin was redacted.

### Tool · `24a1d694-289d-4261-b04f-518d631a0fd3` · 2026-11-14 03:37 PM CT

The output of this plugin was redacted.

### Assistant · `e4bce3c3-10a4-4536-a342-12e2e5799759` · 2026-11-14 03:37 PM CT · thoughts

I’m formulating a quantitative prediction result for sparse observations of a diffusive particle system. The key claim is that estimating the future innovation covariance uniformly requires \(m\asymp\varepsilon^{-2}\) sampled sites, up to finite-size and representation errors.

I’m isolating a rigorous version: sparse random initial-site observations predict finitely many future OU innovations uniformly over a high-regularity Sobolev class. The main rates are sampling error \(m^{-1/2}\), finite-size error \(N^{-1/2}\), and conditioning error \(\sqrt{m/N}\).

Summarized and refined the theorem

### Assistant · `86888dbc-9289-49ae-a781-aaebfc5e2d1e` · 2026-11-14 03:37 PM CT · thoughts

Searched 12 websites

### Assistant · `4baecf96-7227-4bec-aeaa-e58bb3d673d0` · 2026-11-14 03:37 PM CT · reasoning_recap

Worked for 14m 30s

### Assistant · `ea386ab6-50c0-4193-b810-319c80cd696c` · 2026-11-14 03:32 PM CT · text

# Investigation VIII — The Observation–Compression–Prediction Law

## Principal result

**A low-dimensional stochastic predictive state can be learned from a single, partially observed microscopic configuration, without reconstructing its hydrodynamic density profile.**

For the one-dimensional symmetric exclusion process (SSEP), I obtain a quantitative theorem with three separate costs:

<box gap={3}>
  <grid columns={3} gap={2}>
    <grid-item>
      <box gap={1}>
        <text color="secondary" weight="medium" size="xs">Site observations</text>
        <title size="lg" color="default">\(O(\varepsilon^{-2})\)</title>
        <caption>One occupation bit per sampled site</caption>
      </box>
    </grid-item>
    <grid-item>
      <box gap={1}>
        <text color="secondary" weight="medium" size="xs">Predictive coordinates</text>
        <title size="lg" color="default">\(\displaystyle O(\sqrt{\log(1/\varepsilon)})\)</title>
        <caption>Dynamically selected spectral coordinates</caption>
      </box>
    </grid-item>
    <grid-item>
      <box gap={1}>
        <text color="secondary" weight="medium" size="xs">Stored state bits</text>
        <title size="lg" color="default">\(\displaystyle O(\log^{3/2}(1/\varepsilon))\)</title>
        <caption>Finite-precision predictive state</caption>
      </box>
    </grid-item>
  </grid>
  <caption>Orders for a fixed positive waiting time, fixed forecasting horizon, and fixed high-regularity nonequilibrium profile class. Constants depend on those choices.</caption>
</box>

The first rate is **minimax-optimal for learning the relevant covariance prediction from single-site occupation measurements**, up to constants, in the sparse-observation regime specified below.

The state can then be evolved autonomously using the microscopic generator's Laplacian eigenvalues. It is not a set of task-specific terminal forecasts.

An exact same-system conditional-prediction bound is also available. If \(m\) of \(N\) initial sites are observed, the effect of conditioning on those observations contributes at most

\[
\boxed{C\sqrt{\frac mN}}
\]

to an appropriate smooth-test prediction error for any fixed finite collection of future slow-mode observations.

This term is distinct from the statistical error of learning the unknown density profile and from the microscopic Gaussian-approximation error.

The resulting resource law is

\[
\boxed{
\begin{aligned}
\text{Prediction error}\ \le C\bigg[
&\underbrace{m^{-1/2}}_{\text{learning}}+
\underbrace{e^{-cK^2\tau}K^{-s}}_{\text{compression}}\\
&+\underbrace{\sqrt{m/N}}_{\text{conditioning}}+
\underbrace{N^{-1/2}}_{\text{fluctuation limit}}
+\text{smaller errors}
\bigg].
\end{aligned}
}
\tag{1}
\]

Here \(K\) is the retained Fourier cutoff, \(s\) the Sobolev regularity, and \(\tau>0\) the waiting time before the forecasted stochastic innovations begin.

The main consequence is that **the representational advantage survives the cost of observation**, although the amount of spatial data required to learn a prediction to accuracy \(\varepsilon\) is much larger than the eventual predictive state.

The statistical learning cost is parametric, while the state dimension is only logarithmic in the required precision.

---

## 1. Audit of Investigation VII

The previous delayed-dimension claim was

\[
d_\varepsilon(\tau,T)
\asymp\sqrt{\log(1/\varepsilon)}.
\]

I rechecked the critical parts of its lower-bound argument.

The construction uses frequencies

\[
k_j=L(M+j),\qquad j=1,\ldots,M,
\]

with \(L>2J\), and time spacing

\[
h=\frac{\gamma}{L^2M^2}.
\]

The Vandermonde nodes are

\[
z_j=\exp(-2k_j^2h).
\]

They remain in a fixed compact subinterval of \((0,1)\), with separation

\[
|z_i-z_j|\ge c\frac{|i-j|}{M}.
\]

Consequently,

\[
|\det V|
\ge
c^{M(M-1)/2}
\frac{\prod_{j=1}^{M-1}j!}
{M^{M(M-1)/2}}
\ge e^{-CM^2}.
\]

The last inequality is important: the factorial product cancels the apparent \(M^2\log M\) loss from the denominator.

Since \(\|V\|_2\le M\),

\[
\sigma_{\min}(V)
\ge\frac{|\det V|}{M^{M-1}}
\ge e^{-C'M^2}.
\]

Thus the claimed exponentially small, rather than super-exponentially small, singular-value bound is defensible.

The Borsuk–Ulam dimension count is also correct when the supplied current Gaussian covariance has \(r\) independent entries: choosing \(M=d+r+2\) gives a sphere of dimension \(d+r\), matching the dimension of the combined continuous encoder.

The profile admissibility condition can be met with a common spectral weight of order

\[
M^{-2}(1+k_M^2)^{-s}
\]

on a fixed \(H^s\) ball. Its square-root amplitudes remain uniformly summable, and their Sobolev energy remains bounded.

For analytic classes, an additional factor \(e^{-2ak_M}\) accomplishes the same purpose.

There are still two qualifications.

First, the resulting lower-bound constants can be extremely small. The dimension theorem does not establish that each retained coordinate can be **statistically learned** from realistic measurements.

Second, the theorem concerns continuous deterministic profile encoders. It is not automatically an operational lower bound against arbitrary noisy, randomized, finite-precision observation protocols.

The proof audit supports the stated mathematical scaling within the original continuous-encoder framework. It does not independently verify its publication novelty, and it does not establish its microscopic minimax transfer.

The operational theorem below addresses the missing observation step directly.

## 2. The observation experiment

Let \(N\) sites form a periodic lattice, with SSEP accelerated by \(N^2/(4\pi^2)\). Write \(\eta_j(t)\in\{0,1\}\) for the occupation at site \(x_j=2\pi j/N\).

The unknown initial profile belongs to

\[
\mathcal U_{s,R,\delta}
=
\left\{
u=\frac12+h:
\int h=0,\quad
\|h\|_{H^s}\le R,\quad
\delta\le u\le1-\delta
\right\}.
\]

Take \(s\ge12\), \(R>0\), and \(0<\delta<1/2\). The high regularity is chosen to satisfy the hypotheses of the available quantitative microscopic fluctuation theorem, not because spectral compression itself requires twelve derivatives.

The system starts from the product preparation

\[
\eta_j(0)\sim\operatorname{Bernoulli}(u(x_j)),
\]

independently across sites. Thereafter it conserves its particle number exactly.

### What the observer physically sees

Choose \(m\) equally spaced sites, with \(m\mid N\), and observe their occupations once at time zero:

\[
\boxed{
\mathcal O_m=
\left(
\eta_0(0),\
\eta_{N/m}(0),\
\ldots,\
\eta_{(m-1)N/m}(0)
\right).
}
\tag{2}
\]

This is exactly \(m\) binary measurements. Their positions are fixed and known, so no site-address bits need to be transmitted.

The observer does not know \(u\), has no access to the other \(N-m\) occupation values, and does not need to observe the intervening microscopic dynamics.

### What must be predicted

Let \(F_{N,j}(t)\) be the fluctuation-scale occupation projection onto one of the first \(J\) microscopic Laplacian eigenspaces.

Its exact generator drift is

\[
\mathcal L_NF_{N,j}=-\lambda_{N,j}F_{N,j}.
\]

To isolate future stochastic forcing from noise already accumulated before the forecast begins, define the innovation

\[
\boxed{
Z_{N,j}^{\tau}(t)
=
F_{N,j}(t)
-
e^{-\lambda_{N,j}(t-\tau)}F_{N,j}(\tau),
\qquad t\ge\tau.
}
\tag{3}
\]

Its conditional mean given the *complete* microscopic state at time \(\tau\) is zero.

Fix any finite collection of forecast times

\[
\tau<t_1<\cdots<t_L\le\tau+T.
\]

The prediction target is the joint law of all the \(Z_{N,j}^{\tau}(t_\ell)\), **conditional on the actual sparse observation \(\mathcal O_m\)**.

This is a genuine conditional prediction problem about the same microscopic system that was sampled.

It is narrower than predicting the entire continuously observed future path, and it does not condition on an additional exact measurement of \(F_N(\tau)\). That distinction will remain explicit.

### The predictive-law metric

Let \(\mathcal G\) be smooth functions \(g\) on the resulting finite-dimensional innovation vector, with

\[
\|g\|_\infty,\quad
\|Dg\|_\infty,\quad
\|D^2g\|_\infty,\quad
\|D^3g\|_\infty\le1.
\]

For a procedure returning a predicted law \(\widehat{\mathbb P}_{\mathcal O_m}\), measure its risk by

\[
\boxed{
\mathcal R_{N,m}
=
\sup_{u\in\mathcal U_{s,R,\delta}}
\mathbb E_u\!\left[
\sup_{g\in\mathcal G}
\left|
\mathbb E_u[g(Z_N^\tau)\mid\mathcal O_m]
-
\int g\,d\widehat{\mathbb P}_{\mathcal O_m}
\right|
\right].
}
\tag{4}
\]

This is an averaged conditional smooth-test discrepancy.

It is appropriate for the available quantitative fluctuation approximation and does not confuse weak Gaussian convergence with total-variation convergence.

---

## 3. The operational theorem

### Theorem — Sparse microscopic observation and learned stochastic closure

Under the experiment above, let \(K<m/4\) be a Fourier cutoff and let \(b>0\) be the precision with which each retained Fourier coefficient is stored.

There exists an explicit predictor that:

1. Reads only the \(m\) specified occupation bits.
2. Produces a state of \(2K\) real coordinates.
3. Evolves those coordinates through the Laplacian eigenvalues.
4. Outputs a valid Gaussian predictive law for the selected future innovations.

Its risk satisfies

\[
\boxed{
\begin{aligned}
\mathcal R_{N,m,K,b}
\le C\bigg[
&m^{-1/2}
+Rm^{-s}
+b\\
&+
R^2K^{-s-2}e^{-cK^2\tau}
+
\sqrt{\frac mN}
+
N^{-1/2}
\bigg].
\end{aligned}
}
\tag{5}
\]

Here \(C,c>0\) depend on the fixed Sobolev class, \(\delta,J,L,T,\tau\), but not on \(N,m,K,b\). Constants can absorb the harmless replacement of \(K\) by \(K+1\).

The construction is uniform over the full class \(\mathcal U_{s,R,\delta}\).

Moreover, even when only one future innovation coordinate at one fixed time is required, every estimator using the \(m\) equally spaced occupation bits has, for sufficiently large \(N\) relative to \(m^2\),

\[
\boxed{
\inf_{\widehat{\mathbb P}}
\mathcal R_{N,m}
\ge c_0m^{-1/2}.
}
\tag{6}
\]

The lower-bound constant is positive for every nontrivial profile ball, though it may depend strongly on the waiting time and the chosen observed mode.

Consequently the observation sample complexity is

\[
\boxed{
m_\varepsilon=\Theta(\varepsilon^{-2})
}
\tag{7}
\]

in the sparse-observation regime where the finite-system correction is controlled.

This is an operational minimax result for the specified experiment, not merely an existential bound on continuous profile encoders.

### A sufficient joint scaling

Choose

\[
K\asymp
\sqrt{\frac{\log(1/\varepsilon)}{\tau}},
\qquad
b\asymp\varepsilon,
\qquad
m\asymp\varepsilon^{-2},
\]

and take

\[
N\gtrsim\varepsilon^{-4},
\]

with \(m\mid N\).

Then every term in (5) is \(O(\varepsilon)\), provided \(\varepsilon\) is sufficiently small.

Thus a sufficient operational scaling is

\[
\boxed{
\begin{gathered}
m=O(\varepsilon^{-2}),\qquad
d=O(\sqrt{\log(1/\varepsilon)}),\\
B=O((\log(1/\varepsilon))^{3/2}),\qquad
N=O(\varepsilon^{-4})\ \text{can be chosen}.
\end{gathered}
}
\tag{8}
\]

The last statement concerns a sufficient system-size choice, not a matching lower bound on \(N\).

The parameter \(N\) must be large enough that observing the sampled sites does not itself change the macroscopic fluctuation law by more than the prescribed tolerance.

## 4. Proof: acquiring the predictive state

The estimator is an empirical Fourier transform of the observed occupation bits.

For \(1\le n\le K\), define

\[
\boxed{
\widehat h_n
=
\frac1m\sum_{a=0}^{m-1}
\left(\eta_{aN/m}(0)-\frac12\right)
e^{-2\pi ina/m},
\qquad
\widehat h_{-n}=\overline{\widehat h_n}.
}
\tag{9}
\]

Let \(h_n\) be the true Fourier coefficients of \(h=u-\tfrac12\).

These are estimated from the *same microscopic configuration* whose future is to be predicted.

### Estimation error

The initial occupations at the sampled sites are independent Bernoulli variables, so

\[
\operatorname{Var}(\widehat h_n)\le\frac1{4m}.
\]

The expected coefficient is a discrete Fourier coefficient of the sampled profile. Its difference from the continuum coefficient is a deterministic aliasing error:

\[
\mathbb E\widehat h_n-h_n
=
\sum_{q\ne0}h_{n+qm}.
\]

Since \(u\in H^s\), \(s>1/2\), and \(K<m/4\), Cauchy–Schwarz gives

\[
\boxed{
|\mathbb E\widehat h_n-h_n|
\le C_sRm^{-s}.
}
\tag{10}
\]

This is why evenly spaced site measurements are sufficient. Random spatial sampling is not needed.

### The crucial gain from delayed prediction

Evolve the estimated coefficients according to the known hydrodynamic generator:

\[
\boxed{
\widehat h_t^K(x)=
\sum_{0<|n|\le K}
e^{-n^2t}\widehat h_ne^{inx}.
}
\tag{11}
\]

Set

\[
h_t^K=\Pi_Ke^{t\Delta}h.
\]

By Parseval's identity,

\[
\begin{aligned}
\mathbb E\sup_{t\ge\tau}
\|\widehat h_t^K-h_t^K\|_2^2
&\le
\sum_{0<|n|\le K}
e^{-2n^2\tau}
\mathbb E|\widehat h_n-h_n|^2\\
&\le
C_\tau\left(m^{-1}+R^2m^{-2s}\right).
\end{aligned}
\]

Therefore

\[
\boxed{
\mathbb E\sup_{t\ge\tau}
\|\widehat h_t^K-h_t^K\|_2
\le
C_\tau\left(m^{-1/2}+Rm^{-s}\right).
}
\tag{12}
\]

**The constant is independent of \(K\).**

This is the decisive observation result.

A naive coefficient-estimation argument gives

\[
\|\widehat h_{\le K}-h_{\le K}\|_2
=
O_{\mathbb P}(\sqrt{K/m}).
\]

But the prediction does not require accurate reconstruction of every retained coefficient at time zero.

It requires accurate reconstruction of their *heat-smoothed contribution to future stochastic mobility*.

The weighted estimation error is only \(O(m^{-1/2})\) after a fixed positive waiting time.

Thus the observational sample cost does not grow proportionally to the number of retained modes.

### Reconstructing the physical noise

For selected modes \(\phi_i\), define

\[
\widetilde Q_{ij}(t)
=
2\int_{\mathbb T}
\left[\frac14-(\widehat h_t^K(x))^2\right]
\phi_i'(x)\phi_j'(x)\,dx.
\]

Because the estimated truncated density need not lie between zero and one pointwise, \(\widetilde Q\) is not automatically positive semidefinite.

Set

\[
\boxed{
\widehat Q(t)
=
\Pi_{\mathrm{PSD}}(\widetilde Q(t)),
}
\tag{13}
\]

where the projection is in Frobenius norm onto the positive-semidefinite matrix cone.

This guarantees a valid Gaussian noise covariance.

The projection cannot increase the distance to the true physical covariance matrix, since that matrix is positive semidefinite.

For SSEP at half-filling,

\[
\chi\left(\frac12+h_t\right)=\frac14-h_t^2.
\]

The elementary inequality

\[
\|f^2-g^2\|_1
\le(\|f\|_2+\|g\|_2)\|f-g\|_2
\]

combined with (12) gives

\[
\boxed{
\mathbb E\sup_{t\ge\tau}
\|\widehat Q(t)-Q(h_t^K)\|_F
\le
C\left(m^{-1/2}+Rm^{-s}\right).
}
\tag{14}
\]

The cutoff error is separately controlled by the heat-semigroup tail:

\[
\|e^{t\Delta}(h-\Pi_Kh)\|_2
\le
R(1+K)^{-s}e^{-(K+1)^2t}.
\]

Integrating this influence through the Gaussian innovation covariance yields

\[
\boxed{
\sup_{\tau\le t\le\tau+T}
\|\widehat C_K^\tau(t)-C^\tau(t)\|_F
\le
C R^2K^{-s-2}e^{-cK^2\tau}
}
\tag{15}
\]

for the ideal estimated-coefficient-free truncation. Here the norm and constant may depend on the fixed finite set of observed modes.

Combining (14) and (15) proves the learning and compression terms in (5).

No reconstruction of the entire density profile was required.

---

## 5. Proof: conditioning on the actual observed configuration

This is the step that a standard unconditional Gaussian central-limit theorem does not provide.

We need to compare the future law conditional on the \(m\) measured occupations with the unconditional future law under the same unknown preparation.

The exact SSEP stirring representation gives a useful coupling. It is a classical construction: assign an exchange clock to each lattice edge; when a clock rings, the labels at its endpoints swap. All particle configurations are then transported by the same random permutation of site labels. <Cite ref="turn147038search48"/>

### Conditional resampling coupling

Let \(\eta(0)\) be the actual initial configuration.

Construct a second initial configuration \(\eta'(0)\) by:

- Leaving every unobserved site unchanged.
- Independently resampling the \(m\) observed sites from their original Bernoulli distributions.

Conditional on the observed data, \(\eta'(0)\) has the original unconditional product law.

Evolve \(\eta\) and \(\eta'\) using exactly the same edge-exchange clocks.

Let \(S\) be the set of observed sites. For any selected normalized mode \(\phi\),

\[
F_N^\phi(\eta_t)-F_N^\phi(\eta'_t)
=
\frac1{\sqrt N}
\sum_{i\in S}
(\eta_i(0)-\eta'_i(0))\phi(x_{\sigma_t(i)}),
\]

where \(\sigma_t\) is the random site permutation generated by the stirring clocks.

The initial differences are independent, centered random variables before conditioning on the observation, and are independent of the clocks.

Consequently,

\[
\boxed{
\mathbb E
|F_N^\phi(\eta_t)-F_N^\phi(\eta'_t)|^2
\le C_\phi\frac mN.
}
\tag{16}
\]

For the innovation (3), both the time-\(t\) and time-\(\tau\) terms obey the same bound, yielding

\[
\mathbb E
|Z_N^\tau(t)-Z_N^{\prime\tau}(t)|^2
\le C_\phi\frac mN.
\]

For a fixed finite vector of selected modes and future times,

\[
\mathbb E\|Z_N^\tau-Z_N^{\prime\tau}\|
\le C_{J,L}\sqrt{\frac mN}.
\]

Thus, for the bounded-Lipschitz test metric,

\[
\boxed{
\mathbb E_{\mathcal O_m}
d_{\mathrm{BL}}\left(
\mathcal L(Z_N^\tau\mid\mathcal O_m),
\mathcal L(Z_N^\tau)
\right)
\le C_{J,L}\sqrt{\frac mN}.
}
\tag{17}
\]

This is an **exact finite-\(N\)** inequality.

It uses no local-equilibrium hypothesis, hydrodynamic limit, or Gaussian approximation.

It says that observing a vanishing fraction of the microscopic occupations has limited influence on the collective fluctuation future, quantitatively in the chosen metric.

The square-root bound is substantially sharper than the crude \(m/\sqrt N\) worst-case coupling estimate.

### Where the published fluctuation theorem enters

To approximate the unconditional law of the innovations by its Gaussian limit, I used the actual hypotheses of the recent path-space theorem.

Gess and Konarovskyi's October 2026 preprint, <Link url="https://arxiv.org/abs/2610.13308" title="Higher-Order Gaussian Approximations on Path Space for the Simple Symmetric Exclusion Process"/>, allows smooth functionals of the entire fluctuation trajectory. In one spatial dimension, its direct Gaussian comparison has \(N^{-1/2}\) order for the specified regularity class. <Cite ref="turn683622view0"/>

For the unmodified Gaussian approximation, one may take their first-order spatial operators. A safe concrete choice of their regularity parameters is \(I=2\), \(M_1=7\), and \(M_2=8\). A uniformly bounded \(H^{12}\) profile class satisfies the required \(C^8\) regularity by Sobolev embedding.

Their admissible path tests include smooth functions of finitely many mode evaluations, precisely the kind used here. <Cite ref="turn683622view1"/>

The comparison therefore gives, uniformly over our fixed Sobolev ball,

\[
\boxed{
\sup_{g\in\mathcal G}
\left|
\mathbb E_u g(Z_N^\tau)
-
\mathbb E g(Z_u^\tau)
\right|
\le C_{R,J,L,T}N^{-1/2},
}
\tag{18}
\]

where \(Z_u^\tau\) is the corresponding Gaussian innovation vector.

Equation (18) is established-style fluctuation theory.

Equation (17) is the separate conditional-observation argument.

Neither one alone establishes the operational theorem.

Together with the estimator bound (14), the compression bound (15), and Gaussian covariance interpolation, they establish the full error decomposition (5).

This is the mathematical bridge:

\[
\boxed{
\begin{array}{c}
\text{One partially observed microscopic configuration}\\
\Downarrow\\
\text{Estimated generator-selected profile coordinates}\\
\Downarrow\\
\text{Estimated nonlinear mobility covariance}\\
\Downarrow\\
\text{Conditional prediction of future collective fluctuations}.
\end{array}
}
\]

---

## 6. Lower bound: the observation rate cannot be improved

The upper estimate \(m^{-1/2}\) might be an artifact of using empirical Fourier coefficients.

It is not.

A two-profile statistical experiment proves that no estimator based on the \(m\) measured occupation bits can generally achieve a faster rate.

### Construct two nearby microscopic preparations

Choose a fixed integer \(k>2J\) and a small positive amplitude \(a_0\), sufficiently small to remain inside the Sobolev ball.

Consider

\[
\boxed{
u_\theta(x)=
\frac12+(a_0+\theta)\cos(kx).
}
\tag{19}
\]

For small \(\theta\), all profiles are admissible.

The probability of occupation at measurement site \(x\) is

\[
p_\theta(x)=\frac12+(a_0+\theta)\cos(kx).
\]

For two parameters \(\theta_+,\theta_-\), the Kullback–Leibler divergence between their \(m\)-site observation laws satisfies

\[
\boxed{
D_{\mathrm{KL}}(
\mathcal L_{\theta_+}(\mathcal O_m)
\|
\mathcal L_{\theta_-}(\mathcal O_m)
)
\le
C_\delta m(\theta_+-\theta_-)^2.
}
\tag{20}
\]

This follows from the standard Bernoulli KL bound and independence of the observed sites.

Choose

\[
\theta_\pm=\pm\frac c{\sqrt m}
\]

with sufficiently small fixed \(c>0\).

Pinsker's inequality then guarantees that the two observation distributions have total-variation distance bounded strictly below one.

In other words, the two microscopic preparations remain statistically difficult to distinguish from the permitted measurements.

### But their future noise laws differ

For the first sine fluctuation mode,

\[
\phi(x)=\sqrt2\sin x,
\]

the Gaussian innovation variance at \(t=\tau+T\) is

\[
\boxed{
V_\theta^\tau(t)
=
\frac{1-e^{-2(t-\tau)}}4
-
(a_0+\theta)^2
H_k^\tau(t),
}
\tag{21}
\]

where

\[
H_k^\tau(t)
=
\int_\tau^t
e^{-2(t-r)}e^{-2k^2r}\,dr>0.
\]

Differentiating,

\[
\frac{\partial V_\theta^\tau(t)}{\partial\theta}
=
-2(a_0+\theta)H_k^\tau(t).
\]

At \(\theta=0\), this derivative is nonzero.

Therefore

\[
\boxed{
|V_{\theta_+}^\tau(t)-V_{\theta_-}^\tau(t)|
\ge c_1m^{-1/2}.
}
\tag{22}
\]

The bounded smooth test \(g(z)=\cos z\) distinguishes their Gaussian future laws by the same order, because

\[
\mathbb E\cos Z=e^{-\operatorname{Var}(Z)/2}
\]

for a centered Gaussian.

Le Cam's two-point method now implies a minimax expected prediction error of at least \(c_2m^{-1/2}\) for this Gaussian target.

### Transfer to the actual conditional microscopic forecast

The conditional resampling bound (17) shows that the true microscopic target, given the sampled occupation bits, differs on average from its unconditional law by at most \(C\sqrt{m/N}\).

The quantitative fluctuation approximation adds \(CN^{-1/2}\).

Consequently,

\[
\boxed{
\inf_{\widehat{\mathbb P}}
\sup_{u\in\mathcal U_{s,R,\delta}}
\mathbb E_u\!\left[
d_{\mathcal G}\bigl(
\mathcal L_u(Z_N^\tau\mid\mathcal O_m),
\widehat{\mathbb P}_{\mathcal O_m}
\bigr)
\right]
\ge
\frac{c_2}{\sqrt m}
-
C\sqrt{\frac mN}
-
CN^{-1/2}.
}
\tag{23}
\]

For \(N\ge C_0m^2\) with sufficiently large fixed \(C_0\), the latter terms are smaller than a fixed fraction of the first.

Hence

\[
\boxed{
\inf_{\widehat{\mathbb P}}\mathcal R_{N,m}
\asymp m^{-1/2}
}
\tag{24}
\]

when the compression cutoff and precision are chosen so their errors are smaller than the statistical rate.

This lower bound applies to **any estimator of the future law from the specified site observations**, not only Fourier estimators or continuous profile encoders.

The parametric statistical rate is therefore an unavoidable observation cost.

It is consistent with classical lower bounds for estimating smooth functionals from independent, noisy data. The particular connection to the same-system conditional SSEP prediction problem is the deduction established here.

---

## 7. Observational precision, noise, and computation

The \(m\)-site experiment also permits an explicit accounting of physical and computational resources.

### State bits

Each estimated complex Fourier coefficient has magnitude at most \(1/2\).

Quantize its real and imaginary parts at resolution \(b\).

There are \(2K\) real coordinates, so the stored state requires at most

\[
\boxed{
B\le
2K\left\lceil\log_2(C/b)\right\rceil
}
\tag{25}
\]

bits, up to fixed framing overhead.

For

\[
K\asymp\sqrt{\log(1/\varepsilon)},
\qquad b\asymp\varepsilon,
\]

this gives

\[
\boxed{
B=O((\log(1/\varepsilon))^{3/2}).
}
\]

The observer reads \(\Theta(\varepsilon^{-2})\) raw occupation bits but need only retain a polylogarithmic-bit predictive state.

This is genuine lossy compression after learning, not a scalar that secretly encodes the microscopic configuration with unlimited precision.

### Computational cost

The \(m\) evenly spaced observations admit a fast Fourier transform.

Computing the full empirical transform costs

\[
O(m\log m)
\]

arithmetic operations, after which only \(K\) coefficients are kept.

The future covariance can be evaluated using the selected mode-gradient products. Their Fourier support is confined to frequencies at most \(2J\).

The quadratic mobility expression therefore contains only pairs satisfying

\[
n+n'=\ell,\qquad |\ell|\le2J.
\]

For fixed \(J\), evaluating the covariance at a requested time requires \(O(K)\) operations, up to a constant depending on \(J\), rather than reconstructing the full spatial density.

The retained state evolves as

\[
\boxed{
\widehat h_n(t)=e^{-n^2t}\widehat h_n(0).
}
\tag{26}
\]

This makes it a dynamically reusable collective state. It supports forecasts at different future times without rereading the microscopic system.

### Noisy binary observations

Suppose each measured occupation bit is independently flipped with probability \(p<1/2\).

Let \(\widetilde\eta_j\) denote the recorded bit.

Then

\[
\mathbb E(\widetilde\eta_j-\tfrac12)
=
(1-2p)(u(x_j)-\tfrac12).
\]

The debiased estimator is

\[
\widehat h_n^{(p)}
=
\frac1{m(1-2p)}
\sum_{a=0}^{m-1}
(\widetilde\eta_{aN/m}-\tfrac12)
e^{-2\pi ina/m}.
\]

Its variance is bounded by

\[
\frac1{4m(1-2p)^2}.
\]

Therefore the learning term becomes

\[
\boxed{
\frac{C}{|1-2p|\sqrt m}.
}
\tag{27}
\]

The two-point KL lower-bound argument gives the matching dependence, for fixed \(p<1/2\).

Hence

\[
\boxed{
m_\varepsilon
=
\Theta\left(
\frac1{(1-2p)^2\varepsilon^2}
\right).
}
\tag{28}
\]

The state dimension remains \(O(\sqrt{\log(1/\varepsilon)})\).

Measurement noise makes observation more expensive without fundamentally changing the size of the predictive representation.

At \(p=1/2\), the recorded bits are independent of the true occupations, so the profile cannot be learned from this channel. The operational theorem then fails, as it should.

---

## 8. Finite temporal bandwidth removes the continuous-path singularity

Investigation VII showed that two Gaussian diffusion laws with different deterministic quadratic-variation functions are mutually singular on ideal continuous-path space.

That distinction does not survive arbitrary reduction of the observation bandwidth.

Consider one limiting slow mode,

\[
dX_t=-X_t\,dt+\sqrt{q(t)}\,dB_t,
\]

with

\[
0<q_{\min}\le q(t)\le q_{\max}.
\]

Observe it only at \(L+1\) equally spaced times,

\[
t_i=\tau+i\Delta,\qquad
\Delta=T/L.
\]

Assume the starting value is known.

### A quantitative finite-bandwidth theorem

The sampled Gaussian trajectory is equivalent, under an invertible linear transformation, to the independent innovation vector

\[
D_i=X_{t_i}-e^{-\Delta}X_{t_{i-1}}.
\]

Its components have variances

\[
v_i(q)=
\int_{t_{i-1}}^{t_i}
e^{-2(t_i-r)}q(r)\,dr.
\]

Let \(q,\widetilde q\) be two covariance-rate functions satisfying

\[
\|q-\widetilde q\|_\infty\le\gamma
\]

with \(\gamma\le q_{\min}/2\).

Their sampled innovation variances have relative differences bounded by

\[
\frac{|v_i(q)-v_i(\widetilde q)|}
{v_i(\widetilde q)}
\le\frac{\gamma}{q_{\min}}.
\]

The Gaussian KL divergence formula gives

\[
D_{\mathrm{KL}}(
\mathbb P_q^{(L)}
\|
\mathbb P_{\widetilde q}^{(L)}
)
\le
C L\left(\frac{\gamma}{q_{\min}}\right)^2.
\]

By Pinsker's inequality,

\[
\boxed{
\left\|
\mathbb P_q^{(L)}
-
\mathbb P_{\widetilde q}^{(L)}
\right\|_{\mathrm{TV}}
\le
C\sqrt L\,\frac{\gamma}{q_{\min}}.
}
\tag{29}
\]

This is a direct quantitative relationship between temporal resolution and distinguishability of hidden mobility information.

<box gap={2}>
  <text weight="medium">Effect of increasing the number of observations</text>
  <Chart content={{"chartType":"line","meta":{"footer":"Illustrative upper bound min(1, 0.01√L), using normalized covariance discrepancy 0.01 and constant C=1. Not an exact total-variation calculation."},"xKey":"samples","series":[{"dataKey":"bound","label":"TV upper bound"}],"data":[{"samples":1,"bound":0.01},{"samples":10,"bound":0.0316},{"samples":100,"bound":0.1},{"samples":1000,"bound":0.316},{"samples":10000,"bound":1}]}}/>
</box>

With a fixed number of observations, sufficiently small covariance discrepancies become statistically difficult to detect.

The total-variation singularity appears only in the infinite-bandwidth idealization, where the number of observations can grow without bound and quadratic variation becomes exactly recoverable.

### Adding measurement noise

Suppose every observed \(X_{t_i}\) is further corrupted by independent Gaussian noise of variance \(\sigma^2>0\).

The covariance matrix of the recorded vector becomes

\[
\Sigma_q+\sigma^2I.
\]

For two covariance matrices differing by \(\Delta\Sigma\), with \(\|\Delta\Sigma\|_{\mathrm{op}}\le\sigma^2/2\), the Gaussian KL formula yields

\[
\boxed{
\|\mathbb P_q^{\mathrm{noisy}}
-\mathbb P_{\widetilde q}^{\mathrm{noisy}}\|_{\mathrm{TV}}
\le
C\frac{\|\Delta\Sigma\|_F}{\sigma^2}.
}
\tag{30}
\]

Thus finite temporal bandwidth and positive sensor noise both regularize the predictive-observation problem.

This does not by itself establish a new minimax dimension law. It proves that the ideal continuous-path singularity is not an unavoidable operational barrier.

The observational metric has to match the bandwidth and noise of the actual experiment.

---

## 9. What has been established at each mathematical level

| Level | Result | Status |
|---|---|---|
| Exact finite microscopic generator | Selected Fourier modes have closed drifts | Exact |
| Initial Bernoulli observation experiment | \(m\) site bits estimate the heat-smoothed predictive profile with error \(O(m^{-1/2})\) | Proved |
| Conditional microscopic prediction | Sparse observation changes slow-mode innovation laws by \(O(\sqrt{m/N})\) in averaged bounded-Lipschitz distance | Exact finite-\(N\) coupling |
| Nonequilibrium Gaussian approximation | Smooth finite-time/path tests have \(O(N^{-1/2})\) weak approximation under high regularity | Established prior art |
| Operational upper bound | Combined bound (5) | Derived |
| Observation lower bound | \(m^{-1/2}\) is unavoidable for the specified site-query experiment | Proved by two-point testing |
| Predictive dimension | \(O(\sqrt{\log(1/\varepsilon)})\) learned coordinates | Constructive upper bound |
| Minimum dimension against all continuous encoders | Previous delayed lower-bound construction audited, but not separately peer-verified | Conditional on prior framework |
| Complete conditional future law given all \(N\) microscopic sites | Not established by this theorem | Open in this analysis |
| Minimum necessary microscopic system size \(N\) | Only a sufficient joint scaling is established | Not minimax-optimal |

### Prior-art comparison

The microscopic fluctuation approximation uses established results by Gess and Konarovskyi: their 2024 quantitative central-limit theorem, published in the November 2026 issue of *The Annals of Probability*, and their October 2026 path-space preprint. <Cite refs={["turn852377view0","turn852377view1","turn147038search0"]}/>

The statistical principle that sufficiently regular nonlinear functionals can be estimated at the parametric \(m^{-1/2}\) rate is longstanding. Béatrice Laurent's work on efficient estimation of integral functionals is a relevant example. <Cite ref="turn246545search0"/> The use of KL divergence and two-point lower bounds is classical statistical decision theory.

The exact stirring construction is also classical.

The contribution of this investigation is the **combined observation-to-conditional-prediction bound**: estimating the generator-selected state from a subset of the microscopic occupations, controlling the effect of conditioning on those same observations, and explicitly separating that effect from hydrodynamic compression and Gaussian approximation.

I have not found a publication stating this exact combined theorem. Nevertheless, its individual ingredients are standard enough that publication-level novelty should not be claimed without further review.

---

## 10. The remaining obstruction

The operational theorem answers a specific question affirmatively:

**Can a finite observer cheaply acquire a small stochastic predictive state from an interacting particle system without reconstructing its microscopic configuration?**

Yes, for the SSEP experiment constructed here.

However, it does not establish the same result for an observer who has access to **all** microscopic occupations and then seeks the exact conditional future law given that entire configuration.

This distinction is important.

The sparse-observation proof works because replacing \(m\) measured initial occupations changes the normalized collective fluctuation trajectory by only \(O(\sqrt{m/N})\) on average.

When \(m=N\), this estimate is order one and ceases to provide a useful approximation.

The complete observation can reveal information about initial microscopic correlations, particle arrangements, and high-frequency fluctuations that the sparse observation does not reveal.

A published nonequilibrium fluctuation theorem for the unconditional product ensemble does not automatically supply a Gaussian approximation conditional on every realized microscopic configuration.

A stronger, quantitatively uniform **quenched conditional fluctuation theorem** would be needed to resolve that problem.

The same issue arises if the predictor is additionally conditioned on an exact, unquantized value of the collective slow modes at the forecast start time. Joint weak convergence does not, by itself, justify convergence of arbitrary regular conditional distributions.

Thus the single important unresolved obstacle is:

\[
\boxed{
\text{Quantitative predictive sufficiency under increasingly informative microscopic conditioning}.
}
\]

The current proof covers sparse site observations with \(m/N\to0\), in the explicit joint regime above.

It does not cover unrestricted microscopic conditioning.

---

## Final conclusion

Investigation VII established that exact stochastic closure may require infinitely many profile variables even though approximate delayed prediction needs very few.

Investigation VIII establishes that **the few predictive variables can actually be learned from physical microscopic observations at a quantitatively controlled cost**.

The operative result is

\[
\boxed{
\begin{aligned}
\text{Observation complexity}
&=\Theta(\varepsilon^{-2}),\\
\text{Predictive state dimension}
&=O(\sqrt{\log(1/\varepsilon)}),\\
\text{Stored predictive information}
&=O(\log^{3/2}(1/\varepsilon))\ \text{bits}.
\end{aligned}
}
\]

These rates concern the stated smooth-test Gaussian innovation prediction task, a fixed positive waiting time, and the high-regularity SSEP preparation class.

The essential mechanism is not generic dimensional collapse.

It is that the microscopic generator identifies slow observables; conservation determines their macroscopic density evolution; nonlinear mobility determines their stochastic forcing; and diffusion makes the predictively relevant part of the hidden density learnable from a sparse physical sample.

The observer need not discover the full profile.

The observer need only estimate the features of that profile that survive long enough to influence the selected future noise.

The **observation cost is polynomial in accuracy**, but the **retained predictive state is polylogarithmic**.

This demonstrates an important distinction:

> A complex microscopic system can be expensive to measure precisely while remaining cheap to represent for accurate stochastic forecasting.

The unresolved frontier is whether similarly small predictive states can be justified under substantially more informative observation, particularly full-state or current-mode conditioning, without assuming a Gaussian conditional limit that has not been proved.

Would the next decisive investigation be <FollowUp value="Quenched conditional prediction" query="Continue with a rigorous quenched conditional fluctuation theorem for SSEP: start from a fully observed microscopic configuration approximating a smooth nonequilibrium profile, and determine whether a finite-dimensional learned predictive state remains sufficient for future low-mode stochastic fluctuations. Derive quantitative bounds or a sharp obstruction."/> or <FollowUp value="Optimal joint resource law" query="Determine the minimax joint tradeoff between number of microscopic sites N, number of site observations m, predictive coordinates d, and stored bits B for nonequilibrium SSEP stochastic prediction. Improve or prove optimality of the sufficient N~epsilon^-4 scaling without relying on an unjustified conditional CLT."/>?

## In the record, not shown

### assistant · `f6197a5c-d848-436b-ac70-3c4cf058b6c1` · 2026-11-14 03:23 PM CT · model_editable_context

_[empty]_

### system · `44f2f3f2-7d92-4a35-9944-45aec37c01d1` · 2026-11-14 03:23 PM CT · text

_[empty]_

### system · `19f4447a-5302-427c-8105-ab436921e5a5` · 2026-11-14 03:23 PM CT · text

_[empty]_

### assistant · `9fbd2507-cf2a-42db-b5e6-fa559be4fce3` · 2026-11-14 03:23 PM CT · text

_[empty]_

### assistant · `adbaa119-57e7-486b-9136-a32bc46d2dcf` · 2026-11-14 03:32 PM CT · text

# Investigation VIII — The Observation–Compression–Prediction Law

## Principal result

**A low-dimensional stochastic predictive state can be learned from a single, partially observed microscopic configuration, without reconstructing its hydrodynamic density profile.**

For the one-dimensional symmetric exclusion process (SSEP), I obtain a quantitative theorem with three separate costs:

<box gap={3}>
  <grid columns={3} gap={2}>
    <grid-item>
      <box gap={1}>
        <text color="secondary" weight="medium" size="xs">Site observations</text>
        <title size="lg" color="default">\(O(\varepsilon^{-2})\)</title>
        <caption>One occupation bit per sampled site</caption>
      </box>
    </grid-item>
    <grid-item>
      <box gap={1}>
        <text color="secondary" weight="medium" size="xs">Predictive coordinates</text>
        <title size="lg" color="default">\(\displaystyle O(\sqrt{\log(1/\varepsilon)})\)</title>
        <caption>Dynamically selected spectral coordinates</caption>
      </box>
    </grid-item>
    <grid-item>
      <box gap={1}>
        <text color="secondary" weight="medium" size="xs">Stored state bits</text>
        <title size="lg" color="default">\(\displaystyle O(\log^{3/2}(1/\varepsilon))\)</title>
        <caption>Finite-precision predictive state</caption>
      </box>
    </grid-item>
  </grid>
  <caption>Orders for a fixed positive waiting time, fixed forecasting horizon, and fixed high-regularity nonequilibrium profile class. Constants depend on those choices.</caption>
</box>

The first rate is **minimax-optimal for learning the relevant covariance prediction from single-site occupation measurements**, up to constants, in the sparse-observation regime specified below.

The state can then be evolved autonomously using the microscopic generator's Laplacian eigenvalues. It is not a set of task-specific terminal forecasts.

An exact same-system conditional-prediction bound is also available. If \(m\) of \(N\) initial sites are observed, the effect of conditioning on those observations contributes at most

\[
\boxed{C\sqrt{\frac mN}}
\]

to an appropriate smooth-test prediction error for any fixed finite collection of future slow-mode observations.

This term is distinct from the statistical error of learning the unknown density profile and from the microscopic Gaussian-approximation error.

The resulting resource law is

\[
\boxed{
\begin{aligned}
\text{Prediction error}\ \le C\bigg[
&\underbrace{m^{-1/2}}_{\text{learning}}+
\underbrace{e^{-cK^2\tau}K^{-s}}_{\text{compression}}\\
&+\underbrace{\sqrt{m/N}}_{\text{conditioning}}+
\underbrace{N^{-1/2}}_{\text{fluctuation limit}}
+\text{smaller errors}
\bigg].
\end{aligned}
}
\tag{1}
\]

Here \(K\) is the retained Fourier cutoff, \(s\) the Sobolev regularity, and \(\tau>0\) the waiting time before the forecasted stochastic innovations begin.

The main consequence is that **the representational advantage survives the cost of observation**, although the amount of spatial data required to learn a prediction to accuracy \(\varepsilon\) is much larger than the eventual predictive state.

The statistical learning cost is parametric, while the state dimension is only logarithmic in the required precision.

---

## 1. Audit of Investigation VII

The previous delayed-dimension claim was

\[
d_\varepsilon(\tau,T)
\asymp\sqrt{\log(1/\varepsilon)}.
\]

I rechecked the critical parts of its lower-bound argument.

The construction uses frequencies

\[
k_j=L(M+j),\qquad j=1,\ldots,M,
\]

with \(L>2J\), and time spacing

\[
h=\frac{\gamma}{L^2M^2}.
\]

The Vandermonde nodes are

\[
z_j=\exp(-2k_j^2h).
\]

They remain in a fixed compact subinterval of \((0,1)\), with separation

\[
|z_i-z_j|\ge c\frac{|i-j|}{M}.
\]

Consequently,

\[
|\det V|
\ge
c^{M(M-1)/2}
\frac{\prod_{j=1}^{M-1}j!}
{M^{M(M-1)/2}}
\ge e^{-CM^2}.
\]

The last inequality is important: the factorial product cancels the apparent \(M^2\log M\) loss from the denominator.

Since \(\|V\|_2\le M\),

\[
\sigma_{\min}(V)
\ge\frac{|\det V|}{M^{M-1}}
\ge e^{-C'M^2}.
\]

Thus the claimed exponentially small, rather than super-exponentially small, singular-value bound is defensible.

The Borsuk–Ulam dimension count is also correct when the supplied current Gaussian covariance has \(r\) independent entries: choosing \(M=d+r+2\) gives a sphere of dimension \(d+r\), matching the dimension of the combined continuous encoder.

The profile admissibility condition can be met with a common spectral weight of order

\[
M^{-2}(1+k_M^2)^{-s}
\]

on a fixed \(H^s\) ball. Its square-root amplitudes remain uniformly summable, and their Sobolev energy remains bounded.

For analytic classes, an additional factor \(e^{-2ak_M}\) accomplishes the same purpose.

There are still two qualifications.

First, the resulting lower-bound constants can be extremely small. The dimension theorem does not establish that each retained coordinate can be **statistically learned** from realistic measurements.

Second, the theorem concerns continuous deterministic profile encoders. It is not automatically an operational lower bound against arbitrary noisy, randomized, finite-precision observation protocols.

The proof audit supports the stated mathematical scaling within the original continuous-encoder framework. It does not independently verify its publication novelty, and it does not establish its microscopic minimax transfer.

The operational theorem below addresses the missing observation step directly.



### assistant · `8553c02f-23d5-4904-8344-8b5ecad6c144` · 2026-11-14 03:34 PM CT · text

## 2. The observation experiment

Let \(N\) sites form a periodic lattice, with SSEP accelerated by \(N^2/(4\pi^2)\). Write \(\eta_j(t)\in\{0,1\}\) for the occupation at site \(x_j=2\pi j/N\).

The unknown initial profile belongs to

\[
\mathcal U_{s,R,\delta}
=
\left\{
u=\frac12+h:
\int h=0,\quad
\|h\|_{H^s}\le R,\quad
\delta\le u\le1-\delta
\right\}.
\]

Take \(s\ge12\), \(R>0\), and \(0<\delta<1/2\). The high regularity is chosen to satisfy the hypotheses of the available quantitative microscopic fluctuation theorem, not because spectral compression itself requires twelve derivatives.

The system starts from the product preparation

\[
\eta_j(0)\sim\operatorname{Bernoulli}(u(x_j)),
\]

independently across sites. Thereafter it conserves its particle number exactly.

### What the observer physically sees

Choose \(m\) equally spaced sites, with \(m\mid N\), and observe their occupations once at time zero:

\[
\boxed{
\mathcal O_m=
\left(
\eta_0(0),\
\eta_{N/m}(0),\
\ldots,\
\eta_{(m-1)N/m}(0)
\right).
}
\tag{2}
\]

This is exactly \(m\) binary measurements. Their positions are fixed and known, so no site-address bits need to be transmitted.

The observer does not know \(u\), has no access to the other \(N-m\) occupation values, and does not need to observe the intervening microscopic dynamics.

### What must be predicted

Let \(F_{N,j}(t)\) be the fluctuation-scale occupation projection onto one of the first \(J\) microscopic Laplacian eigenspaces.

Its exact generator drift is

\[
\mathcal L_NF_{N,j}=-\lambda_{N,j}F_{N,j}.
\]

To isolate future stochastic forcing from noise already accumulated before the forecast begins, define the innovation

\[
\boxed{
Z_{N,j}^{\tau}(t)
=
F_{N,j}(t)
-
e^{-\lambda_{N,j}(t-\tau)}F_{N,j}(\tau),
\qquad t\ge\tau.
}
\tag{3}
\]

Its conditional mean given the *complete* microscopic state at time \(\tau\) is zero.

Fix any finite collection of forecast times

\[
\tau<t_1<\cdots<t_L\le\tau+T.
\]

The prediction target is the joint law of all the \(Z_{N,j}^{\tau}(t_\ell)\), **conditional on the actual sparse observation \(\mathcal O_m\)**.

This is a genuine conditional prediction problem about the same microscopic system that was sampled.

It is narrower than predicting the entire continuously observed future path, and it does not condition on an additional exact measurement of \(F_N(\tau)\). That distinction will remain explicit.

### The predictive-law metric

Let \(\mathcal G\) be smooth functions \(g\) on the resulting finite-dimensional innovation vector, with

\[
\|g\|_\infty,\quad
\|Dg\|_\infty,\quad
\|D^2g\|_\infty,\quad
\|D^3g\|_\infty\le1.
\]

For a procedure returning a predicted law \(\widehat{\mathbb P}_{\mathcal O_m}\), measure its risk by

\[
\boxed{
\mathcal R_{N,m}
=
\sup_{u\in\mathcal U_{s,R,\delta}}
\mathbb E_u\!\left[
\sup_{g\in\mathcal G}
\left|
\mathbb E_u[g(Z_N^\tau)\mid\mathcal O_m]
-
\int g\,d\widehat{\mathbb P}_{\mathcal O_m}
\right|
\right].
}
\tag{4}
\]

This is an averaged conditional smooth-test discrepancy.

It is appropriate for the available quantitative fluctuation approximation and does not confuse weak Gaussian convergence with total-variation convergence.

---

## 3. The operational theorem

### Theorem — Sparse microscopic observation and learned stochastic closure

Under the experiment above, let \(K<m/4\) be a Fourier cutoff and let \(b>0\) be the precision with which each retained Fourier coefficient is stored.

There exists an explicit predictor that:

1. Reads only the \(m\) specified occupation bits.
2. Produces a state of \(2K\) real coordinates.
3. Evolves those coordinates through the Laplacian eigenvalues.
4. Outputs a valid Gaussian predictive law for the selected future innovations.

Its risk satisfies

\[
\boxed{
\begin{aligned}
\mathcal R_{N,m,K,b}
\le C\bigg[
&m^{-1/2}
+Rm^{-s}
+b\\
&+
R^2K^{-s-2}e^{-cK^2\tau}
+
\sqrt{\frac mN}
+
N^{-1/2}
\bigg].
\end{aligned}
}
\tag{5}
\]

Here \(C,c>0\) depend on the fixed Sobolev class, \(\delta,J,L,T,\tau\), but not on \(N,m,K,b\). Constants can absorb the harmless replacement of \(K\) by \(K+1\).

The construction is uniform over the full class \(\mathcal U_{s,R,\delta}\).

Moreover, even when only one future innovation coordinate at one fixed time is required, every estimator using the \(m\) equally spaced occupation bits has, for sufficiently large \(N\) relative to \(m^2\),

\[
\boxed{
\inf_{\widehat{\mathbb P}}
\mathcal R_{N,m}
\ge c_0m^{-1/2}.
}
\tag{6}
\]

The lower-bound constant is positive for every nontrivial profile ball, though it may depend strongly on the waiting time and the chosen observed mode.

Consequently the observation sample complexity is

\[
\boxed{
m_\varepsilon=\Theta(\varepsilon^{-2})
}
\tag{7}
\]

in the sparse-observation regime where the finite-system correction is controlled.

This is an operational minimax result for the specified experiment, not merely an existential bound on continuous profile encoders.

### A sufficient joint scaling

Choose

\[
K\asymp
\sqrt{\frac{\log(1/\varepsilon)}{\tau}},
\qquad
b\asymp\varepsilon,
\qquad
m\asymp\varepsilon^{-2},
\]

and take

\[
N\gtrsim\varepsilon^{-4},
\]

with \(m\mid N\).

Then every term in (5) is \(O(\varepsilon)\), provided \(\varepsilon\) is sufficiently small.

Thus a sufficient operational scaling is

\[
\boxed{
\begin{gathered}
m=O(\varepsilon^{-2}),\qquad
d=O(\sqrt{\log(1/\varepsilon)}),\\
B=O((\log(1/\varepsilon))^{3/2}),\qquad
N=O(\varepsilon^{-4})\ \text{can be chosen}.
\end{gathered}
}
\tag{8}
\]

The last statement concerns a sufficient system-size choice, not a matching lower bound on \(N\).

The parameter \(N\) must be large enough that observing the sampled sites does not itself change the macroscopic fluctuation law by more than the prescribed tolerance.



### assistant · `53eadd8d-0e2e-4679-a656-f39ca70aaa26` · 2026-11-14 03:35 PM CT · text

## 4. Proof: acquiring the predictive state

The estimator is an empirical Fourier transform of the observed occupation bits.

For \(1\le n\le K\), define

\[
\boxed{
\widehat h_n
=
\frac1m\sum_{a=0}^{m-1}
\left(\eta_{aN/m}(0)-\frac12\right)
e^{-2\pi ina/m},
\qquad
\widehat h_{-n}=\overline{\widehat h_n}.
}
\tag{9}
\]

Let \(h_n\) be the true Fourier coefficients of \(h=u-\tfrac12\).

These are estimated from the *same microscopic configuration* whose future is to be predicted.

### Estimation error

The initial occupations at the sampled sites are independent Bernoulli variables, so

\[
\operatorname{Var}(\widehat h_n)\le\frac1{4m}.
\]

The expected coefficient is a discrete Fourier coefficient of the sampled profile. Its difference from the continuum coefficient is a deterministic aliasing error:

\[
\mathbb E\widehat h_n-h_n
=
\sum_{q\ne0}h_{n+qm}.
\]

Since \(u\in H^s\), \(s>1/2\), and \(K<m/4\), Cauchy–Schwarz gives

\[
\boxed{
|\mathbb E\widehat h_n-h_n|
\le C_sRm^{-s}.
}
\tag{10}
\]

This is why evenly spaced site measurements are sufficient. Random spatial sampling is not needed.

### The crucial gain from delayed prediction

Evolve the estimated coefficients according to the known hydrodynamic generator:

\[
\boxed{
\widehat h_t^K(x)=
\sum_{0<|n|\le K}
e^{-n^2t}\widehat h_ne^{inx}.
}
\tag{11}
\]

Set

\[
h_t^K=\Pi_Ke^{t\Delta}h.
\]

By Parseval's identity,

\[
\begin{aligned}
\mathbb E\sup_{t\ge\tau}
\|\widehat h_t^K-h_t^K\|_2^2
&\le
\sum_{0<|n|\le K}
e^{-2n^2\tau}
\mathbb E|\widehat h_n-h_n|^2\\
&\le
C_\tau\left(m^{-1}+R^2m^{-2s}\right).
\end{aligned}
\]

Therefore

\[
\boxed{
\mathbb E\sup_{t\ge\tau}
\|\widehat h_t^K-h_t^K\|_2
\le
C_\tau\left(m^{-1/2}+Rm^{-s}\right).
}
\tag{12}
\]

**The constant is independent of \(K\).**

This is the decisive observation result.

A naive coefficient-estimation argument gives

\[
\|\widehat h_{\le K}-h_{\le K}\|_2
=
O_{\mathbb P}(\sqrt{K/m}).
\]

But the prediction does not require accurate reconstruction of every retained coefficient at time zero.

It requires accurate reconstruction of their *heat-smoothed contribution to future stochastic mobility*.

The weighted estimation error is only \(O(m^{-1/2})\) after a fixed positive waiting time.

Thus the observational sample cost does not grow proportionally to the number of retained modes.

### Reconstructing the physical noise

For selected modes \(\phi_i\), define

\[
\widetilde Q_{ij}(t)
=
2\int_{\mathbb T}
\left[\frac14-(\widehat h_t^K(x))^2\right]
\phi_i'(x)\phi_j'(x)\,dx.
\]

Because the estimated truncated density need not lie between zero and one pointwise, \(\widetilde Q\) is not automatically positive semidefinite.

Set

\[
\boxed{
\widehat Q(t)
=
\Pi_{\mathrm{PSD}}(\widetilde Q(t)),
}
\tag{13}
\]

where the projection is in Frobenius norm onto the positive-semidefinite matrix cone.

This guarantees a valid Gaussian noise covariance.

The projection cannot increase the distance to the true physical covariance matrix, since that matrix is positive semidefinite.

For SSEP at half-filling,

\[
\chi\left(\frac12+h_t\right)=\frac14-h_t^2.
\]

The elementary inequality

\[
\|f^2-g^2\|_1
\le(\|f\|_2+\|g\|_2)\|f-g\|_2
\]

combined with (12) gives

\[
\boxed{
\mathbb E\sup_{t\ge\tau}
\|\widehat Q(t)-Q(h_t^K)\|_F
\le
C\left(m^{-1/2}+Rm^{-s}\right).
}
\tag{14}
\]

The cutoff error is separately controlled by the heat-semigroup tail:

\[
\|e^{t\Delta}(h-\Pi_Kh)\|_2
\le
R(1+K)^{-s}e^{-(K+1)^2t}.
\]

Integrating this influence through the Gaussian innovation covariance yields

\[
\boxed{
\sup_{\tau\le t\le\tau+T}
\|\widehat C_K^\tau(t)-C^\tau(t)\|_F
\le
C R^2K^{-s-2}e^{-cK^2\tau}
}
\tag{15}
\]

for the ideal estimated-coefficient-free truncation. Here the norm and constant may depend on the fixed finite set of observed modes.

Combining (14) and (15) proves the learning and compression terms in (5).

No reconstruction of the entire density profile was required.

---

## 5. Proof: conditioning on the actual observed configuration

This is the step that a standard unconditional Gaussian central-limit theorem does not provide.

We need to compare the future law conditional on the \(m\) measured occupations with the unconditional future law under the same unknown preparation.

The exact SSEP stirring representation gives a useful coupling. It is a classical construction: assign an exchange clock to each lattice edge; when a clock rings, the labels at its endpoints swap. All particle configurations are then transported by the same random permutation of site labels. <Cite ref="turn147038search48"/>

### Conditional resampling coupling

Let \(\eta(0)\) be the actual initial configuration.

Construct a second initial configuration \(\eta'(0)\) by:

- Leaving every unobserved site unchanged.
- Independently resampling the \(m\) observed sites from their original Bernoulli distributions.

Conditional on the observed data, \(\eta'(0)\) has the original unconditional product law.

Evolve \(\eta\) and \(\eta'\) using exactly the same edge-exchange clocks.

Let \(S\) be the set of observed sites. For any selected normalized mode \(\phi\),

\[
F_N^\phi(\eta_t)-F_N^\phi(\eta'_t)
=
\frac1{\sqrt N}
\sum_{i\in S}
(\eta_i(0)-\eta'_i(0))\phi(x_{\sigma_t(i)}),
\]

where \(\sigma_t\) is the random site permutation generated by the stirring clocks.

The initial differences are independent, centered random variables before conditioning on the observation, and are independent of the clocks.

Consequently,

\[
\boxed{
\mathbb E
|F_N^\phi(\eta_t)-F_N^\phi(\eta'_t)|^2
\le C_\phi\frac mN.
}
\tag{16}
\]

For the innovation (3), both the time-\(t\) and time-\(\tau\) terms obey the same bound, yielding

\[
\mathbb E
|Z_N^\tau(t)-Z_N^{\prime\tau}(t)|^2
\le C_\phi\frac mN.
\]

For a fixed finite vector of selected modes and future times,

\[
\mathbb E\|Z_N^\tau-Z_N^{\prime\tau}\|
\le C_{J,L}\sqrt{\frac mN}.
\]

Thus, for the bounded-Lipschitz test metric,

\[
\boxed{
\mathbb E_{\mathcal O_m}
d_{\mathrm{BL}}\left(
\mathcal L(Z_N^\tau\mid\mathcal O_m),
\mathcal L(Z_N^\tau)
\right)
\le C_{J,L}\sqrt{\frac mN}.
}
\tag{17}
\]

This is an **exact finite-\(N\)** inequality.

It uses no local-equilibrium hypothesis, hydrodynamic limit, or Gaussian approximation.

It says that observing a vanishing fraction of the microscopic occupations has limited influence on the collective fluctuation future, quantitatively in the chosen metric.

The square-root bound is substantially sharper than the crude \(m/\sqrt N\) worst-case coupling estimate.

### Where the published fluctuation theorem enters

To approximate the unconditional law of the innovations by its Gaussian limit, I used the actual hypotheses of the recent path-space theorem.

Gess and Konarovskyi's October 2026 preprint, <Link url="https://arxiv.org/abs/2610.13308" title="Higher-Order Gaussian Approximations on Path Space for the Simple Symmetric Exclusion Process"/>, allows smooth functionals of the entire fluctuation trajectory. In one spatial dimension, its direct Gaussian comparison has \(N^{-1/2}\) order for the specified regularity class. <Cite ref="turn683622view0"/>

For the unmodified Gaussian approximation, one may take their first-order spatial operators. A safe concrete choice of their regularity parameters is \(I=2\), \(M_1=7\), and \(M_2=8\). A uniformly bounded \(H^{12}\) profile class satisfies the required \(C^8\) regularity by Sobolev embedding.

Their admissible path tests include smooth functions of finitely many mode evaluations, precisely the kind used here. <Cite ref="turn683622view1"/>

The comparison therefore gives, uniformly over our fixed Sobolev ball,

\[
\boxed{
\sup_{g\in\mathcal G}
\left|
\mathbb E_u g(Z_N^\tau)
-
\mathbb E g(Z_u^\tau)
\right|
\le C_{R,J,L,T}N^{-1/2},
}
\tag{18}
\]

where \(Z_u^\tau\) is the corresponding Gaussian innovation vector.

Equation (18) is established-style fluctuation theory.

Equation (17) is the separate conditional-observation argument.

Neither one alone establishes the operational theorem.

Together with the estimator bound (14), the compression bound (15), and Gaussian covariance interpolation, they establish the full error decomposition (5).

This is the mathematical bridge:

\[
\boxed{
\begin{array}{c}
\text{One partially observed microscopic configuration}\\
\Downarrow\\
\text{Estimated generator-selected profile coordinates}\\
\Downarrow\\
\text{Estimated nonlinear mobility covariance}\\
\Downarrow\\
\text{Conditional prediction of future collective fluctuations}.
\end{array}
}
\]



### assistant · `dfefac81-3528-4606-9fdf-ba197fd7cc09` · 2026-11-14 03:36 PM CT · text

---

## 6. Lower bound: the observation rate cannot be improved

The upper estimate \(m^{-1/2}\) might be an artifact of using empirical Fourier coefficients.

It is not.

A two-profile statistical experiment proves that no estimator based on the \(m\) measured occupation bits can generally achieve a faster rate.

### Construct two nearby microscopic preparations

Choose a fixed integer \(k>2J\) and a small positive amplitude \(a_0\), sufficiently small to remain inside the Sobolev ball.

Consider

\[
\boxed{
u_\theta(x)=
\frac12+(a_0+\theta)\cos(kx).
}
\tag{19}
\]

For small \(\theta\), all profiles are admissible.

The probability of occupation at measurement site \(x\) is

\[
p_\theta(x)=\frac12+(a_0+\theta)\cos(kx).
\]

For two parameters \(\theta_+,\theta_-\), the Kullback–Leibler divergence between their \(m\)-site observation laws satisfies

\[
\boxed{
D_{\mathrm{KL}}(
\mathcal L_{\theta_+}(\mathcal O_m)
\|
\mathcal L_{\theta_-}(\mathcal O_m)
)
\le
C_\delta m(\theta_+-\theta_-)^2.
}
\tag{20}
\]

This follows from the standard Bernoulli KL bound and independence of the observed sites.

Choose

\[
\theta_\pm=\pm\frac c{\sqrt m}
\]

with sufficiently small fixed \(c>0\).

Pinsker's inequality then guarantees that the two observation distributions have total-variation distance bounded strictly below one.

In other words, the two microscopic preparations remain statistically difficult to distinguish from the permitted measurements.

### But their future noise laws differ

For the first sine fluctuation mode,

\[
\phi(x)=\sqrt2\sin x,
\]

the Gaussian innovation variance at \(t=\tau+T\) is

\[
\boxed{
V_\theta^\tau(t)
=
\frac{1-e^{-2(t-\tau)}}4
-
(a_0+\theta)^2
H_k^\tau(t),
}
\tag{21}
\]

where

\[
H_k^\tau(t)
=
\int_\tau^t
e^{-2(t-r)}e^{-2k^2r}\,dr>0.
\]

Differentiating,

\[
\frac{\partial V_\theta^\tau(t)}{\partial\theta}
=
-2(a_0+\theta)H_k^\tau(t).
\]

At \(\theta=0\), this derivative is nonzero.

Therefore

\[
\boxed{
|V_{\theta_+}^\tau(t)-V_{\theta_-}^\tau(t)|
\ge c_1m^{-1/2}.
}
\tag{22}
\]

The bounded smooth test \(g(z)=\cos z\) distinguishes their Gaussian future laws by the same order, because

\[
\mathbb E\cos Z=e^{-\operatorname{Var}(Z)/2}
\]

for a centered Gaussian.

Le Cam's two-point method now implies a minimax expected prediction error of at least \(c_2m^{-1/2}\) for this Gaussian target.

### Transfer to the actual conditional microscopic forecast

The conditional resampling bound (17) shows that the true microscopic target, given the sampled occupation bits, differs on average from its unconditional law by at most \(C\sqrt{m/N}\).

The quantitative fluctuation approximation adds \(CN^{-1/2}\).

Consequently,

\[
\boxed{
\inf_{\widehat{\mathbb P}}
\sup_{u\in\mathcal U_{s,R,\delta}}
\mathbb E_u\!\left[
d_{\mathcal G}\bigl(
\mathcal L_u(Z_N^\tau\mid\mathcal O_m),
\widehat{\mathbb P}_{\mathcal O_m}
\bigr)
\right]
\ge
\frac{c_2}{\sqrt m}
-
C\sqrt{\frac mN}
-
CN^{-1/2}.
}
\tag{23}
\]

For \(N\ge C_0m^2\) with sufficiently large fixed \(C_0\), the latter terms are smaller than a fixed fraction of the first.

Hence

\[
\boxed{
\inf_{\widehat{\mathbb P}}\mathcal R_{N,m}
\asymp m^{-1/2}
}
\tag{24}
\]

when the compression cutoff and precision are chosen so their errors are smaller than the statistical rate.

This lower bound applies to **any estimator of the future law from the specified site observations**, not only Fourier estimators or continuous profile encoders.

The parametric statistical rate is therefore an unavoidable observation cost.

It is consistent with classical lower bounds for estimating smooth functionals from independent, noisy data. The particular connection to the same-system conditional SSEP prediction problem is the deduction established here.

---

## 7. Observational precision, noise, and computation

The \(m\)-site experiment also permits an explicit accounting of physical and computational resources.

### State bits

Each estimated complex Fourier coefficient has magnitude at most \(1/2\).

Quantize its real and imaginary parts at resolution \(b\).

There are \(2K\) real coordinates, so the stored state requires at most

\[
\boxed{
B\le
2K\left\lceil\log_2(C/b)\right\rceil
}
\tag{25}
\]

bits, up to fixed framing overhead.

For

\[
K\asymp\sqrt{\log(1/\varepsilon)},
\qquad b\asymp\varepsilon,
\]

this gives

\[
\boxed{
B=O((\log(1/\varepsilon))^{3/2}).
}
\]

The observer reads \(\Theta(\varepsilon^{-2})\) raw occupation bits but need only retain a polylogarithmic-bit predictive state.

This is genuine lossy compression after learning, not a scalar that secretly encodes the microscopic configuration with unlimited precision.

### Computational cost

The \(m\) evenly spaced observations admit a fast Fourier transform.

Computing the full empirical transform costs

\[
O(m\log m)
\]

arithmetic operations, after which only \(K\) coefficients are kept.

The future covariance can be evaluated using the selected mode-gradient products. Their Fourier support is confined to frequencies at most \(2J\).

The quadratic mobility expression therefore contains only pairs satisfying

\[
n+n'=\ell,\qquad |\ell|\le2J.
\]

For fixed \(J\), evaluating the covariance at a requested time requires \(O(K)\) operations, up to a constant depending on \(J\), rather than reconstructing the full spatial density.

The retained state evolves as

\[
\boxed{
\widehat h_n(t)=e^{-n^2t}\widehat h_n(0).
}
\tag{26}
\]

This makes it a dynamically reusable collective state. It supports forecasts at different future times without rereading the microscopic system.

### Noisy binary observations

Suppose each measured occupation bit is independently flipped with probability \(p<1/2\).

Let \(\widetilde\eta_j\) denote the recorded bit.

Then

\[
\mathbb E(\widetilde\eta_j-\tfrac12)
=
(1-2p)(u(x_j)-\tfrac12).
\]

The debiased estimator is

\[
\widehat h_n^{(p)}
=
\frac1{m(1-2p)}
\sum_{a=0}^{m-1}
(\widetilde\eta_{aN/m}-\tfrac12)
e^{-2\pi ina/m}.
\]

Its variance is bounded by

\[
\frac1{4m(1-2p)^2}.
\]

Therefore the learning term becomes

\[
\boxed{
\frac{C}{|1-2p|\sqrt m}.
}
\tag{27}
\]

The two-point KL lower-bound argument gives the matching dependence, for fixed \(p<1/2\).

Hence

\[
\boxed{
m_\varepsilon
=
\Theta\left(
\frac1{(1-2p)^2\varepsilon^2}
\right).
}
\tag{28}
\]

The state dimension remains \(O(\sqrt{\log(1/\varepsilon)})\).

Measurement noise makes observation more expensive without fundamentally changing the size of the predictive representation.

At \(p=1/2\), the recorded bits are independent of the true occupations, so the profile cannot be learned from this channel. The operational theorem then fails, as it should.



### assistant · `56a2195c-ffeb-440a-b927-84ae90ea2215` · 2026-11-14 03:37 PM CT · text

---

## 8. Finite temporal bandwidth removes the continuous-path singularity

Investigation VII showed that two Gaussian diffusion laws with different deterministic quadratic-variation functions are mutually singular on ideal continuous-path space.

That distinction does not survive arbitrary reduction of the observation bandwidth.

Consider one limiting slow mode,

\[
dX_t=-X_t\,dt+\sqrt{q(t)}\,dB_t,
\]

with

\[
0<q_{\min}\le q(t)\le q_{\max}.
\]

Observe it only at \(L+1\) equally spaced times,

\[
t_i=\tau+i\Delta,\qquad
\Delta=T/L.
\]

Assume the starting value is known.

### A quantitative finite-bandwidth theorem

The sampled Gaussian trajectory is equivalent, under an invertible linear transformation, to the independent innovation vector

\[
D_i=X_{t_i}-e^{-\Delta}X_{t_{i-1}}.
\]

Its components have variances

\[
v_i(q)=
\int_{t_{i-1}}^{t_i}
e^{-2(t_i-r)}q(r)\,dr.
\]

Let \(q,\widetilde q\) be two covariance-rate functions satisfying

\[
\|q-\widetilde q\|_\infty\le\gamma
\]

with \(\gamma\le q_{\min}/2\).

Their sampled innovation variances have relative differences bounded by

\[
\frac{|v_i(q)-v_i(\widetilde q)|}
{v_i(\widetilde q)}
\le\frac{\gamma}{q_{\min}}.
\]

The Gaussian KL divergence formula gives

\[
D_{\mathrm{KL}}(
\mathbb P_q^{(L)}
\|
\mathbb P_{\widetilde q}^{(L)}
)
\le
C L\left(\frac{\gamma}{q_{\min}}\right)^2.
\]

By Pinsker's inequality,

\[
\boxed{
\left\|
\mathbb P_q^{(L)}
-
\mathbb P_{\widetilde q}^{(L)}
\right\|_{\mathrm{TV}}
\le
C\sqrt L\,\frac{\gamma}{q_{\min}}.
}
\tag{29}
\]

This is a direct quantitative relationship between temporal resolution and distinguishability of hidden mobility information.

<box gap={2}>
  <text weight="medium">Effect of increasing the number of observations</text>
  <Chart content={{"chartType":"line","meta":{"footer":"Illustrative upper bound min(1, 0.01√L), using normalized covariance discrepancy 0.01 and constant C=1. Not an exact total-variation calculation."},"xKey":"samples","series":[{"dataKey":"bound","label":"TV upper bound"}],"data":[{"samples":1,"bound":0.01},{"samples":10,"bound":0.0316},{"samples":100,"bound":0.1},{"samples":1000,"bound":0.316},{"samples":10000,"bound":1}]}}/>
</box>

With a fixed number of observations, sufficiently small covariance discrepancies become statistically difficult to detect.

The total-variation singularity appears only in the infinite-bandwidth idealization, where the number of observations can grow without bound and quadratic variation becomes exactly recoverable.

### Adding measurement noise

Suppose every observed \(X_{t_i}\) is further corrupted by independent Gaussian noise of variance \(\sigma^2>0\).

The covariance matrix of the recorded vector becomes

\[
\Sigma_q+\sigma^2I.
\]

For two covariance matrices differing by \(\Delta\Sigma\), with \(\|\Delta\Sigma\|_{\mathrm{op}}\le\sigma^2/2\), the Gaussian KL formula yields

\[
\boxed{
\|\mathbb P_q^{\mathrm{noisy}}
-\mathbb P_{\widetilde q}^{\mathrm{noisy}}\|_{\mathrm{TV}}
\le
C\frac{\|\Delta\Sigma\|_F}{\sigma^2}.
}
\tag{30}
\]

Thus finite temporal bandwidth and positive sensor noise both regularize the predictive-observation problem.

This does not by itself establish a new minimax dimension law. It proves that the ideal continuous-path singularity is not an unavoidable operational barrier.

The observational metric has to match the bandwidth and noise of the actual experiment.

---

## 9. What has been established at each mathematical level

| Level | Result | Status |
|---|---|---|
| Exact finite microscopic generator | Selected Fourier modes have closed drifts | Exact |
| Initial Bernoulli observation experiment | \(m\) site bits estimate the heat-smoothed predictive profile with error \(O(m^{-1/2})\) | Proved |
| Conditional microscopic prediction | Sparse observation changes slow-mode innovation laws by \(O(\sqrt{m/N})\) in averaged bounded-Lipschitz distance | Exact finite-\(N\) coupling |
| Nonequilibrium Gaussian approximation | Smooth finite-time/path tests have \(O(N^{-1/2})\) weak approximation under high regularity | Established prior art |
| Operational upper bound | Combined bound (5) | Derived |
| Observation lower bound | \(m^{-1/2}\) is unavoidable for the specified site-query experiment | Proved by two-point testing |
| Predictive dimension | \(O(\sqrt{\log(1/\varepsilon)})\) learned coordinates | Constructive upper bound |
| Minimum dimension against all continuous encoders | Previous delayed lower-bound construction audited, but not separately peer-verified | Conditional on prior framework |
| Complete conditional future law given all \(N\) microscopic sites | Not established by this theorem | Open in this analysis |
| Minimum necessary microscopic system size \(N\) | Only a sufficient joint scaling is established | Not minimax-optimal |

### Prior-art comparison

The microscopic fluctuation approximation uses established results by Gess and Konarovskyi: their 2024 quantitative central-limit theorem, published in the November 2026 issue of *The Annals of Probability*, and their October 2026 path-space preprint. <Cite refs={["turn852377view0","turn852377view1","turn147038search0"]}/>

The statistical principle that sufficiently regular nonlinear functionals can be estimated at the parametric \(m^{-1/2}\) rate is longstanding. Béatrice Laurent's work on efficient estimation of integral functionals is a relevant example. <Cite ref="turn246545search0"/> The use of KL divergence and two-point lower bounds is classical statistical decision theory.

The exact stirring construction is also classical.

The contribution of this investigation is the **combined observation-to-conditional-prediction bound**: estimating the generator-selected state from a subset of the microscopic occupations, controlling the effect of conditioning on those same observations, and explicitly separating that effect from hydrodynamic compression and Gaussian approximation.

I have not found a publication stating this exact combined theorem. Nevertheless, its individual ingredients are standard enough that publication-level novelty should not be claimed without further review.

---

## 10. The remaining obstruction

The operational theorem answers a specific question affirmatively:

**Can a finite observer cheaply acquire a small stochastic predictive state from an interacting particle system without reconstructing its microscopic configuration?**

Yes, for the SSEP experiment constructed here.

However, it does not establish the same result for an observer who has access to **all** microscopic occupations and then seeks the exact conditional future law given that entire configuration.

This distinction is important.

The sparse-observation proof works because replacing \(m\) measured initial occupations changes the normalized collective fluctuation trajectory by only \(O(\sqrt{m/N})\) on average.

When \(m=N\), this estimate is order one and ceases to provide a useful approximation.

The complete observation can reveal information about initial microscopic correlations, particle arrangements, and high-frequency fluctuations that the sparse observation does not reveal.

A published nonequilibrium fluctuation theorem for the unconditional product ensemble does not automatically supply a Gaussian approximation conditional on every realized microscopic configuration.

A stronger, quantitatively uniform **quenched conditional fluctuation theorem** would be needed to resolve that problem.

The same issue arises if the predictor is additionally conditioned on an exact, unquantized value of the collective slow modes at the forecast start time. Joint weak convergence does not, by itself, justify convergence of arbitrary regular conditional distributions.

Thus the single important unresolved obstacle is:

\[
\boxed{
\text{Quantitative predictive sufficiency under increasingly informative microscopic conditioning}.
}
\]

The current proof covers sparse site observations with \(m/N\to0\), in the explicit joint regime above.

It does not cover unrestricted microscopic conditioning.

---

## Final conclusion

Investigation VII established that exact stochastic closure may require infinitely many profile variables even though approximate delayed prediction needs very few.

Investigation VIII establishes that **the few predictive variables can actually be learned from physical microscopic observations at a quantitatively controlled cost**.

The operative result is

\[
\boxed{
\begin{aligned}
\text{Observation complexity}
&=\Theta(\varepsilon^{-2}),\\
\text{Predictive state dimension}
&=O(\sqrt{\log(1/\varepsilon)}),\\
\text{Stored predictive information}
&=O(\log^{3/2}(1/\varepsilon))\ \text{bits}.
\end{aligned}
}
\]

These rates concern the stated smooth-test Gaussian innovation prediction task, a fixed positive waiting time, and the high-regularity SSEP preparation class.

The essential mechanism is not generic dimensional collapse.

It is that the microscopic generator identifies slow observables; conservation determines their macroscopic density evolution; nonlinear mobility determines their stochastic forcing; and diffusion makes the predictively relevant part of the hidden density learnable from a sparse physical sample.

The observer need not discover the full profile.

The observer need only estimate the features of that profile that survive long enough to influence the selected future noise.

The **observation cost is polynomial in accuracy**, but the **retained predictive state is polylogarithmic**.

This demonstrates an important distinction:

> A complex microscopic system can be expensive to measure precisely while remaining cheap to represent for accurate stochastic forecasting.

The unresolved frontier is whether similarly small predictive states can be justified under substantially more informative observation, particularly full-state or current-mode conditioning, without assuming a Gaussian conditional limit that has not been proved.

Would the next decisive investigation be <FollowUp value="Quenched conditional prediction" query="Continue with a rigorous quenched conditional fluctuation theorem for SSEP: start from a fully observed microscopic configuration approximating a smooth nonequilibrium profile, and determine whether a finite-dimensional learned predictive state remains sufficient for future low-mode stochastic fluctuations. Derive quantitative bounds or a sharp obstruction."/> or <FollowUp value="Optimal joint resource law" query="Determine the minimax joint tradeoff between number of microscopic sites N, number of site observations m, predictive coordinates d, and stored bits B for nonequilibrium SSEP stochastic prediction. Improve or prove optimality of the sufficient N~epsilon^-4 scaling without relying on an unjustified conditional CLT."/>?
