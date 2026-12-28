# Turn 9

User node: `6e53173f-a389-450b-8cfc-fa28543ce032`
When: 2026-11-14 04:00 PM CT

## Shown in the chat

### User · `6e53173f-a389-450b-8cfc-fa28543ce032` · 2026-11-14 04:00 PM CT

Continue the same investigation with **Quenched Conditional Prediction**. Do not restart.

# INVESTIGATION IX — WHEN DOES A COLLECTIVE STATE SUFFICE GIVEN THE ACTUAL MICROSCOPIC CONFIGURATION?

Investigation VIII establishes a candidate observation–compression–prediction resource law for nonequilibrium SSEP from sparse microscopic measurements.

The crucial remaining question is no longer whether the predictive state can be learned from a sparse preparation sample.

It is whether the learned collective state remains predictively sufficient when we condition on substantially more information about the system's actual configuration.

**This is the decisive distinction between ensemble parameter learning and dynamically sufficient macroscopic state.**

## Primary target

Take the same natural one-dimensional conservative interacting particle system.

At a positive macroscopic time τ, suppose the observer knows the actual microscopic configuration η(τ).

Define a low-dimensional collective state using generator-selected spectral observables and any explicitly justified additional profile information.

Determine whether the conditional law of future collective fluctuations, given the entire configuration η(τ), can be approximated uniformly in an appropriate typical or high-probability sense by a law depending only on that compressed state.

Do not presume the theorem holds uniformly over every microscopic configuration.

Rare, atypical configurations may invalidate such a claim. Establish the strongest natural typicality conditions, or derive a counterexample that shows why the intended compression fails.

## The mathematical issue

The microscopic process is Markovian. Its coarse observation need not be.

We need to determine whether predictive information about the omitted microscopic state becomes irrelevant after positive-time equilibration.

The target should compare two conditional laws:

1. The future collective law given the full microscopic configuration.
2. The future collective law given a finite-dimensional, finite-precision macrostate computed from that configuration.

Quantify their discrepancy in a specified weak predictive metric over a positive forecasting horizon.

Ensure the comparison includes the actual current low-mode value and does not merely predict an innovation centered using an unobserved state.

Do not infer conditional-law convergence from unconditional weak convergence.

## The decisive proof or obstruction

Seek a conditional martingale fluctuation theorem, with quantitative replacement estimates for the future quadratic-variation process.

Establish whether local-equilibrium formation and positive-time smoothing are enough to make microscopic correlation details irrelevant to the conditional stochastic forecast.

Separate the necessary assumptions:

- Hydrodynamic typicality.
- Control of microscopic correlations or local equilibration.
- The regularity of the macroscopic density.
- The number and kind of retained collective observables.
- The prediction horizon and accuracy.

If a finite-dimensional macrostate works only on statistically typical microscopic configurations, quantify the exceptional probability.

If it fails, construct two typical microscopic configurations with the same proposed macrostate but persistently different future collective laws.

Then determine the minimum additional observable or memory variable that repairs the discrepancy.

## Audit obligation

Before extending Investigation VIII, scrutinize the conditional-resampling coupling and its use inside the stated smooth-test minimax risk.

Distinguish averaged conditional risk from uniform conditional prediction.

Verify that the path-space Gaussian approximation has the exact hypotheses necessary for the claimed finite-dimensional innovation bound.

Do not confuse a predictor for future covariance with a closed finite-dimensional Markov state unless the latter has actually been established.

## The connection to predictive compression

If quenched conditional sufficiency can be proved, determine whether the delayed predictive dimension remains polylogarithmic in accuracy.

If it cannot, establish a lower bound on the additional predictive information required under increasingly informative microscopic conditioning.

Do not require a result for the entire microscopic process. Focus on a fixed, naturally selected collection of collective observables.

## Research standards

One principal investigator. One focused adversarial review if needed.

Do not launch a broad program of new models, quantum analogies, or unrelated geometric constructions.

Use the existing SSEP mathematics and published fluctuation theory as the starting point, not as something to rediscover.

A rigorous negative result is acceptable and potentially more fundamental than a positive construction.

## Final objective

Establish the precise boundary between:

**A compact state that predicts the behavior of a statistical ensemble**

and

**A compact state that predicts the future of a particular interacting system, conditional on its actual present configuration.**

Determine when those notions converge in the macroscopic limit, when they diverge, and what additional information is required to bridge them.

This is the theorem to attack.

### Assistant · `4c10e207-4873-4b37-8fc4-29ebbff01feb` · 2026-11-14 04:00 PM CT · thoughts

I’m checking whether the claimed quenched fluctuation result can be justified from Harris stirring, deterministic semigroup estimates, and concentration for exclusion started from an inhomogeneous product law. The key issue is controlling the future martingale bracket after conditioning.

I’m considering whether positive macroscopic time smooths microscopic discrepancies enough for a universal quenched central limit theorem. The main challenge is proving concentration of the conditional future law, not merely its averaged behavior.

Audited proof strategy and refined quenched universality

### Assistant · `42dd1bc3-51e2-46f9-8fc5-530053f89d48` · 2026-11-14 04:01 PM CT · thoughts

I’m testing a stronger route: exclusion’s negative dependence may provide uniform concentration for the quadratic jump activity, while two-particle estimates could identify its deterministic limit after positive smoothing time.

I’m checking whether smoothing makes adjacent-site covariances negligible uniformly. The argument combines heat-kernel estimates, negative dependence, and concentration under the evolved product law to connect typical conditioned states with deterministic hydrodynamic behavior.

I’m combining strong negative dependence, two-point covariance estimates, and generator comparison to obtain quenched Gaussian behavior. The remaining work is specifying the observable, topology, and quantitative error rate precisely.

Formulated theorem using bracket concentration and local correlation control

### Assistant · `55e3ad09-102f-4ba6-b9d2-d8e6075b5024` · 2026-11-14 04:02 PM CT · text

The key proof target is now narrower: bound the *conditional transition-law error averaged over typical configurations at time* \(\tau\), rather than infer it from an unconditional central-limit theorem. I’ll try to control the future carré-du-champ directly, then test whether the resulting estimate survives adversarial microscopic patterns and finite-precision compression.

### Assistant · `cceaa3f0-cd1e-43af-a0f7-19591dfbd1a8` · 2026-11-14 04:02 PM CT · text

_[empty]_

### Tool · `0c2f1092-d7f6-4a7b-82b1-3018ec8d69fc` · 2026-11-14 04:02 PM CT

The output of this plugin was redacted.

### Tool · `b4959b08-cb24-4733-a701-13d49ac5a29f` · 2026-11-14 04:02 PM CT

The output of this plugin was redacted.

### Assistant · `d20ca767-a9e8-4043-a7be-71d4daa798f9` · 2026-11-14 04:02 PM CT · text

_[empty]_

### Tool · `fdd9cd67-ce78-49b0-ac2f-421e712c6758` · 2026-11-14 04:02 PM CT

The output of this plugin was redacted.

### Assistant · `81b18f19-cf76-49d1-b04a-a65ec44f0f08` · 2026-11-14 04:02 PM CT · thoughts

I’m deriving the covariance equation for exclusion and bounding its source using the smoothed profile’s discrete gradient. A relative-distance random walk then shows adjacent covariance is \(O(N^{-1})\) over macroscopic times.

I’m combining heat-kernel bounds with concentration to show the quadratic variation approaches its deterministic limit at rate \(N^{-1/2}\). A backward generator comparison then yields the quenched Gaussian approximation.

I’m obtaining a direct quenched Gaussian approximation with error \(O(N^{-1/2})\) for smooth finite-dimensional tests. Multitime extensions follow by iterating the same semigroup comparison, while typical-state bounds come from concentration.

I’m noting that the forecast can condition directly on the observed Fourier modes, while estimating future noise from the smoothed density. Heat-kernel decay controls high-frequency uncertainty, preserving the \(N^{-1/2}\) approximation without requiring complete profile reconstruction.

I’m distinguishing current fluctuation modes from density estimates: preserving present modes may require logarithmic precision in \(N\), while heat-kernel smoothing limits additional profile information needed for future predictions.

I’m formulating a decoder that stores current modes and a truncated density profile, then compares exact and Gaussian future laws. Convexity transfers average conditional error from the full configuration to the compressed state.

I’m noting that the argument may work even at zero preparation time for product initial data. The main assumptions are preserved negative dependence, smooth profiles, and careful control of reconstructed Gaussian covariance.

I’m separating typical probabilistic guarantees from uniform claims over every microscopic configuration. Fixed low-mode compression can fail for specially constructed states, while product-ensemble typicality supports the Gaussian decoder with controlled error.

Bounded covariance and generator errors, clarified compression estimates

### Assistant · `05926c49-8ec2-43c9-93f6-22c6ecd74fa3` · 2026-11-14 04:04 PM CT · text

_[empty]_

### Tool · `df9fe5ac-42ac-4ca1-a049-c31e8ba9a157` · 2026-11-14 04:04 PM CT

The output of this plugin was redacted.

### Assistant · `5cb806bd-9ad0-4993-8c66-96f37da225a3` · 2026-11-14 04:04 PM CT · thoughts

I’m developing a quenched Gaussian approximation for diffusive exclusion dynamics. Strong negative dependence controls local activity, two-particle estimates control correlations, and Fourier modes plus quantization provide a compact predictive state with explicit error and bit-cost estimates.

I’m finding a clean route: strong negative dependence controls bracket fluctuations, while two-particle dynamics bound adjacent covariances. This yields Gaussian prediction for typical configurations, with compressed low modes and an error near \(N^{-1/2}\), plus quantization effects.

Refined the quenched closure approach

### Assistant · `3f614d43-5a10-4a15-bca2-9506615bbc9b` · 2026-11-14 04:05 PM CT · text

_[empty]_

