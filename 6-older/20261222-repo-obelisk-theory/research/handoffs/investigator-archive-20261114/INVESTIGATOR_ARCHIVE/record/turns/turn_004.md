# Turn 4

User node: `c0997840-40f7-4400-b9f4-e78efaae01ba`
When: 2026-11-14 12:35 PM CT

## Shown in the chat

### User · `c0997840-40f7-4400-b9f4-e78efaae01ba` · 2026-11-14 12:35 PM CT

Continue with **Beyond Equilibrium**. This is now the primary target. Do not spend another pass proving standard Ornstein–Uhlenbeck limits or strengthening the existing equilibrium theorem incrementally.

Your current result identifies three separate requirements: dynamically selected spectral observables, delocalized microscopic stochastic activity, and statistical assumptions sufficient to make unresolved correlations self-average.

The unresolved issue is whether the third requirement can itself emerge dynamically from natural, far-from-equilibrium initial conditions.

**Find a sharp theorem or impossibility result about when a finite collection of generator-selected observables becomes sufficient to predict both drift and nontrivial fluctuations outside equilibrium.**

Begin with a serious adversarial test.

For ordinary one-dimensional symmetric exclusion, consider distinct macroscopic density profiles with identical projections onto the first few slow Laplacian eigenmodes but different local mobility fields (\chi(\rho)=\rho(1-\rho)). For example, compare a uniform half-filled profile against one perturbed by a higher Fourier mode.

Investigate whether omitted density information remains relevant to the noise covariance at positive macroscopic times, even after microscopic local correlations have relaxed.

Determine whether any finite number of slow generator eigenmodes can produce an autonomous stochastic law uniformly across a meaningful class of nonequilibrium profiles.

If not, establish the strongest precise no-go theorem possible, without confusing matching hydrodynamic projections with matching full initial stochastic laws.

Then investigate what genuinely minimal additional information restores closure: extra slow modes, a mobility field, a covariance observable, memory, or something else. Do not prescribe the answer.

Crucially, distinguish **dynamic selection of observables** from arbitrary finite-resolution quantization. Information compression must be genuine, but a chosen rounding convention is not a physical selection principle.

Use the existing literature on nonequilibrium fluctuations, especially quantitative central-limit and Boltzmann–Gibbs replacement results, as prior art to surpass—not results to rediscover.

The successful outcome is either:

- A substantive theorem establishing dynamically acquired stochastic sufficiency for a broad nonequilibrium class, with explicit conditions and error control; or
- A sharp impossibility theorem showing why genuinely finite-dimensional stochastic closure cannot be obtained from a proposed natural selection principle, with a characterization of the missing information.

One investigator. One problem. Minimal fan-out.

**Do not optimize for a positive theorem. Identify the strongest mathematical fact that survives.**

### Assistant · `9ccdf11c-cb99-4179-9c0a-9b0a1a7c5c77` · 2026-11-14 12:36 PM CT · thoughts

I’m distinguishing matching macroscopic projections from matching the full initial fluctuation law. Uniform half-filling may impose maximal variance, so I’m considering nonuniform profiles or deterministic configurations with vanishing initial projected fluctuations while later noise differs.

I’m considering deterministic, well-prepared configurations whose observed initial modes agree, while hidden profile differences alter later fluctuation variance. Martingale estimates or exclusion-process duality could establish this without relying solely on general fluctuation theorems.

I’m showing that hidden high-frequency profiles can leave selected modes unchanged while altering their future noise variance. Because mobility generates an infinite hierarchy, finite spectral observations generally cannot form a universal Markov description without additional profile information.

I’m strengthening the argument: distinct high-frequency amplitudes produce distinct future covariance curves, with infinitely many independent decay rates. Therefore, no fixed finite-dimensional continuous state can capture predictive noise for all smooth profiles.

I’m using the covariance formula \(Q(t)=\tfrac12-\sum_m a_m^2e^{-2k_m^2t}\). Infinitely many decay rates encode hidden amplitudes, so finite continuous state variables cannot determine future fluctuation laws for every smooth profile.

Formalized nonclosure obstruction and infinite-dimensional memory

### Assistant · `f9d184d0-99db-43ed-8be8-de6c8d633204` · 2026-11-14 12:38 PM CT · text

_[empty]_

### Tool · `f22ae6cb-650f-4f25-af0e-b8ddb11f864a` · 2026-11-14 12:38 PM CT

The output of this plugin was redacted.

### Tool · `f4af22b5-a3d4-4904-81f8-e27bcc37c99c` · 2026-11-14 12:38 PM CT

The output of this plugin was redacted.

### Assistant · `7002919b-a572-4e6c-80bb-68888aca46bc` · 2026-11-14 12:39 PM CT · thoughts

I’m noting an important qualification: the impossibility result assumes finite macroscopic observables depend continuously on the profile. Without regularity, pathological encodings could store infinitely much information in one real number.

I’m deriving an explicit variance gap: hidden cosine modes reduce the projected noise intensity, producing a strictly different finite-time variance. I’ll also verify the fluctuation-theory assumptions and distinguish rigorous results from heuristic closure arguments.

I’m formulating a precise result: future covariance curves uniquely recover arbitrarily many hidden amplitudes. Thus any regular finite-dimensional summary would need to embed arbitrarily high-dimensional profile families, which is impossible.

I’m checking how the obstruction persists when transport coefficients vary. A single hidden perturbation already changes projected noise, while carefully separated spectral components can preserve the stronger infinite-dimensional memory argument.

Refined variance-based no-go theorem for heterogeneous systems

### Assistant · `52723678-5e9e-4159-8337-59fceabfe709` · 2026-11-14 12:39 PM CT · text

_[empty]_

### Tool · `5dea1303-0899-4d73-b43f-a0db5b7b8119` · 2026-11-14 12:39 PM CT

The output of this plugin was redacted.

### Assistant · `4b79a939-9905-4ca3-9784-9e5f0cfd51e6` · 2026-11-14 12:40 PM CT · thoughts

I’m extending the construction to smooth variable conductances. High eigenmodes remain hidden from low observations, yet their amplitudes alter projected noise through distinct decay rates, preserving the finite-dimensional nonclosure.

I’m using balanced rounding to create microscopic configurations that approximate smooth profiles while keeping every fixed test-mode fluctuation negligible initially. The remaining task is controlling positive-time correlations rigorously.

I’m replacing deterministic preparations with two product initial laws: equal-amplitude, distinct high-frequency profiles have identical low-mode initial fluctuations, but their different decay rates produce distinct future noise intensities.

I’m using equal-amplitude high-frequency profiles with distinct decay rates. Their low-mode initial means and covariances agree, while later projected noise differs, giving a direct counterexample to universal finite-dimensional Markov closure.

I’m using two high-frequency initial profiles with identical low-mode statistics but different decay rates. Their projected fluctuation variances diverge at positive times, showing finite modes cannot determine future noise universally.

I’m refining a no-go argument: two high-frequency initial profiles can share every retained low-mode statistic and initial fluctuation law, yet produce different future variances. Thus exact finite-dimensional Markov closure fails, while spectral truncation still offers controlled approximations.

I’m refining the argument by choosing high-frequency profiles with identical low-mode fluctuation laws but distinct future noise covariances. A continuous finite-dimensional summary cannot distinguish arbitrarily many such profiles, so exact closure fails.

I’m identifying the hidden information as an infinite spectral mobility signature. Matching finitely many low modes and initial fluctuation laws still permits distinct future noise covariances, so no regular finite augmentation can be exactly predictive.

I’m framing the obstruction through the evolving noise covariance: finite projections share identical initial fluctuation laws yet develop distinct variance curves. The missing object is an infinite-dimensional spectral measure, though truncation yields controlled approximation.

Strengthened heterogeneity, fluctuation comparisons, and finite-dimensional closure obstruction

### Assistant · `606610b3-c4da-47f5-bd35-0c06d1bb72f0` · 2026-11-14 12:43 PM CT · thoughts

Searched 17 websites

### Assistant · `a4ad0361-3de7-4695-9a72-0cbb9d620248` · 2026-11-14 12:43 PM CT · text

The first adversarial construction is stronger than matching only hydrodynamic projections. Two different high-frequency density profiles can have identical limiting joint initial laws for every retained slow fluctuation mode, yet produce different positive-time noise variances after microscopic correlations have relaxed.

I’m pushing the argument further: the future noise covariance encodes an arbitrarily large number of omitted spectral amplitudes. That suggests an obstruction to *any fixed number of continuous macroscopic profile statistics*, not merely the first few eigenmodes.

### Assistant · `80c1534a-7eda-4fd7-a28f-422ef2bce455` · 2026-11-14 12:43 PM CT · text

_[empty]_

### Tool · `6657296b-3462-4975-8e52-66808b5b1d64` · 2026-11-14 12:43 PM CT

The output of this plugin was redacted.

### Tool · `2b1ffa76-e7b1-4dac-9571-b9a734876f88` · 2026-11-14 12:43 PM CT

The output of this plugin was redacted.

### Assistant · `2d6aa934-b8f7-472d-a705-670ab8627052` · 2026-11-14 12:44 PM CT · thoughts

I’m formulating a rigorous counterexample: identical low-mode initial laws can produce different future covariance signatures. This persists under smooth spatial heterogeneity, showing finite-dimensional closure fails exactly, though spectral truncation enables approximation.

Refined the obstruction

### Assistant · `01bb4796-06af-46dd-9d00-6170f0ba123b` · 2026-11-14 12:44 PM CT · thoughts

Searched 6 websites

### Assistant · `801f2459-6f5b-4a93-ab48-a9c9e8ac3deb` · 2026-11-14 12:44 PM CT · code

```unknown
import math
a=.2
def V(k,t):
    return 1/4 -(a*a/2)*math.exp(-2*t)-(a*a)*(math.exp(-2*t)-math.exp(-2*k*k*t))/(2*(k*k-1))
for t in [.01,.05,.1,.25,1]:
    print(t,V(3,t),V(5,t),V(5,t)-V(3,t))

```

Also saved as `record/code/t004_0169_801f2459.unknown`.

### Tool · `c744a98f-2e84-4623-b33c-252b7ec787c8` · 2026-11-14 12:44 PM CT

{"content_type": "execution_output", "text": "Code execution state reset.\nIMPORTANT: The Python code did not successfully execute.\nDo not assume that any outputs (files, variables, or side effects, etc...) were created.\nYou should retry execution if needed, but do so without telling the user that the previous session or environment was reset."}

Also saved as `record/tool_outputs/t004_0170_c744a98f.txt`.

### Assistant · `21641aee-7f6e-4bc0-ad09-4068b386dc4f` · 2026-11-14 12:44 PM CT · thoughts

