---
title: Sampling-Generated Exponential Law and Volume Factorization
status: proved-theorem
layer: acquisition
sources:
  - canon/geometry.md
  - engine/canon_geom/obelisk_canon/sampling_law.py
  - engine/canon_geom/tests/test_sampling_law.py
---

# Sampling-generated exponential law and volume factorization

**Theorem.** Under uniform three-dimensional Euclidean volume sampling on the canonical cell domain, the logarithmic relational length between coordinates and the conical boundary obeys an exact exponential reference law with zero free parameters.

Specifically:
1. In the exterior cell domain $0 < D < r < 1$ with $D = 1 - h$, the volume element factorizes cleanly under the dimensionless ratio $u = D/r = e^{-\ell}$:
   $$dV = r^2\,dr\,d\theta\,du.$$
   Consequently, uniform volume sampling induces independent coordinates $(r, \theta, u)$ with $u \sim \operatorname{Uniform}(0, 1)$, and the logarithmic relational separation $\ell = -\log(D/r)$ obeys:
   $$\boxed{\ell \sim \operatorname{Exponential}(1), \qquad \Pr(\ell > x) = e^{-x} \quad (x \ge 0).}$$
2. In the canonical interior domain $0 < r < D < 1$, setting $t = \log(D/r) > 0$ yields:
   $$dV = D^2 e^{-2t}\,dD\,d\theta\,dt \implies \boxed{t \sim \operatorname{Exponential}(2), \qquad \mathbb{E}[t] = \tfrac{1}{2}.}$$
3. The canonical meridional reflection $\Phi(r, \theta, D) = (D, \theta, r)$ maps exterior points to interior points with separation $t = \ell \sim \operatorname{Exponential}(1)$. The reflected exterior distribution $\nu$ and uniform interior volume $q_I$ (normalized Euclidean volume on the strict interior, not canon $\mu$) have exact likelihood ratio $\frac{d\nu}{dq_I}(t) = \frac{e^t}{2}$, yielding the exact relative entropy:
   $$\boxed{D_{\mathrm{KL}}(\nu \parallel q_I) = 1 - \log 2 \approx 0.30685 \text{ nats}, \qquad D_{\mathrm{KL}}(q_I \parallel \nu) = \log 2 - \tfrac{1}{2} \approx 0.19315 \text{ nats}.}$$
4. The optimal Bayes discrimination boundary between reflected exterior volume and uniform interior volume is the threshold $t^* = \log 2$, attaining an exact per-sample classification accuracy of $5/8 = 62.5\%$.

---

## 1. Exterior Volume Factorization

The canonical exterior cell domain is defined in [canon/geometry.md](../../canon/geometry.md) by:
$$C_{\rm ext} = \{(r, \theta, h) : 0 \le \theta < 2\pi, \ 0 \le h < 1, \ 1 - h < r < 1\}.$$
Let $D = 1 - h \in (0, 1)$. The 3D Euclidean volume element in cylindrical coordinates is:
$$dV = r\,dr\,d\theta\,dD.$$
Define the dimensionless radial ratio:
$$u = \frac{D}{r} = e^{-\ell} \in (0, 1), \qquad \ell = -\log\frac{D}{r} = \log\frac{r}{D} > 0.$$
At fixed $r$ and $\theta$, $D = r u$, so $dD = r\,du$. Substituting into the volume element:
$$\boxed{dV = r \cdot (r\,du)\,dr\,d\theta = r^2\,dr\,d\theta\,du.}$$

The total exterior cell volume is:
$$V(C_{\rm ext}) = \int_0^{2\pi} d\theta \int_0^1 dr \int_0^r r\,dD = 2\pi \int_0^1 r^2\,dr = \frac{2\pi}{3}.$$
Normalizing $dV$ by $V(C_{\rm ext})$ yields the probability measure:
$$d\mu_E(r, \theta, u) = \left(3r^2\,dr\right) \left(\frac{d\theta}{2\pi}\right) du.$$

Because the joint density factors as a product of marginal densities depending only on $r$, $\theta$, and $u$ respectively:
- $r$ has density $f_R(r) = 3r^2$ on $(0, 1)$.
- $\theta$ is uniform on $[0, 2\pi)$.
- $u$ is uniform on $(0, 1)$, completely independent of $(r, \theta)$.

By standard change of variables $\ell = -\log u$:
$$\Pr(\ell > x) = \Pr(u < e^{-x}) = e^{-x} \qquad (x \ge 0),$$
so $\ell \sim \operatorname{Exponential}(1)$, with mean $\mathbb{E}[\ell] = 1$ and variance $\operatorname{Var}(\ell) = 1$.

> [!NOTE]
> This property holds conditionally on radius and angle. Any observational reweighting that preserves conditional uniformity of $D$ on $(0, r)$ maintains $\ell \sim \operatorname{Exponential}(1)$ identically.