### Tool · `993d0a2a-8b83-4de6-8ccd-8565143cd9cd` · 2026-11-14 04:05 PM CT

The output of this plugin was redacted.

### Assistant · `fa3fdbaf-51fc-4e84-9b30-cc8003ac8d37` · 2026-11-14 04:05 PM CT · thoughts

I’m finding that strong Rayleigh concentration, two-particle duality, and a backward-generator comparison yield quenched Gaussian prediction with averaged error \(O(N^{-1/2})\). A compressed state stores current modes and finitely many empirical density modes; its bit cost also includes \(O(\log N)\) per current mode.

Consolidated the proof

### Assistant · `46643689-c355-49ca-9142-3c9743948cef` · 2026-11-14 04:06 PM CT · thoughts

I’m deriving an \(O(N^{-1/2})\) closure error by replacing microscopic quadratic variation with its deterministic heat-flow limit. Fourier summaries estimate the evolving profile, while quantization adds only controlled error.

I’m distinguishing typical prepared states from arbitrary microscopic configurations. Uniform closure may require retaining more modes, while positive preparation time smooths high frequencies and supports a much smaller macrostate.

Estimated quenched behavior and refined the approximation

### Assistant · `ce201857-c527-4a83-91d6-5013945ff51b` · 2026-11-14 04:07 PM CT · thoughts

Searched 21 websites

### Assistant · `ff1a1616-dd53-4d0b-a472-2029f7899002` · 2026-11-14 04:07 PM CT · text

The conditional proof is now independent of the Gaussian path-space theorem. The exact microscopic carré-du-champ is a spatial average with \(O(1/N)\) sensitivity to each occupation bit. Strong Rayleigh concentration controls its fluctuations, while the two-particle exclusion equations control its mean. A backward-generator comparison then yields an \(O(N^{-1/2})\) **averaged quenched prediction bound** for a fixed collection of future times.

The remaining step is to replace the theorem’s unknown hydrodynamic profile by a state computed from the actual configuration, then compare the full-state conditional law with the law conditional only on that compressed state.

### Assistant · `d35d6a34-458d-479e-831c-4896008fe840` · 2026-11-14 04:08 PM CT · thoughts

I’m deriving a finite-dimensional Gaussian predictor from current low Fourier modes and macroscopic observables. Strong concentration controls mobility fluctuations, while heat-kernel smoothing makes omitted high modes exponentially negligible after positive time.

Established quenched closure

### Assistant · `d01fb5f1-3710-4074-8b02-c2f286b97ea1` · 2026-11-14 04:08 PM CT · text

_[empty]_

### Tool · `ae646ce6-cfcf-44b8-a07d-0518d84bed48` · 2026-11-14 04:08 PM CT

The output of this plugin was redacted.

### Tool · `a23edc2e-ceb3-4900-9e20-020566f02dd2` · 2026-11-14 04:08 PM CT

The output of this plugin was redacted.

### Assistant · `a73bfcae-38a6-42e8-8191-bc1bed51087d` · 2026-11-14 04:08 PM CT · thoughts

I’m establishing quenched Gaussian prediction from a compressed macrostate. Strong-Rayleigh concentration controls bracket fluctuations, smooth initial data controls Fourier tails, and quantization adds only a small error.

I’m assembling a quantitative argument: product initial data preserves strong negative dependence, concentration controls quadratic variation, and positive observation time damps unresolved Fourier modes. I’m also tracking quantization, conserved mass, and finite-size errors.

I’m verifying a conditional Gaussian approximation for exclusion dynamics. The key ingredients are generator expansion, covariance control, strong negative dependence, Fourier-profile estimation, and explicit limits on uniformity, compression, and forecast timing.

I’m organizing a proof for exclusion dynamics: generator expansion, covariance control, strong negative-dependence concentration, Gaussian comparison, macrostate reconstruction, quantization, and explicit bit complexity. The main caveat is weaker behavior at zero observation time.

I’m organizing the argument around generator estimates, covariance concentration, Fourier-based compression, and conditional Gaussian approximation. The main correction is that resampling arguments valid initially do not automatically extend to later correlated states.

I’m separating quenched Gaussian approximation, covariance estimation, and compression. The key is strong-Rayleigh concentration plus heat-kernel smoothing, while avoiding invalid independence arguments after positive evolution time.

I’m establishing a finite-time Gaussian predictor using low Fourier modes, current macroscopic coordinates, and an estimated mobility profile. Smoothing at positive observation time makes high-frequency information exponentially negligible, while quantization contributes only linearly.

Assessed and formalized the proof’s closure assumptions

### Assistant · `98a522ac-4caa-4e01-8a73-b979744c8e54` · 2026-11-14 04:09 PM CT · thoughts

Searched 7 websites

### Assistant · `947814d4-fa4a-4591-abae-d7093b06bf77` · 2026-11-14 04:09 PM CT · reasoning_recap

Worked for 9m 20s

### Assistant · `8a22a762-29c5-47b2-be86-69f757549277` · 2026-11-14 04:05 PM CT · text

# Investigation IX — Quenched Conditional Prediction
## When does a collective state suffice for a particular microscopic system?

The decisive distinction is whether the future collective law remains approximately predictable after the observer learns the **entire current microscopic configuration**, not just the ensemble from which it was prepared.

For one-dimensional symmetric exclusion, I find a positive result under natural nonequilibrium preparation assumptions:

**Full microscopic conditioning does not destroy approximate stochastic closure on statistically typical configurations.** The selected slow modes' future laws can be predicted from their actual current values and a finite collection of empirical density coefficients, with an explicit conditional prediction-error bound.

The mechanism is stronger than simply invoking an unconditional fluctuation central-limit theorem. It uses two established properties of exclusion dynamics:

- Evolution preserves the *strong Rayleigh* negative-dependence property of product Bernoulli preparations.
- Strong Rayleigh measures concentrate Lipschitz functions, including the microscopic quadratic-variation observable.

Together with a quantitative two-particle covariance estimate, these properties control the future martingale fluctuations even after conditioning on the realized microscopic state. The underlying negative-dependence and concentration theorems are due to Borcea, Brändén, and Liggett, and Pemantle and Peres. <Cite refs={["turn108829academia36","turn108829academia39"]}/>

The resulting theorem concerns **averaged quenched prediction and high-probability typicality**. It does not assert uniform accuracy over every possible microscopic configuration.

## 1. The theorem

Consider SSEP on the periodic lattice

\[
x_i=\frac{2\pi i}{N},\qquad 0\le i<N,
\]

with accelerated generator

\[
(\mathcal L_Nf)(\eta)
=
\frac{N^2}{4\pi^2}
\sum_{i=0}^{N-1}
[f(\eta^{i,i+1})-f(\eta)].
\tag{1}
\]

Let its initial law be

\[
\mu_0^N
=
\bigotimes_i\operatorname{Bernoulli}(u_0(x_i)),
\]

where

\[
\int_{\mathbb T}u_0=\frac12,\qquad
\delta\le u_0\le1-\delta,\qquad
\|u_0-\tfrac12\|_{H^s}\le R
\]

for some fixed \(s\ge6\). Let \(\mu_\tau^N\) be the distribution of the system at macroscopic time \(\tau>0\).

Select the first \(J\) nonconstant Fourier frequency levels of the microscopic graph Laplacian, with real eigenfunctions \(\phi_1,\ldots,\phi_p\), where \(p=2J\).

Define the **actual, uncentered microscopic collective state**

\[
\boxed{
F_N^a(\eta)
=
\frac1{\sqrt N}\sum_i\phi_a(x_i)\eta_i,
\qquad 1\le a\le p.
}
\tag{2}
\]

The current values \(F_N^a(\eta_\tau)\) are part of the proposed predictive state. They are not replaced by ensemble means.

The exact microscopic generator satisfies

\[
\mathcal L_NF_N^a=-\lambda_{N,a}F_N^a,
\qquad
\lambda_{N,a}
=
\frac{N^2}{\pi^2}
\sin^2\left(\frac{\pi n_a}{N}\right).
\]

### Full-state conditional prediction

Fix a forecast horizon \(T>0\) and finitely many future times

\[
0<t_1<\cdots<t_L\le T.
\]

Let

\[
\mathsf P_N^\eta
=
\operatorname{Law}_{\eta}
\left(
F_N(t_1),\ldots,F_N(t_L)
\right)
\]

be the actual future collective law starting from the **fully specified** microscopic configuration \(\eta\).

Define \(\mathsf G_{N,u_0}^{\eta}\) as the Gaussian law obtained from

\[
dX_t=-\Lambda_NX_t\,dt+dM_t,
\qquad
X_0=F_N(\eta),
\]

with deterministic noise covariance

\[
\boxed{
d\langle M_a,M_b\rangle_t
=
Q_{ab}(\tau+t)\,dt,
\qquad
Q_{ab}(s)=
2\int_{\mathbb T}
\chi(u_s(x))\phi_a'(x)\phi_b'(x)\,dx,
}
\tag{3}
\]

where \(u_s=e^{s\Delta}u_0\) and \(\chi(u)=u(1-u)\).

This Gaussian law has the **actual microscopic current low-mode values as its initial condition**.

For two laws on the finite future-observation vector, use the smooth-test discrepancy

\[
d_3(P,Q)
=
\sup_{\substack{\|g\|_\infty\le1\\
\|D^rg\|_\infty\le1,\ r=1,2,3}}
\left|\int g\,dP-\int g\,dQ\right|.
\]

### Theorem A — Typical full-configuration stochastic sufficiency

For fixed \(J,L,T,\tau,R,\delta\), there exists \(C<\infty\), independent of \(N\) and of the admissible initial profile, such that

\[
\boxed{
\mathbb E_{\eta\sim\mu_\tau^N}
d_3\!\left(
\mathsf P_N^\eta,
\mathsf G_{N,u_0}^{\eta}
\right)
\le\frac C{\sqrt N}.
}
\tag{4}
\]

