# Turn 7

User node: `fd37d37b-8f67-4fbd-aa0b-f7118bdfa514`
When: 2026-11-14 02:36 PM CT

## Shown in the chat

### User · `fd37d37b-8f67-4fbd-aa0b-f7118bdfa514` · 2026-11-14 02:36 PM CT

Continue the same investigation with **Minimum Predictive Dimension**. Do not restart.

# FROM INFINITE-DIMENSIONAL OBSTRUCTION TO THE QUANTITATIVE LAW OF PREDICTIVE COMPRESSION

Your microscopic realization theorem establishes that natural interacting-particle dynamics can require infinitely many continuous macroscopic degrees of freedom for exact, stable stochastic prediction.

That is an important negative result.

**Now determine the quantitative price of prediction.**

The decisive question is:

**For a prescribed prediction horizon, accuracy, and class of microscopic initial conditions, what is the minimum information a collective state must retain to predict its stochastic future?**

This is one concentrated mathematical investigation.

## I. Attack the existing theorem's practical meaning

Your previous proof gives a strictly positive prediction discrepancy for every fixed-dimensional continuous macrostate.

But that discrepancy depends on the dimension and on increasingly high frequencies. It may become extraordinarily small.

Consequently,

**Infinite dimension for exact prediction does not imply high complexity for accurate prediction.**

Identify precisely what the previous theorem does and does not establish about finite-resolution forecasting.

Pay special attention to a second distinction:

- Predicting the complete future law from time zero includes stochastic variance accumulated while hidden density modes relax.
- Predicting from a later time, conditioned on the currently observed fluctuation state, depends on the hidden information that remains relevant after that time.

Do not conflate historical covariance accumulation with continuing hidden-state dependence.

This distinction could change the optimal predictive dimension substantially.

## II. Define the optimal compression problem

Start with the one-dimensional symmetric exclusion process and its nonequilibrium fluctuation limit.

Fix:

- A finite set of generator-selected slow modes.
- A positive prediction horizon.
- An accuracy tolerance ε.
- A class of admissible density profiles, initially with a fixed conserved mean and values bounded away from zero and one.
- A specified metric on predictive probability laws.

Introduce a quantitative notion such as

\min\left{\
d:\text{a stable continuous }d\text{-dimensional predictive representation achieves error }\le\varepsilon\
\right}.\
]

Make this definition rigorous.

Specify whether the representation is allowed to depend on ε, the forecast horizon, and the regularity class.

Define what information is already supplied by the observed current state and its initial probability law.

Distinguish state dimension from information measured in bits.

Do not permit arbitrarily unstable infinite-precision encodings to masquerade as operational compression.

But do not artificially restrict the answer to linear Fourier projections if nonlinear statistics can demonstrably do better.

## III. The principal theorem target

**Derive matching or near-matching upper and lower bounds on the minimal predictive dimension.**

Begin with the most tractable natural profile class.

For example, compare:

1. Smooth profiles with no uniform bound on their derivatives.
2. Profiles in a bounded Sobolev ball (H^s).
3. Analytic profiles with controlled spectral tails.

Determine how the required dimension scales with:

[\
\boxed{\varepsilon,\quad T,\quad s,\quad\text{mobility structure}.}\
]

Use the known SSEP mobility

[\
\chi(u)=u(1-u)\
]

as the first rigorous example.

The existing spectral construction suggests that rapidly decaying high-frequency modes may have little influence on future noise. But nonlinear mobility transfers their squared amplitudes into low-frequency covariance, so ordinary linear spectral truncation arguments are not automatically sufficient.

Quantify that effect.

An upper bound must include an actual reduced predictive model and a proof of its error.

A lower bound must apply to a clearly defined class of stable encoders, not merely show that one particular truncation fails.

The target is a meaningful rate, not an arbitrary existence statement.

## IV. Find out whether the optimal state is spectral

The earlier investigations identified the future covariance signature

\bigl(Q\_{ij}(S_tu_0)\bigr)\_{i,j,t\ge0}\
]

as a canonical sufficient object for the Gaussian fluctuation law.

Investigate whether the optimal finite-accuracy representation is determined by the approximation complexity of this signature.

Compare:

- Truncating the density's Laplacian spectrum.
- Truncating a mobility-weighted spectral representation.
- Compressing the covariance-response trajectories directly.
- Nonlinear profile statistics selected by predictive relevance rather than spatial frequency.

Do not make this a broad algorithm comparison. Use these alternatives to establish a structural theorem about optimal or near-optimal predictive representations.

If Kolmogorov widths, nonlinear widths, metric entropy, observability Gramians, or rate-distortion theory provide the right mathematical framework, use them precisely and check the prior art.

The main objective is to discover the rate at which predictively relevant information becomes compressible.

## V. The microscopic requirement

Once a quantitative bound is established for the limiting fluctuations, transfer it to the microscopic exclusion process under explicitly stated assumptions.

Separate the errors:

[\
\text{total prediction error}\
\le\
\text{finite-size fluctuation error}\
+\
\text{macroscopic compression error}.\
]

Determine when this estimate is uniform over the selected profile class and when microscopic approximation constants prevent uniformity.

If the optimal macroscopic dimension depends on N, identify the relevant joint scaling limits rather than hiding them.

Do not claim a microscopic minimax theorem without proving the transfer.

## VI. The adversarial standard

Actively challenge these possibilities:

- Exact sufficiency is impossible, but useful predictive dimension remains uniformly small.
- A finite number of covariance statistics outperforms substantially more density modes.
- Late-time prediction is much easier than full-path prediction from initialization.
- A fixed spectral gap is insufficient to control prediction complexity without regularity.
- A nonlinear representation defeats the apparent optimality of Fourier truncation.
- An information-theoretic bit budget yields a fundamentally different scaling law from Euclidean state dimension.

Find which of these are actually true.

Aim for the strongest nontrivial theorem and its sharp failure boundaries.

One principal investigator, at most one focused adversarial reviewer. No broad fan-out, no renewed survey, and no restatement of the established exact no-go theorem.

## VII. What constitutes success

The ideal result is a theorem of the form:

[\
\boxed{\
d\_\varepsilon\
\asymp\
F(\varepsilon,T,\text{regularity},\text{mobility})\
}\
]

for a natural class of conservative interacting systems, with both sides proved up to specified constants or logarithmic factors.

Do not assume such a clean law exists.

A sharp separation between different regularity classes, or a theorem proving that no uniform rate exists without additional restrictions, would also be substantial.

Explain what is already known from statistical inverse problems, stochastic realization, hydrodynamic limits, and approximation theory.

Do not claim publication-level novelty without adequate prior-art verification.

## Final mandate

You've established that exact stochastic prediction can have an infinite-dimensional informational obstruction.

**Now establish whether nature nevertheless permits cheap, accurate collective prediction—and precisely how cheap.**

The result should connect microscopic interactions, the geometry of observable covariance, and the finite informational resources required for prediction.

Do not settle for another no-go theorem about exact closure.

Find the quantitative boundary between irreducible complexity and usable macroscopic simplicity.

Prove it.

### Assistant · `d54f3da2-41b2-4472-ae38-c15a5b0b7c82` · 2026-11-14 02:36 PM CT · thoughts

I’m analyzing how many spectral terms are needed to approximate \(q(t)\) uniformly. Positivity and exponential decay suggest truncating frequencies near \(\sqrt{\log(1/\varepsilon)/\tau}\), though ill-conditioning and nonlinear structure could affect the precise dimension.

Estimated approximation complexity

### Assistant · `610835ab-ec5f-4ce1-bfe8-3e8abdb3e144` · 2026-11-14 02:37 PM CT · code

```json
{"prompt":"Continue the existing mathematical research investigation on minimum predictive dimension for nonequilibrium symmetric exclusion. Prove a quantitative finite-resolution compression theorem and robust lower bounds for predictive Gaussian fluctuation laws, carefully separating forecasts from a later time versus full-path forecasts, smooth/Sobolev/analytic classes, continuity and bits-versus-dimension, and transfer results to microscopic SSEP with literature validation. Deliver a rigorous self-contained report, not an incremental restatement.","reason":"This requires extended mathematical proof development, adversarial counterexamples, and verification against research literature."}
```

Also saved as `record/code/t007_0263_610835ab.json`.

### Assistant · `e70ddadb-b20a-4225-9e82-3258dd067bee` · 2026-11-14 02:38 PM CT · thoughts

I’m distinguishing a single terminal forecast from an entire future path. At one fixed horizon, Gaussian predictions may depend on finitely many covariance quantities, while online closure across all horizons could require richer state information.

I’m separating terminal forecasts from whole-interval path laws. For paths, I’m using synchronous coupling and heat-kernel decay to estimate how truncating high Fourier modes affects covariance and Wasserstein-type error.

I’m distinguishing instantaneous covariance from integrated path-law error. High-frequency modes can create sharp initial effects, yet their short-lived contribution may have small total impact, so approximate dimension may remain bounded without strong regularity assumptions.

I’m weighing spectral truncation against time-sampling and focusing on a rigorous error metric. Instantaneous and integrated path errors behave differently, so any claimed dimension rate needs clearly stated assumptions and may not be universally sharp.

I’m recognizing that total variation is too strong: distinct deterministic diffusion coefficients can yield mutually singular continuous-path laws. Weak metrics such as Wasserstein or bounded-Lipschitz are therefore essential for meaningful finite-dimensional approximation.

I’m narrowing the problem to a variance-curve metric, which determines these Gaussian path laws while avoiding total-variation singularity. Time sampling then gives polynomial or logarithmic approximation rates, depending on the forecast delay.

I’m deriving a polylogarithmic upper bound using analytic interpolation on dyadic time intervals, while constructing separated frequency families for an exponential lower bound. The exact rate still depends on the chosen path-law metric and encoder assumptions.

I’m assembling a rigorous framework: variance-curve encoding gives a polylogarithmic upper bound, while separated frequency families yield logarithmic lower bounds. The final rate depends strongly on the forecast interval, metric, and regularity assumptions.

I’m separating initial covariance from future transition noise, then using heat-kernel decay for delayed forecasts. For unrestricted profiles, temporal encodings give polylogarithmic upper bounds, while frequency-separated families provide logarithmic lower bounds.

I’m distinguishing exact path metrics from weaker covariance-based metrics. Total variation can make finite-dimensional compression impossible, while uniform covariance approximation admits polylogarithmic encodings and logarithmic lower bounds for rough profile classes.

I’m distinguishing total variation from weaker covariance-curve metrics: path laws can be mutually singular, making finite-dimensional compression impossible, while weaker metrics permit meaningful logarithmic or square-root-logarithmic rates.

I’m organizing the result around total-variation impossibility, weak covariance metrics, and forecast delay. Full-path prediction appears logarithmic up to a logarithmic factor, while positive delay yields a matching square-root-logarithmic dimension rate.

I’m consolidating the argument: delayed forecasts need \(\Theta(\sqrt{\log(1/\varepsilon)})\) dimensions, while full-path prediction lies between logarithmic and squared-logarithmic complexity. Finite-system errors add an \(N^{-1/2}\) term under suitable regularity.

Established framework and summarized predictive approximation rates

### Assistant · `dbdb673a-39dd-4e9b-a5d1-e577c7eabf71` · 2026-11-14 02:45 PM CT · text

_[empty]_

### Tool · `15e60521-4c15-4288-b518-d8a6cc6fcb59` · 2026-11-14 02:45 PM CT

The output of this plugin was redacted.

### Tool · `59fe5503-1022-43e9-a252-a39553d3f344` · 2026-11-14 02:45 PM CT

The output of this plugin was redacted.

### Assistant · `e8c9e8bf-dd1c-43d6-ace1-3dd39d8f1987` · 2026-11-14 02:46 PM CT · thoughts

I’m consolidating the argument around covariance encoding, smoothing, lower bounds, delayed prediction, finite precision, and microscopic transfer. The main pattern is logarithmic full-path complexity versus square-root-log delayed complexity.

Refined approximation rates

### Assistant · `41e259c0-b5e9-42ee-87e5-24748690798d` · 2026-11-14 02:46 PM CT · thoughts

Searched 10 websites

### Assistant · `7b40eb4d-5bef-4eb8-a0ec-8dcc75b1e002` · 2026-11-14 02:46 PM CT · code

```unknown
import numpy as np
a=1-np.exp(-1)
for R in [5,10,20,100]:
 for M in [3,6,10]:
  ks=np.array([float(R**(j+1)) for j in range(M)])
  lam=2*ks**2
  B=np.zeros((M,M))
  for i in range(M):
   ti=1/lam[i]
   for j in range(M):
    B[i,j]=lam[i]*(np.exp(-2*ti)-np.exp(-lam[j]*ti))/(lam[j]-2)
  Tr=np.tril(np.ones((M,M)),-1)+np.eye(M)*a
  E=np.linalg.norm(B-Tr,np.inf)
  try: invnorm=np.linalg.norm(np.linalg.inv(B),np.inf)
  except: invnorm=np.nan
  print('R M E inverse',R,M,E,invnorm)

```

Also saved as `record/code/t007_0274_7b40eb4d.unknown`.

### Tool · `c886ec31-9da9-4284-8ddb-061222c3d7ec` · 2026-11-14 02:46 PM CT

{"content_type": "execution_output", "text": "Code execution state reset.\nIMPORTANT: The Python code did not successfully execute.\nDo not assume that any outputs (files, variables, or side effects, etc...) were created.\nYou should retry execution if needed, but do so without telling the user that the previous session or environment was reset."}