Derived a no-go theorem for finite-mode closure

### Assistant · `147719a2-9870-45ac-89b1-2678b45ecb05` · 2026-11-14 12:44 PM CT · text

_[empty]_

### Tool · `7244faba-45fe-483d-827d-d8d94d8f7bc0` · 2026-11-14 12:44 PM CT

The output of this plugin was redacted.

### Tool · `a27ec738-f39d-4c8a-9404-949b8167982b` · 2026-11-14 12:44 PM CT

The output of this plugin was redacted.

### Assistant · `754cd867-92b9-4c57-9a5a-6080fc138692` · 2026-11-14 12:45 PM CT · thoughts

I’m using high-frequency density profiles with identical low-mode means and initial fluctuation covariances. Their projected dynamics still develop different time-dependent noise covariances, so no fixed finite-dimensional Markov closure can predict all future laws exactly.

Extracted the obstruction

### Assistant · `d29ecaa6-e488-4c04-89c9-e538b5260440` · 2026-11-14 12:47 PM CT · thoughts

I’m identifying the missing predictive variable as an infinite-dimensional spectral measure. Its Laplace transform determines future noise intensity, while finite-dimensional summaries generally cannot capture every unresolved mode.

I’m finding that low-mode dynamics can share identical initial statistics yet develop different future noise covariances. The missing predictive information is an infinite spectral measure, while finite closures remain only approximate, improving as more modes are retained.

Characterized and identified hidden information

### Assistant · `8f0fd1d1-d5c6-47dc-abd9-e51ff870aab5` · 2026-11-14 12:48 PM CT · thoughts

Searched 11 websites

### Assistant · `b9797347-5958-4d16-8015-c9122bb57419` · 2026-11-14 12:48 PM CT · text

The infinite-dimensional obstruction is now proved at the level of the nonequilibrium fluctuation law. The key mechanism is quadratic mobility: omitted high-frequency density modes feed into the low-frequency noise through their squared amplitudes. The resulting covariance is a Laplace transform of an entire spectral power distribution, so no fixed number of continuous statistics can predict it for all smooth profiles.

This also survives loss of translation symmetry at the limiting-equation level: for smooth positive heterogeneous conductances, a similar argument works using the weighted Laplacian eigenbasis.

### Assistant · `a480b5fe-b572-47ac-a798-58efdf8f826e` · 2026-11-14 12:49 PM CT · text

_[empty]_

### Tool · `ebac1120-ba51-4fc1-9b2c-8313e74dffa4` · 2026-11-14 12:49 PM CT

The output of this plugin was redacted.

### Assistant · `c61800d9-6452-447c-8078-0c0c6bad4d76` · 2026-11-14 12:49 PM CT · thoughts

I’m finding that nonlinear mobility mixes unresolved density modes into retained noise. Exact prediction therefore needs an infinite spectral measure, though full pathwise quadratic variation can recover it; finite summaries only provide approximate closure after relaxation.

I’m identifying the unresolved information as a spectral measure governing future noise intensity. Its Laplace transform generally requires infinitely many parameters, while finite truncations offer approximation, not exact closure at finite times.

I’m identifying the missing state as an infinite spectral measure governing unresolved mobility. Its Laplace transform determines future noise, while finite-mode summaries provide only approximate closure; nonlinear mobility mixes high frequencies into low-mode variance.

I’m framing the obstruction around nonlinear mobility: unresolved modes alter low-mode noise through quadratic frequency mixing. Exact prediction requires an infinite spectral measure, while finite-mode closure remains approximate and improves only with stronger spectral gaps or longer relaxation.

Identified and characterized hidden information and memory

### Assistant · `8562242a-7961-4896-9b80-c02c8b182414` · 2026-11-14 12:52 PM CT · thoughts

Searched 2 websites

### Assistant · `0487b786-a21b-489a-aafa-5d6928cbc734` · 2026-11-14 12:52 PM CT · reasoning_recap

Worked for 16m 34s

### Assistant · `68acd543-f38d-48a3-8f1c-ae0c0ecae29b` · 2026-11-14 12:45 PM CT · text

# Beyond Equilibrium — Investigation IV
## A no-go theorem for finite-dimensional stochastic sufficiency

**Principal result:** Even after local microscopic correlations have relaxed, a finite set of generator-selected slow modes generally cannot predict its own stochastic fluctuations from its current state.

The obstruction is not a failure of hydrodynamics, spectral selection, or microscopic mixing. It is that **unobserved density modes determine the future noise covariance of the observed modes**.

I establish two results:

1. **A sharp adversarial counterexample:** Two far-from-equilibrium initial ensembles have identical limiting joint probability laws for every selected slow fluctuation mode, and identical trajectories of their projected mean densities, yet have different future Gaussian fluctuation laws at every positive time.
2. **An infinite-dimensional obstruction:** For an unrestricted class of smooth nonequilibrium profiles, no fixed finite number of continuous real-valued profile statistics can restore exact predictive sufficiency. The missing information contains an infinite-dimensional spectral signature of the evolving mobility.

The second result is stronger than showing that a few omitted Fourier modes matter. It rules out replacing them with an arbitrarily clever, fixed finite collection of continuous macroscopic profile observables.

The mathematical starting point is established nonequilibrium fluctuation theory. The no-go arguments and the characterization of the missing information are deductions built on that foundation. They are not yet verified as previously unpublished results.

---

## 1. The adversarial test: identical initial macrostates, different stochastic futures

Consider the one-dimensional symmetric exclusion process on a periodic lattice of \(N\) sites, with nearest-neighbor exchanges on the diffusive timescale.

Normalize the continuum domain to

\[
\mathbb T=\mathbb R/(2\pi\mathbb Z)
\]

and use normalized integration \(dx/(2\pi)\).

The hydrodynamic density \(u(t,x)\) satisfies

\[
\partial_tu=\partial_x^2u.
\]

The local mobility is

\[
\chi(u)=u(1-u).
\]

For the density fluctuation field \(\mathcal Y_t\), established nonequilibrium fluctuation theory gives

\[
d\mathcal Y_t
=
\partial_x^2\mathcal Y_t\,dt
+
\partial_x\left(\sqrt{2\chi(u(t,x))}\,dW_t\right),
\]

in the weak distribution-valued sense.

The stochastic forcing is Gaussian, but its intensity depends on the evolving deterministic density profile. This dependence is established in the classical theory and explicitly retained in recent quantitative Gaussian approximations for SSEP. <Cite refs={["turn746288search46","turn428939academia47","turn428939search0"]}/>

### The generator-selected modes

The lowest nonconstant Laplacian eigenfunctions are

\[
\sqrt2\sin x,\qquad \sqrt2\cos x,
\]

followed by the corresponding sine and cosine modes at frequencies \(2,3,\ldots\).

Select any fixed number of frequency levels \(1,\ldots,J\). This is the most favorable natural spectral selection for slow macroscopic prediction.

Now choose two distinct integers

\[
k,\ell>2J
\]

and an amplitude \(0<a<1/2\).

Prepare two systems from independent, spatially inhomogeneous Bernoulli occupations with respective initial density profiles

\[
\boxed{
u_0^{(k)}(x)=\frac12+a\cos(kx),
}
\]

\[
\boxed{
u_0^{(\ell)}(x)=\frac12+a\cos(\ell x).
}
\tag{1}
\]

Each system conserves its actual particle number along every trajectory. The initial total number is random, but its expected density is one-half.

Both systems are far from spatial equilibrium. Neither initial profile is uniform, and their microscopic ensembles are distinct.

### They have identical projected hydrodynamic histories

The heat equation gives

\[
u_t^{(k)}(x)=\frac12+a e^{-k^2t}\cos(kx),
\]

\[
u_t^{(\ell)}(x)=\frac12+a e^{-\ell^2t}\cos(\ell x).
\]

For every retained eigenfunction \(\phi_j\) with frequency at most \(J\),

\[
\int_{\mathbb T}u_t^{(k)}\phi_j\,dx
=
\int_{\mathbb T}u_t^{(\ell)}\phi_j\,dx
=
0.
\]

This holds for all \(t\ge0\), not merely initially.

Therefore the selected deterministic density variables cannot distinguish these two systems at any macroscopic time.

### More importantly, they have identical initial fluctuation laws

Define the centered fluctuation coordinates

\[
X_j(t)=\mathcal Y_t(\phi_j).
\]

For an inhomogeneous Bernoulli initial ensemble, the limiting initial fluctuation vector is centered Gaussian, with covariance

\[
C_{ij}(0)
=
\int_{\mathbb T}
\chi(u_0(x))\phi_i(x)\phi_j(x)\,dx.
\]

Now

\[
\chi\left(\frac12+a\cos(kx)\right)
=
\frac14-\frac{a^2}{2}
-\frac{a^2}{2}\cos(2kx).
\]

Since \(k>2J\), the final Fourier term is orthogonal to every product \(\phi_i\phi_j\) of retained modes.

Hence, under either initial ensemble,

\[
\boxed{
(X_1(0),\ldots,X_{2J}(0))
\sim
\mathcal N\left(
0,
\left(\frac14-\frac{a^2}{2}\right)I_{2J}
\right).
}
\tag{2}
\]

This resolves the key interpretive defect.

We are not merely matching hydrodynamic averages while overlooking different stochastic initial states.

**The complete limiting joint initial distribution of all retained fluctuation modes is the same in both systems.**

And yet their future laws differ.

---

## 2. Exact calculation of the surviving hidden influence

Choose the first sine mode,

\[
\phi(x)=\sqrt2\sin x,
\qquad
X(t)=\mathcal Y_t(\phi).
\]

Its drift closes exactly:

\[
dX=-X\,dt+dM.
\]

The instantaneous quadratic-variation rate is

\[
q(t;u_0)
=
2\int_{\mathbb T}
\chi(u_t(x))|\phi'(x)|^2\,dx.
\]

Since

\[
|\phi'(x)|^2=1+\cos(2x),
\]

for either high-frequency profile in (1),

\[
\boxed{
q_k(t)=\frac12-a^2e^{-2k^2t}.
}
\tag{3}
\]

Similarly,

\[
q_\ell(t)=\frac12-a^2e^{-2\ell^2t}.
\]

The high-frequency density disturbances disappear from the *linear drift* of the observed mode.

But they remain in its *quadratic stochastic activity*.

For every finite \(t>0\),

\[
q_k(t)\ne q_\ell(t)
\]

whenever \(k\ne\ell\).

The microscopic fluctuations have equilibrated locally in the sense required by the nonequilibrium fluctuation limit; the surviving difference is not an unresolved microscopic pair correlation. It is the different macroscopic mobility field generated by the two evolving profiles.