Consequently, for every \(a>0\),

\[
\boxed{
\mu_\tau^N
\left\{
\eta:
d_3(
\mathsf P_N^\eta,
\mathsf G_{N,u_0}^{\eta}
)>a
\right\}
\le\frac C{a\sqrt N}.
}
\tag{5}
\]

This is a quenched conditional prediction theorem in an averaged and high-probability sense.

The Gaussian predictor in (4) still knows \(u_0\). Its removal is the second part of the investigation: estimating the required covariance information from the **same complete current configuration** and compressing it to finitely many coordinates.

The result already establishes something unavailable from an unconditional central-limit theorem alone: for most actual configurations drawn from the evolved nonequilibrium ensemble, knowing every occupation variable changes the collective future law by only \(O(N^{-1/2})\), in the stated averaged smooth-test metric, relative to the Gaussian law based on the realized current low modes.

It is uniform in the admissible smooth initial profile, but not in every microscopic configuration.

## 2. Proof of Theorem A: conditional quadratic-variation replacement

The proof does not assume that the realized configuration is locally equilibrated. It derives the required replacement estimate from the microscopic dynamics and the statistical structure of its preparation.

### 2.1 The exact microscopic carré-du-champ

Write

\[
\kappa_N=\frac{N^2}{4\pi^2},
\qquad
\Delta_i\phi_a=\phi_a(x_{i+1})-\phi_a(x_i).
\]

The quadratic covariation rate of the selected modes is

\[
\boxed{
A_{ab}^N(\eta)
=
\frac{\kappa_N}{N}
\sum_i
\Delta_i\phi_a\,\Delta_i\phi_b
(\eta_i-\eta_{i+1})^2.
}
\tag{6}
\]

This is exact at finite \(N\).

The weights satisfy

\[
\left|
\frac{\kappa_N}{N}
\Delta_i\phi_a\,\Delta_i\phi_b
\right|
\le\frac{C_J}{N}.
\]

Changing one occupation variable can change at most two summands. Therefore

\[
\boxed{
|A_{ab}^N(\eta)-A_{ab}^N(\eta^{\,i})|
\le\frac{C_J}{N}.
}
\tag{7}
\]

Here \(\eta^{\,i}\) flips the occupation of site \(i\).

This microscopic delocalization estimate is the first essential ingredient.

### 2.2 Fluctuations of the carré-du-champ concentrate

The initial product measure is strongly Rayleigh. Symmetric exclusion preserves that property at every subsequent time. <Cite ref="turn108829academia36"/>

Pemantle and Peres prove concentration inequalities for Lipschitz observables under strongly Rayleigh measures, without requiring a fixed particle number. <Cite ref="turn984695view2"/>

Combining their theorem with (7) yields, uniformly for \(0\le t\le\tau+T\),

\[
\boxed{
\operatorname{Var}_{\mu_t^N}(A_{ab}^N)
\le\frac{C_J}{N},
}
\tag{8}
\]

and

\[
\mu_t^N\left(
|A_{ab}^N-\mathbb E A_{ab}^N|>z
\right)
\le C e^{-cNz^2}
\]

for \(z\) in a fixed bounded range.

Thus microscopic occupation correlations cannot produce order-one fluctuations in this *spatially averaged* quadratic-variation observable under the stated preparations.

This is not a generic concentration property of all interacting systems. It uses a special, rigorously established negative-dependence structure of symmetric exclusion.

### 2.3 The mean quadratic variation converges to mobility

Concentration around the mean is not enough: the mean itself must be identified.

Let

\[
p_i(t)=\mathbb E_{\mu_0^N}\eta_i(t).
\]

The exclusion generator gives the exact discrete heat equation

\[
\partial_tp_i
=
\kappa_N(p_{i+1}+p_{i-1}-2p_i).
\]

Because the initial profile is smooth,

\[
|p_{i+1}(t)-p_i(t)|\le\frac{C_R}{N}
\]

uniformly over bounded macroscopic times.

For \(i\ne j\), define the connected two-point correlation

\[
c_{ij}(t)
=
\mathbb E[\eta_i(t)\eta_j(t)]-p_i(t)p_j(t).
\]

Since the initial occupations are independent,

\[
c_{ij}(0)=0.
\]

The two-particle exclusion duality equation gives

\[
\partial_tc
=
L_N^{(2)}c
-
\kappa_N(p_i-p_j)^2\mathbf 1_{\{|i-j|=1\}},
\tag{9}
\]

where \(L_N^{(2)}\) is the generator of two exclusion particles.

The source term is bounded because

\[
\kappa_N(p_i-p_j)^2\le C_R
\]

on neighboring pairs.

For the two-particle walk on the circle, the relative separation is a reflected nearest-neighbor walk on \(\{1,\ldots,N-1\}\). Its expected time spent at neighboring separation over a bounded macroscopic interval is at most \(C_T/N\).

The Duhamel representation of (9) consequently gives

\[
\boxed{
|c_{ij}(t)|\le\frac{C_{R,T}}N
}
\tag{10}
\]

for distinct sites, throughout the bounded time interval.

In particular,

\[
\begin{aligned}
\mathbb E(\eta_i-\eta_{i+1})^2
&=p_i+p_{i+1}-2p_ip_{i+1}-2c_{i,i+1}\\
&=2p_i(1-p_i)+O(N^{-1}).
\end{aligned}
\]

Substitute this into (6). A Riemann-sum estimate and convergence of the discrete heat equation yield

\[
\boxed{
\sup_{0\le t\le\tau+T}
\left|
\mathbb E_{\mu_t^N}A_{ab}^N
-
Q_{ab}(t)
\right|
\le\frac C N.
}
\tag{11}
\]

Combining (8) and (11),

\[
\boxed{
\sup_{0\le t\le\tau+T}
\mathbb E_{\mu_t^N}
\|A_N^N-Q(t)\|_F
\le\frac C{\sqrt N}.
}
\tag{12}
\]

This is the required quantitative replacement theorem.

It establishes the mobility-dependent noise covariance without assuming that neighboring occupations remain independent during the dynamics.

### 2.4 Turn the replacement into a conditional theorem

For a smooth function \(g\) of the selected modes, Taylor expansion of the exact microscopic generator gives

\[
\mathcal L_Ng(F_N)
=
-(\Lambda_NF_N)\cdot\nabla g(F_N)
+
\frac12A_N^N:\nabla^2g(F_N)
+
R_N,
\]

with

\[
\boxed{
|R_N|\le C_JN^{-3/2}\|D^3g\|_\infty.
}
\tag{13}
\]

Compare this with the generator of the time-dependent Gaussian model in (3).

Apply the backward Gaussian semigroup to a terminal test function, using Dynkin's formula for the microscopic process. Since the Gaussian evolution has affine drift, its backward semigroup preserves the relevant derivative bounds.

For a fixed current configuration \(\eta\), this yields

\[
\begin{aligned}
&d_3(\mathsf P_N^\eta,\mathsf G_{N,u_0}^\eta)\\
&\quad\le
C_{J,L,T}\,
\mathbb E_\eta\int_0^T
\|A_N^N(\eta_r)-Q(\tau+r)\|_F\,dr
+
CN^{-3/2}.
\end{aligned}
\tag{14}
\]

For several future observation times, the same backward argument is applied successively between those times.

Now average (14) over \(\eta\sim\mu_\tau^N\). The Markov property gives

\[
\mathbb E_{\mu_\tau^N}
\mathbb E_\eta
f(\eta_r)
=
\mathbb E_{\mu_{\tau+r}^N}f(\eta_{\tau+r}).
\]

Using (12),

\[
\begin{aligned}
\mathbb E_{\mu_\tau^N}
d_3(\mathsf P_N^\eta,\mathsf G_{N,u_0}^\eta)
&\le
C\int_0^T
\mathbb E_{\mu_{\tau+r}^N}
\|A_N^N-Q(\tau+r)\|_F\,dr
+CN^{-3/2}\\
&\le CN^{-1/2}.
\end{aligned}
\]

This proves Theorem A.

The proof directly controls conditional future laws. It never infers them from convergence of unconditional marginal distributions.

---

## 3. A quantitative conditional martingale theorem

The same argument gives a stronger statement about future quadratic variation.

Define, for a specified current configuration,

\[
D_N(\eta)
=
\mathbb E_\eta
\int_0^T
\|A_N^N(\eta_r)-Q(\tau+r)\|_F\,dr.
\]

Equation (12) gives

\[
\boxed{
\mathbb E_{\mu_\tau^N}D_N(\eta)
\le\frac{CT}{\sqrt N}.
}
\tag{15}
\]

Therefore

\[
\boxed{
\mu_\tau^N\{D_N(\eta)>a\}
\le\frac{CT}{a\sqrt N}.
}
\tag{16}
\]

This is a conditional quadratic-variation replacement estimate.

For instance, with \(a=N^{-1/4}\), the probability of a configuration violating that replacement tolerance is at most \(CN^{-1/4}\).

The mathematical distinction is important:

\[
\begin{aligned}
\text{Annealed statement:}\quad&
\mathbb E_{\mu_\tau^N}\mathbb E_\eta[\cdots]\to0,\\
\text{Typical quenched statement:}\quad&
\mathbb P_{\eta\sim\mu_\tau^N}
\bigl(\mathbb E_\eta[\cdots]>a\bigr)\to0.
\end{aligned}
\]

The second follows here because the first has a uniform quantitative estimate for a nonnegative discrepancy.

This proves that typical realized configurations have negligible unresolved quadratic-variation information for the selected future stochastic dynamics.

It does not assert that every possible configuration has this property.

---

## 4. Remove the unknown hydrodynamic profile

Theorem A still uses \(u_0\) to specify the Gaussian covariance. A physically meaningful collective state must obtain the necessary information from the configuration actually observed at time \(\tau\).

Define the empirical Fourier coefficients

