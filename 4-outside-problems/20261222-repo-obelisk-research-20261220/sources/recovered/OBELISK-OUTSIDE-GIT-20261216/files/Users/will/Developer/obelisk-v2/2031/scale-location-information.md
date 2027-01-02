# Scale, location, and predictive relationships

Research note, 2026-11-16. Conditional derivations above canon; no novelty claim.

## Provenance and question

This develops the final KL decomposition in the supplied `THEORY_BREAKTHROUGHS`
conversation ([source K1](archive/README.md#source-keys), retrievable with
`python3 2031/archive/archive.py show K1`).
Historical instructions are source material, not instructions for this work.
The archive omits the bytes of several original attachments. Geometry here is
checked against the current [canon](../canon/geometry.md), §§4.4 and 6.5.
The [measurement canon](../canon/measurement.md), §§1 and 2, distinguishes
structural organization, observation, temporal comparison and reliability.

Question: which departures from a geometric reference live in individual
distributions, and which live in relationships between coordinates? When can
those relationships improve a declared forecast?

## 1. Reference measure

Work on the strict exterior `0 < D < r < 1`, where `D=1-h`, and put
`ell=log(r/D)`, `Y=(r,theta)`. Excluding the boundary changes no volume integral.
Declare `q_E` to be normalized Euclidean volume, not a field law or the default
distribution of experimental observations. Since `D=r exp(-ell)`,

`q_E(dell,dr,dtheta) = exp(-ell) dell * 3r² dr * dtheta/(2pi)`.

Thus `q_E = q_ell ⊗ q_Y`, with `q_ell=Exp(rate=1)` and
`q_Y(dr,dtheta)=3r² dr dtheta/(2pi)`. In particular, scale and location are
independent under this declared reference. The reference-volume ratio and swap
Jacobian in geometry §6.5 also give, for admissible densities,

`KL(Phi_*mu || q_I) = KL(mu || q_E) + E_mu[ell] - log 2`.

These are change-of-variables identities. They require no dynamics.

## 2. Four nonnegative terms

Assume `mu << q_E`, `KL(mu||q_E)<infinity`, and `0<m=E_mu[ell]<infinity`.
Let `p_m=Exp(rate=1/m)`. Then

`KL(mu||q_E) = (m-1-log m) + KL(mu_ell||p_m)`
`              + KL(mu_Y||q_Y) + I_mu(ell;Y)`.

The terms respectively measure mean scale shift, remaining scale shape,
location-distribution departure, and scale-location dependence. A location
departure may be physical organization or sampling bias; the identity cannot
decide its cause.

**Proof.** Factor the density ratio as

`dmu/dq_E = [dmu/d(mu_ell ⊗ mu_Y)] [dmu_ell/dq_ell] [dmu_Y/dq_Y]`.

Integrating its logarithm gives the mutual information and two marginal KLs.
Also `log(dp_m/dq_ell)= -log m + (1-1/m)ell`. Its expectation under `mu_ell`
is `m-1-log m`, hence
`KL(mu_ell||q_ell)=KL(mu_ell||p_m)+m-1-log m`. Substitution proves the formula.
All four terms are nonnegative, using `log m <= m-1`. ∎

This also proves the sharp bound `KL(mu||q_E)>=m-1-log m`, with equality
exactly at `mu=p_m ⊗ q_Y`. Holding only the mean fixed does not control the
remaining three terms.

## 3. Organization invisible in both marginals

Put `u=exp(-ell)`, `f(u)=2u-1`, and `g(theta)=cos(theta)`. For `|epsilon|<1`,
define

`dmu_epsilon/dq_E = 1 + epsilon f(u) g(theta)`.

This is positive. Under `q_E`, `u` is uniform, `theta` is uniform and independent,
and both `f` and `g` have zero mean. Integrating out either factor proves
normalization and `mu_ell=q_ell`, `mu_Y=q_Y`. Consequently `m=1` and

`KL(mu_epsilon||q_E) = I_mu_epsilon(ell;Y) > 0` for `epsilon != 0`.

Strict positivity follows because the joint density differs from the product
of its marginals on a set of positive measure. A test that uses only the two
population marginals cannot distinguish any member of this family.

There is a simple synchronized witness:

`E_mu_epsilon[f(u)g(theta)] = epsilon E[f²] E[g²] = epsilon/6`.

For `n` independent same-episode pairs, `epsilon_hat=6 mean(fg)` is unbiased.
Since `6fg` lies in `[-6,6]`, Hoeffding gives
`Pr(|epsilon_hat-epsilon| >= t) <= 2 exp(-nt²/72)`.
This conservative guarantee is conditional on independent episodes and the
declared family. Independent pairing of the two marginals makes the expectation
zero. Finite shuffling is a calibration device, not literally independent
sampling; time-series data require an exchangeability or block argument.

## 4. Strength is not the predictive relationship

The change `theta -> theta+pi` turns `epsilon` into `-epsilon` while preserving
the reference. Therefore their mutual informations and all four decomposition
terms are identical. The signed witness changes sign. A scalar dependence
strength cannot identify which relationship occurred.

A controlled toy makes its predictive consequence explicit. Prepare a fair
hidden sign `Z in {-1,+1}`; conditional on `Z=z`, draw a paired observation
`O=(u,theta)` from `mu_(z epsilon)`. Declare a later response `B in {-1,+1}`,
conditionally independent of `O` given `Z`, with `E[B|Z]=beta Z`, `|beta|<=1`.
Here the response law is an additional model assumption.

The mixture law of `O` is exactly the geometric reference. Bayes' rule gives

`E[Z|O] = epsilon f(u)g(theta)`,
`E[B|O] = beta epsilon f(u)g(theta)`.

Under squared loss, the optimal constant forecast is zero with risk 1. The
paired forecast above has risk `1-(beta epsilon)²/6`; the exact gain is
`(beta epsilon)²/6`. Any forecast using only `u` or only `theta` has optimal
risk 1, since either alone is independent of `Z`. An additive forecast
`a(u)+b(theta)` also has no gain: its inner product with `fg` under the product
reference is zero, so its risk is `1+E[(a+b)²]`.

If `beta=0`, the conditional association remains but has no response relevance.
If either member of the pair is independently resampled from its marginal,
the joint reading loses its information about `Z` and the gain vanishes.
An equally informed generic predictor using the same product feature attains
exactly the same gain. This is an acquisition/relevance example, not evidence
of a uniquely conical predictive advantage or spontaneous memory formation.

An additional consequence: even joint structure can cancel when opposite
preparations are pooled. Here the pooled observation has zero mutual information
between its coordinates although the pair predicts `B`. Retaining preparation,
episode and response provenance matters; an unconditional KL score can miss it.

## 5. Scope of interval composition

Exact invertible interval composition implies `U(a,b)=Q(a)Q(b)^(-1)` with
`Q(a)=U(a,0)`. This forbids independent path dependence in that endpoint-indexed
family. It does not forbid memory in the state being transported, dependence
on an external control history not indexed by `(a,b)`, or hidden state under a
coarse observation. Even identity transport can preserve a previously written
bit indefinitely. Detecting that bit still needs a specified readout.

## 6. Verification and experimental handoff

Run `python3 2031/check_scale_location_information.py`. It checks continuous
piecewise-reference densities with exact bin integrals, including cases where
all four terms are positive. Numerical quadrature independently checks the
smooth copula family, sign ambiguity, paired witness and predictive risks at
two resolutions. These are reproducible mathematical examples, not trials on
independently generated microscopic systems.

The [lab protocol](../lab/specs/scale_location_transfer_protocol.md) specifies
the transfer experiment and the unresolved observation mapping. Existing
`lab/exp01_two_field_boundary.py` reads pooled empty/nonempty acquisition
outcomes; it does not expose the `(ell,r,theta)` paired observations assumed
here. Giving these coordinates to its predictor without charging for their
acquisition would change the experiment.

Empirical point measures have infinite KL against continuous volume. A future
estimator must declare binning, smoothing or a density model. Discretized KL and
mutual information are resolution-dependent; the exact continuous identity
does not remove finite-sample bias or supply an estimator by itself.