Also saved as `record/tool_outputs/t007_0275_c886ec31.txt`.

### Assistant · `d7b80726-fb02-429f-8302-e0c8100d62b6` · 2026-11-14 02:46 PM CT · thoughts

Used python tool

### Assistant · `7c5c076c-a68c-4ecc-912f-731e7edecb64` · 2026-11-14 02:46 PM CT · code

```unknown
bash -lc python - <<'PY'
import numpy as np
for R in [5,10,20,100]:
 for M in [3,6,10]:
  ks=np.array([float(R**(j+1)) for j in range(M)]);lam=2*ks**2
  B=np.zeros((M,M))
  for i in range(M):
   ti=1/lam[i]
   for j in range(M): B[i,j]=lam[i]*(np.exp(-2*ti)-np.exp(-lam[j]*ti))/(lam[j]-2)
  Tr=np.tril(np.ones((M,M)),-1)+np.eye(M)*(1-np.exp(-1))
  print(R,M,np.linalg.norm(B-Tr,np.inf),np.linalg.norm(np.linalg.inv(B),np.inf))
PY
```

Also saved as `record/code/t007_0278_7c5c076c.unknown`.

### Tool · `1a7d92ee-6c2f-431e-a9bb-937e40ab451f` · 2026-11-14 02:46 PM CT

The output of this plugin was redacted.

### Assistant · `afebfffa-7665-490c-82b4-79acc436aea7` · 2026-11-14 02:47 PM CT · thoughts

I’m consolidating the argument: delayed forecasts achieve and require roughly \(\sqrt{\log(1/\varepsilon)}\) dimensions, while full-path prediction needs logarithmic dimension up to logarithmic factors. Finite-system errors add separately.

Assessed representation rates

### Assistant · `494073c2-68d8-4d67-8192-079d133b2f49` · 2026-11-14 02:48 PM CT · thoughts

Evaluated matrix approximation stability

### Assistant · `ae410b9a-0a0d-476e-a7ba-e713bda69e7a` · 2026-11-14 02:48 PM CT · text

_[empty]_

### Tool · `1bf6b1a6-ad7c-4e71-8033-bda07c820948` · 2026-11-14 02:48 PM CT

The output of this plugin was redacted.

### Tool · `4eba31ca-b146-40b4-9f92-b351ad7bc013` · 2026-11-14 02:48 PM CT

The output of this plugin was redacted.

### Assistant · `ae15d56e-cd99-437b-bdf7-a8844cea3a67` · 2026-11-14 02:48 PM CT · thoughts

I’m establishing matching bounds: delayed prediction benefits from diffusion, giving error roughly \(e^{-cd^2}\) and dimension \(\Theta(\sqrt{\log(1/\varepsilon)})\). Full-history prediction is harder, with polylogarithmic upper bounds and logarithmic lower bounds.

I’m distinguishing covariance-trajectory approximation from full path-law approximation. Covariance errors can decay rapidly with finite encodings, but differing deterministic quadratic variation makes distinct diffusion path laws singular, preventing small total-variation error.

I’m distinguishing immediate from delayed forecasting. Diffusive smoothing gives delayed complexity scaling like \(\sqrt{\log(1/\varepsilon)}\), while forecasting from time zero needs roughly \(\log^2(1/\varepsilon)\); total-variation approximation remains impossible finitely.

I’m distinguishing delayed and full-horizon encoding. Delayed Gaussian smoothing gives matching \(\Theta(\sqrt{\log(1/\varepsilon)})\) dimension, while the full horizon is harder near zero and may show larger, regularity-dependent rates.

I’m consolidating the analysis: delayed prediction has sharp square-root logarithmic dimension growth, while full-history encoding ranges from logarithmic to log-squared. Total-variation path prediction remains impossible at fixed finite dimension.

Refined encoding, approximation, lower, and complexity bounds

### Assistant · `75dfbf75-3ef9-4072-8e02-3d0573dc17d6` · 2026-11-14 02:53 PM CT · thoughts

Searched 7 websites

### Assistant · `c590a4bd-f5e2-4208-92a0-fdaf57c5690d` · 2026-11-14 02:53 PM CT · reasoning_recap

Worked for 16m

### Assistant · `a22b05fb-b016-44ed-8138-928fa5b4f03c` · 2026-11-14 02:46 PM CT · text

# Minimum Predictive Dimension — Investigation VII
## How much information does accurate stochastic prediction require?

The strongest finding is that **minimum predictive dimension is not a single number**. It changes fundamentally with the prediction task, the observation time, and the metric used to compare probability laws.

For nonequilibrium symmetric exclusion, three different answers can be proved:

- **One fixed future time:** A finite number of covariance statistics gives exact prediction of the limiting Gaussian transition law, regardless of how many microscopic density modes are unresolved.
- **An entire future trajectory, measured by a weak Gaussian-law metric:** The required dimension grows only logarithmically or polylogarithmically as accuracy improves. Exact sufficiency requires infinitely many coordinates, but accurate prediction can be remarkably inexpensive.
- **An entire continuously observed trajectory, measured in total variation:** No finite-dimensional continuous representation achieves uniformly small error. Arbitrarily small differences in noise intensity remain perfectly distinguishable through quadratic variation.

The last distinction is essential. Two stochastic processes can be extremely close for ordinary forecasting purposes while their continuous-path probability measures are mutually singular.

The principal quantitative result is particularly sharp for forecasting **after a positive waiting time**:

\[
\boxed{
d_\varepsilon(\tau,T)
\asymp
\sqrt{\log(1/\varepsilon)}
\qquad
(\tau>0,\ T>0).
}
\]

This holds for a fixed finite set of generator-selected Fourier modes of the limiting SSEP fluctuation process, under the continuous-encoder criterion defined below. It remains valid over bounded-profile classes, bounded Sobolev balls, and bounded analytic-profile classes, with constants depending on the class and the waiting time.

For prediction beginning at time zero, I obtain the near-matching bounds

\[
\boxed{
c\log(1/\varepsilon)
\ \lesssim\
d_\varepsilon(0,T)
\ \lesssim\
C[\log(1/\varepsilon)]^2
}
\]

over the unrestricted smooth density profiles bounded uniformly away from zero and one. The upper construction does not require a uniform derivative bound.

These are claims about the limiting stochastic prediction problem. The microscopic SSEP transfer has additional regularity-dependent error terms and is addressed separately below.

---

## 1. Define the prediction problem precisely

Let the conserved hydrodynamic density evolve on the circle:

\[
u_t=e^{t\Delta}u_0,
\qquad
\int_{\mathbb T}u_0=\rho.
\]

Assume

\[
\delta\le u_0(x)\le1-\delta
\]

for some fixed \(0<\delta<1/2\), and initially take \(\rho=1/2\).

Select a fixed number \(J\) of nonconstant low Fourier frequency levels, using the microscopic generator's eigenvectors.

Their limiting fluctuation vector satisfies

\[
dX_t=-\Lambda X_t\,dt+B_{u_0}(t)\,dW_t,
\]

where \(\Lambda\) is diagonal and

\[
B_{u_0}(t)B_{u_0}(t)^\top=Q_{u_0}(t),
\]

with

\[
\boxed{
Q_{ij}(t)
=
2\int_{\mathbb T}
u_t(x)(1-u_t(x))
\phi_i'(x)\phi_j'(x)\,dx.
}
\tag{1}
\]

Let \(r=J(2J+1)\), the number of independent entries in a symmetric covariance matrix for \(2J\) real observed modes.

For a forecast initiated at time \(\tau\), the conditional future transition law, given \(X_\tau=x\), is Gaussian:

\[
X_t\mid X_\tau=x
\sim
\mathcal N\left(
e^{-\Lambda(t-\tau)}x,\,
C^\tau_{u_0}(t)
\right),
\]

where

\[
\boxed{
C^\tau_{u_0}(t)
=
\int_\tau^t
e^{-\Lambda(t-s)}
Q_{u_0}(s)
e^{-\Lambda(t-s)}\,ds.
}
\tag{2}
\]

The noise covariance depends on the unresolved hydrodynamic profile, but not on the realized value \(x\).

### The predictive metric

For this fixed Gaussian class, define

\[
\boxed{
D_{\tau,T}(u,v)=
\sup_{t\in[\tau,\tau+T]}
\left\|
C^\tau_u(t)-C^\tau_v(t)
\right\|_F.
}
\tag{3}
\]

This is a metric on the distinct conditional Gaussian transition-law families, with profiles producing identical laws identified.

It is also a meaningful metric on the complete Gaussian path laws in this setting. For \(s\le t\),

\[
\operatorname{Cov}(X_s,X_t\mid X_\tau)
=
C^\tau_u(s)e^{-\Lambda(t-s)}.
\]

Consequently, all finite-time Gaussian distributions are determined by the trajectory of covariance matrices in (2).

Uniform convergence in (3), together with the uniform diffusion bounds here, implies weak convergence of the corresponding continuous-path Gaussian laws.

This metric is deliberately weaker than total variation on path space.

### Stable predictive dimension

For an admissible profile class \(\mathcal U\), define

\[
\boxed{
d_\varepsilon(\tau,T;\mathcal U)
=
\min\left\{
d:
\begin{array}{l}
P:\mathcal U\to\mathbb R^d\text{ is continuous},\\
\widehat C:P(\mathcal U)\to C([\tau,\tau+T])^{r},\\
\displaystyle\sup_{u\in\mathcal U}
\|\widehat C(P(u))-C^\tau_u\|_\infty
\le\varepsilon
\end{array}
\right\}.
}
\tag{4}
\]

The decoder must produce valid Gaussian transition covariances. The constructions below satisfy that requirement.

The encoder may depend on \(\varepsilon,\tau,T\), and the declared regularity class.

It may use nonlinear profile statistics, including future covariance-response measurements computed from the known hydrodynamic generator.

The continuity requirement prevents an exact infinite-dimensional encoding hidden in a discontinuous numerical code. It does not impose a uniform Lipschitz constant; quantitative precision and stability are considered separately in the bit-budget analysis.

The current observed fluctuation value \(X_\tau\) is supplied to the predictor. Its current probability law may also be supplied separately. Since the transition covariance does not depend on that law, the principal definition measures only the **additional deterministic information about the hydrodynamic profile needed for future stochastic prediction**.

This removes the ambiguity that affected earlier claims about minimum sufficient information.

---

## 2. The first surprise: a single terminal forecast is already finite-dimensional

Suppose only the law of \(X_{\tau+T}\) conditional on \(X_\tau=x\) is required.

Then the entire influence of the unknown profile is summarized by the one matrix

\[
C^\tau_{u_0}(\tau+T).
\]

It has at most \(r\) independent real entries.

Define the encoder

\[
P_T(u_0)=C^\tau_{u_0}(\tau+T).
\]

It is continuous in the profile, and the decoder is exact.

Therefore

\[
\boxed{
d_0^{\mathrm{terminal}}\le r.
}
\tag{5}
\]

For one real observed mode,

\[
\boxed{d_0^{\mathrm{terminal}}\le1.}
\]

This is exact, not approximate.

The hidden profile may be infinite-dimensional, and the mobility may be nonlinear. Nevertheless, one scalar conditional variance suffices for one fixed-horizon Gaussian forecast.

The previous infinite-dimensional no-go theorem concerned a **whole family of future transition laws**, not one preselected terminal time.

Thus:

**A claim of infinite-dimensional minimum predictive state is false unless the prediction task requires multiple future horizons, a complete future trajectory, or a dynamically reusable state.**

The covariance at a chosen terminal time is a task-specific encoding; it is not an autonomous state that can be updated without additional hidden information.

## 3. The strongest quantitative theorem: delayed forecasting

Let \(\mathcal U_\delta\) be the smooth half-filled profiles satisfying

\[
\delta\le u_0\le1-\delta,
\qquad
\int_{\mathbb T}u_0=\frac12.
\]

Also consider the restricted classes

\[
\mathcal U_{s,R}
=
\{u\in\mathcal U_\delta:\|u-\tfrac12\|_{H^s}\le R\}
\]

and

\[
\mathcal U_{a,R}^{\mathrm{an}}
=
\left\{
u\in\mathcal U_\delta:
\sum_{n\in\mathbb Z}e^{2a|n|}
|\widehat{u-\tfrac12}(n)|^2\le R^2
\right\}.
\]

Assume each class has positive radius and contains an open family of nonconstant profiles.

### Theorem 1 — Sharp delayed predictive dimension

For every fixed \(J\ge1\), \(\tau>0\), and \(T>0\), there are positive constants \(c,C,\varepsilon_0\), depending on the class, \(J,\tau,T\), such that

\[
\boxed{
c\sqrt{\log(1/\varepsilon)}
\le
d_\varepsilon(\tau,T;\mathcal U)
\le
C\sqrt{\log(1/\varepsilon)}
}
\tag{6}
\]

for \(0<\varepsilon<\varepsilon_0\).

This applies to all three classes above.

Equivalently, if \(E_d\) denotes the smallest achievable worst-case covariance-trajectory error using \(d\) continuous profile coordinates, then

\[
\boxed{
e^{-C(d+1)^2}
\ \lesssim\
E_d(\tau,T)
\ \lesssim\
e^{-c(d+1)^2}.
}
\tag{7}
\]