\[
\boxed{
\widehat h_n(\eta)
=
\frac1N\sum_{i=0}^{N-1}
\left(\eta_i-\frac12\right)e^{-inx_i},
\qquad 1\le |n|\le K.
}
\tag{17}
\]

These are computed from \(\eta_\tau\), not from the unobserved preparation profile.

Let \(h_\tau=u_\tau-\tfrac12\). Under the evolved product ensemble, strong Rayleigh concentration gives

\[
\mathbb E_{\mu_\tau^N}
|\widehat h_n-\mathbb E\widehat h_n|^2
\le\frac C N.
\]

The discrete heat equation and smoothness of \(u_0\) control the bias between \(\mathbb E\widehat h_n\) and the true Fourier coefficient of \(h_\tau\).

For \(K\le N/4\), the resulting heat-weighted estimate is

\[
\boxed{
\mathbb E_{\mu_\tau^N}
\int_0^T
\left\|
\sum_{0<|n|\le K}
e^{-n^2r}
(\widehat h_n-h_{\tau,n})e^{inx}
\right\|_2^2dr
\le\frac C N.
}
\tag{18}
\]

The independence of the bound from \(K\) follows from

\[
\sum_{n\ge1}\int_0^T e^{-2n^2r}\,dr
\le\sum_{n\ge1}\frac1{2n^2}<\infty.
\]

This is an especially useful result: the observer may estimate many Fourier coefficients imprecisely, yet their combined influence on the **integrated future covariance** remains only \(O(N^{-1/2})\).

### The constructed state

Choose a finite precision \(b>0\) and quantize the current slow coordinates and empirical density coefficients on a grid of width \(b\).

The predictive state is

\[
\boxed{
\mathcal M_{N,K,b}(\eta)
=
\left(
Q_bF_N(\eta),\
Q_b\widehat h_1(\eta),\ldots,
Q_b\widehat h_K(\eta)
\right).
}
\tag{19}
\]

Conjugate Fourier coefficients are understood.

The coefficients \(n\le J\) are algebraically recoverable from the current slow modes and are therefore redundant; they can be omitted from the additional density state.

The actual current collective values remain included, to precision \(b\).

The decoder evolves the retained density coefficients by

\[
\widehat h_n(r)=e^{-n^2r}\widehat h_n(0)
\]

and computes

\[
\widetilde Q_{ab}(r)
=
2\int_{\mathbb T}
\left[
\frac14-
\left(\sum_{0<|n|\le K}
\widehat h_n(r)e^{inx}\right)^2
\right]
\phi_a'(x)\phi_b'(x)\,dx.
\tag{20}
\]

Because a noisy truncated density need not remain pointwise within its physical interval, project the symmetric matrix \(\widetilde Q(r)\) onto the positive-semidefinite cone.

This produces a valid stochastic Gaussian predictive model. The cone projection cannot increase its Frobenius distance from the true covariance.

### The approximation error

The unresolved density tail satisfies

\[
\|e^{(\tau+r)\Delta}(I-\Pi_K)h_0\|_2
\le
R(K+1)^{-s}e^{-(K+1)^2(\tau+r)}.
\]

Integrating its effect on the quadratic mobility gives an error bounded by

\[
CR^2(K+1)^{-(s+2)}
e^{-(K+1)^2\tau}.
\]

Combining this with (18), quantization, and Gaussian covariance interpolation yields

\[
\boxed{
\begin{aligned}
\mathbb E_{\mu_\tau^N}
d_3\left(
\mathsf P_N^\eta,
\widehat{\mathsf G}^{\,\mathcal M_{N,K,b}(\eta)}
\right)
\le
C\bigg[
&N^{-1/2}+b\\
&+R^2(K+1)^{-(s+2)}
e^{-(K+1)^2\tau}
\bigg].
\end{aligned}
}
\tag{21}
\]

This is the main **learned, full-configuration conditional-prediction bound**.

The predictor knows the current coarse state but not the initial hydrodynamic profile. The proof holds uniformly over the specified smooth preparation class, in expectation over the actual configuration at \(\tau\).

---

## 5. Full microscopic information versus compressed information

We can now make the comparison requested in the investigation without replacing either conditional law by an unconditional ensemble law.

Let

\[
\mathscr F_\tau^N=\sigma(\eta_\tau)
\]

be the complete microscopic information, and

\[
\mathscr M_\tau^N
=
\sigma(\mathcal M_{N,K,b}(\eta_\tau))
\]

the information retained in the compressed state.

For the vector of selected future observations, define

\[
\mathsf P_N^{\mathrm{full}}
=
\operatorname{Law}(\mathbf F_N^{\mathrm{future}}\mid\mathscr F_\tau^N),
\]

\[
\mathsf P_N^{\mathrm{macro}}
=
\operatorname{Law}(\mathbf F_N^{\mathrm{future}}\mid\mathscr M_\tau^N).
\]

These are two different conditional probability kernels for the **same microscopic process**.

### Theorem B — Finite-precision typical predictive sufficiency

Under the hypotheses of Theorem A,

\[
\boxed{
\begin{aligned}
\mathbb E_{\mu_\tau^N}
d_3\left(
\mathsf P_N^{\mathrm{full}},
\mathsf P_N^{\mathrm{macro}}
\right)
\le
C\bigg[
&N^{-1/2}+b\\
&+
R^2(K+1)^{-(s+2)}
e^{-(K+1)^2\tau}
\bigg].
\end{aligned}
}
\tag{22}
\]

**Proof.**

Let

\[
\widehat{\mathsf G}(\mathcal M)
\]

be the Gaussian predictor constructed from the compressed state.

For each test function \(g\), conditional expectation gives

\[
\mathbb E[g(\mathbf F_N^{\mathrm{future}})\mid\mathscr M_\tau^N]
=
\mathbb E\left[
\mathbb E[g(\mathbf F_N^{\mathrm{future}})\mid\mathscr F_\tau^N]
\mid\mathscr M_\tau^N
\right].
\]

The Gaussian predictor is measurable with respect to \(\mathscr M_\tau^N\).

By conditional Jensen's inequality and the convexity of \(d_3\),

\[
\mathbb E\,d_3\left(
\mathsf P_N^{\mathrm{macro}},
\widehat{\mathsf G}(\mathcal M)
\right)
\le
\mathbb E\,d_3\left(
\mathsf P_N^{\mathrm{full}},
\widehat{\mathsf G}(\mathcal M)
\right).
\]

Apply the triangle inequality and (21).

This proves (22).

### Quantified typicality

Let

\[
\Delta_{N,K,b}
=
C\left[
N^{-1/2}+b+
R^2(K+1)^{-(s+2)}
e^{-(K+1)^2\tau}
\right].
\]

For any forecasting tolerance \(\varepsilon>0\),

\[
\boxed{
\mu_\tau^N
\left\{
\eta:
d_3(\mathsf P_N^{\mathrm{full}},
\mathsf P_N^{\mathrm{macro}})
>\varepsilon
\right\}
\le
\frac{\Delta_{N,K,b}}{\varepsilon}.
}
\tag{23}
\]

Thus the full-state and compressed-state conditional predictions agree on a set of configurations whose probability tends to one.

This is not a statement about one-time ensemble means. It compares **the future probability laws available to observers with different amounts of actual microscopic information**.

---

## 6. The resource law under complete microscopic observation

To achieve expected conditional prediction error at most \(\varepsilon\), choose

\[
\boxed{
K\asymp
\sqrt{\frac{\log(1/\varepsilon)}{\tau}},
\qquad
b\asymp\varepsilon,
\qquad
N\gtrsim\varepsilon^{-2}.
}
\tag{24}
\]

The selected \(J\) slow frequency levels are fixed, and \(K\le N/4\).

The microscopic observer has access to the complete configuration, but the retained predictive state contains only

\[
2J+2(K-J)
=
O(\sqrt{\log(1/\varepsilon)})
\]

real coordinates, aside from an optional exact particle-number coordinate.

The state is genuinely information-compressing because all coordinates are quantized.

### Precision cost

The uncentered current fluctuation coordinates can range over \(O(\sqrt N)\), while the empirical density Fourier coefficients have magnitude at most \(1/2\).

A sufficient storage budget is

\[
\boxed{
B
\le
C_J\log_2\left(\frac{C\sqrt N}{b}\right)
+
2(K-J)\log_2\left(\frac Cb\right)
+
O(J+K).
}
\tag{25}
\]

For the sufficient scaling \(N\asymp\varepsilon^{-2}\) and \(b\asymp\varepsilon\),

\[
\boxed{
B=O((\log(1/\varepsilon))^{3/2}).
}
\tag{26}
\]

If \(N\) is allowed to be arbitrarily larger, storing the actual uncentered low-mode values requires an additional \(O(J\log N)\) worst-case bit cost. That dependence should not be concealed.

### High-probability guarantee

To obtain prediction error at most \(\varepsilon\) with exceptional probability at most \(\zeta\), it is sufficient, by (23), to choose

\[
N\gtrsim\frac1{\zeta^2\varepsilon^2},
\]

with \(b\) and the spectral-tail error each of order \(\zeta\varepsilon\).

These are sufficient, not minimax-optimal, high-probability resources.

The theorem does not establish that every predictive state of smaller dimension fails. The earlier continuous-encoder lower bound concerns a related macroscopic response problem and cannot automatically be declared an optimal lower bound for this fully conditioned, finite-\(N\) experiment.

---

## 7. Why uniform microscopic sufficiency remains false

A finite spectral cutoff can be adequate on typical configurations without being sufficient uniformly over arbitrary microscopic preparations.

The earlier nonequilibrium obstruction still applies.

Take two smooth initial density profiles whose first \(K\) Fourier coefficients agree but whose unresolved high-frequency amplitudes differ.

Because SSEP mobility is nonlinear,

\[
\chi(u)=u(1-u),
\]