### The difference in future prediction is explicit

The observed process satisfies

\[
dX_t=-X_t\,dt+\sqrt{q_k(t)}\,dB_t
\]

for the first ensemble, and the analogous equation with \(q_\ell(t)\) for the second.

Their common initial variance is

\[
V_0=\frac14-\frac{a^2}{2}.
\]

Thus

\[
V_k(t)
=
e^{-2t}V_0+
\int_0^t e^{-2(t-s)}q_k(s)\,ds.
\]

Evaluating the integral,

\[
\boxed{
V_k(t)=
\frac14-\frac{a^2}{2}e^{-2t}
-
a^2\frac{e^{-2t}-e^{-2k^2t}}{2(k^2-1)}.
}
\tag{4}
\]

If \(1<k<\ell\), then

\[
\boxed{
V_\ell(t)-V_k(t)
=
a^2\int_0^t
e^{-2(t-s)}
\left(e^{-2k^2s}-e^{-2\ell^2s}\right)ds
>0.
}
\tag{5}
\]

This strict inequality holds at **every positive macroscopic time**.

Consequently, the two observed variables have different Gaussian marginal distributions at every \(t>0\), despite having identical joint initial laws for all retained modes.

For example, the bounded smooth test function \(g(x)=\cos x\) has expectations

\[
\mathbb E_k[g(X_t)]=e^{-V_k(t)/2},
\]

\[
\mathbb E_\ell[g(X_t)]=e^{-V_\ell(t)/2}.
\]

Their difference is strictly nonzero.

Any proposed common transition law acting only on the retained initial mode vector would have to produce the same future distribution from the same initial distribution. Equations (2) and (5) prove that this is impossible.

### First no-go theorem

For every finite \(J\), the first \(J\) nonconstant Fourier frequency levels of the one-dimensional SSEP do not determine a universal autonomous stochastic evolution of their fluctuations over the class of smooth, nonconstant Bernoulli initial density profiles.

This remains true even when the entire initial joint Gaussian law of the selected modes is supplied.

The result excludes both time-homogeneous and externally time-dependent transition kernels that are required to be independent of the omitted initial profile.

It does not exclude a process with coefficients explicitly supplied by that profile. Such a process is precisely the familiar nonequilibrium Gaussian fluctuation limit.

---

## 3. Stronger theorem: no fixed finite-dimensional continuous completion exists

The preceding construction defeats a fixed finite set of Fourier modes.

Perhaps the missing information can be recovered by adding a few carefully chosen observables—not necessarily more Fourier modes. For example, one might track total density variance, instantaneous mobility, or a nonlinear correlation statistic.

We can rule out every fixed finite-dimensional *continuous* completion over the full smooth-profile class.

### Theorem — Infinite-dimensional predictive-mobility obstruction

Fix any \(J\ge1\). Consider the first \(J\) Fourier frequency levels of the nonequilibrium SSEP fluctuation field on the circle.

Let \(\mathcal U\) be the class of smooth initial density profiles taking values strictly between zero and one and having mean density \(1/2\).

For every finite \(d\), there is no continuous mapping

\[
P:\mathcal U\to\mathbb R^d
\]

such that the following two pieces of initial information determine a common future law for the selected fluctuation modes for every profile in \(\mathcal U\):

- The value \(P(u_0)\).
- The complete initial joint probability law of the selected fluctuation modes.

The conclusion remains true if prediction is required only over an arbitrarily short but fixed positive macroscopic time interval.

The continuity condition excludes pathological encodings that store an entire density function inside the infinitely precise digits of one real number. It is satisfied by ordinary finite collections of continuous spatial integrals, Fourier coefficients, and regular macroscopic correlation functionals.

### Proof

Choose an arbitrary positive integer \(M\).

Select distinct frequencies

\[
k_1,\ldots,k_M
\]

such that every \(k_r\) is a multiple of some integer \(K>2J\).

Consider the family

\[
\boxed{
u_0^{\mathbf a}(x)
=
\frac12+\sum_{r=1}^M a_r\cos(k_rx).
}
\tag{6}
\]

Restrict the positive coefficients to a sphere

\[
a_r>0,\qquad
\sum_{r=1}^M a_r^2=R^2,
\]

with \(R\) sufficiently small that every density lies strictly between zero and one.

This positive portion of the sphere has dimension \(M-1\).

Exactly as in the two-profile example, all retained mean-density projections vanish throughout the evolution.

Moreover, because the products of different high-frequency cosines have frequencies above \(2J\), the entire joint initial fluctuation law is

\[
\boxed{
X_J(0)\sim
\mathcal N\left(
0,
\left(\frac14-\frac{R^2}{2}\right)I_{2J}
\right),
}
\tag{7}
\]

independently of \(\mathbf a\).

The initial observed stochastic state is therefore identical throughout this \((M-1)\)-dimensional family.

Now examine the quadratic variation of the first sine mode:

\[
\boxed{
q_{\mathbf a}(t)
=
\frac12-\sum_{r=1}^M a_r^2e^{-2k_r^2t}.
}
\tag{8}
\]

The functions

\[
e^{-2k_1^2t},\ldots,e^{-2k_M^2t}
\]

are linearly independent on every nonempty time interval.

Therefore

\[
q_{\mathbf a}(t)=q_{\mathbf b}(t)
\quad\text{for all }t\in(0,T)
\]

implies

\[
a_r^2=b_r^2
\]

for every \(r\).

Because all coefficients are positive,

\[
\boxed{\mathbf a=\mathbf b.}
\]

Thus the future stochastic activity uniquely identifies all \(M\) amplitudes.

This conclusion can be phrased entirely in terms of observable future probability laws. If \(V_{\mathbf a}(t)\) is the variance of the first fluctuation mode, then

\[
V_{\mathbf a}'(t)
=
-2V_{\mathbf a}(t)+q_{\mathbf a}(t).
\]

Knowledge of the complete variance curve determines \(q_{\mathbf a}(t)\), which determines \(\mathbf a\).

Suppose a proposed additional state \(P(u_0^{\mathbf a})\in\mathbb R^d\) supplied exact future predictions.

Because all initial selected fluctuation laws are identical, two profiles with the same \(P\)-value would necessarily have identical predicted future laws.

The preceding calculation forces such profiles to have identical amplitude vectors.

Consequently, the restriction of \(P\) to our positive amplitude sphere must be injective.

But a continuous injection from an open \((M-1)\)-dimensional manifold into \(\mathbb R^d\) cannot exist when

\[
M-1>d.
\]

This follows from invariance of domain, or equivalently the standard dimension obstruction for Euclidean embeddings.

Since \(M\) is arbitrary, no fixed finite \(d\) can suffice.

\[
\boxed{\text{The theorem is proved.}}
\]

Notice the strength of the conclusion. We did not assume the missing observables were linear, spectral, polynomial, local, or even explicitly known.

We allowed any continuous finite-dimensional encoding of the profile.

### What the theorem does not rule out

A measurable, discontinuous encoding of an infinite-dimensional function into one real number is possible in set theory. The theorem does not exclude that kind of infinite-precision coding.

Nor does it rule out finite-dimensional closure on a restricted family of profiles whose complexity is bounded in advance.

It establishes that **no fixed-dimensional, continuously identifiable predictive state works uniformly across an unrestricted smooth nonequilibrium class**.

This is a topological impossibility combined with a dynamical observability calculation.

---

## 4. The missing information has an exact mathematical form

The proof identifies something more informative than the statement that hidden modes matter.

Define the positive spectral measure

\[
\boxed{
\nu_{\mathbf a}
=
\sum_{r=1}^M a_r^2\delta_{k_r^2}.
}
\tag{9}
\]

Then the future noise intensity is

\[
\boxed{
q_{\mathbf a}(t)
=
\frac12-\int_0^\infty e^{-2\lambda t}\,\nu_{\mathbf a}(d\lambda).
}
\tag{10}
\]

In other words, the stochastic forcing of one low collective mode depends on the **Laplace transform of the power spectrum of the omitted density profile**.

For the special separated-frequency family (6), that spectral measure is exactly the missing deterministic predictive information.

It is sufficient: together with the observed initial Gaussian state, it determines the complete future law of the first fluctuation mode.

It is also necessary within that family: uniqueness of the Laplace transform shows that distinct measures produce distinct future variance curves.

This does not mean the full microscopic configuration must be reconstructed.

The signs of the amplitudes, for example, are not needed for this particular covariance prediction. The predictive information is a quotient of the density profile, but still infinite-dimensional when arbitrary spectral content is permitted.

### A natural autonomous completion

The spectral measure evolves by

\[
\boxed{
\nu_t(d\lambda)
=
e^{-2\lambda t}\nu_0(d\lambda).
}
\tag{11}
\]

The pair \((X_t,\nu_t)\) then obeys the closed system

\[
\begin{cases}
dX_t=-X_t\,dt+
\sqrt{\dfrac12-\nu_t([0,\infty))}\,dB_t,\\[6pt]
\nu_t(d\lambda)=e^{-2\lambda t}\nu_0(d\lambda).
\end{cases}
\tag{12}
\]

For the chosen small-amplitude density class, the diffusion coefficient remains strictly positive.

This is an autonomous Markovian description on a space consisting of one real stochastic coordinate and a measure-valued deterministic coordinate.

No microscopic synchronization is required.

But the required deterministic component is generally infinite-dimensional.

The system has selected a predictive *spectral mobility measure*, rather than a finite set of sufficient collective coordinates.

### Why adding the current mobility is insufficient

Let

\[
M_r(t)
=
\int_0^\infty\lambda^r\nu_t(d\lambda).
\]

The instantaneous stochastic intensity depends only on

\[
M_0(t):
\qquad q(t)=\frac12-M_0(t).
\]

It is tempting to append this single scalar to the observed mode and declare closure.

But

\[
\boxed{
\dot M_r(t)=-2M_{r+1}(t).
}
\tag{13}
\]

Thus

\[
\dot M_0=-2M_1,\qquad
\dot M_1=-2M_2,\qquad\ldots
\]

The evolution generates an infinite hierarchy.

Tracking \(M_0\) requires \(M_1\); tracking \(M_1\) requires \(M_2\).

For an arbitrary positive spectral measure, no fixed finite segment of this hierarchy closes.

This last statement follows directly from the truncated moment problem. Given any \(d\), choose \(d+2\) distinct spectral points. There are distinct positive weight vectors with the same first \(d+1\) moments but different next moment. Their current truncated states agree, while the derivatives of their last retained moments differ.

Only additional restrictions—such as a known uniformly bounded number of spectral atoms—allow an exact finite realization.