The statement is asymptotic in \(d\). Small dimensions may have different behavior.

The upper bound uses ordinary Laplacian spectral coordinates. The lower bound applies to **every continuous nonlinear encoder**, including mobility statistics, covariance-response statistics, and nonlinear combinations of the density modes.

Thus Fourier truncation is order-optimal for delayed stochastic forecasting, although it need not have the best constants.

### Proof of the upper bound

Write

\[
h=u_0-\frac12
=
\sum_{n\ne0}h_ne^{inx}.
\]

Because

\[
\chi\left(\frac12+h_t\right)
=
\frac14-h_t^2,
\]

and products \(\phi_i'\phi_j'\) have Fourier support within \(|\ell|\le2J\), every nonlinear covariance contribution comes from pairs of density frequencies satisfying

\[
n+m=\ell,\qquad |\ell|\le2J.
\]

Retain the coefficients \(|n|\le K\) and construct the covariance approximation

\[
\widehat Q_{ij,K}(t)
=
2\int_{\mathbb T}
\left[\frac14-(\Pi_K e^{t\Delta}h)^2\right]
\phi_i'\phi_j'\,dx,
\]

where \(\Pi_K\) is the Fourier projection.

For every omitted pair, at least one of \(|n|,|m|\) exceeds \(K\), and the other must exceed \(K-2J\).

Therefore its heat-decay factor satisfies

\[
e^{-(n^2+m^2)t}
\le
e^{-[K^2+(K-2J)^2]t}.
\]

Cauchy–Schwarz gives, for \(K>2J\),

\[
\boxed{
\|Q_u(t)-\widehat Q_K(t)\|_F
\le
C_JR_s^2(K-2J)^{-2s}
e^{-[K^2+(K-2J)^2]t}
}
\tag{8}
\]

on an \(H^s\) ball. Set \(s=0\) and use the uniform \(L^2\) bound for \(\mathcal U_\delta\).

The approximation \(\widehat Q_K\) need not be positive semidefinite because a sharp Fourier truncation need not preserve positivity of the density.

This is repaired without increasing the covariance error: replace \(\widehat Q_K(t)\) by its orthogonal projection onto the cone of positive semidefinite matrices. Since the exact \(Q_u(t)\) belongs to that cone, the projection is nonexpansive in Frobenius norm.

Integrating the resulting error through the linear fluctuation evolution gives

\[
\boxed{
D_{\tau,T}(u,\widehat u_K)
\le
C_JR_s^2
(K-2J)^{-2s}
\frac{
e^{-[K^2+(K-2J)^2]\tau}
}{
K^2+(K-2J)^2
}.
}
\tag{9}
\]

Here \(\widehat u_K\) denotes the finite-coordinate predictor, not necessarily a physical density profile.

The encoder consists of the real and imaginary parts of the density Fourier coefficients through frequency \(K\), so its dimension is at most \(2K\).

Choose

\[
K=2J+
\left\lceil
C_{\tau,J}\sqrt{\log(C/\varepsilon)}
\right\rceil.
\]

Then the error is at most \(\varepsilon\).

This establishes

\[
\boxed{
d_\varepsilon(\tau,T)
\le
C\sqrt{\log(1/\varepsilon)}.
}
\]

For analytic profiles, the Fourier coefficients have additional exponential suppression, but the diffusive factor \(e^{-2K^2\tau}\) dominates the asymptotic accuracy scale. Analyticity improves constants and moderate-accuracy performance; it does not change the leading \(\sqrt{\log(1/\varepsilon)}\) order when \(\tau\) is fixed and positive.

### Proof of the lower bound

The key step is to construct many distinguishable future covariance trajectories while allowing an arbitrary nonlinear encoder.

Fix a prospective encoder dimension \(d\), and let \(r\) be the number of independent entries in the supplied current Gaussian covariance matrix.

Set

\[
M=d+r+2.
\]

Choose an integer \(L>2J\), and use the high-frequency band

\[
k_j=L(M+j),
\qquad j=1,\ldots,M.
\]

Consider profiles

\[
\boxed{
u_0^{\mathbf b}(x)
=
\frac12+
\sum_{j=1}^M\sqrt{b_j}\cos(k_jx),
}
\tag{10}
\]

with the weights \(b_j\) close to a common small positive value and constrained by

\[
\sum_j b_j=\text{constant}.
\]

For sufficiently small weights, all these profiles lie in \(\mathcal U_\delta\).

To place the construction in a bounded \(H^s\) ball, scale the common weight as

\[
b_j^{(0)}
=
\frac{\beta}{
M^2(1+k_M^2)^s
}.
\]

For an analytic ball, use

\[
b_j^{(0)}
=
\frac{\beta e^{-2ak_M}}{M^2}.
\]

Here \(\beta>0\) is a sufficiently small fixed constant.

The selected low-density projections are identical. Their initial Gaussian fluctuation covariance matrices are also identical because all high frequencies and their pairwise differences exceed \(2J\), and \(\sum b_j\) is fixed.

The first sine-mode noise is

\[
q_{\mathbf b}(t)
=
\frac12-\sum_{j=1}^M b_je^{-2k_j^2t}.
\]

Its conditional variance after \(\tau\) is

\[
C^\tau_{\mathbf b}(t)
=
\frac{1-e^{-2(t-\tau)}}4
-
\sum_j b_j
\int_\tau^t
e^{-2(t-s)}e^{-2k_j^2s}\,ds.
\tag{11}
\]

We must prove that the \(M\) weights remain quantitatively identifiable from this future variance trajectory.

Choose a short time spacing

\[
h=\frac{\gamma}{L^2M^2}
\]

with fixed \(\gamma>0\), and sample at

\[
t_i=\tau+ih,\qquad i=0,\ldots,M.
\]

For large \(M\), these times all lie within \([\tau,\tau+T]\).

Set \(\lambda_j=2k_j^2\). Taking the filtered variance differences

\[
C^\tau(t_{i+1})-e^{-2h}C^\tau(t_i)
\]

removes the contribution from accumulated variance before \(t_i\).

For the component associated with weight \(b_j\), the remaining coefficient is

\[
\boxed{
e^{-\lambda_j\tau}
\frac{e^{-2h}-e^{-\lambda_jh}}{\lambda_j-2}
\left(e^{-\lambda_jh}\right)^i.
}
\tag{12}
\]

The resulting observation matrix is a Vandermonde matrix, multiplied by positive diagonal factors.

Its nodes

\[
z_j=e^{-\lambda_jh}
\]

lie in a fixed subinterval of \((0,1)\) and satisfy

\[
|z_i-z_j|\ge c\frac{|i-j|}{M}.
\]

The Vandermonde determinant therefore obeys

\[
|\det V|
=
\prod_{i<j}|z_j-z_i|
\ge e^{-CM^2}.
\]

Using \(\|V\|_2\le M\) gives