those omitted components can generate different future quadratic-variation rates.

For any fixed \(K\), the discrepancy is generally nonzero at positive time, even though it may be exponentially small after diffusion.

Corresponding microscopic configurations can be chosen from the typical sets of their respective nonequilibrium preparations. The quenched theorem then transfers the differing covariance predictions to their actual conditional future laws.

Thus no fixed finite set of coarse coordinates can predict the stochastic future exactly across every smooth preparation class.

At the other extreme, microscopic configurations such as alternating occupations and clustered occupations can have the same low Fourier projections but sharply different instantaneous exchange activities.

For instance, their initial carré-du-champ values may differ by order one.

That latter discrepancy is not by itself a counterexample to fixed-positive-time weak prediction: microscopic-scale activity differences can relax within a vanishing macroscopic boundary layer.

The true distinction is:

\[
\boxed{
\begin{aligned}
\text{Uniform exact closure on all configurations:}
&\quad\text{generally impossible},\\
\text{Typical approximate closure at fixed accuracy:}
&\quad\text{proved under the stated preparations}.
\end{aligned}
}
\]

No microscopic synchronization is assumed or needed.

The observed collective state loses extensive information about individual particle arrangements. The theorem says that, with high preparation probability, those lost distinctions have negligible effect on the specified future collective laws.

---

## 8. What actually supplies the missing information?

The calculation identifies the additional state more precisely than simply saying “retain more density modes.”

The stochastic drift of the selected Fourier modes is already closed.

Their noise covariance depends on

\[
Q_{ab}(t)
=
2\int
\chi(u_t)\phi_a'\phi_b'.
\]

The full density profile is not needed to predict this covariance within tolerance \(\varepsilon\).

A finite collection of empirical coefficients, chosen by the spectral action of the generator, is enough after positive-time smoothing.

Furthermore, the system does not require a memory of its earlier microscopic trajectory at the macroscopic accuracy considered.

The current empirical coefficients supply the necessary density information, and their predicted evolution is determined by the heat semigroup.

The Gaussian reduced model therefore has an autonomous state consisting of:

\[
\boxed{
\left(
\text{current slow fluctuation coordinates},
\text{retained empirical density coefficients}
\right).
}
\]

Its drift and diffusion coefficients depend only on that state.

This is an *approximately autonomous macroscopic stochastic law*, not exact finite-system Markov lumpability.

At finer accuracy, unresolved profile information reappears through the nonlinear mobility hierarchy. The number of required density coordinates must grow as accuracy increases.

So the positive theorem does not overturn the infinite-dimensional exact obstruction. It quantifies the regime in which the obstruction becomes operationally negligible.

---

## 9. Audit of Investigation VIII

The preceding sparse-observation argument used conditional resampling and a common-clock stirring coupling.

That construction is valid when the observed initial occupations come from a product preparation: resampling the observed coordinates while leaving unobserved coordinates unchanged reproduces an independent copy with the correct unconditional distribution.

It does **not** extend unchanged to observations made at time \(\tau>0\), because the evolved occupations are correlated. Independently resampling observed sites would generally destroy the correct conditional structure.

Nor does the October 2026 Gess–Konarovskyi path-space Gaussian approximation, by itself, imply a fluctuation theorem conditioned on the entire realized configuration. Its hypotheses concern nonequilibrium product preparations and smooth path functionals, not arbitrary point-mass initial states. <Cite ref="turn984695view1"/>

The present argument avoids both gaps.

It proves the relevant conditional comparison directly, using the exact microscopic generator, strong Rayleigh concentration, the two-particle covariance equation, and a backward Gaussian semigroup.

The quantitative fluctuation theory of Gess and Konarovskyi remains important prior art for unconditional and path-space approximations. <Cite ref="turn984695view0"/> The conditional result here is a separate deduction, not something asserted by their cited theorem.

---

## 10. Prior art and the status of the result

The proof uses established mathematics at its most important technical steps.

Borcea, Brändén, and Liggett establish preservation of the strongly Rayleigh property under symmetric exclusion. Pemantle and Peres establish concentration inequalities for Lipschitz observables under such measures. <Cite refs={["turn108829academia36","turn108829view0"]}/>

Classical nonequilibrium fluctuation theory establishes the hydrodynamic mobility and limiting Gaussian field. Recent quantitative work of Gess and Konarovskyi supplies much stronger estimates for related unconditional questions. <Cite refs={["turn984695view0","turn984695view1"]}/>

The new deduction developed here is the combination of:

- a microscopic covariance concentration estimate,
- a conditional backward-generator comparison starting from the realized configuration,
- empirical reconstruction of the unknown future mobility,
- and a direct comparison of conditioning on the full configuration versus conditioning on the quantized macrostate.

The argument gives an explicit, finite-\(N\), averaged quenched error bound.

I found related work on exclusion Gaussian limits using strong negative dependence, including central-limit results for particle currents from broad classes of initial configurations. <Cite ref="turn406239search3"/> I have not established that the specific full-state-versus-compressed-state conditional theorem is absent from prior literature.

Accordingly, the theorem should be regarded as a supported mathematical deduction with its proof presented here, **not a certified publication-level novelty claim**.

---

## 11. Final conclusion

The investigation asked whether a low-dimensional state that predicts a statistical ensemble can also predict the future of a **particular interacting system, given its actual present microscopic configuration**.

For the one-dimensional SSEP, the answer is affirmative in a precise typical, finite-accuracy sense.

The crucial estimate is

\[
\boxed{
\begin{aligned}
\mathbb E_{\mu_\tau^N}
d_3\Big(
&\operatorname{Law}(\mathbf F_N^{\mathrm{future}}\mid\eta_\tau),\\
&\operatorname{Law}(\mathbf F_N^{\mathrm{future}}\mid
\mathcal M_{N,K,b}(\eta_\tau))
\Big)\\
&\le
C\left[
N^{-1/2}
+b
+
R^2(K+1)^{-(s+2)}e^{-(K+1)^2\tau}
\right].
\end{aligned}
}
\]

It includes the actual current slow-mode values. It predicts stochastic fluctuations, not merely drift or conditional means. It compares two conditional laws of the same physical process.

The result establishes a separation between **information physically present in the microscopic configuration** and **information necessary to forecast selected collective behavior**.

Most microscopic distinctions are still present. They have not synchronized or collapsed. But under the stated natural preparation laws, their influence on the selected future stochastic observables becomes predictively negligible.

At fixed positive waiting time, the required retained state is only polylogarithmic in inverse accuracy, even when the observer initially possesses the full \(N\)-site configuration.

The theorem's limitation is equally precise: it establishes typicality under evolved smooth product preparations, not arbitrary correlated initial laws or uniform accuracy over every microscopic state.

**The next fundamental obstruction is to replace preparation-dependent typicality with a dynamical characterization of the configurations for which the conditional carré-du-champ replacement holds.** That would distinguish macrostates that are predictive because of how the system was prepared from macrostates that are predictive because the microscopic dynamics themselves have generated sufficient closure.

## In the record, not shown

### assistant · `93cf514f-e5b5-4501-b68d-0ba5a84a0f66` · 2026-11-14 04:00 PM CT · model_editable_context

_[empty]_

### system · `6c86d833-e855-482a-bc79-9376bd8abec9` · 2026-11-14 04:00 PM CT · text

_[empty]_

### system · `39572293-2c55-4357-8ebd-9d5e87572164` · 2026-11-14 04:00 PM CT · text

_[empty]_

### system · `7a9d0a41-9e38-4636-b4d7-de02357a7e65` · 2026-11-14 04:00 PM CT · text

_[empty]_

### assistant · `1e67b3fd-ac11-494a-9e43-00836a707f9b` · 2026-11-14 04:05 PM CT · text

# Investigation IX — Quenched Conditional Prediction
## When does a collective state suffice for a particular microscopic system?

The decisive distinction is whether the future collective law remains approximately predictable after the observer learns the **entire current microscopic configuration**, not just the ensemble from which it was prepared.

For one-dimensional symmetric exclusion, I find a positive result under natural nonequilibrium preparation assumptions:

**Full microscopic conditioning does not destroy approximate stochastic closure on statistically typical configurations.** The selected slow modes' future laws can be predicted from their actual current values and a finite collection of empirical density coefficients, with an explicit conditional prediction-error bound.

The mechanism is stronger than simply invoking an unconditional fluctuation central-limit theorem. It uses two established properties of exclusion dynamics:

- Evolution preserves the *strong Rayleigh* negative-dependence property of product Bernoulli preparations.
- Strong Rayleigh measures concentrate Lipschitz functions, including the microscopic quadratic-variation observable.

Together with a quantitative two-particle covariance estimate, these properties control the future martingale fluctuations even after conditioning on the realized microscopic state. The underlying negative-dependence and concentration theorems are due to Borcea, Brändén, and Liggett, and Pemantle and Peres. <Cite refs={["turn108829academia36","turn108829academia39"]}/>

The resulting theorem concerns **averaged quenched prediction and high-probability typicality**. It does not assert uniform accuracy over every possible microscopic configuration.

## 1. The theorem

Consider SSEP on the periodic lattice

\[
x_i=\frac{2\pi i}{N},\qquad 0\le i<N,
\]

with accelerated generator

\[
(\mathcal L_Nf)(\eta)
=
\frac{N^2}{4\pi^2}
\sum_{i=0}^{N-1}
[f(\eta^{i,i+1})-f(\eta)].
\tag{1}
\]

Let its initial law be

\[
\mu_0^N
=
\bigotimes_i\operatorname{Bernoulli}(u_0(x_i)),
\]

where

\[
\int_{\mathbb T}u_0=\frac12,\qquad
\delta\le u_0\le1-\delta,\qquad
\|u_0-\tfrac12\|_{H^s}\le R
\]

for some fixed \(s\ge6\). Let \(\mu_\tau^N\) be the distribution of the system at macroscopic time \(\tau>0\).