This provides a precise answer to the proposed alternatives:

| Additional information | Does it restore exact closure? |
|---|---|
| More low Fourier modes, any fixed number | No, on the unrestricted profile class |
| Current noise covariance | No; its future is not determined |
| Any fixed finite list of mobility moments | No, without a spectral-support restriction |
| Full future mobility-covariance function | Yes, for the projected Gaussian law |
| Spectral mobility measure \(\nu_t\) | Yes, autonomously on the constructed family |
| Full density profile \(u_t\) | Yes, but generally contains more information than the projected fluctuations require |
| Arbitrarily accurate approximation with sufficiently many modes | Possible, with additional spectral-tail control |

This is a characterization of the missing information, not merely a recommendation to append more variables.

---

## 5. The failure is not an artifact of homogeneous interactions

Translation invariance made the first counterexample explicit. But it is not the source of the impossibility.

Consider a smooth positive, spatially heterogeneous conductance

\[
0<c_-\le c(x)\le c_+<\infty.
\]

The macroscopic generator is

\[
L=\partial_x(c(x)\partial_x).
\]

Let \((\lambda_j,\phi_j)\) be its Laplacian eigenpairs, so that

\[
-L\phi_j=\lambda_j\phi_j.
\]

For a retained nonconstant eigenmode \(\phi\), the stochastic covariance in the corresponding nonequilibrium Gaussian fluctuation equation is

\[
\boxed{
q_\phi(t;u_0)
=
2\int_{\mathbb T}
c(x)\chi(u_t(x))|\phi'(x)|^2\,dx,
}
\tag{14}
\]

where \(u_t=e^{tL}u_0\).

### Proposition — Heterogeneous limiting-law obstruction

For every smooth uniformly positive \(c(x)\), the Gaussian fluctuation model with covariance (14) admits no finite-dimensional continuous completion that predicts the selected mode's future laws over all smooth density profiles near \(u=1/2\).

### Proof

Choose arbitrarily many high eigenfunctions \(e_1,\ldots,e_M\) of \(-L\), orthogonal to the retained modes, with distinct eigenvalues \(\Lambda_1,\ldots,\Lambda_M\) satisfying

\[
\Lambda_{r+1}>2\Lambda_r.
\]

Consider

\[
u_0^{\mathbf a}
=
\frac12+\sum_{r=1}^M a_re_r
\]

for small positive coefficients \(\mathbf a\).

The selected mean-density projections again vanish for all time.

Let

\[
w(x)=c(x)|\phi'(x)|^2,
\qquad
B_{rs}=\int_{\mathbb T}w(x)e_r(x)e_s(x)\,dx.
\]

Then

\[
\boxed{
q_\phi(t;\mathbf a)
=
\frac12\int_{\mathbb T}w(x)\,dx
-
2\sum_{r,s=1}^M
a_ra_sB_{rs}e^{-(\Lambda_r+\Lambda_s)t}.
}
\tag{15}
\]

Because \(w\) is positive on some open interval and a nonzero Sturm–Liouville eigenfunction cannot vanish on an open interval,

\[
B_{rr}>0.
\]

The separation of eigenvalues ensures that the exponent \(2\Lambda_r\) never coincides with a mixed exponent \(\Lambda_i+\Lambda_j\), \(i\ne j\).

Thus the coefficient of \(e^{-2\Lambda_rt}\) uniquely determines \(a_r^2\).

On the positive amplitude domain, the entire noise-covariance curve determines \(\mathbf a\).

Now suppose \(d\) additional continuous profile statistics were sufficient.

The initial Gaussian law of \(J\) selected modes is described by a symmetric \(J\times J\) covariance matrix, containing at most

\[
r=\frac{J(J+1)}2
\]

real parameters.

The map from the \(M\) amplitudes to the proposed \(d\) statistics plus those \(r\) initial covariance entries is continuous.

For \(M>d+r\), it cannot be injective on an open set.

Hence two distinct profiles must have identical proposed initial macrostates and identical selected initial Gaussian laws, but different future noise-covariance curves.

That is a contradiction.

The proposition follows.

**Qualification:** This is a proof for the heterogeneous *limiting Gaussian fluctuation equation*. Transferring the conclusion to a particular heterogeneous microscopic exclusion sequence requires the appropriate nonequilibrium fluctuation-limit theorem for those conductances. I have verified the required microscopic limit directly in the homogeneous setting through the cited literature, but have not independently established every technical hypothesis for arbitrary smooth conductance discretizations.

The obstruction itself, once the limiting covariance (14) is valid, does not rely on any spatial symmetry.

---

## 6. A stronger manifestation: an observed mode becomes non-Markovian when the hidden initial profile is unknown

Return to the two profiles \(u_0^{(k)}\) and \(u_0^{(\ell)}\).

Choose one with probability \(1/2\), but do not reveal which.

Let \(L\in\{k,\ell\}\) denote this hidden choice.

Conditional on \(L\), the first observed fluctuation mode satisfies

\[
dX_t=-X_tdt+\sqrt{q_L(t)}\,dB_t.
\]

Each conditional process is time-inhomogeneous Markovian.

The mixture is not Markovian with respect to its own instantaneous state.

Here is a direct proof.

Its quadratic variation through time \(t\) is

\[
\boxed{
[X]_t
=
\frac t2-
a^2\frac{1-e^{-2L^2t}}{2L^2}.
}
\tag{16}
\]

For any \(t>0\), these values are different for \(L=k\) and \(L=\ell\).

An observer possessing the complete continuous history \(X|_{[0,t]}\) can therefore identify \(L\) exactly from the quadratic variation.

However, \(X_t\) alone has a nondegenerate Gaussian density under either model. Its two conditional distributions overlap everywhere.

Consequently, the current scalar \(X_t\) does not identify the hidden profile.

For any future duration \(h>0\),

\[
\mathbb E[X_{t+h}\mid\mathcal F_t^X]
=
e^{-h}X_t
\]

under both models.

But the conditional future variance is

\[
\boxed{
\operatorname{Var}(X_{t+h}\mid\mathcal F_t^X)
=
\int_t^{t+h}
e^{-2(t+h-s)}q_L(s)\,ds.
}
\tag{17}
\]

The observed history identifies \(L\), so this conditional variance depends on the entire history through \(L\).

Conditioning on \(X_t\) alone instead produces a nondegenerate mixture of the two possible future Gaussian laws.

Thus

\[
\boxed{
\mathbb P(X_{t+h}\in\cdot\mid\mathcal F_t^X)
\ne
\mathbb P(X_{t+h}\in\cdot\mid X_t)
}
\]

with positive probability.

The process is not Markovian.

This is significant because it demonstrates an actual predictive advantage of memory, rather than merely the inability to find a universal transition kernel across separately prepared ensembles.

### An unexpected distinction about memory

For the more general spectral family (9), the complete continuous history reveals

\[
[X]_s=\int_0^s q_{\mathbf a}(r)\,dr
\]

for every \(s\le t\).

Therefore the path determines \(q_{\mathbf a}(s)\) on the observed interval.

Since \(q_{\mathbf a}\) is a Laplace transform and is analytic for positive time, exact knowledge of any nonempty time interval determines its future values uniquely.

By uniqueness of Laplace transforms, it also determines the predictive spectral measure \(\nu_{\mathbf a}\).

So in this idealized continuous-observation model:

**The scalar's full past can be predictively sufficient even though its current value—and every fixed-dimensional continuous completion of the allowed kind—is not.**

This is not a practical finite-resolution reconstruction method. Analytic continuation of noisy data is severely ill-conditioned, and exact continuous-path quadratic variation is an ideal mathematical observable.

It nonetheless demonstrates why memory and finite-dimensional state reduction must not be treated as equivalent solutions.

---

## 7. Where approximate closure survives

The no-go concerns exact sufficiency, or an error that is required to vanish as microscopic system size \(N\to\infty\) while the number of retained modes remains fixed.

It does not prohibit useful approximate closure.

Indeed, the obstruction itself supplies a quantitative criterion.

Suppose the omitted density profile contains only modes with frequencies

\[
k_r\ge K>1,
\]

and total squared amplitude

\[
R^2=\sum_r a_r^2.
\]

If we replace the true noise intensity

\[
q(t)=\frac12-\sum_r a_r^2e^{-2k_r^2t}
\]

by its equilibrium value \(1/2\), the resulting error in the predicted variance at time \(t\), with the initial variance matched, is

\[
D(t)
=
\sum_r a_r^2
\frac{e^{-2t}-e^{-2k_r^2t}}{2(k_r^2-1)}.
\]

Therefore

\[
\boxed{
0\le D(t)\le\frac{R^2}{2(K^2-1)}
\qquad\text{for all }t\ge0.
}
\tag{18}
\]

And after waiting a macroscopic time \(\tau>0\), the instantaneous covariance discrepancy obeys

\[
\boxed{
\left|q(\tau)-\frac12\right|
\le R^2e^{-2K^2\tau}.
}
\tag{19}
\]

These estimates separate two ideas.

The hidden spectral components become dynamically less relevant as the ratio of their relaxation rates to the retained mode's relaxation rate increases.

But their cumulative effect on the stochastic fluctuations already produced does not vanish merely because the hidden components themselves have decayed.

This is the stochastic counterpart of the accumulated-shear obstruction from the earlier investigation.

The relevant accumulated quantity is now a *variance contribution*, not a phase shift.

Approximate sufficiency is defensible when an explicit spectral-tail bound makes the missing variance smaller than the chosen prediction tolerance. It is not justified by saying only that the unresolved density modes have relaxed.

---

## 8. Why the obstruction occurs

The essential mechanism is nonlinear frequency mixing.

For SSEP,

\[
\chi(u)=u(1-u).
\]

Writing

\[
u=\frac12+h,
\]

we have

\[
\boxed{
\chi\left(\frac12+h\right)=\frac14-h^2.
}
\tag{20}
\]

Suppose \(h\) contains only high spatial frequencies.

The linear hydrodynamic equation preserves the separation between low and high Laplacian eigenmodes:

\[
\partial_t h=\Delta h.
\]

But squaring the high-frequency field creates low-frequency components:

\[
\cos^2(kx)=\frac12+\frac12\cos(2kx).
\]

In particular, every high Fourier mode contributes a spatially constant term to \(h^2\).

That constant term enters the noise covariance of the slow observable.

So there is a fundamental asymmetry:

\[
\boxed{
\begin{array}{c}
\text{High modes do not feed low-mode drift}\\
\text{under linear diffusion},\\[6pt]
\text{but high modes do feed low-mode noise}\\
\text{through nonlinear mobility}.
\end{array}
}
\]