---

## 2. Interior Volume Distribution

The interior domain $C_{\rm int}$ comprises points with $0 < r < D < 1$. Define the interior separation coordinate:
$$t = \log\frac{D}{r} > 0 \implies r = D e^{-t}.$$
At fixed $D$ and $\theta$, $dr = -D e^{-t}\,dt$. Substituting into $dV$:
$$dV = (D e^{-t})\,(-D e^{-t}\,dt)\,d\theta\,dD = D^2 e^{-2t}\,dD\,d\theta\,dt.$$

The total interior volume is:
$$V(C_{\rm int}) = \int_0^{2\pi} d\theta \int_0^1 dD \int_0^D r\,dr = 2\pi \int_0^1 \frac{D^2}{2}\,dD = \frac{\pi}{3}.$$
Normalizing gives:
$$dq_I(D, \theta, t) = \left(3D^2\,dD\right) \left(\frac{d\theta}{2\pi}\right) \left(2e^{-2t}\,dt\right).$$

Thus, under uniform volume sampling on the interior, the separation coordinate $t$ satisfies:
$$f_I(t) = 2e^{-2t} \implies t \sim \operatorname{Exponential}(2),$$
with mean $\mathbb{E}[t] = 1/2$ and variance $\operatorname{Var}(t) = 1/4$.

---

## 3. Reflection Divergence and Bayes Benchmark

The canonical meridional reflection $\Phi(r, \theta, D) = (D, \theta, r)$ exchanges radius and height. For an exterior point $(r, \theta, D)$ with $r > D$, its reflected image $(r', \theta', D') = (D, \theta, r)$ lies in the interior ($r' < D'$), and its interior separation variable is:
$$t' = \log\frac{D'}{r'} = \log\frac{r}{D} = \ell.$$
Hence, the pushforward measure $\nu = \Phi_* \mu_E$ has radial separation distributed as $\ell \sim \operatorname{Exponential}(1)$, with density:
$$f_\nu(t) = e^{-t} \qquad (t > 0).$$

The likelihood ratio against the interior uniform null $q_I$ is purely a function of $t$:
$$\frac{d\nu}{dq_I}(t) = \frac{e^{-t}}{2e^{-2t}} = \frac{e^t}{2} \implies \log\frac{d\nu}{dq_I}(t) = t - \log 2.$$

### Kullback–Leibler Divergence
The forward relative entropy is:
$$D_{\mathrm{KL}}(\nu \parallel q_I) = \mathbb{E}_\nu\left[\log\frac{d\nu}{dq_I}\right] = \mathbb{E}_\nu[t] - \log 2 = 1 - \log 2 \approx 0.3068528\text{ nats}.$$
The reverse relative entropy is:
$$D_{\mathrm{KL}}(q_I \parallel \nu) = \mathbb{E}_I\left[\log\frac{dq_I}{d\nu}\right] = \log 2 - \mathbb{E}_I[t] = \log 2 - \frac{1}{2} \approx 0.1931472\text{ nats}.$$

### Optimal Bayes Discrimination
Given an unknown sample drawn with equal prior probability from either the reflected exterior distribution $\nu$ or the interior uniform distribution $q_I$, the Bayes-optimal decision rule classifies as $\nu$ if $\frac{d\nu}{dq_I}(t) > 1$, which simplifies to:
$$t > \log 2.$$
The classification success probability is:
$$\begin{aligned}
P(\text{correct}) &= \frac{1}{2}\Pr_\nu(t > \log 2) + \frac{1}{2}\Pr_I(t \le \log 2) \\
&= \frac{1}{2} e^{-\log 2} + \frac{1}{2}\left(1 - e^{-2\log 2}\right) \\
&= \frac{1}{2}\left(\frac{1}{2}\right) + \frac{1}{2}\left(1 - \frac{1}{4}\right) \\
&= \frac{1}{4} + \frac{3}{8} = \frac{5}{8} = 62.5\%.
\end{aligned}$$

This supplies an exact, universal single-sample calibration baseline for any detector distinguishing reflected exterior states from interior background.

---

## 4. Verification

The algebraic identities, domain restrictions, and Monte Carlo empirical distributions are certified in [engine/canon_geom/tests/test_sampling_law.py](../../engine/canon_geom/tests/test_sampling_law.py). Lean checks three pieces of rational arithmetic used by this note: `r * (r * u) = r ^ 2 * u`, `(D * e) * (D * e) = D ^ 2 * e ^ 2`, and `(1/2) * (1/2) + (1/2) * (3/4) = 5/8` (`exterior_volume_factorization_algebra`, `interior_volume_factorization_algebra`, `bayes_classification_accuracy_rational`). Those theorems do not formalize the volume measure or the exponential law.