Select the first \(J\) nonconstant Fourier frequency levels of the microscopic graph Laplacian, with real eigenfunctions \(\phi_1,\ldots,\phi_p\), where \(p=2J\).

Define the **actual, uncentered microscopic collective state**

\[
\boxed{
F_N^a(\eta)
=
\frac1{\sqrt N}\sum_i\phi_a(x_i)\eta_i,
\qquad 1\le a\le p.
}
\tag{2}
\]

The current values \(F_N^a(\eta_\tau)\) are part of the proposed predictive state. They are not replaced by ensemble means.

The exact microscopic generator satisfies

\[
\mathcal L_NF_N^a=-\lambda_{N,a}F_N^a,
\qquad
\lambda_{N,a}
=
\frac{N^2}{\pi^2}
\sin^2\left(\frac{\pi n_a}{N}\right).
\]

### Full-state conditional prediction

Fix a forecast horizon \(T>0\) and finitely many future times

\[
0<t_1<\cdots<t_L\le T.
\]

Let

\[
\mathsf P_N^\eta
=
\operatorname{Law}_{\eta}
\left(
F_N(t_1),\ldots,F_N(t_L)
\right)
\]

be the actual future collective law starting from the **fully specified** microscopic configuration \(\eta\).

Define \(\mathsf G_{N,u_0}^{\eta}\) as the Gaussian law obtained from

\[
dX_t=-\Lambda_NX_t\,dt+dM_t,
\qquad
X_0=F_N(\eta),
\]

with deterministic noise covariance

\[
\boxed{
d\langle M_a,M_b\rangle_t
=
Q_{ab}(\tau+t)\,dt,
\qquad
Q_{ab}(s)=
2\int_{\mathbb T}
\chi(u_s(x))\phi_a'(x)\phi_b'(x)\,dx,
}
\tag{3}
\]

where \(u_s=e^{s\Delta}u_0\) and \(\chi(u)=u(1-u)\).

This Gaussian law has the **actual microscopic current low-mode values as its initial condition**.

For two laws on the finite future-observation vector, use the smooth-test discrepancy

\[
d_3(P,Q)
=
\sup_{\substack{\|g\|_\infty\le1\\
\|D^rg\|_\infty\le1,\ r=1,2,3}}
\left|\int g\,dP-\int g\,dQ\right|.
\]

### Theorem A — Typical full-configuration stochastic sufficiency

For fixed \(J,L,T,\tau,R,\delta\), there exists \(C<\infty\), independent of \(N\) and of the admissible initial profile, such that

\[
\boxed{
\mathbb E_{\eta\sim\mu_\tau^N}
d_3\!\left(
\mathsf P_N^\eta,
\mathsf G_{N,u_0}^{\eta}
\right)
\le\frac C{\sqrt N}.
}
\tag{4}
\]

Consequently, for every \(a>0\),

\[
\boxed{
\mu_\tau^N
\left\{
\eta:
d_3(
\mathsf P_N^\eta,
\mathsf G_{N,u_0}^{\eta}
)>a
\right\}
\le\frac C{a\sqrt N}.
}
\tag{5}
\]

This is a quenched conditional prediction theorem in an averaged and high-probability sense.

The Gaussian predictor in (4) still knows \(u_0\). Its removal is the second part of the investigation: estimating the required covariance information from the **same complete current configuration** and compressing it to finitely many coordinates.

The result already establishes something unavailable from an unconditional central-limit theorem alone: for most actual configurations drawn from the evolved nonequilibrium ensemble, knowing every occupation variable changes the collective future law by only \(O(N^{-1/2})\), in the stated averaged smooth-test metric, relative to the Gaussian law based on the realized current low modes.

It is uniform in the admissible smooth initial profile, but not in every microscopic configuration.



### assistant · `2d410d7f-53e4-421a-865a-c7162e6f2d19` · 2026-11-14 04:09 PM CT · text

## 2. Proof of Theorem A: conditional quadratic-variation replacement

The proof does not assume that the realized configuration is locally equilibrated. It derives the required replacement estimate from the microscopic dynamics and the statistical structure of its preparation.

### 2.1 The exact microscopic carré-du-champ

Write

\[
\kappa_N=\frac{N^2}{4\pi^2},
\qquad
\Delta_i\phi_a=\phi_a(x_{i+1})-\phi_a(x_i).
\]

The quadratic covariation rate of the selected modes is

\[
\boxed{
A_{ab}^N(\eta)
=
\frac{\kappa_N}{N}
\sum_i
\Delta_i\phi_a\,\Delta_i\phi_b
(\eta_i-\eta_{i+1})^2.
}
\tag{6}
\]

This is exact at finite \(N\).

The weights satisfy

\[
\left|
\frac{\kappa_N}{N}
\Delta_i\phi_a\,\Delta_i\phi_b
\right|
\le\frac{C_J}{N}.
\]

Changing one occupation variable can change at most two summands. Therefore

\[
\boxed{
|A_{ab}^N(\eta)-A_{ab}^N(\eta^{\,i})|
\le\frac{C_J}{N}.
}
\tag{7}
\]

Here \(\eta^{\,i}\) flips the occupation of site \(i\).

This microscopic delocalization estimate is the first essential ingredient.

### 2.2 Fluctuations of the carré-du-champ concentrate

The initial product measure is strongly Rayleigh. Symmetric exclusion preserves that property at every subsequent time. <Cite ref="turn108829academia36"/>

Pemantle and Peres prove concentration inequalities for Lipschitz observables under strongly Rayleigh measures, without requiring a fixed particle number. <Cite ref="turn984695view2"/>

Combining their theorem with (7) yields, uniformly for \(0\le t\le\tau+T\),

\[
\boxed{
\operatorname{Var}_{\mu_t^N}(A_{ab}^N)
\le\frac{C_J}{N},
}
\tag{8}
\]

and

\[
\mu_t^N\left(
|A_{ab}^N-\mathbb E A_{ab}^N|>z
\right)
\le C e^{-cNz^2}
\]

for \(z\) in a fixed bounded range.

Thus microscopic occupation correlations cannot produce order-one fluctuations in this *spatially averaged* quadratic-variation observable under the stated preparations.

This is not a generic concentration property of all interacting systems. It uses a special, rigorously established negative-dependence structure of symmetric exclusion.

### 2.3 The mean quadratic variation converges to mobility

Concentration around the mean is not enough: the mean itself must be identified.

Let

\[
p_i(t)=\mathbb E_{\mu_0^N}\eta_i(t).
\]

The exclusion generator gives the exact discrete heat equation

\[
\partial_tp_i
=
\kappa_N(p_{i+1}+p_{i-1}-2p_i).
\]

Because the initial profile is smooth,

\[
|p_{i+1}(t)-p_i(t)|\le\frac{C_R}{N}
\]

uniformly over bounded macroscopic times.

For \(i\ne j\), define the connected two-point correlation

\[
c_{ij}(t)
=
\mathbb E[\eta_i(t)\eta_j(t)]-p_i(t)p_j(t).
\]

Since the initial occupations are independent,

\[
c_{ij}(0)=0.
\]

The two-particle exclusion duality equation gives

\[
\partial_tc
=
L_N^{(2)}c
-
\kappa_N(p_i-p_j)^2\mathbf 1_{\{|i-j|=1\}},
\tag{9}
\]

where \(L_N^{(2)}\) is the generator of two exclusion particles.

The source term is bounded because

\[
\kappa_N(p_i-p_j)^2\le C_R
\]

on neighboring pairs.

For the two-particle walk on the circle, the relative separation is a reflected nearest-neighbor walk on \(\{1,\ldots,N-1\}\). Its expected time spent at neighboring separation over a bounded macroscopic interval is at most \(C_T/N\).

The Duhamel representation of (9) consequently gives

\[
\boxed{
|c_{ij}(t)|\le\frac{C_{R,T}}N
}
\tag{10}
\]

for distinct sites, throughout the bounded time interval.

In particular,

\[
\begin{aligned}
\mathbb E(\eta_i-\eta_{i+1})^2
&=p_i+p_{i+1}-2p_ip_{i+1}-2c_{i,i+1}\\
&=2p_i(1-p_i)+O(N^{-1}).
\end{aligned}
\]

Substitute this into (6). A Riemann-sum estimate and convergence of the discrete heat equation yield

\[
\boxed{
\sup_{0\le t\le\tau+T}
\left|
\mathbb E_{\mu_t^N}A_{ab}^N
-
Q_{ab}(t)
\right|
\le\frac C N.
}
\tag{11}
\]

Combining (8) and (11),

\[
\boxed{
\sup_{0\le t\le\tau+T}
\mathbb E_{\mu_t^N}
\|A_N^N-Q(t)\|_F
\le\frac C{\sqrt N}.
}
\tag{12}
\]

This is the required quantitative replacement theorem.

It establishes the mobility-dependent noise covariance without assuming that neighboring occupations remain independent during the dynamics.

### 2.4 Turn the replacement into a conditional theorem

For a smooth function \(g\) of the selected modes, Taylor expansion of the exact microscopic generator gives

\[
\mathcal L_Ng(F_N)
=
-(\Lambda_NF_N)\cdot\nabla g(F_N)
+
\frac12A_N^N:\nabla^2g(F_N)
+
R_N,
\]

with

\[
\boxed{
|R_N|\le C_JN^{-3/2}\|D^3g\|_\infty.
}
\tag{13}
\]

Compare this with the generator of the time-dependent Gaussian model in (3).

Apply the backward Gaussian semigroup to a terminal test function, using Dynkin's formula for the microscopic process. Since the Gaussian evolution has affine drift, its backward semigroup preserves the relevant derivative bounds.

For a fixed current configuration \(\eta\), this yields