This explains why the system can possess an exact linear predictive mode while lacking a closed finite-dimensional stochastic law.

The microscopic correlations may already have been replaced successfully by the local mobility field. The obstruction remains because that field is itself a nonlinear function of unresolved macroscopic density.

This is stronger than a failure of microscopic averaging.

It is a failure of *macroscopic closure after microscopic averaging has succeeded*.

### A structural boundary

For homogeneous diffusion and a mobility function affine in density,

\[
\chi(u)=A+Bu,
\]

the noise covariance of finitely many Fourier modes depends only on finitely many Fourier coefficients of \(u\), since products of the retained eigenfunction gradients have bounded Fourier support.

Adding those coefficients can provide a finite autonomous stochastic completion.

For nonlinear mobility with a nonzero quadratic term, arbitrary high density frequencies can contribute to low-frequency noise through their squares.

SSEP has

\[
\chi''(u)=-2.
\]

Therefore the infinite-dimensional obstruction is not incidental to the example. It follows directly from the curvature of its physical mobility function.

This identifies a meaningful boundary between finite-mode stochastic closure and unavoidable spectral-memory effects.

The statement for affine mobility is restricted to the homogeneous Fourier setting; generic spatially varying conductances introduce additional coupling through the conductance and eigenfunction weights.

---

## 9. Information reduction without artificial quantization

There is no need to select an arbitrary rounding convention to demonstrate information loss.

On a periodic lattice of \(N=4q\) sites, with \(q>J\), consider the two half-filled microscopic configurations

\[
A=(1100)^q,
\qquad
B=(1010)^q.
\]

Both have \(N/2\) occupied sites.

They are distinct microscopic configurations, but every Fourier coefficient at frequency \(1,\ldots,J\) vanishes for both.

This follows because each pattern repeats with a period dividing four, and the corresponding Fourier sum contains

\[
\sum_{r=0}^{q-1}e^{2\pi i jr/q}=0
\qquad (1\le j<q).
\]

Therefore the selected low spectral observables identify distinct configurations *exactly*, even at finite \(N\).

The projection is genuinely many-to-one.

The nonequilibrium theorem establishes the more consequential fact: even after passing to a continuum limit and matching complete initial fluctuation distributions, this information loss can remain predictively relevant.

For generic heterogeneous finite graphs, a real-valued spectral coordinate may still be injective on all microscopic configurations. That algebraic possibility does not invalidate the continuum no-go, but it prevents claiming that finite-dimensional coordinates automatically imply exact finite-\(N\) information compression.

---

## 10. Prior art and discovery assessment

The literature check revealed a particularly important recent result.

<text weight="medium"><Link url="https://arxiv.org/html/2610.13308" title="Higher-Order Gaussian Approximations on Path Space for the Simple Symmetric Exclusion Process"/></text>

Gess and Konarovskyi, October 9, 2026, develop quantitative approximations for nonequilibrium SSEP fluctuation trajectories, incorporating microscopic correlation corrections and higher-order lattice effects. Their work explicitly models the full evolving density profile and its effect on the Gaussian fluctuations. <Cite ref="turn603721view0"/>

Their earlier quantitative central-limit result, now listed for the November 2026 issue of *The Annals of Probability*, provides additional rigorous background for generator comparisons and optimal Gaussian approximation rates. <Cite ref="turn603721view1"/>

These results establish that the nonequilibrium Gaussian fluctuation dynamics are not a discovery of this investigation. The dependence of covariance on \(\chi(u_t)\) is also classical.

The distinctions are:

| Mathematical component | Assessment |
|---|---|
| Hydrodynamic heat equation for SSEP | Established |
| Nonequilibrium Gaussian fluctuation equation | Established |
| Mobility-dependent quadratic variation | Established |
| Matching the full initial laws of arbitrarily many selected low modes while separating their positive-time future laws | Explicit deduction proved here |
| Impossibility of any fixed finite continuous profile completion across unrestricted smooth profiles | Proved using spectral independence and invariance of domain |
| Exact spectral mobility measure as a sufficient deterministic predictive state on the separated-frequency family | Derived here |
| Infinite mobility-moment hierarchy | Elementary consequence of the spectral measure |
| Non-Markovianity of a hidden-profile mixture despite Markovianity under each known profile | Proved here |
| Publication-level originality of the combined impossibility theorem | Not established |

The results do not warrant claiming an unprecedented mathematical breakthrough. Some of the finite-dimensional realization arguments are close in spirit to established work in stochastic realization theory.

However, the no-go proof addresses the specific research problem directly, including the initial-law objection, rather than merely rediscovering an OU limit.

---

## Final conclusion

The proposed mechanism for dynamically selected stochastic sufficiency has now met a sharp obstruction.

**Conservation, spectral selection, microscopic mixing, hydrodynamic closure, and successful local correlation replacement do not jointly imply exact finite-dimensional stochastic sufficiency.**

Even the ordinary one-dimensional symmetric exclusion process defeats that conclusion.

For every fixed finite set of slow spectral modes, there exist distinct smooth nonequilibrium profiles that give those modes the same complete limiting initial law and the same projected mean evolution, but different stochastic futures.

More strongly, the missing future noise covariance carries an arbitrarily high-dimensional spectral signature. No fixed number of continuous macroscopic profile observables can retain that information exactly over the unrestricted smooth-profile class.

The minimal predictive information on the constructed family is the spectral mobility measure, or equivalently its full Laplace-transform trajectory. In general, it is infinite-dimensional.

What survives is a rigorous distinction between three levels:

- **Exact drift closure:** supplied by the generator's invariant linear modes.
- **Approximate stochastic closure:** available when omitted spectral energy and relaxation scales give a sufficiently small explicit covariance error.
- **Exact stochastic closure:** requires enough information to determine the entire future mobility covariance, which may be infinite-dimensional even after local equilibrium is established.

The deepest mathematical point is that nonlinear mobility transfers unresolved high-frequency density information into low-frequency stochastic fluctuations. Local equilibration does not eliminate that transfer.

The remaining route to a positive theorem is now constrained: it must impose or dynamically establish a genuine spectral-tail bound, a finite-dimensional invariant profile family, or a comparable restriction on the future mobility signature. A conserved quantity and a spectral gap alone will not suffice.

**Which remaining boundary is worth testing?** <FollowUp value="Dynamic spectral cutoff" query="Investigate whether natural conservative interacting systems dynamically generate a quantitative spectral-tail cutoff from broad nonequilibrium initial data, sufficient for a finite-dimensional approximately Markovian fluctuation law with a sharp error bound, without assuming local equilibrium."/> <FollowUp value="Nonlinear mobility boundary" query="Investigate the sharp general classification of mobility functions and conservative generators that allow or obstruct finite-dimensional stochastic closure, building on the quadratic mobility spectral-memory no-go and seeking a stronger necessary-and-sufficient theorem."/>

## In the record, not shown

### assistant · `25633751-204c-4a6b-b725-6c7bf22d8b33` · 2026-11-14 12:35 PM CT · model_editable_context

_[empty]_

### system · `1ddbe115-c91e-48c6-afa9-148b9ce67303` · 2026-11-14 12:35 PM CT · text

_[empty]_

### system · `3d4c5b37-1e46-42c2-8350-6ee94c0282ee` · 2026-11-14 12:35 PM CT · text

_[empty]_

### system · `02a854e9-2438-421c-a721-a671b1aac9a8` · 2026-11-14 12:44 PM CT · text

_[empty]_

### assistant · `f4db54c2-649e-45c5-80ce-23eb9b268a9e` · 2026-11-14 12:45 PM CT · text

# Beyond Equilibrium — Investigation IV
## A no-go theorem for finite-dimensional stochastic sufficiency

**Principal result:** Even after local microscopic correlations have relaxed, a finite set of generator-selected slow modes generally cannot predict its own stochastic fluctuations from its current state.

The obstruction is not a failure of hydrodynamics, spectral selection, or microscopic mixing. It is that **unobserved density modes determine the future noise covariance of the observed modes**.

I establish two results:

1. **A sharp adversarial counterexample:** Two far-from-equilibrium initial ensembles have identical limiting joint probability laws for every selected slow fluctuation mode, and identical trajectories of their projected mean densities, yet have different future Gaussian fluctuation laws at every positive time.
2. **An infinite-dimensional obstruction:** For an unrestricted class of smooth nonequilibrium profiles, no fixed finite number of continuous real-valued profile statistics can restore exact predictive sufficiency. The missing information contains an infinite-dimensional spectral signature of the evolving mobility.

The second result is stronger than showing that a few omitted Fourier modes matter. It rules out replacing them with an arbitrarily clever, fixed finite collection of continuous macroscopic profile observables.

The mathematical starting point is established nonequilibrium fluctuation theory. The no-go arguments and the characterization of the missing information are deductions built on that foundation. They are not yet verified as previously unpublished results.

---

## 1. The adversarial test: identical initial macrostates, different stochastic futures

Consider the one-dimensional symmetric exclusion process on a periodic lattice of \(N\) sites, with nearest-neighbor exchanges on the diffusive timescale.

Normalize the continuum domain to

\[
\mathbb T=\mathbb R/(2\pi\mathbb Z)
\]

and use normalized integration \(dx/(2\pi)\).

The hydrodynamic density \(u(t,x)\) satisfies

\[
\partial_tu=\partial_x^2u.
\]

The local mobility is

\[
\chi(u)=u(1-u).
\]

For the density fluctuation field \(\mathcal Y_t\), established nonequilibrium fluctuation theory gives

\[
d\mathcal Y_t
=
\partial_x^2\mathcal Y_t\,dt
+
\partial_x\left(\sqrt{2\chi(u(t,x))}\,dW_t\right),
\]

in the weak distribution-valued sense.

The stochastic forcing is Gaussian, but its intensity depends on the evolving deterministic density profile. This dependence is established in the classical theory and explicitly retained in recent quantitative Gaussian approximations for SSEP. <Cite refs={["turn746288search46","turn428939academia47","turn428939search0"]}/>

### The generator-selected modes

The lowest nonconstant Laplacian eigenfunctions are

\[
\sqrt2\sin x,\qquad \sqrt2\cos x,
\]

followed by the corresponding sine and cosine modes at frequencies \(2,3,\ldots\).

Select any fixed number of frequency levels \(1,\ldots,J\). This is the most favorable natural spectral selection for slow macroscopic prediction.

Now choose two distinct integers

\[
k,\ell>2J
\]

and an amplitude \(0<a<1/2\).

Prepare two systems from independent, spatially inhomogeneous Bernoulli occupations with respective initial density profiles

\[
\boxed{
u_0^{(k)}(x)=\frac12+a\cos(kx),
}
\]