\[
\sigma_{\min}(V)\ge e^{-C'M^2}.
\]

The other diagonal factors are bounded below by

\[
cM^{-2}e^{-C\tau M^2}.
\]

Consequently, the map from the \(M\) spectral weights to the sampled conditional-variance trajectory has smallest singular value bounded below by

\[
\boxed{
\sigma_{\min}\ge
M^{-2}e^{-C(1+\tau)M^2}.
}
\tag{13}
\]

Now restrict the weights to a small sphere in the hyperplane \(\sum_jb_j=\text{constant}\).

This sphere has dimension \(M-2=d+r\).

Apply Borsuk–Ulam to the combined continuous map consisting of the candidate \(d\) statistics and the \(r\) independent entries of the observed current Gaussian covariance matrix.

There are antipodal weight vectors \(\mathbf b_+,\mathbf b_-\) for which all that supplied information agrees.

But their weight vectors differ by a fixed positive distance relative to the chosen amplitude scale.

The singular-value bound implies their future variance trajectories differ by at least

\[
\boxed{
D_{\tau,T}(u_+,u_-)
\ge e^{-C''M^2}
}
\tag{14}
\]

for sufficiently large \(M\).

Polynomial Sobolev-amplitude losses, and even the exponential-in-\(M\) losses required by a fixed analytic norm, are absorbed into the \(e^{-CM^2}\) bound.

Any one decoded covariance trajectory must therefore have error at least half that separation for one of the two profiles.

Since \(M=d+r+2\),

\[
\boxed{
E_d(\tau,T)\ge e^{-C(d+r+2)^2}.
}
\]

Inverting the inequality proves

\[
d_\varepsilon(\tau,T)
\ge c\sqrt{\log(1/\varepsilon)}.
\]

This completes the sharp delayed-forecast theorem.

The lower bound is not a statement about the optimality of a particular truncation algorithm. It applies to all continuous nonlinear encoders of the allowed dimension.

---

## 4. Forecasting from time zero: a different compression law

A forecast initiated at \(t=0\) must account for noise generated during the rapid relaxation of arbitrarily high density modes.

This is harder than forecasting after \(\tau>0\).

But it is still much easier than reconstructing the density profile.

### Theorem 2 — Near-sharp full-horizon complexity

For fixed \(J,T,\delta\), the class \(\mathcal U_\delta\), and any fixed finite-order Sobolev ball containing a nontrivial neighborhood of the uniform profile,

\[
\boxed{
c\log(1/\varepsilon)
\le d_\varepsilon(0,T)
\le C[\log(1/\varepsilon)]^2.
}
\tag{15}
\]

The lower bound applies to arbitrary continuous nonlinear encoders.

The upper bound is achieved by encoding samples of the **future covariance response itself**, not the underlying density Fourier coefficients.

No uniform derivative bound on \(u_0\) is required for that upper bound.

### The constructive upper bound: compress the covariance trajectory

For any observed mode pair, write

\[
Q_{ij}(t)
=
2\int
\left[\frac14-(e^{t\Delta}h)^2\right]
\phi_i'\phi_j'\,dx,
\qquad h=u_0-\frac12.
\]

Extend the time variable to \(z\in\mathbb C\) with \(\operatorname{Re}z>0\).

Because the heat semigroup is an \(L^2\) contraction for complex times with nonnegative real part,

\[
\|e^{z\Delta}h\|_2\le\|h\|_2.
\]

Therefore each \(Q_{ij}(z)\) is holomorphic on the right half-plane and satisfies

\[
\boxed{
|Q_{ij}(z)|\le B_J
\qquad(\operatorname{Re}z>0),
}
\tag{16}
\]

where \(B_J\) is independent of the initial profile.

This uniform analyticity has an important computational consequence.

Choose an initial time cutoff

\[
t_0\asymp\frac{\varepsilon}{B_J}.
\]

On the initial interval \([0,t_0]\), approximate the noise covariance by its value at \(t_0\). The accumulated covariance error is at most \(O(B_Jt_0)=O(\varepsilon)\).

Partition the remaining interval geometrically:

\[
[t_0,2t_0],\quad[2t_0,4t_0],\quad\ldots
\]

until \(T\).

There are

\[
m=O(\log(B_JT/\varepsilon))
\]

such intervals.

On each \([a,2a]\), the covariance response is analytic in a Bernstein ellipse of a fixed shape contained in the right half-plane.

Chebyshev interpolation of degree \(p\) therefore has error

\[
\|Q-Q_p\|_\infty\le C B_J2^{-p}.
\]

Choose

\[
p=O(\log(B_JT/\varepsilon)).
\]

The encoder stores the \(r\) independent covariance entries at the Chebyshev nodes on every interval.

The dimension is

\[
d=r\,m(p+1),
\]

so

\[
\boxed{
d=O_J([\log(1/\varepsilon)]^2).
}
\tag{17}
\]

To ensure that the reconstructed covariance defines a valid stochastic diffusion, project each interpolated symmetric matrix onto the positive-semidefinite cone. That projection is nonexpansive in Frobenius norm.

Integrating the reconstructed covariance gives a valid conditional Gaussian transition process.

Its accumulated covariance error is at most \(\varepsilon\) after choosing the constants in \(t_0\) and \(p\).

This supplies the actual encoder, decoder, and prediction-error proof.

The state coordinates are dynamically generated covariance-response measurements. They are nonlinear statistics of the initial density.

This is not arbitrary finite-resolution rounding.

### Why this matters

For unrestricted smooth profiles, Fourier coefficients above an arbitrarily high frequency can influence the initial noise intensity.

A density-spectral truncation therefore needs many coordinates to reproduce the noise accurately at \(t=0\).

But the observed stochastic process does not depend on instantaneous noise intensity alone. It depends on **integrated noise**.

Very high density frequencies relax rapidly. Their noise contributions have correspondingly short lifetimes.

A nonlinear encoder that compresses the covariance trajectory can exploit this lifetime structure directly.

It can achieve polylogarithmic dimension even when a straightforward Fourier truncation needs a power of \(1/\varepsilon\).

---

## 5. The lower bound: logarithmic complexity cannot be eliminated

The upper bound alone might suggest that a cleverer nonlinear encoding could reduce the required dimension to a constant.

The next result rules that out.

### Proposition — Logarithmic minimax lower bound

For the bounded smooth-profile class, and for every fixed finite-order Sobolev ball with positive radius,

\[
\boxed{
E_d(0,T)\ge
c(d+2)^{-5/2}e^{-C_s(d+2)}.
}
\tag{18}
\]

Consequently,

\[
\boxed{
d_\varepsilon(0,T)
\ge
c_s\log(1/\varepsilon)
-
O_s(\log\log(1/\varepsilon)).
}
\tag{19}
\]

### Proof

Set

\[
M=d+2
\]

and choose widely separated frequencies

\[
k_j=R^j,\qquad j=1,\ldots,M,
\]

where \(R\) is a sufficiently large fixed integer, also chosen so that \(k_1>2J\) and \(1/(2k_1^2)\le T\).

Use the same fixed-sum spectral-weight family

\[
u_0^{\mathbf b}
=
\frac12+\sum_j\sqrt{b_j}\cos(k_jx).
\]

For the bounded-profile class, choose common central weights of order \(M^{-2}\). For an \(H^s\) ball, scale them by \(k_M^{-2s}\).

The full initial Gaussian law of every retained low mode is constant throughout the weight family.

Borsuk–Ulam again forces two antipodal weight vectors \(\mathbf b_\pm\) with identical encoded state.

Their first sine-mode variance difference is

\[
\Delta V(t)
=
-\sum_j(b_{+,j}-b_{-,j})H_{k_j}(t),
\]

where

\[
H_k(t)=
\frac{e^{-2t}-e^{-2k^2t}}{2(k^2-1)}.
\]

Sample this difference at

\[
t_i=\frac1{2k_i^2}.
\]

Let \(\lambda_i=2k_i^2\), and form the matrix

\[
B_{ij}=\lambda_iH_{k_j}(1/\lambda_i).
\]

It has the integral representation

\[
B_{ij}
=
\int_0^1
e^{-2(1-z)/\lambda_i}
e^{-(\lambda_j/\lambda_i)z}\,dz.
\]

Because the frequencies grow geometrically, this matrix is uniformly close to the lower-triangular matrix with diagonal entries

\[
a=1-e^{-1}
\]

and entries equal to one strictly below the diagonal.

The latter matrix has an inverse uniformly bounded in the \(\ell^\infty\) operator norm. To see this, solve

\[
y_i=av_i+\sum_{j<i}v_j.
\]

Writing \(S_i=\sum_{j\le i}v_j\),

\[
S_i=\frac{y_i}{a}
-\frac{1-a}{a}S_{i-1}.
\]

Since

\[
\frac{1-a}{a}=\frac1{e-1}<1,
\]

the recurrence is uniformly stable.

For sufficiently large fixed \(R\), the perturbation does not destroy invertibility. Hence

\[
\|Bv\|_\infty\ge c\|v\|_\infty.
\]

A unit vector \(v\in\mathbb R^M\) satisfies \(\|v\|_\infty\ge M^{-1/2}\), and

\[
\lambda_M=2R^{2M}.
\]

The opposite points supplied by Borsuk–Ulam therefore have variance-trajectory separation at least

\[
c\,M^{-5/2}R^{-2(s+1)M}.
\]

This is (18), after absorbing constants into \(C_s\).

Thus every continuous \(d\)-coordinate encoder loses at least exponentially small, but nonzero, predictive information.

Combining the two directions gives

\[
\boxed{
\log(1/\varepsilon)
\ \lesssim\
d_\varepsilon(0,T)
\ \lesssim\
[\log(1/\varepsilon)]^2.
}
\]

This is near-matching up to one logarithmic factor.

**The gap remains unresolved.** The proof does not establish whether the true optimum is logarithmic, log-squared, or an intermediate rate.

---

## 6. Comparing regularity classes and compression methods

The following table summarizes the proved asymptotic bounds. Constants depend on the fixed profile class, observation modes, and horizon.

| Initial profile class | Full path from \(0\) | Conditional future after fixed \(\tau>0\) |
|---|---|---|
| Smooth, uniformly bounded; no uniform derivative bound | Between \(\log(1/\varepsilon)\) and \(\log^2(1/\varepsilon)\) | \(\Theta(\sqrt{\log(1/\varepsilon)})\) |
| Bounded \(H^s\) ball, finite \(s\ge0\) | Between \(\log(1/\varepsilon)\) and \(\log^2(1/\varepsilon)\) | \(\Theta(\sqrt{\log(1/\varepsilon)})\) |
| Bounded analytic spectral class | Between \(\sqrt{\log(1/\varepsilon)}\) and \(\log(1/\varepsilon)\) | \(\Theta(\sqrt{\log(1/\varepsilon)})\) |

The analytic full-path lower bound follows by applying the band-limited Vandermonde construction of the delayed theorem with \(\tau=0\). The analytic amplitude restriction contributes an \(e^{-CM}\) factor, which is absorbed into the resulting \(e^{-CM^2}\) separation.

### Direct Fourier truncation

For a bounded \(H^s\) ball, the spectral argument also gives, from time zero,

\[
\boxed{
E_K^{\mathrm{Fourier}}(0,T)
\le
C_{J,s}R^2K^{-(2s+2)}.
}
\tag{20}
\]

The extra two powers arise because the unresolved high-frequency mobility contribution is integrated over its short diffusive lifetime.

For an analytic ball,

\[
\boxed{
E_K^{\mathrm{Fourier}}(0,T)
\le
CR^2K^{-2}e^{-2a(K-2J)}.
}
\tag{21}
\]

These imply

\[
d_\varepsilon^{\mathrm{Fourier}}
=
O(\varepsilon^{-1/(2s+2)})
\]

for finite Sobolev regularity, and

\[
d_\varepsilon^{\mathrm{Fourier}}
=
O(\log(1/\varepsilon))
\]

for analytic profiles.

The Sobolev Fourier bound is generally inferior to direct covariance-response compression at sufficiently high accuracy.

The analytic Fourier bound is stronger than the general log-squared covariance-sampling bound.

### What this proves about optimal observables

A density-spectral representation is not universally optimal.

For a forecast beginning at initialization, direct nonlinear measurements of the future covariance response can be substantially more efficient than retaining density Fourier coordinates.

But after any fixed positive waiting time, spectral truncation achieves the optimal dimension order even against arbitrary nonlinear continuous representations.

Thus the earlier question, *“Is the optimal predictive state spectral?”*, has a nonuniform answer:

**At positive waiting times, spectral coordinates are asymptotically dimension-optimal. At initialization, nonlinear covariance-response coordinates can achieve better compression, and the exact optimal rate remains open.**

The waiting time changes the topology of the prediction problem through parabolic smoothing.

---

## 7. A sharp counterexample to using total variation as the accuracy metric

The previous theorems use a weak Gaussian-law metric.

That choice is not innocuous. A different, mathematically legitimate metric gives a completely different answer.

### Theorem 3 — Infinite predictive dimension at every small total-variation tolerance

Let \(\mathbb P_u^{\tau,T}\) denote the conditional law of the complete continuous fluctuation path

\[
(X_t)_{t\in[\tau,\tau+T]}
\]

for a fixed current state \(X_\tau=x\).

Measure prediction error using total variation on continuous-path space.

Then, for every fixed finite \(d\),

\[
\boxed{
\inf_{P,\widehat{\mathbb P}}
\sup_{u\in\mathcal U}
\left\|
\mathbb P_u^{\tau,T}
-
\widehat{\mathbb P}_{P(u)}
\right\|_{\mathrm{TV}}
\ge\frac12.
}
\tag{22}
\]

Here \(P:\mathcal U\to\mathbb R^d\) is continuous, and the infimum ranges over all decoders into path probability laws.

Consequently,

\[
\boxed{
d_\varepsilon^{\mathrm{TV}}=\infty
\qquad(0<\varepsilon<1/2).
}
\tag{23}
\]

This remains true after any fixed positive waiting time.

### Proof

For a continuous diffusion,

\[
[X_i,X_j]_t
=
\int_\tau^t Q_{ij}(s)\,ds
\]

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

\[
\boxed{
\text{Weak prediction error}\to0
\quad\not\Rightarrow\quad
\text{total-variation path error}\to0.
}
\]

Under weak covariance-based prediction, a few coordinates can be highly effective.

Under continuous-path total variation, no finite number suffices at any error below \(1/2\).

This is not a contradiction. The two metrics describe different observational capabilities.

At finite microscopic \(N\), the situation is different again. Since the inhomogeneous Bernoulli initial laws assign positive probability to every configuration, any two such initial laws are mutually absolutely continuous. Evolving them under the same finite-state exclusion process preserves equivalence of their finite-time microscopic path laws and of their observed-path pushforwards.

Thus the limiting singularity must not be transferred backward into a claim that finite-\(N\) observed path laws are mutually singular.

This is another reason quantitative Gaussian weak convergence does not automatically give quantitative total-variation convergence.

---

## 8. Dimension versus bits: the operational cost of precision

A \(d\)-dimensional real vector is not a \(d\)-bit state.

Without a finite precision requirement, one real coordinate can contain arbitrarily many bits.

Define a separate quantity

\[
B_\varepsilon
=
\left\lceil
\log_2
N_\varepsilon(\mathfrak S(\mathcal U),D)
\right\rceil,
\]

where \(N_\varepsilon\) is the smallest number of predictive covariance trajectories needed to cover the admissible covariance-signature set within error \(\varepsilon\).

This is the number of bits needed to identify a prediction to the specified resolution, up to the chosen coding convention.

It is an operational covering-number quantity, not Shannon entropy of the microscopic configuration. A finite-resolution encoder is necessarily discontinuous at quantization boundaries; it is evaluated for error stability at the selected resolution rather than exact continuity.

### Proven bounds

For the bounded smooth-profile class, the preceding constructions imply:

| Forecasting task | Continuous state dimension | Bit budget |
|---|---|---|
| One real mode, one terminal time | Exactly 1 additional scalar in the nonconstant case | \(\Theta(\log(1/\varepsilon))\) |
| Full path from \(0\) | Between \(\log\) and \(\log^2\) | Between \(\Omega(\log)\) and \(O(\log^3)\) |
| Future path after fixed \(\tau>0\) | \(\Theta(\sqrt{\log})\) | Between \(\Omega(\sqrt{\log})\) and \(O((\log)^{3/2})\) |

Here every logarithm in the table has argument \(1/\varepsilon\).

### Upper bit bounds

For delayed spectral prediction, retain

\[
K=O(\sqrt{\log(1/\varepsilon)})
\]

Fourier modes.

Each coefficient lies in a uniformly bounded interval.

Quantizing each coefficient sufficiently accurately, with resolution of order \(\varepsilon/\sqrt K\) up to class-dependent constants, keeps the covariance-prediction error within the required tolerance.

This requires

\[
\boxed{
B_\varepsilon
=
O\!\left(K\log(K/\varepsilon)\right)
=
O((\log(1/\varepsilon))^{3/2}).
}
\tag{24}
\]

For time-zero covariance-response sampling, there are \(O(\log^2(1/\varepsilon))\) bounded sample coordinates. Accounting for the logarithmic interpolation amplification, each can be stored with \(O(\log(1/\varepsilon))\) bits.

Thus

\[
\boxed{
B_\varepsilon=O((\log(1/\varepsilon))^3).
}
\tag{25}
\]

### Lower bit bounds

The adversarial spectral-weight families can also be used as packing constructions.

Choose many positive weight vectors with entries differing by small signed perturbations while preserving their sum.

Balanced binary sign vectors provide exponentially many choices:

\[
\#\{\text{distinguishable weights}\}\ge2^{cM}.
\]

The Vandermonde lower bound shows that their covariance trajectories remain separated by at least \(e^{-CM^2}\) for delayed prediction.

Choosing

\[
M\asymp\sqrt{\log(1/\varepsilon)}
\]

produces an \(\varepsilon\)-packing containing \(2^{cM}\) predictions.

Therefore

\[
\boxed{
B_\varepsilon
\ge c\sqrt{\log(1/\varepsilon)}.
}
\tag{26}
\]

The geometrically separated construction similarly gives

\[
B_\varepsilon\ge c\log(1/\varepsilon)
\]

for full-path prediction from time zero over bounded smooth and finite-order Sobolev classes.

These lower and upper bit bounds do not match. In particular, **optimal state dimension and optimal finite-precision coding rate remain different optimization problems**.

---

## 9. The actual microscopic prediction price

The macroscopic results become relevant to SSEP through the established nonequilibrium fluctuation limit.

For a fixed smooth initial profile \(u_0\), let \(Y_N\) denote the selected microscopic fluctuation modes and \(X\) their Gaussian limit.

For a sufficiently smooth finite-dimensional test \(g\), the quantitative central-limit theorem provides an estimate of the form

\[
\left|
\mathbb E_{\nu_{u_0}^N}g(Y_N(t))
-
\mathbb Eg(X_t)
\right|
\le
C_{u_0,g,J,T}N^{-1/2}.
\tag{27}
\]

The relevant theorem is Gess and Konarovskyi's <Link url="https://arxiv.org/abs/2408.01238" title="A Quantitative Central Limit Theorem for the Simple Symmetric Exclusion Process"/>, assigned to *The Annals of Probability*, volume 54, issue 6, November 2026. <Cite ref="turn725725search1"/>

The authors' October 2026 follow-up establishes quantitative approximations for smooth functionals of complete fluctuation trajectories. This is the relevant path-space foundation, although its regularity and test-function hypotheses must be respected. <Cite ref="turn725725academia46"/>

### The error decomposition

Let \(\widehat X\) be the Gaussian predictive model constructed from a \(d\)-coordinate compressed state.

For a one-time smooth test,

\[
\begin{aligned}
&
\left|
\mathbb E_{\nu_{u_0}^N}g(Y_N(t))
-
\mathbb Eg(\widehat X_t)
\right|\\
&\qquad\le
\underbrace{
\left|
\mathbb E_{\nu_{u_0}^N}g(Y_N(t))
-\mathbb Eg(X_t)
\right|
}_{\text{microscopic fluctuation error}}\\
&\qquad\quad+
\underbrace{
\left|
\mathbb Eg(X_t)-\mathbb Eg(\widehat X_t)
\right|
}_{\text{macroscopic compression error}}.
\end{aligned}
\]

For \(g(x)=\cos x\), Gaussian covariance comparison directly bounds the second term by a constant times the covariance-metric error.

Thus, for fixed sufficiently regular \(u_0\),

\[
\boxed{
\text{prediction error}
\le
C_{u_0,J,T}N^{-1/2}
+
C_J\varepsilon.
}
\tag{28}
\]

For multitime smooth tests, the covariance-trajectory estimate controls the joint Gaussian covariance matrices; a Gaussian interpolation argument then controls expectations of tests with bounded second derivatives.

For genuinely path-dependent tests, the separate path-space fluctuation approximation must be used. I have not derived a general quantitative bound for all bounded-Lipschitz path functionals.

### The nonuniformity problem

The coefficient \(C_{u_0,J,T}\) depends on the regularity assumptions used in the microscopic fluctuation theorem.

Over the class of all smooth profiles with no uniform derivative bounds, there is no established uniform finite-\(N\) constant from that theorem.

The high-frequency adversarial profiles used in the lower bounds become increasingly oscillatory as \(\varepsilon\to0\).

Therefore their microscopic size must grow sufficiently quickly to resolve those oscillations and satisfy the fluctuation approximation.

A joint limit must account for that dependence.

If a high-regularity class supplies a uniform quantitative microscopic bound \(C_RN^{-1/2}\), then a sufficient condition for total prediction error \(O(\varepsilon)\) is

\[
\boxed{
N\gtrsim(C_R/\varepsilon)^2
}
\tag{29}
\]

together with microscopic spatial resolution of every retained frequency.

For the delayed spectral encoder this also requires

\[
N\gg\sqrt{\log(1/\varepsilon)}.
\]

Without a uniform fluctuation estimate for the chosen profile class, (29) is only a conditional sufficient scaling, not a proved uniform microscopic minimax theorem.

### If the initial profile is not known

The preceding compression results assume the initial hydrodynamic profile, or its predictive statistics, are available through the preparation protocol.

If instead only one microscopic configuration is observed, those statistics must be estimated.

For example, the empirical Fourier estimator

\[
\widehat h_n
=
\frac1N\sum_{j=0}^{N-1}
\left(\eta_j(0)-\frac12\right)e^{-inx_j}
\]

has, under the product initial ensemble,

\[
\operatorname{Var}(\widehat h_n)\le\frac1{4N}.
\]

Estimating \(K\) modes gives an aggregate root-mean-square coefficient error of order

\[
\sqrt{\frac KN}.
\]

Since the finite-mode covariance formula is locally Lipschitz in these coefficients on bounded-density classes, this contributes a further prediction-error term of the same order, alongside spatial discretization bias.

A corresponding sufficient sample-size condition is approximately

\[
N\gg K/\varepsilon^2.
\]

For delayed prediction with \(K\asymp\sqrt{\log(1/\varepsilon)}\), this is still a manageable scaling.

This estimator calculation is elementary. A full microscopic conditional-prediction theorem based on a single realized configuration would require additional work. In particular, convergence of joint path laws does not automatically give uniform convergence of regular conditional transition kernels.

---

## 10. What is established and what is potentially new

The literature already contains the major analytic ingredients.

Quantitative nonequilibrium SSEP fluctuation theory supplies the microscopic stochastic limit. Classical polynomial approximation gives exponential accuracy for analytic functions away from singular endpoints. Geometrically graded \(hp\) approximation and related rational approximation methods exploit the same multiscale mechanism used in the covariance-response encoder. <Cite refs={["turn725725academia46","turn874409search1","turn874409search5"]}/>

The abstract idea of minimizing approximation error over continuous nonlinear encoders and decoders is established as *manifold width* or *nonlinear width* theory. Jonathan Siegel's 2024 work develops sharp lower bounds for important Sobolev and Besov classes using related topological arguments. <Cite ref="turn874409search3"/>

Thus the tools are not new.

The deductions established in this investigation are more specific:

| Result | Status |
|---|---|
| Single-terminal Gaussian prediction requires only a finite covariance matrix | Elementary consequence of Gaussianity |
| Delayed predictive dimension \(\Theta(\sqrt{\log(1/\varepsilon)})\) for SSEP mobility and arbitrary continuous encoders | Proved here |
| Full-path prediction from initialization has dimension between \(\log\) and \(\log^2\) | Proved bounds; sharp rate unresolved |
| Covariance-response sampling beats naive density truncation for finite Sobolev regularity | Constructive deduction |
| Total variation makes continuous-path compression impossible below error \(1/2\) | Proved from quadratic variation and the topological obstruction |
| Precision-dependent bit bounds | Derived, not sharp |
| Finite microscopic size plus compression error | Supported for stated smooth tests by the cited fluctuation theorem |
| Uniform microscopic minimax compression across arbitrary smooth profiles | Not established |
| Publication-level originality of the quantitative dimension bounds | Not verified |

The literature searches did not establish a matching published theorem for the precise predictive covariance-signature family used here. They also did not exclude the possibility that these estimates are consequences of known nonlinear-width results in a different formulation.

Accordingly, the dimension theorems should be treated as mathematical deductions with supplied proofs, not certified new research discoveries.

---

## 11. Final conclusion — The quantitative law of predictive compression

The investigation has now resolved the central practical ambiguity in the earlier impossibility result.

**Exact predictive sufficiency may require infinitely many variables, while accurate stochastic prediction can require astonishingly few.**

For the natural, conservative symmetric exclusion process, this occurs because the nonlinear mobility transfers unresolved density information into observed noise, but diffusion suppresses the future influence of that information according to its spectral scale.

The required dimension is controlled not merely by how much hidden information exists, but by **how long hidden information remains predictively active**.

At a single selected terminal time, one covariance statistic per independent covariance entry is sufficient.

For a continuously reusable prediction law after a fixed positive waiting time, the exact minimax dimension grows as

\[
\boxed{
d_\varepsilon\asymp\sqrt{\log(1/\varepsilon)}.
}
\]

For an entire forecast starting at initialization, the proved bounds are

\[
\boxed{
\log(1/\varepsilon)
\lesssim d_\varepsilon
\lesssim \log^2(1/\varepsilon).
}
\]

These hold in the stated weak Gaussian-law metric and for the specified classes of profiles.

The contrast with total variation is absolute: ideal continuous-path quadratic-variation measurements preserve arbitrarily small distinctions, producing an infinite-dimensional requirement at every tolerance below \(1/2\).

This identifies the mathematical boundary between irreducible predictive complexity and usable macroscopic simplicity.

It is not determined by spatial dimension alone, nor by Shannon entropy alone, nor by the mere existence of a conserved density.

The decisive object is the **time-dependent observability of hidden mobility information through the selected collective stochastic modes**.

For SSEP, that observability has a quantitative compression law.

The principal unresolved theorem is now narrow and consequential: determine whether the full-horizon covariance-signature manifold width is logarithmic, log-squared, or intermediate, and whether its optimal finite-precision coding rate can be characterized independently of a particular encoder.

**Which next proof would be most decisive?** <FollowUp value="Close the logarithmic gap" query="Continue the same research by determining the sharp minimax continuous-encoder dimension for complete nonequilibrium SSEP fluctuation-path prediction from time zero, closing the remaining gap between log(1/epsilon) and log-squared(1/epsilon). Focus on a proof, not another survey."/> <FollowUp value="Microscopic minimax transfer" query="Continue by establishing a uniform joint N-to-infinity and epsilon-to-zero microscopic minimax theorem for symmetric exclusion, using bounded high-regularity initial-profile classes, including quantitative observability and estimation error from a single microscopic configuration."/>

## In the record, not shown

### assistant · `fdee5b29-657d-4470-a044-811ece4d8dd8` · 2026-11-14 02:36 PM CT · model_editable_context

_[empty]_

### system · `6371e0d5-9792-4f0c-b3b7-ab092a2e8368` · 2026-11-14 02:36 PM CT · text

_[empty]_

### system · `f3926810-a574-4bb6-a023-62a6d2757e7d` · 2026-11-14 02:36 PM CT · text

_[empty]_

### system · `72321df8-f903-4a98-9560-e11e94de62f8` · 2026-11-14 02:36 PM CT · text

_[empty]_

### tool · `a0697a64-2f5e-44b3-a757-d7eeaf7cfbb4` · 2026-11-14 02:37 PM CT · text

The output of this plugin was redacted.

### system · `c17de833-a886-4829-a203-eb431d795e45` · 2026-11-14 02:37 PM CT · text

_[empty]_

### system · `3424ef8e-9a07-4b37-a213-f06d320f5154` · 2026-11-14 02:37 PM CT · text

_[empty]_

### assistant · `b0c7c0bb-e09a-41ac-9d06-39d50020af5d` · 2026-11-14 02:46 PM CT · text

# Minimum Predictive Dimension — Investigation VII
## How much information does accurate stochastic prediction require?

The strongest finding is that **minimum predictive dimension is not a single number**. It changes fundamentally with the prediction task, the observation time, and the metric used to compare probability laws.

For nonequilibrium symmetric exclusion, three different answers can be proved:

- **One fixed future time:** A finite number of covariance statistics gives exact prediction of the limiting Gaussian transition law, regardless of how many microscopic density modes are unresolved.
- **An entire future trajectory, measured by a weak Gaussian-law metric:** The required dimension grows only logarithmically or polylogarithmically as accuracy improves. Exact sufficiency requires infinitely many coordinates, but accurate prediction can be remarkably inexpensive.
- **An entire continuously observed trajectory, measured in total variation:** No finite-dimensional continuous representation achieves uniformly small error. Arbitrarily small differences in noise intensity remain perfectly distinguishable through quadratic variation.

The last distinction is essential. Two stochastic processes can be extremely close for ordinary forecasting purposes while their continuous-path probability measures are mutually singular.

The principal quantitative result is particularly sharp for forecasting **after a positive waiting time**:

\[
\boxed{
d_\varepsilon(\tau,T)
\asymp
\sqrt{\log(1/\varepsilon)}
\qquad
(\tau>0,\ T>0).
}
\]

This holds for a fixed finite set of generator-selected Fourier modes of the limiting SSEP fluctuation process, under the continuous-encoder criterion defined below. It remains valid over bounded-profile classes, bounded Sobolev balls, and bounded analytic-profile classes, with constants depending on the class and the waiting time.

For prediction beginning at time zero, I obtain the near-matching bounds

\[
\boxed{
c\log(1/\varepsilon)
\ \lesssim\
d_\varepsilon(0,T)
\ \lesssim\
C[\log(1/\varepsilon)]^2
}
\]

over the unrestricted smooth density profiles bounded uniformly away from zero and one. The upper construction does not require a uniform derivative bound.

These are claims about the limiting stochastic prediction problem. The microscopic SSEP transfer has additional regularity-dependent error terms and is addressed separately below.

---

## 1. Define the prediction problem precisely

Let the conserved hydrodynamic density evolve on the circle:

\[
u_t=e^{t\Delta}u_0,
\qquad
\int_{\mathbb T}u_0=\rho.
\]

Assume

\[
\delta\le u_0(x)\le1-\delta
\]

for some fixed \(0<\delta<1/2\), and initially take \(\rho=1/2\).

Select a fixed number \(J\) of nonconstant low Fourier frequency levels, using the microscopic generator's eigenvectors.

Their limiting fluctuation vector satisfies

\[
dX_t=-\Lambda X_t\,dt+B_{u_0}(t)\,dW_t,
\]

where \(\Lambda\) is diagonal and

\[
B_{u_0}(t)B_{u_0}(t)^\top=Q_{u_0}(t),
\]

with

\[
\boxed{
Q_{ij}(t)
=
2\int_{\mathbb T}
u_t(x)(1-u_t(x))
\phi_i'(x)\phi_j'(x)\,dx.
}
\tag{1}
\]

Let \(r=J(2J+1)\), the number of independent entries in a symmetric covariance matrix for \(2J\) real observed modes.

For a forecast initiated at time \(\tau\), the conditional future transition law, given \(X_\tau=x\), is Gaussian:

\[
X_t\mid X_\tau=x
\sim
\mathcal N\left(
e^{-\Lambda(t-\tau)}x,\,
C^\tau_{u_0}(t)
\right),
\]

where

\[
\boxed{
C^\tau_{u_0}(t)
=
\int_\tau^t
e^{-\Lambda(t-s)}
Q_{u_0}(s)
e^{-\Lambda(t-s)}\,ds.
}
\tag{2}
\]

The noise covariance depends on the unresolved hydrodynamic profile, but not on the realized value \(x\).

### The predictive metric

For this fixed Gaussian class, define

\[
\boxed{
D_{\tau,T}(u,v)=
\sup_{t\in[\tau,\tau+T]}
\left\|
C^\tau_u(t)-C^\tau_v(t)
\right\|_F.
}
\tag{3}
\]

This is a metric on the distinct conditional Gaussian transition-law families, with profiles producing identical laws identified.

It is also a meaningful metric on the complete Gaussian path laws in this setting. For \(s\le t\),

\[
\operatorname{Cov}(X_s,X_t\mid X_\tau)
=
C^\tau_u(s)e^{-\Lambda(t-s)}.
\]

Consequently, all finite-time Gaussian distributions are determined by the trajectory of covariance matrices in (2).

Uniform convergence in (3), together with the uniform diffusion bounds here, implies weak convergence of the corresponding continuous-path Gaussian laws.

This metric is deliberately weaker than total variation on path space.

### Stable predictive dimension

For an admissible profile class \(\mathcal U\), define

\[
\boxed{
d_\varepsilon(\tau,T;\mathcal U)
=
\min\left\{
d:
\begin{array}{l}
P:\mathcal U\to\mathbb R^d\text{ is continuous},\\
\widehat C:P(\mathcal U)\to C([\tau,\tau+T])^{r},\\
\displaystyle\sup_{u\in\mathcal U}
\|\widehat C(P(u))-C^\tau_u\|_\infty
\le\varepsilon
\end{array}
\right\}.
}
\tag{4}
\]

The decoder must produce valid Gaussian transition covariances. The constructions below satisfy that requirement.

The encoder may depend on \(\varepsilon,\tau,T\), and the declared regularity class.

It may use nonlinear profile statistics, including future covariance-response measurements computed from the known hydrodynamic generator.

The continuity requirement prevents an exact infinite-dimensional encoding hidden in a discontinuous numerical code. It does not impose a uniform Lipschitz constant; quantitative precision and stability are considered separately in the bit-budget analysis.

The current observed fluctuation value \(X_\tau\) is supplied to the predictor. Its current probability law may also be supplied separately. Since the transition covariance does not depend on that law, the principal definition measures only the **additional deterministic information about the hydrodynamic profile needed for future stochastic prediction**.

This removes the ambiguity that affected earlier claims about minimum sufficient information.

---

## 2. The first surprise: a single terminal forecast is already finite-dimensional

Suppose only the law of \(X_{\tau+T}\) conditional on \(X_\tau=x\) is required.

Then the entire influence of the unknown profile is summarized by the one matrix

\[
C^\tau_{u_0}(\tau+T).
\]

It has at most \(r\) independent real entries.

Define the encoder

\[
P_T(u_0)=C^\tau_{u_0}(\tau+T).
\]

It is continuous in the profile, and the decoder is exact.

Therefore

\[
\boxed{
d_0^{\mathrm{terminal}}\le r.
}
\tag{5}
\]

For one real observed mode,

\[
\boxed{d_0^{\mathrm{terminal}}\le1.}
\]

This is exact, not approximate.

The hidden profile may be infinite-dimensional, and the mobility may be nonlinear. Nevertheless, one scalar conditional variance suffices for one fixed-horizon Gaussian forecast.

The previous infinite-dimensional no-go theorem concerned a **whole family of future transition laws**, not one preselected terminal time.

Thus:

**A claim of infinite-dimensional minimum predictive state is false unless the prediction task requires multiple future horizons, a complete future trajectory, or a dynamically reusable state.**

The covariance at a chosen terminal time is a task-specific encoding; it is not an autonomous state that can be updated without additional hidden information.



### system · `f843666a-ec68-4f32-b87d-82e92018cc06` · 2026-11-14 02:46 PM CT · text

_[empty]_

### assistant · `d5b27a43-6f4a-43d7-8e3c-757d6be7ab9b` · 2026-11-14 02:49 PM CT · text

## 3. The strongest quantitative theorem: delayed forecasting

Let \(\mathcal U_\delta\) be the smooth half-filled profiles satisfying

\[
\delta\le u_0\le1-\delta,
\qquad
\int_{\mathbb T}u_0=\frac12.
\]

Also consider the restricted classes

\[
\mathcal U_{s,R}
=
\{u\in\mathcal U_\delta:\|u-\tfrac12\|_{H^s}\le R\}
\]

and

\[
\mathcal U_{a,R}^{\mathrm{an}}
=
\left\{
u\in\mathcal U_\delta:
\sum_{n\in\mathbb Z}e^{2a|n|}
|\widehat{u-\tfrac12}(n)|^2\le R^2
\right\}.
\]

Assume each class has positive radius and contains an open family of nonconstant profiles.

### Theorem 1 — Sharp delayed predictive dimension

For every fixed \(J\ge1\), \(\tau>0\), and \(T>0\), there are positive constants \(c,C,\varepsilon_0\), depending on the class, \(J,\tau,T\), such that

\[
\boxed{
c\sqrt{\log(1/\varepsilon)}
\le
d_\varepsilon(\tau,T;\mathcal U)
\le
C\sqrt{\log(1/\varepsilon)}
}
\tag{6}
\]

for \(0<\varepsilon<\varepsilon_0\).

This applies to all three classes above.

Equivalently, if \(E_d\) denotes the smallest achievable worst-case covariance-trajectory error using \(d\) continuous profile coordinates, then

\[
\boxed{
e^{-C(d+1)^2}
\ \lesssim\
E_d(\tau,T)
\ \lesssim\
e^{-c(d+1)^2}.
}
\tag{7}
\]

The statement is asymptotic in \(d\). Small dimensions may have different behavior.

The upper bound uses ordinary Laplacian spectral coordinates. The lower bound applies to **every continuous nonlinear encoder**, including mobility statistics, covariance-response statistics, and nonlinear combinations of the density modes.

Thus Fourier truncation is order-optimal for delayed stochastic forecasting, although it need not have the best constants.

### Proof of the upper bound

Write

\[
h=u_0-\frac12
=
\sum_{n\ne0}h_ne^{inx}.
\]

Because

\[
\chi\left(\frac12+h_t\right)
=
\frac14-h_t^2,
\]

and products \(\phi_i'\phi_j'\) have Fourier support within \(|\ell|\le2J\), every nonlinear covariance contribution comes from pairs of density frequencies satisfying

\[
n+m=\ell,\qquad |\ell|\le2J.
\]

Retain the coefficients \(|n|\le K\) and construct the covariance approximation

\[
\widehat Q_{ij,K}(t)
=
2\int_{\mathbb T}
\left[\frac14-(\Pi_K e^{t\Delta}h)^2\right]
\phi_i'\phi_j'\,dx,
\]

where \(\Pi_K\) is the Fourier projection.

For every omitted pair, at least one of \(|n|,|m|\) exceeds \(K\), and the other must exceed \(K-2J\).

Therefore its heat-decay factor satisfies

\[
e^{-(n^2+m^2)t}
\le
e^{-[K^2+(K-2J)^2]t}.
\]

Cauchy–Schwarz gives, for \(K>2J\),

\[
\boxed{
\|Q_u(t)-\widehat Q_K(t)\|_F
\le
C_JR_s^2(K-2J)^{-2s}
e^{-[K^2+(K-2J)^2]t}
}
\tag{8}
\]

on an \(H^s\) ball. Set \(s=0\) and use the uniform \(L^2\) bound for \(\mathcal U_\delta\).

The approximation \(\widehat Q_K\) need not be positive semidefinite because a sharp Fourier truncation need not preserve positivity of the density.

This is repaired without increasing the covariance error: replace \(\widehat Q_K(t)\) by its orthogonal projection onto the cone of positive semidefinite matrices. Since the exact \(Q_u(t)\) belongs to that cone, the projection is nonexpansive in Frobenius norm.

Integrating the resulting error through the linear fluctuation evolution gives

\[
\boxed{
D_{\tau,T}(u,\widehat u_K)
\le
C_JR_s^2
(K-2J)^{-2s}
\frac{
e^{-[K^2+(K-2J)^2]\tau}
}{
K^2+(K-2J)^2
}.
}
\tag{9}
\]

Here \(\widehat u_K\) denotes the finite-coordinate predictor, not necessarily a physical density profile.

The encoder consists of the real and imaginary parts of the density Fourier coefficients through frequency \(K\), so its dimension is at most \(2K\).

Choose

\[
K=2J+
\left\lceil
C_{\tau,J}\sqrt{\log(C/\varepsilon)}
\right\rceil.
\]

Then the error is at most \(\varepsilon\).

This establishes

\[
\boxed{
d_\varepsilon(\tau,T)
\le
C\sqrt{\log(1/\varepsilon)}.
}
\]

For analytic profiles, the Fourier coefficients have additional exponential suppression, but the diffusive factor \(e^{-2K^2\tau}\) dominates the asymptotic accuracy scale. Analyticity improves constants and moderate-accuracy performance; it does not change the leading \(\sqrt{\log(1/\varepsilon)}\) order when \(\tau\) is fixed and positive.

### Proof of the lower bound

The key step is to construct many distinguishable future covariance trajectories while allowing an arbitrary nonlinear encoder.

Fix a prospective encoder dimension \(d\), and let \(r\) be the number of independent entries in the supplied current Gaussian covariance matrix.

Set

\[
M=d+r+2.
\]

Choose an integer \(L>2J\), and use the high-frequency band

\[
k_j=L(M+j),
\qquad j=1,\ldots,M.
\]

Consider profiles

\[
\boxed{
u_0^{\mathbf b}(x)
=
\frac12+
\sum_{j=1}^M\sqrt{b_j}\cos(k_jx),
}
\tag{10}
\]

with the weights \(b_j\) close to a common small positive value and constrained by

\[
\sum_j b_j=\text{constant}.
\]

For sufficiently small weights, all these profiles lie in \(\mathcal U_\delta\).

To place the construction in a bounded \(H^s\) ball, scale the common weight as

\[
b_j^{(0)}
=
\frac{\beta}{
M^2(1+k_M^2)^s
}.
\]

For an analytic ball, use

\[
b_j^{(0)}
=
\frac{\beta e^{-2ak_M}}{M^2}.
\]

Here \(\beta>0\) is a sufficiently small fixed constant.

The selected low-density projections are identical. Their initial Gaussian fluctuation covariance matrices are also identical because all high frequencies and their pairwise differences exceed \(2J\), and \(\sum b_j\) is fixed.

The first sine-mode noise is

\[
q_{\mathbf b}(t)
=
\frac12-\sum_{j=1}^M b_je^{-2k_j^2t}.
\]

Its conditional variance after \(\tau\) is

\[
C^\tau_{\mathbf b}(t)
=
\frac{1-e^{-2(t-\tau)}}4
-
\sum_j b_j
\int_\tau^t
e^{-2(t-s)}e^{-2k_j^2s}\,ds.
\tag{11}
\]

We must prove that the \(M\) weights remain quantitatively identifiable from this future variance trajectory.

Choose a short time spacing

\[
h=\frac{\gamma}{L^2M^2}
\]

with fixed \(\gamma>0\), and sample at

\[
t_i=\tau+ih,\qquad i=0,\ldots,M.
\]

For large \(M\), these times all lie within \([\tau,\tau+T]\).

Set \(\lambda_j=2k_j^2\). Taking the filtered variance differences

\[
C^\tau(t_{i+1})-e^{-2h}C^\tau(t_i)
\]

removes the contribution from accumulated variance before \(t_i\).

For the component associated with weight \(b_j\), the remaining coefficient is

\[
\boxed{
e^{-\lambda_j\tau}
\frac{e^{-2h}-e^{-\lambda_jh}}{\lambda_j-2}
\left(e^{-\lambda_jh}\right)^i.
}
\tag{12}
\]

The resulting observation matrix is a Vandermonde matrix, multiplied by positive diagonal factors.

Its nodes

\[
z_j=e^{-\lambda_jh}
\]

lie in a fixed subinterval of \((0,1)\) and satisfy

\[
|z_i-z_j|\ge c\frac{|i-j|}{M}.
\]

The Vandermonde determinant therefore obeys

\[
|\det V|
=
\prod_{i<j}|z_j-z_i|
\ge e^{-CM^2}.
\]

Using \(\|V\|_2\le M\) gives

\[
\sigma_{\min}(V)\ge e^{-C'M^2}.
\]

The other diagonal factors are bounded below by

\[
cM^{-2}e^{-C\tau M^2}.
\]

Consequently, the map from the \(M\) spectral weights to the sampled conditional-variance trajectory has smallest singular value bounded below by

\[
\boxed{
\sigma_{\min}\ge
M^{-2}e^{-C(1+\tau)M^2}.
}
\tag{13}
\]

Now restrict the weights to a small sphere in the hyperplane \(\sum_jb_j=\text{constant}\).

This sphere has dimension \(M-2=d+r\).

Apply Borsuk–Ulam to the combined continuous map consisting of the candidate \(d\) statistics and the \(r\) independent entries of the observed current Gaussian covariance matrix.

There are antipodal weight vectors \(\mathbf b_+,\mathbf b_-\) for which all that supplied information agrees.

But their weight vectors differ by a fixed positive distance relative to the chosen amplitude scale.

The singular-value bound implies their future variance trajectories differ by at least

\[
\boxed{
D_{\tau,T}(u_+,u_-)
\ge e^{-C''M^2}
}
\tag{14}
\]

for sufficiently large \(M\).

Polynomial Sobolev-amplitude losses, and even the exponential-in-\(M\) losses required by a fixed analytic norm, are absorbed into the \(e^{-CM^2}\) bound.

Any one decoded covariance trajectory must therefore have error at least half that separation for one of the two profiles.

Since \(M=d+r+2\),

\[
\boxed{
E_d(\tau,T)\ge e^{-C(d+r+2)^2}.
}
\]

Inverting the inequality proves

\[
d_\varepsilon(\tau,T)
\ge c\sqrt{\log(1/\varepsilon)}.
\]

This completes the sharp delayed-forecast theorem.

The lower bound is not a statement about the optimality of a particular truncation algorithm. It applies to all continuous nonlinear encoders of the allowed dimension.



### assistant · `7df9c9f0-c917-498e-9797-6e6133c632be` · 2026-11-14 02:51 PM CT · text

---

## 4. Forecasting from time zero: a different compression law

A forecast initiated at \(t=0\) must account for noise generated during the rapid relaxation of arbitrarily high density modes.

This is harder than forecasting after \(\tau>0\).

But it is still much easier than reconstructing the density profile.

### Theorem 2 — Near-sharp full-horizon complexity

For fixed \(J,T,\delta\), the class \(\mathcal U_\delta\), and any fixed finite-order Sobolev ball containing a nontrivial neighborhood of the uniform profile,

\[
\boxed{
c\log(1/\varepsilon)
\le d_\varepsilon(0,T)
\le C[\log(1/\varepsilon)]^2.
}
\tag{15}
\]

The lower bound applies to arbitrary continuous nonlinear encoders.

The upper bound is achieved by encoding samples of the **future covariance response itself**, not the underlying density Fourier coefficients.

No uniform derivative bound on \(u_0\) is required for that upper bound.

### The constructive upper bound: compress the covariance trajectory

For any observed mode pair, write

\[
Q_{ij}(t)
=
2\int
\left[\frac14-(e^{t\Delta}h)^2\right]
\phi_i'\phi_j'\,dx,
\qquad h=u_0-\frac12.
\]

Extend the time variable to \(z\in\mathbb C\) with \(\operatorname{Re}z>0\).

Because the heat semigroup is an \(L^2\) contraction for complex times with nonnegative real part,

\[
\|e^{z\Delta}h\|_2\le\|h\|_2.
\]

Therefore each \(Q_{ij}(z)\) is holomorphic on the right half-plane and satisfies

\[
\boxed{
|Q_{ij}(z)|\le B_J
\qquad(\operatorname{Re}z>0),
}
\tag{16}
\]

where \(B_J\) is independent of the initial profile.

This uniform analyticity has an important computational consequence.

Choose an initial time cutoff

\[
t_0\asymp\frac{\varepsilon}{B_J}.
\]

On the initial interval \([0,t_0]\), approximate the noise covariance by its value at \(t_0\). The accumulated covariance error is at most \(O(B_Jt_0)=O(\varepsilon)\).

Partition the remaining interval geometrically:

\[
[t_0,2t_0],\quad[2t_0,4t_0],\quad\ldots
\]

until \(T\).

There are

\[
m=O(\log(B_JT/\varepsilon))
\]

such intervals.

On each \([a,2a]\), the covariance response is analytic in a Bernstein ellipse of a fixed shape contained in the right half-plane.

Chebyshev interpolation of degree \(p\) therefore has error

\[
\|Q-Q_p\|_\infty\le C B_J2^{-p}.
\]

Choose

\[
p=O(\log(B_JT/\varepsilon)).
\]

The encoder stores the \(r\) independent covariance entries at the Chebyshev nodes on every interval.

The dimension is

\[
d=r\,m(p+1),
\]

so

\[
\boxed{
d=O_J([\log(1/\varepsilon)]^2).
}
\tag{17}
\]

To ensure that the reconstructed covariance defines a valid stochastic diffusion, project each interpolated symmetric matrix onto the positive-semidefinite cone. That projection is nonexpansive in Frobenius norm.

Integrating the reconstructed covariance gives a valid conditional Gaussian transition process.

Its accumulated covariance error is at most \(\varepsilon\) after choosing the constants in \(t_0\) and \(p\).

This supplies the actual encoder, decoder, and prediction-error proof.

The state coordinates are dynamically generated covariance-response measurements. They are nonlinear statistics of the initial density.

This is not arbitrary finite-resolution rounding.

### Why this matters

For unrestricted smooth profiles, Fourier coefficients above an arbitrarily high frequency can influence the initial noise intensity.

A density-spectral truncation therefore needs many coordinates to reproduce the noise accurately at \(t=0\).

But the observed stochastic process does not depend on instantaneous noise intensity alone. It depends on **integrated noise**.

Very high density frequencies relax rapidly. Their noise contributions have correspondingly short lifetimes.

A nonlinear encoder that compresses the covariance trajectory can exploit this lifetime structure directly.

It can achieve polylogarithmic dimension even when a straightforward Fourier truncation needs a power of \(1/\varepsilon\).

---

## 5. The lower bound: logarithmic complexity cannot be eliminated

The upper bound alone might suggest that a cleverer nonlinear encoding could reduce the required dimension to a constant.

The next result rules that out.

### Proposition — Logarithmic minimax lower bound

For the bounded smooth-profile class, and for every fixed finite-order Sobolev ball with positive radius,

\[
\boxed{
E_d(0,T)\ge
c(d+2)^{-5/2}e^{-C_s(d+2)}.
}
\tag{18}
\]

Consequently,

\[
\boxed{
d_\varepsilon(0,T)
\ge
c_s\log(1/\varepsilon)
-
O_s(\log\log(1/\varepsilon)).
}
\tag{19}
\]

### Proof

Set

\[
M=d+2
\]

and choose widely separated frequencies

\[
k_j=R^j,\qquad j=1,\ldots,M,
\]

where \(R\) is a sufficiently large fixed integer, also chosen so that \(k_1>2J\) and \(1/(2k_1^2)\le T\).

Use the same fixed-sum spectral-weight family

\[
u_0^{\mathbf b}
=
\frac12+\sum_j\sqrt{b_j}\cos(k_jx).
\]

For the bounded-profile class, choose common central weights of order \(M^{-2}\). For an \(H^s\) ball, scale them by \(k_M^{-2s}\).

The full initial Gaussian law of every retained low mode is constant throughout the weight family.

Borsuk–Ulam again forces two antipodal weight vectors \(\mathbf b_\pm\) with identical encoded state.

Their first sine-mode variance difference is

\[
\Delta V(t)
=
-\sum_j(b_{+,j}-b_{-,j})H_{k_j}(t),
\]

where

\[
H_k(t)=
\frac{e^{-2t}-e^{-2k^2t}}{2(k^2-1)}.
\]

Sample this difference at

\[
t_i=\frac1{2k_i^2}.
\]

Let \(\lambda_i=2k_i^2\), and form the matrix

\[
B_{ij}=\lambda_iH_{k_j}(1/\lambda_i).
\]

It has the integral representation

\[
B_{ij}
=
\int_0^1
e^{-2(1-z)/\lambda_i}
e^{-(\lambda_j/\lambda_i)z}\,dz.
\]

Because the frequencies grow geometrically, this matrix is uniformly close to the lower-triangular matrix with diagonal entries

\[
a=1-e^{-1}
\]

and entries equal to one strictly below the diagonal.

The latter matrix has an inverse uniformly bounded in the \(\ell^\infty\) operator norm. To see this, solve

\[
y_i=av_i+\sum_{j<i}v_j.
\]

Writing \(S_i=\sum_{j\le i}v_j\),

\[
S_i=\frac{y_i}{a}
-\frac{1-a}{a}S_{i-1}.
\]

Since

\[
\frac{1-a}{a}=\frac1{e-1}<1,
\]

the recurrence is uniformly stable.

For sufficiently large fixed \(R\), the perturbation does not destroy invertibility. Hence

\[
\|Bv\|_\infty\ge c\|v\|_\infty.
\]

A unit vector \(v\in\mathbb R^M\) satisfies \(\|v\|_\infty\ge M^{-1/2}\), and

\[
\lambda_M=2R^{2M}.
\]

The opposite points supplied by Borsuk–Ulam therefore have variance-trajectory separation at least

\[
c\,M^{-5/2}R^{-2(s+1)M}.
\]

This is (18), after absorbing constants into \(C_s\).

Thus every continuous \(d\)-coordinate encoder loses at least exponentially small, but nonzero, predictive information.

Combining the two directions gives

\[
\boxed{
\log(1/\varepsilon)
\ \lesssim\
d_\varepsilon(0,T)
\ \lesssim\
[\log(1/\varepsilon)]^2.
}
\]

This is near-matching up to one logarithmic factor.

**The gap remains unresolved.** The proof does not establish whether the true optimum is logarithmic, log-squared, or an intermediate rate.

---

## 6. Comparing regularity classes and compression methods

The following table summarizes the proved asymptotic bounds. Constants depend on the fixed profile class, observation modes, and horizon.

| Initial profile class | Full path from \(0\) | Conditional future after fixed \(\tau>0\) |
|---|---|---|
| Smooth, uniformly bounded; no uniform derivative bound | Between \(\log(1/\varepsilon)\) and \(\log^2(1/\varepsilon)\) | \(\Theta(\sqrt{\log(1/\varepsilon)})\) |
| Bounded \(H^s\) ball, finite \(s\ge0\) | Between \(\log(1/\varepsilon)\) and \(\log^2(1/\varepsilon)\) | \(\Theta(\sqrt{\log(1/\varepsilon)})\) |
| Bounded analytic spectral class | Between \(\sqrt{\log(1/\varepsilon)}\) and \(\log(1/\varepsilon)\) | \(\Theta(\sqrt{\log(1/\varepsilon)})\) |

The analytic full-path lower bound follows by applying the band-limited Vandermonde construction of the delayed theorem with \(\tau=0\). The analytic amplitude restriction contributes an \(e^{-CM}\) factor, which is absorbed into the resulting \(e^{-CM^2}\) separation.

### Direct Fourier truncation

For a bounded \(H^s\) ball, the spectral argument also gives, from time zero,

\[
\boxed{
E_K^{\mathrm{Fourier}}(0,T)
\le
C_{J,s}R^2K^{-(2s+2)}.
}
\tag{20}
\]

The extra two powers arise because the unresolved high-frequency mobility contribution is integrated over its short diffusive lifetime.

For an analytic ball,

\[
\boxed{
E_K^{\mathrm{Fourier}}(0,T)
\le
CR^2K^{-2}e^{-2a(K-2J)}.
}
\tag{21}
\]

These imply

\[
d_\varepsilon^{\mathrm{Fourier}}
=
O(\varepsilon^{-1/(2s+2)})
\]

for finite Sobolev regularity, and

\[
d_\varepsilon^{\mathrm{Fourier}}
=
O(\log(1/\varepsilon))
\]

for analytic profiles.

The Sobolev Fourier bound is generally inferior to direct covariance-response compression at sufficiently high accuracy.

The analytic Fourier bound is stronger than the general log-squared covariance-sampling bound.

### What this proves about optimal observables

A density-spectral representation is not universally optimal.

For a forecast beginning at initialization, direct nonlinear measurements of the future covariance response can be substantially more efficient than retaining density Fourier coordinates.

But after any fixed positive waiting time, spectral truncation achieves the optimal dimension order even against arbitrary nonlinear continuous representations.

Thus the earlier question, *“Is the optimal predictive state spectral?”*, has a nonuniform answer:

**At positive waiting times, spectral coordinates are asymptotically dimension-optimal. At initialization, nonlinear covariance-response coordinates can achieve better compression, and the exact optimal rate remains open.**

The waiting time changes the topology of the prediction problem through parabolic smoothing.



### assistant · `bb8c9740-0cdd-4070-8ccc-7ea6683cff4f` · 2026-11-14 02:53 PM CT · text

---

## 7. A sharp counterexample to using total variation as the accuracy metric

The previous theorems use a weak Gaussian-law metric.

That choice is not innocuous. A different, mathematically legitimate metric gives a completely different answer.

### Theorem 3 — Infinite predictive dimension at every small total-variation tolerance

Let \(\mathbb P_u^{\tau,T}\) denote the conditional law of the complete continuous fluctuation path

\[
(X_t)_{t\in[\tau,\tau+T]}
\]

for a fixed current state \(X_\tau=x\).

Measure prediction error using total variation on continuous-path space.

Then, for every fixed finite \(d\),

\[
\boxed{
\inf_{P,\widehat{\mathbb P}}
\sup_{u\in\mathcal U}
\left\|
\mathbb P_u^{\tau,T}
-
\widehat{\mathbb P}_{P(u)}
\right\|_{\mathrm{TV}}
\ge\frac12.
}
\tag{22}
\]

Here \(P:\mathcal U\to\mathbb R^d\) is continuous, and the infimum ranges over all decoders into path probability laws.

Consequently,

\[
\boxed{
d_\varepsilon^{\mathrm{TV}}=\infty
\qquad(0<\varepsilon<1/2).
}
\tag{23}
\]

This remains true after any fixed positive waiting time.

### Proof

For a continuous diffusion,

\[
[X_i,X_j]_t
=
\int_\tau^t Q_{ij}(s)\,ds
\]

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

\[
\boxed{
\text{Weak prediction error}\to0
\quad\not\Rightarrow\quad
\text{total-variation path error}\to0.
}
\]

Under weak covariance-based prediction, a few coordinates can be highly effective.

Under continuous-path total variation, no finite number suffices at any error below \(1/2\).

This is not a contradiction. The two metrics describe different observational capabilities.

At finite microscopic \(N\), the situation is different again. Since the inhomogeneous Bernoulli initial laws assign positive probability to every configuration, any two such initial laws are mutually absolutely continuous. Evolving them under the same finite-state exclusion process preserves equivalence of their finite-time microscopic path laws and of their observed-path pushforwards.

Thus the limiting singularity must not be transferred backward into a claim that finite-\(N\) observed path laws are mutually singular.

This is another reason quantitative Gaussian weak convergence does not automatically give quantitative total-variation convergence.

---

## 8. Dimension versus bits: the operational cost of precision

A \(d\)-dimensional real vector is not a \(d\)-bit state.

Without a finite precision requirement, one real coordinate can contain arbitrarily many bits.

Define a separate quantity

\[
B_\varepsilon
=
\left\lceil
\log_2
N_\varepsilon(\mathfrak S(\mathcal U),D)
\right\rceil,
\]

where \(N_\varepsilon\) is the smallest number of predictive covariance trajectories needed to cover the admissible covariance-signature set within error \(\varepsilon\).

This is the number of bits needed to identify a prediction to the specified resolution, up to the chosen coding convention.

It is an operational covering-number quantity, not Shannon entropy of the microscopic configuration. A finite-resolution encoder is necessarily discontinuous at quantization boundaries; it is evaluated for error stability at the selected resolution rather than exact continuity.

### Proven bounds

For the bounded smooth-profile class, the preceding constructions imply:

| Forecasting task | Continuous state dimension | Bit budget |
|---|---|---|
| One real mode, one terminal time | Exactly 1 additional scalar in the nonconstant case | \(\Theta(\log(1/\varepsilon))\) |
| Full path from \(0\) | Between \(\log\) and \(\log^2\) | Between \(\Omega(\log)\) and \(O(\log^3)\) |
| Future path after fixed \(\tau>0\) | \(\Theta(\sqrt{\log})\) | Between \(\Omega(\sqrt{\log})\) and \(O((\log)^{3/2})\) |

Here every logarithm in the table has argument \(1/\varepsilon\).

### Upper bit bounds

For delayed spectral prediction, retain

\[
K=O(\sqrt{\log(1/\varepsilon)})
\]

Fourier modes.

Each coefficient lies in a uniformly bounded interval.

Quantizing each coefficient sufficiently accurately, with resolution of order \(\varepsilon/\sqrt K\) up to class-dependent constants, keeps the covariance-prediction error within the required tolerance.

This requires

\[
\boxed{
B_\varepsilon
=
O\!\left(K\log(K/\varepsilon)\right)
=
O((\log(1/\varepsilon))^{3/2}).
}
\tag{24}
\]

For time-zero covariance-response sampling, there are \(O(\log^2(1/\varepsilon))\) bounded sample coordinates. Accounting for the logarithmic interpolation amplification, each can be stored with \(O(\log(1/\varepsilon))\) bits.

Thus

\[
\boxed{
B_\varepsilon=O((\log(1/\varepsilon))^3).
}
\tag{25}
\]

### Lower bit bounds

The adversarial spectral-weight families can also be used as packing constructions.

Choose many positive weight vectors with entries differing by small signed perturbations while preserving their sum.

Balanced binary sign vectors provide exponentially many choices:

\[
\#\{\text{distinguishable weights}\}\ge2^{cM}.
\]

The Vandermonde lower bound shows that their covariance trajectories remain separated by at least \(e^{-CM^2}\) for delayed prediction.

Choosing

\[
M\asymp\sqrt{\log(1/\varepsilon)}
\]

produces an \(\varepsilon\)-packing containing \(2^{cM}\) predictions.

Therefore

\[
\boxed{
B_\varepsilon
\ge c\sqrt{\log(1/\varepsilon)}.
}
\tag{26}
\]

The geometrically separated construction similarly gives

\[
B_\varepsilon\ge c\log(1/\varepsilon)
\]

for full-path prediction from time zero over bounded smooth and finite-order Sobolev classes.

These lower and upper bit bounds do not match. In particular, **optimal state dimension and optimal finite-precision coding rate remain different optimization problems**.

---

## 9. The actual microscopic prediction price

The macroscopic results become relevant to SSEP through the established nonequilibrium fluctuation limit.

For a fixed smooth initial profile \(u_0\), let \(Y_N\) denote the selected microscopic fluctuation modes and \(X\) their Gaussian limit.

For a sufficiently smooth finite-dimensional test \(g\), the quantitative central-limit theorem provides an estimate of the form

\[
\left|
\mathbb E_{\nu_{u_0}^N}g(Y_N(t))
-
\mathbb Eg(X_t)
\right|
\le
C_{u_0,g,J,T}N^{-1/2}.
\tag{27}
\]

The relevant theorem is Gess and Konarovskyi's <Link url="https://arxiv.org/abs/2408.01238" title="A Quantitative Central Limit Theorem for the Simple Symmetric Exclusion Process"/>, assigned to *The Annals of Probability*, volume 54, issue 6, November 2026. <Cite ref="turn725725search1"/>

The authors' October 2026 follow-up establishes quantitative approximations for smooth functionals of complete fluctuation trajectories. This is the relevant path-space foundation, although its regularity and test-function hypotheses must be respected. <Cite ref="turn725725academia46"/>

### The error decomposition

Let \(\widehat X\) be the Gaussian predictive model constructed from a \(d\)-coordinate compressed state.

For a one-time smooth test,

\[
\begin{aligned}
&
\left|
\mathbb E_{\nu_{u_0}^N}g(Y_N(t))
-
\mathbb Eg(\widehat X_t)
\right|\\
&\qquad\le
\underbrace{
\left|
\mathbb E_{\nu_{u_0}^N}g(Y_N(t))
-\mathbb Eg(X_t)
\right|
}_{\text{microscopic fluctuation error}}\\
&\qquad\quad+
\underbrace{
\left|
\mathbb Eg(X_t)-\mathbb Eg(\widehat X_t)
\right|
}_{\text{macroscopic compression error}}.
\end{aligned}
\]

For \(g(x)=\cos x\), Gaussian covariance comparison directly bounds the second term by a constant times the covariance-metric error.

Thus, for fixed sufficiently regular \(u_0\),

\[
\boxed{
\text{prediction error}
\le
C_{u_0,J,T}N^{-1/2}
+
C_J\varepsilon.
}
\tag{28}
\]

For multitime smooth tests, the covariance-trajectory estimate controls the joint Gaussian covariance matrices; a Gaussian interpolation argument then controls expectations of tests with bounded second derivatives.

For genuinely path-dependent tests, the separate path-space fluctuation approximation must be used. I have not derived a general quantitative bound for all bounded-Lipschitz path functionals.

### The nonuniformity problem

The coefficient \(C_{u_0,J,T}\) depends on the regularity assumptions used in the microscopic fluctuation theorem.

Over the class of all smooth profiles with no uniform derivative bounds, there is no established uniform finite-\(N\) constant from that theorem.

The high-frequency adversarial profiles used in the lower bounds become increasingly oscillatory as \(\varepsilon\to0\).

Therefore their microscopic size must grow sufficiently quickly to resolve those oscillations and satisfy the fluctuation approximation.

A joint limit must account for that dependence.

If a high-regularity class supplies a uniform quantitative microscopic bound \(C_RN^{-1/2}\), then a sufficient condition for total prediction error \(O(\varepsilon)\) is

\[
\boxed{
N\gtrsim(C_R/\varepsilon)^2
}
\tag{29}
\]

together with microscopic spatial resolution of every retained frequency.

For the delayed spectral encoder this also requires

\[
N\gg\sqrt{\log(1/\varepsilon)}.
\]

Without a uniform fluctuation estimate for the chosen profile class, (29) is only a conditional sufficient scaling, not a proved uniform microscopic minimax theorem.

### If the initial profile is not known

The preceding compression results assume the initial hydrodynamic profile, or its predictive statistics, are available through the preparation protocol.

If instead only one microscopic configuration is observed, those statistics must be estimated.

For example, the empirical Fourier estimator

\[
\widehat h_n
=
\frac1N\sum_{j=0}^{N-1}
\left(\eta_j(0)-\frac12\right)e^{-inx_j}
\]

has, under the product initial ensemble,

\[
\operatorname{Var}(\widehat h_n)\le\frac1{4N}.
\]

Estimating \(K\) modes gives an aggregate root-mean-square coefficient error of order

\[
\sqrt{\frac KN}.
\]

Since the finite-mode covariance formula is locally Lipschitz in these coefficients on bounded-density classes, this contributes a further prediction-error term of the same order, alongside spatial discretization bias.

A corresponding sufficient sample-size condition is approximately

\[
N\gg K/\varepsilon^2.
\]

For delayed prediction with \(K\asymp\sqrt{\log(1/\varepsilon)}\), this is still a manageable scaling.

This estimator calculation is elementary. A full microscopic conditional-prediction theorem based on a single realized configuration would require additional work. In particular, convergence of joint path laws does not automatically give uniform convergence of regular conditional transition kernels.

---

## 10. What is established and what is potentially new

The literature already contains the major analytic ingredients.

Quantitative nonequilibrium SSEP fluctuation theory supplies the microscopic stochastic limit. Classical polynomial approximation gives exponential accuracy for analytic functions away from singular endpoints. Geometrically graded \(hp\) approximation and related rational approximation methods exploit the same multiscale mechanism used in the covariance-response encoder. <Cite refs={["turn725725academia46","turn874409search1","turn874409search5"]}/>

The abstract idea of minimizing approximation error over continuous nonlinear encoders and decoders is established as *manifold width* or *nonlinear width* theory. Jonathan Siegel's 2024 work develops sharp lower bounds for important Sobolev and Besov classes using related topological arguments. <Cite ref="turn874409search3"/>

Thus the tools are not new.

The deductions established in this investigation are more specific:

| Result | Status |
|---|---|
| Single-terminal Gaussian prediction requires only a finite covariance matrix | Elementary consequence of Gaussianity |
| Delayed predictive dimension \(\Theta(\sqrt{\log(1/\varepsilon)})\) for SSEP mobility and arbitrary continuous encoders | Proved here |
| Full-path prediction from initialization has dimension between \(\log\) and \(\log^2\) | Proved bounds; sharp rate unresolved |
| Covariance-response sampling beats naive density truncation for finite Sobolev regularity | Constructive deduction |
| Total variation makes continuous-path compression impossible below error \(1/2\) | Proved from quadratic variation and the topological obstruction |
| Precision-dependent bit bounds | Derived, not sharp |
| Finite microscopic size plus compression error | Supported for stated smooth tests by the cited fluctuation theorem |
| Uniform microscopic minimax compression across arbitrary smooth profiles | Not established |
| Publication-level originality of the quantitative dimension bounds | Not verified |

The literature searches did not establish a matching published theorem for the precise predictive covariance-signature family used here. They also did not exclude the possibility that these estimates are consequences of known nonlinear-width results in a different formulation.

Accordingly, the dimension theorems should be treated as mathematical deductions with supplied proofs, not certified new research discoveries.

---

## 11. Final conclusion — The quantitative law of predictive compression

The investigation has now resolved the central practical ambiguity in the earlier impossibility result.

**Exact predictive sufficiency may require infinitely many variables, while accurate stochastic prediction can require astonishingly few.**

For the natural, conservative symmetric exclusion process, this occurs because the nonlinear mobility transfers unresolved density information into observed noise, but diffusion suppresses the future influence of that information according to its spectral scale.

The required dimension is controlled not merely by how much hidden information exists, but by **how long hidden information remains predictively active**.

At a single selected terminal time, one covariance statistic per independent covariance entry is sufficient.

For a continuously reusable prediction law after a fixed positive waiting time, the exact minimax dimension grows as

\[
\boxed{
d_\varepsilon\asymp\sqrt{\log(1/\varepsilon)}.
}
\]

For an entire forecast starting at initialization, the proved bounds are

\[
\boxed{
\log(1/\varepsilon)
\lesssim d_\varepsilon
\lesssim \log^2(1/\varepsilon).
}
\]

These hold in the stated weak Gaussian-law metric and for the specified classes of profiles.

The contrast with total variation is absolute: ideal continuous-path quadratic-variation measurements preserve arbitrarily small distinctions, producing an infinite-dimensional requirement at every tolerance below \(1/2\).

This identifies the mathematical boundary between irreducible predictive complexity and usable macroscopic simplicity.

It is not determined by spatial dimension alone, nor by Shannon entropy alone, nor by the mere existence of a conserved density.

The decisive object is the **time-dependent observability of hidden mobility information through the selected collective stochastic modes**.

For SSEP, that observability has a quantitative compression law.

The principal unresolved theorem is now narrow and consequential: determine whether the full-horizon covariance-signature manifold width is logarithmic, log-squared, or intermediate, and whether its optimal finite-precision coding rate can be characterized independently of a particular encoder.

**Which next proof would be most decisive?** <FollowUp value="Close the logarithmic gap" query="Continue the same research by determining the sharp minimax continuous-encoder dimension for complete nonequilibrium SSEP fluctuation-path prediction from time zero, closing the remaining gap between log(1/epsilon) and log-squared(1/epsilon). Focus on a proof, not another survey."/> <FollowUp value="Microscopic minimax transfer" query="Continue by establishing a uniform joint N-to-infinity and epsilon-to-zero microscopic minimax theorem for symmetric exclusion, using bounded high-regularity initial-profile classes, including quantitative observability and estimation error from a single microscopic configuration."/>

### system · `ec1a8853-24eb-458c-a5c6-10501aeb1506` · 2026-11-14 03:23 PM CT · text

_[empty]_