\[
\begin{aligned}
&d_3(\mathsf P_N^\eta,\mathsf G_{N,u_0}^\eta)\\
&\quad\le
C_{J,L,T}\,
\mathbb E_\eta\int_0^T
\|A_N^N(\eta_r)-Q(\tau+r)\|_F\,dr
+
CN^{-3/2}.
\end{aligned}
\tag{14}
\]

For several future observation times, the same backward argument is applied successively between those times.

Now average (14) over \(\eta\sim\mu_\tau^N\). The Markov property gives

\[
\mathbb E_{\mu_\tau^N}
\mathbb E_\eta
f(\eta_r)
=
\mathbb E_{\mu_{\tau+r}^N}f(\eta_{\tau+r}).
\]

Using (12),

\[
\begin{aligned}
\mathbb E_{\mu_\tau^N}
d_3(\mathsf P_N^\eta,\mathsf G_{N,u_0}^\eta)
&\le
C\int_0^T
\mathbb E_{\mu_{\tau+r}^N}
\|A_N^N-Q(\tau+r)\|_F\,dr
+CN^{-3/2}\\
&\le CN^{-1/2}.
\end{aligned}
\]

This proves Theorem A.

The proof directly controls conditional future laws. It never infers them from convergence of unconditional marginal distributions.

---

## 3. A quantitative conditional martingale theorem

The same argument gives a stronger statement about future quadratic variation.

Define, for a specified current configuration,

\[
D_N(\eta)
=
\mathbb E_\eta
\int_0^T
\|A_N^N(\eta_r)-Q(\tau+r)\|_F\,dr.
\]

Equation (12) gives

\[
\boxed{
\mathbb E_{\mu_\tau^N}D_N(\eta)
\le\frac{CT}{\sqrt N}.
}
\tag{15}
\]

Therefore

\[
\boxed{
\mu_\tau^N\{D_N(\eta)>a\}
\le\frac{CT}{a\sqrt N}.
}
\tag{16}
\]

This is a conditional quadratic-variation replacement estimate.

For instance, with \(a=N^{-1/4}\), the probability of a configuration violating that replacement tolerance is at most \(CN^{-1/4}\).

The mathematical distinction is important:

\[
\begin{aligned}
\text{Annealed statement:}\quad&
\mathbb E_{\mu_\tau^N}\mathbb E_\eta[\cdots]\to0,\\
\text{Typical quenched statement:}\quad&
\mathbb P_{\eta\sim\mu_\tau^N}
\bigl(\mathbb E_\eta[\cdots]>a\bigr)\to0.
\end{aligned}
\]

The second follows here because the first has a uniform quantitative estimate for a nonnegative discrepancy.

This proves that typical realized configurations have negligible unresolved quadratic-variation information for the selected future stochastic dynamics.

It does not assert that every possible configuration has this property.

---

## 4. Remove the unknown hydrodynamic profile

Theorem A still uses \(u_0\) to specify the Gaussian covariance. A physically meaningful collective state must obtain the necessary information from the configuration actually observed at time \(\tau\).

Define the empirical Fourier coefficients

\[
\boxed{
\widehat h_n(\eta)
=
\frac1N\sum_{i=0}^{N-1}
\left(\eta_i-\frac12\right)e^{-inx_i},
\qquad 1\le |n|\le K.
}
\tag{17}
\]

These are computed from \(\eta_\tau\), not from the unobserved preparation profile.

Let \(h_\tau=u_\tau-\tfrac12\). Under the evolved product ensemble, strong Rayleigh concentration gives

\[
\mathbb E_{\mu_\tau^N}
|\widehat h_n-\mathbb E\widehat h_n|^2
\le\frac C N.
\]

The discrete heat equation and smoothness of \(u_0\) control the bias between \(\mathbb E\widehat h_n\) and the true Fourier coefficient of \(h_\tau\).

For \(K\le N/4\), the resulting heat-weighted estimate is

\[
\boxed{
\mathbb E_{\mu_\tau^N}
\int_0^T
\left\|
\sum_{0<|n|\le K}
e^{-n^2r}
(\widehat h_n-h_{\tau,n})e^{inx}
\right\|_2^2dr
\le\frac C N.
}
\tag{18}
\]

The independence of the bound from \(K\) follows from

\[
\sum_{n\ge1}\int_0^T e^{-2n^2r}\,dr
\le\sum_{n\ge1}\frac1{2n^2}<\infty.
\]

This is an especially useful result: the observer may estimate many Fourier coefficients imprecisely, yet their combined influence on the **integrated future covariance** remains only \(O(N^{-1/2})\).

### The constructed state

Choose a finite precision \(b>0\) and quantize the current slow coordinates and empirical density coefficients on a grid of width \(b\).

The predictive state is

\[
\boxed{
\mathcal M_{N,K,b}(\eta)
=
\left(
Q_bF_N(\eta),\
Q_b\widehat h_1(\eta),\ldots,
Q_b\widehat h_K(\eta)
\right).
}
\tag{19}
\]

Conjugate Fourier coefficients are understood.

The coefficients \(n\le J\) are algebraically recoverable from the current slow modes and are therefore redundant; they can be omitted from the additional density state.

The actual current collective values remain included, to precision \(b\).

The decoder evolves the retained density coefficients by

\[
\widehat h_n(r)=e^{-n^2r}\widehat h_n(0)
\]

and computes

\[
\widetilde Q_{ab}(r)
=
2\int_{\mathbb T}
\left[
\frac14-
\left(\sum_{0<|n|\le K}
\widehat h_n(r)e^{inx}\right)^2
\right]
\phi_a'(x)\phi_b'(x)\,dx.
\tag{20}
\]

Because a noisy truncated density need not remain pointwise within its physical interval, project the symmetric matrix \(\widetilde Q(r)\) onto the positive-semidefinite cone.

This produces a valid stochastic Gaussian predictive model. The cone projection cannot increase its Frobenius distance from the true covariance.

### The approximation error

The unresolved density tail satisfies

\[
\|e^{(\tau+r)\Delta}(I-\Pi_K)h_0\|_2
\le
R(K+1)^{-s}e^{-(K+1)^2(\tau+r)}.
\]

Integrating its effect on the quadratic mobility gives an error bounded by

\[
CR^2(K+1)^{-(s+2)}
e^{-(K+1)^2\tau}.
\]

Combining this with (18), quantization, and Gaussian covariance interpolation yields

\[
\boxed{
\begin{aligned}
\mathbb E_{\mu_\tau^N}
d_3\left(
\mathsf P_N^\eta,
\widehat{\mathsf G}^{\,\mathcal M_{N,K,b}(\eta)}
\right)
\le
C\bigg[
&N^{-1/2}+b\\
&+R^2(K+1)^{-(s+2)}
e^{-(K+1)^2\tau}
\bigg].
\end{aligned}
}
\tag{21}
\]

This is the main **learned, full-configuration conditional-prediction bound**.

The predictor knows the current coarse state but not the initial hydrodynamic profile. The proof holds uniformly over the specified smooth preparation class, in expectation over the actual configuration at \(\tau\).

---

## 5. Full microscopic information versus compressed information

We can now make the comparison requested in the investigation without replacing either conditional law by an unconditional ensemble law.

Let

\[
\mathscr F_\tau^N=\sigma(\eta_\tau)
\]

be the complete microscopic information, and

\[
\mathscr M_\tau^N
=
\sigma(\mathcal M_{N,K,b}(\eta_\tau))
\]

the information retained in the compressed state.

For the vector of selected future observations, define

\[
\mathsf P_N^{\mathrm{full}}
=
\operatorname{Law}(\mathbf F_N^{\mathrm{future}}\mid\mathscr F_\tau^N),
\]

\[
\mathsf P_N^{\mathrm{macro}}
=
\operatorname{Law}(\mathbf F_N^{\mathrm{future}}\mid\mathscr M_\tau^N).
\]

These are two different conditional probability kernels for the **same microscopic process**.

### Theorem B — Finite-precision typical predictive sufficiency

Under the hypotheses of Theorem A,

\[
\boxed{
\begin{aligned}
\mathbb E_{\mu_\tau^N}
d_3\left(
\mathsf P_N^{\mathrm{full}},
\mathsf P_N^{\mathrm{macro}}
\right)
\le
C\bigg[
&N^{-1/2}+b\\
&+
R^2(K+1)^{-(s+2)}
e^{-(K+1)^2\tau}
\bigg].
\end{aligned}
}
\tag{22}
\]

**Proof.**

Let

\[
\widehat{\mathsf G}(\mathcal M)
\]

be the Gaussian predictor constructed from the compressed state.

For each test function \(g\), conditional expectation gives

\[
\mathbb E[g(\mathbf F_N^{\mathrm{future}})\mid\mathscr M_\tau^N]
=
\mathbb E\left[
\mathbb E[g(\mathbf F_N^{\mathrm{future}})\mid\mathscr F_\tau^N]
\mid\mathscr M_\tau^N
\right].
\]

The Gaussian predictor is measurable with respect to \(\mathscr M_\tau^N\).

By conditional Jensen's inequality and the convexity of \(d_3\),

\[
\mathbb E\,d_3\left(
\mathsf P_N^{\mathrm{macro}},
\widehat{\mathsf G}(\mathcal M)
\right)
\le
\mathbb E\,d_3\left(
\mathsf P_N^{\mathrm{full}},
\widehat{\mathsf G}(\mathcal M)
\right).
\]

Apply the triangle inequality and (21).

This proves (22).

### Quantified typicality

Let

\[
\Delta_{N,K,b}
=
C\left[
N^{-1/2}+b+
R^2(K+1)^{-(s+2)}
e^{-(K+1)^2\tau}
\right].
\]

For any forecasting tolerance \(\varepsilon>0\),

\[
\boxed{
\mu_\tau^N
\left\{
\eta:
d_3(\mathsf P_N^{\mathrm{full}},
\mathsf P_N^{\mathrm{macro}})
>\varepsilon
\right\}
\le
\frac{\Delta_{N,K,b}}{\varepsilon}.
}
\tag{23}
\]