\[
\boxed{
u_0^{(\ell)}(x)=\frac12+a\cos(\ell x).
}
\tag{1}
\]

Each system conserves its actual particle number along every trajectory. The initial total number is random, but its expected density is one-half.

Both systems are far from spatial equilibrium. Neither initial profile is uniform, and their microscopic ensembles are distinct.

### They have identical projected hydrodynamic histories

The heat equation gives

\[
u_t^{(k)}(x)=\frac12+a e^{-k^2t}\cos(kx),
\]

\[
u_t^{(\ell)}(x)=\frac12+a e^{-\ell^2t}\cos(\ell x).
\]

For every retained eigenfunction \(\phi_j\) with frequency at most \(J\),

\[
\int_{\mathbb T}u_t^{(k)}\phi_j\,dx
=
\int_{\mathbb T}u_t^{(\ell)}\phi_j\,dx
=
0.
\]

This holds for all \(t\ge0\), not merely initially.

Therefore the selected deterministic density variables cannot distinguish these two systems at any macroscopic time.

### More importantly, they have identical initial fluctuation laws

Define the centered fluctuation coordinates

\[
X_j(t)=\mathcal Y_t(\phi_j).
\]

For an inhomogeneous Bernoulli initial ensemble, the limiting initial fluctuation vector is centered Gaussian, with covariance

\[
C_{ij}(0)
=
\int_{\mathbb T}
\chi(u_0(x))\phi_i(x)\phi_j(x)\,dx.
\]

Now

\[
\chi\left(\frac12+a\cos(kx)\right)
=
\frac14-\frac{a^2}{2}
-\frac{a^2}{2}\cos(2kx).
\]

Since \(k>2J\), the final Fourier term is orthogonal to every product \(\phi_i\phi_j\) of retained modes.

Hence, under either initial ensemble,

\[
\boxed{
(X_1(0),\ldots,X_{2J}(0))
\sim
\mathcal N\left(
0,
\left(\frac14-\frac{a^2}{2}\right)I_{2J}
\right).
}
\tag{2}
\]

This resolves the key interpretive defect.

We are not merely matching hydrodynamic averages while overlooking different stochastic initial states.

**The complete limiting joint initial distribution of all retained fluctuation modes is the same in both systems.**

And yet their future laws differ.

---

## 2. Exact calculation of the surviving hidden influence

Choose the first sine mode,

\[
\phi(x)=\sqrt2\sin x,
\qquad
X(t)=\mathcal Y_t(\phi).
\]

Its drift closes exactly:

\[
dX=-X\,dt+dM.
\]

The instantaneous quadratic-variation rate is

\[
q(t;u_0)
=
2\int_{\mathbb T}
\chi(u_t(x))|\phi'(x)|^2\,dx.
\]

Since

\[
|\phi'(x)|^2=1+\cos(2x),
\]

for either high-frequency profile in (1),

\[
\boxed{
q_k(t)=\frac12-a^2e^{-2k^2t}.
}
\tag{3}
\]

Similarly,

\[
q_\ell(t)=\frac12-a^2e^{-2\ell^2t}.
\]

The high-frequency density disturbances disappear from the *linear drift* of the observed mode.

But they remain in its *quadratic stochastic activity*.

For every finite \(t>0\),

\[
q_k(t)\ne q_\ell(t)
\]

whenever \(k\ne\ell\).

The microscopic fluctuations have equilibrated locally in the sense required by the nonequilibrium fluctuation limit; the surviving difference is not an unresolved microscopic pair correlation. It is the different macroscopic mobility field generated by the two evolving profiles.

### The difference in future prediction is explicit

The observed process satisfies

\[
dX_t=-X_t\,dt+\sqrt{q_k(t)}\,dB_t
\]

for the first ensemble, and the analogous equation with \(q_\ell(t)\) for the second.

Their common initial variance is

\[
V_0=\frac14-\frac{a^2}{2}.
\]

Thus

\[
V_k(t)
=
e^{-2t}V_0+
\int_0^t e^{-2(t-s)}q_k(s)\,ds.
\]

Evaluating the integral,

\[
\boxed{
V_k(t)=
\frac14-\frac{a^2}{2}e^{-2t}
-
a^2\frac{e^{-2t}-e^{-2k^2t}}{2(k^2-1)}.
}
\tag{4}
\]

If \(1<k<\ell\), then

\[
\boxed{
V_\ell(t)-V_k(t)
=
a^2\int_0^t
e^{-2(t-s)}
\left(e^{-2k^2s}-e^{-2\ell^2s}\right)ds
>0.
}
\tag{5}
\]

This strict inequality holds at **every positive macroscopic time**.

Consequently, the two observed variables have different Gaussian marginal distributions at every \(t>0\), despite having identical joint initial laws for all retained modes.

For example, the bounded smooth test function \(g(x)=\cos x\) has expectations

\[
\mathbb E_k[g(X_t)]=e^{-V_k(t)/2},
\]

\[
\mathbb E_\ell[g(X_t)]=e^{-V_\ell(t)/2}.
\]

Their difference is strictly nonzero.

Any proposed common transition law acting only on the retained initial mode vector would have to produce the same future distribution from the same initial distribution. Equations (2) and (5) prove that this is impossible.

### First no-go theorem

For every finite \(J\), the first \(J\) nonconstant Fourier frequency levels of the one-dimensional SSEP do not determine a universal autonomous stochastic evolution of their fluctuations over the class of smooth, nonconstant Bernoulli initial density profiles.

This remains true even when the entire initial joint Gaussian law of the selected modes is supplied.

The result excludes both time-homogeneous and externally time-dependent transition kernels that are required to be independent of the omitted initial profile.

It does not exclude a process with coefficients explicitly supplied by that profile. Such a process is precisely the familiar nonequilibrium Gaussian fluctuation limit.



### assistant · `b8e3a44d-3f0a-4235-9f84-45340cba2f14` · 2026-11-14 12:50 PM CT · text

---

## 3. Stronger theorem: no fixed finite-dimensional continuous completion exists

The preceding construction defeats a fixed finite set of Fourier modes.

Perhaps the missing information can be recovered by adding a few carefully chosen observables—not necessarily more Fourier modes. For example, one might track total density variance, instantaneous mobility, or a nonlinear correlation statistic.

We can rule out every fixed finite-dimensional *continuous* completion over the full smooth-profile class.

### Theorem — Infinite-dimensional predictive-mobility obstruction

Fix any \(J\ge1\). Consider the first \(J\) Fourier frequency levels of the nonequilibrium SSEP fluctuation field on the circle.

Let \(\mathcal U\) be the class of smooth initial density profiles taking values strictly between zero and one and having mean density \(1/2\).

For every finite \(d\), there is no continuous mapping

\[
P:\mathcal U\to\mathbb R^d
\]

such that the following two pieces of initial information determine a common future law for the selected fluctuation modes for every profile in \(\mathcal U\):

- The value \(P(u_0)\).
- The complete initial joint probability law of the selected fluctuation modes.

The conclusion remains true if prediction is required only over an arbitrarily short but fixed positive macroscopic time interval.

The continuity condition excludes pathological encodings that store an entire density function inside the infinitely precise digits of one real number. It is satisfied by ordinary finite collections of continuous spatial integrals, Fourier coefficients, and regular macroscopic correlation functionals.

### Proof

Choose an arbitrary positive integer \(M\).

Select distinct frequencies

\[
k_1,\ldots,k_M
\]

such that every \(k_r\) is a multiple of some integer \(K>2J\).

Consider the family

\[
\boxed{
u_0^{\mathbf a}(x)
=
\frac12+\sum_{r=1}^M a_r\cos(k_rx).
}
\tag{6}
\]

Restrict the positive coefficients to a sphere

\[
a_r>0,\qquad
\sum_{r=1}^M a_r^2=R^2,
\]

with \(R\) sufficiently small that every density lies strictly between zero and one.

This positive portion of the sphere has dimension \(M-1\).

Exactly as in the two-profile example, all retained mean-density projections vanish throughout the evolution.

Moreover, because the products of different high-frequency cosines have frequencies above \(2J\), the entire joint initial fluctuation law is

\[
\boxed{
X_J(0)\sim
\mathcal N\left(
0,
\left(\frac14-\frac{R^2}{2}\right)I_{2J}
\right),
}
\tag{7}
\]

independently of \(\mathbf a\).

The initial observed stochastic state is therefore identical throughout this \((M-1)\)-dimensional family.

Now examine the quadratic variation of the first sine mode:

\[
\boxed{
q_{\mathbf a}(t)
=
\frac12-\sum_{r=1}^M a_r^2e^{-2k_r^2t}.
}
\tag{8}
\]

The functions

\[
e^{-2k_1^2t},\ldots,e^{-2k_M^2t}
\]

are linearly independent on every nonempty time interval.

Therefore

\[
q_{\mathbf a}(t)=q_{\mathbf b}(t)
\quad\text{for all }t\in(0,T)
\]

implies

\[
a_r^2=b_r^2
\]

for every \(r\).

Because all coefficients are positive,

\[
\boxed{\mathbf a=\mathbf b.}
\]

Thus the future stochastic activity uniquely identifies all \(M\) amplitudes.

This conclusion can be phrased entirely in terms of observable future probability laws. If \(V_{\mathbf a}(t)\) is the variance of the first fluctuation mode, then

\[
V_{\mathbf a}'(t)
=
-2V_{\mathbf a}(t)+q_{\mathbf a}(t).
\]

Knowledge of the complete variance curve determines \(q_{\mathbf a}(t)\), which determines \(\mathbf a\).

Suppose a proposed additional state \(P(u_0^{\mathbf a})\in\mathbb R^d\) supplied exact future predictions.

Because all initial selected fluctuation laws are identical, two profiles with the same \(P\)-value would necessarily have identical predicted future laws.

The preceding calculation forces such profiles to have identical amplitude vectors.

Consequently, the restriction of \(P\) to our positive amplitude sphere must be injective.

But a continuous injection from an open \((M-1)\)-dimensional manifold into \(\mathbb R^d\) cannot exist when

\[
M-1>d.
\]

This follows from invariance of domain, or equivalently the standard dimension obstruction for Euclidean embeddings.

Since \(M\) is arbitrary, no fixed finite \(d\) can suffice.

\[
\boxed{\text{The theorem is proved.}}
\]

Notice the strength of the conclusion. We did not assume the missing observables were linear, spectral, polynomial, local, or even explicitly known.

We allowed any continuous finite-dimensional encoding of the profile.

### What the theorem does not rule out

A measurable, discontinuous encoding of an infinite-dimensional function into one real number is possible in set theory. The theorem does not exclude that kind of infinite-precision coding.

Nor does it rule out finite-dimensional closure on a restricted family of profiles whose complexity is bounded in advance.

It establishes that **no fixed-dimensional, continuously identifiable predictive state works uniformly across an unrestricted smooth nonequilibrium class**.

This is a topological impossibility combined with a dynamical observability calculation.

---

## 4. The missing information has an exact mathematical form

The proof identifies something more informative than the statement that hidden modes matter.

Define the positive spectral measure

\[
\boxed{
\nu_{\mathbf a}
=
\sum_{r=1}^M a_r^2\delta_{k_r^2}.
}
\tag{9}
\]

Then the future noise intensity is

\[
\boxed{
q_{\mathbf a}(t)
=
\frac12-\int_0^\infty e^{-2\lambda t}\,\nu_{\mathbf a}(d\lambda).
}
\tag{10}
\]

In other words, the stochastic forcing of one low collective mode depends on the **Laplace transform of the power spectrum of the omitted density profile**.

For the special separated-frequency family (6), that spectral measure is exactly the missing deterministic predictive information.

It is sufficient: together with the observed initial Gaussian state, it determines the complete future law of the first fluctuation mode.

It is also necessary within that family: uniqueness of the Laplace transform shows that distinct measures produce distinct future variance curves.

This does not mean the full microscopic configuration must be reconstructed.

The signs of the amplitudes, for example, are not needed for this particular covariance prediction. The predictive information is a quotient of the density profile, but still infinite-dimensional when arbitrary spectral content is permitted.

### A natural autonomous completion

The spectral measure evolves by

\[
\boxed{
\nu_t(d\lambda)
=
e^{-2\lambda t}\nu_0(d\lambda).
}
\tag{11}
\]

The pair \((X_t,\nu_t)\) then obeys the closed system

\[
\begin{cases}
dX_t=-X_t\,dt+
\sqrt{\dfrac12-\nu_t([0,\infty))}\,dB_t,\\[6pt]
\nu_t(d\lambda)=e^{-2\lambda t}\nu_0(d\lambda).
\end{cases}
\tag{12}
\]

For the chosen small-amplitude density class, the diffusion coefficient remains strictly positive.

This is an autonomous Markovian description on a space consisting of one real stochastic coordinate and a measure-valued deterministic coordinate.

No microscopic synchronization is required.

But the required deterministic component is generally infinite-dimensional.

The system has selected a predictive *spectral mobility measure*, rather than a finite set of sufficient collective coordinates.

### Why adding the current mobility is insufficient

Let

\[
M_r(t)
=
\int_0^\infty\lambda^r\nu_t(d\lambda).
\]

The instantaneous stochastic intensity depends only on

\[
M_0(t):
\qquad q(t)=\frac12-M_0(t).
\]

It is tempting to append this single scalar to the observed mode and declare closure.

But

\[
\boxed{
\dot M_r(t)=-2M_{r+1}(t).
}
\tag{13}
\]

Thus

\[
\dot M_0=-2M_1,\qquad
\dot M_1=-2M_2,\qquad\ldots
\]

The evolution generates an infinite hierarchy.

Tracking \(M_0\) requires \(M_1\); tracking \(M_1\) requires \(M_2\).

For an arbitrary positive spectral measure, no fixed finite segment of this hierarchy closes.

This last statement follows directly from the truncated moment problem. Given any \(d\), choose \(d+2\) distinct spectral points. There are distinct positive weight vectors with the same first \(d+1\) moments but different next moment. Their current truncated states agree, while the derivatives of their last retained moments differ.

Only additional restrictions—such as a known uniformly bounded number of spectral atoms—allow an exact finite realization.

This provides a precise answer to the proposed alternatives:

| Additional information | Does it restore exact closure? |
|---|---|
| More low Fourier modes, any fixed number | No, on the unrestricted profile class |
| Current noise covariance | No; its future is not determined |
| Any fixed finite list of mobility moments | No, without a spectral-support restriction |
| Full future mobility-covariance function | Yes, for the projected Gaussian law |
| Spectral mobility measure \(\nu_t\) | Yes, autonomously on the constructed family |
| Full density profile \(u_t\) | Yes, but generally contains more information than the projected fluctuations require |
| Arbitrarily accurate approximation with sufficiently many modes | Possible, with additional spectral-tail control |

This is a characterization of the missing information, not merely a recommendation to append more variables.



### assistant · `42f21702-f408-4fcb-9c36-48133f563918` · 2026-11-14 12:52 PM CT · text

---

## 5. The failure is not an artifact of homogeneous interactions

Translation invariance made the first counterexample explicit. But it is not the source of the impossibility.

Consider a smooth positive, spatially heterogeneous conductance

\[
0<c_-\le c(x)\le c_+<\infty.
\]

The macroscopic generator is

\[
L=\partial_x(c(x)\partial_x).
\]

Let \((\lambda_j,\phi_j)\) be its Laplacian eigenpairs, so that

\[
-L\phi_j=\lambda_j\phi_j.
\]

For a retained nonconstant eigenmode \(\phi\), the stochastic covariance in the corresponding nonequilibrium Gaussian fluctuation equation is

\[
\boxed{
q_\phi(t;u_0)
=
2\int_{\mathbb T}
c(x)\chi(u_t(x))|\phi'(x)|^2\,dx,
}
\tag{14}
\]

where \(u_t=e^{tL}u_0\).

### Proposition — Heterogeneous limiting-law obstruction

For every smooth uniformly positive \(c(x)\), the Gaussian fluctuation model with covariance (14) admits no finite-dimensional continuous completion that predicts the selected mode's future laws over all smooth density profiles near \(u=1/2\).

### Proof

Choose arbitrarily many high eigenfunctions \(e_1,\ldots,e_M\) of \(-L\), orthogonal to the retained modes, with distinct eigenvalues \(\Lambda_1,\ldots,\Lambda_M\) satisfying

\[
\Lambda_{r+1}>2\Lambda_r.
\]

Consider

\[
u_0^{\mathbf a}
=
\frac12+\sum_{r=1}^M a_re_r
\]

for small positive coefficients \(\mathbf a\).

The selected mean-density projections again vanish for all time.

Let

\[
w(x)=c(x)|\phi'(x)|^2,
\qquad
B_{rs}=\int_{\mathbb T}w(x)e_r(x)e_s(x)\,dx.
\]

Then

\[
\boxed{
q_\phi(t;\mathbf a)
=
\frac12\int_{\mathbb T}w(x)\,dx
-
2\sum_{r,s=1}^M
a_ra_sB_{rs}e^{-(\Lambda_r+\Lambda_s)t}.
}
\tag{15}
\]

Because \(w\) is positive on some open interval and a nonzero Sturm–Liouville eigenfunction cannot vanish on an open interval,

\[
B_{rr}>0.
\]

The separation of eigenvalues ensures that the exponent \(2\Lambda_r\) never coincides with a mixed exponent \(\Lambda_i+\Lambda_j\), \(i\ne j\).

Thus the coefficient of \(e^{-2\Lambda_rt}\) uniquely determines \(a_r^2\).

On the positive amplitude domain, the entire noise-covariance curve determines \(\mathbf a\).

Now suppose \(d\) additional continuous profile statistics were sufficient.

The initial Gaussian law of \(J\) selected modes is described by a symmetric \(J\times J\) covariance matrix, containing at most

\[
r=\frac{J(J+1)}2
\]

real parameters.

The map from the \(M\) amplitudes to the proposed \(d\) statistics plus those \(r\) initial covariance entries is continuous.

For \(M>d+r\), it cannot be injective on an open set.

Hence two distinct profiles must have identical proposed initial macrostates and identical selected initial Gaussian laws, but different future noise-covariance curves.

That is a contradiction.

The proposition follows.

**Qualification:** This is a proof for the heterogeneous *limiting Gaussian fluctuation equation*. Transferring the conclusion to a particular heterogeneous microscopic exclusion sequence requires the appropriate nonequilibrium fluctuation-limit theorem for those conductances. I have verified the required microscopic limit directly in the homogeneous setting through the cited literature, but have not independently established every technical hypothesis for arbitrary smooth conductance discretizations.

The obstruction itself, once the limiting covariance (14) is valid, does not rely on any spatial symmetry.

---

## 6. A stronger manifestation: an observed mode becomes non-Markovian when the hidden initial profile is unknown

Return to the two profiles \(u_0^{(k)}\) and \(u_0^{(\ell)}\).

Choose one with probability \(1/2\), but do not reveal which.

Let \(L\in\{k,\ell\}\) denote this hidden choice.

Conditional on \(L\), the first observed fluctuation mode satisfies

\[
dX_t=-X_tdt+\sqrt{q_L(t)}\,dB_t.
\]

Each conditional process is time-inhomogeneous Markovian.

The mixture is not Markovian with respect to its own instantaneous state.

Here is a direct proof.

Its quadratic variation through time \(t\) is

\[
\boxed{
[X]_t
=
\frac t2-
a^2\frac{1-e^{-2L^2t}}{2L^2}.
}
\tag{16}
\]

For any \(t>0\), these values are different for \(L=k\) and \(L=\ell\).

An observer possessing the complete continuous history \(X|_{[0,t]}\) can therefore identify \(L\) exactly from the quadratic variation.

However, \(X_t\) alone has a nondegenerate Gaussian density under either model. Its two conditional distributions overlap everywhere.

Consequently, the current scalar \(X_t\) does not identify the hidden profile.

For any future duration \(h>0\),

\[
\mathbb E[X_{t+h}\mid\mathcal F_t^X]
=
e^{-h}X_t
\]

under both models.

But the conditional future variance is

\[
\boxed{
\operatorname{Var}(X_{t+h}\mid\mathcal F_t^X)
=
\int_t^{t+h}
e^{-2(t+h-s)}q_L(s)\,ds.
}
\tag{17}
\]

The observed history identifies \(L\), so this conditional variance depends on the entire history through \(L\).

Conditioning on \(X_t\) alone instead produces a nondegenerate mixture of the two possible future Gaussian laws.

Thus

\[
\boxed{
\mathbb P(X_{t+h}\in\cdot\mid\mathcal F_t^X)
\ne
\mathbb P(X_{t+h}\in\cdot\mid X_t)
}
\]

with positive probability.

The process is not Markovian.

This is significant because it demonstrates an actual predictive advantage of memory, rather than merely the inability to find a universal transition kernel across separately prepared ensembles.

### An unexpected distinction about memory

For the more general spectral family (9), the complete continuous history reveals

\[
[X]_s=\int_0^s q_{\mathbf a}(r)\,dr
\]

for every \(s\le t\).