Thus the full-state and compressed-state conditional predictions agree on a set of configurations whose probability tends to one.

This is not a statement about one-time ensemble means. It compares **the future probability laws available to observers with different amounts of actual microscopic information**.

---

## 6. The resource law under complete microscopic observation

To achieve expected conditional prediction error at most \(\varepsilon\), choose

\[
\boxed{
K\asymp
\sqrt{\frac{\log(1/\varepsilon)}{\tau}},
\qquad
b\asymp\varepsilon,
\qquad
N\gtrsim\varepsilon^{-2}.
}
\tag{24}
\]

The selected \(J\) slow frequency levels are fixed, and \(K\le N/4\).

The microscopic observer has access to the complete configuration, but the retained predictive state contains only

\[
2J+2(K-J)
=
O(\sqrt{\log(1/\varepsilon)})
\]

real coordinates, aside from an optional exact particle-number coordinate.

The state is genuinely information-compressing because all coordinates are quantized.

### Precision cost

The uncentered current fluctuation coordinates can range over \(O(\sqrt N)\), while the empirical density Fourier coefficients have magnitude at most \(1/2\).

A sufficient storage budget is

\[
\boxed{
B
\le
C_J\log_2\left(\frac{C\sqrt N}{b}\right)
+
2(K-J)\log_2\left(\frac Cb\right)
+
O(J+K).
}
\tag{25}
\]

For the sufficient scaling \(N\asymp\varepsilon^{-2}\) and \(b\asymp\varepsilon\),

\[
\boxed{
B=O((\log(1/\varepsilon))^{3/2}).
}
\tag{26}
\]

If \(N\) is allowed to be arbitrarily larger, storing the actual uncentered low-mode values requires an additional \(O(J\log N)\) worst-case bit cost. That dependence should not be concealed.

### High-probability guarantee

To obtain prediction error at most \(\varepsilon\) with exceptional probability at most \(\zeta\), it is sufficient, by (23), to choose

\[
N\gtrsim\frac1{\zeta^2\varepsilon^2},
\]

with \(b\) and the spectral-tail error each of order \(\zeta\varepsilon\).

These are sufficient, not minimax-optimal, high-probability resources.

The theorem does not establish that every predictive state of smaller dimension fails. The earlier continuous-encoder lower bound concerns a related macroscopic response problem and cannot automatically be declared an optimal lower bound for this fully conditioned, finite-\(N\) experiment.

---

## 7. Why uniform microscopic sufficiency remains false

A finite spectral cutoff can be adequate on typical configurations without being sufficient uniformly over arbitrary microscopic preparations.

The earlier nonequilibrium obstruction still applies.

Take two smooth initial density profiles whose first \(K\) Fourier coefficients agree but whose unresolved high-frequency amplitudes differ.

Because SSEP mobility is nonlinear,

\[
\chi(u)=u(1-u),
\]

those omitted components can generate different future quadratic-variation rates.

For any fixed \(K\), the discrepancy is generally nonzero at positive time, even though it may be exponentially small after diffusion.

Corresponding microscopic configurations can be chosen from the typical sets of their respective nonequilibrium preparations. The quenched theorem then transfers the differing covariance predictions to their actual conditional future laws.

Thus no fixed finite set of coarse coordinates can predict the stochastic future exactly across every smooth preparation class.

At the other extreme, microscopic configurations such as alternating occupations and clustered occupations can have the same low Fourier projections but sharply different instantaneous exchange activities.

For instance, their initial carré-du-champ values may differ by order one.

That latter discrepancy is not by itself a counterexample to fixed-positive-time weak prediction: microscopic-scale activity differences can relax within a vanishing macroscopic boundary layer.

The true distinction is:

\[
\boxed{
\begin{aligned}
\text{Uniform exact closure on all configurations:}
&\quad\text{generally impossible},\\
\text{Typical approximate closure at fixed accuracy:}
&\quad\text{proved under the stated preparations}.
\end{aligned}
}
\]

No microscopic synchronization is assumed or needed.

The observed collective state loses extensive information about individual particle arrangements. The theorem says that, with high preparation probability, those lost distinctions have negligible effect on the specified future collective laws.

---

## 8. What actually supplies the missing information?

The calculation identifies the additional state more precisely than simply saying “retain more density modes.”

The stochastic drift of the selected Fourier modes is already closed.

Their noise covariance depends on

\[
Q_{ab}(t)
=
2\int
\chi(u_t)\phi_a'\phi_b'.
\]

The full density profile is not needed to predict this covariance within tolerance \(\varepsilon\).

A finite collection of empirical coefficients, chosen by the spectral action of the generator, is enough after positive-time smoothing.

Furthermore, the system does not require a memory of its earlier microscopic trajectory at the macroscopic accuracy considered.

The current empirical coefficients supply the necessary density information, and their predicted evolution is determined by the heat semigroup.

The Gaussian reduced model therefore has an autonomous state consisting of:

\[
\boxed{
\left(
\text{current slow fluctuation coordinates},
\text{retained empirical density coefficients}
\right).
}
\]

Its drift and diffusion coefficients depend only on that state.

This is an *approximately autonomous macroscopic stochastic law*, not exact finite-system Markov lumpability.

At finer accuracy, unresolved profile information reappears through the nonlinear mobility hierarchy. The number of required density coordinates must grow as accuracy increases.

So the positive theorem does not overturn the infinite-dimensional exact obstruction. It quantifies the regime in which the obstruction becomes operationally negligible.

---

## 9. Audit of Investigation VIII

The preceding sparse-observation argument used conditional resampling and a common-clock stirring coupling.

That construction is valid when the observed initial occupations come from a product preparation: resampling the observed coordinates while leaving unobserved coordinates unchanged reproduces an independent copy with the correct unconditional distribution.

It does **not** extend unchanged to observations made at time \(\tau>0\), because the evolved occupations are correlated. Independently resampling observed sites would generally destroy the correct conditional structure.

Nor does the October 2026 Gess–Konarovskyi path-space Gaussian approximation, by itself, imply a fluctuation theorem conditioned on the entire realized configuration. Its hypotheses concern nonequilibrium product preparations and smooth path functionals, not arbitrary point-mass initial states. <Cite ref="turn984695view1"/>

The present argument avoids both gaps.

It proves the relevant conditional comparison directly, using the exact microscopic generator, strong Rayleigh concentration, the two-particle covariance equation, and a backward Gaussian semigroup.

The quantitative fluctuation theory of Gess and Konarovskyi remains important prior art for unconditional and path-space approximations. <Cite ref="turn984695view0"/> The conditional result here is a separate deduction, not something asserted by their cited theorem.

---

## 10. Prior art and the status of the result

The proof uses established mathematics at its most important technical steps.

Borcea, Brändén, and Liggett establish preservation of the strongly Rayleigh property under symmetric exclusion. Pemantle and Peres establish concentration inequalities for Lipschitz observables under such measures. <Cite refs={["turn108829academia36","turn108829view0"]}/>

Classical nonequilibrium fluctuation theory establishes the hydrodynamic mobility and limiting Gaussian field. Recent quantitative work of Gess and Konarovskyi supplies much stronger estimates for related unconditional questions. <Cite refs={["turn984695view0","turn984695view1"]}/>

The new deduction developed here is the combination of:

- a microscopic covariance concentration estimate,
- a conditional backward-generator comparison starting from the realized configuration,
- empirical reconstruction of the unknown future mobility,
- and a direct comparison of conditioning on the full configuration versus conditioning on the quantized macrostate.

The argument gives an explicit, finite-\(N\), averaged quenched error bound.

I found related work on exclusion Gaussian limits using strong negative dependence, including central-limit results for particle currents from broad classes of initial configurations. <Cite ref="turn406239search3"/> I have not established that the specific full-state-versus-compressed-state conditional theorem is absent from prior literature.

Accordingly, the theorem should be regarded as a supported mathematical deduction with its proof presented here, **not a certified publication-level novelty claim**.

---

## 11. Final conclusion

The investigation asked whether a low-dimensional state that predicts a statistical ensemble can also predict the future of a **particular interacting system, given its actual present microscopic configuration**.

For the one-dimensional SSEP, the answer is affirmative in a precise typical, finite-accuracy sense.

The crucial estimate is

\[
\boxed{
\begin{aligned}
\mathbb E_{\mu_\tau^N}
d_3\Big(
&\operatorname{Law}(\mathbf F_N^{\mathrm{future}}\mid\eta_\tau),\\
&\operatorname{Law}(\mathbf F_N^{\mathrm{future}}\mid
\mathcal M_{N,K,b}(\eta_\tau))
\Big)\\
&\le
C\left[
N^{-1/2}
+b
+
R^2(K+1)^{-(s+2)}e^{-(K+1)^2\tau}
\right].
\end{aligned}
}
\]

It includes the actual current slow-mode values. It predicts stochastic fluctuations, not merely drift or conditional means. It compares two conditional laws of the same physical process.

The result establishes a separation between **information physically present in the microscopic configuration** and **information necessary to forecast selected collective behavior**.

Most microscopic distinctions are still present. They have not synchronized or collapsed. But under the stated natural preparation laws, their influence on the selected future stochastic observables becomes predictively negligible.

At fixed positive waiting time, the required retained state is only polylogarithmic in inverse accuracy, even when the observer initially possesses the full \(N\)-site configuration.

The theorem's limitation is equally precise: it establishes typicality under evolved smooth product preparations, not arbitrary correlated initial laws or uniform accuracy over every microscopic state.

**The next fundamental obstruction is to replace preparation-dependent typicality with a dynamical characterization of the configurations for which the conditional carré-du-champ replacement holds.** That would distinguish macrostates that are predictive because of how the system was prepared from macrostates that are predictive because the microscopic dynamics themselves have generated sufficient closure.