Therefore the path determines \(q_{\mathbf a}(s)\) on the observed interval.

Since \(q_{\mathbf a}\) is a Laplace transform and is analytic for positive time, exact knowledge of any nonempty time interval determines its future values uniquely.

By uniqueness of Laplace transforms, it also determines the predictive spectral measure \(\nu_{\mathbf a}\).

So in this idealized continuous-observation model:

**The scalar's full past can be predictively sufficient even though its current value—and every fixed-dimensional continuous completion of the allowed kind—is not.**

This is not a practical finite-resolution reconstruction method. Analytic continuation of noisy data is severely ill-conditioned, and exact continuous-path quadratic variation is an ideal mathematical observable.

It nonetheless demonstrates why memory and finite-dimensional state reduction must not be treated as equivalent solutions.

---

## 7. Where approximate closure survives

The no-go concerns exact sufficiency, or an error that is required to vanish as microscopic system size \(N\to\infty\) while the number of retained modes remains fixed.

It does not prohibit useful approximate closure.

Indeed, the obstruction itself supplies a quantitative criterion.

Suppose the omitted density profile contains only modes with frequencies

\[
k_r\ge K>1,
\]

and total squared amplitude

\[
R^2=\sum_r a_r^2.
\]

If we replace the true noise intensity

\[
q(t)=\frac12-\sum_r a_r^2e^{-2k_r^2t}
\]

by its equilibrium value \(1/2\), the resulting error in the predicted variance at time \(t\), with the initial variance matched, is

\[
D(t)
=
\sum_r a_r^2
\frac{e^{-2t}-e^{-2k_r^2t}}{2(k_r^2-1)}.
\]

Therefore

\[
\boxed{
0\le D(t)\le\frac{R^2}{2(K^2-1)}
\qquad\text{for all }t\ge0.
}
\tag{18}
\]

And after waiting a macroscopic time \(\tau>0\), the instantaneous covariance discrepancy obeys

\[
\boxed{
\left|q(\tau)-\frac12\right|
\le R^2e^{-2K^2\tau}.
}
\tag{19}
\]

These estimates separate two ideas.

The hidden spectral components become dynamically less relevant as the ratio of their relaxation rates to the retained mode's relaxation rate increases.

But their cumulative effect on the stochastic fluctuations already produced does not vanish merely because the hidden components themselves have decayed.

This is the stochastic counterpart of the accumulated-shear obstruction from the earlier investigation.

The relevant accumulated quantity is now a *variance contribution*, not a phase shift.

Approximate sufficiency is defensible when an explicit spectral-tail bound makes the missing variance smaller than the chosen prediction tolerance. It is not justified by saying only that the unresolved density modes have relaxed.

---

## 8. Why the obstruction occurs

The essential mechanism is nonlinear frequency mixing.

For SSEP,

\[
\chi(u)=u(1-u).
\]

Writing

\[
u=\frac12+h,
\]

we have

\[
\boxed{
\chi\left(\frac12+h\right)=\frac14-h^2.
}
\tag{20}
\]

Suppose \(h\) contains only high spatial frequencies.

The linear hydrodynamic equation preserves the separation between low and high Laplacian eigenmodes:

\[
\partial_t h=\Delta h.
\]

But squaring the high-frequency field creates low-frequency components:

\[
\cos^2(kx)=\frac12+\frac12\cos(2kx).
\]

In particular, every high Fourier mode contributes a spatially constant term to \(h^2\).

That constant term enters the noise covariance of the slow observable.

So there is a fundamental asymmetry:

\[
\boxed{
\begin{array}{c}
\text{High modes do not feed low-mode drift}\\
\text{under linear diffusion},\\[6pt]
\text{but high modes do feed low-mode noise}\\
\text{through nonlinear mobility}.
\end{array}
}
\]

This explains why the system can possess an exact linear predictive mode while lacking a closed finite-dimensional stochastic law.

The microscopic correlations may already have been replaced successfully by the local mobility field. The obstruction remains because that field is itself a nonlinear function of unresolved macroscopic density.

This is stronger than a failure of microscopic averaging.

It is a failure of *macroscopic closure after microscopic averaging has succeeded*.

### A structural boundary

For homogeneous diffusion and a mobility function affine in density,

\[
\chi(u)=A+Bu,
\]

the noise covariance of finitely many Fourier modes depends only on finitely many Fourier coefficients of \(u\), since products of the retained eigenfunction gradients have bounded Fourier support.

Adding those coefficients can provide a finite autonomous stochastic completion.

For nonlinear mobility with a nonzero quadratic term, arbitrary high density frequencies can contribute to low-frequency noise through their squares.

SSEP has

\[
\chi''(u)=-2.
\]

Therefore the infinite-dimensional obstruction is not incidental to the example. It follows directly from the curvature of its physical mobility function.

This identifies a meaningful boundary between finite-mode stochastic closure and unavoidable spectral-memory effects.

The statement for affine mobility is restricted to the homogeneous Fourier setting; generic spatially varying conductances introduce additional coupling through the conductance and eigenfunction weights.

---

## 9. Information reduction without artificial quantization

There is no need to select an arbitrary rounding convention to demonstrate information loss.

On a periodic lattice of \(N=4q\) sites, with \(q>J\), consider the two half-filled microscopic configurations

\[
A=(1100)^q,
\qquad
B=(1010)^q.
\]

Both have \(N/2\) occupied sites.

They are distinct microscopic configurations, but every Fourier coefficient at frequency \(1,\ldots,J\) vanishes for both.

This follows because each pattern repeats with a period dividing four, and the corresponding Fourier sum contains

\[
\sum_{r=0}^{q-1}e^{2\pi i jr/q}=0
\qquad (1\le j<q).
\]

Therefore the selected low spectral observables identify distinct configurations *exactly*, even at finite \(N\).

The projection is genuinely many-to-one.

The nonequilibrium theorem establishes the more consequential fact: even after passing to a continuum limit and matching complete initial fluctuation distributions, this information loss can remain predictively relevant.

For generic heterogeneous finite graphs, a real-valued spectral coordinate may still be injective on all microscopic configurations. That algebraic possibility does not invalidate the continuum no-go, but it prevents claiming that finite-dimensional coordinates automatically imply exact finite-\(N\) information compression.

---

## 10. Prior art and discovery assessment

The literature check revealed a particularly important recent result.

<text weight="medium"><Link url="https://arxiv.org/html/2610.13308" title="Higher-Order Gaussian Approximations on Path Space for the Simple Symmetric Exclusion Process"/></text>

Gess and Konarovskyi, October 9, 2026, develop quantitative approximations for nonequilibrium SSEP fluctuation trajectories, incorporating microscopic correlation corrections and higher-order lattice effects. Their work explicitly models the full evolving density profile and its effect on the Gaussian fluctuations. <Cite ref="turn603721view0"/>

Their earlier quantitative central-limit result, now listed for the November 2026 issue of *The Annals of Probability*, provides additional rigorous background for generator comparisons and optimal Gaussian approximation rates. <Cite ref="turn603721view1"/>

These results establish that the nonequilibrium Gaussian fluctuation dynamics are not a discovery of this investigation. The dependence of covariance on \(\chi(u_t)\) is also classical.

The distinctions are:

| Mathematical component | Assessment |
|---|---|
| Hydrodynamic heat equation for SSEP | Established |
| Nonequilibrium Gaussian fluctuation equation | Established |
| Mobility-dependent quadratic variation | Established |
| Matching the full initial laws of arbitrarily many selected low modes while separating their positive-time future laws | Explicit deduction proved here |
| Impossibility of any fixed finite continuous profile completion across unrestricted smooth profiles | Proved using spectral independence and invariance of domain |
| Exact spectral mobility measure as a sufficient deterministic predictive state on the separated-frequency family | Derived here |
| Infinite mobility-moment hierarchy | Elementary consequence of the spectral measure |
| Non-Markovianity of a hidden-profile mixture despite Markovianity under each known profile | Proved here |
| Publication-level originality of the combined impossibility theorem | Not established |

The results do not warrant claiming an unprecedented mathematical breakthrough. Some of the finite-dimensional realization arguments are close in spirit to established work in stochastic realization theory.

However, the no-go proof addresses the specific research problem directly, including the initial-law objection, rather than merely rediscovering an OU limit.

---

## Final conclusion

The proposed mechanism for dynamically selected stochastic sufficiency has now met a sharp obstruction.

**Conservation, spectral selection, microscopic mixing, hydrodynamic closure, and successful local correlation replacement do not jointly imply exact finite-dimensional stochastic sufficiency.**

Even the ordinary one-dimensional symmetric exclusion process defeats that conclusion.

For every fixed finite set of slow spectral modes, there exist distinct smooth nonequilibrium profiles that give those modes the same complete limiting initial law and the same projected mean evolution, but different stochastic futures.

More strongly, the missing future noise covariance carries an arbitrarily high-dimensional spectral signature. No fixed number of continuous macroscopic profile observables can retain that information exactly over the unrestricted smooth-profile class.

The minimal predictive information on the constructed family is the spectral mobility measure, or equivalently its full Laplace-transform trajectory. In general, it is infinite-dimensional.

What survives is a rigorous distinction between three levels:

- **Exact drift closure:** supplied by the generator's invariant linear modes.
- **Approximate stochastic closure:** available when omitted spectral energy and relaxation scales give a sufficiently small explicit covariance error.
- **Exact stochastic closure:** requires enough information to determine the entire future mobility covariance, which may be infinite-dimensional even after local equilibrium is established.

The deepest mathematical point is that nonlinear mobility transfers unresolved high-frequency density information into low-frequency stochastic fluctuations. Local equilibration does not eliminate that transfer.

The remaining route to a positive theorem is now constrained: it must impose or dynamically establish a genuine spectral-tail bound, a finite-dimensional invariant profile family, or a comparable restriction on the future mobility signature. A conserved quantity and a spectral gap alone will not suffice.

**Which remaining boundary is worth testing?** <FollowUp value="Dynamic spectral cutoff" query="Investigate whether natural conservative interacting systems dynamically generate a quantitative spectral-tail cutoff from broad nonequilibrium initial data, sufficient for a finite-dimensional approximately Markovian fluctuation law with a sharp error bound, without assuming local equilibrium."/> <FollowUp value="Nonlinear mobility boundary" query="Investigate the sharp general classification of mobility functions and conservative generators that allow or obstruct finite-dimensional stochastic closure, building on the quadratic mobility spectral-memory no-go and seeking a stronger necessary-and-sufficient theorem."/>

### system · `46533147-6a38-4dc3-b16e-016535f4e89c` · 2026-11-14 01:11 PM CT · text

_[empty]_
